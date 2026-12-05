"""Run C-compatible LoongArch64 vector arguments and returns on seven targets."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from loong_float_check import compare

TYPES = """
typedef __UINT64_TYPE__ U;
typedef U V __attribute__((vector_size(16)));
typedef unsigned W __attribute__((vector_size(16)));
typedef float F __attribute__((vector_size(16)));
"""
SPLIT_PARAMS = "U a,U b,U c,U d,U e,U f,U g,V v,U z"
STACK_PARAMS = "U a,U b,U c,U d,U e,U f,U g,U h,U p,V v,U z"
SOURCE = TYPES + f"""
__attribute__((noinline)) V add_pair(U n,V a,V b) {{ return a+b+(V){{n,2*n}}; }}
V mixed(float x,V v,double y,V w) {{ return v+w+(V){{(U)x,(U)y}}; }}
W words(W a,W b) {{ return (a+b)^b; }}
F floats(F a,F b) {{ return a*b; }}
V split({SPLIT_PARAMS}) {{ return v+(V){{g^z,a+z}}; }}
V stacked({STACK_PARAMS}) {{ return v^(V){{p+h,z+g}}; }}
extern V combine(V,U,V);
extern V external_split({SPLIT_PARAMS});
extern V external_stacked({STACK_PARAMS});
V direct(U n,V a,V b) {{ return add_pair(n,a,b)^a; }}
V external(U n,V a,V b) {{ return combine(a,n,b)^b; }}
V forward({SPLIT_PARAMS}) {{ return external_split(a,b,c,d,e,f,g,v,z)+(V){{g,z}}; }}
V forward_stacked({STACK_PARAMS}) {{ return external_stacked(a,b,c,d,e,f,g,h,p,v,z)^(V){{a,z}}; }}
V callback(V (*fn)(V,U,V),V a,U n,V b) {{ return fn(a,n,b)^a; }}
V tail_cb(V (*fn)(V,U,V),V a,U n,V b) {{ return fn(a,n,b); }}
"""

HARNESS = TYPES + f"""
V add_pair(U,V,V), direct(U,V,V), external(U,V,V), mixed(float,V,double,V);
W words(W,W);
F floats(F,F);
V split({SPLIT_PARAMS}), forward({SPLIT_PARAMS}), tail_split({SPLIT_PARAMS}), stacked({STACK_PARAMS});
V forward_stacked({STACK_PARAMS});
V callback(V(*)(V,U,V),V,U,V), tail_cb(V(*)(V,U,V),V,U,V);
V combine(V a,U n,V b) {{ return (a^b)+(V){{n+1,n-1}}; }}
V external_split({SPLIT_PARAMS}) {{ return v+(V){{a+b+c+d+e+f+g,z^a}}; }}
V external_stacked({STACK_PARAMS}) {{ return v+(V){{p+z,h+g}}; }}
static int eq(V a,V b) {{ return a[0]==b[0] && a[1]==b[1]; }}
static int check(void) {{
    for (unsigned i=0;i<COUNT;i++) {{
        U x=vectors[i];
        V a={{x,~x^0x0123456789abcdefULL}}, b={{101*i+17,vectors[(i+1)%COUNT]}};
        if (!eq(add_pair(3,a,b),a+b+(V){{3,6}}) || !eq(direct(3,a,b),(a+b+(V){{3,6}})^a)) return 1;
        if (!eq(mixed(3.25f,a,9.75,b),a+b+(V){{3,9}})) return 2;
        if (!eq(split(1,2,3,4,5,6,7,a,11),a+(V){{12,12}})) return 3;
        if (!eq(stacked(1,2,3,4,5,6,7,8,9,a,12),a^(V){{17,19}})
            || !eq(forward_stacked(1,2,3,4,5,6,7,8,9,a,12),(a+(V){{21,15}})^(V){{1,12}})) return 4;
        if (!eq(forward(1,2,3,4,5,6,7,a,11),a+(V){{35,21}})) return 5;
        if (!eq(tail_split(1,2,3,4,5,6,7,a,11),a+(V){{28,10}})) return 6;
        V c=combine(a,13,b);
        if (!eq(external(13,a,b),c^b) || !eq(callback(combine,a,13,b),c^a) || !eq(tail_cb(combine,a,13,b),c)) return 7;
        W w={{(unsigned)x,0xffffffffu,5,7}}, t={{99,2,3,4}}, r=words(w,t);
        for (unsigned k=0;k<4;k++) if (r[k]!=((w[k]+t[k])^t[k])) return 8;
        F g={{1.25f,-3.0f,7.0f,-0.5f}}, h={{4.0f,0.5f,-0.25f,8.0f}}, z=floats(g,h);
        for (unsigned k=0;k<4;k++) if (z[k]!=g[k]*h[k]) return 9;
    }}
    return 0;
}}
"""


def compiler_module(work):
    source = work / "loong-vector.c"
    asm = work / "loong-vector.s"
    source.write_text(SOURCE)
    clang("loongarch64", "-O2", "-mlsx", "-mno-lasx", "-S", source, "-o", asm)
    lines = [i for i, line in enumerate(asm.read_text().splitlines(), 1)
             if re.fullmatch(r"\s*(?:jirl\s+\$(?:ra|zero),\s*\$(?!ra)\w+,\s*0|jr\s+\$(?!ra)\w+)", line)]
    assert len(lines) == 2, lines
    text = asm.read_text()
    metadata = re.search(r"(?m)^\s*\.ident\b", text)
    position = metadata.start() if metadata else len(text)
    asm.write_text(text[:position] + """
