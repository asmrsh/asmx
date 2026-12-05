"""Compare i386 SSE/SSE2 arithmetic and ABI boundaries across targets."""

import argparse
import hashlib
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from i386_check import BASE, DESTINATIONS
from native_vector_check import REFERENCE, SOURCES


SCALAR = """
float calc(float a,float b){return a*b+1.5f;}
double convert(int x,double y){return (double)x+y;}
int different(double a,double b){return a!=b ? 4 : 1;}
int truncate(double a){return (int)a;}
double invoke(double a,double b){extern double provider(double);return a*provider(b);}
float minimum(float a,float b){return a<b?a:b;}
"""

SCALAR_HARNESS = """
float calc(float,float),minimum(float,float);
double convert(int,double),invoke(double,double);
int different(double,double),truncate(double);
double provider(double b){return b+7.0;}
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        int x=(int)((unsigned)vectors[i]&255)-128;
        double y=(double)i+0.5;
        if(calc((float)x,2.0f)!=(float)x*2.0f+1.5f || convert(x,y)!=(double)x+y) return 1;
        if(different((double)x,y)!=4 || different(y,y)!=1) return 2;
        if(truncate((double)x+.25)!=(x<0?x+1:x) || invoke((double)x,y)!=x*(y+7.0)) return 3;
    }
    union { float fp; unsigned bits; } f={.bits=0x80000000U};
    if(minimum(1.0f,2.0f)!=1.0f) return 4;
    f.fp=minimum(0.0f,f.fp);
    if(f.bits!=0x80000000U) return 5;
    union { double fp; u64 bits; } u={.bits=0x7ff8000000000001ULL};
    if(different(u.fp,1.0)!=4 || truncate(u.fp)!=(-2147483647-1)) return 6;
    if(truncate(0x1p31)!=(-2147483647-1) || truncate(-0x1p31-2.0)!=(-2147483647-1)) return 7;
    return 0;
}
"""

SCALAR_SIGNATURES = {
    "calc": "f32(f32,f32)", "convert": "f64(u32,f64)", "different": "u32(f64,f64)",
    "truncate": "u32(f64)", "invoke": "f64(f64,f64)", "minimum": "f32(f32,f32)",
}
VECTOR_SIGNATURES = {
    "mix": "void(u32,u32,u32)", "saturate": "void(u32,u32,u32)", "signed_saturate": "void(u32,u32,u32)",
    "lane_order": "void(u32,u32)", "blend": "void(u32,u32,u32,u32)", "constant_mask": "void(u32,u32)",
}
LLVM_SSE2 = UPSTREAM.replace("/RISCV/alu64.ll", "/X86/sse2-intrinsics-x86.ll")
LLVM_SSE2_SHA256 = "aadf5bfa1a9d7b215dce3b319979a292ec7846a9d02229b3010f988654681e69"
VECTOR_TARGETS = (*DESTINATIONS, "thumbv7")


def vector_executable(work, target, name, harness, *files, pic=False):
    arch = "armv7" if target == "thumbv7" else target
    flags = {"i386": ("-msse2",), "s390x": ("-march=z13",)}.get(target, ())
    executable(work, arch, name, harness, *files, BASE, *flags, mips_pic=pic and target in {"mips64", "mips64el"})


def compiler_module(work, optimization, pic):
    mode = "pic" if pic else "absolute"
    prefix = f"sse-{optimization[1:]}-{mode}"
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text(SOURCES + SCALAR)
    clang("i386", "-msse2", "-mfpmath=sse", optimization, "-fPIC" if pic else "-fno-pic", "-S", source, "-o", assembly)
    code = assembly.read_text()
    if "%xmm" not in code or "cvttsd2si" not in code:
        raise AssertionError(f"{prefix} did not emit SSE instructions")
    signatures = [part for name, typ in (VECTOR_SIGNATURES | SCALAR_SIGNATURES).items()
                  for part in ("--signature", f"{name}={typ}")]
    signatures += ["--extern", "provider=f64(f64)"]
    vector_check = re.sub(r"(?m)^void \w+\([^\n]+\);", lambda match: match[0].replace("u64", "unsigned"), REFERENCE)
    vector_check = vector_check.replace("(u64)", "(unsigned)(__UINTPTR_TYPE__)")
    vector_check = (vector_check.replace("static int check(void)", "static int check_vectors(void)")
                    .replace("_Alignas(16) unsigned char a[16]", "static _Alignas(16) unsigned char a[16]"))
    harness = vector_check + SCALAR_HARNESS.replace("static int check(void)", "static int check_scalars(void)")
    harness += """
static int check(void){
    int code=check_vectors();
    if(code) return code;
    code=check_scalars();
    return code ? code+32 : 0;
}
"""
    executable(work, "i386", prefix + "-original", harness, assembly, BASE)
    for target in DESTINATIONS:
        out = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *signatures, "--target", target, "--emit", "obj", "-o", out)
        executable(work, target, out.stem, harness, out, BASE, mips_pic=pic and target in {"mips64", "mips64el"})


