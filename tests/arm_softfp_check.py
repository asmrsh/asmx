"""Execute base-AAPCS floating point on ARM, Thumb and other Linux targets."""

import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function
from check import TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS
from power_s390_muldiv_check import llvm_source


STATES = ("armv7", "thumbv7")
SOFT_TARGETS = tuple(f"{state}-{mode}" for state in STATES for mode in ("softfp", "soft"))
SIGNATURES = (
    "basic=f32(f32,f32)", "product=f64(f64,f64)",
    "mix=f64(f32,f64,u32,f64,f32)", "cmp=u32(f64,f64)", "cast=u32(f64)",
    "single=f32(f32,f32)", "wide=f64(f64,f64)",
    "callback=f64(ptr,f32,f64,u32,f64,f32)",
)
SOURCE = """
extern float external(float,double,unsigned,double,float);
float basic(float a,float b) { return a+b; }
double product(double a,double b) { return a*b; }
double mix(float a,double b,unsigned n,double c,float d) {
    return (double)external(a,b,n,c,d) + ((double)a*b-c) + (double)n + (double)d;
}
unsigned cmp(double a,double b) { return a<b; }
int cast(double a) { return (int)a; }
float single(float a,float b) { return (a*b-a)/b; }
double wide(double a,double b) { return (a/b-b)*b; }
double callback(double (*f)(float,double,unsigned,double,float),float a,double b,unsigned n,double c,float d) {
    return f(a,b,n,c,d) + b;
}
"""
RUNTIME = """
float __aeabi_fadd(float a,float b) {return a+b;}
float __aeabi_fsub(float a,float b) {return a-b;}
float __aeabi_fmul(float a,float b) {return a*b;}
float __aeabi_fdiv(float a,float b) {return a/b;}
double __aeabi_dadd(double a,double b) {return a+b;}
double __aeabi_dsub(double a,double b) {return a-b;}
double __aeabi_dmul(double a,double b) {return a*b;}
double __aeabi_ddiv(double a,double b) {return a/b;}
double __aeabi_f2d(float a) {return a;}
float __aeabi_d2f(double a) {return a;}
double __aeabi_ui2d(unsigned a) {return a;}
int __aeabi_d2iz(double a) {return (int)a;}
unsigned __aeabi_dcmplt(double a,double b) {return a<b;}
unsigned __aeabi_dcmpeq(double a,double b) {return a==b;}
unsigned __aeabi_dcmpgt(double a,double b) {return a>b;}
unsigned __aeabi_dcmpge(double a,double b) {return a>=b;}
unsigned __aeabi_dcmple(double a,double b) {return a<=b;}
unsigned __aeabi_dcmpun(double a,double b) {return __builtin_isunordered(a,b);}
unsigned __aeabi_fcmplt(float a,float b) {return a<b;}
unsigned __aeabi_fcmpeq(float a,float b) {return a==b;}
unsigned __aeabi_fcmpgt(float a,float b) {return a>b;}
unsigned __aeabi_fcmpge(float a,float b) {return a>=b;}
unsigned __aeabi_fcmple(float a,float b) {return a<=b;}
unsigned __aeabi_fcmpun(float a,float b) {return __builtin_isunordered(a,b);}
"""
HARNESS = """
typedef __UINT32_TYPE__ u32;
typedef double (*handler)(float,double,u32,double,float);
float basic(float,float);
double product(double,double);
double mix(float,double,u32,double,float);
u32 cmp(double,double);
u32 cast(double);
float single(float,float);
double wide(double,double);
double callback(handler,float,double,u32,double,float);
float external(float a,double b,u32 n,double c,float d) { return (float)(c-b)+(float)n+a-d; }
static double fn(float a,double b,u32 n,double c,float d) { return (a-c)*b+(double)n+d; }
static int check(void) {
    if (cmp(__builtin_nan(""),0.0) || cmp(0.0,__builtin_nan("")) || cmp(-0.0,0.0)) return 1;
    for (unsigned i=0; i<COUNT; ++i) {
        float a=(float)((int)(i%13)-3)*0.25f, d=(float)(i%11)*0.5f;
        double b=(double)(i%13)*0.125+0.25, c=(double)((int)(i%7)-3)*0.0625;
        u32 n=i*3;
        if (basic(a,d)!=a+d || product(b,c)!=b*c) return 2;
        if (mix(a,b,n,c,d)!=(double)external(a,b,n,c,d)+((double)a*b-c)+(double)n+d) return 3;
        if (cmp(b,c)!=(b<c) || cast(c*1000)!=(u32)(int)(c*1000)) return 4;
        if (callback(fn,a,b,n,c,d)!=fn(a,b,n,c,d)+b) return 5;
        if (single(a,2.0f)!=a*0.5f || wide(b,2.0)!=b-4.0) return 6;
    }
    return 0;
}
"""


