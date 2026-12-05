"""Execute AVX scalar and packed floating-point instructions against original x86-64 code."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import tempfile
from urllib.request import urlopen

from check import UPSTREAM, clang
from x86_avx_check import translate


COMPILE_SOURCE = """
double arithmetic(double a,float b,long c) { return (a+(double)b)*(double)c-a/b; }
float single(float a,float b,float c) { return (a+b)*c-a/b; }
float write_single(float *p,double x) { *p=(float)x; return *p; }
float read_single(const float *p) { return *p+0.5f; }
long as_long(double a) { return (long)a; }
unsigned select_lt(double a,double b) { return a<b; }
double fused(double a,double b,double c) { return __builtin_fma(a,b,c); }
"""
COMPILE_SIGNATURES = {
    "arithmetic": "f64(f64,f32,u64)",
    "single": "f32(f32,f32,f32)",
    "write_single": "f32(ptr,f64)",
    "read_single": "f32(ptr)",
    "as_long": "u64(f64)",
    "select_lt": "u32(f64,f64)",
    "fused": "f64(f64,f64,f64)",
}
COMPILE_HARNESS = """
double arithmetic(double,float,long), fused(double,double,double);
float single(float,float,float),write_single(void*,double),read_single(const void*);
long as_long(double);
unsigned select_lt(double,double);
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        long c=(long)(vectors[i]%501)-250;
        double a=(double)c/8;
        if(arithmetic(a,2.0f,c)!=(a+2.0)*c-a/2.0 || as_long(a)!=(long)a) return 1;
        if(single((float)a,0.5f,2.0f)!=1.0f) return 2;
    }
    unsigned char bytes[4]={0};
    if(write_single(bytes,2.5)!=2.5f || read_single(bytes)!=3.0f ||
       bytes[0] || bytes[1] || bytes[2]!=32 || bytes[3]!=64) return 3;
    if(!select_lt(-1.0,0.0) || select_lt(0.0,-0.0) || select_lt(__builtin_nan(""),2.0)) return 4;
    if(fused(0x1.0000002p0,0x1.ffffffcp-1,-1.0)!=-0x1p-54) return 5;
    return 0;
}
"""
TYPES = """
typedef __UINT32_TYPE__ u32;
#define V(name, scalar, bytes) typedef scalar name __attribute__((vector_size(bytes)));
V(S,float,16)
V(D,double,16)
V(I,u32,16)
V(W,u64,16)
V(Y,float,32)
V(Z,double,32)
static u32 single_bits(float x){union {float x; u32 i;} y={.x=x}; return y.i;}
static u64 double_bits(double x){union {double x; u64 i;} y={.x=x}; return y.i;}
"""
HAND = """
.text
.globl add_merge
add_merge:
    vaddss %xmm2,%xmm1,%xmm0
    ret
.globl move_merge
move_merge:
    vmovss %xmm0,%xmm1,%xmm0
    ret
.globl load_zero
load_zero:
    vmovss (%rdi),%xmm0
    ret
.globl convert_merge
convert_merge:
    vcvtsi2ssl (%rdi),%xmm0,%xmm0
    ret
.globl square
square:
    vsqrtsd %xmm1,%xmm0,%xmm0
    ret
.globl try_min
try_min:
    vminsd %xmm1,%xmm0,%xmm0
    ret
.globl rounded_int
rounded_int:
    vcvtss2sil %xmm0,%eax
    ret
.globl fused132
fused132:
    vfnmsub132sd %xmm2,%xmm1,%xmm0
    ret
.globl fused231
fused231:
    vfmadd231sd %xmm2,%xmm1,%xmm0
    ret
