"""Verify LA64 TLS relocation sequences and native versus translated execution."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run
from tls_native import native_tls_execution, prepare_native_tls

ARCH = "loongarch64"
TRADITIONAL = {
    "local-exec": ("TLS_LE_HI20_R", "TLS_LE_ADD_R", "TLS_LE_LO12_R"),
    "initial-exec": ("TLS_IE_PC_HI20", "TLS_IE_PC_LO12"),
    "global-dynamic": ("TLS_GD_PC_HI20", "TLS_LD_PC_HI20", "GOT_PC_LO12"),
    "local-dynamic": ("TLS_LD_PC_HI20", "GOT_PC_LO12"),
}
DESC = ("TLS_DESC_PC_HI20", "TLS_DESC_PC_LO12", "TLS_DESC_LD", "TLS_DESC_CALL")
EXTREME_LE = ("TLS_LE_HI20", "TLS_LE_LO12", "TLS_LE64_LO20", "TLS_LE64_HI12")
EXTREME_GOT = {
    "initial-exec": ("TLS_IE64_PC_LO20", "TLS_IE64_PC_HI12"),
    "global-dynamic": ("GOT64_PC_LO20", "GOT64_PC_HI12"),
    "local-dynamic": ("GOT64_PC_LO20", "GOT64_PC_HI12"),
}


def verify_relocations(source, expected):
    entries = subprocess.check_output(("llvm-readelf", "-Wr", source), text=True)
    if any(not re.search(rf"\bR_LARCH_{kind}\b", entries) for kind in expected):
        raise AssertionError(f"missing {expected} in {source.name}:\n{entries}")


def expected_relocations(code_model, dialect, mode):
    if dialect == "desc":
        return DESC + (("TLS_DESC64_PC_LO20", "TLS_DESC64_PC_HI12") if code_model == "extreme" else ())
    if code_model != "extreme":
        return TRADITIONAL[mode]
    if mode == "local-exec":
        return EXTREME_LE
    return TRADITIONAL[mode] + EXTREME_GOT[mode]


def compiler_matrix(work, cross_libc, gnu_ld):
    c_file, harness = work / "tls.c", work / "pthread.c"
    c_file.write_text(SOURCE)
    harness.write_text(HARNESS)
    prepare_native_tls(work, ARCH)
    dynamic = ("global-dynamic", "local-dynamic")
    for code_model in ("normal", "medium", "extreme"):
        for dialect, modes in (("trad", TRADITIONAL), ("desc", dynamic)):
            for mode in modes:
                for level in ("0", "2"):
                    name = f"{code_model}-{dialect}-{mode}-O{level}"
                    assembly, original = work / f"{name}.s", work / f"{name}-source.o"
                    clang(ARCH, f"-mcmodel={code_model}", f"-mtls-dialect={dialect}",
                          f"-ftls-model={mode}", "-fPIC", f"-O{level}", "-S", c_file, "-o", assembly)
                    clang(ARCH, "-c", assembly, "-o", original)
                    verify_relocations(original, expected_relocations(code_model, dialect, mode))
                    # LLD lacks the wide initial-exec and descriptor relocations.
                    needs_gnu = code_model == "extreme" and (mode == "initial-exec" or dialect == "desc")
                    if not needs_gnu or gnu_ld:
                        native_tls_execution(work, ARCH, name + "-source", original, gnu_ld if needs_gnu else None)
                    targets = (*DESTINATIONS, "thumbv7") if level == "2" else ("x86_64", ARCH, "i386", "aarch64")
                    for target in targets:
                        artifact = work / f"{name}-{target}.o"
                        run(TOOL, assembly, "--from", ARCH, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                        symbols = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                        if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{sym}$", symbols) for sym in ("counter", "foreign")):
                            raise AssertionError(f"missing TLS symbols in {artifact.name}")
                        if target == ARCH:
                            native_tls_execution(work, ARCH, name + "-translated", artifact)
                        if target == "x86_64" or cross_libc and target in {"aarch64", "i386"}:
                            target_run(work, name, target, harness, artifact)
                            if level == "2" and mode in dynamic:
                                target_run(work, name + "-late", target, harness, artifact, late=True)


def handwritten(work):
    assembly, original, artifact = (work / entry for entry in ("manual.s", "manual-la.o", "manual-x64.o"))
    assembly.write_text('''
.text
.globl read_le
read_le:
    la.tls.le $a0, counter
    move $a1, $tp
    ldx.w $a0, $a0, $a1
    ret
.globl read_gd
read_gd:
    addi.d $sp, $sp, -16
    st.d $ra, $sp, 8
    pcaddi $a0, %gd_pcrel_20(counter)
    bl __tls_get_addr
    ld.w $a0, $a0, 0
    ld.d $ra, $sp, 8
    addi.d $sp, $sp, 16
    ret
.globl read_desc
read_desc:
    addi.d $sp, $sp, -16
    st.d $ra, $sp, 8
    la.tls.desc $a0, counter
    ldx.w $a0, $a0, $tp
    ld.d $ra, $sp, 8
    addi.d $sp, $sp, 16
    ret
.section .tdata,"awT",@progbits
.p2align 2
.type counter,@object
counter:
    .word 71
.size counter, .-counter
.section .note.GNU-stack,"",@progbits
''')
    clang(ARCH, "-c", assembly, "-o", original)
    verify_relocations(original, ("TLS_LE_HI20", "TLS_LE_LO12", "TLS_GD_PCREL20_S2", *DESC))
    run(TOOL, assembly, "--from", ARCH, "--signature", "read_le=0", "--signature", "read_gd=0",
        "--signature", "read_desc=0", "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "manual.c", work / "manual.run"
    harness.write_text("unsigned long read_le(void),read_gd(void),read_desc(void);\n"
                       "int main(void){return read_le()!=71 || read_gd()!=71 || read_desc()!=71;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)


def rejected(work):
    source = work / "bad.s"
    prologue = "addi.d $sp,$sp,-16\nst.d $ra,$sp,8\n"
    epilogue = "\nld.d $ra,$sp,8\naddi.d $sp,$sp,16\nret"
    cases = (
        ("lu12i.w $a0,%le_hi20_r(x)\nadd.d $a0,$a0,$tp,%le_add_r(y)\nret", "has no matching relocation"),
        ("lu12i.w $a0,%le_hi20_r(x)\nld.w $a0,$a0,%le_lo12_r(x)\nret", "has no matching relocation"),
        ("pcalau12i $a0,%ie_pc_hi20(x)\nld.d $a0,$a0,%ie_pc_lo12(y)\nret", "has no matching relocation"),
        (prologue + "pcalau12i $a0,%desc_pc_hi20(x)\naddi.d $a0,$a0,%desc_pc_lo12(x)\n"
         "ld.d $ra,$a0,%desc_ld(x)\njirl $ra,$ra,%desc_call(y)" + epilogue,
         "requires matching descriptor and resolver"),
        (prologue + "la.tls.gd $a0,x\njirl $ra,$ra,0" + epilogue, "requires a GOT resolver and TLS descriptor"),
        ("la.tls.le $a0,x\nret", "read of undefined register r4"),
        ("add.d $tp,$a0,$a0\nret", "writes to the LoongArch thread pointer"),
    )
    for body, expected in cases:
        source.write_text(".text\n.globl bad\nbad:\n" + body +
                          '\n.section .tdata,"awT",@progbits\nx:\n.word 1\ny:\n.word 2\n')
        result = subprocess.run((TOOL, source, "--from", ARCH, "--args", "1", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    parser.add_argument("--gnu-ld", type=Path, help="LoongArch GNU linker for native wide IE and TLSDESC originals")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-loong-tls-") as directory:
        work = Path(directory)
        compiler_matrix(work, args.cross_libc, args.gnu_ld.resolve() if args.gnu_ld else None)
        handwritten(work)
        rejected(work)
    if not args.gnu_ld:
        print("Original extreme IE and TLSDESC execution requires --gnu-ld; translated objects were executed.")
    print("Passed LoongArch ELF TLS relocations, native and translated execution, and threaded library loading.")
