"""Execute ARM and Thumb multiply, division and AAPCS32 integer calls across targets."""

import argparse
from pathlib import Path
import re
from tempfile import TemporaryDirectory

from a64_muldiv_check import PAIRS, llvm_function, quotient, signed_bits, vectors
from check import TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS, emit
from power_s390_muldiv_check import llvm_source
from x86_packed_convert_check import Cases


MASK = (1 << 32) - 1
SOURCE_CPU = "armv7ve"


def execute(work, state, asm, suite, externs=(), extra_body=""):
    body = "typedef __UINT32_TYPE__ u32;\n" + extra_body + suite.harness()
    executable(work, "armv7", asm.stem + "-original", body, asm, "-march=" + SOURCE_CPU,
               runner=("qemu-arm", "-cpu", "cortex-a15"))
    signatures = [arg for name, sig in suite.signatures.items() for arg in ("--signature", f"{name}={sig}")]
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", state, "--source-march", SOURCE_CPU, "--arm-aapcs", *signatures, *externs,
            "--target", target, "--emit", "obj", "-o", obj)
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj)


def handwritten(work, state):
    thumb = state == "thumbv7"
    suite = Cases()
    rows = [".text", ".syntax unified", ".thumb" if thumb else ".arm"]

    def define(name, *instructions):
        if thumb:
            rows.append(".thumb_func")
        emit(rows, name, instructions)

    for signed, mnemonic in ((False, "udiv"), (True, "sdiv")):
        name = f"case_{mnemonic}"
        define(name, "cmp r0,r0", *(("it eq",) if thumb else ()),
               f"{mnemonic}eq r1,r0,r1", *(("it eq",) if thumb else ()), "moveq r0,r1", "bx lr")
        pairs = [*PAIRS, (0x80000000, MASK), (0x80000000, 0), (MASK, 2), (MASK, 0)]
        vectors(suite, name, 2, lambda a,b: quotient(32, signed, a,b) & MASK,
                2 + signed, pairs=pairs, arguments=("u32", "u32"), result="u32")
    define("skipped_division", "cmp r0,r0", *(("it ne",) if thumb else ()), "udivne r0,r0,r1", "bx lr")
    vectors(suite, "skipped_division", 2, lambda a,b: a & MASK, 4, arguments=("u32","u32"), result="u32")

    for signed, mnemonic in ((False, "umull"), (True, "smull")):
        name = f"case_{mnemonic}"
        define(name, f"{mnemonic} r0,r1,r0,r1", "bx lr")
        convert = (lambda x: signed_bits(x & MASK, 32)) if signed else (lambda x: x & MASK)
        vectors(suite, name, 2, lambda a,b: convert(a)*convert(b), 5 + signed, arguments=("u32","u32"))
    if not thumb:
        define("case_smulls", "smulls r2,r3,r0,r1", "mov r0,#0", "movmi r0,#1", "moveq r0,#2", "bx lr")

        def product_flags(a,b):
            product = signed_bits(a&MASK,32) * signed_bits(b&MASK,32)
            return 2 if product == 0 else int(product < 0)

        vectors(suite, "case_smulls", 2, product_flags, 7, arguments=("u32","u32"), result="u32")

    for case, mnemonic, product in (
        (8, "umlal", lambda a,b: (a&MASK) * (b&MASK)),
        (9, "smlal", lambda a,b: signed_bits(a&MASK,32) * signed_bits(b&MASK,32)),
        (10, "smlalbt", lambda a,b: signed_bits(a&0xffff,16) * signed_bits((b>>16)&0xffff,16)),
    ):
        name = f"case_{mnemonic}"
        define(name, f"{mnemonic} r0,r1,r2,r3", "bx lr")
        vectors(suite, name, 3, lambda c,a,b: c + product(a,b), case, arguments=("u64","u32","u32"))
    define("case_umaal", "umaal r0,r1,r2,r3", "bx lr")
    vectors(suite, "case_umaal", 3, lambda c,a,b: (c&MASK) + (c>>32) + (a&MASK)*(b&MASK),
            11, arguments=("u64","u32","u32"))

    define("aligned_wide", "eor r0,r0,r2", "mov r1,r3", "bx lr")
    vectors(suite, "aligned_wide", 2, lambda a,b: b ^ (a&MASK), 12, arguments=("u32","u64"))
    define("stack_wide", "ldr r3,[sp,#8]", "ldrd r0,r1,[sp]", "eor r0,r0,r3", "bx lr")
    suite.add("stack_wide", "u64", ("u32","u32","u32","u64","u32"), """
    if(FUNCTION(5,6,7,0xca8731994012fffcULL,0xdeadbeefU)!=0xca8731999ebf4113ULL) return 13;
""")
    define("call_wide", "push {r4,lr}", "bl aligned_wide", "eor r1,r1,#1", "pop {r4,pc}")
    vectors(suite, "call_wide", 2, lambda a,b: b ^ (a&MASK) ^ (1<<32), 14, arguments=("u32","u64"))
    define("call_stack_wide", "push {r4,lr}", "sub sp,sp,#16", "strd r0,r1,[sp]", "str r2,[sp,#8]",
           "bl stack_wide", "add sp,sp,#16", "pop {r4,pc}")
    vectors(suite, "call_stack_wide", 2, lambda a,b: a ^ (b&MASK), 15, arguments=("u64","u32"))
    define("tail_wide", "b aligned_wide")
    vectors(suite, "tail_wide", 2, lambda a,b: b ^ (a&MASK), 16, arguments=("u32","u64"))

    define("external_wide", "push {r4,lr}", "bl host_wide", "eor r1,r1,#1", "pop {r4,pc}")
    vectors(suite, "external_wide", 2, lambda a,b: (b + (a&MASK)) ^ (1<<32), 17, arguments=("u32","u64"))
    asm = work / f"{state}-muldiv.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, state, asm, suite, ("--extern", "host_wide=u64(u32,u64)"),
            "u64 host_wide(u32 word, u64 wide) { return wide + word; }\n")


