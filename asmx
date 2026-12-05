#!/usr/bin/env python3
"""Lift a restricted native function or compile portable integer assembly."""

import argparse
from dataclasses import dataclass
from pathlib import Path
import re
import subprocess
import sys

TRIPLES = {
    "x86_64": "x86_64-linux-gnu",
    "aarch64": "aarch64-linux-gnu",
    "riscv64": "riscv64-linux-gnu",
}
X86_ARGS = ("rdi", "rsi", "rdx", "rcx", "r8", "r9")
RISCV_REGS = {
    **{f"x{i}": f"reg{i}" for i in (0, 5, 6, 7, *range(10, 18), *range(28, 32))},
    "zero": "reg0",
    **{f"a{i}": f"reg{i + 10}" for i in range(8)},
    **{f"t{i}": f"reg{reg}" for i, reg in enumerate((5, 6, 7, 28, 29, 30, 31))},
}
SHIFTS = {"shl", "lshr", "ashr"}
BINARY = {"add", "sub", "mul", "and", "or", "xor", "slt", "ult"} | SHIFTS
IDENT = r"[A-Za-z_][A-Za-z_0-9]*"
INTEGER = r"[+-]?(?:0[xX][0-9A-Fa-f]+|[0-9]+)"
MASK = (1 << 64) - 1


@dataclass(frozen=True)
class Instruction:
    line: int
    op: str
    destination: str
    operands: tuple[str | int, ...]


@dataclass(frozen=True)
class Function:
    name: str
    arguments: tuple[str, ...]
    instructions: list[Instruction]


def number(token):
    if not re.fullmatch(INTEGER, token):
        raise ValueError(f"expected integer, got {token!r}")
    unsigned = token.lstrip("+-")
    value = int(token, 16 if unsigned.lower().startswith("0x") else 10)
    if not -(1 << 63) <= value <= MASK:
        raise ValueError(f"integer outside 64-bit range: {token}")
    return value


def split_instruction(line):
    op, *tail = line.split(None, 1)
    return op, [operand.strip() for operand in tail[0].split(",")] if tail else []


def portable(source):
    lines = [(index, line.partition("#")[0].strip())
             for index, line in enumerate(source.splitlines(), 1)]
    lines = [(index, line) for index, line in lines if line]
    if not lines:
        raise ValueError("expected a .func declaration")
    first, declaration = lines[0]
    match = re.fullmatch(rf"\.func\s+({IDENT})\s*\(([^()]*)\)", declaration)
    if not match:
        raise ValueError(f"line {first}: expected .func name(arguments)")
    name, parameters = match.groups()
    params = tuple(arg.strip() for arg in parameters.split(",")) if parameters.strip() else ()
    if not all(re.fullmatch(IDENT, arg) for arg in params) or len(set(params)) != len(params):
        raise ValueError(f"line {first}: invalid or duplicate parameter")

    instructions = []
    for index, line in lines[1:]:
        op, args = split_instruction(line)
        try:
            if op == "ret" and len(args) == 1:
                destination, inputs = "", args
            elif ((op == "mov" and len(args) == 2) or
                  (op in BINARY and len(args) == 3)) and re.fullmatch(IDENT, args[0]):
                destination, *inputs = args
            else:
                raise ValueError(f"invalid instruction: {line}")
            operands = tuple(arg if re.fullmatch(IDENT, arg) else number(arg) for arg in inputs)
            instructions.append(Instruction(index, op, destination, operands))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    return Function(name, params, instructions)


def x86_register(token):
    if token.startswith("%") and token[1:] in (*X86_ARGS, "rax", "r10", "r11"):
        return token[1:]
    raise ValueError(f"unsupported x86-64 register: {token!r}")


def x86_instruction(op, args):
    shifts = {"shlq": "shl", "salq": "shl", "shrq": "lshr", "sarq": "ashr"}
    if op in shifts and len(args) == 1:
        args = ["$1", *args]
    if op == "imulq" and len(args) == 3:
        immediate, source, destination = args
        value = number(immediate.removeprefix("$"))
        if not immediate.startswith("$") or not -(1 << 31) <= value < (1 << 31):
            raise ValueError("imulq requires a signed 32-bit immediate")
        return "mul", x86_register(destination), (x86_register(source), value)
    if len(args) != 2:
        raise ValueError(f"unsupported x86-64 instruction: {op}")
    source, dest = args
    destination = x86_register(dest)
    if op in shifts and source == "%cl":
        value = "rcx"
    elif source.startswith("$"):
        value = number(source[1:])
        if op not in {"movq", "movabsq", *shifts} and not -(1 << 31) <= value < (1 << 31):
            raise ValueError("instruction requires a signed 32-bit immediate")
        if op in shifts and not 0 <= value <= 255:
            raise ValueError("shift requires an 8-bit immediate")
    else:
        value = x86_register(source)
    if op in {"movq", "movabsq"}:
        return "mov", destination, (value,)
    if op == "xorq" and value == destination:
        return "mov", destination, (0,)
    if op in shifts:
        return shifts[op], destination, (destination, value)
    if op == "imulq":
        return "mul", destination, (destination, value)
    if op in {"addq", "subq", "andq", "orq", "xorq"}:
        return op[:-1], destination, (destination, value)
    raise ValueError(f"unsupported x86-64 instruction: {op}")


