"""Compare PowerPC64 ELFv2 TLS translation in both byte orders."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run
from tls_native import native_tls_execution, prepare_native_tls

ARCHES = ("powerpc64le", "powerpc64")
MODELS = {
    "local-exec": ("TPREL16_HA", "TPREL16_LO"),
    "initial-exec": ("GOT_TPREL16_HA", "GOT_TPREL16_LO_DS", "TLS"),
    "global-dynamic": ("GOT_TLSGD16_HA", "GOT_TLSGD16_LO", "TLSGD", "REL24"),
    "local-dynamic": ("GOT_TLSLD16_HA", "GOT_TLSLD16_LO", "TLSLD", "DTPREL16_HA", "DTPREL16_LO", "REL24"),
}


def verify_relocations(source, kinds):
    entries = subprocess.check_output(("llvm-readelf", "-Wr", source), text=True)
    if any(not re.search(rf"\bR_PPC64_{kind}\b", entries) for kind in kinds):
        raise AssertionError(f"missing {kinds} in {source.name}:\n{entries}")


def compiler_matrix(root, cross_libc):
    for arch in ARCHES:
        work = root / arch
        work.mkdir()
        source, harness = work / "tls.c", work / "pthread.c"
        source.write_text(SOURCE)
        harness.write_text(HARNESS)
        prepare_native_tls(work, arch)
        for mode, kinds in MODELS.items():
            for level in ("0", "2"):
                name = f"{mode}-O{level}"
                assembly, original = work / f"{name}.s", work / f"{name}-source.o"
                clang(arch, f"-ftls-model={mode}", "-fPIC", f"-O{level}", "-S", source, "-o", assembly)
                clang(arch, "-c", assembly, "-o", original)
                verify_relocations(original, kinds)
                native_tls_execution(work, arch, name + "-source", original)
                targets = (*DESTINATIONS, "thumbv7") if level == "2" else ("x86_64", arch, "i386", "aarch64")
                for target in targets:
                    artifact = work / f"{name}-{target}.o"
                    run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                    exports = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                    if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{symbol}$", exports) for symbol in ("counter", "foreign")):
                        raise AssertionError(f"missing TLS symbols in {artifact.name}")
                    if target == arch:
                        native_tls_execution(work, arch, name + "-translated", artifact)
                    if target == "x86_64" or cross_libc and target in {"i386", "aarch64"}:
                        target_run(work, name, target, harness, artifact, big_endian=arch == "powerpc64")
                        if level == "2" and mode.endswith("-dynamic"):
                            target_run(work, name + "-late", target, harness, artifact, late=True,
                                       big_endian=arch == "powerpc64")


def handwritten(work):
    assembly, original, artifact = (work / name for name in ("manual.s", "manual-ppc.o", "manual-x64.o"))
    assembly.write_text('''
.abiversion 2
.text
.globl short_le
short_le:
    lwz 3,word@tprel(13)
    blr
.globl via_got
via_got:
    ld 0,word@got@tprel(2)
    add 3,0,word@tls
    lwz 3,0(3)
    blr
.globl via_module
via_module:
    mflr 0
    stdu 1,-32(1)
    std 0,48(1)
    addi 3,2,word@got@tlsld
    bl __tls_get_addr(word@tlsld)
    nop
    ld 4,word@got@dtprel(2)
    add 3,3,4
    lwz 3,0(3)
    addi 1,1,32
    ld 0,16(1)
    mtlr 0
    blr
.globl via_notoc
via_notoc:
    mflr 0
    stdu 1,-32(1)
    std 0,48(1)
    addi 3,2,word@got@tlsgd
    bl __tls_get_addr@notoc(word@tlsgd)
    lwz 3,0(3)
    addi 1,1,32
    ld 0,16(1)
    mtlr 0
    blr
.section .tdata,"awT",@progbits
.p2align 2
.type word,@object
word:
    .long 17
.size word, .-word
.section .note.GNU-stack,"",@progbits
''')
    clang("powerpc64le", "-c", assembly, "-o", original)
    verify_relocations(original, ("TPREL16", "GOT_TPREL16_DS", "TLS", "GOT_TLSLD16", "GOT_DTPREL16_DS", "REL24_NOTOC"))
    run(TOOL, assembly, "--from", "powerpc64le", "--signature", "short_le=0", "--signature", "via_got=0",
        "--signature", "via_module=0", "--signature", "via_notoc=0", "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "manual.c", work / "manual.run"
    harness.write_text("unsigned long short_le(void),via_got(void),via_module(void),via_notoc(void);\n"
                       "int main(void){return short_le()!=17 || via_got()!=17 || via_module()!=17 || via_notoc()!=17;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)


def rejected(work):
    source = work / "bad.s"
    prologue = "mflr 0\nstdu 1,-32(1)\nstd 0,48(1)\n"
    epilogue = "\naddi 1,1,32\nld 0,16(1)\nmtlr 0\nblr"
    cases = (
        ("addis 3,13,x@tprel@ha\nlwz 3,y@tprel@l(3)\nblr", "has no matching high relocation"),
        ("ld 3,x@got@tprel(2)\nadd 3,3,y@tls\nblr", "has no matching TLS offset"),
        ("ld 0,x@got@tprel(2)\nlwzx 3,0,x@tls\nblr", "invalid PowerPC64 TLS indexed offset register"),
        (prologue + "addi 3,2,x@got@tlsgd\nbl __tls_get_addr(y@tlsgd)\nnop" + epilogue,
         "requires the matching descriptor"),
        (prologue + "addi 3,2,x@got@tlsgd\nbl __tls_get_addr@notoc(x@tlsgd)\n"
         "ld 3,x@got@tprel(2)\nlwzx 3,3,x@tls" + epilogue, "requires restoring r2"),
        ("addis 3,3,x@dtprel@ha\nlwz 3,x@dtprel@l(3)\nblr", "requires a module base"),
        ("ld 3,x@got@tprel(2)\nblr", "read of undefined register r3"),
    )
    for body, expected in cases:
        source.write_text(".abiversion 2\n.text\n.globl bad\nbad:\n" + body +
                          '\n.section .tdata,"awT",@progbits\nx:\n.long 3\ny:\n.long 4\n')
        result = subprocess.run((TOOL, source, "--from", "powerpc64le", "--args", "1", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    config = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-power-tls-") as directory:
        work = Path(directory)
        compiler_matrix(work, config.cross_libc)
        handwritten(work)
        rejected(work)
    print("Passed PowerPC64 ELFv2 TLS in both byte orders, QEMU comparisons, and threaded library loading.")
