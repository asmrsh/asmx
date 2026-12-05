"""Compare PowerPC64 ELFv2 scalar floating point with original QEMU executions."""

from pathlib import Path
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from power_check import POWER, TARGETS, compare
from power_indirect_check import sites


def compiler_module(work, arch):
    source = work / "float.c"
    source.write_text("""
typedef __UINT64_TYPE__ u64;
__attribute__((noinline))
float mix(float a, u64 n, double b, u64 m, float c) {
    return a*c + (float)(b-(double)n) + (float)m;
}
__attribute__((noinline))
double wide(double a,double b,double c,double d,double e,double f,double g,
            double h,double i,double j,double k,double l,double m,float n,double o,u64 p) {
    return a+b+c+d+e+f+g+h+i+j+k+l+m+n+o+p;
}
typedef float (*callback)(float,double,u64);
float invoke_callback(callback cb,float a,double b,u64 n) {
    return cb(a,b,n) + a;
}
float invoke(float a, u64 n, double b, u64 m, float c) {
    return mix(a,n,b,m,c)*c;
}
double invoke_wide(double a, double b, float c, u64 n) {
    return wide(a,b,a,b,a,b,a,b,a,b,a,b,a,c,b,n)+a;
}
""")
    asm = work / f"{arch}-compiler-float.s"
    clang(arch, "-O2", "-ffp-contract=off", "-S", source, "-o", asm)
    mixed = "f32(f32,u64,f64,u64,f32)"
    wide = "f64(" + ",".join(["f64"] * 13 + ["f32", "f64", "u64"]) + ")"
    compare(work, asm, arch, None, """
float mix(float,u64,double,u64,float);
float invoke(float,u64,double,u64,float);
float invoke_callback(float (*)(float,double,u64),float,double,u64);
static float callback(float a,double b,u64 n) { return (float)(a*b+n); }
double wide(double,double,double,double,double,double,double,double,double,double,double,double,double,float,double,u64);
double invoke_wide(double,double,float,u64);
static int check(void) {
    if (mix(1.5f,4,6.75,2,-2.0f) != 1.75f) return 1;
    if (invoke(1.5f,4,6.75,2,-2.0f) != -3.5f) return 2;
    if (wide(1,2,3,4,5,6,7,8,9,10,11,12,13,0.5f,15,16) != 122.5) return 3;
    if (invoke_wide(1.25,-2.0,0.5f,4) != 0.5) return 4;
    if (invoke_callback(callback,1.5f,2.5,3) != 8.25f) return 9;
    return 0;
}
""", "--signature", f"mix={mixed}", "--signature", f"invoke={mixed}",
       "--signature", f"wide={wide}", "--signature", "invoke_wide=f64(f64,f64,f32,u64)",
       "--signature", "invoke_callback=f32(u64,f32,f64,u64)", *sites(asm, ["f32(f32,f64,u64)"]))