def stack_access(work):
    assembly = work / "spill.s"
    assembly.write_text("""
.text
.globl spill
spill:
    subl $28,%esp
    movl 32(%esp),%eax
    movups (%eax),%xmm0
    movaps %xmm0,(%esp)
    calll provider
    movaps (%esp),%xmm1
    movl 36(%esp),%ecx
    movups %xmm1,(%ecx)
    addl $28,%esp
    retl
.globl lanes
lanes:
    movl 4(%esp),%eax
    movl 8(%esp),%ecx
    movups (%ecx),%xmm0
    addss 12(%esp),%xmm0
    movups %xmm0,(%eax)
    pshufhw $27,%xmm0,%xmm0
    pslldq $2,%xmm0
    movups %xmm0,16(%eax)
    movhlps %xmm0,%xmm1
    movlps %xmm1,32(%eax)
    movd %xmm1,%edx
    movl %edx,40(%eax)
    retl
""")
    harness = """
static unsigned char a[16],b[44];
void provider(void){}
void spill(unsigned,unsigned);
void lanes(unsigned,unsigned,float);
static int check(void){
    for(unsigned i=0;i<16;i++) a[i]=(unsigned char)(i*11+7);
    spill((unsigned)(__UINTPTR_TYPE__)a,(unsigned)(__UINTPTR_TYPE__)b);
    for(unsigned i=0;i<16;i++) if(a[i]!=b[i]) return 1;
    a[0]=a[1]=0; a[2]=0x80; a[3]=0x3f;
    lanes((unsigned)(__UINTPTR_TYPE__)b,(unsigned)(__UINTPTR_TYPE__)a,2.0f);
    if(b[0]!=0 || b[1]!=0 || b[2]!=0x40 || b[3]!=0x40) return 2;
    for(unsigned i=4;i<16;i++) if(a[i]!=b[i]) return 3;
    if(b[16]!=0 || b[17]!=0) return 4;
    for(unsigned i=0;i<14;i++){
        unsigned source=i<8?i:14-2*((i-8)/2)+(i&1);
        if(b[18+i]!=b[source]) return 5;
    }
    for(unsigned i=0;i<8;i++) if(b[32+i]!=b[24+i]) return 6;
    for(unsigned i=0;i<4;i++) if(b[40+i]!=b[24+i]) return 7;
    return 0;
}
"""
    executable(work, "i386", "spill-original", harness, assembly, BASE)
    for target in DESTINATIONS:
        out = work / f"spill-{target}.o"
        run(TOOL, assembly, "--from", "i386", "--signature", "spill=void(u32,u32)",
            "--signature", "lanes=void(u32,u32,f32)", "--extern", "provider=void()",
            "--target", target, "--emit", "obj", "-o", out)
        executable(work, target, out.stem, harness, out, BASE)