def arm_register(token):
    if token == "xzr" or re.fullmatch(r"x(?:[0-9]|1[0-7])", token):
        return token
    raise ValueError(f"unsupported AArch64 register: {token!r}")


def arm_instruction(op, args):
    operations = {"add": "add", "sub": "sub", "mul": "mul", "and": "and",
                  "orr": "or", "eor": "xor", "lsl": "shl", "lsr": "lshr", "asr": "ashr"}
    if op == "mov" and len(args) == 2:
        operation = op
    elif op in operations and len(args) == 3:
        operation = operations[op]
    else:
        raise ValueError(f"unsupported AArch64 instruction: {op}")
    destination, *sources = args
    operands = tuple(number(source[1:]) if source.startswith("#") else arm_register(source)
                     for source in sources)
    return operation, arm_register(destination), operands


def riscv_register(token):
    if token not in RISCV_REGS:
        raise ValueError(f"unsupported RV64 register: {token!r}")
    return RISCV_REGS[token]


def riscv_instruction(op, args):
    operations = {"add": "add", "sub": "sub", "mul": "mul", "and": "and",
                  "or": "or", "xor": "xor", "sll": "shl", "srl": "lshr",
                  "sra": "ashr", "slt": "slt", "sltu": "ult"}
    immediates = {"addi": "add", "andi": "and", "ori": "or", "xori": "xor",
                  "slli": "shl", "srli": "lshr", "srai": "ashr", "slti": "slt", "sltiu": "ult"}
    if op in {"li", "mv"} and len(args) == 2:
        dest, source = args
        return "mov", riscv_register(dest), (number(source) if op == "li" else riscv_register(source),)
    if len(args) == 3 and op in operations:
        dest, first, second = map(riscv_register, args)
        return operations[op], dest, (first, second)
    if len(args) == 3 and op in immediates:
        dest, source, immediate = args
        return immediates[op], riscv_register(dest), (riscv_register(source), number(immediate))
    raise ValueError(f"unsupported RV64 instruction: {op}")


# Only metadata that cannot alter a supported instruction or redirect a symbol.
BEFORE = (
    r"\.text",
    rf"\.p2align\s+[0-9]+",
    r'\.file\s+"[^"\\]*"',
    rf"\.(?:globl|global)\s+{IDENT}",
    rf"\.type\s+{IDENT}\s*,\s*[@%]function",
)
AFTER = r'\.section\s+"?\.note\.GNU-stack"?\s*,\s*""\s*,\s*[@%]progbits'
X86_METADATA = (r"\.att_syntax", r"\.prefalign\s+[0-9]+\s*,\s*\.Lfunc_end[0-9]+\s*,\s*nop")
RISCV_ATTRIBUTES = (r'\.attribute\s+4\s*,\s*16', r'\.attribute\s+5\s*,\s*"rv64[a-z0-9_]+"')


def native(source, arch, argc):
    if arch == "x86_64":
        lift, args, result, zero = x86_instruction, X86_ARGS, "rax", None
    elif arch == "aarch64":
        lift, args, result, zero = arm_instruction, tuple(f"x{i}" for i in range(8)), "x0", "xzr"
    else:
        lift, args, result, zero = riscv_instruction, tuple(f"reg{i}" for i in range(10, 18)), "reg10", "reg0"
    if not 0 <= argc <= len(args):
        raise ValueError(f"{arch} supports 0–{len(args)} arguments")

    name = end_label = None
    terminated = False
    instructions = []
    for index, raw in enumerate(source.splitlines(), 1):
        line = raw.partition("//" if arch == "aarch64" else "#")[0].strip()
        if not line:
            continue
        try:
            if not name:
                patterns = BEFORE + {"x86_64": X86_METADATA, "riscv64": RISCV_ATTRIBUTES}.get(arch, ())
                if any(re.fullmatch(pattern, line) for pattern in patterns):
                    continue
                if re.fullmatch(rf"{IDENT}:", line):
                    name = line[:-1]
                    continue
                raise ValueError("expected a function label or supported metadata")
            if terminated:
                if not end_label and re.fullmatch(r"\.Lfunc_end[0-9]+:", line):
                    end_label = line[:-1]
                    continue
                end = rf"(?:{re.escape(end_label)}|\.)" if end_label else r"\."
                if re.fullmatch(rf"\.size\s+{name}\s*,\s*{end}\s*-\s*{name}", line):
                    continue
                if re.fullmatch(AFTER, line):
                    continue
                raise ValueError("unexpected text after ret")
            op, operands = split_instruction(line)
            if op in ({"ret", "retq"} if arch == "x86_64" else {"ret"}) and not operands:
                instructions.append(Instruction(index, "ret", "", (result,)))
                terminated = True
                continue
            operation, dest, values = lift(op, operands)
            if dest == zero:
                continue
            values = tuple(0 if value == zero else value for value in values)
            instructions.append(Instruction(index, operation, dest, values))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    if name is None:
        raise ValueError("missing function label")
    return Function(name, args[:argc], instructions)