"""
HAND_SIGNATURES = {
    "add_merge": "f32x8(f32x8,f32x8,f32x8)",
    "move_merge": "f32x4(f32x4,f32x4)",
    "load_zero": "f32x8(ptr)",
    "convert_merge": "f32x4(ptr,f32x4)",
    "square": "f64x2(f64x2,f64x2)",
    "try_min": "f64(f64,f64)",
    "rounded_int": "u32(f32)",
    "fused132": "f64x2(f64x2,f64x2,f64x2)",
    "fused231": "f64x2(f64x2,f64x2,f64x2)",
}
HAND_HARNESS = """
Y add_merge(Y,Y,Y),load_zero(void*);
S move_merge(S,S),convert_merge(void*,S);
D square(D,D),fused132(D,D,D),fused231(D,D,D);
double try_min(double,double);
u32 rounded_int(float);
static int check(void){
    Y a={1,2,3,4,5,6,7,8},b={11,12,13,14,15,16,17,18},c={20,21,22,23,24,25,26,27};
    Y r=add_merge(a,b,c);
    unsigned char value[]={0,0,160,64}, integer[]={0xfd,0xff,0xff,0xff};
    Y loaded=load_zero(value);
    S move=move_merge((S){3,7,8,9},(S){4,10,11,12});
    S converted=convert_merge(integer,move);
    for(unsigned i=0;i<8;i++){
        if(r[i]!=(i==0?31:i<4?b[i]:0) || loaded[i]!=(i==0?5:0)) return 1;
        if(i<4 && (move[i]!=(i==0?3:9+i) || converted[i]!=(i==0?-3:9+(int)i))) return 2;
    }
    D d={2,19}, e={9,21}, f={4,27};
    D root=square(d,e), n=fused132(d,e,f), p=fused231(d,e,f);
    if(root[0]!=3 || root[1]!=19 || n[0]!=-17 || n[1]!=19 || p[0]!=38 || p[1]!=19) return 3;
    if(double_bits(try_min(+0.0,-0.0))!=1UL<<63 || try_min(__builtin_nan(""),2.0)!=2.0 ||
       try_min(2.0,__builtin_nan(""))==try_min(2.0,__builtin_nan(""))) return 4;
    if(rounded_int(2.5f)!=2 || rounded_int(3.5f)!=4 || rounded_int(-3.5f)!=(u32)-4 ||
       rounded_int(__builtin_nanf(""))!=0x80000000U || rounded_int(0x1p31f)!=0x80000000U) return 5;
    return 0;
}
"""
ROUND_BITS = (
    # Rounding results of -0.75, -0.5, +0.5, +1.5, +2.5, and -1.75.
    (0xbf800000, 0x80000000, 0, 0x40000000, 0x40000000, 0xc0000000),
    (0xbf800000, 0xbf800000, 0, 0x3f800000, 0x40000000, 0xc0000000),
    (0x80000000, 0x80000000, 0x3f800000, 0x40000000, 0x40400000, 0xbf800000),
    (0x80000000, 0x80000000, 0, 0x3f800000, 0x40000000, 0xbf800000),
)


def generated_tests():
    assembly, signatures, declarations, checks = [HAND], HAND_SIGNATURES.copy(), [], []

    def add(name, operation, signature, declaration, test):
        assembly.append(f".text\n.globl {name}\n{name}:\n{operation}\nret\n")
        signatures[name] = signature
        declarations.append(declaration)
        checks.append(test)

    for index in range(32):
        # Distinct hardware relations use the four bits of the expected result.
        truth = (2,1,3,8,13,14,12,7,10,9,11,0,5,6,4,15)[index % 16]
        for scalar, vec, bits, width in (("ss", "S", "single_bits", 32), ("sd", "D", "double_bits", 64)):
            name = f"cmp_{scalar}_{index}"
            kind = f"f{width}x{128 // width}"
            add(name, f"vcmp{scalar} ${index},%xmm1,%xmm0,%xmm0",
                f"{kind}({kind},{kind})", f"{vec} {name}({vec},{vec});",
                f"""
    for(unsigned r=0;r<4;r++){{
        {vec} a={{relation[r],17}}, b={{0,29}};
        {vec} c={name}(a,b);
        if({bits}(c[0])!=((({truth}>>r)&1)?(u{width})-1:0) || c[1]!=17) return {10+index};
    }}
