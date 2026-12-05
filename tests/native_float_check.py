"""Execute typed floating-point translations across the native ABI matrix."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run


COUNT_ARGS = 18
PARAMS = ", ".join(f"float x{i}" for i in range(COUNT_ARGS))
SUM = " + ".join(f"x{i}" for i in range(COUNT_ARGS))
SOURCE = f"""
typedef unsigned long U;
typedef double (*float_callback)(double, float, U);
double mixed(double a, float b, long c) {{ return (a + (double)b) * (double)c; }}
float triple(float a, float b, float c) {{ return (a + b) * c; }}
float wide_single({PARAMS}) {{ return {SUM}; }}
extern double outside_float(double, float, U);
double invoke(double a, float b, U c) {{ return outside_float(a,b,c) + a; }}
double callback(double a, float b, U c, float_callback f) {{ return f(a,b,c); }}
double ratio(double a, double b) {{ return a / b; }}
extern U less_double(double,double), equal_double(double,double), other_double(double,double);
U verdict(double a, double b) {{
    if (a < b) return less_double(a,b);
    if (a == b) return equal_double(a,b);
    return other_double(a,b);
}}
"""

CHECK = f"""
double mixed(double, float, long);
float triple(float, float, float);
float wide_single({PARAMS});
double invoke(double, float, u64);
double callback(double, float, u64, u64);
double ratio(double, double);
u64 verdict(double, double);
static double provided(double a, float b, u64 c) {{ return (a * 2.5) - b + (double)c; }}
static u64 bits(double value) {{
    union {{ double fp; u64 bits; }} box = {{ .fp = value }};
    return box.bits;
}}
static int check(void) {{
    for (unsigned k = 0; k < COUNT; ++k) {{
        long c = (long)(vectors[k] % 10003) - 5001;
        double a = (double)c / 8.0;
        float b = (float)((long)(vectors[(k+1)%COUNT] % 511) - 255) / 4.0f;
        if (mixed(a, b, c) != ((a + (double)b) * (double)c))
            return 1;
        if (triple((float)a, b, 0.25f) != (((float)a + b) * 0.25f))
            return 2;
        if (wide_single({', '.join(f'b + {i}.0f' for i in range(COUNT_ARGS))}) != {COUNT_ARGS}.0f * b + {sum(range(COUNT_ARGS))}.0f)
            return 3;
        if (invoke(a,b,k) != provided(a,b,k)+a || callback(a,b,k,(u64)provided) != provided(a,b,k))
            return 4;
        if (bits(ratio(a,0.5)) != bits(a*2.0))
            return 5;
    }}
    if (bits(ratio(-0.0,1.0)) != 0x8000000000000000UL)
        return 6;
    if (bits(ratio(1.0,0.0)) != 0x7ff0000000000000UL)
        return 7;
    double exceptional = ratio(0.0,0.0);
    if (exceptional == exceptional)
        return 8;
    if (verdict(1.0, 2.0) != 1 || verdict(3.0, 2.0) != 3 ||
        verdict(2.0, 2.0) != 2 || verdict(-0.0, 0.0) != 2 ||
        verdict(exceptional, 2.0) != 3 || verdict(2.0, exceptional) != 3)
        return 9;
    return 0;
}}
"""


def scalar_matrix(work):
    c_file = work / "float.c"
    runtime = work / "provider.c"
    c_file.write_text(SOURCE)
    runtime.write_text("""typedef __UINT64_TYPE__ U;
