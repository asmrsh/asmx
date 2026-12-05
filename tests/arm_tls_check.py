"""Compare classic ARM ELF32 TLS in ARM and Thumb state."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import EXIT, TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run
from tls_native import (
    ADDRESS_RESOLVER, ARM_READ_TP, THREAD_POINTER, TLS_LAYOUT, native_tls_execution, prepare_native_tls,
)

MODES = {
    "local-exec": "R_ARM_TLS_LE32",
    "initial-exec": "R_ARM_TLS_IE32",
    "global-dynamic": "R_ARM_TLS_GD32",
    "local-dynamic": "R_ARM_TLS_GD32",
}


def compiler_matrix(root, cross_libc):
    for arch in ("armv7", "thumbv7"):
        work = root / arch
        work.mkdir()
        flags = ("-mthumb",) if arch == "thumbv7" else ("-marm",)
        source, harness = work / "tls.c", work / "pthread.c"
        source.write_text(SOURCE)
        harness.write_text(HARNESS)
        prepare_native_tls(work, "armv7")
        opposite = "armv7" if arch == "thumbv7" else "thumbv7"
        opposite_flags = ("-marm",) if arch == "thumbv7" else ("-mthumb",)
        for mode, kind in MODES.items():
            for level in ("0", "2"):
                name = f"{mode}-O{level}"
                assembly, original = work / f"{name}.s", work / f"{name}-source.o"
                clang("armv7", *flags, f"-ftls-model={mode}", "-fPIC", f"-O{level}", "-S", source, "-o", assembly)
                clang("armv7", *flags, "-c", assembly, "-o", original)
                entries = subprocess.check_output(("llvm-readelf", "-Wr", original), text=True)
                if not re.search(rf"\b{kind}\b", entries):
                    raise AssertionError(entries)
                native_tls_execution(work, "armv7", name + "-source", original)
                targets = (*DESTINATIONS, "thumbv7") if level == "2" else ("x86_64", arch, "i386", "aarch64")
                for target in targets:
                    artifact = work / f"{name}-{target}.o"
                    run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                    exports = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                    if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{symbol}$", exports) for symbol in ("counter", "foreign")):
                        raise AssertionError(f"missing TLS symbols in {artifact.name}")
                    if target == arch:
                        native_tls_execution(work, "armv7", name + "-translated", artifact)
                    if target == "x86_64" or cross_libc and target in {"i386", "aarch64"}:
                        target_run(work, name, target, harness, artifact)
                        if level == "2" and mode.endswith("-dynamic"):
                            target_run(work, name + "-late", target, harness, artifact, late=True)
                if level == "2":
                    asm = work / f"{name}-opposite.s"
                    artifact = work / f"{name}-opposite.o"
                    run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", opposite, "--emit", "asm", "-o", asm)
                    clang("armv7", *opposite_flags, "-c", asm, "-o", artifact)
                    native_tls_execution(work, "armv7", name + "-opposite", artifact)


# The LDM addend follows LLVM's lld/test/ELF/arm-tls-ldm32.s. Execute the
# actual resolver and module-offset load in addition to checking the relocations.
HANDWRITTEN = """
.syntax unified
.text
.arm
.globl probe
.type probe,%function
probe:
    push {r4, lr}
    ldr r0, .Ldescriptor
