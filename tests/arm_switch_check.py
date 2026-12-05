"""Compare A32 and Thumb jump tables with the original assembled programs."""

import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function
from check import TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS
from power_s390_muldiv_check import llvm_source


CASES = tuple(i for i in range(24) if i not in {7, 17})
SIGNATURE = ("--signature", "route=u32(u32,u32)")
EXTERNALS = tuple(arg for n in CASES for arg in ("--extern", f"case_{n}=u32(u32)"))
HARNESS = """
typedef __UINT32_TYPE__ U;
U route(U,U);
""" + "\n".join(f"U case_{n}(U a) {{return (a ^ {70+n})+{n*17};}}" for n in CASES) + """
static int check(void) {
    for (unsigned i=0;i<COUNT+36;++i) {
        U value=i<36?i:(U)vectors[i-36], n=value-3;
        for(unsigned j=0;j<COUNT;++j){
            U a=(U)vectors[j], result=a^991;
            if(n<24 && n!=7 && n!=17) result=(a^(n+70))+n*17+n;
            if(route(value,a)!=result) return 1;
        }
    }
    return 0;
}
"""


def execute(work, state, asm, signature, body):
    executable(work, "armv7", asm.stem + "-original", body, asm)
    command = (TOOL, asm, "--from", state, *signature)
    translated = subprocess.check_output([*command, "--emit", "ir"], text=True)
    if "switch i64" not in translated:
        raise AssertionError(f"{asm} did not lift a jump table")
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        run(*command, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj)


def generated(work):
    source = work / "switch.c"
    declarations = "\n".join(f"extern U case_{n}(U);" for n in CASES)
    cases = "\n".join(f"case {3+n}: return case_{n}(n)+{n};" for n in CASES)
    source.write_text(f"""
typedef unsigned U;
{declarations}
U route(U k,U n){{
    switch(k) {{
        {cases}
        default: return n^991;
    }}
}}
""")
    for state, flag, expected in (("armv7", "-fPIC", r"add\s+pc,"),
                                  ("armv7", "-fno-pic", r"ldr\s+pc,"),
                                  ("thumbv7", "-fPIC", r"tbb\s+\[pc,")):
        asm = work / f"{state}-{flag[2:]}.s"
        clang("armv7", "-O2", "-S", "-mthumb" if state == "thumbv7" else "-marm", flag, source, "-o", asm)
        if not re.search(expected, asm.read_text()):
            raise AssertionError(f"{asm} did not contain the expected machine dispatch")
        execute(work, state, asm, (*SIGNATURE, *EXTERNALS), HARNESS)


HALFWORD = """
.text
.syntax unified
.thumb
.globl route
.thumb_func
route:
    cmp r0,#2
    bhi .Ldefault
.Lanchor:
    tbh [pc,r0,lsl #1]
.Ltable:
    .short (.Lcase0-(.Lanchor+4))/2
    .short (.Lcase1-(.Lanchor+4))/2
    .short (.Lcase2-(.Lanchor+4))/2
    .p2align 3
.Lcase0:
    adds r0,r1,#4
    bx lr
.Lcase1:
    adds r0,r1,#7
    bx lr
.Lcase2:
    adds r0,r1,#9
    bx lr
.Ldefault:
    eor r0,r1,#23
    bx lr
"""


