"""Compare MIPS64 N64 TLS translation in both byte orders."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run
from tls_native import native_tls_execution, prepare_native_tls

ARCHES = ("mips64el", "mips64")
MODELS = {
    "local-exec": ("TLS_TPREL_HI16", "TLS_TPREL_LO16"),
    "initial-exec": ("TLS_GOTTPREL",),
    "global-dynamic": ("TLS_GD", "JALR"),
    "local-dynamic": ("TLS_LDM", "TLS_DTPREL_HI16", "TLS_DTPREL_LO16", "JALR"),
}


def verify_relocations(source, kinds):
    entries = subprocess.check_output(("llvm-readelf", "-Wr", source), text=True)
    if any(not re.search(rf"\bR_MIPS_{kind}\b", entries) for kind in kinds):
        raise AssertionError(f"missing {kinds} in {source.name}:\n{entries}")


def compiler_matrix(root, cross_libc):
    for arch in ARCHES:
        work = root / arch
        work.mkdir()
        source, harness = work / "tls.c", work / "pthread.c"
        source.write_text(SOURCE)
        harness.write_text(HARNESS)
        prepare_native_tls(work, arch)
        opposite = "mips64" if arch == "mips64el" else "mips64el"
        cross_endian = work / "cross-endian"
        cross_endian.mkdir()
        prepare_native_tls(cross_endian, opposite, swap_guest_words=True)
        for mode, kinds in MODELS.items():
            for level, large_got in (("0", False), ("2", False), ("2", True)):
                name = f"{mode}-O{level}" + ("-mxgot" if large_got else "")
                got_flag = ("-mxgot",) if large_got else ()
                relocations = kinds
                if mode.endswith("-dynamic"):
                    relocations += ("CALL_HI16", "CALL_LO16") if large_got else ("CALL16",)
                assembly, original = work / f"{name}.s", work / f"{name}-source.o"
                clang(arch, f"-ftls-model={mode}", f"-O{level}", *got_flag, "-S", source, "-o", assembly, mips_pic=True)
                clang(arch, "-c", assembly, "-o", original, mips_pic=True)
                verify_relocations(original, relocations)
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
                        target_run(work, name, target, harness, artifact, big_endian=arch == "mips64")
                        if level == "2" and mode.endswith("-dynamic"):
                            target_run(work, name + "-late", target, harness, artifact, late=True,
                                       big_endian=arch == "mips64")
                if level == "2" and not large_got:
                    translated = work / f"{name}-opposite.s"
                    reassembled = work / f"{name}-opposite.o"
                    run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", opposite, "--emit", "asm",
                        "-o", translated)
                    clang(opposite, "-c", translated, "-o", reassembled, mips_pic=True)
                    native_tls_execution(cross_endian, opposite, name, reassembled)



def reject_invalid_sequences(work):
    source = work / "invalid-tls.s"
    prefix = ".abicalls\n.text\n.set noreorder\n.set noat\n.globl probe\nprobe:\n"
    gp = ("lui $1,%hi(%neg(%gp_rel(probe)))\n"
          "daddu $1,$1,$25\ndaddiu $2,$1,%lo(%neg(%gp_rel(probe)))\n")
    call = ".reloc .Lcall, R_MIPS_JALR, __tls_get_addr\n.Lcall:\njalr $25\n"
    prologue = "daddiu $sp,$sp,-16\nsd $ra,8($sp)\n"
    epilogue = "ld $ra,8($sp)\njr $ra\ndaddiu $sp,$sp,16\n"
    data = '.section .tdata,"awT",@progbits\nx:\n.word 3\ny:\n.word 4\n'
    cases = (
        ("rdhwr $2,$2\njr $ra\nnop\n", "supports only RDHWR hardware register 29"),
        ("lui $1,%tprel_hi(x)\ndaddiu $2,$1,%tprel_lo(y)\njr $ra\nnop\n",
         "requires its matching high part and base"),
        ("lui $1,%tprel_hi(x)\nlw $2,%tprel_lo(x)($1)\njr $ra\nnop\n",
         "requires its matching high part and base"),
        ("ld $2,%gottprel(x)($4)\njr $ra\nnop\n", "requires a proven N64 GOT base"),
        (prologue + gp + call + "daddiu $4,$2,%tlsgd(x)\n" + epilogue,
         "requires the resolver address in $25"),
        (prologue + gp + "ld $25,%call_lo(__tls_get_addr)($2)\n" + call + "nop\n" + epilogue,
         "CALL_LO requires its matching CALL_HI"),
        (prologue + gp + "ld $25,%call16(__tls_get_addr)($2)\n" + call + "nop\n" + epilogue,
         "requires a descriptor in $4 after its delay slot"),
        (prologue + gp + "ld $25,%call16(__tls_get_addr)($2)\n"
         "daddiu $4,$2,%tlsgd(x)\n" + call + "move $25,$4\n" + epilogue,
         "delay slot overwrites the N64 entry register"),
    )
    for arch in ARCHES:
        for body, expected in cases:
            source.write_text(prefix + body + data)
            result = subprocess.run((TOOL, source, "--from", arch, "--args", "1", "--emit", "ir"),
                                    capture_output=True, text=True)
            if result.returncode == 0 or expected not in result.stderr:
                raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    config = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-tls-") as directory:
        work = Path(directory)
        reject_invalid_sequences(work)
        compiler_matrix(work, config.cross_libc)
    print("Passed MIPS64 N64 TLS in both byte orders, QEMU comparisons, and threaded library loading.")
