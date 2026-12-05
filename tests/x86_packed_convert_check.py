"""Compare SSE/AVX packed conversions, rounding and saturation on seven targets."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang
from x86_avx_check import translate
from x86_avx_float_check import llvm_compile, llvm_source


SCALARS = {
    "i8": "signed char", "i16": "short", "i32": "int", "i64": "long",
    "f32": "float", "f64": "double",
}
KINDS = tuple(f"{lane}x{bits // int(lane[1:])}" for lane in SCALARS for bits in (128, 256))
TYPES = (
    "\n".join(f"typedef {SCALARS[lane]} {kind} __attribute__((vector_size({int(lane[1:]) * int(count) // 8})));"
              for kind in KINDS for lane, count in (kind.split("x"),))
    + """
static unsigned bitsf(float x){union {float x; unsigned n;} u={.x=x}; return u.n;}
static u64 bitsd(double x){union {double x; u64 n;} u={.x=x}; return u.n;}
static void write_le(unsigned char *p,u64 n,unsigned size){
    for(unsigned i=0;i<size;i++) p[i]=n>>(8*i);
}
"""
)
COMPILER = "typedef __UINT64_TYPE__ u64;\n" + TYPES + """
f64x4 widen_f(i32x4 a){return __builtin_convertvector(a,f64x4);}
f64x4 widen_single(f32x4 a){return __builtin_convertvector(a,f64x4);}
f32x4 narrow_d(f64x4 a){return __builtin_convertvector(a,f32x4);}
f32x8 from_i(i32x8 a){return __builtin_convertvector(a,f32x8);}
i32x8 truncate_f(f32x8 a){return __builtin_convertvector(a,i32x8);}
"""
COMPILER_SIGNATURES = {
    "widen_f": "f64x4(i32x4)", "widen_single": "f64x4(f32x4)", "narrow_d": "f32x4(f64x4)",
    "from_i": "f32x8(i32x8)", "truncate_f": "i32x8(f32x8)",
}
COMPILER_HARNESS = TYPES + """
f64x4 widen_f(i32x4),widen_single(f32x4);
f32x4 narrow_d(f64x4);
f32x8 from_i(i32x8);
i32x8 truncate_f(f32x8);
static int check(void){
    i32x4 a={0,-1,0x1234567,-2147483647-1};
    f32x4 f={-0.0f,1.125f,0x1p-140f,-0.5f};
    f64x4 z=widen_f(a), zz=widen_single(f);
    f32x4 back=narrow_d(zz);
    if(bitsd(zz[0])!=(1UL<<63)) return 1;
    for(unsigned i=0;i<4;i++) if(z[i]!=(double)a[i] || bitsf(back[i])!=bitsf(f[i])) return 2;
    i32x8 b={1,-2,3,16777217,-16777217,2147483647,-2147483647-1,54748};
    f32x8 integer=from_i(b), decimal={7.8f,-4.5f,0,-0.0f,20.999f,-1.99f,510.5f,-50000000.f};
    i32x8 whole=truncate_f(decimal);
    for(unsigned i=0;i<8;i++) if(integer[i]!=(float)b[i] || whole[i]!=(int)decimal[i]) return 3;
    return 0;
}
"""
FIXTURE_FILES = {
    "avx": "7363e0afe4caf71c833bc36209bb89b2f02f8127c8079f53c2c9d7944186970b",
    "avx2": "d02e138abe0b842d2cfdd6c1e0dfeda6a12dcc1886461f9705fe5f9c6562cca1",
    "sse2": "aadf5bfa1a9d7b215dce3b319979a292ec7846a9d02229b3010f988654681e69",
    "sse41": "3da5e333d63912ccf6a5093c5979c7d0d857985fa467007b261cd390247bd6a9",
}


class Cases:
    def __init__(self):
        self.signatures, self.declarations, self.checks = {}, [], []

    def add(self, name, result, params, check):
        types = ",".join(params)
        self.signatures[name] = f"{result}({types})"
        self.declarations.append(f"{result} {name}({types.replace('ptr', 'void*')});")
        self.checks.append("{\n" + check.replace("FUNCTION", name) + "\n}")

    def harness(self):
        return "\n".join([TYPES, *self.declarations, "static int check(void){", *self.checks, "return 0;\n}"])


def floating_int_case(cases, label, src, dst, rounded):
    source, lanes = src.split("x")
    kind = SCALARS[source]
    # Inputs rotate through signs, ties, subnormals, infinities, NaNs, and the signed boundary.
    before_limit = "2147483647.5" if source == "f64" else "0x1.fffffep30f"
    round_limit = "(-2147483647-1)" if source == "f64" and rounded else ("2147483647" if source == "f64" else "2147483520")
    cases.add(label, dst, (src,), f"""
    const int indefinite=-2147483647-1;
    {kind} sample[]={{2.5,3.5,-2.5,-3.5,0x1p-140,-0.0,0x1p31,-0x1p31,-0x1.1p31,
                      __builtin_inf(),-__builtin_inf(),__builtin_nan(""),{before_limit}}};
    int expected[]={{2,{4 if rounded else 3},-2,{-4 if rounded else -3},0,0,indefinite,indefinite,
                     indefinite,indefinite,indefinite,indefinite,{round_limit}}};
    unsigned n=sizeof(expected)/sizeof(*expected);
    for(unsigned i=0;i<n;i++){{
        {src} input;
        for(unsigned j=0;j<{lanes};j++) input[j]=sample[(i+j)%n];
        {dst} got=FUNCTION(input);
        for(unsigned j=0;j<sizeof(got)/sizeof(got[0]);j++)
            if(got[j]!=(j<{lanes}?expected[(i+j)%n]:0)) return 10;
    }}
