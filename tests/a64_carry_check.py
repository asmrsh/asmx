"""Compare AArch64 carry and borrow chains with original execution."""

import argparse
import hashlib
from pathlib import Path
import re
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from check import TOOL, clang, executable, run
from x64_carry_check import harness, wide_integer_cases
from x86_avx_check import TARGETS
from x86_packed_convert_check import Cases


UPSTREAM = ("https://raw.githubusercontent.com/llvm/llvm-project/"
            "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/AArch64/i128_with_overflow.ll")
SHA256 = "df3c0fd374ad62904cda6caa84439ed620cabc40d02478b50192cb0b0a1a59b1"


def translate(work, asm, suite, march=None):
    body = harness(suite)
    cpu = (f"-march={march}",) if march else ()
    executable(work, "aarch64", asm.stem + "-original", body, asm, *cpu, runner=("qemu-aarch64", "-cpu", "max"))
    source_cpu = ("--source-march", march) if march else ()
    signatures = [flag for name, signature in suite.signatures.items()
                  for flag in ("--signature", f"{name}={signature}")]
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", "aarch64", *source_cpu, *signatures,
            "--target", target, "--emit", "obj", "-o", obj)
        executable(work, target, obj.stem, body, obj)


def compiler(work):
    src = work / "carry.c"
    suite = wide_integer_cases(src)
    for opt in ("-O0", "-O2"):
        asm = work / f"compiled{opt}.s"
        clang("aarch64", opt, "-ffreestanding", "-S", src, "-o", asm)
        translate(work, asm, suite)


def handwritten(work):
    suite, rows = Cases(), [".text"]
    conditions = ("hs", "lo", "vs", "vc", "mi", "pl", "eq", "ne",
                  "lt", "ge", "le", "gt", "hi", "ls")

    def emit(name, code):
        rows.extend((f".globl {name}", f"{name}:", *code, "ret"))

    for width, size in ((32, "w"), (64, "x")):
        for op in ("adc", "adcs", "sbc", "sbcs"):
            name = f"{op}_{width}"
            emit(name, ["cmp w3,#1", f"{op} {size}1,{size}1,{size}2", "str x1,[x0]",
                        *(f"cset w4,{cond}\nstrb w4,[x0,#{i + 8}]" for i, cond in enumerate(conditions))])
            mask = "(u64)-1" if width == 64 else "0xffffffffUL"
            add = op.startswith("adc")
            full = "(wide_u)a+b+carry" if add else "(wide_u)a-b-(1-carry)"
            signed_op = "+signed_bits(b,WIDTH)+carry" if add else "-signed_bits(b,WIDTH)-(1-carry)"
            carry_out = f"full>>{width}" if add else "(wide_u)a >= (wide_u)b+(1-carry)"
            flags = f"""
        unsigned c={carry_out},n=(value&top)!=0,z=value==0;
        unsigned v=(signed_full < -(wide_s)top) || (signed_full >= top);
""" if op.endswith("s") else "unsigned c=carry,n=!carry,z=carry,v=0;"
            suite.add(name, "void", ("ptr", "u64", "u64", "u32"), f"""
    #define WIDTH {width}
    const u64 mask={mask},top=1UL<<(WIDTH-1);
    const u64 edges[]={{0,1,2,top-1,top,top+1,mask-1,mask}};
    unsigned size=sizeof(edges)/sizeof(*edges);
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<size;j++) for(unsigned carry=0;carry<2;carry++){{
        u64 a=i<size?edges[i]:vectors[i]&mask,b=edges[j];
        wide_u full={full};
        wide_s signed_full=signed_bits(a,WIDTH){signed_op};
        u64 value=(u64)full&mask;
        unsigned char out[22];
        FUNCTION(out,a,b,carry);
        {flags}
        unsigned lt=n^v,le=lt|z,hi=c&!z;
        const unsigned char expect[]={{c,!c,v,!v,n,!n,z,!z,lt,!lt,le,!le,hi,!hi}};
        if(read_le(out,8)!=value) return 1;
        for(unsigned f=0;f<sizeof(expect);f++) if(out[f+8]!=expect[f]) return f+2;
    }}
    #undef WIDTH
""")
    emit("aliases", ["cmn x0,x1,lsl #1", "b.cs .Lcarry", "mov x0,#0", "ret",
                     ".Lcarry:", "ngcs x0,x2", "ngc x0,x0", "negs x0,x0"])
    suite.add("aliases", "u64", ("u64", "u64", "u64"), """
    if(FUNCTION(1,1,7)!=0 || FUNCTION((u64)-1,1,7)!=(u64)-6 ||
       FUNCTION((u64)-1,1,0)!=0) return 21;
""")
    emit("select_aliases", ["cmp w1,#1", "cinc w2,w0,hs", "cinv w2,w2,lo",
                            "cneg w2,w2,hs", "csneg w0,w2,w2,lo"])
    suite.add("select_aliases", "u64", ("u64", "u32"), """
    for(unsigned i=0;i<COUNT;i++){
        unsigned x=(unsigned)vectors[i];
        if(FUNCTION(vectors[i],0)!=~x || FUNCTION(vectors[i],1)!=x+1U) return 23;
    }
""")
    asm = work / "flags.s"
    asm.write_text("\n".join(rows) + "\n")
    translate(work, asm, suite)


