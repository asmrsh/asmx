"""Compare RISC-V ELF TLS relocations and native versus translated execution."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run
from tls_native import native_tls_execution, prepare_native_tls

MODELS = {
    "local-exec": ("TPREL_HI20", "TPREL_ADD", "TPREL_LO12_I", "TPREL_LO12_S"),
    "initial-exec": ("TLS_GOT_HI20", "PCREL_LO12_I"),
    "global-dynamic": ("TLS_GD_HI20", "PCREL_LO12_I"),
    "local-dynamic": ("TLS_GD_HI20", "PCREL_LO12_I"),
}
DESCRIPTOR = ("TLSDESC_HI20", "TLSDESC_LOAD_LO12", "TLSDESC_ADD_LO12", "TLSDESC_CALL")

def verify_relocations(source, expected):
    records = subprocess.check_output(("llvm-readelf", "-Wr", source), text=True)
    if any(not re.search(rf"\bR_RISCV_{kind}\b", records) for kind in expected):
        raise AssertionError(f"missing {expected} in {source.name}:\n{records}")


def compiler_matrix(work, cross_libc, arch="riscv64"):
    c_file, harness = work / "tls.c", work / "pthread.c"
    c_file.write_text(SOURCE)
    harness.write_text(HARNESS)
    prepare_native_tls(work, arch)
    for dialect, modes in (("trad", MODELS), ("desc", {"global-dynamic": DESCRIPTOR, "local-dynamic": DESCRIPTOR})):
        for mode, kinds in modes.items():
            for level in ("0", "2"):
                name = f"{dialect}-{mode}-O{level}"
                assembly, original = work / f"{name}.s", work / f"{name}-source.o"
                clang(arch, f"-O{level}", "-fPIC", f"-mtls-dialect={dialect}", f"-ftls-model={mode}",
                      "-S", c_file, "-o", assembly)
                clang(arch, "-c", assembly, "-o", original)
                verify_relocations(original, kinds)
                native_tls_execution(work, arch, name + "-source", original)
                all_targets = tuple(dict.fromkeys((*DESTINATIONS, "thumbv7", arch)))
                targets = all_targets if level == "2" else ("x86_64", "i386", "aarch64", arch)
                for target in targets:
                    artifact = work / f"{name}-{target}.o"
                    run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                    symbols = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                    if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{symbol}$", symbols) for symbol in ("counter", "foreign")):
                        raise AssertionError(f"missing TLS symbols in {artifact.name}")
                    if target == arch:
                        native_tls_execution(work, arch, name + "-translated", artifact)
                    if target == "x86_64" or cross_libc and target in {"aarch64", "i386"}:
                        target_run(work, name, target, harness, artifact)
                        if level == "2" and mode.endswith("-dynamic"):
                            target_run(work, name + "-late", target, harness, artifact, late=True)


def rejected(work, arch="riscv64"):
    source = work / "bad.s"
    cases = (
        ("lui a0,%tprel_hi(x)\nlw a0,%tprel_lo(x)(a0)\nret", "requires a matching TPREL_ADD"),
        ("lui a0,%tprel_hi(x)\nadd a0,a0,tp,%tprel_add(y)\nret", "requires the matching TPREL_HI20"),
        (".Lx:\nauipc a0,%tls_ie_pcrel_hi(x)\n.Ly:\nauipc a1,%tls_ie_pcrel_hi(y)\n"
         "ld a0,%pcrel_lo(.Ly)(a0)\nret", "requires a matching high and opcode"),
        (".Lx:\nauipc a0,%tlsdesc_hi(x)\nld a1,%tlsdesc_load_lo(.Lx)(a0)\n"
         "addi a0,a0,%tlsdesc_add_lo(.Lx)\njalr t0,0(a2),%tlsdesc_call(.Lx)\nret",
         "requires matching descriptor, resolver and anchor"),
        ("la.tls.ie a0,x\nret", "read of undefined register reg10"),
        ("li a0,0\nadd a0,a0,tp\nret", "requires a proven TP-relative offset"),
    )
    for body, expected in cases:
        if arch == "riscv32":
            body = body.replace("\nld ", "\nlw ")
        source.write_text(".text\n.globl bad\nbad:\n" + body +
                          '\n.section .tdata,"awT",@progbits\nx:\n.word 1\ny:\n.word 2\n')
        result = subprocess.run((TOOL, source, "--from", arch, "--args", "0", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


def handwritten(work, arch="riscv64"):
    assembly, original, artifact = (work / file for file in ("handwritten.s", "handwritten-rv.o", "handwritten-x64.o"))
    assembly.write_text('''
.text
.option push
.option norelax
.globl read_ie
read_ie:
    la.tls.ie t0, counter
    mv t1, tp
    add t0, t0, t1
    lwu a0, 0(t0)
    ret
.globl read_gd
read_gd:
    addi sp, sp, -16
    sd ra, 8(sp)
    la.tls.gd a0, counter
    call __tls_get_addr
    lwu a0, 0(a0)
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
.globl read_desc
read_desc:
.Ldescriptor:
    auipc t2, %tlsdesc_hi(counter)
    addi a0, t2, %tlsdesc_add_lo(.Ldescriptor)
    ld t1, %tlsdesc_load_lo(.Ldescriptor)(t2)
    jalr t0, 0(t1), %tlsdesc_call(.Ldescriptor)
    add a0, a0, tp
    lwu a0, 0(a0)
    ret
.option pop
.section .tdata,"awT",@progbits
.p2align 2
.type counter,@object
counter:
    .word 39
.size counter, .-counter
.section .note.GNU-stack,"",@progbits
''')
    if arch == "riscv32":
        assembly.write_text(assembly.read_text().replace("    ld ", "    lw ").replace("    lwu ", "    lw ")
                            .replace("    sd ", "    sw "))
    clang(arch, "-c", assembly, "-o", original)
    verify_relocations(original, (*MODELS["initial-exec"], *MODELS["global-dynamic"], *DESCRIPTOR))
    run(TOOL, assembly, "--from", arch, "--signature", "read_ie=0", "--signature", "read_gd=0",
        "--signature", "read_desc=0", "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "handwritten.c", work / "handwritten.run"
    harness.write_text("unsigned read_ie(void),read_gd(void),read_desc(void);\n"
                       "int main(void){return read_ie()!=39 || read_gd()!=39 || read_desc()!=39;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--arch", choices=("riscv32", "riscv64"), default="riscv64")
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-rv-tls-") as directory:
        work = Path(directory)
        compiler_matrix(work, args.cross_libc, args.arch)
        handwritten(work, args.arch)
        rejected(work, args.arch)
    print(f"Passed {args.arch} ELF TLS relocations, native and translated execution, and threaded library loading.")