""")


def saturation_case(cases, name, source, dest, lanes, signed):
    cap = 1 << (dest - int(signed))
    lo = -cap if signed else 0
    src, dst = f"i{source}x{lanes}", f"i{dest}x{2 * lanes}"
    unsigned = "unsigned char" if dest == 8 else "unsigned short"
    cases.add(name, dst, (src, src), f"""
    const int edges[]={{{lo-1},{lo},-1,0,1,{cap-2},{cap-1},{cap},{cap+13}}};
    for(unsigned j=0;j<9;j++){{
        {src} first, second;
        for(unsigned i=0;i<{lanes};i++){{
            first[i]=edges[(i+j)%9]; second[i]=edges[(2*i+j+1)%9];
        }}
        {dst} got=FUNCTION(first,second);
        for(unsigned i=0;i<{2 * lanes};i++){{
            unsigned base=i/{256 // source}*{128 // source}, lane=i%{128 // source};
            int x=i/{128 // source}%2 ? second[base+lane] : first[base+lane];
            int expected=x<{lo}?{lo}:x>{cap-1}?{cap-1}:x;
            if(({unsigned})got[i]!=({unsigned})expected) return 11;
        }}
    }}
""")


def round_case(cases, name, kind, mode):
    lane, count = kind.split("x")
    scalar = SCALARS[lane]
    bits = "bitsf" if lane == "f32" else "bitsd"
    expected = (
        "-2,-2,-1,-0.0,-0.0,0,0,2,2",
        "-3,-2,-1,-1,-0.0,0,0,1,2",
        "-2,-1,-0.0,-0.0,-0.0,0,1,2,3",
        "-2,-1,-0.0,-0.0,-0.0,0,0,1,2",
    )[mode]
    cases.add(name, kind, (kind,), f"""
    {scalar} sample[]={{-2.5,-1.5,-0.75,-0.5,-0.0,0.0,0.5,1.5,2.5}};
    {scalar} expected[]={{{expected}}};
    for(unsigned i=0;i<9;i++){{
        {kind} input;
        for(unsigned j=0;j<{count};j++) input[j]=sample[(i+j)%9];
        {kind} got=FUNCTION(input);
        for(unsigned j=0;j<{count};j++) if({bits}(got[j])!={bits}(expected[(i+j)%9])) return 12;
    }}
""")


def fp_narrow_case(cases, name, lanes):
    cases.add(name, "f32x4", (f"f64x{lanes}",), f"""
    double sample[]={{-0.0,1.0+0x1p-24,1.0+0x1.8p-23,-0x1p-149,
                      0x1p-150,0x1p128,__builtin_nan("")}};
    for(unsigned j=0;j<7;j++){{
        f64x{lanes} input;
        for(unsigned i=0;i<{lanes};i++) input[i]=sample[(j+i)%7];
        f32x4 got=FUNCTION(input);
        for(unsigned i=0;i<4;i++){{
            float expected=i<{lanes}?(float)input[i]:0.0f;
            if(expected==expected ? bitsf(got[i])!=bitsf(expected) : got[i]==got[i]) return 13;
        }}
    }}
""")


def handwritten(work):
    cases = Cases()
    asm = [".text"]

    def add(name, instruction):
        asm.append(f".globl {name}\n{name}:\n{instruction}\nret\n")

    for sign in ("s", "z"):
        for pair, src, dst in (("bw", 8, 16), ("bd", 8, 32), ("bq", 8, 64),
                               ("wd", 16, 32), ("wq", 16, 64), ("dq", 32, 64)):
            for bits in (128, 256):
                lanes = bits // dst
                for source in ("mem", "reg"):
                    name = f"extend_{sign}{pair}_{bits}_{source}"
                    argument = "ptr" if source == "mem" else f"i{src}x{128 // src}"
                    operand = "1(%rdi)" if source == "mem" else "%xmm0"
                    reg = "%ymm0" if bits == 256 else "%xmm0"
                    add(name, f"vpmov{sign}x{pair} {operand},{reg}")
                    initializer = ("unsigned char data[17];" if source == "mem" else f"{argument} data={{0}};")
                    fill = (f"write_le(data+1+{src//8}*i,n,{src//8});" if source == "mem" else f"data[i]=({SCALARS[f'i{src}']})n;")
                    expected = f"(long)({SCALARS[f'i{src}']})n" if sign == "s" else "(long)n"
                    cases.add(name, f"i{dst}x{lanes}", (argument,), f"""
    {initializer}
    long expect[{lanes}];
    for(unsigned i=0;i<{lanes};i++){{
        u64 n=i%2?(1UL<<{src-1})-1-i:(1UL<<{src})-1-i;
        expect[i]={expected};
        {fill}
    }}
    i{dst}x{lanes} got=FUNCTION(data);
    for(unsigned i=0;i<{lanes};i++) if(got[i]!=expect[i]) return 14;
""")
    for index, selector in enumerate((0, 1, 2, 3, 7, 15)):
        for suffix, kind, reg in (("ps", "f32x8", "%ymm0"), ("pd", "f64x2", "%xmm0")):
            name = f"round_{suffix}_{index}"
            add(name, f"vround{suffix} ${selector},{reg},{reg}")
            round_case(cases, name, kind, 0 if selector & 4 else selector & 3)
    for suffix, lanes in (("x", 2), ("y", 4)):
        name = f"narrow_mem_{suffix}"
        add(name, f"vcvttpd2dq{suffix} 1(%rdi),%xmm0")
        cases.add(name, "i32x4", ("ptr",), f"""
    unsigned char bytes[33];
    for(unsigned i=0;i<{lanes};i++) write_le(bytes+1+8*i,bitsd(-3.5-2*i),8);
    i32x4 got=FUNCTION(bytes);
    for(unsigned i=0;i<4;i++) if(got[i]!=(i<{lanes}?-3-2*(int)i:0)) return 15;
""")
    add("legacy_upper", "cvtpd2ps %xmm1,%xmm0")
    cases.add("legacy_upper", "f32x8", ("f32x8", "f64x2"), """
    f32x8 out=FUNCTION((f32x8){1,2,3,4,5,6,7,8},(f64x2){15.5,-2.75});
    if(out[0]!=15.5f || out[1]!=-2.75f || out[2] || out[3]) return 16;
    for(unsigned i=4;i<8;i++) if(out[i]!=1+i) return 16;
""")
    add("vex_upper", "vcvtpd2ps %xmm1,%xmm0")
    cases.add("vex_upper", "f32x8", ("f32x8", "f64x2"), """
    f32x8 out=FUNCTION((f32x8){1,2,3,4,5,6,7,8},(f64x2){15.5,-2.75});
    if(out[0]!=15.5f || out[1]!=-2.75f) return 17;
    for(unsigned i=2;i<8;i++) if(out[i]) return 17;
""")
    source = work / "packed-width.s"
    source.write_text("\n".join(asm))
    translate(work, source, cases.signatures, cases.harness())
    bad = work / "bad-convert.s"
    bad.write_text(".text\n.globl f\nf:\nvcvtpd2ps (%rdi),%xmm0\nret\n")
    result = subprocess.run([TOOL, bad, "--from", "x86_64", "--source-march", "haswell",
                             "--signature", "f=f32x4(ptr)", "--emit", "ir"], capture_output=True, text=True)
    if result.returncode != 1 or "requires an x or y size suffix" not in result.stderr:
        raise AssertionError(result.stderr)


def upstream(work):
    total = 0
    for family, digest in FIXTURE_FILES.items():
        cases = Cases()
        prefix = f"test_x86_{family}_"
        if family == "avx":
            for name, src, dst, rounded in (
                ("cvt_pd2dq_256", "f64x4", "i32x4", True), ("cvtt_pd2dq_256", "f64x4", "i32x4", False),
                ("cvt_ps2dq_256", "f32x8", "i32x8", True), ("cvtt_ps2dq_256", "f32x8", "i32x8", False),
            ):
                floating_int_case(cases, prefix + name, src, dst, rounded)
            fp_narrow_case(cases, prefix + "cvt_pd2_ps_256", 4)
            round_case(cases, prefix + "round_pd_256", "f64x4", 0)
            round_case(cases, prefix + "round_ps_256", "f32x8", 0)
        elif family == "sse2":
            for name, src, rounded in (
                ("cvtpd2dq", "f64x2", True), ("cvttpd2dq", "f64x2", False),
                ("cvtps2dq", "f32x4", True), ("cvttps2dq", "f32x4", False),
            ):
                floating_int_case(cases, prefix + name, src, "i32x4", rounded)
            fp_narrow_case(cases, prefix + "cvtpd2ps", 2)
            saturation_case(cases, prefix + "packssdw_128", 32, 16, 4, True)
            saturation_case(cases, prefix + "packsswb_128", 16, 8, 8, True)
            saturation_case(cases, prefix + "packuswb_128", 16, 8, 8, False)
        elif family == "sse41":
            saturation_case(cases, prefix + "packusdw", 32, 16, 4, False)
            round_case(cases, prefix + "round_pd", "f64x2", 0)
            round_case(cases, prefix + "round_ps", "f32x4", 0)
        else:
            for name, width, signed in (("packssdw", 32, True), ("packsswb", 16, True),
                                        ("packusdw", 32, False), ("packuswb", 16, False)):
                saturation_case(cases, prefix + name, width, width // 2, 256 // width, signed)
        source = llvm_source(family, digest)
        bodies = {match[1]: match[0] for match in re.finditer(
            r"^define [^\n]+ @([A-Za-z0-9_]+)\([^\n]*\)[^\n]*\{\n.*?^}", source, re.M | re.S)}
        functions = [bodies[name] for name in cases.signatures]
        dependencies = set(re.findall(r"@([\w.]+)\(", "\n".join(functions)))
        fragments = functions + [m[0] for m in re.finditer(r"^declare [^\n]* @([\w.]+)\([^)]*\)[^\n]*", source, re.M)
                                 if m[1] in dependencies]
        # SSE fixtures exercise the legacy encodings even on a host with AVX.
        flags = ("-mno-avx",) if family.startswith("sse") else ()
        llvm_compile(work, family + "-packed-convert", fragments, cases.signatures, cases.harness(), cpu_flags=flags)
        total += len(cases.signatures)
    print(f"Passed {total} pinned LLVM SSE/AVX packed conversion and saturation fixtures across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM SSE and AVX conversion fixtures")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-packed-convert-") as temp:
        work = Path(temp)
        src = work / "compiler.c"
        src.write_text(COMPILER)
        for opt in ("-O0", "-O2"):
            asm = work / f"packed{opt}.s"
            clang("x86_64", opt, "-march=haswell", "-S", src, "-o", asm)
            translate(work, asm, COMPILER_SIGNATURES, COMPILER_HARNESS)
        handwritten(work)
        print("Passed compiler output, all 12 AVX2 sign/zero widening operations, and mixed-width memory cases on seven targets.")
        if options.llvm_upstream:
            upstream(work)