double outside_float(double a,float b,U c) { return (a * 2.5) - b + (double)c; }
U less_double(double a,double b) { return 1; }
U equal_double(double a,double b) { return 2; }
U other_double(double a,double b) { return 3; }
""")
    indirect = {"x86_64": r"^\s*(?:callq?|jmpq?)\s+\*",
                "aarch64": r"^\s*(?:blr|br)\s+", "riscv64": r"^\s*(?:jalr|jr)\s+"}
    targets = (*ARCHES, "s390x")
    providers = {}
    for target in targets:
        providers[target] = work / f"provider-{target}.o"
        clang(target, "-O2", "-ffp-contract=off", "-c", runtime, "-o", providers[target])
    for arch in ARCHES:
        assembly = work / f"float-{arch}.s"
        clang(arch, "-S", "-O2", "-ffp-contract=off", c_file, "-o", assembly)
        sites = [i for i, line in enumerate(assembly.read_text().splitlines(), 1)
                 if re.match(indirect[arch], line)]
        if len(sites) != 1:
            raise RuntimeError(f"{arch}: expected an indirect floating callback")
        executable(work, arch, f"original-float-{arch}", CHECK, assembly, providers[arch])
        flags = (
            "--from", arch, "--signature", "mixed=f64(f64,f32,u64)",
            "--signature", "triple=f32(f32,f32,f32)", "--signature",
            f"wide_single=f32({','.join(['f32'] * COUNT_ARGS)})",
            "--signature", "invoke=f64(f64,f32,u64)", "--signature", "callback=f64(f64,f32,u64,u64)",
            "--signature", "ratio=f64(f64,f64)", "--signature", "verdict=u64(f64,f64)",
            "--extern", "outside_float=f64(f64,f32,u64)", "--extern", "less_double=u64(f64,f64)",
            "--extern", "equal_double=u64(f64,f64)", "--extern", "other_double=u64(f64,f64)",
            "--indirect", f"{sites[0]}=f64(f64,f32,u64)",
        )
        ir = subprocess.check_output([TOOL, assembly, *flags, "--emit", "ir"], text=True)
        if not all(expected in ir for expected in ("define double @mixed(double", "define float @wide_single(float",
                                                    "declare double @outside_float(double, float, i64)")):
            raise RuntimeError(f"{arch}: typed floating ABI was not retained")
        for target in targets:
            obj = work / f"float-{arch}-{target}.o"
            run(TOOL, assembly, *flags, "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", obj)
            executable(work, target, f"float-{arch}-{target}", CHECK, obj, providers[target])
        if arch == "x86_64":
            cross_os_float(work, assembly, flags, runtime)


def cross_os_float(work, assembly, flags, runtime):
    for target in ("x86_64-windows-msvc", "arm64-apple-macosx11.0"):
        code = work / f"{target}-float.o"
        provider = work / f"{target}-float-provider.o"
        run(TOOL, assembly, *flags, "--target", target, "--emit", "obj", "-o", code)
        run("clang", "--no-default-config", f"--target={target}", "-O2", "-c", runtime, "-o", provider)
        if target.startswith("x86_64"):
            image = work / "floating.dll"
            marker = work / "fltused.c"
            marker_obj = work / "fltused.obj"
            # This freestanding DLL uses no CRT. MSVC-target floating objects still reference its marker.
            marker.write_text("int _fltused = 0x9875;\n")
            run("clang", "--no-default-config", f"--target={target}", "-c", marker, "-o", marker_obj)
            run("lld-link", "/dll", "/noentry", "/nodefaultlib", f"/out:{image}",
                "/export:mixed", "/export:verdict", "/export:wide_single", code, provider, marker_obj)
            exports = subprocess.check_output(["llvm-readobj", "--coff-exports", image], text=True)
            expected = ("Name: mixed", "Name: verdict", "Name: wide_single")
        else:
            image = work / "floating.dylib"
            run("ld64.lld", "-dylib", "-arch", "arm64", "-platform_version", "macos", "11.0", "11.0",
                "-o", image, code, provider)
            exports = subprocess.check_output(["llvm-nm", "-P", "--defined-only", "--extern-only", image], text=True)
            expected = ("_mixed T", "_verdict T", "_wide_single T")
        if not all(export in exports for export in expected):
            raise RuntimeError(f"{target}: missing floating ABI export")


def conversion_edges(work):
    sources = {
        "x86_64": ("cvttsd2siq %xmm0, %rax", "cvttss2sil %xmm0, %eax", None),
        "aarch64": ("fcvtzs x0, d0", "fcvtzs w0, s0", "fcvtzu x0, d0"),
        "riscv64": ("fcvt.l.d a0, fa0, rtz", "fcvt.w.s a0, fa0, rtz", "fcvt.lu.d a0, fa0, rtz"),
    }
    for arch, (wide, narrow, unsigned) in sources.items():
        assembly = work / f"conversions-{arch}.s"
        code = f".text\n.globl into_long\ninto_long:\n{wide}\nret\n.globl into_int\ninto_int:\n{narrow}\nret\n"
        flags = ["--signature", "into_long=u64(f64)", "--signature", "into_int=u64(f32)"]
        if unsigned:
            code += f".globl into_unsigned\ninto_unsigned:\n{unsigned}\nret\n"
            flags.extend(("--signature", "into_unsigned=u64(f64)"))
        assembly.write_text(code)
        expected = {
            "x86_64": ("0x8000000000000000UL", "0x8000000000000000UL", "0x80000000UL"),
            "aarch64": ("0", "0x7fffffffffffffffUL", "0x7fffffffUL"),
            "riscv64": ("0x7fffffffffffffffUL", "0x7fffffffffffffffUL", "0x7fffffffUL"),
        }
        nan, positive, positive32 = expected[arch]
        negative32 = "0xffffffff80000000UL" if arch == "riscv64" else "0x80000000UL"
        minus3 = "0xfffffffffffffffdUL" if arch == "riscv64" else "0xfffffffdUL"
        unsigned_check = (
            "u64 into_unsigned(double);\n#define UNSIGNED_NAN "
            + ("0xffffffffffffffffUL" if arch == "riscv64" else "0UL") + "\n"
            if unsigned else ""
        )
        harness = unsigned_check + f"""
