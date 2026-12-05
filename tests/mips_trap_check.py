"""Check MIPS signed arithmetic and conditional traps against the assembled source."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import resource
import signal
from subprocess import CalledProcessError
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from a64_muldiv_check import PAIRS, signed_bits
from check import TOOL, executable, run
from loong_mips_muldiv_check import TARGETS
from mips_o32_check import ARCHES, DESTINATIONS


TRAPS = {
    "teq": ("eq", False), "teqi": ("eq", True),
    "tne": ("ne", False), "tnei": ("ne", True),
    "tge": ("ge", False), "tgei": ("ge", True),
    "tgeu": ("ge", False), "tgeiu": ("ge", True),
    "tlt": ("lt", False), "tlti": ("lt", True),
    "tltu": ("lt", False), "tltiu": ("lt", True),
}
ARITHMETIC = ("add", "addi", "sub", "neg")
DOUBLEWORD = ("dadd", "daddi", "dsub", "dneg", "dsubi")
LLVM_ROOT = "https://raw.githubusercontent.com/llvm/llvm-project/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/MC/Mips/"


class Suite:
    def __init__(self, abi):
        self.o32 = abi in ARCHES
        self.width = 32 if self.o32 else 64
        self.rows = [".text", ".set noreorder"]
        self.checks = []
        self.faults = {}

    def add(self, name, code, model, pairs, invalid, expected_signal):
        self.rows.extend((f".globl {name}", f"{name}:", *code))
        mask = (1 << self.width) - 1
        table = [(a & mask, b & mask, result & mask) for a, b in pairs
                 if (result := model(a & mask, b & mask)) is not None]
        if not table or any(model(a & mask, b & mask) is not None for a, b in invalid):
            raise AssertionError(f"invalid coverage for {name}")
        self.checks.append((name, table))
        self.faults[name] = invalid, expected_signal

    def inputs(self, width):
        if width == 32 and not self.o32:
            return ["sll $4,$4,0", "sll $5,$5,0"]
        return []

    def arithmetic(self, op, fixture=None):
        width = 64 if op.startswith("d") else 32
        action = op.removeprefix("d")
        half = 1 << (width - 1)
        mask = 2 * half - 1
        immediate = 32767 if action == "subi" else -32768
        if fixture:
            immediate = fixture[1]
        if fixture:
            text = fixture[0]
        elif action == "neg":
            text = f"{op} $2,$4"
        elif action == "subi":
            text = f"{op} $2,{immediate}"
        elif action.endswith("i"):
            text = f"{op} $2,$4,{immediate}"
        else:
            text = f"{op} $2,$4,$5"

        def model(a, b):
            a = signed_bits(a & mask, width)
            b = signed_bits(b & mask, width)
            if action == "neg":
                result = -a
            elif action.startswith("sub"):
                result = a - (immediate if action == "subi" else b)
            else:
                result = a + (immediate if action == "addi" or fixture else b)
            return result if -half <= result < half else None

        extras = [(half - 1, 1), (-half, -1), (half - 1, -1), (-half, 1)]
        pairs = (*PAIRS, *extras)
        invalid = [(a, b) for a, b in extras if model(a, b) is None]
        initial = [*self.inputs(width), "move $2,$4"]
        self.add(f"case_{op}" if not fixture else fixture[2], [*initial, "jr $ra", text],
                 model, pairs, invalid, signal.SIGFPE)

    def condition(self, op, fixture=None):
        comparison, immediate = TRAPS[op]
        bits = (1 << self.width) - 1
        constant = fixture[1] if fixture else -1
        code = fixture[0] if fixture else f"{op} $4,{constant}" if immediate else f"{op} $4,$5,37"

        def model(a, b):
            right = constant & bits if immediate else b
            left = a
            if not op.endswith("u"):
                left, right = (signed_bits(value, self.width) for value in (left, right))
            taken = {"eq": left == right, "ne": left != right, "ge": left >= right, "lt": left < right}
            return None if taken[comparison] else a

        name = fixture[2] if fixture else f"case_{op}"
        pairs = (*PAIRS, (constant, constant), (constant - 1, constant + 1))
        cases = ([(constant, 0), (constant - 1, 0), (constant + 1, 0)] if immediate
                 else [(0, 0), (0, bits), (bits, 0)])
        invalid = [(a, b) for a, b in cases if model(a & bits, b & bits) is None][:1]
        self.add(name, ["move $2,$4", "jr $ra", code], model, pairs, invalid, signal.SIGTRAP)

    def harness(self, fault=None):
        typename = "__UINT32_TYPE__" if self.o32 else "__UINT64_TYPE__"
        body = [f"typedef {typename} U;"]
        if fault:
            name, a, b = fault
            mask = (1 << self.width) - 1
            body.extend((f"U {name}(U,U);",
                         f"static int check(void){{(void){name}({a & mask}ULL,{b & mask}ULL);return 0;}}"))
        else:
            body.extend(f"U {name}(U,U);" for name, _ in self.checks)
            body.append("static int check(void){")
            for status, (name, table) in enumerate(self.checks, 1):
                body.append("{static const U inputs[][3]={")
                body.extend("{" + ",".join(f"{value}ULL" for value in row) + "}," for row in table)
                body.extend(("};", "for(unsigned i=0;i<sizeof(inputs)/sizeof(*inputs);i++)",
                             f"if({name}(inputs[i][0],inputs[i][1])!=inputs[i][2]) return {status};", "}"))
            body.append("return 0;}")
        return "\n".join(body)


def expect_trap(work, arch, name, body, artifact, expected, runner=None):
    try:
        executable(work, arch, name, body, artifact, runner=runner)
    except CalledProcessError as error:
        if -error.returncode not in expected:
            raise
    else:
        raise AssertionError(f"{name} returned without trapping")


def execute(work, suite, arch, stem, *, faults=True):
    asm = work / f"{arch}-{stem}.s"
    asm.write_text("\n".join(suite.rows) + "\n")
    signatures = [(name, "u32(u32,u32)" if suite.o32 else "u64(u64,u64)") for name, _ in suite.checks]
    options = [arg for name, sig in signatures for arg in ("--signature", f"{name}={sig}")]
    body = suite.harness()
    executable(work, arch, f"{asm.stem}-original", body, asm)

    def check_faults(machine, side, artifact, translated=False):
        for name, (inputs, native_signal) in suite.faults.items():
            for i, (a, b) in enumerate(inputs):
                expected = {signal.SIGILL, signal.SIGTRAP, signal.SIGFPE} if translated else {native_signal}
                expect_trap(work, machine, f"{asm.stem}-{side}-{name}-{i}", suite.harness((name, a, b)),
                            artifact, expected)

    if faults:
        check_faults(arch, "original", asm)
    for target in (DESTINATIONS if suite.o32 else TARGETS):
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        machine = "armv7" if target == "thumbv7" else target
        runner = ("qemu-arm", "-cpu", "cortex-a15") if machine == "armv7" else None
        executable(work, machine, obj.stem, body, obj, runner=runner)
        if faults and target in {arch, "x86_64", "aarch64", "riscv32"}:
            check_faults(machine, target, obj, translated=True)


def handwritten(work, arch):
    suite = Suite(arch)
    for op in ARITHMETIC + (() if suite.o32 else DOUBLEWORD):
        suite.arithmetic(op)
    for op in TRAPS:
        suite.condition(op)
    suite.arithmetic("addi", ("addi $2,$4,0xffff", -1, "case_addi_field"))
    if suite.o32:
        suite.add("word_bits", ["move $2,$5", "li $3,-1",
                                "addiu $sp,$sp,-8", "sw $3,0($sp)", "lw $3,0($sp)", "addiu $sp,$sp,8",
                                "tne $3,$4", "beq $3,$4,.Lsamebits", "nop", "move $2,$zero",
                                ".Lsamebits:", "jr $ra", "nop"],
                  lambda a, b: b if a == 0xffffffff else None,
                  [(0xffffffff, 17)], [(0, 17)], signal.SIGTRAP)
    suite.add("discard", [*suite.inputs(32), "add $zero,$4,$5", "jr $ra", "move $2,$4"],
              lambda a, b: None if signed_bits(a & 0xffffffff, 32) + signed_bits(b & 0xffffffff, 32) >= 1 << 31 else a,
              [(2, 3)], [(0x7fffffff, 1)], signal.SIGFPE)
    for branch in ("beq", "beql"):
        name = f"slot_{branch}"
        suite.add(name, [f"{branch} $4,$zero,.L{name}", "teq $5,$zero", f".L{name}:", "jr $ra", "move $2,$4"],
                  lambda a, b: None if not b and (branch == "beq" or not a) else a,
                  [(0, 1), (1, 1)] + ([(1, 0)] if branch == "beql" else []),
                  [(1, 0)] if branch == "beq" else [(0, 0)], signal.SIGTRAP)
    execute(work, suite, arch, "traps")


def upstream(work):
    digest = "5f42c58f4b28fb4ba542ef6ff0526cf030c38751fd1af624329fb5c69412619f"
    with urlopen(LLVM_ROOT + "mips32r2/valid.s", timeout=30) as response:
        content = response.read()
    if sha256(content).hexdigest() != digest:
        raise ValueError("unexpected LLVM MIPS MC fixture digest")
    rows = [line.partition("#")[0].strip() for line in content.decode().splitlines()]
    for arch in (*ARCHES, "mips64", "mips64el"):
        suite = Suite(arch)
        for op in TRAPS:
            entry = next(row for row in rows if re.match(rf"{op}\s", row))
            fields = entry.split(None, 1)[1].split(",")
            if TRAPS[op][1]:
                immediate = int(fields[1])
                body = f"{op} $4,{fields[1].strip()}"
            else:
                immediate = 0
                body = f"{op} $4,$5" + ("," + fields[2].strip() if len(fields) == 3 else "")
            suite.condition(op, (body, immediate, f"llvm_{op}"))
        entry = next(row for row in rows if re.match(r"addi\s+\$8,\$8,~1$", row))
        suite.arithmetic("addi", (entry.replace("$8,$8", "$2,$4"), -2, "llvm_addi_complement"))
        execute(work, suite, arch, "llvm-mc", faults=False)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse LLVM MIPS MC instruction fixtures")
    options = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-mips-trap-") as directory:
        work = Path(directory)
        for arch in (*ARCHES, "mips64", "mips64el"):
            handwritten(work, arch)
            print(f"Passed arithmetic, trap signals and delay slots from {arch}.")
        if options.llvm_upstream:
            upstream(work)
            print("Passed 13 pinned LLVM MC forms from both ABIs and byte orders.")
