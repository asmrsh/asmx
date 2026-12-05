"""Execute AVX2 assembly translations with native and cross-compiled callers."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run
from loong_check import TARGETS


TYPES = """
typedef unsigned W __attribute__((vector_size(32)));
typedef unsigned char B __attribute__((vector_size(32)));
typedef float F __attribute__((vector_size(32)));
typedef W (*CB)(W,W);
"""
SOURCE = TYPES + """
W mix(W a,W b){return ((a+b)^b)<<3;}
void memory(void *out,const void *a,const void *b){
    W x,y; __builtin_memcpy(&x,a,32); __builtin_memcpy(&y,b,32);
    W z=mix(x,y); __builtin_memcpy(out,&z,32);
}
__attribute__((noinline)) W many(W a,W b,W c,W d,W e,W f,W g,W h,W i){
    return 2*a+b+c+d+e+f+g+h+i;
}
W tail(W a,W b,W c,W d,W e,W f,W g,W h,W i){
    __attribute__((musttail)) return many(i,b,c,d,e,f,g,h,a);
}
W invoke(W a,W b){return many(a,b,a,b,a,b,a,b,b)^a;}
W callback(CB fn,W a,W b){return fn(b,a)^a;}
F affine(F a,F b,F c){return a*b+c;}
"""
NINE_VECTORS = "i32x8(" + ",".join(["i32x8"] * 9) + ")"
SIGNATURES = {
    "mix": "i32x8(i32x8,i32x8)",
    "memory": "void(ptr,ptr,ptr)",
    "many": NINE_VECTORS,
    "tail": NINE_VECTORS,
    "invoke": "i32x8(i32x8,i32x8)",
    "callback": "i32x8(ptr,i32x8,i32x8)",
    "affine": "f32x8(f32x8,f32x8,f32x8)",
}
HARNESS = TYPES + """
W mix(W,W),invoke(W,W),callback(CB,W,W);
W tail(W,W,W,W,W,W,W,W,W);
void memory(void*,const void*,const void*);
F affine(F,F,F);
static W cb(W a,W b){return (a^b)-b;}
static void encode(unsigned char *p,unsigned n){
    for(unsigned i=0;i<4;i++) p[i]=n>>(8*i);
}
static unsigned decode(const unsigned char *p){
    unsigned n=0;
    for(unsigned i=0;i<4;i++) n|=(unsigned)p[i]<<(8*i);
    return n;
}
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        W a,b;
        unsigned char first[33],second[33],output[33];
        for(unsigned j=0;j<8;j++){
            a[j]=(unsigned)vectors[(i+3*j)%COUNT];
            b[j]=(unsigned)vectors[(i+2*j+1)%COUNT];
            encode(first+1+4*j,a[j]); encode(second+1+4*j,b[j]);
        }
        W result=mix(a,b), called=invoke(a,b), returned=callback(cb,a,b);
        W tailed=tail(a,b,a,b,a,b,a,b,b);
        memory(output+1,first+1,second+1);
        for(unsigned j=0;j<8;j++){
            unsigned expected=((a[j]+b[j])^b[j])<<3;
            if(result[j]!=expected || decode(output+1+4*j)!=expected) return 1;
            if(called[j]!=((5*a[j]+5*b[j])^a[j])) return 2;
            if(returned[j]!=(((b[j]^a[j])-a[j])^a[j])) return 3;
            if(tailed[j]!=4*a[j]+6*b[j]) return 6;
        }
    }
    F a={0x1.000002p0f,2,3,4,5,6,7,8},b={0x1.fffffcp-1f,3,4,5,6,7,8,9};
    F c={-1,4,5,6,7,8,9,10};
    F result=affine(a,b,c);
    if(result[0]!=-0x1p-46f) return 4;
    for(unsigned i=1;i<8;i++) if(result[i]!=a[i]*b[i]+c[i]) return 5;
    return 0;
}
"""
HAND = """
.text
.globl legacy
legacy:
    movaps %xmm1,%xmm0
    ret
.globl vex
vex:
    vmovaps %xmm1,%xmm0
    ret
.globl clear_upper
clear_upper:
    vzeroupper
    ret
.globl clear_all
clear_all:
    vzeroall
    ret
