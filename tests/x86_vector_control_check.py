"""Compare vector flag tests and packed integer operations on Linux targets."""

import argparse
from pathlib import Path
import re
import tempfile

from check import TOOL, clang, executable, run
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source
from x86_packed_convert_check import Cases, SCALARS


TEST_DATA = """
    const unsigned long largest=FULL_MASK;
    for(unsigned pattern=0;pattern<7;pattern++){
        V a={0}, b={0};
        a[LANES-1]=(pattern==1 || pattern==3) ? largest : pattern==4 ? 8 : 0;
        b[LANES-1]=(pattern>=1 && pattern<=3) ? largest : pattern==4 ? 8 : 0;
        if(pattern==3) b[0]=largest;
        if(pattern==5){ a[1]=largest; b[0]=largest; }
        if(pattern==6){ a[0]=largest; b[1]=largest; a[1]=largest; b[0]=1; }
        unsigned z=1,c=1;
        for(unsigned i=0;i<LANES;i++){
            if(((a[i]&b[i])&BIT_MASK)!=0) z=0;
            if((((unsigned long)b[i]&~(unsigned long)a[i])&BIT_MASK)!=0) c=0;
        }
        CHECK
    }
"""

CONDS = (
    ("e", "z"), ("ne", "!z"), ("b", "c"), ("ae", "!c"), ("be", "c||z"), ("a", "!c&&!z"),
    ("l", "0"), ("ge", "1"), ("le", "z"), ("g", "!z"), ("s", "0"), ("ns", "1"),
    ("o", "0"), ("no", "1"), ("p", "0"), ("np", "1"),
)
OPS = {f"p{op}{s}{w}": (kind, op, s == "s")
       for op in ("min", "max") for s in ("s", "u") for w, kind in (("b", 8), ("w", 16), ("d", 32))}
OPS.update({f"psign{w}": (kind, "sign", True) for w, kind in (("b", 8), ("w", 16), ("d", 32))})
OPS.update({f"pabs{w}": (kind, "abs", True) for w, kind in (("b", 8), ("w", 16), ("d", 32))})
OPS.update({"pavgb": (8, "avg", False), "pavgw": (16, "avg", False)})
SHIFT = ("vpsllvd", "vpsllvq", "vpsrlvd", "vpsrlvq", "vpsravd")


