#!/usr/bin/env python3
"""Run the native translation matrix and compare pinned LLVM ALU fixtures."""

import argparse
import hashlib
from pathlib import Path
import random
import re
import subprocess
import tempfile
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parents[1]
TOOL = ROOT / "asmx"
UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu64.ll")
SHA256 = "b63f36002302c20b411d6a80b1c8e6ed076e2fb23ce4eaa85c527e1c71324a76"
ARCHES = ("x86_64", "aarch64", "riscv64")
RUNNERS = {"x86_64": [], "aarch64": ["qemu-aarch64"], "riscv64": ["qemu-riscv64"]}
EXIT = {
    "x86_64": '__asm__ volatile("syscall" :: "a"(60UL), "D"(code) : "rcx", "r11", "memory");',
    "aarch64": 'register unsigned long r0 __asm__("x0") = code;'
               'register unsigned long r8 __asm__("x8") = 93;'
               '__asm__ volatile("svc #0" :: "r"(r0), "r"(r8) : "memory");',
    "riscv64": 'register unsigned long r0 __asm__("a0") = code;'
               'register unsigned long r7 __asm__("a7") = 93;'
               '__asm__ volatile("ecall" :: "r"(r0), "r"(r7) : "memory");',
}
VECTORS = [0, 1, 31, 63, 64, (1 << 31) - 1, 1 << 31, 1 << 63, (1 << 64) - 1]
RANDOM = random.Random(42)
VECTORS.extend(RANDOM.getrandbits(64) for _ in range(35))
SHIFT_SOURCES = {
    "x86_64": ("x86:LE:64:default", "movq %rdi, %rax\nshlq %cl, %rax\nretq"),
    "aarch64": ("AARCH64:LE:64:v8A", "lsl x0, x0, x3\nret"),
    "riscv64": ("RISCV:LE:64:default", "sll a0, a0, a3\nret"),
}
FIXTURES = (
    "addi", "slti", "sltiu", "xori", "ori", "andi", "slli", "srli", "srai",
    "add", "sub", "sll", "slt", "sltu", "xor", "srl", "sra", "or", "and",
)


def run(*command):
    subprocess.run(command, check=True)


def clang(arch, *options):
    run("clang", "--no-default-config", f"--target={arch}-linux-gnu", *options)


def executable(work, arch, name, body, *artifacts):
    harness = work / f"{name}.c"
    binary = work / name
    inputs = ", ".join(f"{value}UL" for value in VECTORS)
    harness.write_text(f"""
typedef unsigned long u64;
static const u64 vectors[] = {{ {inputs} }};
#define COUNT (sizeof(vectors) / sizeof(*vectors))
{body}
_Noreturn void _start(void) {{
    u64 code = check();
    {EXIT[arch]}
    __builtin_unreachable();
}}
""")
    flags = ["-mstackrealign"] if arch == "x86_64" else []
    clang(arch, "-fuse-ld=lld", "-nostdlib", "-static", "-ffreestanding", "-O2",
          *flags, str(harness), *artifacts, "-o", str(binary))
    run(*RUNNERS[arch], binary)


def translation_matrix(work):
    portable = ROOT / "examples" / "mix.pa"
    check = """
u64 mix(u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j)
            if (mix(vectors[i], vectors[j]) != ((vectors[i] * vectors[j]) ^ vectors[i]))
                return 1;
    return 0;
}
"""
    for source in ARCHES:
        assembly = work / f"mix-{source}.s"
        run(TOOL, portable, "--target", source, "-o", assembly)
        executable(work, source, f"portable-{source}", check, assembly)
        for target in ARCHES:
            artifact = work / f"mix-{source}-{target}.o"
            run(TOOL, assembly, "--from", source, "--args", "2",
                "--target", target, "--emit", "obj", "-o", artifact)
            executable(work, target, f"{source}-{target}", check, artifact)
    extra = work / "powerpc64.o"
    run(TOOL, portable, "--target", "powerpc64le-linux-gnu", "--emit", "obj", "-o", extra)
    header = subprocess.check_output(["llvm-readelf", "-h", extra], text=True)
    if "PowerPC64" not in header:
        raise RuntimeError("expected a PowerPC64 object")


def shift_edges(work, sleigh):
    check = """
u64 shift(u64, u64, u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j)
            if (shift(vectors[i], 0, 0, vectors[j]) != (vectors[i] << (vectors[j] & 63)))
                return 1;
    return 0;
}
"""
    for arch, (language, instructions) in SHIFT_SOURCES.items():
        assembly = work / f"shift-{arch}.s"
        assembly.write_text(f".text\n.globl shift\nshift:\n{instructions}\n")
        translated = work / f"shift-{arch}.o"
        run(TOOL, assembly, "--from", arch, "--args", "4", "--target", "x86_64",
            "--emit", "obj", "-o", translated)
        executable(work, "x86_64", f"shift-edge-{arch}", check, translated)
        if sleigh:
            check_pcode_shift(work, arch, language, assembly)


