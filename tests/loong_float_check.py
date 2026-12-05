"""Compare LoongArch64 LP64D floating-point code with native QEMU executions."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from loong_check import TARGETS


def compare(work, source, options, harness, fma=False, vector_abi=False):
    executable(work, "loongarch64", source.stem + "-original", harness, source)
    for target in TARGETS:
        artifact = work / f"{source.stem}-{target}.o"
        x86_fma = fma and target == "x86_64"
        run(TOOL, source, "--from", "loongarch64", *options, "--target", target, "--emit", "obj", "-o", artifact,
            *(("--march", "haswell") if x86_fma else ()))
        runner = ("qemu-x86_64", "-cpu", "max") if x86_fma else None
        flags = ("-march=z13",) if vector_abi and target == "s390x" else ()
        executable(work, target, artifact.stem, harness, artifact, *flags, runner=runner)


def compiler_module(work):
    source = work / "float.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
__attribute__((noinline))
float blend(float a,U n,double b,U m,float c){return a*c+(float)(b-(double)n)+(float)m;}
float invoke(float a,U n,double b,U m,float c){return blend(a,n,b,m,c)*c;}
double callback(double (*f)(double,float),double a,float b){return f(a,b)+a;}
double tail_cb(double (*f)(double,float),double a,float b){return f(a,b);}
double gpr_fallback(double a,double b,double c,double d,double e,double f,double g,double h,float i,double j,U k){
    return a+b+c+d+e+f+g+h+i+j+k;
}
__attribute__((noinline))
double stack_float(U a,U b,U c,U d,U e,U f,U g,U h,
    double i,double j,double k,double l,double m,double n,double o,double p,float q,double r){
    return (double)(a+b+c+d+e+f+g+h)+i+j+k+l+m+n+o+p+q+r;
}
double forward_stack(U a,U b,U c,U d,U e,U f,U g,U h,
    double i,double j,double k,double l,double m,double n,double o,double p,float q,double r){
    return stack_float(a,b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r)+r;
}
double maximum(double a,double b){return a<b ? b:a;}
U integer(double a){return (U)a;}
static const volatile double constant=1.125;
double constant_value(double x) { return x+constant; }
""")
    asm = work / "compiler-float.s"
    clang("loongarch64", "-O2", "-mno-lsx", "-mno-lasx", "-ffp-contract=off", "-S", source, "-o", asm)
    lines = [i for i, line in enumerate(asm.read_text().splitlines(), 1)
             if re.fullmatch(r"\s*(?:jirl\s+\$(?:ra|zero),\s*\$(?!ra)\w+,\s*0|jr\s+\$(?!ra)\w+)", line)]
    assert len(lines) == 2, lines
    mixed = "f32(f32,u64,f64,u64,f32)"
    fallback = "f64(" + ",".join(["f64"] * 8 + ["f32", "f64", "u64"]) + ")"
    stacked = "f64(" + ",".join(["u64"] * 8 + ["f64"] * 8 + ["f32", "f64"]) + ")"
    compare(work, asm, ("--signature", f"blend={mixed}", "--signature", f"invoke={mixed}",
                        "--signature", "callback=f64(u64,f64,f32)", "--signature", "tail_cb=f64(u64,f64,f32)",
                        "--signature", f"gpr_fallback={fallback}", "--signature", f"stack_float={stacked}",
                        "--signature", f"forward_stack={stacked}", "--signature", "maximum=f64(f64,f64)",
                        "--signature", "integer=u64(f64)", "--signature", "constant_value=f64(f64)",
                        "--indirect", f"{lines[0]}=f64(f64,f32)", "--indirect", f"{lines[1]}=f64(f64,f32)"), """
float blend(float,u64,double,u64,float),invoke(float,u64,double,u64,float);
double callback(double (*)(double,float),double,float),tail_cb(double (*)(double,float),double,float);
double gpr_fallback(double,double,double,double,double,double,double,double,float,double,u64);
double stack_float(u64,u64,u64,u64,u64,u64,u64,u64,double,double,double,double,double,double,double,double,float,double);
double forward_stack(u64,u64,u64,u64,u64,u64,u64,u64,double,double,double,double,double,double,double,double,float,double);
double maximum(double,double), constant_value(double);
u64 integer(double);
static double cb(double a,float b) { return 2*a-b; }
static int check(void) {
    if(blend(1.5f,4,6.75,2,-2.0f)!=1.75f || invoke(1.5f,4,6.75,2,-2.0f)!=-3.5f) return 1;
    if(callback(cb,3.5,1.25f)!=9.25 || tail_cb(cb,3.5,1.25f)!=5.75) return 2;
    if(gpr_fallback(1,2,3,4,5,6,7,8,-0.5f,9.25,10)!=54.75) return 3;
    if(stack_float(1,2,3,4,5,6,7,8,1,2,3,4,5,6,7,8,-0.5f,9.25)!=80.75) return 4;
    if(forward_stack(1,2,3,4,5,6,7,8,1,2,3,4,5,6,7,8,-0.5f,9.25)!=90.0) return 5;
    if(maximum(1,2)!=2 || maximum(2,1)!=2 || constant_value(2.125)!=3.25) return 6;
    if(integer(2.75)!=2 || integer(0x1p63)!=(1ULL<<63)) return 7;
    return 0;
}
""")