def vector_abi(work, pic):
    prefix = "vector-abi-pic" if pic else "vector-abi-absolute"
    source, assembly = work / f"{prefix}.c", work / f"{prefix}.s"
    source.write_text("""
typedef unsigned V __attribute__((vector_size(16)));
typedef V (*vector_fn)(V,V,V,unsigned,V,V);
extern V provider(V,V,V,unsigned,V,V);
V vector_args(V a,V b,V c,unsigned n,V d,V e){return (a+b)^(c+d+e+n);}
V vector_call(V a,V b,V c,unsigned n,V d,V e){return provider(a,b,c,n,d,e)^a;}
V vector_callback(V a,V b,V c,unsigned n,V d,V e,vector_fn f){return f(a,b,c,n,d,e)^b;}
__attribute__((noinline)) double vector_float(V a,double x){return (double)(int)a[0]+x;}
double vector_float_call(V a,double x){return vector_float(a,x)*2.0;}
""")
    clang("i386", "-msse2", "-mfpmath=sse", "-O2", "-fPIC" if pic else "-fno-pic", "-S", source, "-o", assembly)
    callback, = (i for i, row in enumerate(assembly.read_text().splitlines(), 1) if re.search(r"\bcalll\s+\*", row))
    sig = "i32x4(i32x4,i32x4,i32x4,u32,i32x4,i32x4)"
    callback_sig = sig[:-1] + ",u32)"
    options = ("--signature", f"vector_args={sig}", "--signature", f"vector_call={sig}",
               "--signature", f"vector_callback={callback_sig}", "--extern", f"provider={sig}", "--indirect",
               f"{callback}={sig}", "--signature", "vector_float=f64(i32x4,f64)",
               "--signature", "vector_float_call=f64(i32x4,f64)")
    harness = """
typedef unsigned V __attribute__((vector_size(16)));
V vector_args(V,V,V,unsigned,V,V),vector_call(V,V,V,unsigned,V,V);
V vector_callback(V,V,V,unsigned,V,V,unsigned);
double vector_float_call(V,double);
V provider(V a,V b,V c,unsigned n,V d,V e){return a^b^(c+n)^d^e;}
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        unsigned n=(unsigned)vectors[i];
        V a={3,n,17,19}, b={n,15,97,74}, c={4,31,n,50}, d={87,2,9,n}, e={73,n,37,17};
        V x=vector_args(a,b,c,n,d,e), y=vector_call(a,b,c,n,d,e);
        V z=vector_callback(a,b,c,n,d,e,(unsigned)(__UINTPTR_TYPE__)provider);
        V expected=provider(a,b,c,n,d,e);
        for(unsigned j=0;j<4;j++){
            if(x[j]!=((a[j]+b[j])^(c[j]+d[j]+e[j]+n))) return 1;
            if(y[j]!=(expected[j]^a[j]) || z[j]!=(expected[j]^b[j])) return 2;
        }
        if(vector_float_call(a,9.5)!=25.0) return 3;
    }
    return 0;
}
"""
    vector_executable(work, "i386", prefix + "-original", harness, assembly)
    for target in VECTOR_TARGETS:
        out = work / f"{prefix}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *options, "--target", target, "--emit", "obj", "-o", out)
        vector_executable(work, target, out.stem, harness, out, pic=pic)