def upstream(work, state):
    sources = {
        "div": ("c67d5e4c789563d87e5ed60439daeaf73322abee2f56b019b66a7b39fa15286c", (
            ("f1", "u32", 2, lambda a, b: quotient(32, True, a, b)),
            ("f2", "u32", 2, lambda a, b: quotient(32, False, a, b)),
            ("f3", "u32", 2, lambda a, b: signed_bits(a & MASK, 32)
             - quotient(32, True, a, b) * signed_bits(b & MASK, 32)),
            ("f4", "u32", 2, lambda a, b: (a & MASK) % (b & MASK)),
            ("f7", "u64", 1, lambda a: a % 3),
            ("f8", "u64", 1, lambda a: a // 3),
        )),
        "mul": ("4b4e202544e396e38275b17b4a6a5d43607eb589aff04a7c28c764418cdafeb4", (
            ("f1", "u32", 1, lambda a: a * a),
            ("f2", "u32", 2, lambda a, b: a * b),
            ("f3", "u32", 1, lambda a: a * 5),
            ("f4", "u32", 1, lambda a: a * 4),
        )),
    }
    suite, definitions = Cases(), []
    for stem, (digest, fixtures) in sources.items():
        source = llvm_source(f"ARM/{stem}.ll", digest)
        for entry, kind, arity, expected in fixtures:
            name = f"llvm_{stem}_{entry}"
            definitions.append(llvm_function(source, entry).replace(f"@{entry}(", f"@{name}(", 1))
            pairs = PAIRS
            if stem == "div" and arity == 2:
                # LLVM integer division is undefined at zero or on signed overflow.
                pairs = [(a,b) for a,b in pairs if b & MASK and
                         (entry not in {"f1", "f3"} or (a & MASK, b & MASK) != (1 << 31, MASK))]
            if kind == "u32":
                original = expected
                expected = lambda *args: original(*args) & MASK
            vectors(suite, name, arity, expected, 20 + len(definitions),
                    pairs=pairs, arguments=(kind,) * arity, result=kind)
    fixture = work / f"{state}-llvm-muldiv.ll"
    fixture.write_text("\n".join(definitions) + "\n")
    asm = fixture.with_suffix(".s")
    mode = "-mthumb" if state == "thumbv7" else "-marm"
    clang("armv7", "-O2", "-march=" + SOURCE_CPU, mode, "-S", "-Wno-override-module", fixture, "-o", asm)
    code = asm.read_text()
    for instruction in ("sdiv", "udiv", "mls", "umull"):
        if not re.search(rf"(?m)^\s*{instruction}(?:\.w)?\s", code):
            raise ValueError(f"LLVM ARM fixture did not emit {instruction}")
    execute(work, state, asm, suite)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM ARM division and multiply fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-arm-muldiv-") as temp:
        work = Path(temp)
        for state in ("armv7", "thumbv7"):
            handwritten(work, state)
        print(f"Passed ARMv7 and Thumb multiply, division and AAPCS32 integer calls across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            for state in ("armv7", "thumbv7"):
                upstream(work, state)
            print(f"Passed ten pinned LLVM ARM fixtures in both states across {len(TARGETS)} targets.")
