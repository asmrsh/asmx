"""Execute AArch32 NEON code before and after cross-architecture translation."""

import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function
from check import TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS
from power_s390_muldiv_check import llvm_source


VECTOR_TARGETS = tuple(arch for arch in TARGETS if arch != "riscv32")


def execute(work, state, asm, options, body, targets=VECTOR_TARGETS, native_body=None):
    executable(work, "armv7", asm.stem + "-original", native_body or body, asm, "-mfpu=neon")
    for target in targets:
        obj = work / f"{asm.stem}-{target}.o"
        march = {"i386": ("--march", "pentium4"), "s390x": ("--march", "z13")}.get(target, ())
        run(TOOL, asm, "--from", state, *options, "--target", target, *march, "--emit", "obj", "-o", obj)
        flags = {"i386": ("-msse2",), "s390x": ("-march=z13",)}.get(target, ())
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj, *flags)


def handwritten(work, state):
    thumb = state == "thumbv7"
    rows = [".text", ".syntax unified", ".fpu neon", ".thumb" if thumb else ".arm"]
    options = []

    def define(name, signature, *instructions):
        rows.append(f".globl {name}")
        if thumb:
            rows.append(".thumb_func")
        rows.extend((f"{name}:", *instructions))
        options.extend(("--signature", f"{name}={signature}"))

    define("neon_mix", "i32x4(i32x4,i32x4)",
           "vadd.i32 q8,q0,q1", "veor q8,q8,q0", "vshl.i32 q0,q8,#3", "bx lr")
    define("neon_d_alias", "i64x2(i64x2,i64x2)",
           "vadd.i64 d17,d1,d3", "vrev64.16 d16,d0", "vmov q0,q8", "bx lr")
    define("neon_sat", "i8x16(i8x16,i8x16)",
           "vqadd.u8 q8,q0,q1", "vqsub.s8 q0,q8,q1", "bx lr")
    define("neon_zip", "i16x8(i16x8,i16x8)", "vzip.16 q0,q1", "vext.16 q0,q0,q1,#3", "bx lr")
    define("neon_lane", "i32x4(i32x4,u32)",
           "vmov.8 d1[1],r0", "vdup.32 q8,d1[0]", "vorr.i32 q8,#0x1200", "veor q0,q8,q0", "bx lr")
    define("neon_extract", "u32(i8x16)", "vmov.s8 r0,d1[3]", "bx lr")
    define("neon_spill", "i32x4(i32x4,i32x4,i32x4,i32x4,i32x4)",
           "vld1.64 {d16,d17},[sp:64]", "vsub.i32 q0,q8,q3", "bx lr")
    define("neon_bridge", "i32x4(i32x4,i32x4,i32x4,i32x4,i32x4)",
           "push {r4,lr}", "vldr d16,[sp,#8]", "vldr d17,[sp,#16]", "sub sp,sp,#16",
           "vst1.64 {d16,d17},[sp:64]", "bl neon_spill", "add sp,sp,#16", "pop {r4,pc}")
    define("neon_backfill", "i32x4(f32,i32x4,f64,f32,i32x4)",
           "vmov r0,s0", "vmov r1,s1", "vmov r2,r3,d1", "eor r0,r0,r1", "eor r0,r0,r3",
           "vdup.32 q8,r0", "veor q0,q1,q2", "veor q0,q0,q8", "bx lr")
    define("neon_indirect", "i32x4(ptr,i32x4,i32x4)",
           "push {r4,lr}", "blx r0", "vadd.i32 q0,q0,q0", "pop {r4,pc}")
    options.extend(("--indirect", f"{rows.index('blx r0') + 1}=i32x4(i32x4,i32x4)"))
    define("neon_external", "i32x4(i32x4,i32x4)",
           "push {r4,lr}", "vpush {d8,d9}", "vmov q4,q0", "bl host_add", "veor q0,q0,q4",
           "vpop {d8,d9}", "pop {r4,pc}")
    options.extend(("--extern", "host_add=i32x4(i32x4,i32x4)"))
    define("neon_fmac", "f32x4(f32x4,f32x4,f32x4)", "vmla.f32 q0,q1,q2", "bx lr")
    define("neon_fmul", "f32x4(f32x4,f32x4)", "vmul.f32 q0,q0,q1", "bx lr")
    define("neon_fmin", "f32x4(f32x4,f32x4)", "vmin.f32 q0,q0,q1", "bx lr")
    define("neon_widen", "i32x4(i16x8,i16x8)",
           "vmull.s16 q8,d0,d2", "vaddw.s16 q0,q8,d1", "bx lr")
    define("neon_shift", "i32x4(i32x4,i32x4)", "vshl.s32 q0,q0,q1", "bx lr")
    asm = work / f"{state}-neon.s"
    asm.write_text("\n".join(rows) + "\n")
    body = """
typedef __UINT32_TYPE__ u32;
typedef u32 W __attribute__((vector_size(16)));
typedef u64 Q __attribute__((vector_size(16)));
typedef unsigned char B __attribute__((vector_size(16)));
typedef unsigned short H __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
typedef union { W bits; F fp; } FP;
W neon_mix(W,W), neon_lane(W,u32), neon_spill(W,W,W,W,W), neon_external(W,W);
W neon_indirect(W (*)(W,W),W,W);
W neon_bridge(W,W,W,W,W);
W neon_backfill(float,W,double,float,W);
W neon_shift(W,W), neon_widen(H,H);
Q neon_d_alias(Q,Q);
B neon_sat(B,B);
H neon_zip(H,H);
u32 neon_extract(B);
F neon_fmac(F,F,F), neon_fmul(F,F), neon_fmin(F,F);
W host_add(W a,W b) { return a+b; }
static W host_sub(W a,W b) { return a-b; }
static int eq(W a,W b) { return a[0]==b[0] && a[1]==b[1] && a[2]==b[2] && a[3]==b[3]; }
static int check(void) {
    for(unsigned i=0;i<COUNT;++i){
        W a={(u32)vectors[i],23,4+i,0x31415926}, b={~a[0],54,i*3,0xdeadbeef};
        if(!eq(neon_mix(a,b),((a+b)^a)<<3)) return 1;
        W lane=a;
        lane[2]=(lane[2]&0xffff00ffU)|0xaa00;
        W repeated={lane[2]|0x1200,lane[2]|0x1200,lane[2]|0x1200,lane[2]|0x1200};
        if(!eq(neon_lane(a,0xaa),lane^repeated)) return 2;
        if(!eq(neon_spill(a,a,b,b,a),a-b) || !eq(neon_bridge(a,a,b,b,a),a-b)) return 3;
        u32 scalar=0x3f800000U ^ 0xc0000000U ^ 0x40080000U;
        if(!eq(neon_backfill(1.0f,a,3.0,-2.0f,b),a^b^(W){scalar,scalar,scalar,scalar})) return 15;
        if(!eq(neon_indirect(host_sub,a,b),(a-b)+(a-b))) return 4;
        if(!eq(neon_external(a,b),(a+b)^a)) return 5;
        Q d=neon_d_alias((Q){0xabcd123487659012ULL,vectors[i]},(Q){9,13});
        if(d[0]!=0x901287651234abcdULL || d[1]!=vectors[i]+13) return 6;
        B x=(B)a,y=(B)b,z=neon_sat(x,y);
        for(unsigned lane=0;lane<16;++lane){
            unsigned sum=(unsigned)x[lane]+y[lane];
            int d=(signed char)(sum>255?255:sum)-(signed char)y[lane];
            if((signed char)z[lane]!=(d>127?127:d<-128?-128:d)) return 7;
        }
        B in=x;
        in[11]=0x80U;
        if(neon_extract(in)!=0xffffff80U) return 8;
        H l={0,1,2,3,4,5,6,7},r={10,11,12,13,14,15,16,17};
        H zip=neon_zip(l,r);
        const H expected={11,2,12,3,13,4,14,5};
        for(unsigned lane=0;lane<8;++lane) if(zip[lane]!=expected[lane]) return 9;
    }
    F f=neon_fmac((F){1,2,3,4},(F){2,3,4,5},(F){-2,3,-4,5});
    if(f[0]!=-3 || f[1]!=11 || f[2]!=-13 || f[3]!=29) return 10;
    FP a={.bits={1,0x7fa12345,0x00800000,0x80800000}};
    FP b={.bits={0x7f800000,0x3f800000,0x3f7fffff,0x3f000000}};
    FP product={.fp=neon_fmul(a.fp,b.fp)};
    if(!eq(product.bits,(W){0x7fc00000,0x7fc00000,0,0x80000000})) return 11;
    FP left={.bits={0x80000000,0,0x7f812345,0x80000001}};
    FP right={.bits={0,0x80000000,0x3f800000,0}};
    FP minimum={.fp=neon_fmin(left.fp,right.fp)};
    if(!eq(minimum.bits,(W){0x80000000,0x80000000,0x7fc00000,0x80000000})) return 12;
    W widened=neon_widen((H){0xfffc,0x8000,0x7fff,0x4321,0xfffa,8,17,0xffef},
                         (H){0x8000,2,0xfff1,8,1,2,3,4});
    if(!eq(widened,(W){131066,-65528,-491488,137463})) return 13;
    W shift=neon_shift((W){1,0x80000000,0x40000000,0xfffffff0},
                       (W){0x1200011f,0x60,0x7fffffff,0x80});
    if(!eq(shift,(W){0x80000000,0,0x20000000,0xffffffff})) return 14;
    return 0;
}
"""
    execute(work, state, asm, options, body)


