"""Compare x86 SIMD products and horizontal arithmetic on seven targets."""

import argparse
from pathlib import Path
import re
import tempfile

from check import clang
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source
from x86_packed_convert_check import Cases, SCALARS


MUL = {
    "pmulhw": (16, 16, "(x*y)>>16"),
    "pmulhuw": (16, 16, "((u64)(unsigned short)x*(unsigned short)y)>>16"),
    "pmulhrsw": (16, 16, "(x*y+16384)>>15"),
    "pmuldq": (32, 64, "x*y"),
    "pmuludq": (32, 64, "(u64)(unsigned)x*(unsigned)y"),
}
HORIZONTAL = {
    "phaddw": ("i16", "+", False), "phsubw": ("i16", "-", False),
    "phaddd": ("i32", "+", False), "phsubd": ("i32", "-", False),
    "phaddsw": ("i16", "+", True), "phsubsw": ("i16", "-", True),
    "haddps": ("f32", "+", False), "hsubps": ("f32", "-", False),
    "haddpd": ("f64", "+", False), "hsubpd": ("f64", "-", False),
}


def integer_case(op, bits, imm):
    if op in MUL:
        width, out, expr = MUL[op]
        index = "2*i" if out == 64 else "i"
        calculation = f"""
        long x=a[{index}], y=b[{index}];
        long expected=({SCALARS[f'i{out}']})({expr});
"""
    elif op in {"pmaddwd", "pmaddubsw"}:
        width, out = (16, 32) if op == "pmaddwd" else (8, 16)
        cast = "" if width == 16 else "(unsigned char)"
        saturate = "" if width == 16 else "value=value<-32768?-32768:value>32767?32767:value;"
        calculation = f"""
        long value=(long){cast}a[2*i]*b[2*i]+(long){cast}a[2*i+1]*b[2*i+1];
        {saturate}
        long expected=({SCALARS[f'i{out}']})value;
"""
    else:
        width, out = (8, 64) if op == "psadbw" else (8, 16)
        offsets = "unsigned x=8*i,y=x;" if op == "psadbw" else f"""
        unsigned control={imm}>>(3*(i/8));
        unsigned x=16*(i/8)+4*((control>>2)&1)+(i%8),y=16*(i/8)+4*(control&3);
"""
        calculation = f"""
        {offsets}
        long expected=0;
        for(unsigned j=0;j<{8 if op == 'psadbw' else 4};j++){{
            int d=(unsigned char)a[x+j]-(unsigned char)b[y+j];
            expected+=d<0?-d:d;
        }}
"""
    src, dst = f"i{width}x{bits // width}", f"i{out}x{bits // out}"
    # Include the min*min wrap case and both saturation limits, alongside unequal lanes.
    init = f"""
    {src} a,b;
    const long sample[]={{-(1L<<{width-1}),(-(1L<<{width-1}))+1,-77,-1,0,1,51,
                         (1L<<{width-1})-2,(1L<<{width-1})-1}};
    for(unsigned j=0;j<12;j++){{
        for(unsigned i=0;i<{bits // width};i++){{
            a[i]=sample[(i+j)%9]; b[i]=sample[(i*2+j+3)%9];
            if(j>=9){{a[i]=sample[j==9?0:8]; b[i]=sample[j==10?0:8];}}
            if(j==9) b[i]=sample[0];
            {"if(j>=10) a[i]=-1;" if op == "pmaddubsw" else ""}
        }}
        {dst} got=FUNCTION(a,b);
        for(unsigned i=0;i<{bits // out};i++){{
            {calculation}
            if(got[i]!=expected) return 11;
        }}
    }}
"""
    return dst, (src, src), init


def lane_case(op, bits):
    if op in HORIZONTAL:
        lane, expr, sat = HORIZONTAL[op]
    else:
        lane, expr, sat = ("f32" if op.endswith("ps") else "f64"), "+", False
    width = int(lane[1:])
    count, half = bits // width, 128 // width
    typ = f"{lane}x{count}"
    scalar = SCALARS[lane]
    values = ("-4.5,2.25,3.125,-1.75,1.0625,19.0,-7.5,1.0" if lane.startswith("f") else
              f"(-(1L<<{width-1})),(-(1L<<{width-1}))+1,0,-1,11,(1L<<{width-1})-1,200,(1L<<{width-1})-2")
    if op.startswith("addsub"):
        formula = f"{scalar} expected=i%2?a[i]+b[i]:a[i]-b[i];"
    else:
        calc = scalar if lane.startswith("f") else "long"
        formula = f"""
        unsigned index=(i/{half})*{half}+2*(i%({half}/2));
        {typ} input=i%{half}<{half}/2?a:b;
        {calc} result=({calc})input[index]{expr}input[index+1];
        {"result=result<-32768?-32768:result>32767?32767:result;" if sat else ""}
        {scalar} expected=({scalar})result;
"""
    return typ, (typ, typ), f"""
    const {scalar} samples[]={{{values}}};
    for(unsigned j=0;j<8;j++){{
        {typ} a,b;
        for(unsigned i=0;i<{count};i++){{
            a[i]=samples[(i+j)%8]; b[i]=samples[(3*i+j+5)%8];
        }}
        {typ} value=FUNCTION(a,b);
        for(unsigned i=0;i<{count};i++){{
            {formula}
            if(value[i]!=expected) return 12;
        }}
    }}
"""


