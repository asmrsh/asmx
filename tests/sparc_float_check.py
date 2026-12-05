"""Compare SPARC V9 scalar floating-point operations and calling conventions."""

import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from sparc_check import SPARC, TARGETS, llvm_abi_function, translate


STACK_TYPES = ("double",) * 16 + ("float", "double")
STACK_DECL = ",".join(f"{kind} a{i}" for i, kind in enumerate(STACK_TYPES))
STACK_SIG = ",".join("f32" if kind == "float" else "f64" for kind in STACK_TYPES)
STACK_ARGS = ",".join(["y", *("x" for _ in range(14)), "y", "x", "y"])
C_SOURCE = """
typedef __UINT64_TYPE__ U;
extern double ext(float,double,U,float,double,U,double,float);
float single(float a,float b){return (a+b)*(a-b);}
double precise(double a,double b){return (a+b)/(a-b);}
double mixed(float a,double b,U c){return (double)a+b+(double)(__INT64_TYPE__)c;}
float narrow(double x){return -(float)x;}
double choose(double a,double b){return a>b?a:b;}
U less(double a,double b){return a<b;}
U differs(double a,double b){return a!=b;}
U to_int(double a){return (U)(__INT64_TYPE__)a;}
double invoke(U n,float a,double b){return ext(a,b,n,a,b,n,b,a)+b;}
double callback(double (*cb)(float,double),float a,double b){return cb(a,b)+b;}
float conditional(float x,float y,U a){return a?x:y;}
float root(float a){return __builtin_sqrtf(a);}
float absolute(float a){return __builtin_fabsf(a);}
float invoke_single(float (*cb)(float),float a){return -cb(a);}
"""
HARNESS = """
float single(float,float),narrow(double),conditional(float,float,u64),root(float),absolute(float);
double precise(double,double),mixed(float,double,u64),choose(double,double);
double invoke(u64,float,double),callback(double (*)(float,double),float,double);
float invoke_single(float (*)(float),float);
u64 less(double,double),differs(double,double),to_int(double);
double ext(float a,double b,u64 c,float d,double e,u64 f,double g,float h) {
    return a+b+c+d+e+f+g+h;
}
static double cb(float a,double b){return a-b;}
static float cb_single(float a){return -a;}
static int check(void){
    if(single(5.0f,3.0f)!=16 || precise(11.0,5.0)!=16.0/6.0) return 1;
    if(mixed(1.25f,-6.0,(u64)-19)!=-23.75 || narrow(-2.5)!=2.5f) return 2;
    if(choose(8,7)!=8 || choose(1,2)!=2 || less(8,7) || !less(7,8)) return 3;
    double nan=__builtin_nan("");
    if(less(1,nan) || less(nan,1) || !differs(nan,nan) || differs(1,1)) return 4;
    if(to_int(-8.875)!=(u64)-8 || to_int(2.75)!=2 || to_int(__builtin_inf())!=0x7fffffffffffffffULL) return 5;
    if(to_int(-__builtin_inf())!=0x8000000000000000ULL || to_int(nan)!=0x7fffffffffffffffULL
       ) return 6;
    if(invoke(3,0.5f,1.25)!=12.5 || callback(cb,1.25f,3.5)!=1.25) return 7;
    if(conditional(2,3,0)!=3 || conditional(2,3,1)!=2 || root(4)!=2 || absolute(-3)!=3) return 8;
    if(invoke_single(cb_single,2.5f)!=2.5f) return 9;
    const float x=0.5f;
    const double y=1.75;
    if(stacked(STACK_ARGS)!=5.75 || forward(0.5f,1.75)!=7.5) return 10;
    return 0;
}
"""


SIGNATURES = {
    "single": "f32(f32,f32)", "precise": "f64(f64,f64)", "mixed": "f64(f32,f64,u64)",
    "narrow": "f32(f64)", "choose": "f64(f64,f64)", "less": "u64(f64,f64)", "differs": "u64(f64,f64)",
    "to_int": "u64(f64)", "invoke": "f64(u64,f32,f64)", "callback": "f64(ptr,f32,f64)",
    "conditional": "f32(f32,f32,u64)", "root": "f32(f32)", "absolute": "f32(f32)",
    "invoke_single": "f32(ptr,f32)", "stacked": f"f64({STACK_SIG})", "forward": "f64(f32,f64)",
}