def flag_inputs(op, bits, check):
    width = 32 if op == "vtestps" else 64
    lane = f"i{width}x{bits // width}"
    mask = "~0UL" if op in {"vptest", "ptest"} else f"(1UL<<{width-1})"
    # Full PTEST uses non-sign bits, whereas VTEST uses only sign bits.
    full = "0x600UL" if op in {"vptest", "ptest"} else f"(1UL<<{width-1})"
    code = TEST_DATA.replace("FULL_MASK", full).replace("BIT_MASK", mask)
    code = code.replace("LANES", str(bits // width)).replace("V a=", f"{lane} a=").replace("CHECK", check)
    return lane, code


def vector_case(op, word_bits):
    width, action, signed = OPS[op]
    count = word_bits // width
    lane, scalar = f"i{width}x{count}", SCALARS[f"i{width}"]
    operand_type = scalar if signed else "unsigned " + scalar.removeprefix("signed ")
    if action == "abs":
        expr = "x<0 ? -x : x"
    elif action == "sign":
        expr = "y<0 ? -x : y>0 ? x : 0"
    elif action == "avg":
        expr = "(x+y+1)/2"
    else:
        expr = f"x{'<' if action == 'min' else '>'}y?x:y"
    invocation = "a" if action == "abs" else "a,b"
    signature = (lane,) if action == "abs" else (lane, lane)
    return lane, signature, f"""
    const long samples[]={{-(1L<<{width-1}),-(1L<<{width-1})+1,-1,0,1,2,51,(1L<<{width-1})-1}};
    for(unsigned j=0;j<8;j++){{
        {lane} a,b;
        for(unsigned i=0;i<{count};i++){{
            a[i]=samples[(i+j)%8]; b[i]=samples[(3*i+j+5)%8];
        }}
        {lane} got=FUNCTION({invocation});
        for(unsigned i=0;i<{count};i++){{
            long x=({operand_type})a[i], y=({operand_type})b[i];
            {scalar} wanted=({scalar})({expr});
            if(got[i]!=wanted) return 20;
        }}
    }}
"""


def minpos_case():
    return "i16x8", ("i16x8",), """
    for(unsigned i=0;i<8;i++){
        i16x8 a={-1,-2,-3,-4,-5,-6,-7,-8};
        a[i]=123;
        a[(i+3)%8]=123;
        i16x8 got=FUNCTION(a);
        if(got[0]!=123 || got[1]!=(i<(i+3)%8?i:(i+3)%8)) return 21;
        for(unsigned j=2;j<8;j++) if(got[j]) return 21;
    }
"""


def shift_case(op, bits):
    width = 32 if op.endswith("d") else 64
    count = bits // width
    lane, scalar = f"i{width}x{count}", SCALARS[f"i{width}"]
    if "ll" in op:
        expr = f"n<{width}?x<<n:0"
    elif "rl" in op:
        expr = f"n<{width}?x>>n:0"
    else:
        expr = f"((long)a[i])>>(n<{width}?n:{width-1})"
    return lane, (lane, lane), f"""
    const u64 counts[]={{0,1,{width//2},{width-1},{width},{width+1},255,1UL<<{width-1},-1UL}};
    for(unsigned j=0;j<9;j++){{
        {lane} a,b;
        for(unsigned i=0;i<{count};i++){{
            a[i]=({scalar})(0xfa5c12347892321fUL>>(i*5)); b[i]=counts[(i+j)%9];
        }}
        {lane} got=FUNCTION(a,b);
        for(unsigned i=0;i<{count};i++){{
            u64 n=(unsigned {scalar})b[i], x=(unsigned {scalar})a[i];
            {scalar} expected=({scalar})({expr});
            if(got[i]!=expected) return 22;
        }}
    }}
"""


def harness(suite):
    return "typedef unsigned u32;\n" + suite.harness()


def handwritten(work):
    suite = Cases()
    rows = [".text"]

    def emit(name, body):
        rows.append(f".globl {name}\n{name}:\n{body}\nret\n")

    for bits in (128, 256):
        reg = "%xmm" if bits == 128 else "%ymm"
        for op in ("ptest", "vptest", "vtestps", "vtestpd") if bits == 128 else ("vptest", "vtestps", "vtestpd"):
            name = f"{op}_flags_{bits}"
            code = ["xorl %eax,%eax", f"{op} {reg}1,{reg}0"]
            for index, (cond, _) in enumerate(CONDS):
                code += [f"set{cond} %al", f"movb %al,{index}(%rdi)"]
            emit(name, "\n".join(code))
            expected = ",".join(value for _, value in CONDS)
            lane, check = flag_inputs(op, bits, f"""
        unsigned char observed[16];
        const unsigned char expected[]={{{expected}}};
        FUNCTION(observed,a,b);
        for(unsigned i=0;i<16;i++) if(observed[i]!=expected[i]) return 1;
""")
            suite.add(name, "void", ("ptr", lane, lane), check)
        for op in OPS:
            name = f"packed_{op}_{bits}"
            operands = f"{reg}0,{reg}0" if op.startswith("pabs") else f"{reg}1,{reg}0,{reg}0"
            emit(name, f"v{op} {operands}")
            suite.add(name, *vector_case(op, bits))
        for op in SHIFT:
            name = f"shift_{op}_{bits}"
            emit(name, f"{op} {reg}1,{reg}0,{reg}0")
            suite.add(name, *shift_case(op, bits))
    emit("packed_minposition", "vphminposuw %xmm0,%xmm0")
    suite.add("packed_minposition", *minpos_case())
    emit("flag_branch", """movl $5,%eax
vtestps 1(%rdi,%rsi,2),%ymm0
ja .Lmixed
cmovbl %edx,%eax
ret
.Lmixed:
movl $7,%eax""")
    suite.add("flag_branch", "u32", ("ptr", "u64", "u32", "i32x8"), """
    unsigned char memory[40]={0};
    write_le(memory+3,0x80000000,4);
    write_le(memory+3+7*4,0x80000000,4);
    i32x8 missing={0}, one={0}, all={0};
    one[7]=0x80000000; all[0]=all[7]=0x80000000;
    if(FUNCTION(memory,1,9,missing)!=5 || FUNCTION(memory,1,9,one)!=7 || FUNCTION(memory,1,9,all)!=9) return 23;
    memory[6]=memory[34]=0;
    if(FUNCTION(memory,1,9,missing)!=9) return 24;
""")
    asm = work / "vector-control.s"
    asm.write_text("\n".join(rows))
    translate(work, asm, suite.signatures, harness(suite))


FAMILY = {
    "avx": ("7363e0afe4caf71c833bc36209bb89b2f02f8127c8079f53c2c9d7944186970b", ()),
    "avx2": ("d02e138abe0b842d2cfdd6c1e0dfeda6a12dcc1886461f9705fe5f9c6562cca1", ()),
    "sse2": ("aadf5bfa1a9d7b215dce3b319979a292ec7846a9d02229b3010f988654681e69", ("-mno-avx",)),
    "sse41": ("3da5e333d63912ccf6a5093c5979c7d0d857985fa467007b261cd390247bd6a9", ("-mno-avx",)),
    "ssse3": ("ab33ae77f03ee3f5904de4047a717394d9dc79d780db7835e2a7c407cb995a46", ("-mno-avx",)),
}


def upstream(work):
    total = 0
    for family, (digest, flags) in FAMILY.items():
        source = llvm_source(family, digest)
        functions = {m[1]: m[0] for m in re.finditer(
            r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]*\)[^\n]*\{\n.*?^}", source, re.M | re.S)}
        suite = Cases()
        prefix = f"test_x86_{family}_"
        if family in {"avx", "sse41"}:
            for condition, expected in (("c", "c"), ("z", "z"), ("nzc", "!c&&!z")):
                forms = [("ptest", "", 128)] if family == "sse41" else [
                    ("vptest", "_256", 256), ("vtestps", "_ps", 128), ("vtestpd", "_pd", 128),
                    ("vtestps", "_ps_256", 256), ("vtestpd", "_pd_256", 256),
                ]
                for op, suffix, bits in forms:
                    stem = "ptest" if "ptest" in op else "vtest"
                    name = f"{prefix}{stem}{condition}{suffix}"
                    lane, check = flag_inputs(op, bits, f"if(FUNCTION(a,b)!=({expected})) return 30;")
                    suite.add(name, "u32", (lane, lane), check)
            if family == "sse41":
                suite.add(prefix + "phminposuw", *minpos_case())
        if family in {"sse2", "avx2"}:
            for lane in "bw":
                suite.add(f"{prefix}pavg_{lane}", *vector_case("pavg" + lane, 128 if family == "sse2" else 256))
        if family in {"ssse3", "avx2"}:
            for lane in "bwd":
                suite.add(f"{prefix}psign_{lane}" + ("_128" if family == "ssse3" else ""),
                          *vector_case("psign" + lane, 128 if family == "ssse3" else 256))
        if family == "avx2":
            for op in SHIFT:
                for bits in (128, 256):
                    name = f"{prefix}{op[1:-1]}_{op[-1]}" + ("_256" if bits == 256 else "")
                    suite.add(name, *shift_case(op, bits))
        body = [functions[name] for name in suite.signatures]
        dependencies = set(re.findall(r"@([\w.]+)\(", "\n".join(body)))
        declarations = [m[0] for m in re.finditer(r"^declare [^\n]+ @([\w.]+)\([^)]*\)[^\n]*", source, re.M)
                        if m[1] in dependencies]
        llvm_compile(work, family + "-vector-control", body + declarations, suite.signatures, harness(suite), cpu_flags=flags)
        total += len(suite.signatures)
    print(f"Passed {total} pinned LLVM vector flag and integer fixtures across seven targets.")


def compiler(work):
    c = work / "vector-control.c"
    c.write_text("""
#include <immintrin.h>
unsigned compiler_test(__m256i a,__m256i b){return _mm256_testnzc_si256(a,b);}
__m128i compiler_shift(__m128i a,__m128i b){return _mm_srav_epi32(a,b);}
__m128i compiler_abs(__m128i a){return _mm_abs_epi32(a);}
__m128i compiler_minimum(__m128i a){return _mm_minpos_epu16(a);}
""")
    suite = Cases()
    lane, check = flag_inputs("vptest", 256, "if(FUNCTION(a,b)!=(!c&&!z)) return 1;")
    suite.add("compiler_test", "u32", (lane, lane), check)
    suite.add("compiler_shift", *shift_case("vpsravd", 128))
    suite.add("compiler_abs", *vector_case("pabsd", 128))
    suite.add("compiler_minimum", *minpos_case())
    for opt in ("-O0", "-O2"):
        asm = work / f"compiler-vector-control{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-ffreestanding", "-S", c, "-o", asm)
        translate(work, asm, suite.signatures, harness(suite))


def i386(work):
    asm = work / "ptest-i386.s"
    asm.write_text(".text\n.globl original_test\noriginal_test:\n"
                   "xorl %eax,%eax\nptest %xmm1,%xmm0\nseta %al\nret\n")
    check = """
typedef unsigned I __attribute__((vector_size(16)));
unsigned original_test(I,I);
static int check(void){
    I a={1,0,4,0}, full={1,0,4,0}, overlap={1,2,0,0}, disjoint={0,8,0,0};
    return original_test(a,full) || !original_test(a,overlap) || original_test(a,disjoint);
}
"""
    executable(work, "i386", "i386-ptest-original", check, "-msse4.1", asm)
    for target in ("i386", "aarch64", "s390x"):
        obj = work / f"i386-ptest-{target}.o"
        run(TOOL, asm, "--from", "i386", "--signature", "original_test=u32(i32x4,i32x4)",
            "--target", target, "--emit", "obj", "-o", obj)
        features = {"i386": ("-msse4.1",), "s390x": ("-march=z13",)}.get(target, ())
        executable(work, target, obj.stem, check, obj, *features)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM vector cases")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-vector-control-") as temp:
        work = Path(temp)
        compiler(work)
        handwritten(work)
        i386(work)
        print("Passed Clang, full flag conditions, boundary shifts and packed integer checks on seven targets.")
        if options.llvm_upstream:
            upstream(work)
