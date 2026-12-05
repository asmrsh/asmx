#!/usr/bin/env python3
"""Compare large and runtime SPARC V9 register windows on Linux targets."""

import argparse
from pathlib import Path
import resource
import signal
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, run
from sparc_atomic_check import TARGET_CPUS
from sparc_check import TARGETS, llvm_abi_function, translate

COMPILER = """
typedef unsigned long U;
extern U touch(volatile unsigned char*,U);
extern U many(U,U,U,U,U,U,U,U);
U large(U a,U b) {
    volatile unsigned char q[12345];
    q[0]=a; q[12344]=b;
    U k=touch(q,12344);
    return k+q[0]+q[12344];
}
U leaf(U a,U b) {
    volatile unsigned char q[16384];
    q[0]=a; q[b&16383]=a^37;
    return q[0]+q[b&16383];
}
U large_call(U a,U b,U c,U d,U e,U f,U g,U h) {
    volatile unsigned char q[19000];
    q[0]=a+h; q[18999]=g;
    U k=touch(q,18999);
    return k+many(a,b,c,d,e,f,g,h)+q[0]+q[18999];
}
"""
HARNESS = """
u64 large(u64,u64),leaf(u64,u64),large_call(u64,u64,u64,u64,u64,u64,u64,u64);
u64 touch(volatile unsigned char *q,u64 end) {
    u64 k=q[0]*7+q[end]*11+end;
    q[0]=91; q[end]=37;
    return k;
}
u64 many(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h){
    return a*b+c*d+e*f+g*h;
}
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[(i+5)%COUNT];
        unsigned char low=a, high=b, shifted=a^37, sum=a+b;
        if(large(a,b)!=12344+128+low*7+high*11) return 1;
        if(leaf(a,b)!=(b&16383 ? low+shifted : shifted*2)) return 2;
        if(leaf(a,0)!=shifted*2) return 3;
        if(large_call(a,2,3,4,5,6,a,b)!=18999+128+sum*7+low*11+many(a,2,3,4,5,6,a,b)) return 4;
    }
    return 0;
}
"""

RUNTIME = """
.text
.globl runtime_frame
runtime_frame:
    neg %o1, %g1
    save %sp, %g1, %sp
    stx %i0, [%fp+2039]
    stb %i0, [%sp+2223]
    add %sp, 2223, %o0
    call sample
    mov %i0, %o1
    ldx [%fp+2039], %i0
    ret
    restore %o0, %i0, %o0
.globl runtime_leaf
runtime_leaf:
    neg %o1, %g1
    save %sp, %g1, %sp
    ret
    restore %i0, 1, %o0
.globl runtime_index
runtime_index:
    neg %o1, %g1
    save %sp, %g1, %sp
    add %i2, 2207, %l0
    st %i0, [%sp+%l0]
    mov 29, %l1
    swap [%sp+%l0], %l1
    add %sp, %l0, %l2
    lduw [%l2], %l3
    add %i3, 2047, %l4
    stx %i0, [%fp+%l4]
    ldx [%fp+%l4], %l5
    add %l3, %l5, %l6
    ret
    restore %l6, %l1, %o0
.globl fixed_index_swap
fixed_index_swap:
    save %sp, -192, %sp
    mov 2223, %g1
    st %i0, [%sp+%g1]
    mov 29, %l1
    swap [%sp+%g1], %l1
    lduw [%sp+%g1], %l2
    ret
    restore %l1, %l2, %o0
"""


SIGNATURES = {"large": "2", "leaf": "2", "large_call": "8"}
EXTERNALS = ("--extern", "touch=u64(ptr,u64)", "--extern", "many=8")


