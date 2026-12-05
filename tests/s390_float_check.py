"""Compare s390x binary floating-point instructions and ELF ABI calls with QEMU."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from power_check import TARGETS


def compare(work, source, harness, options, march="z13", fma=False):
    original = work / (source.stem + "-original.o")
    clang("s390x", f"-march={march}", "-c", source, "-o", original)
    executable(work, "s390x", original.stem, harness, original)
    for target in TARGETS:
        artifact = work / f"{source.stem}-{target}.o"
        x86_fma = fma and target == "x86_64"
        run(TOOL, source, "--from", "s390x", "--source-march", march, *options,
            "--target", target, "--emit", "obj", "-o", artifact, *(("--march", "haswell") if x86_fma else ()))
        runner = ("qemu-x86_64", "-cpu", "max") if x86_fma else None
        executable(work, target, artifact.stem, harness, artifact, runner=runner)


def compiled(work, march):
    source = work / "floating.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
__attribute__((noinline))
float mix(float a,U n,double b,U m,float c) { return a*c+(float)(b-(double)n)+(float)m; }
float invoke(float a,U n,double b,U m,float c) { return mix(a,n,b,m,c)*c; }
__attribute__((noinline))
double wide(float a,double b,float c,double d,float e,U f,U g,U h,U i,U j,U k,double l) {
    return a+b+c+d+e+f+g+h+i+j+k+l;
}
double invoke_wide(float a,double b,float c,double d,float e,U f,U g,U h,U i,U j,U k,double l) {
    return wide(a,b,c,d,e,f,g,h,i,j,k,l)+d;
}
double callback(double (*f)(double,float),double a,float b) { return f(a,b)+a; }
float negate(float a) { return -a; }
U trunc_unsigned(double a) { return (U)a; }
""")
    asm = work / f"floating-{march}.s"
    clang("s390x", f"-march={march}", "-O2", "-ffp-contract=off", "-S", source, "-o", asm)
    lines = [i for i, line in enumerate(asm.read_text().splitlines(), 1) if re.fullmatch(r"\s*basr\s+%r14,\s*%r\d+", line)]
    assert len(lines) == 1
    mixed = "f32(f32,u64,f64,u64,f32)"
    wide = "f64(f32,f64,f32,f64,f32,u64,u64,u64,u64,u64,u64,f64)"
    compare(work, asm, """
float mix(float,u64,double,u64,float);
float invoke(float,u64,double,u64,float);
double wide(float,double,float,double,float,u64,u64,u64,u64,u64,u64,double);
double invoke_wide(float,double,float,double,float,u64,u64,u64,u64,u64,u64,double);
double callback(double (*)(double,float),double,float);
float negate(float);
u64 trunc_unsigned(double);
static double cb(double a,float b) { return a-b*2; }
static int check(void) {
    if (mix(1.5f,4,6.75,2,-2.0f)!=1.75f) return 1;
    if (invoke(1.5f,4,6.75,2,-2.0f)!=-3.5f) return 2;
    if (wide(0.25f,2.5,0.5f,4.25,1.75f,6,7,8,9,10,11,12.5)!=72.75) return 3;
    if (invoke_wide(0.25f,2.5,0.5f,4.25,1.75f,6,7,8,9,10,11,12.5)!=77.0) return 4;
    if (callback(cb,4.75,1.25f)!=7.0) return 5;
    if (negate(3.5f)!=-3.5f || !__builtin_signbit(negate(0.0f))) return 6;
    if (trunc_unsigned(0x1p63)!=(1ULL<<63) || trunc_unsigned(2.75)!=2) return 7;
    return 0;
}
""", ("--signature", f"mix={mixed}", "--signature", f"invoke={mixed}", "--signature", f"wide={wide}",
      "--signature", f"invoke_wide={wide}", "--signature", "callback=f64(u64,f64,f32)",
      "--signature", "negate=f32(f32)", "--signature", "trunc_unsigned=u64(f64)",
      "--indirect", f"{lines[0]}=f64(f64,f32)"), march=march)


