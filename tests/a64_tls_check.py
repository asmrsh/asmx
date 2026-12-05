"""Exercise AArch64 ELF TLS translation against compiler-generated input and native execution."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run

MODELS = {
    "local-exec": ("TLSLE_ADD_TPREL_HI12", "TLSLE_ADD_TPREL_LO12_NC"),
    "initial-exec": ("TLSIE_ADR_GOTTPREL_PAGE21", "TLSIE_LD64_GOTTPREL_LO12_NC"),
}
DESC = ("TLSDESC_ADR_PAGE21", "TLSDESC_LD64_LO12", "TLSDESC_ADD_LO12", "TLSDESC_CALL")
TRAD = ("TLSGD_ADR_PAGE21", "TLSGD_ADD_LO12_NC")
LD = ("TLSLD_ADR_PAGE21", "TLSLD_ADD_LO12_NC", "TLSLD_ADD_DTPREL_HI12", "TLSLD_ADD_DTPREL_LO12_NC")


def check_relocations(path, kinds):
    relocs = subprocess.check_output(("llvm-readelf", "-Wr", path), text=True)
    if any(not re.search(rf"\bR_AARCH64_{kind}\b", relocs) for kind in kinds):
        raise AssertionError(f"missing {kinds} in {path.name}:\n{relocs}")


def build(work, run_cross, compiler, flavor):
    c_file, harness = work / "tls.c", work / "pthread.c"
    c_file.write_text(SOURCE)
    harness.write_text(HARNESS)
    dynamic = TRAD if flavor == "trad" else DESC
    modes = {"global-dynamic": dynamic, "local-dynamic": dynamic}
    if flavor != "trad":
        modes = {**MODELS, **modes}
    for mode, kinds in modes.items():
        for level in ("0", "2"):
            name = f"{flavor}-{mode}-O{level}"
            assembly, original = work / f"{name}.s", work / f"{name}-source.o"
            run(*compiler, f"-O{level}", "-fPIC", f"-ftls-model={mode}", "-S", c_file, "-o", assembly)
            if flavor == "trad":
                run("aarch64-linux-gnu-as", "-o", original, assembly)
            else:
                run("clang", "--target=aarch64-linux-gnu", "-c", assembly, "-o", original)
            check_relocations(original, kinds)
            load_late = mode.endswith("-dynamic") and level == "2"
            if run_cross:
                target_run(work, name + "-original", "aarch64", harness, original)
                if load_late:
                    target_run(work, name + "-original-late", "aarch64", harness, original, late=True)
            targets = (*DESTINATIONS, "thumbv7") if level == "2" else ("x86_64", "aarch64", "i386")
            for target in targets:
                artifact = work / f"{name}-{target}.o"
                run(TOOL, assembly, "--from", "aarch64", *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                symbols = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{name}$", symbols) for name in ("counter", "foreign")):
                    raise AssertionError(f"missing TLS symbols in {artifact.name}")
                if target == "x86_64" or run_cross and target in {"aarch64", "i386"}:
                    target_run(work, name, target, harness, artifact)
                    if load_late:
                        target_run(work, name + "-late", target, harness, artifact, late=True)


def classic_module(work, run_cross):
    assembly = work / "local-dynamic.s"
    assembly.write_text("""