def dot_case(op, bits, imm):
    width = 32 if op == "dpps" else 64
    count, half = bits // width, 128 // width
    typ, scalar = f"f{width}x{count}", SCALARS[f"f{width}"]
    group_sum = "((p[0]+p[1])+(p[2]+p[3]))" if half == 4 else "(p[0]+p[1])"
    source = f"0x1p{26 if width == 32 else 56}"
    bit_cast = "bitsf" if width == 32 else "bitsd"
    code = f"""
    {typ} a,b;
    const {scalar} edge[]={{{source},1,-{source},1,__builtin_nan(""),2,-4,0.5}};
    for(unsigned t=0;t<8;t++){{
        for(unsigned i=0;i<{count};i++){{
            a[i]=edge[(i+t)%8]; b[i]=t==0 ? 1 : ((int)i-3)*0.5;
        }}
        {typ} got=FUNCTION(a,b);
        for(unsigned base=0;base<{count};base+={half}){{
            {scalar} p[{half}];
            for(unsigned i=0;i<{half};i++) p[i]=({imm}&(16<<i)) ? a[base+i]*b[base+i] : 0.0;
            {scalar} sum={group_sum};
            for(unsigned i=0;i<{half};i++){{
                {scalar} expected=({imm}&(1<<i)) ? sum : 0.0;
                if(expected==expected ? {bit_cast}(got[base+i])!={bit_cast}(expected) :
                   got[base+i]==got[base+i]) return 13;
            }}
        }}
    }}
"""
    return typ, (typ, typ), code


def cases_for(operation, bits, imm=0):
    if operation in HORIZONTAL or operation.startswith("addsub"):
        return lane_case(operation, bits)
    if operation in {"dpps", "dppd"}:
        return dot_case(operation, bits, imm)
    return integer_case(operation, bits, imm)


def handwritten(work):
    suite = Cases()
    asm = [".text"]

    def add(op, bits, imm=None):
        reg = "%ymm" if bits == 256 else "%xmm"
        name = f"run_{op}_{bits}" + (f"_{imm}" if imm is not None else "")
        literal = f"${imm}," if imm is not None else ""
        asm.append(f".globl {name}\n{name}:\nv{op} {literal}{reg}1,{reg}0,{reg}0\nret\n")
        suite.add(name, *cases_for(op, bits, imm))

    for bits in (128, 256):
        for op in (*MUL, *HORIZONTAL, "pmaddwd", "pmaddubsw", "psadbw", "addsubps", "addsubpd"):
            add(op, bits)
        for selector in range(64 if bits == 256 else 8):
            add("mpsadbw", bits, selector)
        for selector in (0, 7, 0x10, 0x21, 0x3c, 0x51, 0x72, 0x8c, 0xff):
            add("dpps", bits, selector)
            if bits == 128:
                add("dppd", bits, selector)
    asm.extend((
        ".globl multiply_memory\nmultiply_memory:\nvpmaddubsw 1(%rdi,%rsi,2),%ymm0,%ymm0\nret\n",
        ".globl horizontal_upper\nhorizontal_upper:\nphaddw %xmm1,%xmm0\nret\n",
        ".globl vex_horizontal_upper\nvex_horizontal_upper:\nvphaddw %xmm1,%xmm0,%xmm0\nret\n",
    ))
    suite.add("multiply_memory", "i16x16", ("ptr", "u64", "i8x32"), """
    unsigned char data[38];
    i8x32 left;
    for(unsigned i=0;i<32;i++){ data[3+i]=i+117; left[i]=(signed char)(249-i); }
    i16x16 result=FUNCTION(data,1,left);
    for(unsigned i=0;i<16;i++){
        int expected=(unsigned char)left[2*i]*(signed char)data[3+2*i]+
                     (unsigned char)left[2*i+1]*(signed char)data[4+2*i];
        expected=expected<-32768?-32768:expected>32767?32767:expected;
        if(result[i]!=expected) return 14;
    }
""")
    check_upper = """
    i16x16 a,b;
    for(unsigned i=0;i<16;i++){ a[i]=i+1; b[i]=i+20; }
    i16x16 result=FUNCTION(a,b);
    for(unsigned i=0;i<16;i++){
        int wanted=i<4?4*i+3:i<8?4*(i-4)+41:UPPER;
        if(result[i]!=wanted) return 15;
    }
"""
    suite.add("horizontal_upper", "i16x16", ("i16x16", "i16x16"),
              check_upper.replace("UPPER", "a[i]"))
    suite.add("vex_horizontal_upper", "i16x16", ("i16x16", "i16x16"), check_upper.replace("UPPER", "0"))
    path = work / "grouped.s"
    path.write_text("\n".join(asm))
    translate(work, path, suite.signatures, suite.harness())


