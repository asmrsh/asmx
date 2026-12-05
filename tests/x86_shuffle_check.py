"""Run x86 SSE and AVX lane rearrangements on seven targets."""

import argparse
from pathlib import Path
import re
import tempfile

from check import clang
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source
from x86_packed_convert_check import Cases, SCALARS


UNPACK = {
    "punpcklbw": 8, "punpckhbw": 8, "punpcklwd": 16, "punpckhwd": 16,
    "punpckldq": 32, "punpckhdq": 32, "punpcklqdq": 64, "punpckhqdq": 64,
    "unpcklps": 32, "unpckhps": 32, "unpcklpd": 64, "unpckhpd": 64,
}
VAR_BLEND = {"pblendvb": 8, "blendvps": 32, "blendvpd": 64}
IMMEDIATE_BLEND = {"pblendw": 16, "pblendd": 32, "blendps": 32, "blendpd": 64}
WIDTHS = {
    **UNPACK, **VAR_BLEND, **IMMEDIATE_BLEND,
    "palignr": 8, "pslldq": 8, "psrldq": 8, "pshufb": 8,
    "pshuflw": 16, "pshufhw": 16, "pshufd": 32, "shufps": 32, "shufpd": 64,
    "permilpd": 64, "permilps": 32, "movddup": 64, "movsldup": 32, "movshdup": 32,
}
UNARY = {"vpslldq", "vpsrldq", "vpshuflw", "vpshufhw", "vpshufd", "vmovddup", "vmovsldup", "vmovshdup"}


def expected_case(op, bits, imm=None, control_memory=False):
    width = WIDTHS[op]
    vec = f"i{width}x{bits // width}"
    c_type = SCALARS[f"i{width}"]
    half, count = 128 // width, bits // width
    params = (vec, vec)
    invoke = "a,b"
    controls = ""
    if op in VAR_BLEND:
        params += (vec,)
        invoke += ",mask"
        controls = f"""
        {vec} mask;
        for(unsigned i=0;i<{count};i++)
            mask[i]=({c_type})((3*i+5)|((!(i%3))?1UL<<{width-1}:0));
"""
        expected = "mask[i]<0?b[i]:a[i]"
    elif op in UNPACK:
        offset = half // 2 if "pckh" in op else 0
        expected = f"(i%2?b:a)[base+{offset}+lane/2]"
    elif op in IMMEDIATE_BLEND:
        expected = f"({imm}&(1<<(i%8)))?b[i]:a[i]"
    elif op == "palignr":
        expected = f"lane+{imm}<16?b[base+lane+{imm}]:lane+{imm}<32?a[base+lane+{imm}-16]:0"
    elif op in {"pslldq", "psrldq"}:
        params, invoke = (vec,), "a"
        offset = imm if op == "psrldq" else -imm
        expected = f"(unsigned)(lane+({offset}))<16?a[base+lane+({offset})]:0"
    elif op == "pshufb":
        controls = f"""
        for(unsigned i=0;i<{count};i++) b[i]=(i*19+2)|((i%3==0)?128:0);
"""
        expected = "b[i]<0?0:a[base+(b[i]&15)]"
    elif op in {"pshufhw", "pshuflw", "pshufd"}:
        params, invoke = (vec,), "a"
        start = 4 if op == "pshufhw" else 0
        expected = f"lane>={start}&&lane<{start+4}?a[base+{start}+(({imm}>>(2*(lane-{start})))&3)]:a[i]"
    elif op == "shufps":
        expected = f"(lane<2?a:b)[base+(({imm}>>(2*lane))&3)]"
    elif op == "shufpd":
        expected = f"(lane==0?a:b)[base+(({imm}>>i)&1)]"
    elif op.startswith("permil"):
        if imm is None:
            if control_memory:
                params = (vec, "ptr")
                invoke = "a,bytes"
            controls = f"""
        const u64 selectors[]={{0,1,2,3,0x8000000000000001UL,0x100000002UL,-1UL,4UL}};
        for(unsigned i=0;i<{count};i++) b[i]=selectors[(i+j)%8];
"""
            if control_memory:
                controls += f"""
        unsigned char bytes[{bits // 8}];
        for(unsigned i=0;i<{count};i++) write_le(bytes+i*{width // 8},(u64)b[i],{width // 8});
"""
            expected = f"a[base+(((u64)b[i]>>{int(width == 64)})&{half-1})]"
        else:
            params, invoke = (vec,), "a"
            expected = (f"a[base+(({imm}>>i)&1)]" if width == 64 else
                        f"a[base+(({imm}>>(2*lane))&3)]")
    else:
        params, invoke = (vec,), "a"
        expected = f"a[(i&~1)+{int(op == 'movshdup')}]"
    return vec, params, f"""
    for(unsigned j=0;j<8;j++){{
        {vec} a,b;
        for(unsigned i=0;i<{count};i++){{
            a[i]=({c_type})((i+5)*17+3*j);
            b[i]=({c_type})(-13*(int)(i+1)-7*(int)j);
        }}
        {controls}
        {vec} value=FUNCTION({invoke});
        for(unsigned i=0;i<{count};i++){{
            unsigned base=i&~({half}-1), lane=i%{half};
            {c_type} expected={expected};
            if(value[i]!=expected) return 1;
        }}
    }}
"""


