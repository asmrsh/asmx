"""Check AArch64 integer multiplication and division against original execution."""

import argparse
import hashlib
from pathlib import Path
from random import Random
import re
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from check import TOOL, clang, executable, run
from x86_avx_check import TARGETS
from x86_packed_convert_check import Cases


DESTINATIONS = (*TARGETS, "i386", "riscv32", "armv7", "thumbv7")
U64 = (1 << 64) - 1
RNG = Random(80128)
EDGES = (0, 1, 2, (1 << 31) - 1, 1 << 31, 0xffffffff, 1 << 32,
         (1 << 63) - 1, 1 << 63, (1 << 63) + 1, U64 - 1, U64)
PAIRS = [(x, y) for x in EDGES for y in EDGES] + [(RNG.getrandbits(64), RNG.getrandbits(64)) for _ in range(127)]
LLVM_ROOT = ("https://raw.githubusercontent.com/llvm/llvm-project/"
             "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/AArch64/")


def execute(work, asm, suite):
    body = "typedef __UINT32_TYPE__ u32;\n" + suite.harness()
    executable(work, "aarch64", asm.stem + "-original", body, asm)
    flags = [flag for name, signature in suite.signatures.items()
             for flag in ("--signature", f"{name}={signature}")]
    for target in DESTINATIONS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", "aarch64", *flags, "--target", target, "--emit", "obj", "-o", obj)
        arch = "armv7" if target == "thumbv7" else target
        executable(work, arch, obj.stem, body, obj)


def signed_bits(value, width):
    sign = 1 << (width - 1)
    return (value ^ sign) - sign


def quotient(width, signed, left, right):
    mask = (1 << width) - 1
    left, right = left & mask, right & mask
    if signed:
        left, right = signed_bits(left, width), signed_bits(right, width)
    if right == 0:
        return 0
    result = abs(left) // abs(right)
    return -result if (left < 0) != (right < 0) else result


def vectors(suite, name, arity, check, code, pairs=PAIRS, arguments=None, result="u64"):
    cases = []
    for a, b in pairs:
        values = (a, b, (a ^ (b << 1)) & U64)[:arity]
        fields = (*values, check(*values) & U64)
        cases.append("{" + ",".join(f"0x{x:x}ULL" for x in fields) + "}")
    entries = ",\n        ".join(cases)
    params = ",".join(f"t[{i}]" for i in range(arity))
    suite.add(name, result, arguments or ("u64",) * arity, f"""
    static const u64 inputs[][{arity + 1}]={{
        {entries}
    }};
    for(unsigned i=0;i<sizeof(inputs)/sizeof(*inputs);i++){{
        const u64 *t=inputs[i];
        if(FUNCTION({params})!=t[{arity}]) return {code};
    }}
""")