def compiler_memory(work, state):
    source = work / f"{state}-neon-memory.c"
    source.write_text("""
typedef unsigned W __attribute__((vector_size(16)));
typedef unsigned char B __attribute__((vector_size(16)));
void modify(W *out,const W *a,const W *b) { *out=((*a+*b)^*b)<<2; }
void saturate(B *out,const B *a,const B *b) { *out=__builtin_elementwise_add_sat(*a,*b); }
""")
    asm = source.with_suffix(".s")
    clang("armv7", "-O2", "-S", "-mfpu=neon", "-mthumb" if state == "thumbv7" else "-marm", source, "-o", asm)
    options = ["--arm-memory", "--signature", "modify=void(u32,u32,u32)",
               "--signature", "saturate=void(u32,u32,u32)"]
    body = """
#ifdef SOURCE_ARM
void modify(unsigned,unsigned,unsigned), saturate(unsigned,unsigned,unsigned);
#define APPLY(fn,mem) fn((unsigned)(mem+32),(unsigned)mem,(unsigned)(mem+16))
#else
void modify(unsigned,unsigned,unsigned,u64), saturate(unsigned,unsigned,unsigned,u64);
#define APPLY(fn,mem) fn(32,0,16,(u64)(__UINTPTR_TYPE__)mem)
#endif
static unsigned get(const unsigned char *p) {
    return (unsigned)p[0]|(unsigned)p[1]<<8|(unsigned)p[2]<<16|(unsigned)p[3]<<24;
}
static int check(void) {
    _Alignas(16) unsigned char mem[48];
    for(unsigned i=0;i<COUNT;++i){
        for(unsigned n=0;n<32;++n) mem[n]=(unsigned char)(vectors[(i+n)%COUNT]>>(n%23));
        APPLY(modify,mem);
        for(unsigned n=0;n<16;n+=4)
            if(get(mem+n+32)!=(((get(mem+n)+get(mem+n+16))^get(mem+n+16))<<2)) return 1;
        APPLY(saturate,mem);
        for(unsigned n=0;n<16;++n){
            unsigned sum=(unsigned)mem[n]+mem[n+16];
            if(mem[n+32]!=(sum>255?255:sum)) return 2;
        }
    }
    return 0;
}
"""
    execute(work, state, asm, options, body, targets=TARGETS, native_body="#define SOURCE_ARM\n" + body)


