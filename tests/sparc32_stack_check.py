#!/usr/bin/env python3
"""Compare SPARC V8 dynamic frames with execution on all supported test targets."""

import argparse
from pathlib import Path
from shutil import which
import resource
import signal
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, run
from sparc32_input_check import TARGETS, translate
from sparc_stack_check import HARNESS, SIGNATURES, SOURCE, upstream

CONTRACTS = SIGNATURES | {"conditional": "u32(u32,u32,ptr)"}
EXTERNALS = {"use": "u32(ptr,u32)", "many": "8", "seven": "7"}
WINDOWS = """
.text
.globl open_window
open_window:
    neg %o1,%g1
    save %sp,%g1,%sp
    st %i0,[%fp+%i2]
    ld [%fp+%i2],%l0
    st %l0,[%sp+%i3]
    ld [%sp+%i3],%l1
    ret
    restore %l1,1,%o0

.globl direct_stack
direct_stack:
    save %sp,-96,%sp
    mov %sp,%l0
    sub %sp,%i1,%sp
    st %i0,[%sp+96]
    ld [%sp+96],%l1
    mov %l0,%sp
    ret
    restore %l1,7,%o0
"""


def compiler(work, linker):
    source = work / "stack.c"
    source.write_text(SOURCE.replace("typedef unsigned long U;", "typedef unsigned U;"))
    harness = HARNESS.replace("u64", "__UINT32_TYPE__")
    for opt in ("O0", "O2"):
        asm = work / f"stack-{opt}.s"
        clang("sparc", f"-{opt}", "-fno-stack-protector", "-fno-pic", "-S", source, "-o", asm)
        translate(work, asm, harness, CONTRACTS, linker, EXTERNALS)
    emitted = work / "stack-roundtrip.s"
    arguments = [item for flag, entries in (("--signature", CONTRACTS), ("--extern", EXTERNALS))
                 for name, kind in entries.items() for item in (flag, f"{name}={kind}")]
    run(TOOL, asm, "--from", "sparc", "--target", "sparc", "-o", emitted, *arguments)
    translate(work, emitted, harness, CONTRACTS, linker, EXTERNALS, targets=("x86_64", "sparc"))


def windows(work, linker):
    asm = work / "register-windows.s"
    asm.write_text(WINDOWS)
    translate(work, asm, """
typedef __UINT32_TYPE__ U;
U open_window(U,U,U,U),direct_stack(U,U);
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        U x=vectors[i], n=160+i*8;
        if(open_window(x,n,-4,96)!=x+1 || open_window(x,n,-16,112)!=x+1) return 1;
        if(direct_stack(x,24+i*8)!=x+7) return 2;
    }
    return 0;
}
""", {"open_window": "4", "direct_stack": "2"}, linker)

    source = work / "invalid-window.c"
    source.write_text("""
unsigned open_window(unsigned,unsigned,unsigned,unsigned);
int main(int argc, char **argv) {
    if(argc==1) return open_window(3,131,-4,96);
    if(argc==2) return open_window(3,128,4,96);
    if(argc==3) return open_window(3,128,-4,128);
    return open_window(3,128,-4,60);
}
""")
    binary = work / "invalid-window"
    clang("x86_64", source, work / "register-windows-x86_64.o", "-o", binary)

    def disable_core():
        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))

    for count in range(4):
        result = subprocess.run([binary, *(["invalid"] * count)], preexec_fn=disable_core)
        if result.returncode != -signal.SIGILL:
            raise AssertionError(f"invalid SPARC V8 frame did not trap: {result.returncode}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="exercise the pinned LLVM stack fixtures")
    parser.add_argument("--sparc-linker", default=which("sparc64-linux-gnu-ld") or which("sparc-linux-gnu-ld"),
                        help="GNU ld with elf32_sparc emulation")
    options = parser.parse_args()
    if not options.sparc_linker:
        parser.error("SPARC32 execution requires a GNU linker with elf32_sparc emulation")
    linker = options.sparc_linker
    with TemporaryDirectory(prefix="asmx-sparc32-stack-") as directory:
        work = Path(directory)
        compiler(work, linker)
        windows(work, linker)
        if options.llvm_upstream:
            def execute(work, asm, signatures, harness, extra):
                translate(work, asm, harness, signatures, linker, extra=extra)
            upstream(work, "sparc", execute)
    print(f"Passed SPARC V8 dynamic stack execution across {len(TARGETS) + 1} targets.")
