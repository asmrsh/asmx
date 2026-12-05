"""Compare compiler-generated x86-64 TLS with native TLS in translated objects."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run


MODELS = {
    "local-exec": ("r_x86_64_tpoff32",),
    "initial-exec": ("r_x86_64_gottpoff",),
    "global-dynamic": ("r_x86_64_tlsgd",),
    "local-dynamic": ("r_x86_64_tlsld", "r_x86_64_dtpoff32"),
}


def matrix(work, compiler, run_cross, gnu2=False, no_plt=False):
    c_file, harness = work / "tls.c", work / "pthread.c"
    c_file.write_text(SOURCE)
    harness.write_text(HARNESS)
    modes = ("global-dynamic",) if no_plt else ("global-dynamic", "local-dynamic") if gnu2 else MODELS
    levels = ("2",) if no_plt else ("0", "2")
    for mode in modes:
        for level in levels:
            name = f"{compiler}-{mode}-O{level}" + ("-gnu2" if gnu2 else "") + ("-no-plt" if no_plt else "")
            assembly = work / f"{name}.s"
            flags = (f"-O{level}", "-fPIC", f"-ftls-model={mode}", "-S", c_file, "-o", assembly)
            run(compiler, *(("-mtls-dialect=gnu2",) if gnu2 else ()), *(("-fno-plt",) if no_plt else ()), *flags)
            original = work / f"{name}-original.o"
            clang("x86_64", "-c", assembly, "-o", original)
            relocs = subprocess.check_output(("llvm-readelf", "-Wr", original), text=True).lower()
            expected = ("r_x86_64_gotpc32_tlsdesc", "r_x86_64_tlsdesc_call") if gnu2 else MODELS[mode]
            if any(not re.search(rf"\b{kind}\b", relocs) for kind in expected):
                raise AssertionError(f"missing expected relocations in {name}: {expected}")
            target_run(work, name + "-original", "x86_64", harness, original)
            dynamic = level == "2" and mode.endswith("-dynamic")
            if dynamic:
                target_run(work, name + "-original-late", "x86_64", harness, original, late=True)
            targets = (*DESTINATIONS, "thumbv7") if level == "2" and not no_plt else ("x86_64", "aarch64", "i386")
            for target in targets:
                artifact = work / f"{name}-{target}.o"
                run(TOOL, assembly, "--from", "x86_64", *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                symbols = subprocess.check_output(("llvm-readelf", "--symbols", "--wide", artifact), text=True)
                if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{symbol}$", symbols) for symbol in ("counter", "foreign")):
                    raise AssertionError(f"missing TLS definitions in {artifact.name}")
                if target == "x86_64" or run_cross and target in {"aarch64", "i386"}:
                    target_run(work, name, target, harness, artifact)
                    if dynamic:
                        target_run(work, name + "-late", target, harness, artifact, late=True)


def rejected(work):
    source = work / "wrong.s"
    for body, expected in (
        ("movl %fs:8,%eax\nretq", "unsupported x86-64 FS operand"),
        ("xorq %rax,%rax\nmovl %fs:(%rax),%eax\nretq", "no matching x86-64 TLS relocation"),
        ("subq $8,%rsp\ncallq __tls_get_addr@PLT\naddq $8,%rsp\nretq", "requires a descriptor in rdi"),
        ("subq $8,%rsp\nleaq x@TLSDESC(%rip),%rax\ncallq *y@TLSCALL(%rax)\naddq $8,%rsp\nretq",
         "requires a matching descriptor"),
        ("data16\nmovq %rdi,%rax\nretq", "unsupported"),
        ("subq $8,%rsp\nmovq %rdi,-8(%rsp)\nleaq x@TLSGD(%rip),%rdi\ncallq __tls_get_addr@PLT\n"
         "movq -8(%rsp),%rax\naddq $8,%rsp\nretq", "read of uninitialized stack data"),
        ("pushq %rax\npopq %rdx\npushq %rdx\npopq %rax\nretq", "read of undefined register rax"),
    ):
        source.write_text(".text\n.globl bad\nbad:\n" + body + '\n.section .tbss,"awT",@nobits\nx:\n.zero 4\n')
        result = subprocess.run((TOOL, source, "--from", "x86_64", "--args", "1", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


def packed(work):
    assembly, artifact = work / "packed-tls.s", work / "packed-tls.o"
    source, binary = work / "packed.c", work / "packed.run"
    assembly.write_text('''
.text
.globl read_tls_vector
read_tls_vector:
    movdqu %fs:wide@tpoff, %xmm0
    psrldq $8, %xmm0
    movq %xmm0, %rax
    retq
.section .tdata,"awT",@progbits
.p2align 4
.type wide,@object
wide:
    .quad 5, 19
.size wide, .-wide
.section .note.GNU-stack,"",@progbits
''')
    source.write_text("unsigned long read_tls_vector(void);\nint main(void){return read_tls_vector()!=19;}\n")
    run(TOOL, assembly, "--from", "x86_64", "--args", "0", "--target", "x86_64", "--emit", "obj", "-o", artifact)
    run("gcc", source, artifact, "-o", binary)
    run(binary)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gcc", action="store_true", help="include GCC's classic and GNU2 TLS dialects")
    parser.add_argument("--cross-libc", action="store_true", help="also execute i386 and AArch64 objects with libc")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-x64-tls-") as directory:
        work = Path(directory)
        matrix(work, "clang", args.cross_libc)
        matrix(work, "clang", args.cross_libc, no_plt=True)
        if args.gcc:
            matrix(work, "gcc", args.cross_libc)
            matrix(work, "gcc", args.cross_libc, no_plt=True)
            matrix(work, "gcc", args.cross_libc, gnu2=True)
        rejected(work)
        packed(work)
    print("Passed x86-64 ELF TLS relocation, threading, and late shared-library loading checks.")