def halfword(work):
    asm = work / "thumb-halfword.s"
    # Force an actual halfword-only offset without relying on compiler switch heuristics.
    source = (HALFWORD.replace("route:\n", "route:\n    nop\n")
              .replace(".Lcase2:\n", "    nop\n" * 270 + ".Lcase2:\n"))
    asm.write_text(source)
    execute(work, "thumbv7", asm, SIGNATURE, """
typedef __UINT32_TYPE__ U;
U route(U,U);
static int check(void) {
    for(unsigned i=0;i<COUNT;++i) {
        U x=(U)vectors[i];
        if(route(0,x)!=x+4||route(1,x)!=x+7||route(2,x)!=x+9||
           route(3,x)!=(x^23)||route((U)-1,x)!=(x^23)) return 1;
    }
    return 0;
}
""")
    asm = work / "thumb-invalid-switch.s"
    for invalid, diagnostic in (
        (HALFWORD.replace("cmp r0,#2", "cmp r1,#2"), "matching unsigned bounds check"),
        (HALFWORD.replace("cmp r0,#2", "cmp r0,#3"), "matching unsigned bounds check"),
        (HALFWORD.replace("bhi .Ldefault", "bhi .Lanchor"), "bypasses the ARM jump table bounds check"),
        (HALFWORD.replace("adds r0,r1,#7", "b .Lanchor"), "bypasses the ARM jump table bounds check"),
        (HALFWORD.replace("(.Lcase0-(.Lanchor+4))/2", "(.Ltable-(.Lanchor+4))/2"),
         "does not target an instruction"),
    ):
        asm.write_text(invalid)
        result = subprocess.run([TOOL, asm, "--from", "thumbv7", *SIGNATURE, "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode != 1 or result.stdout or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)


def branch_slots(work):
    asm = work / "arm-branch-slots.s"
    asm.write_text("""
.text
.syntax unified
.arm
.globl route
route:
    add r2,r1,#5
    cmp r0,#2
    addls pc,pc,r0,lsl #2
    b .Ldefault
    b .Lcase0
    b .Lcase1
    b .Lcase2
.Lcase0:
    add r0,r2,#19
    bx lr
.Lcase1:
    add r0,r2,#16
    bx lr
.Lcase2:
    add r0,r2,#12
    bx lr
.Ldefault:
    eor r0,r2,#99
    bx lr
""")
    execute(work, "armv7", asm, SIGNATURE, """
typedef __UINT32_TYPE__ U;
U route(U,U);
static int check(void) {
    for(unsigned i=0;i<COUNT;++i) {
        U x=(U)vectors[i];
        if(route(0,x)!=x+24||route(1,x)!=x+21||route(2,x)!=x+17||
           route(3,x)!=((x+5)^99)||route((U)-1,x)!=((x+5)^99)) return 1;
    }
    return 0;
}
""")


def upstream(work):
    source = llvm_source("SystemZ/branch-05.ll", "6af743e3d4340a36c924c09bbdf92638c0e3ff962d0dd895560821ded455016a")
    ir = work / "llvm-arm-switch.ll"
    ir.write_text(llvm_function(source, "f1") + "\n")
    body = """
typedef __UINT32_TYPE__ U;
U f1(U,U,U);
static int check(void) {
    for(unsigned i=0;i<COUNT;++i){
        U x=(U)vectors[i], y=(U)vectors[(i+17)%COUNT];
        if(f1(x,y,0)!=x || f1(x,y,(U)-1)!=x || f1(x,y,7)!=x ||
           f1(x,y,1)!=x+y || f1(x,y,2)!=x-y || f1(x,y,3)!=(x&y) ||
           f1(x,y,4)!=(x|y) || f1(x,y,5)!=(x^y) || f1(x,y,6)!=x*y) return 1;
    }
    return 0;
}
"""
    for state in ("armv7", "thumbv7"):
        asm = work / f"llvm-{state}.s"
        clang("armv7", "-S", "-O2", "-fPIC", "-Wno-override-module",
              "-mthumb" if state == "thumbv7" else "-marm", ir, "-o", asm)
        execute(work, state, asm, ("--signature", "f1=u32(u32,u32,u32)"), body)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse a pinned LLVM ARM jump-table case")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-arm-switch-") as temp:
        work = Path(temp)
        generated(work)
        halfword(work)
        branch_slots(work)
        print(f"Passed ARM relative, absolute and branch-slot tables and Thumb byte and halfword tables across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            upstream(work)
            print(f"Passed the pinned LLVM indirect-branch fixture in ARM and Thumb on {len(TARGETS)} targets.")
