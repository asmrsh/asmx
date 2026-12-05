"""Compare AAPCS32 VFP translations with original ARM and Thumb programs."""

from pathlib import Path
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run

TARGETS = (*ARCHES, "s390x", "thumbv7")
MIXED = "f64(f32,f64,f32,u64)"
WIDE = "f64(f32,f64,f64,f64,f64,f64,f64,f64,f64,f32,f64,f32,u64)"


def translate_matrix(work, source, mode, harness, signatures, *extras, fused=False):
    executable(work, "armv7", f"{source.stem}-original", "#define ORIGINAL_ARM\n" + harness, source)
    options = [part for signature in signatures for part in ("--signature", signature)]
    for arch in TARGETS:
        obj = work / f"{source.stem}-{arch}.o"
        isa = {"x86_64": ["--march", "haswell"], "thumbv7": ["--march", "armv8-a"]} if fused else {}
        run(TOOL, source, "--from", mode, *options, *extras, "--target", arch, *isa.get(arch, ()),
            "--emit", "obj", "-o", obj)
        runner = ("qemu-x86_64", "-cpu", "max") if fused and arch == "x86_64" else None
        executable(work, "armv7" if arch == "thumbv7" else arch, f"{source.stem}-{arch}", harness, obj, runner=runner)


def compiler_module(work, mode):
    source = work / "hardfloat.c"
    source.write_text("""
extern double helper(float,double,float,unsigned);
__attribute__((noinline)) double inner(float a,double b,float c,unsigned n) {
    return (double)a*b+(double)c+(double)n;
}
double caller(float a,double b,float c,unsigned n) {
    double preserve=inner(a,b,c,n);
    return preserve + helper(c,b,a,n);
}
__attribute__((noinline)) double spill(float f,double a,double b,double c,double d,double e,
                                      double g,double h,double i,float extra,double last,float tail,unsigned n) {
    return f+a+b+c+d+e+g+h+i+extra+last+tail+(double)n;
}
double relay(float f,double a,double b,double c,double d,double e,double g,double h,double i,
             float extra,double last,float tail,unsigned n) {
    return spill(f,a,b,c,d,e,g,h,i,extra,last,tail,n) + (double)n;
}
""")
    asm = work / f"hardfloat-{mode}.s"
    clang("armv7", "-mthumb" if mode == "thumbv7" else "-marm", "-O2", "-ffp-contract=off", "-S", source, "-o", asm)
    harness = """
#ifdef ORIGINAL_ARM
typedef unsigned word;
#else
typedef u64 word;
#endif
double caller(float,double,float,word);
double spill(float,double,double,double,double,double,double,double,double,float,double,float,word);
double relay(float,double,double,double,double,double,double,double,double,float,double,float,word);
double helper(float a,double b,float c,word n) { return (double)c*b - (double)a - (unsigned)n; }
static int check(void) {
    for (unsigned k=0; k<COUNT; ++k) {
        float a = (float)((int)k-20)*0.5f, c = (float)k*0.125f;
        double b = 7.25 - 0.5*k;
        unsigned n = (unsigned)vectors[k];
        if (caller(a,b,c,n) != (double)a*b*2) return 1;
        double expected = a+1.0+2.0+3.0+4.0+5.0+6.0+7.0+b+c+3.75+0.125+(double)n;
        if (spill(a,1,2,3,4,5,6,7,b,c,3.75,0.125f,n) != expected) return 2;
        if (relay(a,1,2,3,4,5,6,7,b,c,3.75,0.125f,n) != expected+(double)n) return 3;
    }
    return 0;
}
"""
    translate_matrix(work, asm, mode, harness, ("inner="+MIXED, "caller="+MIXED, "spill="+WIDE, "relay="+WIDE),
                     "--extern", "helper="+MIXED)


