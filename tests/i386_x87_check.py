"""Compare native and translated Intel386 x87 arithmetic and calls."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from i386_check import BASE, DESTINATIONS

SOURCE = """
double mix(double a,double b,double c){return a*b+c;}
double excess(double a,double b,double c){return (a+b)-c;}
double divsum(double a,double b){return a/b+a;}
double diff(double a,double b){return b-a;}
float sumf(float a,float b){return a+b;}
double select_fp(double a,double b,unsigned mode){return mode ? a : -b;}
double absdiff(double a,double b){double x=a-b;return x<0?-x:x;}
extern double adapter(double,unsigned);
double caller(double a,double b,unsigned n){return adapter(a,n)*b;}
double callback(double(*f)(double,unsigned),double a,unsigned n){return f(a,n)+1.25;}
"""

HARNESS = """
double mix(double,double,double),excess(double,double,double),divsum(double,double),diff(double,double);
double select_fp(double,double,unsigned),absdiff(double,double),caller(double,double,unsigned);
double callback(unsigned,double,unsigned);
float sumf(float,float);
double adapter(double a,unsigned n){return a+n;}
static int check(void){
    if(excess(9007199254740992.0,1.0,9007199254740992.0)!=1.0) return 1;
    if(excess(0x1p64,1.0,0x1p64)!=0.0) return 2;
    if(excess(0x1p64,3.0,0x1p64)!=4.0) return 3;
    if(excess(0x1p64,2.0,0x1p64)!=2.0) return 4;
    for(unsigned i=0;i<COUNT;i++){
        unsigned a=(unsigned)vectors[i]&255, b=(unsigned)vectors[COUNT-1-i]&127;
        double x=(double)a-127, y=(double)b+1;
        if(mix(x,y,5)!=x*y+5 || divsum(x,4)!=x*.25+x || diff(x,y)!=y-x) return 5;
        if(sumf((float)x,.25f)!=(float)x+.25f || select_fp(x,y,i&1)!=(i&1 ? x : -y)) return 6;
        if(absdiff(x,y)!=(x>=y?x-y:y-x) || caller(x,y,3)!=(x+3)*y) return 7;
        if(callback((unsigned)(__UINTPTR_TYPE__)adapter,x,3)!=x+4.25) return 8;
    }
    return 0;
}
"""

SIGNATURES = {
    "mix": "f64(f64,f64,f64)", "excess": "f64(f64,f64,f64)",
    "divsum": "f64(f64,f64)", "diff": "f64(f64,f64)", "sumf": "f32(f32,f32)",
    "select_fp": "f64(f64,f64,u32)", "absdiff": "f64(f64,f64)", "caller": "f64(f64,f64,u32)",
    "callback": "f64(u32,f64,u32)",
}


def compiler_module(work, optimization, gcc=False, pic=False):
    prefix = ("gcc" if gcc else "clang") + optimization + ("-pic" if pic else "")
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text(SOURCE)
    relocation = ("-fPIC",) if pic else ("-fno-pic", "-fno-pie")
    flags = (optimization, "-mno-sse", "-mno-sse2", *relocation, "-S", source, "-o", assembly)
    if gcc:
        run("gcc", "-m32", "-fexcess-precision=fast", *flags)
    else:
        clang("i386", *flags)
    opts = [part for name, typ in SIGNATURES.items() for part in ("--signature", f"{name}={typ}")]
    call, = (i for i, line in enumerate(assembly.read_text().splitlines(), 1) if re.match(r"\s*calll?\s+\*", line))
    opts += ["--extern", "adapter=f64(f64,u32)", "--indirect", f"{call}=f64(f64,u32)"]
    executable(work, "i386", prefix + "-original", HARNESS, assembly, BASE)
    for target in DESTINATIONS:
        artifact = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *opts, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, HARNESS, artifact, BASE, mips_pic=pic and target in {"mips64", "mips64el"})


def extended_memory(work):
    assembly = work / "extended.s"
    assembly.write_text("""
.text
.globl spill80
spill80:
    subl $16,%esp
    fldl 20(%esp)
    faddl 28(%esp)
    fstpt (%esp)
    fldt (%esp)
    fsubl 20(%esp)
    addl $16,%esp
    retl
