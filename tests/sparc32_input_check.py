#!/usr/bin/env python3
"""Compare ELF32 SPARC V8 functions with their translated equivalents."""

import argparse
from pathlib import Path
from shutil import which
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from power_s390_muldiv_check import llvm_source
from sparc_check import TARGETS

SOURCE = """
typedef unsigned U;
typedef unsigned long long W;
extern U external(U,U,U,U,U,U,U,U);
extern W external_wide(U,U,U,U,U,W,U);
extern double external_fp(float,double);
U blob[3]={12,0x12345678,0xabcdef12};
U word_shift(U n,U s) { return (n<<s) ^ ((int)n>>s); }
W add64(W a,W b) { return a+b; }
W product(U a,U b) { return (W)a*b; }
U bridge(U a,U b,U c,U d,U e,U f,U g,U h) {
    volatile U sum=a+b;
    return sum+external(a,b,c,d,e,f,g,h);
}
W wide_bridge(U a,U b,U c,U d,U e,W x,U z) {
    return external_wide(a,b,c,d,e,x,z)+z;
}
U pick(U a,U b,U c,U d,U e,U f,const unsigned char *p,U i) { return a+f+p[i]; }
U data_word(U i) {return blob[i];}
double float_bridge(float a,double b) {return external_fp(a,b)+b;}
"""
SIGNATURES = {
    "word_shift": "2", "add64": "u64(u64,u64)", "product": "u64(u32,u32)", "bridge": "8",
    "wide_bridge": "u64(u32,u32,u32,u32,u32,u64,u32)", "pick": "u32(u32,u32,u32,u32,u32,u32,ptr,u32)",
    "data_word": "1", "float_bridge": "f64(f32,f64)",
}
EXTERNS = {
    "external": "8", "external_wide": "u64(u32,u32,u32,u32,u32,u64,u32)", "external_fp": "f64(f32,f64)",
}
HARNESS = """
typedef __UINT32_TYPE__ u32;
typedef __INT32_TYPE__ i32;
u32 word_shift(u32,u32),bridge(u32,u32,u32,u32,u32,u32,u32,u32);
u64 add64(u64,u64),product(u32,u32),wide_bridge(u32,u32,u32,u32,u32,u64,u32);
u32 pick(u32,u32,u32,u32,u32,u32,const unsigned char*,u32),data_word(u32);
double float_bridge(float,double);
u32 external(u32 a,u32 b,u32 c,u32 d,u32 e,u32 f,u32 g,u32 h){
    return a*2+b*3+c*4+d*5+e*6+f*7+g*8+h*9;
}
u64 external_wide(u32 a,u32 b,u32 c,u32 d,u32 e,u64 x,u32 z) {
    return x*((u64)z+1)+a+b+c+d+e;
}
double external_fp(float a,double b) {return a-b*2;}
static int check(void) {
    const unsigned char values[4]={5,9,237,43};
    for(unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i],b=vectors[(i+3)%COUNT];
        u32 x=(u32)a,y=(u32)b,s=y&31;
        if(word_shift(x,s)!=((x<<s)^((i32)x>>s))) return 1;
        if(add64(a,b)!=a+b || product(x,y)!=(u64)x*y) return 2;
        if(bridge(x,y,3,4,5,6,x,y)!=x+y+external(x,y,3,4,5,6,x,y)) return 3;
        if(wide_bridge(x,y,3,4,5,a,y)!=external_wide(x,y,3,4,5,a,y)+y) return 4;
        if(pick(x,2,3,4,5,y,values,i%4)!=x+y+values[i%4]) return 5;
    }
    if(data_word(0)!=12 || data_word(1)!=0x12345678 || data_word(2)!=0xabcdef12) return 6;
    if(float_bridge(3.75f,1.5)!=2.25 || float_bridge(-3.125f,5.5)!=-8.625) return 7;
    return 0;
}
"""


def declarations(signatures, externs):
    return [argument for flag, entries in (("--signature", signatures), ("--extern", externs))
            for name, kind in entries.items() for argument in (flag, f"{name}={kind}")]


def translate(work, asm, harness, signatures, linker, externs=None, targets=(*TARGETS, "sparc"), pic=False, extra=()):
    original = work / f"{asm.stem}-original.o"
    clang("sparc", "-fPIC" if pic else "-fno-pic", "-c", asm, "-o", original)
    executable(work, "sparc", asm.stem + "-original", harness, original, linker=linker)
    for target in targets:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", "sparc", "--target", target, "--emit", "obj", "-o", obj,
            *declarations(signatures, externs or {}), *extra)
        runner = ("qemu-arm", "-cpu", "cortex-a15") if target == "armv7" else None
        executable(work, target, obj.stem, harness, obj, runner=runner, linker=linker if target == "sparc" else None)


def compiler(work, linker):
    source = work / "compiler.c"
    source.write_text(SOURCE)
    for level in ("O0", "O2"):
        asm = work / f"compiler-{level}.s"
        clang("sparc", f"-{level}", "-S", "-fno-pic", "-fno-stack-protector", source, "-o", asm)
        translate(work, asm, HARNESS, SIGNATURES, linker, EXTERNS)
    emitted = work / "roundtrip.s"
    run(TOOL, asm, "--from", "sparc", "--target", "sparc", "-o", emitted, *declarations(SIGNATURES, EXTERNS))
    translate(work, emitted, HARNESS, SIGNATURES, linker, EXTERNS, targets=("x86_64", "sparc"))