.Lpc:
    add r0, pc, r0
    bl __tls_get_addr
    ldr r4, .Loffset
    add r0, r0, r4
    add r0, r0, #4
    sub r0, r0, #4
    str r0, [sp, #-8]!
    ldr r1, [sp], #8
    ldr r4, [r1]
    bl __aeabi_read_tp
    ldr r1, .Llocal
    cmp r4, #41
    ldreq r1, .Llocal
    ldr r0, [r0, r1]
    add r0, r0, r4
    pop {r4, pc}
.p2align 2
.Ldescriptor: .word counter(TLSLDM) + (. - .Lpc - 8)
.Loffset: .word counter(TLSLDO)+4
.Llocal:
    .long counter(TPOFF)
.size probe, .-probe
.section .tdata,"awT",%progbits
.p2align 3
.globl counter
.type counter,%object
counter:
    .long 7, 41
.size counter, .-counter
.section .note.GNU-stack,"",%progbits
"""


def handwritten(work):
    source, obj, translated = (work / name for name in ("local.s", "local.o", "local-x86.o"))
    source.write_text(HANDWRITTEN)
    clang("armv7", "-c", source, "-o", obj)
    entries = subprocess.check_output(("llvm-readelf", "-Wr", obj), text=True)
    for kind in ("R_ARM_TLS_LDM32", "R_ARM_TLS_LDO32", "R_ARM_TLS_LE32"):
        if kind not in entries:
            raise AssertionError(entries)
    run(TOOL, source, "--from", "armv7", "--signature", "probe=0", "--target", "x86_64",
        "--emit", "obj", "-o", translated)
    harness, executable = work / "manual.c", work / "manual"
    harness.write_text("unsigned long probe(void);\nint main(void){return probe()!=48;}\n")
    run("clang", translated, harness, "-o", executable)
    run(executable)
    write_tp, read_tp, bias = THREAD_POINTER["armv7"]
    native = work / "manual-native.c"
    native.write_text(ARM_READ_TP + ADDRESS_RESOLVER.substitute(read_tp=read_tp, dtv_bias=bias) + f"""
    static unsigned block[] __attribute__((aligned(8))) = {{0, 0, 7, 41}};
    unsigned probe(void);
    void _start(void) {{
        __asm__ volatile ("{write_tp}" : : "r"(block) : "r0", "r7", "cc", "memory");
        unsigned code = probe() != 48;
        {EXIT["armv7"]}
        __builtin_unreachable();
    }}
    """)
    (work / "tls.ld").write_text(TLS_LAYOUT)
    clang("armv7", "-ffreestanding", "-fno-pic", "-O2", "-c", native, "-o", work / "native-tls.o")
    native_tls_execution(work, "armv7", "local-source", obj)
    arm_obj = work / "local-translated.o"
    run(TOOL, source, "--from", "armv7", "--signature", "probe=0", "--target", "thumbv7",
        "--emit", "obj", "-o", arm_obj)
    native_tls_execution(work, "armv7", "local-translated", arm_obj)
    thumb_source = HANDWRITTEN.replace(".arm\n", ".thumb\n").replace("probe:\n", ".thumb_func\nprobe:\n")
    thumb_source = thumb_source.replace("add r0, pc, r0", "add r0, pc").replace("(. - .Lpc - 8)", "(. - .Lpc - 4)")
    source.write_text(thumb_source.replace("    ldreq", "    it eq\n    ldreq"))
    clang("armv7", "-mthumb", "-c", source, "-o", obj)
    native_tls_execution(work, "armv7", "local-thumb-source", obj)
    run(TOOL, source, "--from", "thumbv7", "--signature", "probe=0", "--target", "armv7",
        "--emit", "obj", "-o", arm_obj)
    native_tls_execution(work, "armv7", "local-thumb-translated", arm_obj)
    failures = (
        ("(. - .Lpc - 8)", "(. - .Lpc - 4)", "requires the matching relocated literal"),
        ("    bl __tls_get_addr", "    mov r0, #0\n    bl __tls_get_addr", "requires a proven descriptor"),
        ("counter(TLSLDO)+4", "foreign(TLSLDO)+4", "requires a definition in this module"),
        ("    ldr r4, [r1]", "    ldr r4, [r2]", "requires a proven TLS pointer"),
        ("counter(TLSLDO)+4", "1234", "each ARMv7 TLS literal must have a supported ELF relocation"),
    )
    for old, new, expected in failures:
        source.write_text(HANDWRITTEN.replace(old, new, 1))
        result = subprocess.run((TOOL, source, "--from", "armv7", "--signature", "probe=0", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


def mixed_guest_memory(work):
    source = work / "mixed.s"
    source.write_text("""
.syntax unified
.text
.thumb
.globl mixed
.thumb_func
mixed:
    ldr r1, [r0]
    mrc p15, #0, r2, c13, c0, #3
    ldr r3, .Loffset
    ldr r0, [r2, r3]
    add r0, r1
    bx lr
.p2align 2
.Loffset: .word word(TPOFF)
.size mixed, .-mixed
.section .tdata,"awT",%progbits
.p2align 2
word:
    .long 17
.section .note.GNU-stack,"",%progbits
""")
    obj, harness, binary = work / "mixed.o", work / "mixed.c", work / "mixed"
    run(TOOL, source, "--from", "thumbv7", "--args", "1", "--arm-memory", "--target", "x86_64",
        "--emit", "obj", "-o", obj)
    harness.write_text("unsigned long mixed(unsigned long, unsigned long);\n"
                       "int main(void){unsigned words[2]={3,24};return mixed(4,(unsigned long)words)!=41;}\n")
    run("clang", harness, obj, "-o", binary)
    run(binary)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    config = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-arm-tls-") as directory:
        work = Path(directory)
        handwritten(work)
        mixed_guest_memory(work)
        compiler_matrix(work, config.cross_libc)
    print("Passed ARM and Thumb TLS relocations, original and reassembled QEMU execution, and threaded library loading.")