def handwritten(work):
    suite = Cases()
    assembly = [".text"]

    def add(op, bits, selector=None):
        reg = "%ymm" if bits == 256 else "%xmm"
        name = f"run_{op}_{bits}" + (f"_{selector}" if selector is not None else "")
        immediate = f"${selector}," if selector is not None else ""
        if "v" + op in UNARY or op.startswith("permil") and selector is not None:
            operands = reg + "0," + reg + "0"
        elif op in VAR_BLEND:
            operands = ",".join(reg + i for i in ("2", "1", "0", "0"))
        else:
            operands = ",".join(reg + i for i in ("1", "0", "0"))
        assembly.append(f".globl {name}\n{name}:\nv{op} {immediate}{operands}\nret\n")
        suite.add(name, *expected_case(op, bits, selector))

    for bits in (128, 256):
        for op in (*UNPACK, *VAR_BLEND, "pshufb", "permilpd", "permilps", "movddup", "movsldup", "movshdup"):
            add(op, bits)
        for op in ("pslldq", "psrldq", "palignr"):
            for selector in (0, 1, 7, 15, 16, 17, 31, 32, 255):
                add(op, bits, selector)
        for op in (*IMMEDIATE_BLEND, "pshuflw", "pshufhw", "pshufd", "shufps", "shufpd", "permilpd", "permilps"):
            for selector in (0, 5, 10, 0x55, 0xaa, 0xd2, 255):
                add(op, bits, selector)

    for op in ("pslldq", "psrldq"):
        for selector in (0, 3, 15, 16, 255):
            name = f"legacy_{op}_{selector}"
            assembly.append(f".globl {name}\n{name}:\n{op} ${selector},%xmm0\nret\n")
            suite.add(name, *expected_case(op, 128, selector))
    for name, asm, signature, check in MEMORY_AND_ALIAS:
        assembly.append(f".globl {name}\n{name}:\n{asm}\nret\n")
        result, arguments = signature
        suite.add(name, result, arguments, check)
    path = work / "shuffle.s"
    path.write_text("\n".join(assembly))
    translate(work, path, suite.signatures, "typedef float f32;\n" + suite.harness())


MEMORY_AND_ALIAS = (
    ("dup128", "vmovddup 1(%rdi),%xmm0", ("i64x2", ("ptr",)), """
    unsigned char memory[9]; write_le(memory+1,0x45468081828384UL,8);
    i64x2 value=FUNCTION(memory);
    if(value[0]!=0x45468081828384UL || value[1]!=value[0]) return 2;
"""),
    ("splat128", "vbroadcasti128 1(%rdi),%ymm0", ("i64x4", ("ptr",)), """
    unsigned char memory[17]; write_le(memory+1,0xabcdef,8); write_le(memory+9,0x123456789,8);
    i64x4 value=FUNCTION(memory);
    if(value[0]!=0xabcdef || value[1]!=0x123456789 || value[2]!=value[0] || value[3]!=value[1]) return 3;
"""),
    ("splat_scalar", "vbroadcastss %xmm0,%ymm0", ("f32x8", ("f32",)), """
    f32x8 result=FUNCTION(-0.0f);
    for(unsigned i=0;i<8;i++) if(bitsf(result[i])!=0x80000000U) return 4;
"""),
    ("splat_narrow", "vpbroadcastw %xmm0,%xmm0", ("i16x16", ("i16x16",)), """
    i16x16 value=FUNCTION((i16x16){-24,57,60,50,40,30,90,10,19,99,12,81});
    for(unsigned i=0;i<16;i++) if(value[i]!=(i<8?-24:0)) return 5;
"""),
    ("merge_low", "vmovlpd 1(%rdi),%xmm0,%xmm0", ("i64x4", ("ptr","i64x4")), """
    unsigned char memory[9]; write_le(memory+1,200,8);
    i64x4 value=FUNCTION(memory,(i64x4){1,2,3,4});
    if(value[0]!=200 || value[1]!=2 || value[2] || value[3]) return 6;
"""),
    ("merge_high", "vmovhpd 1(%rdi),%xmm1,%xmm0", ("i64x4", ("ptr","i64x4","i64x4")), """
    unsigned char memory[9]; write_le(memory+1,200,8);
    i64x4 value=FUNCTION(memory,(i64x4){1,2,3,4},(i64x4){5,6,7,8});
    if(value[0]!=5 || value[1]!=200 || value[2] || value[3]) return 7;
"""),
    ("move_high_low", "vmovhlps %xmm0,%xmm1,%xmm0", ("i64x4", ("i64x4","i64x4")), """
    i64x4 value=FUNCTION((i64x4){1,2,3,4},(i64x4){5,6,7,8});
    if(value[0]!=2 || value[1]!=6 || value[2] || value[3]) return 8;
"""),
    ("move_low_high", "vmovlhps %xmm0,%xmm1,%xmm0", ("i64x4", ("i64x4","i64x4")), """
    i64x4 value=FUNCTION((i64x4){1,2,3,4},(i64x4){5,6,7,8});
    if(value[0]!=5 || value[1]!=1 || value[2] || value[3]) return 9;
"""),
    ("store_high", "vmovhps %xmm0,1(%rdi)", ("void", ("ptr","i64x2")), """
    unsigned char memory[10]; memory[0]=19; memory[9]=83;
    FUNCTION(memory,(i64x2){111,0x102030405060708L});
    if(memory[0]!=19 || memory[9]!=83) return 10;
    for(unsigned i=0;i<8;i++) if(memory[1+i]!=(8-i)) return 10;
"""),
)


