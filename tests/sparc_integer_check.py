#!/usr/bin/env python3
"""Compare SPARC carry chains and Y-register arithmetic against native execution."""

import argparse
from pathlib import Path
import random
import resource
import signal
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from power_s390_muldiv_check import llvm_source
from sparc_check import TARGETS, translate

MASK32 = (1 << 32) - 1
MASK64 = (1 << 64) - 1
U32 = "typedef __UINT32_TYPE__ u32;"
FLAGS = """
    mov 0,%o0
    movcs %icc,1,%o0
    mov 0,%o1
    movvs %icc,2,%o1
    or %o0,%o1,%o0
    mov 0,%o1
    move %icc,4,%o1
    or %o0,%o1,%o0
    mov 0,%o1
    movneg %icc,8,%o1
    or %o0,%o1,%o0
    mov 0,%o1
    movcs %xcc,16,%o1
    or %o0,%o1,%o0
    mov 0,%o1
    movvs %xcc,32,%o1
    or %o0,%o1,%o0
    mov 0,%o1
    move %xcc,64,%o1
    or %o0,%o1,%o0
    mov 0,%o1
    movneg %xcc,128,%o1
    retl
    or %o0,%o1,%o0
"""


def signed(value, width):
    value &= (1 << width) - 1
    sign = 1 << (width - 1)
    return (value ^ sign) - sign


def flags(value, width, carry=False, overflow=False):
    result = value & ((1 << width) - 1)
    return int(carry) | int(overflow) << 1 | (result == 0) << 2 | (result >> (width - 1)) << 3


def arithmetic_flags(a, b, carry, subtract, width):
    mask = (1 << width) - 1
    left, right = a & mask, b & mask
    if subtract:
        exact = signed(a, width) - signed(b, width) - carry
        return flags(left - right - carry, width, left < right + carry,
                     signed(exact, width) != exact)
    exact = signed(a, width) + signed(b, width) + carry
    return flags(left + right + carry, width, left + right + carry > mask,
                 signed(exact, width) != exact)


def division(a, b, high, signed_division):
    dividend = (high & MASK32) << 32 | (a & MASK32)
    if signed_division:
        dividend = signed(dividend, 64)
        b = signed(b, 32)
        magnitude = abs(dividend) // abs(b)
        exact = -magnitude if (dividend < 0) != (b < 0) else magnitude
        result = min(max(exact, -(1 << 31)), (1 << 31) - 1)
    else:
        exact = dividend // (b & MASK32)
        result = min(exact, MASK32)
    return result & MASK64, flags(result, 32, overflow=exact != result) | flags(result, 64) << 4


class Suite:
    def __init__(self):
        self.assembly = [".text"]
        self.harness = []
        self.signatures = {}

    def case(self, name, inputs, expected, code):
        self.assembly.extend((f".globl {name}", f"{name}:", code))
        params = ",".join(["u64"] * len(inputs[0]))
        self.signatures[name] = f"u64({params})"
        self.harness.append(f"u64 {name}({params});")
        rows = []
        for values, outcome in zip(inputs, expected, strict=True):
            fields = ", ".join(f"0x{n & MASK64:x}ULL" for n in (*values, outcome))
            rows.append("{" + fields + "}")
        count = len(inputs[0])
        args = ", ".join(f"row[{i}]" for i in range(count))
        return (f"static const u64 cases_{name}[][{count + 1}] = {{\n" + ",\n".join(rows) + "\n};\n"
                f"for(unsigned i=0;i<sizeof cases_{name}/sizeof cases_{name}[0];i++) {{\n"
                f"    const u64 *row=cases_{name}[i];\n"
                f"    if({name}({args})!=row[{count}]) return {len(self.signatures)};\n"
                "}\n")

    def check(self, work, checks):
        asm = work / "word-operations.s"
        asm.write_text("\n".join(self.assembly) + "\n")
        harness = "\n".join((*self.harness, "static int check(void) {", *checks, "return 0;\n}"))
        translate(work, asm, self.signatures, harness)