.globl extended_ops
extended_ops:
    fldl 4(%esp)
    fdivl 12(%esp)
    fsqrt
    retl
.globl int_convert
int_convert:
    fildl 4(%esp)
    fdivl 8(%esp)
    subl $4,%esp
    fisttpl (%esp)
    popl %eax
    retl
.globl div_zero
div_zero:
    fldl 4(%esp)
    fdivl 12(%esp)
    retl
""")
    harness = """
double spill80(double,double),extended_ops(double,double);
double div_zero(double,double);
int int_convert(int,double);
static int check(void){
    if(spill80(9007199254740992.0,1.0)!=1.0) return 1;
    if(spill80(0x1p64,3.0)!=4.0) return 2;
    if(extended_ops(81.0,9.0)!=3.0) return 3;
    if(int_convert(-95,9.0)!=-10 || int_convert(95,9.0)!=10
       || int_convert(1,0.0)!=(-2147483647-1)) return 4;
    union { double f; u64 bits; } result;
    result.f=div_zero(-0.0,1.0);
    if(result.bits!=0x8000000000000000ULL) return 5;
    result.f=div_zero(1.0,0.0);
    if(result.bits!=0x7ff0000000000000ULL) return 6;
    result.f=div_zero(0.0,0.0);
    if((result.bits&0x7ff0000000000000ULL)!=0x7ff0000000000000ULL
       || !(result.bits&0xfffffffffffffULL)) return 7;
    return 0;
}
"""
    executable(work, "i386", "extended-original", harness, assembly)
    for target in DESTINATIONS:
        artifact = work / f"extended-{target}.o"
        run(TOOL, assembly, "--from", "i386", "--signature", "spill80=f64(f64,f64)",
            "--signature", "extended_ops=f64(f64,f64)", "--signature", "int_convert=u32(u32,f64)",
            "--signature", "div_zero=f64(f64,f64)", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def internal_calls(work, pic):
    prefix = "returns-pic" if pic else "returns-absolute"
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text("""
__attribute__((noinline))
double add_extended(double a,double b){return a+b;}
__attribute__((noinline,visibility("hidden")))
double hidden_extended(double a,double b){return a+b;}
__attribute__((noinline,visibility("hidden")))
double forward_extended(double a,double b){return hidden_extended(a,b);}
double residual(double a,double b){return add_extended(a,b)-a;}
double residual_forward(double a,double b){return forward_extended(a,b)-a;}
typedef double (*entry)(double,double);
double residual_callback(entry f,double a,double b){return f(a,b)-a;}
__attribute__((noinline))
double forward_callback(entry f,double a,double b){return f(a,b);}
double residual_callback_tail(entry f,double a,double b){return forward_callback(f,a,b)-a;}
__attribute__((noinline,visibility("hidden")))
float add_float(float a,float b){return a+b;}
float residual_float(float a,float b){return add_float(a,b)-a;}
""")
    clang("i386", "-mno-sse", "-mno-sse2", "-O2", "-fPIC" if pic else "-fno-pic", "-S", source, "-o", assembly)
    text = assembly.read_text()
    if not re.search(r"\bcalll\s+add_extended(?:@PLT)?\b", text):
        raise AssertionError("expected a direct source call to add_extended")
    if not re.search(r"\bjm(?:p|pl)\s+hidden_extended\b", text):
        raise AssertionError("expected a source tail call to hidden_extended")
    harness = """