def assembly_module(work, arch):
    source = work / f"{arch}-fp-ops.s"
    source.write_text("""
.abiversion 2
.section .rodata
.p2align 3
.Lfraction:
    .quad 0x3fe8000000000000
.text
.globl fused
fused:
    fmadd 1,1,2,3
    blr
.globl fused_vsx
fused_vsx:
    xsmaddadp 1,2,3
    blr
.globl less_or_unordered
less_or_unordered:
    fcmpu 0,1,2
    bun .Lunordered
    blt .Lless
    li 3,0
    blr
.Lless:
    li 3,1
    blr
.Lunordered:
    li 3,2
    blr
.globl constant
constant:
.Lconstant_global:
    addis 2,12,.TOC.-.Lconstant_global@ha
    addi 2,2,.TOC.-.Lconstant_global@l
.Lconstant_local:
    .localentry constant,.Lconstant_local-.Lconstant_global
    addis 3,2,.Lfraction@toc@ha
    lfd 1,.Lfraction@toc@l(3)
    blr
.globl trunc_signed
trunc_signed:
    xscvdpsxds 1,1
    mfvsrd 3,1
    blr
.globl trunc_unsigned
trunc_unsigned:
    fctiduz 1,1
    mffprd 3,1
    blr
.globl load_store
load_store:
    lfsx 1,3,4
    fadds 1,1,1
    stfs 1,0(3)
    blr
""")
    harness = """
double fused(double,double,double);
double fused_vsx(double,double,double);
u64 less_or_unordered(double,double);
double constant(void);
u64 trunc_signed(double), trunc_unsigned(double);
float load_store(unsigned char *,u64);
static int check(void) {
    if (fused(0x1.0000002p0,0x1.ffffffcp-1,-1.0) != -0x1p-54) return 5;
    if (fused_vsx(-1.0,0x1.0000002p0,0x1.ffffffcp-1) != -0x1p-54) return 6;
    if (less_or_unordered(1.0,2.0) != 1 || less_or_unordered(3.0,2.0) != 0
            || less_or_unordered(2.0,2.0) != 0 || less_or_unordered(__builtin_nan(""),2.0) != 2) return 7;
    if (constant() != 0.75) return 8;
    if (trunc_signed(-3.75) != (u64)-3 || trunc_signed(__builtin_nan("")) != (1ULL<<63)
            || trunc_signed(0x1p64) != ((1ULL<<63)-1)) return 10;
    if (trunc_unsigned(-0.75) != 0 || trunc_unsigned(__builtin_nan("")) != 0
            || trunc_unsigned(0x1p64) != ~0ULL || trunc_unsigned(0x1p63) != (1ULL<<63)) return 11;
#ifdef SOURCE_BIG
    _Alignas(4) unsigned char data[] = {0,0,0,0,0x3f,0xa0,0,0};
    const unsigned char expected[] = {0x40,0x20,0,0};
#else
    _Alignas(4) unsigned char data[] = {0,0,0,0,0,0,0xa0,0x3f};
    const unsigned char expected[] = {0,0,0x20,0x40};
#endif
    if (load_store(data,4) != 2.5f) return 12;
    for (unsigned i=0;i<4;i++) if (data[i] != expected[i]) return 13;
    return 0;
}
"""
    if arch == "powerpc64":
        harness = "#define SOURCE_BIG\n" + harness
    executable(work, arch, source.stem + "-original", harness, source)
    for target in TARGETS:
        artifact = work / f"{source.stem}-{target}.o"
        x86_fma = ("--march", "haswell") if target == "x86_64" else ()
        run(TOOL, source, "--from", arch, "--target", target, "--emit", "obj", "-o", artifact,
            "--signature", "fused=f64(f64,f64,f64)", "--signature", "fused_vsx=f64(f64,f64,f64)",
            "--signature", "less_or_unordered=u64(f64,f64)", "--signature", "constant=f64()",
            "--signature", "trunc_signed=u64(f64)", "--signature", "trunc_unsigned=u64(f64)",
            "--signature", "load_store=f32(u64,u64)", *x86_fma)
        runner = ("qemu-x86_64", "-cpu", "max") if x86_fma else None
        executable(work, target, artifact.stem, harness, artifact, runner=runner)


def rejected(work):
    for body, diagnostic in (
        ("fadd. 1,1,1", "requires FPSCR"),
        ("fmr 14,1", "return with modified callee-saved registers: f14"),
        ("mffs 1", "unsupported"),
    ):
        source = work / "invalid-float.s"
        source.write_text(f".globl f\nf:\n{body}\nblr\n")
        result = subprocess.run((TOOL, source, "--from", "powerpc64le", "--signature", "f=f64(f64)", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError((body, diagnostic, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-power-float-") as temporary:
        work = Path(temporary)
        for architecture in POWER:
            compiler_module(work, architecture)
            assembly_module(work, architecture)
        rejected(work)
    print("PowerPC64 ELFv2 floating-point checks passed")