def upstream(work, state, source):
    names = {"vaddQi8": "i8x16", "vaddQi16": "i16x8", "vaddQi32": "i32x4",
             "vaddQi64": "i64x2", "vaddQf32": "f32x4"}
    fixture = work / f"{state}-llvm-neon.ll"
    fixture.write_text("\n".join(llvm_function(source, name) for name in names) + "\n")
    asm = fixture.with_suffix(".s")
    clang("armv7", "-O2", "-S", "-Wno-override-module", "-mfpu=neon",
          "-mthumb" if state == "thumbv7" else "-marm", fixture, "-o", asm)
    for lane in ("i8", "i16", "i32", "i64", "f32"):
        if not re.search(rf"(?m)^\s*vadd\.{lane}\s+q", asm.read_text()):
            raise ValueError(f"pinned LLVM NEON fixture did not emit a quadword vadd.{lane}")
    options = [value for name, kind in names.items() for value in ("--signature", f"{name}={kind}({kind},{kind})")]
    body = """
typedef unsigned char B __attribute__((vector_size(16)));
typedef unsigned short H __attribute__((vector_size(16)));
typedef unsigned W __attribute__((vector_size(16)));
typedef u64 Q __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
B vaddQi8(B,B);
H vaddQi16(H,H);
W vaddQi32(W,W);
Q vaddQi64(Q,Q);
F vaddQf32(F,F);
static int check(void) {
    for(unsigned n=0;n<COUNT;++n){
        Q a={vectors[n],~vectors[n]},b={vectors[(n+3)%COUNT],vectors[(n+7)%COUNT]};
        B rb=vaddQi8((B)a,(B)b),eb=(B)a+(B)b;
        H rh=vaddQi16((H)a,(H)b),eh=(H)a+(H)b;
        W rw=vaddQi32((W)a,(W)b),ew=(W)a+(W)b;
        Q rq=vaddQi64(a,b),eq=a+b;
        F f={(float)n+2,25.0f,38.0f,59.5f},g={-7.0f,1.25f,17.0f,33.0f};
        F rf=vaddQf32(f,g),ef=f+g;
        for(unsigned i=0;i<16;++i) if(rb[i]!=eb[i]) return 1;
        for(unsigned i=0;i<8;++i) if(rh[i]!=eh[i]) return 2;
        for(unsigned i=0;i<4;++i) if(rw[i]!=ew[i]||rf[i]!=ef[i]) return 3;
        for(unsigned i=0;i<2;++i) if(rq[i]!=eq[i]) return 4;
    }
    return 0;
}
"""
    execute(work, state, asm, options, body)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM ARM NEON fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-arm-neon-") as temp:
        work = Path(temp)
        for state in ("armv7", "thumbv7"):
            handwritten(work, state)
            compiler_memory(work, state)
        print(f"Passed ARM and Thumb NEON register and ABI cases on {len(VECTOR_TARGETS)} targets and memory cases on {len(TARGETS)}.")
        if options.llvm_upstream:
            source = llvm_source("ARM/vadd.ll", "49d2cd6fce27b0e7beada7a126fc41e443e9a342a8e6f8c9736f9de4059821ad")
            for state in ("armv7", "thumbv7"):
                upstream(work, state, source)
            print(f"Passed five pinned LLVM quadword additions in both states on {len(VECTOR_TARGETS)} targets.")