def handwritten(work):
    suite, rows = Cases(), [".text"]

    def emit(name, *body):
        rows.extend((f".globl {name}", f"{name}:", *body, "ret"))

    for width, reg in ((32, "w"), (64, "x")):
        mask = (1 << width) - 1
        for signed in (False, True):
            op = "sdiv" if signed else "udiv"
            name = f"{op}{width}"
            # The destination aliases the divisor, and incoming high bits are nonzero for W operands.
            emit(name, "cmp x0,x0", f"{op} {reg}1,{reg}0,{reg}1", "csel x0,x1,xzr,eq")
            vectors(suite, name, 2, lambda a,b: quotient(width, signed, a,b) & mask, 10 + width // 32 + signed)

    for sign in ("s", "u"):
        def widen(x):
            x &= 0xffffffff
            return signed_bits(x, 32) if sign == "s" else x

        for stem in ("mull", "maddl", "msubl", "mnegl"):
            name = sign + stem
            tail = ",x2" if stem in {"maddl", "msubl"} else ""
            emit(name, f"{name} x0,w0,w1{tail}")
            math = {"mull": lambda a,b: widen(a)*widen(b),
                    "maddl": lambda a,b,c: c+widen(a)*widen(b),
                    "msubl": lambda a,b,c: c-widen(a)*widen(b),
                    "mnegl": lambda a,b: -widen(a)*widen(b)}[stem]
            vectors(suite, name, 3 if tail else 2, math, 15)
        name = sign + "mulh"
        emit(name, f"{name} x0,x0,x1")
        vectors(suite, name, 2, lambda a,b: (signed_bits(a,64)*signed_bits(b,64) if sign == "s" else a*b) >> 64, 16)

    emit("mneg32", "mneg w0,w0,w1")
    vectors(suite, "mneg32", 2, lambda a,b: (-a*b) & 0xffffffff, 17)
    emit("fused_nzcv", "msr nzcv,x2", "sdiv xzr,x0,x1", "umulh xzr,x0,x1", "madd xzr,x0,x1,x0",
         "msub x1,x1,x0,x1", "udiv x1,x0,xzr", "mrs x0,nzcv")
    vectors(suite, "fused_nzcv", 3, lambda a,b,c: c & 0xf0000000, 18)
    emit("move_wide", "movn x1,#0x1234,lsl #32", "movk x1,#0xabcd,lsl #48",
         "movz w0,#0xef01,lsl #16", "movk w0,#0x789a", "eor x0,x1,x0")
    vectors(suite, "move_wide", 1, lambda a: 0xabcdedcbffffffff ^ 0xef01789a, 19)
    asm = work / "muldiv-hand.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, asm, suite)


def compiler(work):
    fixture = work / "compiler.c"
    fixture.write_text("""
typedef unsigned long U;
typedef long S;
U high_u(U a,U b){ return (unsigned __int128)a*b>>64; }
U high_s(S a,S b){ return (__int128)a*b>>64; }
U widen_u(U a,U b,U c){ return (U)(unsigned)a*(unsigned)b+c; }
U widen_s(U a,U b,U c){ return (S)(int)a*(int)b+c; }
U rem_u(U a,U b){ return a%b; }
U rem_s(S a,S b){ return a%b; }
""")
    suite = Cases()
    vectors(suite, "high_u", 2, lambda a,b: (a*b)>>64, 21)
    vectors(suite, "high_s", 2, lambda a,b: (signed_bits(a,64)*signed_bits(b,64))>>64, 22)
    vectors(suite, "widen_u", 3, lambda a,b,c: (a&0xffffffff)*(b&0xffffffff)+c, 23)
    vectors(suite, "widen_s", 3, lambda a,b,c: signed_bits(a&0xffffffff,32)*signed_bits(b&0xffffffff,32)+c, 24)
    vectors(suite, "rem_u", 2, lambda a,b: a%b, 25, [(a,b) for a,b in PAIRS if b])
    vectors(suite, "rem_s", 2, lambda a,b: signed_bits(a,64)-quotient(64,True,a,b)*signed_bits(b,64),
            26, [(a,b) for a,b in PAIRS if b and (a,b)!=(1<<63,U64)])
    for opt in ("-O0", "-O2"):
        asm = work / f"muldiv-clang{opt}.s"
        clang("aarch64", opt, "-ffreestanding", "-S", fixture, "-o", asm)
        execute(work, asm, suite)


def llvm_source(filename, digest):
    with urlopen(LLVM_ROOT + filename, timeout=30) as response:
        data = response.read()
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError(f"unexpected digest for LLVM's {filename}")
    return data.decode()


def llvm_function(source, name):
    return re.search(rf"^define [^\n]+ @{name}\([^\n]+\{{\n.*?^}}", source, re.M | re.S)[0]


def upstream(work):
    mul = llvm_source("arm64-mul.ll", "5182f415a17cbd4df5316c132ff07f89c4bf338323986f85ff3379d4e0924518")
    div = llvm_source("arm64-arith.ll", "e7cc86d6d91ac9d45c3e79ee6105f1e58c753293229713e3e2c6d9a0fb9c3a22")
    suite, ir = Cases(), []
    def u32(a):
        return a & 0xffffffff

    def s32(a):
        return signed_bits(u32(a), 32)
    for name, arguments, reference in (
        ("t1", ("u64","u64"), lambda a,b: (a*b)>>64),
        ("t2", ("u64","u64"), lambda a,b: (signed_bits(a,64)*signed_bits(b,64))>>64),
        ("t3", ("u32","u32"), lambda a,b: u32(a)*u32(b)),
        ("t4", ("u32","u32"), lambda a,b: s32(a)*s32(b)),
        ("t5", ("u32","u32","u64"), lambda a,b,c: c+u32(a)*u32(b)),
        ("t6", ("u32","u32","u64"), lambda a,b,c: c-s32(a)*s32(b)),
        ("t7", ("u32","u32"), lambda a,b: -u32(a)*u32(b)),
        ("t8", ("u32","u32"), lambda a,b: -s32(a)*s32(b)),
        ("t9", ("u32",), lambda a: u32(a)*139968),
        ("t10", ("u32",), lambda a: s32(a)*2147483650),
        ("t11", ("u64",), lambda a: s32(a)*2395238),
        ("t12", ("u64","u64"), lambda a,b: b-s32(a)*34567890),
        ("t13", ("u32","u64"), lambda a,b: b-u32(a)*12345678),
        ("t13b", ("u32","u64"), lambda a,b: b-u32(a)*12345678),
        ("t14", ("u32","u64"), lambda a,b: b+s32(a)*12345678),
    ):
        body = llvm_function(mul, name)
        if name in {"t1", "t2"}:
            # Keep the original product and expose its high half as a scalar test result.
            body = body.replace("define i128", "define i64", 1).replace(
                "  ret i128 %tmp3", "  %hi = lshr i128 %tmp3, 64\n  %word = trunc i128 %hi to i64\n  ret i64 %word")
        ir.append(body)
        vectors(suite, name, len(arguments), reference, 30, arguments=arguments)

    for name, width, signed in (("t18", 32, True), ("t19", 64, True), ("t20", 32, False), ("t21", 64, False)):
        kind, mask = f"u{width}", (1 << width) - 1
        ir.append(llvm_function(div, name))
        vectors(suite, name, 2, lambda a,b: quotient(width, signed, a,b)&mask,
                40, arguments=(kind, kind), result=kind)
    ir.extend(line for line in div.splitlines() if re.match(r"declare i(32|64) @llvm.aarch64.[su]div\.", line))
    fixture = work / "llvm_muldiv.ll"
    fixture.write_text("\n".join(ir) + "\n")
    asm = fixture.with_suffix(".s")
    clang("aarch64", "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
    execute(work, asm, suite)
    print(f"Passed {len(suite.signatures)} pinned LLVM AArch64 multiply and division fixtures across {len(DESTINATIONS)} targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM AArch64 multiplication and division fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-a64-muldiv-") as temp:
        work = Path(temp)
        handwritten(work)
        compiler(work)
        print(f"Passed AArch64 paired products, widening multiply, and scalar division across {len(DESTINATIONS)} targets.")
        if options.llvm_upstream:
            upstream(work)