.text
.globl tail_split
tail_split:
    b external_split
""" + text[position:])
    split = "i64x2(" + ",".join(["u64"] * 7 + ["i64x2", "u64"]) + ")"
    stacked = "i64x2(" + ",".join(["u64"] * 9 + ["i64x2", "u64"]) + ")"
    callback = "i64x2(i64x2,u64,i64x2)"
    signatures = {"add_pair": "i64x2(u64,i64x2,i64x2)", "direct": "i64x2(u64,i64x2,i64x2)",
                  "external": "i64x2(u64,i64x2,i64x2)", "mixed": "i64x2(f32,i64x2,f64,i64x2)",
                  "split": split, "stacked": stacked, "forward": split, "tail_split": split,
                  "forward_stacked": stacked,
                  "callback": "i64x2(u64,i64x2,u64,i64x2)", "tail_cb": "i64x2(u64,i64x2,u64,i64x2)",
                  "words": "i32x4(i32x4,i32x4)", "floats": "f32x4(f32x4,f32x4)"}
    options = [part for name, contract in signatures.items() for part in ("--signature", f"{name}={contract}")]
    options += ["--extern", f"combine={callback}", "--extern", f"external_split={split}",
                "--extern", f"external_stacked={stacked}"]
    options += [part for line in lines for part in ("--indirect", f"{line}={callback}")]
    compare(work, asm, options, HARNESS, vector_abi=True)


def portable_roundtrip(work):
    source = work / "portable-vector.pa"
    asm = work / "portable-vector-la64.s"
    artifact = work / "roundtrip-aarch64.o"
    source.write_text("""
.func add(a:i32x4, b:i32x4) -> i32x4
    vadd.i32x4 out, a, b
    ret out
""")
    run(TOOL, source, "--target", "loongarch64", "--emit", "asm", "-o", asm)
    run(TOOL, asm, "--from", "loongarch64", "--signature", "add=i32x4(i32x4,i32x4)",
        "--target", "aarch64", "--emit", "obj", "-o", artifact)
    harness = """
typedef unsigned V __attribute__((vector_size(16)));
V add(V,V);
static int check(void) {
    V x=add((V){0xffffffffu,3,7,11},(V){2,4,6,8});
    return x[0]!=1 || x[1]!=7 || x[2]!=13 || x[3]!=19;
}
"""
    executable(work, "loongarch64", "portable-la64", harness, asm)
    executable(work, "aarch64", artifact.stem, harness, artifact)


def rejected(work):
    asm = work / "bad-vector.s"
    for body, signature, extra, error in (
        ("ret", "i64x2(u64)", (), "undefined register r5"),
        ("b callee", "i64x2(u64,u64,u64,u64,u64,u64,u64,i64x2)",
         ("--extern", "callee=i64x2(u64,u64,u64,u64,u64,u64,u64,i64x2,u64)"), "outside the private frame"),
        ("ld.d $a0,$sp,8\nret", "u64(u64,u64,u64,u64,u64,u64,u64,u64,u64,i64x2)",
         (), "uninitialized stack data"),
    ):
        asm.write_text(f".text\n.globl f\nf:\n{body}\n")
        result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--signature", f"f={signature}",
                                 *extra, "--emit", "ir"), text=True, capture_output=True)
        if result.returncode == 0 or error not in result.stderr:
            raise AssertionError((body, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-vector-la64-") as temporary:
        work = Path(temporary)
        compiler_module(work)
        portable_roundtrip(work)
        rejected(work)
    print("Passed 13 LoongArch64 by-value vector functions on seven targets, portable round-trip, and 3 rejection cases.")