def llvm_ir(function):
    values = {name: f"%arg{i}" for i, name in enumerate(function.arguments)}
    params = ", ".join(f"i64 {value}" for value in values.values())
    lines = [f"define i64 @{function.name}({params}) {{", "entry:"]
    returned = False
    for index, instruction in enumerate(function.instructions):
        if returned:
            raise ValueError(f"line {instruction.line}: instruction after ret")
        try:
            operands = [str(value & MASK) if isinstance(value, int) else values[value]
                        for value in instruction.operands]
        except KeyError as error:
            raise ValueError(f"line {instruction.line}: read of undefined register {error.args[0]}") from error
        op = instruction.op
        target = f"%v{index}"
        if op == "ret":
            lines.append(f"  ret i64 {operands[0]}")
            returned = True
        elif op == "mov":
            values[instruction.destination] = operands[0]
        else:
            left, right = operands
            if op in SHIFTS:
                if right.startswith("%"):
                    lines.append(f"  %shift{index} = and i64 {right}, 63")
                    right = f"%shift{index}"
                else:
                    right = str(int(right) & 63)
            if op in {"slt", "ult"}:
                lines.append(f"  %cmp{index} = icmp {op} i64 {left}, {right}")
                lines.append(f"  {target} = zext i1 %cmp{index} to i64")
            else:
                lines.append(f"  {target} = {op} i64 {left}, {right}")
            values[instruction.destination] = target
    if not returned:
        raise ValueError("missing ret")
    return "\n".join([*lines, "}", ""])


def clang(tool, target, flags, source):
    command = [tool, "--no-default-config", f"--target={target}", *flags, "-o", "-", "-"]
    process = subprocess.run(command, input=source.encode(), capture_output=True)
    if process.returncode:
        raise ValueError(process.stderr.decode(errors="replace").strip() or "Clang failed")
    if process.stderr:
        sys.stderr.buffer.write(process.stderr)
    return process.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--from", dest="source", choices=("portable", *TRIPLES), default="portable")
    parser.add_argument("--args", type=int, help="number of integer ABI arguments of a native function")
    parser.add_argument("--target", help="target alias or target triple understood by Clang")
    parser.add_argument("--emit", choices=("asm", "obj", "ir"), default="asm")
    parser.add_argument("--clang", default="clang", help="Clang executable")
    parser.add_argument("-o", type=Path, help="output file (default: stdout)")
    options = parser.parse_args()
    if (options.source == "portable") != (options.args is None):
        parser.error("--args is required for native input and only applies to native input")
    if options.emit != "ir" and not options.target:
        parser.error("--target is required for assembly and object output")
    if options.emit == "ir" and options.target:
        parser.error("LLVM IR output is target independent")
    if options.o and options.o.resolve() == options.input.resolve():
        parser.error("input and output refer to the same path")
    try:
        source = options.input.read_text()
        if options.source == "portable":
            ir = llvm_ir(portable(source))
        else:
            ir = llvm_ir(native(source, options.source, options.args))
            # Check operand encodings and assembler expressions after lifting.
            clang(options.clang, TRIPLES[options.source], ["-c", "-x", "assembler", "-Wa,--fatal-warnings"], source)
        if options.emit == "ir":
            output = ir.encode()
        else:
            target = TRIPLES.get(options.target, options.target)
            mode = "-S" if options.emit == "asm" else "-c"
            output = clang(options.clang, target, [
                mode, "-x", "ir", "-O2", "-Wno-override-module", "-fno-addrsig", "-fno-ident",
            ], ir)
        if options.o:
            options.o.write_bytes(output)
        else:
            sys.stdout.buffer.write(output)
    except (OSError, ValueError) as error:
        parser.exit(1, f"asmx: {options.input}: {error}\n")


if __name__ == "__main__":
    main()