def hand_assembly(work):
    asm = work / "float-ops.s"
    asm.write_text("""
.text
.globl fused
fused:
    fmadd.d $fa0,$fa0,$fa1,$fa2
    ret
.globl unordered
unordered:
    fcmp.cun.d $fcc7,$fa0,$fa1
    bcnez $fcc7,.Lnan
    fcmp.clt.d $fcc6,$fa0,$fa1
    movcf2gr $a0,$fcc6
    ret
.Lnan:
    li.d $a0,2
    ret
.globl signed_convert
signed_convert:
    ftintrz.l.d $fa0,$fa0
    movfr2gr.d $a0,$fa0
    ret
.globl insert_bits
insert_bits:
    movgr2fr.w $ft0,$a1
    srli.d $a0,$a0,32
    movgr2frh.w $ft0,$a0
    movfr2gr.d $a0,$ft0
    ret
.globl signed_load
signed_load:
    fldx.s $fa0,$a0,$a1
    fadd.s $fa0,$fa0,$fa0
    fst.s $fa0,$a0,0
    ret
.globl rounded
rounded:
    ftintrm.l.d $ft0,$fa0
    ftintrp.l.s $ft1,$fa1
    ftintrne.w.d $ft2,$fa2
    movfr2gr.d $a0,$ft0
    movfr2gr.d $a1,$ft1
    movfr2gr.s $a2,$ft2
    alsl.d $a0,$a1,$a0,1
    alsl.d $a0,$a0,$a2,2
    ret
.globl root_sign
root_sign:
    fsqrt.d $ft0,$fa0
    frint.d $ft0,$ft0
    fcopysign.d $fa0,$ft0,$fa1
    ret
""")
    compare(work, asm, ("--signature", "fused=f64(f64,f64,f64)", "--signature", "unordered=u64(f64,f64)",
                        "--signature", "signed_convert=u64(f64)", "--signature", "insert_bits=2",
                        "--signature", "signed_load=f32(u64,u64)", "--signature", "rounded=u64(f64,f32,f64)",
                        "--signature", "root_sign=f64(f64,f64)"), """
double fused(double,double,double),root_sign(double,double);
u64 unordered(double,double),signed_convert(double),insert_bits(u64,u64);
u64 rounded(double,float,double);
float signed_load(unsigned char *,u64);
static int check(void) {
    if(fused(0x1.0000002p0,0x1.ffffffcp-1,-1.0)!=-0x1p-54) return 1;
    if(unordered(1,2)!=1 || unordered(2,1)!=0 || unordered(__builtin_nan(""),2)!=2) return 2;
    if(signed_convert(-3.75)!=(u64)-3 || signed_convert(__builtin_nan(""))!=0 ||
       signed_convert(0x1p64)!=((1ULL<<63)-1)) return 3;
    if(insert_bits(0xABCDEF0112345678ULL,0x1234567887654321ULL)!=0xABCDEF0187654321ULL) return 4;
    _Alignas(4) unsigned char data[]={0,0,0,0,0,0,0xa0,0xbf};
    if(signed_load(data,4)!=-2.5f || data[0] || data[1] || data[2]!=0x20 || data[3]!=0xc0) return 5;
    if(rounded(-1.25,1.25f,2.5)!=10 || rounded(1.75,-0.75f,3.5)!=8) return 6;
    if(root_sign(6.25,-0.0)!=-2.0 || root_sign(12.25,1.0)!=4.0) return 7;
    return 0;
}
""", fma=True)


def rejected(work):
    asm = work / "bad.s"
    for text, contract, error in (
        ("fmov.s $fs0,$fa0", "f32(f32)", "modified callee-saved"),
        ("movgr2frh.w $fs0,$a0", "u64(u64)", "modified callee-saved"),
        ("movfr2gr.d $a0,$fa0", "u64(f32)", "undefined register freg0_hi"),
        ("movgr2fr.w $fa0,$a0\nmovfr2gr.d $a0,$fa0", "u64(u64)", "undefined register freg0_hi"),
        ("movcf2gr $a0,$fcc0", "u64()", "undefined register fcc0"),
    ):
        asm.write_text(f".text\n.globl f\nf:\n{text}\nret\n")
        result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--signature", f"f={contract}", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or error not in result.stderr:
            raise AssertionError((text, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-loong-float-") as temporary:
        work = Path(temporary)
        compiler_module(work)
        hand_assembly(work)
        rejected(work)
    print("Passed 17 LoongArch64 floating-point function checks across seven targets and 5 rejection cases.")