def compiler(work):
    source = work / "large.c"
    source.write_text(COMPILER)
    for opt in ("O0", "O2"):
        asm = work / f"large-{opt}.s"
        clang("sparcv9", f"-{opt}", "-fno-stack-protector", "-S", source, "-o", asm)
        translate(work, asm, SIGNATURES, HARNESS, EXTERNALS)
    reassembled = work / "large-roundtrip.s"
    signatures = tuple(arg for name, kind in SIGNATURES.items() for arg in ("--signature", f"{name}={kind}"))
    run(TOOL, asm, "--from", "sparcv9", *signatures, *EXTERNALS, "--target", "sparcv9", "-o", reassembled)
    translate(work, reassembled, SIGNATURES, HARNESS, EXTERNALS, targets=("x86_64", "sparcv9"))


def runtime(work):
    asm = work / "runtime-window.s"
    asm.write_text(RUNTIME)
    signatures = {"runtime_frame": "2", "runtime_leaf": "2", "runtime_index": "4", "fixed_index_swap": "1"}
    translate(work, asm, signatures, """
u64 runtime_frame(u64,u64),runtime_leaf(u64,u64),runtime_index(u64,u64,u64,u64),fixed_index_swap(u64);
u64 sample(volatile unsigned char *p,u64 n) {
    u64 result=n*3+p[0];
    p[0]=15;
    return result;
}
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        u64 n=vectors[i];
        if(runtime_frame(n,192+i*16)!=n*4+(unsigned char)n) return 1;
        if(runtime_frame(n,16384+i*16)!=n*4+(unsigned char)n) return 2;
        if(runtime_leaf(n,128)!=n+1) return 3;
        if(runtime_index(n,256+i*16,(i%5)*4,-8ULL-(i%3)*8)!=n+(unsigned)n+29) return 4;
        if(fixed_index_swap(n)!=(u64)(unsigned)n+29) return 5;
    }
    return 0;
}
""", ("--extern", "sample=u64(ptr,u64)"), target_cpus=TARGET_CPUS)


def invalid_runtime(work):
    obj = work / "runtime-window-x86_64.o"
    source = work / "invalid.c"
    binary = work / "invalid"
    source.write_text("""
typedef __UINT64_TYPE__ u64;
u64 runtime_frame(u64,u64),runtime_leaf(u64,u64),runtime_index(u64,u64,u64,u64);
u64 sample(volatile unsigned char *p,u64 n) { return n+p[0]; }
int main(int argc, char **argv) {
    if (argc == 1) return runtime_leaf(3,127);
    if (argc == 2) return runtime_frame(3,176);
    if (argc == 3) return runtime_leaf(3,112);
    if (argc == 4) return runtime_index(3,256,-40ULL,-8);
    if (argc == 5) return runtime_index(3,256,96,-8);
    if (argc == 6) return runtime_index(3,256,0,8);
    return runtime_index(3,256,0,-136);
}
""")
    clang("x86_64", source, obj, "-o", binary)
    def disable_core():
        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))

    for argc in range(7):
        result = subprocess.run((binary, *(("invalid",) * argc)), preexec_fn=disable_core)
        if result.returncode != -signal.SIGILL:
            raise AssertionError(f"invalid SPARC runtime frame did not trap: {result.returncode}")


def upstream(work):
    source = work / "llvm-large.ll"
    source.write_text(llvm_abi_function("test_large_stack") + "\ndeclare i32 @use_buf(i32, ptr)\n")
    asm = source.with_suffix(".s")
    clang("sparcv9", "-O2", "-Wno-override-module", "-S", source, "-o", asm)
    translate(work, asm, {"test_large_stack": "u32()"}, """
unsigned test_large_stack(void);
unsigned use_buf(unsigned n, volatile unsigned char *p) {
    p[0]=79; p[n-1]=233;
    return p[0]*11+p[n-1]*17+n;
}
static int check(void) {
    return test_large_stack()!=79*11+233*17+16384;
}
""", ("--extern", "use_buf=u32(u32,ptr)"))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run LLVM's V9 large-stack regression")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-sparc-frame-") as directory:
        work = Path(directory)
        compiler(work)
        runtime(work)
        invalid_runtime(work)
        if options.llvm_upstream:
            upstream(work)
    print(f"Passed SPARC V9 register window execution across {len(TARGETS)} targets.")