.text
.globl tls_member
tls_member:
    stp x29, x30, [sp, #-16]!
    adrp x0, :tlsldm:counter
    add x0, x0, :tlsldm_lo12_nc:counter
    bl __tls_get_addr
    add x1, x0, :dtprel_hi12:counter
    add x1, x1, :dtprel_lo12_nc:counter
    ldr w0, [x1]
    ldp x29, x30, [sp], #16
    ret
.section .tdata,"awT",%progbits
.p2align 2
.type counter,%object
counter:
    .word 77
.size counter, .-counter
.section .note.GNU-stack,"",%progbits
""")
    original, artifact = work / "local-dynamic-source.o", work / "local-dynamic.o"
    run("aarch64-linux-gnu-as", "-o", original, assembly)
    check_relocations(original, LD)
    run(TOOL, assembly, "--from", "aarch64", "--args", "0", "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "module.c", work / "module.run"
    harness.write_text("unsigned long tls_member(void);\nint main(void){return tls_member()!=77;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)
    if run_cross:
        run("aarch64-linux-gnu-gcc", harness, original, "-o", binary)
        run("qemu-aarch64", "-L", "/usr/aarch64-linux-gnu", binary)


def compact_tls(work):
    assembly = work / "compact.s"
    assembly.write_text('''
.text
.globl read_initial
read_initial:
    ldr x1, :gottprel:counter
    mrs x0, tpidr_el0
    ldr w0, [x0, x1]
    ret
.globl read_descriptor
read_descriptor:
    stp x29, x30, [sp, #-16]!
    adr x0, :tlsdesc:counter
    ldr x4, [x0]
    .tlsdesccall counter
    blr x4
    mrs x1, tpidr_el0
    ldr w0, [x1, x0]
    ldp x29, x30, [sp], #16
    ret
.section .tdata,"awT",%progbits
.p2align 2
.type counter,%object
counter:
    .word 87
.size counter, .-counter
.section .note.GNU-stack,"",%progbits
''')
    original, artifact = work / "compact-source.o", work / "compact.o"
    run("aarch64-linux-gnu-as", "-o", original, assembly)
    check_relocations(original, ("TLSIE_LD_GOTTPREL_PREL19", "TLSDESC_ADR_PREL21", "TLSDESC_CALL"))
    run(TOOL, assembly, "--from", "aarch64", "--signature", "read_initial=0", "--signature", "read_descriptor=0",
        "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "compact.c", work / "compact.run"
    harness.write_text("unsigned long read_initial(void),read_descriptor(void);\n"
                       "int main(void){return read_initial()!=87 || read_descriptor()!=87;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)


def rejected(work):
    source = work / "bad.s"
    cases = (
        ("mrs x8,tpidr_el0\nadd x8,x8,:tprel_lo12_nc:x\nret", "no matching high relocation"),
        ("adrp x0,:gottprel:x\nldr x0,[x0,:gottprel_lo12:y]\nret", "no matching high relocation"),
        ("adrp x0,:tlsdesc:x\nldr x1,[x0,:tlsdesc_lo12:x]\nadd x0,x0,:tlsdesc_lo12:x\n"
         ".tlsdesccall y\nblr x1\nret", "requires matching descriptor and resolver"),
        ("adrp x0,:tlsdesc:x\nmov x1,x0\nadd x0,x0,:tlsdesc_lo12:x\n.tlsdesccall x\nblr x1\nret",
         "requires matching descriptor and resolver"),
        (".tlsdesccall x\nadd x0,x0,#1\nblr x1\nret", "must be followed by BLR"),
    )
    for body, expected in cases:
        source.write_text(".text\n.globl bad\nbad:\n" + body +
                          '\n.section .tdata,"awT",%progbits\nx:\n.word 1\ny:\n.word 2\n')
        result = subprocess.run((TOOL, source, "--from", "aarch64", "--args", "1", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gcc", action="store_true", help="include GCC's descriptor and traditional TLS dialects")
    parser.add_argument("--cross-libc", action="store_true", help="execute original AArch64 and translated libc objects")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-a64-tls-") as directory:
        work = Path(directory)
        build(work, options.cross_libc, ("clang", "--target=aarch64-linux-gnu"), "clang")
        if options.gcc:
            build(work, options.cross_libc, ("aarch64-linux-gnu-gcc", "-mtls-dialect=desc"), "gcc")
            build(work, options.cross_libc, ("aarch64-linux-gnu-gcc", "-mtls-dialect=trad"), "trad")
            classic_module(work, options.cross_libc)
            compact_tls(work)
        rejected(work)
    print("Passed AArch64 Linux TLS translation, ELF relocation checks, and threaded shared-library execution.")