double add_extended(double,double),hidden_extended(double,double),residual(double,double),residual_forward(double,double);
double residual_callback(unsigned,double,double),forward_callback(unsigned,double,double);
double residual_callback_tail(unsigned,double,double);
float residual_float(float,float);
static double provider_add(double a,double b){volatile double rounded=a+11*b;return rounded;}
static int check(void){
    if(residual(0x1p53,1.0)!=1.0 || residual(0x1p64,3.0)!=4.0) return 1;
    if(residual_forward(0x1p53,1.0)!=1.0 || residual_forward(0x1p64,3.0)!=4.0) return 2;
    if(residual_float(0x1p24f,1.0f)!=1.0f) return 3;
    volatile double rounded=add_extended(0x1p53,1.0);
    if(rounded!=0x1p53) return 4;
    unsigned own=(unsigned)(__UINTPTR_TYPE__)add_extended;
    unsigned hidden=(unsigned)(__UINTPTR_TYPE__)hidden_extended;
    unsigned other=(unsigned)(__UINTPTR_TYPE__)provider_add;
    if(residual_callback(own,0x1p53,1.0)!=1.0 || residual_callback(other,0x1p53,1.0)!=12.0) return 5;
    rounded=forward_callback(own,0x1p53,1.0);
    if(rounded!=0x1p53) return 6;
    if(residual_callback_tail(hidden,0x1p53,1.0)!=1.0 || residual_callback_tail(other,0x1p53,1.0)!=12.0) return 7;
    return 0;
}
"""
    functions = ("add_extended", "hidden_extended", "forward_extended", "residual", "residual_forward")
    options = [part for name in functions for part in ("--signature", f"{name}=f64(f64,f64)")]
    options += ["--signature", "add_float=f32(f32,f32)", "--signature", "residual_float=f32(f32,f32)"]
    options += [part for name in ("residual_callback", "forward_callback", "residual_callback_tail")
                for part in ("--signature", f"{name}=f64(u32,f64,f64)")]
    callbacks = [i for i, row in enumerate(text.splitlines(), 1) if re.match(r"\s*(?:calll?|jmpl?)\s+\*", row)]
    if len(callbacks) != 2:
        raise AssertionError("expected two source indirect calls or jumps")
    options += [part for i in callbacks for part in ("--indirect", f"{i}=f64(f64,f64)")]
    executable(work, "i386", prefix + "-original", harness, assembly, BASE)
    for target in DESTINATIONS:
        artifact = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, BASE, mips_pic=pic and target in {"mips64", "mips64el"})
        if target == "x86_64" and pic:
            verify_interposition(work, artifact)


def verify_interposition(work, artifact):
    library = work / "returns.so"
    provider = work / "provider.so"
    source = work / "provider.c"
    source.write_text("double add_extended(double a,double b){return a+11*b;}\n")
    clang("x86_64", "-shared", "-fPIC", "-Wl,-z,text", artifact, "-o", library)
    clang("x86_64", "-shared", "-fPIC", source, "-o", provider)
    # Load in fresh processes so bindings can neither leak nor be cached between scenarios.
    for interpose, expected in ((False, 1.0), (True, 12.0)):
        script = """
import ctypes
import sys
if sys.argv[2]:
    ctypes.CDLL(sys.argv[2], mode=ctypes.RTLD_GLOBAL)
library = ctypes.CDLL(sys.argv[1])
residual = library.residual
residual.argtypes = [ctypes.c_double, ctypes.c_double]
residual.restype = ctypes.c_double
assert residual(2.0**53, 1.0) == float(sys.argv[3])
"""
        run("python3", "-c", script, library, provider if interpose else "", str(expected))


def rejected(work):
    assembly = work / "bad-x87.s"
    for body, diagnostic in (
        ("fstp %st(0)\nretl", "x87 stack underflow"),
        ("fld1\n" * 9 + "retl", "x87 stack overflow"),
        ("fld1\nretl", "incorrect x87 stack depth at return"),
        ("xorl %eax,%eax\nje .Ljoin\nfld1\n.Ljoin:\nretl", "x87 stack depth"),
        ("fldcw 4(%esp)\nretl", "unsupported i386 instruction fldcw"),
    ):
        assembly.write_text(f".text\n.globl bad\nbad:\n{body}\n")
        result = subprocess.run((TOOL, assembly, "--from", "i386", "--args", "0", "--target", "x86_64"),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--gcc", action="store_true")
    options = cli.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-i386-x87-") as tmp:
        work = Path(tmp)
        compiler_module(work, "-O2")
        compiler_module(work, "-O0")
        compiler_module(work, "-O2", pic=True)
        if options.gcc:
            compiler_module(work, "-O2", gcc=True)
        extended_memory(work)
        internal_calls(work, pic=False)
        internal_calls(work, pic=True)
        rejected(work)
    print("Passed Intel386 x87 arithmetic, extended-precision spills and calls, symbol interposition, and stack rejection checks.")