def handwritten(work):
    rng = random.Random(20261206)
    edges = (0, 1, 2, (1 << 31) - 1, 1 << 31, MASK32, 1 << 32, (1 << 63) - 1, 1 << 63, MASK64)
    pairs = [(a, b) for a in edges for b in edges]
    pairs.extend((rng.getrandbits(64), rng.getrandbits(64)) for _ in range(30))
    suite, checks = Suite(), []
    for signed_multiply in (False, True):
        op = "smul" if signed_multiply else "umul"
        products = [(signed(a, 32) * signed(b, 32) if signed_multiply else (a & MASK32) * (b & MASK32))
                    for a, b in pairs]
        checks.append(suite.case(op + "_result", pairs, products, f"    retl\n    {op} %o0,%o1,%o0"))
        checks.append(suite.case(op + "_y", pairs, [(p & MASK64) >> 32 for p in products],
                                 f"    {op} %o0,%o1,%g0\n    retl\n    rd %y,%o0"))
        checks.append(suite.case(op + "_flags", pairs, [flags(p, 32) | flags(p, 64) << 4 for p in products],
                                 f"    {op}cc %o0,%o1,%g0\n" + FLAGS))
    triples = [(a, b, c) for a, b in pairs if b & MASK32 for c in (0, 1, MASK32, 1 << 31)]
    for signed_division in (False, True):
        op = "sdiv" if signed_division else "udiv"
        results, codes = zip(*(division(*values, signed_division) for values in triples))
        prefix = "    wr %o2,%g0,%y\n"
        checks.append(suite.case(op + "_result", triples, results, prefix + f"    retl\n    {op} %o0,%o1,%o0"))
        checks.append(suite.case(op + "_flags", triples, codes, prefix + f"    {op}cc %o0,%o1,%g0\n" + FLAGS))
    carries = [(a, b, c) for a, b in pairs for c in (0, 1)]
    for subtract in (False, True):
        op = "subc" if subtract else "addc"
        legacy = "subx" if subtract else "addx"
        values = [(a - b - c if subtract else a + b + c) for a, b, c in carries]
        codes = [arithmetic_flags(a, b, c, subtract, 32) | arithmetic_flags(a, b, c, subtract, 64) << 4
                 for a, b, c in carries]
        prefix = "    subcc %g0,%o2,%g0\n"
        checks.append(suite.case(op + "_result", carries, values, prefix + f"    retl\n    {legacy} %o0,%o1,%o0"))
        checks.append(suite.case(op + "_flags", carries, codes, prefix + f"    {op}cc %o0,%o1,%g0\n" + FLAGS))
    step = [(a, b, y, status) for a, b in pairs for y in (0x1234ABCD, 0x80000002) for status in (0, 1)]
    outcomes = []
    for a, b, y, status in step:
        partial = (status << 31) | (a & MASK32) >> 1
        result = (partial + (b if y & 1 else 0)) & MASK32
        outcomes.append((((a & 1) << 31) | (y >> 1)) << 32 | result)
    checks.append(suite.case("multiply_step", step, outcomes, """
    wr %o2,%g0,%y
    subcc %g0,%o3,%g0
    mulscc %o0,%o1,%o0
    srl %o0,0,%o0
    rd %y,%o1
    sllx %o1,32,%o1
    retl
    or %o0,%o1,%o0
"""))
    suite.check(work, checks)