u64 into_long(double);
u64 into_int(float);
static int check(void) {{
    const double n = __builtin_nan(""), p = __builtin_inf();
    if (into_long(n) != {nan} || into_long(p) != {positive})
        return 1;
    if (into_long(-p) != 0x8000000000000000UL || into_long(-3.875) != (u64)-3 ||
        into_long(3.875) != 3)
        return 2;
    if (into_int((float)p) != {positive32} || into_int((float)-p) != {negative32} ||
        into_int(-3.875f) != {minus3} || into_int(3.875f) != 3)
        return 3;
#ifdef UNSIGNED_NAN
    if (into_unsigned(n) != UNSIGNED_NAN || into_unsigned(p) != (u64)-1 ||
        into_unsigned(-3.875) != 0 || into_unsigned(3.875) != 3)
        return 4;
#endif
    return 0;
}}
"""
        executable(work, arch, f"original-conversions-{arch}", harness, assembly)
        for target in (*ARCHES, "s390x"):
            artifact = work / f"conversions-{arch}-{target}.o"
            run(TOOL, assembly, "--from", arch, *flags, "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", artifact)
            executable(work, target, f"conversions-{arch}-{target}", harness, artifact)



def portable_float(work):
    source = work / "scalar.pa"
    source.write_text("""
.func scale(x:f32, y:f64, z:u64) -> f64
    fpext.f64 x64, x
    sitofp.f64 factor, z
    fadd.f64 total, x64, y
    fmul.f64 result, total, factor
    ret result

.func root(a:f64) -> f64
    sqrt.f64 result, a
    ret result

.func selected(y:f64) -> f64
    call value, root, y
    fcmplt.f64 below, value, 0x4000000000000000
    br below, small
    ret value
small:
    fneg.f64 negative, value
    ret negative
""")
    check = """
double scale(float,double,u64);
double selected(double);
static int check(void) {
    return scale(1.25f, 2.75, 7) != 28.0 ||
           scale(0.5f, 0.5, (u64)-3) != -3.0 ||
           selected(1.0) != -1.0 || selected(4.0) != 2.0 || selected(16.0) != 4.0;
}
"""
    for target in (*ARCHES, "s390x"):
        obj = work / f"portable-fp-{target}.o"
        run(TOOL, source, "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", obj)
        executable(work, target, f"portable-fp-{target}", check, obj)


def checked_signatures(work):
    assembly = work / "invalid-typed.s"
    cases = (
        ("x86_64", "f:\n ret\n", ("--signature", "f=f64(f128)"), 2,
         "signature types are u32, u64, ptr, f32, f64"),
        ("x86_64", "f:\n ret\n", ("--signature", "f=f64(f32)"), 1,
         "undefined register xmm0_lo"),
        ("x86_64", "f:\n jmp g\n", ("--signature", "f=f32(f32)", "--extern", "g=f64(f32)"), 1,
         "tail call result type differs"),
        ("riscv64", "f:\n fadd.d fa0, fa0, fa0, rdn\n ret\n", ("--signature", "f=f64(f64)"), 1,
         "unsupported RV floating operands or rounding mode"),
    )
    for arch, code, flags, status, expected in cases:
        assembly.write_text(code)
        failed = subprocess.run([TOOL, assembly, "--from", arch, *flags, "--emit", "ir"],
                                capture_output=True, text=True)
        if failed.returncode != status or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"{arch}: unexpected typed-ABI diagnostic: {failed.stderr}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-float-test-") as temporary:
        work = Path(temporary)
        checked_signatures(work)
        scalar_matrix(work)
        conversion_edges(work)
        portable_float(work)
    print("Passed 12 typed native floating translations, 12 conversion targets, and 4 portable floating targets.")
    print("Linked typed floating libraries on Windows and macOS and passed 4 typed rejection cases.")
