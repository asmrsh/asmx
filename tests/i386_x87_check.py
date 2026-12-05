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
        rejected(work)
    print("Passed Intel386 x87 arithmetic, extended-precision spills, calls, and stack rejection checks.")