def upstream(work):
    groups = {
        "avx": (
            ("7363e0afe4caf71c833bc36209bb89b2f02f8127c8079f53c2c9d7944186970b", ()),
            (("blendv_pd_256", "blendvpd", 256), ("blendv_ps_256", "blendvps", 256),
             ("vpermilvar_ps", "permilps", 128), ("vpermilvar_ps_256", "permilps", 256),
             ("vpermilvar_pd", "permilpd", 128), ("vpermilvar_pd_256", "permilpd", 256),
             ("vpermilvar_ps_load", "permilps", 128)),
        ),
        "avx2": (
            ("d02e138abe0b842d2cfdd6c1e0dfeda6a12dcc1886461f9705fe5f9c6562cca1", ()),
            (("pblendvb", "pblendvb", 256), ("pshuf_b", "pshufb", 256)),
        ),
        "sse41": (
            ("3da5e333d63912ccf6a5093c5979c7d0d857985fa467007b261cd390247bd6a9", ("-mno-avx",)),
            (("blendvpd", "blendvpd", 128), ("blendvps", "blendvps", 128), ("pblendvb", "pblendvb", 128)),
        ),
        "ssse3": (
            ("ab33ae77f03ee3f5904de4047a717394d9dc79d780db7835e2a7c407cb995a46", ("-mno-avx",)),
            (("pshuf_b_128", "pshufb", 128),),
        ),
    }
    total = 0
    for family, ((digest, flags), entries) in groups.items():
        text = llvm_source(family, digest)
        functions = {match[1]: match[0] for match in re.finditer(
            r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]*\)[^\n]*\{\n.*?^}", text, re.M | re.S)}
        suite, body = Cases(), []
        for short, op, bits in entries:
            name = f"test_x86_{family}_{short}"
            suite.add(name, *expected_case(op, bits, control_memory=short.endswith("_load")))
            body.append(functions[name])
        needed = set(re.findall(r"@([\w.]+)\(", "\n".join(body)))
        declarations = [m[0] for m in re.finditer(r"^declare [^\n]+ @([\w.]+)\([^)]*\)[^\n]*", text, re.M)
                        if m[1] in needed]
        llvm_compile(work, family + "-shuffle", body + declarations, suite.signatures, suite.harness(), cpu_flags=flags)
        total += len(entries)
    print(f"Passed {total} pinned SSE/AVX shuffle fixtures across seven targets.")


def compiler(work):
    source = work / "shuffle.c"
    source.write_text("""
#include <immintrin.h>
__m256i unzip_low(__m256i a,__m256i b){return _mm256_unpacklo_epi16(a,b);}
__m256d select_pd(__m256d a,__m256d b){return _mm256_shuffle_pd(a,b,10);}
__m256 mix_mask(__m256 a,__m256 b,__m256 mask){return _mm256_blendv_ps(a,b,mask);}
__m256d shuffle_pd(__m256d a,__m256i control){return _mm256_permutevar_pd(a,control);}
""")
    suite = Cases()
    for name, op, imm in (("unzip_low", "punpcklwd", None), ("select_pd", "shufpd", 10),
                           ("mix_mask", "blendvps", None), ("shuffle_pd", "permilpd", None)):
        suite.add(name, *expected_case(op, 256, imm))
    for opt in ("-O0", "-O2"):
        asm = work / f"compiler-shuffle{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-ffreestanding", "-S", source, "-o", asm)
        translate(work, asm, suite.signatures, suite.harness())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM shuffle cases")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-shuffle-") as temp:
        work = Path(temp)
        compiler(work)
        handwritten(work)
        print("Passed Clang shuffles, per-half controls, masked blends, broadcast and alias checks on seven targets.")
        if options.llvm_upstream:
            upstream(work)
