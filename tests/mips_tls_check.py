"""Compare MIPS ELF TLS translation in both byte orders."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, INTEGER_OPTIONS, OPTIONS, SOURCE, target_run
from mips_o32_check import ARCHES as O32_ARCHES, DESTINATIONS as O32_TARGETS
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


def compiler_matrix(root, cross_libc, o32):
    arches = O32_ARCHES if o32 else ARCHES
    options = INTEGER_OPTIONS if o32 else OPTIONS
    fp_flags = ("-DASMX_TLS_INTEGER_ONLY",) if o32 else ()
    optimized_targets = O32_TARGETS if o32 else (*DESTINATIONS, "thumbv7")
    for arch in arches:
        work = root / arch
        work.mkdir()
        source, harness = work / "tls.c", work / "pthread.c"
        source.write_text(SOURCE)
        harness.write_text(HARNESS)
        prepare_native_tls(work, arch, integer_only=o32)
        opposite = next(other for other in arches if other != arch)
        big = arch in {"mips", "mips64"}
        cross_endian = work / "cross-endian"
        cross_endian.mkdir()
        prepare_native_tls(cross_endian, opposite, swap_guest_words=True, integer_only=o32)
        for mode, kinds in MODELS.items():
            for level, large_got in (("0", False), ("2", False), ("2", True)):
                name = f"{mode}-O{level}" + ("-mxgot" if large_got else "")
                got_flag = ("-mxgot",) if large_got else ()
                relocations = kinds
                if mode.endswith("-dynamic"):
                    relocations += (("CALL_HI16", "CALL_LO16") if large_got
                                    else ("(?:CALL16|GOT16)",) if o32 else ("CALL16",))
                assembly, original = work / f"{name}.s", work / f"{name}-source.o"
                clang(arch, f"-ftls-model={mode}", f"-O{level}", *got_flag, *fp_flags, "-S", source, "-o", assembly, mips_pic=True)
                clang(arch, "-c", assembly, "-o", original, mips_pic=True)
                verify_relocations(original, relocations)
                native_tls_execution(work, arch, name + "-source", original)
                targets = optimized_targets if level == "2" else ("x86_64", arch, "i386", "aarch64")
                for target in targets:
                    artifact = work / f"{name}-{target}.o"
                    run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
                    exports = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                    if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{symbol}$", exports) for symbol in ("counter", "foreign")):
                        raise AssertionError(f"missing TLS symbols in {artifact.name}")
                    if target == arch:
                        native_tls_execution(work, arch, name + "-translated", artifact)
                    if target == "x86_64" or cross_libc and target in {"i386", "aarch64"}:
                        target_run(work, name, target, harness, artifact, big_endian=big, integer_only=o32)
                        if level == "2" and mode.endswith("-dynamic"):
                            target_run(work, name + "-late", target, harness, artifact, late=True,
                                       big_endian=big, integer_only=o32)
                if level == "2" and not large_got:
                    translated = work / f"{name}-opposite.s"
                    reassembled = work / f"{name}-opposite.o"
                    run(TOOL, assembly, "--from", arch, *options, "--target", opposite, "--emit", "asm",
                        "-o", translated)
                    clang(opposite, "-c", translated, "-o", reassembled, mips_pic=True)
                    native_tls_execution(cross_endian, opposite, name, reassembled)



        if o32:
            # O32 may load the resolver address via R_MIPS_GOT16, as well as CALL16.
            original = work / "global-dynamic-O0.s"
            assembly = work / "global-dynamic-got16.s"
            assembly.write_text(original.read_text().replace("%call16(__tls_get_addr)", "%got(__tls_get_addr)"))
            obj = assembly.with_suffix(".o")
            clang(arch, "-c", assembly, "-o", obj, mips_pic=True)
            if not re.search(r"(?m)\bR_MIPS_GOT16\b[^\n]*\b__tls_get_addr$", subprocess.check_output(
                    ("llvm-readelf", "-Wr", obj), text=True)):
                raise AssertionError("expected an O32 GOT16 relocation for __tls_get_addr")
            native_tls_execution(work, arch, assembly.stem + "-source", obj)
            translated = work / (assembly.stem + "-translated.o")
            run(TOOL, assembly, "--from", arch, *options, "--target", arch, "--emit", "obj", "-o", translated)
            native_tls_execution(work, arch, assembly.stem + "-translated", translated)


def reject_invalid_sequences(work, arches):
    source = work / "invalid-tls.s"
    prefix = ".abicalls\n.text\n.set noreorder\n.set noat\n.globl probe\nprobe:\n"
    call = ".reloc .Lcall, R_MIPS_JALR, __tls_get_addr\n.Lcall:\njalr $25\n"
    data = '.section .tdata,"awT",@progbits\nx:\n.word 3\ny:\n.word 4\n'
    for arch in arches:
        o32 = arch in O32_ARCHES
        abi = "O32" if o32 else "N64"
        add, load = ("addiu", "lw") if o32 else ("daddiu", "ld")
        if o32:
            prologue = ("lui $2,%hi(_gp_disp)\naddiu $2,$2,%lo(_gp_disp)\naddu $2,$2,$25\n"
                        "addiu $sp,$sp,-24\nsw $ra,20($sp)\n")
            epilogue = "lw $ra,20($sp)\njr $ra\naddiu $sp,$sp,24\n"
        else:
            prologue = ("daddiu $sp,$sp,-16\nsd $ra,8($sp)\n"
                        "lui $1,%hi(%neg(%gp_rel(probe)))\ndaddu $1,$1,$25\n"
                        "daddiu $2,$1,%lo(%neg(%gp_rel(probe)))\n")
            epilogue = "ld $ra,8($sp)\njr $ra\ndaddiu $sp,$sp,16\n"
        resolver = f"{load} $25,%call16(__tls_get_addr)($2)\n"
        descriptor = f"{add} $4,$2,%tlsgd(x)\n"
        cases = (
            ("rdhwr $2,$2\njr $ra\nnop\n", "supports only RDHWR hardware register 29"),
            (f"lui $1,%tprel_hi(x)\n{add} $2,$1,%tprel_lo(y)\njr $ra\nnop\n",
             "requires its matching high part and base"),
            ("lui $1,%tprel_hi(x)\nlw $2,%tprel_lo(x)($1)\njr $ra\nnop\n",
             "requires its matching high part and base"),
            (f"{load} $2,%gottprel(x)($4)\njr $ra\nnop\n", f"requires a proven {abi} GOT base"),
            (prologue + call + descriptor + epilogue, "requires the resolver address in $25"),
            (prologue + f"{load} $25,%call_lo(__tls_get_addr)($2)\n" + call + "nop\n" + epilogue,
             "CALL_LO requires its matching CALL_HI"),
            (prologue + resolver + call + "nop\n" + epilogue, "requires a descriptor in $4 after its delay slot"),
            (prologue + resolver + descriptor + call + "move $25,$4\n" + epilogue,
             f"delay slot overwrites the {abi} entry register"),
        )
        for body, expected in cases:
            source.write_text(prefix + body + data)
            result = subprocess.run((TOOL, source, "--from", arch, "--args", "1", "--emit", "ir"),
                                    capture_output=True, text=True)
            if result.returncode == 0 or expected not in result.stderr:
                raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    parser.add_argument("--o32", action="store_true", help="test both MIPS32 O32 byte orders")
    config = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-tls-") as directory:
        work = Path(directory)
        reject_invalid_sequences(work, O32_ARCHES if config.o32 else ARCHES)
        compiler_matrix(work, config.cross_libc, config.o32)
    abi = "MIPS32 O32" if config.o32 else "MIPS64 N64"
    print(f"Passed {abi} TLS in both byte orders, QEMU comparisons, and threaded library loading.")