def check_pcode_shift(work, arch, language, assembly):
    import pypcode

    obj = work / "sleigh.o"
    raw = work / "sleigh.text"
    clang(arch, "-c", assembly, "-o", obj)
    run("llvm-objcopy", "--dump-section", f".text={raw}", obj)
    operations = pypcode.Context(language).translate(raw.read_bytes()).ops
    opcode = pypcode.OpCode
    masks = {("const", 63)}
    masked = set()
    shift_uses_mask = False
    for op in operations:
        inputs = [(value.space.name, value.offset) for value in op.inputs]
        if op.opcode == opcode.INT_SUB and inputs == [("const", 64), ("const", 1)]:
            masks.add((op.output.space.name, op.output.offset))
        if op.opcode == opcode.INT_AND and any(value in masks for value in inputs):
            masked.add((op.output.space.name, op.output.offset))
        if op.opcode == opcode.INT_LEFT and inputs[1] in masked:
            shift_uses_mask = True
    if not shift_uses_mask:
        raise RuntimeError(f"{arch}: SLEIGH did not produce a masked shift count")
    if operations[-1].opcode != opcode.RETURN:
        raise RuntimeError(f"{arch}: SLEIGH did not decode the function return")


def upstream_fixtures(work, data):
    if hashlib.sha256(data).hexdigest() != SHA256:
        raise ValueError("LLVM fixture SHA-256 mismatch")
    definitions = {
        name: (parameters, body)
        for name, parameters, body in re.findall(
            r"(?ms)^define i64 @([a-z0-9]+)\(([^\n]*)\) nounwind \{\n(.*?)^\}", data.decode()
        )
    }
    reference = work / "reference.ll"
    translated = work / "translated.ll"
    original_ir, lowered_ir, declarations, comparisons = [], [], [], []
    for name in FIXTURES:
        params, body = definitions[name]
        original = f"define i64 @{name}({params}) nounwind {{\n{body}}}\n"
        original_ir.append(original)
        ir = work / f"{name}.ll"
        assembly = work / f"{name}.s"
        ir.write_text(original)
        clang("riscv64", "-S", "-O2", "-Wno-override-module", "-fno-addrsig", "-fno-ident",
              ir, "-o", assembly)
        count = params.count("i64 ")
        lifted = subprocess.check_output([TOOL, assembly, "--from", "riscv64",
                                         "--args", str(count), "--emit", "ir"], text=True)
        lowered_ir.append(lifted.replace(f"@{name}(", f"@lifted_{name}(", 1))
        types = ", ".join(["u64"] * count)
        args = "a" if count == 1 else "a, b"
        if name in ("sll", "srl", "sra"):
            args = "a, b & 63"  # LLVM's upstream IR has out-of-range shift poison.
        declarations.extend([f"u64 {name}({types});", f"u64 lifted_{name}({types});"])
        comparisons.append(f"if ({name}({args}) != lifted_{name}({args})) return {len(comparisons) + 1};")
    reference.write_text("".join(original_ir))
    translated.write_text("".join(lowered_ir))
    check = "\n".join(declarations) + """
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j) {
            u64 a = vectors[i], b = vectors[j];
""" + "\n".join(comparisons) + """
        }
    return 0;
}
"""
    for arch in ARCHES:
        expected = work / f"reference-{arch}.o"
        actual = work / f"lifted-{arch}.o"
        for ir, obj in [(reference, expected), (translated, actual)]:
            clang(arch, "-c", "-O2", "-Wno-override-module", ir, "-o", obj)
        executable(work, arch, f"llvm-{arch}", check, expected, actual)


def diagnostics(work):
    bad = work / "bad.s"
    for arch, source, expected in [
        ("x86_64", "f:\n movq (%rdi), %rax\n ret\n", "line 2"),
        ("x86_64", "f:\n movq %rsi, %rax\n ret\n", "undefined register rsi"),
        ("x86_64", "f:\n movq %rdi, %rax\n addq $0xffffffff, %rax\n ret\n", "signed 32-bit"),
        ("aarch64", "f:\n mul x0, x0, #42\n ret\n", "<stdin>:2"),
        ("riscv64", "f:\n j somewhere\n ret\n", "line 2"),
        ("riscv64", "f:\n addi a0, a0, 2048\n ret\n", "<stdin>:2"),
        ("portable", ".func f()\n ret missing\n", "undefined register missing"),
        ("portable", ".func f()\n ret 0\n ret 1\n", "instruction after ret"),
    ]:
        bad.write_text(source)
        extra = [] if arch == "portable" else ["--from", arch, "--args", "1"]
        failed = subprocess.run([TOOL, bad, "--emit", "ir", *extra], capture_output=True, text=True)
        if failed.returncode != 1 or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"unexpected diagnostic for {source!r}: {failed.stderr}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    upstream = parser.add_mutually_exclusive_group()
    upstream.add_argument("--llvm-upstream", action="store_true", help="fetch the pinned LLVM fixture")
    upstream.add_argument("--llvm-file", type=Path, help="use a local copy of the pinned LLVM fixture")
    parser.add_argument("--sleigh", action="store_true", help="cross-check three shift encodings with pypcode")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-test-") as folder:
        work = Path(folder)
        diagnostics(work)
        translation_matrix(work)
        shift_edges(work, options.sleigh)
        print("Passed 9 native pairs, 3 portable targets, PowerPC64 code generation and 8 rejection cases.")
        print("Passed 3 native shift-count edge tests.")
        if options.sleigh:
            print("Passed 3 SLEIGH p-code shift and return checks.")
        if options.llvm_upstream or options.llvm_file:
            if options.llvm_file:
                data = options.llvm_file.read_bytes()
            else:
                with urlopen(UPSTREAM, timeout=30) as response:
                    data = response.read()
            upstream_fixtures(work, data)
            print(f"Passed {len(FIXTURES)} upstream LLVM fixtures on each of 3 Linux targets.")


if __name__ == "__main__":
    main()