def vis3(work):
    asm = work / "vis3.s"
    asm.write_text(".text\n.globl high_product\nhigh_product:\nretl\numulxhi %o0,%o1,%o0\n")
    original = asm.with_suffix(".o")
    clang("sparcv9", "-mcpu=niagara3", "-c", asm, "-o", original)
    rng = random.Random(20261207)
    pairs = [(MASK64, MASK64), (0, MASK64), (1 << 63, 2)]
    pairs.extend((rng.getrandbits(64), rng.getrandbits(64)) for _ in range(40))
    suite = Suite()
    check = suite.case("high_product", pairs, [a * b >> 64 for a, b in pairs], "")
    harness = "\n".join((*suite.harness, "static int check(void) {", check, "return 0;\n}"))
    vis3_runner = ("qemu-sparc64", "-cpu", "Sun-UltraSparc-T2,+vis3")
    executable(work, "sparcv9", "vis3-original", harness, original, runner=vis3_runner)
    for target in TARGETS:
        obj = work / f"vis3-{target}.o"
        cpu = ("--march", "niagara3") if target == "sparcv9" else ()
        run(TOOL, asm, "--from", "sparcv9", "--source-march", "niagara3", "--signature", "high_product=2",
            "--target", target, *cpu, "--emit", "obj", "-o", obj)
        runner = vis3_runner if target == "sparcv9" else ("qemu-arm", "-cpu", "cortex-a15") if target == "armv7" else None
        executable(work, target, obj.stem, harness, obj, runner=runner)


def rejects(work):
    asm = work / "undefined-y.s"
    scenarios = (
        "rd %y,%o0",
        "wr %g0,%g0,%y\nudiv %o0,1,%o0\nrd %y,%o0",
        "save %sp,-176,%sp\nwr %g0,%g0,%y\ncall ext\nnop\nrd %y,%i0\nret\nrestore",
    )
    for code in scenarios:
        termination = "" if code.endswith("restore") else "\nretl\nnop"
        asm.write_text(f".text\n.globl bad\nbad:\n{code}{termination}\n")
        result = subprocess.run([TOOL, asm, "--from", "sparcv9", "--signature", "bad=1", "--extern", "ext=0",
                                 "--emit", "ir"], capture_output=True, text=True)
        if result.returncode == 0 or "read of undefined register" not in result.stderr:
            raise AssertionError(result.stderr)


def zero_divisor(work):
    asm = work / "divide-by-zero.s"
    asm.write_text(".text\n.globl divide\ndivide:\nwr %g0,%g0,%y\nretl\nudiv %o0,%o1,%g0\n")
    obj = asm.with_suffix(".o")
    run(TOOL, asm, "--from", "sparcv9", "--signature", "divide=void(u64,u64)", "--target", "x86_64",
        "--emit", "obj", "-o", obj)
    source = work / "divide-by-zero.c"
    source.write_text("void divide(unsigned long,unsigned long); int main(void) {divide(3,0x100000000UL);}")
    binary = work / "divide-by-zero"
    clang("x86_64", source, obj, "-o", binary)

    def disable_core():
        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))

    result = subprocess.run([binary], preexec_fn=disable_core)
    if result.returncode != -signal.SIGILL:
        raise AssertionError(f"SPARC word divide by zero did not trap: {result.returncode}")


def upstream(work):
    source = work / "multiple-div.ll"
    source.write_text(llvm_source("SPARC/multiple-div.ll", "22b599c14c95c4ae3468541000acc480e09cef771d1e6de97621bccef66d4086"))
    for opt in ("O0", "O2"):
        asm = work / f"multiple-div-{opt}.s"
        clang("sparc", f"-{opt}", "-Wno-override-module", "-S", source, "-o", asm)
        if asm.read_text().count("wr %g0, %g0, %y") != 2:
            raise AssertionError("missing independent Y writes in the upstream fixture")
        translate(work, asm, {"two_divides": "u32(u32,u32)"}, U32 + """
u32 two_divides(u32,u32);
static u32 quotient(u32 a, u32 b) {
    u32 q=0;
    for(int bit=31; bit>=0; bit--) {
        if(b<=(a>>bit)) {a-=b<<bit; q|=1U<<bit;}
    }
    return q;
}
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) {
        u32 a=vectors[i]|1, b=vectors[(i+5)%COUNT]|1;
        if(two_divides(a,b)!=quotient(a,b)+quotient(b,a)) return 1;
    }
    return 0;
}
""")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run LLVM's SPARC Y-register regression")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-sparc-integer-") as directory:
        work = Path(directory)
        handwritten(work)
        vis3(work)
        rejects(work)
        zero_divisor(work)
        if options.llvm_upstream:
            upstream(work)
    print(f"Passed SPARC carry chains and Y-register arithmetic across {len(TARGETS)} targets.")