""")
        for suffix, vec, bits, width, lanes in (
                ("ps", "S", "single_bits", 32, 4), ("pd", "D", "double_bits", 64, 2),
                ("ps", "Y", "single_bits", 32, 8), ("pd", "Z", "double_bits", 64, 4)):
            name = f"packed_{vec}_{index}"
            kind = f"f{width}x{lanes}"
            reg = "%ymm" if lanes * width == 256 else "%xmm"
            selector = -1 if index == 31 else index
            add(name, f"vcmp{suffix} ${selector},{reg}1,{reg}0,{reg}0", f"{kind}({kind},{kind})",
                f"{vec} {name}({vec},{vec});", f"""
    for(unsigned start=0;start<4;start++){{
        {vec} a={{0}}, b={{0}};
        for(unsigned i=0;i<{lanes};i++) a[i]=relation[(start+i)%4];
        {vec} c={name}(a,b);
        for(unsigned i=0;i<{lanes};i++){{
            unsigned r=(start+i)%4;
            if({bits}(c[i])!=((({truth}>>r)&1)?(u{width})-1:0)) return {70+index};
        }}
    }}
""")
    for mode in (0, 1, 2, 3, 4, 12):
        name = f"rnd_{mode}"
        values = ",".join(hex(x) for x in ROUND_BITS[0 if mode & 4 else mode])
        add(name, f"vroundss ${mode},%xmm1,%xmm0,%xmm0", "f32x4(f32x4,f32x4)", f"S {name}(S,S);",
            f"""
    {{
        const u32 expected[]={{{values}}};
        for(unsigned i=0;i<6;i++){{
            S v={name}((S){{0,7,8,9}},(S){{round_cases[i],3,4,5}});
            if(single_bits(v[0])!=expected[i] || v[1]!=7 || v[2]!=8 || v[3]!=9) return {50+mode};
        }}
    }}
""")
    checks.insert(0, """
    const double relation[]={-1,0,1,__builtin_nan("")};
    const float round_cases[]={-0.75f,-0.5f,0.5f,1.5f,2.5f,-1.75f};
""")
    full_harness = HAND_HARNESS.replace("    return 0;", "\n".join(checks + ["    return 0;"]))
    return "\n".join(assembly), signatures, "\n".join([TYPES, *declarations, full_harness])


def compiler(work):
    c_file = work / "compiler.c"
    c_file.write_text(COMPILE_SOURCE)
    for opt in ("-O0", "-O2"):
        asm = work / f"scalar{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-ffp-contract=off", "-S", c_file, "-o", asm)
        translate(work, asm, COMPILE_SIGNATURES, COMPILE_HARNESS)


def llvm_source(name, digest, filename=None):
    fixture = filename or f"{name}-intrinsics-x86.ll"
    url = f"{UPSTREAM.rsplit('/', 2)[0]}/X86/{fixture}"
    with urlopen(url, timeout=30) as response:
        raw = response.read()
    if sha256(raw).hexdigest() != digest:
        raise AssertionError(f"unexpected LLVM {name} fixture contents")
    return raw.decode()


def llvm_compile(work, name, fragments, signatures, harness, cpu_flags=(), **translation_options):
    ir = work / f"llvm-{name}.ll"
    ir.write_text("\n".join(['target triple = "x86_64-unknown-linux-gnu"', *fragments, ""]))
    assembly = ir.with_suffix(".s")
    clang("x86_64", "-O2", "-march=haswell", *cpu_flags, "-S", ir, "-o", assembly)
    translate(work, assembly, signatures, harness, **translation_options)


def upstream_fma(work):
    source = llvm_source("fma", "40aab6ce731461d20ecce66d11eba1abee846d91e83ae37a4bd48bdefbdeb426")
    bodies = dict((match[1], match[0]) for match in re.finditer(
        r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]+\) #0 \{\n.*?^}", source, re.M | re.S))
    signatures, declarations, checks = {}, [], []
    for op, result in (("fmadd", 13), ("fmsub", 7), ("fnmadd", -7), ("fnmsub", -13)):
        for suffix, vector, abi in (("ss", "S", "f32x4"), ("sd", "D", "f64x2")):
            for order in ("", "_bac"):
                name = f"test_x86_fma_v{op}{order}_{suffix}"
                signatures[name] = f"{abi}({abi},{abi},{abi})"
                declarations.append(f"{vector} {name}({vector},{vector},{vector});")
                checks.append(f"""
    {{
        {vector} result={name}(({vector}){{2,23}},({vector}){{5,37}},({vector}){{3,17}});
        if(result[0]!={result} || result[1]!={37 if order else 23}) return {len(checks) + 1};
    }}""")
    variants = (
        ("fmadd", 1, 1, 1), ("fmsub", 1, -1, -1), ("fnmadd", -1, 1, 1), ("fnmsub", -1, -1, -1),
        ("fmaddsub", 1, -1, 1), ("fmsubadd", 1, 1, -1),
    )
    for op, product, even, odd in variants:
        for suffix, vector, abi, lanes in (("ps", "S", "f32x4", 4), ("pd", "D", "f64x2", 2),
                                           ("ps_256", "Y", "f32x8", 8), ("pd_256", "Z", "f64x4", 4)):
            name = f"test_x86_fma_v{op}_{suffix}"
            signatures[name] = f"{abi}({abi},{abi},{abi})"
            declarations.append(f"{vector} {name}({vector},{vector},{vector});")
            checks.append(f"""
    {{
        {vector} a={{0}}, b={{0}}, c={{0}};
        for(unsigned i=0;i<{lanes};i++){{ a[i]=i+2; b[i]=2*i+3; c[i]=3*i+5; }}
        {vector} result={name}(a,b,c);
        for(unsigned i=0;i<{lanes};i++)
            if(result[i]!={product}*a[i]*b[i]+(i%2?{odd}:{even})*c[i]) return {len(checks) + 1};
    }}""")
    fragments = [*(bodies[name] for name in signatures),
                 *(line for line in source.splitlines() if line.startswith(("declare ", "attributes #0")))]
    harness = "\n".join([TYPES, *declarations, "static int check(void){", *checks, "return 0;\n}"])
    llvm_compile(work, "avx-fma", fragments, signatures, harness)
    print(f"Passed {len(signatures)} pinned LLVM scalar and packed FMA fixtures across seven targets.")


def upstream_compare(work):
    source = llvm_source("avx", "7363e0afe4caf71c833bc36209bb89b2f02f8127c8079f53c2c9d7944186970b")
    bodies = {match[1]: match[0] for match in re.finditer(
        r"^define [^\n]+ @(test_x86_avx_cmp_[a-z0-9_]+)\([^\n]+\) \{\n.*?^}", source, re.M | re.S)}
    signatures = {
        "test_x86_avx_cmp_pd_256": "f64x4(f64x4,f64x4)",
        "test_x86_avx_cmp_ps_256": "f32x8(f32x8,f32x8)",
        "test_x86_avx_cmp_ps_256_pseudo_op": "f32x8(f32x8,f32x8)",
    }
    fragments = [*(bodies[name] for name in signatures),
                 *(line for line in source.splitlines() if line.startswith("declare ") and " @llvm.x86.avx.cmp." in line)]
    harness = TYPES + """