.globl halves
halves:
    vextracti128 $1,%ymm0,%xmm2
    vinserti128 $0,%xmm2,%ymm1,%ymm0
    vperm2i128 $0x82,%ymm1,%ymm0,%ymm0
    ret
.globl shuffle
shuffle:
    vpshufb %ymm1,%ymm0,%ymm0
    ret
.globl words
words:
    vpermd %ymm0,%ymm1,%ymm0
    ret
.globl mask
mask:
    vpmovmskb %ymm0,%eax
    ret
.globl shift
shift:
    vpsllvd %ymm1,%ymm0,%ymm0
    ret
"""
HAND_HARNESS = TYPES + """
W legacy(W,W),vex(W,W),clear_upper(W),clear_all(W),halves(W,W);
W words(W,W),shift(W,W);
B shuffle(B,B);
unsigned mask(B);
static int check(void){
    W a={1,2,3,4,5,6,7,8}, b={9,10,11,12,13,14,15,16};
    W keep=legacy(a,b), zero=vex(a,b), upper=clear_upper(a), all=clear_all(a), half=halves(a,b);
    W control={7,0,3,2,5,1,6,4}, shifted=shift(a,b), permuted=words(a,control);
    B data,selectors;
    for(unsigned i=0;i<32;i++){
        data[i]=i*9;
        selectors[i]=(15-(i&15))|(i%5==0?128:0);
    }
    B shuffled=shuffle(data,selectors);
    unsigned signs=0;
    for(unsigned i=0;i<32;i++){
        unsigned expected=selectors[i]&128?0:data[(i&16)|(selectors[i]&15)];
        signs|=(unsigned)(data[i]>>7)<<i;
        if(shuffled[i]!=expected) return 1;
    }
    if(mask(data)!=signs) return 2;
    for(unsigned i=0;i<8;i++){
        if(keep[i]!=(i<4?b[i]:a[i]) || zero[i]!=(i<4?b[i]:0)) return 3;
        if(upper[i]!=(i<4?a[i]:0) || all[i]) return 4;
        if(half[i]!=(i<4?b[i]:0)) return 5;
        if(shifted[i]!=(a[i]<<b[i]) || permuted[i]!=a[control[i]]) return 6;
    }
    return 0;
}
"""


def translate(work, asm, signatures, harness, extra=(), runner=("qemu-x86_64", "-cpu", "max")):
    flags = ("--from", "x86_64", "--source-march", "haswell", *extra)
    flags += tuple(flag for name, sig in signatures.items() for flag in ("--signature", f"{name}={sig}"))
    executable(work, "x86_64", asm.stem + "-original", harness, "-march=haswell", asm, runner=runner)
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        target_cpu = ("--march", "haswell") if target == "x86_64" else ()
        run(TOOL, asm, *flags, "--target", target, *target_cpu, "--emit", "obj", "-o", obj)
        cpu = {"x86_64": ("-march=haswell",), "s390x": ("-march=z13",)}.get(target, ())
        executable(work, target, obj.stem, harness, obj, *cpu, runner=runner if target == "x86_64" else None)


def compiler(work):
    src = work / "wide.c"
    src.write_text(SOURCE)
    for opt in ("-O0", "-O2"):
        asm = work / f"wide{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-fno-stack-protector", "-S", src, "-o", asm)
        call, = (i for i, line in enumerate(asm.read_text().splitlines(), 1) if re.search(r"callq\s+\*", line))
        translate(work, asm, SIGNATURES, HARNESS, ("--indirect", f"{call}=i32x8(i32x8,i32x8)"))


def handwritten(work):
    asm = work / "ymm-hand.s"
    asm.write_text(HAND)
    signatures = {name: "i32x8(i32x8,i32x8)" for name in ("legacy", "vex", "halves", "words", "shift")}
    signatures.update(clear_upper="i32x8(i32x8)", clear_all="i32x8(i32x8)",
                      shuffle="i8x32(i8x32,i8x32)", mask="u32(i8x32)")
    translate(work, asm, signatures, HAND_HARNESS)
    bad = work / "unaligned.s"
    bad.write_text(".text\n.globl f\nf:\nvmovdqa %ymm0,-56(%rsp)\nret\n")
    proc = subprocess.run([TOOL, bad, "--from", "x86_64", "--source-march", "haswell",
                           "--signature", "f=void(i32x8)", "--emit", "ir"], text=True, capture_output=True)
    if proc.returncode != 1 or "source stack access is not 32-byte aligned" not in proc.stderr:
        raise AssertionError(proc.stderr)


LLVM_SIGNATURES = {
    "pmovmskb": "u32(i8x32)",
    "psll_d": "i32x8(i32x8,i32x4)",
    "pshuf_b": "i8x32(i8x32,i8x32)",
    "permd": "i32x8(i32x8,i32x8)",
    "psllv_d_256": "i32x8(i32x8,i32x8)",
}
LLVM_HARNESS = TYPES + """
typedef unsigned Count __attribute__((vector_size(16)));
unsigned test_x86_avx2_pmovmskb(B);
W test_x86_avx2_psll_d(W,Count);
B test_x86_avx2_pshuf_b(B,B);
W test_x86_avx2_permd(W,W);
W test_x86_avx2_psllv_d_256(W,W);
static int check(void){
    B data,selectors;
    unsigned sign=0;
    for(unsigned i=0;i<32;i++){
        data[i]=97+9*i;
        selectors[i]=((i+9)&15)|(i%5==0?128:0);
        sign|=(unsigned)(data[i]>>7)<<i;
    }
    if(test_x86_avx2_pmovmskb(data)!=sign) return 1;
    B shuffled=test_x86_avx2_pshuf_b(data,selectors);
    for(unsigned i=0;i<32;i++){
        unsigned expected=selectors[i]&128?0:data[(i&16)|(selectors[i]&15)];
        if(shuffled[i]!=expected) return 2;
    }
    W values={7,17,31,61,127,255,511,777}, indices={7,8,11,2,29,1,14,4};
    W counts={0,1,15,31,32,33,255,~0u};
    W permuted=test_x86_avx2_permd(values,indices);
    W shifted=test_x86_avx2_psllv_d_256(values,counts);
    W small=test_x86_avx2_psll_d(values,(Count){3,0,99,99});
    W large=test_x86_avx2_psll_d(values,(Count){3,1,0,0});
    for(unsigned i=0;i<8;i++){
        if(permuted[i]!=values[indices[i]&7]) return 3;
        if(shifted[i]!=(counts[i]<32?values[i]<<counts[i]:0)) return 4;
        if(small[i]!=(values[i]<<3) || large[i]) return 5;
    }
    return 0;
}
"""


def llvm_fixtures(work, name, signatures, harness, **translation_options):
    url = f"{UPSTREAM.rsplit('/', 2)[0]}/X86/avx2-intrinsics-x86.ll"
    with urlopen(url, timeout=30) as response:
        data = response.read()
    if sha256(data).hexdigest() != "d02e138abe0b842d2cfdd6c1e0dfeda6a12dcc1886461f9705fe5f9c6562cca1":
        raise AssertionError("unexpected LLVM AVX2 fixture contents")
    text = data.decode()
    signatures = {f"test_x86_avx2_{name}": sig for name, sig in signatures.items()}
    pattern = r"^define [^\n]* @([a-zA-Z_0-9]+)\([^\n]*\) \{\n.*?^}"
    functions = {match[1]: match[0] for match in re.finditer(pattern, text, re.M | re.S)}
    selected = "\n".join(functions[name] for name in signatures)
    called = set(re.findall(r"@([\w.]+)\(", selected))
    declarations = [match[0] for match in re.finditer(r"^declare [^\n]* @([\w.]+)\([^)]*\)[^\n]*", text, re.M)
                    if match[1] in called]
    ir = work / f"llvm-avx2-{name}.ll"
    asm = ir.with_suffix(".s")
    ir.write_text("\n".join(['target triple = "x86_64-unknown-linux-gnu"', selected, *declarations, ""]))
    clang("x86_64", "-O2", "-march=haswell", "-S", ir, "-o", asm)
    translate(work, asm, signatures, harness, **translation_options)
    print(f"Passed {len(signatures)} pinned LLVM AVX2 {name} fixtures across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM AVX2 fixtures")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-avx-check-") as temp:
        directory = Path(temp)
        compiler(directory)
        handwritten(directory)
        print("Passed AVX2 compiler output, 256-bit call frames and vector-register aliases across seven targets.")
        if options.llvm_upstream:
            llvm_fixtures(directory, "arithmetic", LLVM_SIGNATURES, LLVM_HARNESS)