def execute(work, state, mode, asm, arguments, harness, runtime):
    original_runtime = runtime if mode == "soft" else ()
    executable(work, "armv7", asm.stem + "-original", harness, asm, *original_runtime, "-mfloat-abi=softfp")
    for target in (*TARGETS, *SOFT_TARGETS):
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", f"{state}-{mode}", *arguments, "--target", target, "--emit", "obj", "-o", obj)
        harness_arch = "armv7" if target.startswith(("armv7", "thumbv7")) else target
        flags = ("-mfloat-abi=softfp",) if target in SOFT_TARGETS else ()
        helpers = runtime if target.endswith("-soft") else ()
        executable(work, harness_arch, obj.stem, harness, obj, *helpers, *flags)


def compile_source(state, mode, source, asm):
    encoding = "-mthumb" if state.startswith("thumb") else "-marm"
    clang("armv7", "-O2", "-ffp-contract=off", "-fno-unwind-tables", "-Wno-override-module",
          encoding, "-mfloat-abi=" + mode, "-S", source, "-o", asm)


def generated(work, state, mode, runtime):
    source = work / f"{state}-{mode}.c"
    source.write_text(SOURCE)
    asm = source.with_suffix(".s")
    compile_source(state, mode, source, asm)
    text = asm.read_text()
    if mode == "soft" and not all(name in text for name in ("__aeabi_dmul", "__aeabi_f2d", "__aeabi_d2iz", "__aeabi_dcmplt")):
        raise ValueError("Clang did not emit the software floating-point runtime calls")
    [line] = [i for i, row in enumerate(text.splitlines(), 1) if re.match(r"\s*blx\s", row)]
    arguments = [part for signature in SIGNATURES for part in ("--signature", signature)]
    arguments.extend(("--extern", "external=f32(f32,f64,u32,f64,f32)",
                      "--indirect", f"{line}=f64(f32,f64,u32,f64,f32)"))
    execute(work, state, mode, asm, arguments, HARNESS, runtime)


def upstream(work, state, mode, runtime, source):
    names = (*(f"f{i}" for i in range(1, 7)), "g1")
    fixture = work / f"{state}-{mode}-llvm.ll"
    fixture.write_text("\n".join(llvm_function(source, name) for name in names) + "\n")
    asm = fixture.with_suffix(".s")
    compile_source(state, mode, fixture, asm)
    signatures = [part for name in names for part in
                  ("--signature", f"{name}=u32({'f64' if name == 'g1' else 'f32'})")]
    harness = """
unsigned f1(float), f2(float), f3(float), f4(float), f5(float), f6(float), g1(double);
static int check(void) {
    const float cases[]={ -__builtin_inf(), -0.0f, 0.75f, 1.0f, 1.25f, __builtin_inf(), __builtin_nanf("") };
    for (unsigned i=0; i<sizeof(cases)/sizeof(*cases); ++i) {
        float x=cases[i];
        if (f1(x)!=(x<1) || f2(x)!=(x==1) || f3(x)!=(x>1) || f4(x)!=(x>=1)
            || f5(x)!=(x<=1) || f6(x)!=(x!=1) || g1((double)x)!=(x<1)) return 1;
    }
    return 0;
}
"""
    execute(work, state, mode, asm, signatures, harness, runtime)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM ARM comparison fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-arm-softfp-") as root:
        work = Path(root)
        c = work / "reference-runtime.c"
        c.write_text(RUNTIME)
        obj = c.with_suffix(".o")
        clang("armv7", "-mfloat-abi=softfp", "-O2", "-c", c, "-o", obj)
        for state in STATES:
            for mode in ("softfp", "soft"):
                generated(work, state, mode, (obj,))
        print(f"Passed ARM and Thumb base-AAPCS calls and floating arithmetic across {len(TARGETS) + len(SOFT_TARGETS)} targets.")
        if options.llvm_upstream:
            source = llvm_source("ARM/fpcmp.ll", "0cf3f8b3d16afd18e5aa6400ca0bf21fe15cba232507cdafed77f850ec506cc6")
            for state in STATES:
                for mode in ("softfp", "soft"):
                    upstream(work, state, mode, (obj,), source)
            print("Passed seven pinned LLVM comparison fixtures with hardware and software floating point in both states.")