Z test_x86_avx_cmp_pd_256(Z,Z);
Y test_x86_avx_cmp_ps_256(Y,Y), test_x86_avx_cmp_ps_256_pseudo_op(Y,Y);
static int check(void){
    Z a={1,__builtin_nan(""),1,3}, b={0,0,__builtin_nan(""),7};
    Y c={1,__builtin_nanf(""),1,3,9,__builtin_nanf(""),7,1};
    Y d={0,0,__builtin_nanf(""),7,9,0,__builtin_nanf(""),1};
    Z x=test_x86_avx_cmp_pd_256(a,b);
    Y y=test_x86_avx_cmp_ps_256(c,d), z=test_x86_avx_cmp_ps_256_pseudo_op(c,d);
    for(unsigned i=0;i<4;i++)
        if(double_bits(x[i])!=(i==0 || i==3 ? (u64)-1 : 0)) return 1;
    for(unsigned i=0;i<8;i++)
        if(single_bits(y[i])!=(i%4==0 || i%4==3 ? (u32)-1 : 0) || single_bits(z[i])!=(u32)-1) return 2;
    return 0;
}
"""
    llvm_compile(work, "avx-compare", fragments, signatures, harness)
    print(f"Passed {len(signatures)} pinned LLVM AVX packed comparisons across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM FMA and comparison tests")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-vex-scalar-") as temp:
        work = Path(temp)
        compiler(work)
        asm = work / "vex-scalar.s"
        source, signatures, harness = generated_tests()
        asm.write_text(source)
        translate(work, asm, signatures, harness)
        print("Passed Clang scalar FP and all 32 VEX predicates across scalar, XMM and YMM forms on seven targets.")
        if options.llvm_upstream:
            upstream_fma(work)
            upstream_compare(work)