def scalar_instructions(work, mode):
    thumb = mode == "thumbv7"
    source = work / f"vfp-instructions-{mode}.s"
    source.write_text(".text\n.syntax unified\n.fpu neon-vfpv4\n" + (".thumb\n" if thumb else ".arm\n"))
    programs = {
        "compare_flags": ["vcmp.f64 d0,d1", "vmrs APSR_nzcv,fpscr", "mov.w r0,#0" if thumb else "mov r0,#0",
                          "orrmi r0,r0,#8", "orreq r0,r0,#4", "orrcs r0,r0,#2", "orrvs r0,r0,#1"],
        "as_unsigned": ["vcvt.u32.f64 s0,d0", "vmov r0,s0"],
        "as_signed": ["vcvt.s32.f64 s0,d0", "vmov r0,s0"],
        "float_root": ["vabs.f32 s0,s0", "vsqrt.f32 s0,s0"],
        "fused": ["vfma.f64 d0,d1,d2"],
        "fused_sub": ["vfms.f64 d0,d1,d2"],
        "fused_neg_add": ["vfnma.f64 d0,d1,d2"],
        "fused_neg_sub": ["vfnms.f64 d0,d1,d2"],
        "unfused": ["vmla.f64 d0,d1,d2"],
        "split_alias": ["vmov s1,r0", "vmov.32 r0,d0[1]", "vmov.32 d16[1],r0", "vmov.32 r0,d16[1]"],
        "frame_float": ["sub sp,sp,#8", "vstr d0,[sp]", "vldr s1,[sp,#4]", "vldr s0,[sp]", "add sp,sp,#8"],
    }
    with source.open("a") as program:
        for name, body in programs.items():
            program.write(f".globl {name}\n" + (".thumb_func\n" if thumb else "") + f"{name}:\n")
            for instruction in body:
                if thumb and instruction.startswith("orr"):
                    program.write(f"it {instruction.split()[0][3:]}\n")
                program.write(instruction + "\n")
            program.write(f"bx lr\n.size {name}, .-{name}\n")
    harness = """
#ifdef ORIGINAL_ARM
typedef unsigned word;
#else
typedef u64 word;
#endif
word compare_flags(double,double);
word as_unsigned(double);
word as_signed(double);
float float_root(float);
double fused(double,double,double);
double fused_sub(double,double,double);
double fused_neg_add(double,double,double);
double fused_neg_sub(double,double,double);
double unfused(double,double,double);
word split_alias(word);
double frame_float(double);
static int check(void) {
    double nan = __builtin_nan("");
    double inf = __builtin_inf();
    const double values[] = {0.0, -0.0, 1.0, -2.5, 2.75, inf, -inf, nan, 4294967300.0, 2147483650.0};
    for (unsigned i=0; i<sizeof(values)/sizeof(*values); ++i) {
        double a = values[i];
        for (unsigned j=0; j<sizeof(values)/sizeof(*values); ++j) {
            double b = values[j];
            unsigned expected = (a != a || b != b) ? 3 : a == b ? 6 : a < b ? 8 : 2;
            if (compare_flags(a,b) != expected) return 1;
        }
        unsigned expected_u = a != a || a <= 0 ? 0 : a >= 4294967295.0 ? 0xffffffffu : (unsigned)a;
        unsigned expected_s = a != a ? 0 : a <= -2147483648.0 ? 0x80000000u
            : a >= 2147483647.0 ? 0x7fffffffu : (unsigned)(int)a;
        if (as_unsigned(a) != expected_u || as_signed(a) != expected_s) return 2;
        if (a == a && frame_float(a) != a) return 3;
    }
    if (float_root(-6.25f) != 2.5f) return 4;
    const double a = 1.0+0x1p-27, b = 1.0-0x1p-27;
    if (fused(-1.0,a,b) != -0x1p-54 || fused_sub(1.0,a,b) != 0x1p-54
            || fused_neg_add(-1.0,a,b) != 0x1p-54 || fused_neg_sub(1.0,a,b) != -0x1p-54
            || unfused(-1.0,a,b) != 0.0) return 5;
    if (split_alias(0xff123456u) != 0xff123456u) return 6;
    return 0;
}
"""
    signatures = ("compare_flags=u64(f64,f64)", "as_unsigned=u64(f64)", "as_signed=u64(f64)",
                  "float_root=f32(f32)", "split_alias=1", "frame_float=f64(f64)",
                  *(name + "=f64(f64,f64,f64)" for name in
                    ("fused", "fused_sub", "fused_neg_add", "fused_neg_sub", "unfused")))
    translate_matrix(work, source, mode, harness, signatures, fused=True)


def rejected_vfp(work):
    source = work / "vfp-rejected.s"
    for code, signature, expected in (
        ("vmov.f32 s16,s0", "f32(f32)", "modified callee-saved registers: s16"),
        ("vmov.f32 s0,s1", "f32(f32)", "undefined register s1"),
        ("vmrs APSR_nzcv,fpscr\nmoveq r0,#42", "u64(u64)", "undefined register $fpscr_ZR"),
        ("vmsr fpscr,r0", "u64(u64)", "unsupported ARMv7 register fpscr"),
    ):
        source.write_text(f"f:\n{code}\nbx lr\n")
        result = subprocess.run([TOOL, source, "--from", "armv7", "--signature", f"f={signature}", "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode != 1 or expected not in result.stderr:
            raise RuntimeError(f"expected {expected!r} for {code!r}, got {result.stderr!r}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-arm-vfp-") as temporary:
        work = Path(temporary)
        for mode in ("armv7", "thumbv7"):
            compiler_module(work, mode)
            scalar_instructions(work, mode)
        rejected_vfp(work)
    print("Passed 20 ARM/Thumb VFP matrix executions and 4 rejection cases.")