def upstream_sse2(work):
    with urlopen(LLVM_SSE2, timeout=15) as response:
        blob = response.read()
    if hashlib.sha256(blob).hexdigest() != LLVM_SSE2_SHA256:
        raise ValueError("unexpected content in pinned LLVM SSE2 fixtures")
    upstream = blob.decode()
    types = ["typedef unsigned char B __attribute__((vector_size(16)));",
             "typedef double D __attribute__((vector_size(16)));"]
    functions = []
    checks = ["test_x86_sse2_movmsk_pd((D){-1.0,1.0})!=1",
              "test_x86_sse2_pmovmskb_128(signs)!=0x8001U"]
    prototypes = ["unsigned test_x86_sse2_movmsk_pd(D);", "unsigned test_x86_sse2_pmovmskb_128(B);"]
    signatures = {"movmsk_pd": "u32(f64x2)", "pmovmskb_128": "u32(i8x16)"}
    for suffix, width, integer in (("w", 16, "short"), ("d", 32, "int"), ("q", 64, "long long")):
        lanes = 128 // width
        v = f"V{width}"
        scalar = f"i{width}x{lanes}"
        types.append(f"typedef unsigned {integer} {v} __attribute__((vector_size(16)));")
        check = [f"static int shifts{width}(u64 input,u64 amount){{",
                 f"{v} a={{0}}, counts={{0}};",
                 f"for(unsigned i=0;i<{lanes};i++) a[i]=(input^(i*0x9e3779b97f4a7c15ULL));",
                 f"for(unsigned i=0;i<{64//width};i++) counts[i]=amount>>(i*{width});",
                 f"counts[{64//width}]=0xffff;"]
        for op, operator in (("psll", "<<"), ("psrl", ">>"), ("psra", ">>")):
            if op == "psra" and width == 64:
                continue
            name = op + "_" + suffix
            immediate = op + "i_" + suffix
            prototypes += [f"{v} test_x86_sse2_{name}({v},{v});", f"{v} test_x86_sse2_{immediate}({v});"]
            signatures[name] = f"{scalar}({scalar},{scalar})"
            signatures[immediate] = f"{scalar}({scalar})"
            check += [f"{v} {op}=test_x86_sse2_{name}(a,counts);",
                      f"{v} {op}i=test_x86_sse2_{immediate}(a);",
                      f"for(unsigned i=0;i<{lanes};i++){{"]
            if op == "psra":
                expected = f"(unsigned {integer})((signed {integer})a[i] >> (amount<{width}?amount:{width-1}))"
                fixed = f"(unsigned {integer})((signed {integer})a[i]>>7)"
            else:
                expected = f"(amount<{width}?(unsigned {integer})((u64)a[i]{operator}amount):0)"
                fixed = f"(unsigned {integer})((u64)a[i]{operator}7)"
            check += [f"if({op}[i]!={expected} || {op}i[i]!={fixed}) return 1;", "}"]
        check += ["return 0;", "}"]
        checks.append(f"shifts{width}(vectors[i],counts[j])")
        functions.extend(check)
    cases = []
    for name in signatures:
        case = re.search(rf"(?m)^define[^\n]*@test_x86_sse2_{name}\(.*?^}}", upstream, re.S | re.M)
        if not case:
            raise ValueError(f"missing pinned LLVM fixture for {name}")
        cases.append(case[0])
    declarations = re.findall(r"(?m)^declare[^\n]+$", upstream)
    ir, assembly = work / "llvm-sse2.ll", work / "llvm-sse2.s"
    ir.write_text("\n\n".join([*declarations, *cases]) + "\n")
    clang("i386", "-msse2", "-O2", "-S", "-Wno-override-module", "-x", "ir", ir, "-o", assembly)
    harness = "\n".join([*types, *prototypes, *functions]) + """
static int check(void){
    const u64 counts[]={0,1,15,16,17,31,32,33,63,64,65,0x100000000ULL,0xffffffffffffffffULL};
    B signs={0};
    signs[0]=128;
    signs[15]=255;
    for(unsigned i=0;i<COUNT;i++)
        for(unsigned j=0;j<sizeof(counts)/sizeof(*counts);j++)
            if(""" + " || ".join(checks) + """) return 1;
    return 0;
}
"""
    vector_executable(work, "i386", "llvm-sse2-original", harness, assembly)
    options = [part for name, typ in signatures.items() for part in ("--signature", f"test_x86_sse2_{name}={typ}")]
    for target in VECTOR_TARGETS:
        out = work / f"llvm-sse2-{target}.o"
        run(TOOL, assembly, "--from", "i386", *options, "--target", target, "--emit", "obj", "-o", out)
        vector_executable(work, target, out.stem, harness, out)


def rejected(work):
    assembly = work / "bad-sse.s"
    for body, expected in (
        ("pxor %xmm0,%xmm0\nsubl $16,%esp\nmovaps %xmm0,(%esp)\naddl $16,%esp\nretl",
         "not 16-byte aligned"),
        ("subl $12,%esp\npxor %xmm0,%xmm0\ncalll provider\nmovd %xmm0,%eax\naddl $12,%esp\nretl",
         "undefined register xmm0_f32"),
    ):
        assembly.write_text(f".text\n.globl wrong\nwrong:\n{body}\n")
        result = subprocess.run((TOOL, assembly, "--from", "i386", "--args", "0", "--extern", "provider=void()",
                                 "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--llvm-upstream", action="store_true", help="exercise pinned LLVM SSE2 intrinsics")
    opts = cli.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-i386-simd-") as directory:
        work = Path(directory)
        compiler_module(work, "-O2", False)
        compiler_module(work, "-O2", True)
        compiler_module(work, "-O0", True)
        stack_access(work)
        vector_abi(work, pic=False)
        vector_abi(work, pic=True)
        rejected(work)
        if opts.llvm_upstream:
            upstream_sse2(work)
    print("Passed i386 SSE/SSE2 arithmetic, data references, ABI conversions, and stack spills on eleven Linux targets.")
    print("Passed packed i386 vector arguments, results, callbacks, and mixed floating calls on twelve Linux targets.")
    if opts.llvm_upstream:
        print("Passed 18 pinned LLVM SSE2 intrinsics on twelve Linux targets.")
