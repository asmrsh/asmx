"""Verify s390x ELF TLS constants, native execution, and cross-architecture TLS."""

import argparse
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import HARNESS, OPTIONS, SOURCE, target_run
from tls_native import native_tls_execution, prepare_native_tls

ARCH = "s390x"
MODELS = {
    "local-exec": ("TLS_LE64",),
    "initial-exec": ("TLS_IEENT",),
    "global-dynamic": ("TLS_GD64", "TLS_GDCALL"),
    "local-dynamic": ("TLS_LDM64", "TLS_LDO64", "TLS_LDCALL"),
}


def verify_relocations(source, expected):
    entries = subprocess.check_output(("llvm-readelf", "-Wr", source), text=True)
    if any(not re.search(rf"\bR_390_{kind}\b", entries) for kind in expected):
        raise AssertionError(f"missing {expected} in {source.name}:\n{entries}")


def compiler_matrix(work, cross_libc):
    source, harness = work / "tls.c", work / "pthread.c"
    source.write_text(SOURCE)
    harness.write_text(HARNESS)
    prepare_native_tls(work, ARCH)
    for mode, kinds in MODELS.items():
        for level in ("0", "2"):
            name = f"{mode}-O{level}"
            assembly, original = work / f"{name}.s", work / f"{name}-source.o"
            clang(ARCH, f"-ftls-model={mode}", "-fPIC", f"-O{level}", "-S", source, "-o", assembly)
            clang(ARCH, "-c", assembly, "-o", original)
            verify_relocations(original, kinds)
            native_tls_execution(work, ARCH, name + "-source", original)
            targets = (*DESTINATIONS, "thumbv7") if level == "2" else ("x86_64", ARCH, "i386", "aarch64")
            for target in targets:
                artifact = work / f"{name}-{target}.o"
                run(TOOL, assembly, "--from", ARCH, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
                exports = subprocess.check_output(("llvm-readelf", "-Ws", artifact), text=True)
                if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{sym}$", exports) for sym in ("counter", "foreign")):
                    raise AssertionError(f"missing TLS symbols in {artifact.name}")
                if target == ARCH:
                    native_tls_execution(work, ARCH, name + "-translated", artifact)
                if target == "x86_64" or cross_libc and target in {"aarch64", "i386"}:
                    target_run(work, name, target, harness, artifact, big_endian=True)
                    if level == "2" and mode.endswith("-dynamic"):
                        target_run(work, name + "-late", target, harness, artifact, late=True, big_endian=True)


def handwritten(work):
    assembly, original, artifact = (work / name for name in ("manual.s", "manual-z.o", "manual-x64.o"))
    assembly.write_text('''
.text
.globl second
second:
    larl %r1,.Lpool
    lg %r2,8(%r1)
    ear %r0,%a0
    sllg %r1,%r0,32
    ear %r1,%a1
    llgf %r2,0(%r2,%r1)
    br %r14
.section .data.rel.ro,"aw",@progbits
.p2align 3
.Lpool:
    .quad first_tls@NTPOFF
    .quad second_tls@NTPOFF
.section .tdata,"awT",@progbits
.p2align 2
.type first_tls,@object
first_tls:
    .long 23
.size first_tls, .-first_tls
.type second_tls,@object
second_tls:
    .long 71
.size second_tls, .-second_tls
.section .note.GNU-stack,"",@progbits
''')
    clang(ARCH, "-c", assembly, "-o", original)
    verify_relocations(original, MODELS["local-exec"])
    run(TOOL, assembly, "--from", ARCH, "--args", "0", "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "manual.c", work / "manual.run"
    harness.write_text("unsigned long second(void);\nint main(void){return second()!=71;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)


def gnu_tls_markers(work):
    assembly, original, artifact = (work / name for name in ("gnu.s", "gnu-z.o", "gnu-x64.o"))
    assembly.write_text('''
.text
.globl read_got
read_got:
    stmg %r12,%r15,96(%r15)
    larl %r12,_GLOBAL_OFFSET_TABLE_
    lg %r2,word@GOTNTPOFF(%r12):tls_load:word
    ear %r0,%a0
    sllg %r1,%r0,32
    ear %r1,%a1
    llgf %r2,0(%r2,%r1)
    lmg %r12,%r15,96(%r15)
    br %r14
.globl read_marked
read_marked:
    larl %r2,word@INDNTPOFF
    lg %r2,0(%r2):tls_load:word
    ear %r0,%a0
    sllg %r1,%r0,32
    ear %r1,%a1
    llgf %r2,0(%r2,%r1)
    br %r14
.section .tdata,"awT",@progbits
.p2align 2
.type word,@object
word:
    .long 61
.size word, .-word
.section .note.GNU-stack,"",@progbits
''')
    run("s390x-linux-gnu-as", "-o", original, assembly)
    verify_relocations(original, ("TLS_GOTIE20", "TLS_LOAD", "TLS_IEENT"))
    run(TOOL, assembly, "--from", ARCH, "--signature", "read_got=0", "--signature", "read_marked=0",
        "--target", "x86_64", "--emit", "obj", "-o", artifact)
    harness, binary = work / "gnu.c", work / "gnu.run"
    harness.write_text("unsigned long read_got(void),read_marked(void);\n"
                       "int main(void){return read_got()!=61 || read_marked()!=61;}\n")
    run("gcc", harness, artifact, "-o", binary)
    run(binary)


def rejected(work):
    source = work / "bad.s"
    pool = '''
.section .data.rel.ro,"aw",@progbits
.p2align 3
.Lpool:
    .quad x@TLSGD
.section .tdata,"awT",@progbits
x:
    .long 3
y:
    .long 4
'''
    prologue = "stmg %r12,%r15,96(%r15)\naghi %r15,-160\n"
    epilogue = "\nlmg %r12,%r15,256(%r15)\nbr %r14"
    cases = (
        ("larl %r1,.Lpool\nlg %r2,4(%r1)\nbr %r14", "does not select a relocated slot"),
        (prologue + "larl %r12,_GLOBAL_OFFSET_TABLE_\nlgrl %r2,.Lpool\n"
         "brasl %r14,__tls_get_offset@PLT:tls_gdcall:y" + epilogue, "requires matching descriptor"),
        (prologue + "lgrl %r2,.Lpool\nbrasl %r14,__tls_get_offset@PLT:tls_gdcall:x" + epilogue,
         "requires matching descriptor"),
        ("ear %r2,%a1\nbr %r14", "read of undefined register r2"),
    )
    for body, expected in cases:
        source.write_text(".text\n.globl bad\nbad:\n" + body + pool)
        result = subprocess.run((TOOL, source, "--from", ARCH, "--args", "0", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cross-libc", action="store_true", help="also run i386 and AArch64 libc programs")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-s390-tls-") as directory:
        work = Path(directory)
        compiler_matrix(work, options.cross_libc)
        handwritten(work)
        rejected(work)
        if shutil.which("s390x-linux-gnu-as"):
            gnu_tls_markers(work)
    print("Passed s390x TLS relocation, native execution, big-endian storage, and threaded shared-library checks.")