def upstream(work):
    with urlopen(UPSTREAM, timeout=30) as response:
        data = response.read()
    if hashlib.sha256(data).hexdigest() != SHA256:
        raise ValueError("LLVM AArch64 carry fixture has an unexpected digest")
    source = data.decode()
    suite = Cases()
    ir = ["define internal i32 @error() alwaysinline { ret i32 -17 }"]
    for name, operator, overflow in (
        ("uadd", "+", "r<a"),
        ("sadd", "+", "((a^r)&(b^r))>>127"),
        ("usub", "-", "a<b"),
        ("ssub", "-", "((a^b)&(a^r))>>127"),
    ):
        fixture = f"test_{name}_i128"
        body = re.search(rf"^define i128 @{fixture}\([^\n]+\{{\n.*?^}}", source, re.M | re.S)[0]
        ir.append(body.replace("define i128", "define internal i128", 1).replace(") {", ") alwaysinline {", 1))
        ir.append(f"""
define i64 @{name}(i64 %alo, i64 %ahi, i64 %blo, i64 %bhi, ptr %upper) {{
  %a0 = zext i64 %alo to i128
  %a1 = zext i64 %ahi to i128
  %b0 = zext i64 %blo to i128
  %b1 = zext i64 %bhi to i128
  %a2 = shl i128 %a1, 64
  %b2 = shl i128 %b1, 64
  %a = or i128 %a0, %a2
  %b = or i128 %b0, %b2
  %r = call i128 @{fixture}(i128 %a, i128 %b)
  %hi = lshr i128 %r, 64
  %hi64 = trunc i128 %hi to i64
  store i64 %hi64, ptr %upper, align 1
  %lo64 = trunc i128 %r to i64
  ret i64 %lo64
}}
""")
        suite.add(name, "u64", ("u64", "u64", "u64", "u64", "ptr"), f"""
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<9;j++){{
        wide_u a=((wide_u)vectors[j]<<64)|vectors[i],b=((wide_u)vectors[(j+1)%9]<<64)|vectors[j];
        wide_u r=a{operator}b;
        if({overflow}) r=(wide_u)-17;
        unsigned char high[8];
        u64 low=FUNCTION(a,a>>64,b,b>>64,high);
        if(low!=(u64)r || read_le(high,8)!=(u64)(r>>64)) return 22;
    }}
""")
    fixture = work / "overflow.ll"
    asm = fixture.with_suffix(".s")
    fixture.write_text("\n".join(ir) + "\n")
    clang("aarch64", "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
    translate(work, asm, suite)
    print(f"Passed four pinned LLVM AArch64 overflow fixtures across {len(TARGETS)} targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run pinned LLVM carry and borrow tests")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-a64-carry-") as temp:
        work = Path(temp)
        compiler(work)
        handwritten(work)
        print(f"Passed AArch64 wide arithmetic and NZCV carry/borrow chains across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            upstream(work)