def hand_assembly(work):
    asm = work / "bfp.s"
    asm.write_text("""
.text
.globl fused
fused:
    madbr %f0,%f2,%f4
    br %r14
.globl fused_single
fused_single:
    maebr %f0,%f2,%f4
    br %r14
.globl difference
difference:
    msdbr %f0,%f2,%f4
    br %r14
.globl cc
cc:
    cdbr %f0,%f2
    jo .Lunordered
    jl .Lless
    lghi %r2,0
    br %r14
.Lunordered:
    lghi %r2,2
    br %r14
.Lless:
    lghi %r2,1
    br %r14
.globl float_memory
float_memory:
    aeb %f0,0(%r3)
    ste %f0,0(%r2)
    br %r14
.globl copy_lanes
copy_lanes:
    ldgr %f1,%r2
    ldr %f3,%f1
    ler %f3,%f0
    lcdfr %f4,%f3
    lgdr %r2,%f4
    br %r14
.globl convert
convert:
    cgdbr %r2,5,%f0
    br %r14
.globl round_to_even
round_to_even:
    cgdbr %r2,4,%f0
    br %r14
.globl round_away
round_away:
    cgdbr %r2,1,%f0
    br %r14
.globl round_up
round_up:
    cgdbr %r2,6,%f0
    br %r14
.globl round_down
round_down:
    cgdbr %r2,7,%f0
    br %r14
.globl root
root:
    sqebr %f0,%f0
    br %r14
""")
    contracts = ("--signature", "fused=f64(f64,f64,f64)", "--signature", "difference=f64(f64,f64,f64)",
                 "--signature", "cc=u64(f64,f64)", "--signature", "float_memory=f32(u64,u64,f32)",
                 "--signature", "copy_lanes=u64(u64,f32)", "--signature", "convert=u64(f64)", "--signature", "root=f32(f32)",
                 "--signature", "fused_single=f32(f32,f32,f32)", "--signature", "round_to_even=u64(f64)",
                 "--signature", "round_away=u64(f64)", "--signature", "round_up=u64(f64)", "--signature", "round_down=u64(f64)")
    compare(work, asm, """
double fused(double,double,double), difference(double,double,double);
float fused_single(float,float,float);
u64 cc(double,double), convert(double), round_to_even(double);
u64 round_away(double), round_up(double), round_down(double);
u64 copy_lanes(u64,float);
float float_memory(unsigned char *, const unsigned char *,float), root(float);
static int check(void) {
    if (fused(-1,0x1.0000002p0,0x1.ffffffcp-1)!=-0x1p-54) return 1;
    if (fused_single(-1,0x1.0008p0f,0x1.fffp-1f)!=-0x1p-26f) return 9;
    if (difference(1,0x1.0000002p0,0x1.ffffffcp-1)!=-0x1p-54) return 2;
    if (cc(1,2)!=1 || cc(2,2)!=0 || cc(3,2)!=0 || cc(__builtin_nan(""),2)!=2) return 3;
    _Alignas(4) unsigned char in[4]={0x3f,0xa0,0,0}, out[4]={0,0,0,0};
    if (float_memory(out,in,1.25f)!=2.5f || out[0]!=0x40 || out[1]!=0x20 || out[2] || out[3]) return 4;
    if (copy_lanes(0x12345678abcdef00ULL,1.25f)!=0xbfa00000abcdef00ULL) return 5;
    if (convert(-3.75)!=(u64)-3 || convert(__builtin_nan(""))!=(1ULL<<63)
        || convert(0x1p64)!=((1ULL<<63)-1)) return 6;
    if (round_to_even(2.5)!=2 || round_to_even(-3.5)!=(u64)-4) return 8;
    if (round_away(2.5)!=3 || round_away(-2.5)!=(u64)-3) return 10;
    if (round_up(2.25)!=3 || round_up(-2.25)!=(u64)-2) return 11;
    if (round_down(2.75)!=2 || round_down(-2.75)!=(u64)-3) return 12;
    if (root(6.25f)!=2.5f || !__builtin_signbit(root(-0.0f))) return 7;
    return 0;
}
""", contracts, fma=True)
    ir = subprocess.check_output([TOOL, asm, "--from", "s390x", "--source-march", "z13", *contracts,
                                  "--emit", "ir"], text=True)
    for pattern in (r"load atomic i32, ptr .* acquire, align 4", r"store atomic i32 .* release, align 4"):
        if not re.search(pattern, ir):
            raise AssertionError(f"missing aligned floating-point RAM access for {pattern}")


def rejected(work):
    asm = work / "invalid.s"
    cases = (
        ("ldr %f8,%f0", "f64(f64)", "modified callee-saved registers"),
        ("cgdbr %r2,2,%f0", "u64(f64)", "unsupported z/Architecture float-to-integer rounding mode"),
        ("ldr %f1,%f0\nlgdr %r2,%f1", "u64(f32)", "undefined register f1_lo"),
        ("lzer %f0", "f64()", "undefined register f0_lo"),
        ("wfasb %v0,%v2,%v4", "f64(f64,f32,f32)", "undefined register f0_lo"),
    )
    for body, sig, diagnostic in cases:
        asm.write_text(f".globl test\ntest:\n{body}\nbr %r14\n")
        result = subprocess.run((TOOL, asm, "--from", "s390x", "--source-march", "z14",
                                 "--signature", "test=" + sig, "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError((body, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-s390-float-") as temp:
        work = Path(temp)
        for march in ("z10", "z13"):
            compiled(work, march)
        hand_assembly(work)
        rejected(work)
    print("Passed 18 s390x floating-point translations, original QEMU executions, and 5 rejection cases.")