def pic(work, linker):
    source = work / "compiler.c"
    asm = work / "compiler-pic.s"
    clang("sparc", "-O2", "-S", "-fPIC", "-fno-stack-protector", source, "-o", asm)
    if "call .Ltmp" not in asm.read_text():
        raise AssertionError("expected the SPARC V8 GOT anchor in Clang PIC output")
    translate(work, asm, HARNESS, SIGNATURES, linker, EXTERNS, pic=True)


def handwritten(work, linker):
    asm = work / "control-flow.s"
    asm.write_text(""".text
.globl callback
callback:
    save %sp,-96,%sp
    jmpl %i0,%o7
    mov %i1,%o0
    ret
    restore %o0,1,%o0
.globl dispatch
dispatch:
    cmp %o0,2
    bgu .Ldefault
    sll %o0,2,%g1
    sethi %hi(.Ltable),%g2
    or %g2,%lo(.Ltable),%g2
    ld [%g2+%g1],%g1
    jmp %g1
    nop
.Lzero:
    retl
    add %o1,3,%o0
.Lone:
    retl
    add %o1,7,%o0
.Ltwo:
    retl
    sub %o1,9,%o0
.Ldefault:
    retl
    mov %o1,%o0
.section .rodata
.p2align 2
.Ltable:
    .word .Lzero,.Lone,.Ltwo
""")
    indirect = next(i for i, line in enumerate(asm.read_text().splitlines(), 1) if "jmpl" in line)
    translate(work, asm, """
typedef __UINT32_TYPE__ u32;
u32 callback(u32 (*)(u32),u32),dispatch(u32,u32);
static u32 fn(u32 value) {return value * 13;}
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        u32 value=vectors[i];
        if(callback(fn,value)!=fn(value)+1) return 1;
        if(dispatch(0,value)!=value+3 || dispatch(1,value)!=value+7 || dispatch(2,value)!=value-9
           || dispatch(3,value)!=value || dispatch(~0U,value)!=value) return 2;
    }
    return 0;
}
""", {"callback": "u32(ptr,u32)", "dispatch": "2"}, linker, extra=("--indirect", f"{indirect}=1"))


def pointer_initializer(work, linker):
    asm = work / "static-pointer.s"
    asm.write_text(""".text
.globl through_pointer
through_pointer:
    sethi %hi(slot),%o0
    ld [%o0+%lo(slot)],%o0
    retl
    ld [%o0],%o0
.data
.p2align 2
.globl slot
.type slot,@object
slot:
    .word value
.size slot,4
.globl value
.type value,@object
value:
    .word 0x81726354
.size value,4
""")
    translate(work, asm, """
unsigned through_pointer(void);
static int check(void) { return through_pointer()!=0x81726354; }
""", {"through_pointer": "0"}, linker, targets=("sparc", "mips"))
    rejected = subprocess.run([TOOL, asm, "--from", "sparc", "--target", "x86_64",
                               "--signature", "through_pointer=0", "--emit", "obj"],
                              capture_output=True, text=True)
    if rejected.returncode == 0 or "32-bit big-endian target" not in rejected.stderr:
        raise AssertionError(rejected.stderr)


def upstream(work, linker):
    source = work / "multiple-div.ll"
    source.write_text(llvm_source("SPARC/multiple-div.ll", "22b599c14c95c4ae3468541000acc480e09cef771d1e6de97621bccef66d4086"))
    for opt in ("O0", "O2"):
        asm = work / f"multiple-div-{opt}.s"
        clang("sparc", f"-{opt}", "-Wno-override-module", "-S", source, "-o", asm)
        translate(work, asm, """
typedef __UINT32_TYPE__ u32;
u32 two_divides(u32,u32);
static u32 quotient(u32 a, u32 b) {
    u32 q=0;
    for(int bit=31; bit>=0; bit--) {
        if(b<=(a>>bit)) {a-=b<<bit; q|=1U<<bit;}
    }
    return q;
}
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        u32 a=vectors[i]|1, b=vectors[(i+5)%COUNT]|1;
        if(two_divides(a,b)!=quotient(a,b)+quotient(b,a)) return 1;
    }
    return 0;
}
""", {"two_divides": "2"}, linker)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="exercise the pinned LLVM division fixture")
    parser.add_argument("--sparc-linker", default=which("sparc64-linux-gnu-ld") or which("sparc-linux-gnu-ld"),
                        help="GNU ld with elf32_sparc emulation")
    options = parser.parse_args()
    if not options.sparc_linker:
        parser.error("SPARC32 execution requires a GNU linker with elf32_sparc emulation")
    with TemporaryDirectory(prefix="asmx-sparc32-input-") as directory:
        work = Path(directory)
        compiler(work, options.sparc_linker)
        pic(work, options.sparc_linker)
        handwritten(work, options.sparc_linker)
        pointer_initializer(work, options.sparc_linker)
        if options.llvm_upstream:
            upstream(work, options.sparc_linker)
    print(f"Passed SPARC32 input translation across {len(TARGETS) + 1} targets.")