def compiler(work, level, arm_runtime):
    source = work / f"sparc-float-{level}.c"
    stack_calls = f"""
extern double outside({STACK_DECL});
double stacked({STACK_DECL}) {{ return a0+a15+a16+a17; }}
double forward(float x,double y) {{ return outside({STACK_ARGS})+y; }}
"""
    source.write_text(C_SOURCE + stack_calls)
    asm = source.with_suffix(".s")
    clang(SPARC, f"-{level}", "-fno-math-errno", "-S", source, "-o", asm)
    lines = [i for i, text in enumerate(asm.read_text().splitlines(), 1) if re.match(r"\s*call\s+%", text)]
    first, second = lines
    extras = ("--extern", "ext=f64(f32,f64,u64,f32,f64,u64,f64,f32)", "--extern", f"outside=f64({STACK_SIG})",
              "--indirect", f"{first}=f64(f32,f64)", "--indirect", f"{second}=f32(f32)")
    glue = (f"double stacked({STACK_DECL}),forward(float,double);\n"
            f"double outside({STACK_DECL}) {{ return a0+a15+a16+a17; }}\n")
    targets = TARGETS if arm_runtime else tuple(target for target in TARGETS if target != "armv7")
    body = glue + HARNESS.replace("STACK_ARGS", STACK_ARGS)
    translate(work, asm, SIGNATURES, body, extras, targets, target_artifacts={"armv7": arm_runtime})
    if level == "O2":
        # QEMU's SPARC conversion of negative NaN differs from the ISA.
        # Check the sign-dependent result on the translated targets.
        for target in ("x86_64", "aarch64"):
            body_without_check = body.replace("static int check(void)", "static int check_normal(void)")
            executable(work, target, f"negative-nan-{target}", body_without_check + """
static int check(void) {
    union {u64 bits;double value;} input = { .bits = 0xfff8000000000000ULL };
    return to_int(input.value)!=0x8000000000000000ULL;
}
""", work / f"{asm.stem}-{target}.o")


def register_aliases(work):
    asm = work / "sparc-float-alias.s"
    asm.write_text("""
.text
.globl insert_single
insert_single:
    fmovd %f0,%f32
    fmovd %f32,%f0
    retl
    fmovs %f3,%f1
.globl sampled_fcc
sampled_fcc:
    fcmpd %fcc2,%f0,%f2
    fbue %fcc2,.Lmatch
    fcmpd %fcc2,%f2,%f2
    retl
    mov 1,%o0
.Lmatch:
    retl
    mov 2,%o0
.globl conditional_fcc
conditional_fcc:
    fcmpd %fcc1,%f0,%f2
    fbl,a %fcc1,.Ltake
    fmovd %f2,%f0
    retl
    nop
.Ltake:
    retl
    nop
.globl widen_product
widen_product:
    retl
    fsmuld %f1,%f3,%f0
.globl convert_word
convert_word:
    fdtoi %f0,%f1
    retl
    fitod %f1,%f0
""")
    translate(work, asm, {"insert_single": "f64(f64,f32)", "sampled_fcc": "u64(f64,f64)",
                          "conditional_fcc": "f64(f64,f64)", "widen_product": "f64(f32,f32)",
                          "convert_word": "f64(f64)"}, """
double insert_single(double,float),conditional_fcc(double,double),widen_product(float,float),convert_word(double);
u64 sampled_fcc(double,double);
static int check(void){
    union {double val;u64 bits;} output = { .val = insert_single(1.0,2.0f) };
    if(output.bits!=0x3ff0000040000000ULL) return 1;
    if(sampled_fcc(2,2)!=2 || sampled_fcc(1,2)!=1 || sampled_fcc(__builtin_nan(""),1)!=2) return 2;
    if(conditional_fcc(1,5)!=5 || conditional_fcc(5,1)!=5) return 3;
    if(widen_product(1.125f,1.25f)!=1.40625) return 4;
    if(convert_word(4.875)!=4 || convert_word(-23.875)!=-23) return 5;
    return 0;
}
""")


def round_trip(work):
    source = work / "sparc-portable-float.pa"
    asm = source.with_suffix(".s")
    source.write_text("""
.func mix(a:f64,b:f64) -> f64
    fadd.f64 sum, a, b
    fmul.f64 result, sum, a
    ret result
""")
    run(TOOL, source, "--target", SPARC, "-o", asm)
    translate(work, asm, {"mix": "f64(f64,f64)"}, """
double mix(double,double);
static int check(void) { return mix(2.5,1.5)!=10 || mix(-0.5,3)!=-1.25; }
""", targets=("x86_64", "aarch64", SPARC))


def upstream(work):
    fixture = work / "sparc-llvm-floatarg.ll"
    fixture.write_text(llvm_abi_function("floatarg") + "\n")
    asm = fixture.with_suffix(".s")
    clang(SPARC, "-O2", "-Wno-override-module", "-S", fixture, "-o", asm)
    floating = ("f32",) + ("f64",) * 3 + ("f32",) * 13 + ("f64",)
    signature = ",".join(floating)
    decl = signature.replace("f32", "float").replace("f64", "double")
    translate(work, asm, {"floatarg": f"f64({signature})"}, f"""
double floatarg({decl});
static int check(void){{
    return floatarg(1.0f,2,3,4,5.0f,6.0f,7.0f,8.0f,9.0f,10.0f,11.0f,12.0f,13.0f,14.0f,15.0f,16.0f,17.0f,18)!=43;
}}
""")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="execute the pinned LLVM floating ABI fixture")
    parser.add_argument("--arm-runtime", type=Path, action="append", default=[],
                        help="ARM EABI objects or a library for 64-bit float/integer conversion helpers")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-sparc-float-") as directory:
        work = Path(directory)
        compiler(work, "O2", options.arm_runtime)
        compiler(work, "O0", options.arm_runtime)
        register_aliases(work)
        round_trip(work)
        target_count = len(TARGETS) if options.arm_runtime else len(TARGETS) - 1
        print(f"Passed Clang SPARC V9 floating-point code on {target_count} targets and register tests on {len(TARGETS)}.")
        if options.llvm_upstream:
            upstream(work)
            print("Passed the LLVM SPARC V9 floating argument fixture.")