FAMILY = {
    "avx": ("7363e0afe4caf71c833bc36209bb89b2f02f8127c8079f53c2c9d7944186970b", 256),
    "avx2": ("d02e138abe0b842d2cfdd6c1e0dfeda6a12dcc1886461f9705fe5f9c6562cca1", 256),
    "sse2": ("aadf5bfa1a9d7b215dce3b319979a292ec7846a9d02229b3010f988654681e69", 128),
    "sse3": ("add97fc776a72a874c479f46c00de1344820ab3f49731e0ebb4ff6cd9a40cabc", 128),
    "ssse3": ("ab33ae77f03ee3f5904de4047a717394d9dc79d780db7835e2a7c407cb995a46", 128),
    "sse41": ("3da5e333d63912ccf6a5093c5979c7d0d857985fa467007b261cd390247bd6a9", 128),
}


def upstream(work):
    total = 0
    integer_pairs = {"phadd_w": "phaddw", "phadd_d": "phaddd", "phadd_sw": "phaddsw",
                     "phsub_w": "phsubw", "phsub_d": "phsubd", "phsub_sw": "phsubsw",
                     "pmadd_ub_sw": "pmaddubsw"}
    integer_products = {"pmadd_wd": "pmaddwd", "pmulh_w": "pmulhw", "pmulhu_w": "pmulhuw"}
    floating = {f"{op}_{suffix}": op + suffix for op in ("hadd", "hsub", "addsub") for suffix in ("ps", "pd")}
    groups = {
        "avx": {**{name + "_256": op for name, op in floating.items()}, "dp_ps_256": "dpps"},
        "avx2": integer_pairs | integer_products | {"mpsadbw": "mpsadbw"},
        "sse2": integer_products, "sse3": floating,
        "ssse3": {name + "_128": op for name, op in integer_pairs.items()},
        "sse41": {"mpsadbw": "mpsadbw", "dppd": "dppd", "dpps": "dpps"},
    }
    for family, (digest, bits) in FAMILY.items():
        source = llvm_source(family, digest)
        bodies = {match[1]: match[0] for match in re.finditer(
            r"^define [^\n]+ @([a-zA-Z0-9_]+)\([^\n]*\)[^\n]*\{\n.*?^}", source, re.M | re.S)}
        suite = Cases()
        functions = []
        for short, operation in groups[family].items():
            name = f"test_x86_{family}_{short}"
            body = bodies[name]
            functions.append(body)
            selector = int(re.search(r", i8 (\d+)\)", body)[1]) if operation in ("mpsadbw", "dppd", "dpps") else None
            suite.add(name, *cases_for(operation, bits, selector))
        used = set(re.findall(r"@([\w.]+)\(", "\n".join(functions)))
        declarations = [m[0] for m in re.finditer(r"^declare [^\n]* @([\w.]+)\([^)]*\)[^\n]*", source, re.M)
                        if m[1] in used]
        legacy = ("-mno-avx",) if bits == 128 else ()
        llvm_compile(work, family + "-grouped", functions + declarations, suite.signatures, suite.harness(), cpu_flags=legacy)
        total += len(suite.signatures)
    print(f"Passed {total} pinned LLVM arithmetic fixtures across seven targets.")


def compiler(work):
    source = work / "grouped.c"
    source.write_text("""
#include <immintrin.h>
__m256i compiler_madd(__m256i x,__m256i y){ return _mm256_maddubs_epi16(x,y); }
__m256 compiler_dot(__m256 x,__m256 y){ return _mm256_dp_ps(x,y,0xff); }
__m256i compiler_product(__m256i x,__m256i y){ return _mm256_mulhrs_epi16(x,y); }
""")
    suite = Cases()
    for name, operation in (("compiler_madd", "pmaddubsw"), ("compiler_dot", "dpps"), ("compiler_product", "pmulhrsw")):
        suite.add(name, *cases_for(operation, 256, 0xff))
    for opt in ("-O0", "-O2"):
        asm = work / f"group-compiler{opt}.s"
        clang("x86_64", opt, "-march=haswell", "-ffreestanding", "-S", source, "-o", asm)
        translate(work, asm, suite.signatures, suite.harness())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM packed arithmetic tests")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-packed-arithmetic-") as temp:
        work = Path(temp)
        compiler(work)
        handwritten(work)
        print("Passed Clang and handwritten packed arithmetic, all MPSADBW controls, and VEX aliases on seven targets.")
        if options.llvm_upstream:
            upstream(work)
