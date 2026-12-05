#!/usr/bin/env python3
"""Lift a restricted native function or compile portable integer assembly."""

import argparse
from pathlib import Path
import re
import subprocess
import sys

from asmx_ir import (
    BINARY, IDENT, LABEL, LOADS, MASK, NARROW, STORES,
    Function, Instruction, llvm_ir, llvm_module,
)
from asmx_sleigh import ARMV7_TRIPLE, armv7

TRIPLES = {
    "x86_64": "x86_64-linux-gnu",
    "aarch64": "aarch64-linux-gnu",
    "riscv64": "riscv64-linux-gnu",
}
TARGETS = {**TRIPLES, "armv7": ARMV7_TRIPLE}
X86_ARGS = ("rdi", "rsi", "rdx", "rcx", "r8", "r9")
RISCV_REGS = {
    **{f"x{i}": f"reg{i}" for i in (0, 5, 6, 7, *range(10, 18), *range(28, 32))},
    "zero": "reg0",
    **{f"a{i}": f"reg{i + 10}" for i in range(8)},
    **{f"t{i}": f"reg{reg}" for i, reg in enumerate((5, 6, 7, 28, 29, 30, 31))},
}
INTEGER = r"[+-]?(?:0[xX][0-9A-Fa-f]+|[0-9]+)"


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
    return op, [operand.strip() for operand in re.split(r",(?![^()]*\))(?![^\[\]]*\])", tail[0])] if tail else []


def portable_function(declaration, lines):
    first, declaration = declaration
    match = re.fullmatch(rf"\.func\s+({IDENT})\s*\(([^()]*)\)", declaration)
    if not match:
        raise ValueError(f"line {first}: expected .func name(arguments)")
    name, parameters = match.groups()
    params = tuple(arg.strip() for arg in parameters.split(",")) if parameters.strip() else ()
    if not all(re.fullmatch(IDENT, arg) for arg in params) or len(set(params)) != len(params):
        raise ValueError(f"line {first}: invalid or duplicate parameter")

    instructions = []
    for index, line in lines:
        op, args = split_instruction(line)
        callee = None
        try:
            if re.fullmatch(rf"{LABEL}:", line):
                instructions.append(Instruction(index, "label", line[:-1]))
                continue
            if op == "jmp" and len(args) == 1 and re.fullmatch(LABEL, args[0]):
                instructions.append(Instruction(index, "jmp", args[0]))
                continue
            if op == "call" and len(args) >= 2 and all(re.fullmatch(IDENT, arg) for arg in args[:2]):
                destination, callee, *inputs = args
            elif op in {"br", "brz"} and len(args) == 2 and re.fullmatch(LABEL, args[1]):
                inputs, destination = args[:1], args[1]
            elif op in STORES and len(args) == 3:
                destination, inputs = "", args
            elif op == "ret" and len(args) == 1:
                destination, inputs = "", args
            elif ((op in {"mov", "mov32", "mov32s"} and len(args) == 2) or
                  (op in (BINARY | NARROW | LOADS) and len(args) == 3
                   and op not in {"mov32", "mov32s"})) and re.fullmatch(IDENT, args[0]):
                destination, *inputs = args
            else:
                raise ValueError(f"invalid instruction: {line}")
            operands = tuple(arg if re.fullmatch(IDENT, arg) else number(arg) for arg in inputs)
            instructions.append(Instruction(index, op, destination, operands, callee))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    return Function(name, params, instructions)


def portable(source):
    groups = []
    for index, raw in enumerate(source.splitlines(), 1):
        line = raw.partition("#")[0].strip()
        if not line:
            continue
        if line == ".func" or re.match(r"\.func\s", line):
            groups.append([])
        if not groups:
            raise ValueError(f"line {index}: expected a .func declaration")
        groups[-1].append((index, line))
    if not groups:
        raise ValueError("expected a .func declaration")
    return [portable_function(group[0], group[1:]) for group in groups]



def x86_register(token):
    if token.startswith("%") and token[1:] in (*X86_ARGS, "rax", "r10", "r11"):
        return token[1:]
    raise ValueError(f"unsupported x86-64 register: {token!r}")


X86_32 = {
    **{f"%e{name[1:]}": name for name in ("rax", "rdi", "rsi", "rdx", "rcx")},
    **{f"%{name}d": name for name in ("r8", "r9", "r10", "r11")},
}
X86_LOW = {
    "b": dict(zip(("%al", "%dil", "%sil", "%dl", "%cl", "%r8b", "%r9b", "%r10b", "%r11b"),
                  ("rax", "rdi", "rsi", "rdx", "rcx", "r8", "r9", "r10", "r11"))),
    "w": dict(zip(("%ax", "%di", "%si", "%dx", "%cx", "%r8w", "%r9w", "%r10w", "%r11w"),
                  ("rax", "rdi", "rsi", "rdx", "rcx", "r8", "r9", "r10", "r11"))),
}
X86_CC = {
    "e": "eq", "z": "eq", "ne": "ne", "nz": "ne", "l": "slt", "le": "sle",
    "g": "sgt", "ge": "sge", "b": "ult", "be": "ule", "a": "ugt", "ae": "uge",
}
ARM_CC = {
    "eq": "eq", "ne": "ne", "lt": "slt", "le": "sle", "gt": "sgt", "ge": "sge",
    "lo": "ult", "cc": "ult", "ls": "ule", "hi": "ugt", "hs": "uge", "cs": "uge",
}


def immediate(token, prefix):
    if not token.startswith(prefix):
        raise ValueError(f"expected {prefix} immediate, got {token!r}")
    return number(token[len(prefix):])


def x86_reg32(token):
    if token not in X86_32:
        raise ValueError(f"unsupported 32-bit x86 register: {token!r}")
    return X86_32[token]


def base_displacement(token, register):
    match = re.fullmatch(rf"({INTEGER})?\(([^(),]+)\)", token)
    if not match:
        raise ValueError(f"unsupported address: {token!r}")
    offset, base = match.groups()
    return register(base), number(offset) if offset else 0


def x86_instruction(op, args):
    shifts = {"shl": "shl", "sal": "shl", "shr": "lshr", "sar": "ashr"}
    unary_shifts = {root + suffix for root in shifts for suffix in ("q", "l")}
    if op in unary_shifts and len(args) == 1:
        args = ["$1", *args]
    width = 32 if op.endswith("l") else 64
    narrow = "32" if width == 32 else ""
    register = x86_reg32 if narrow else x86_register
    root = op[:-1]
    if op in {"imulq", "imull"} and len(args) == 3:
        literal, source, dest = args
        value = immediate(literal, "$")
        if not -(1 << 31) <= value < (1 << 31):
            raise ValueError("imul requires a signed 32-bit immediate")
        return "mul" + narrow, register(dest), (register(source), value)
    if len(args) != 2:
        raise ValueError(f"unsupported x86-64 instruction: {op}")
    source, dest = args
    loads = {"movzbl": "load8", "movzbq": "load8", "movzwl": "load16", "movzwq": "load16",
             "movsbq": "load8s", "movswq": "load16s", "movslq": "load32s",
             "movq": "load64", "movl": "load32"}
    if op in loads and "(" in source:
        return loads[op], register(dest), base_displacement(source, x86_register)
    if op in {"movq", "movl", "movb", "movw"} and "(" in dest:
        suffix = op[-1]
        width = {"b": 8, "w": 16, "l": 32, "q": 64}[suffix]
        if source.startswith("$"):
            value = immediate(source, "$")
        elif suffix in X86_LOW:
            if source not in X86_LOW[suffix]:
                raise ValueError(f"unsupported {width}-bit x86 register: {source!r}")
            value = X86_LOW[suffix][source]
        else:
            value = register(source)
        if width == 64 and isinstance(value, int) and not -(1 << 31) <= value < (1 << 31):
            raise ValueError("movq to memory requires a signed 32-bit immediate")
        return f"store{width}", "", (*base_displacement(dest, x86_register), value)
    destination = register(dest)
    if root in shifts and source == "%cl":
        value = "rcx"
    elif source.startswith("$"):
        value = immediate(source, "$")
        if width == 64 and op not in {"movq", "movabsq", *unary_shifts} and not -(1 << 31) <= value < (1 << 31):
            raise ValueError("instruction requires a signed 32-bit immediate")
        if root in shifts and not 0 <= value <= 255:
            raise ValueError("shift requires an 8-bit immediate")
    else:
        value = register(source)
    if op in {"movq", "movabsq", "movl"}:
        return "mov" + narrow, destination, (value,)
    if root == "xor" and value == destination:
        return "mov" + narrow, destination, (0,)
    if root in shifts:
        return shifts[root] + narrow, destination, (destination, value)
    if root == "imul":
        return "mul" + narrow, destination, (destination, value)
    if root in {"add", "sub", "and", "or", "xor"}:
        return root + narrow, destination, (destination, value)
    raise ValueError(f"unsupported x86-64 instruction: {op}")


def arm_register(token):
    if token in {"xzr", "wzr"} or re.fullmatch(r"[xw](?:[0-9]|1[0-7])", token):
        return "x" + token[1:]
    raise ValueError(f"unsupported AArch64 register: {token!r}")


def arm_operand(token):
    return immediate(token, "#") if token.startswith("#") else arm_register(token)


def arm_address(token):
    match = re.fullmatch(rf"\[(x[0-9]+)(?:\s*,\s*#({INTEGER}))?\]", token)
    if not match:
        raise ValueError(f"unsupported AArch64 address: {token!r}")
    base, offset = match.groups()
    return arm_register(base), number(offset) if offset else 0


def arm_instruction(op, args):
    operations = {"add": "add", "sub": "sub", "mul": "mul", "and": "and",
                  "orr": "or", "eor": "xor", "lsl": "shl", "lsr": "lshr", "asr": "ashr"}
    if len(args) == 2:
        dest, source = args
        register = arm_register(dest)
        width = 32 if dest.startswith("w") else 64
        loads = {"ldr": f"load{width}", "ldur": f"load{width}", "ldrb": "load8",
                 "ldurb": "load8", "ldrh": "load16", "ldurh": "load16", "ldrsw": "load32s"}
        stores = {"str": f"store{width}", "stur": f"store{width}", "strb": "store8",
                  "sturb": "store8", "strh": "store16", "sturh": "store16"}
        if op in loads:
            return loads[op], register, arm_address(source)
        if op in stores:
            return stores[op], "", (*arm_address(source), register)
        if op == "mov":
            return ("mov32" if width == 32 else "mov"), register, (arm_operand(source),)
    if op in operations and len(args) == 3:
        dest, *sources = args
        operation = operations[op] + ("32" if dest.startswith("w") else "")
        return operation, arm_register(dest), tuple(map(arm_operand, sources))
    raise ValueError(f"unsupported AArch64 instruction: {op}")


def riscv_register(token):
    if token not in RISCV_REGS:
        raise ValueError(f"unsupported RV64 register: {token!r}")
    return RISCV_REGS[token]


def riscv_instruction(op, args):
    operations = {"add": "add", "sub": "sub", "mul": "mul", "and": "and",
                  "or": "or", "xor": "xor", "sll": "shl", "srl": "lshr",
                  "sra": "ashr", "slt": "slt", "sltu": "ult", "addw": "add32s",
                  "subw": "sub32s", "mulw": "mul32s", "sllw": "shl32s",
                  "srlw": "lshr32s", "sraw": "ashr32s"}
    immediates = {"addi": "add", "andi": "and", "ori": "or", "xori": "xor",
                  "slli": "shl", "srli": "lshr", "srai": "ashr", "slti": "slt", "sltiu": "ult",
                  "addiw": "add32s", "slliw": "shl32s", "srliw": "lshr32s", "sraiw": "ashr32s"}
    if len(args) == 2:
        dest, source = args
        register = riscv_register(dest)
        loads = {"ld": "load64", "lw": "load32s", "lwu": "load32", "lh": "load16s",
                 "lhu": "load16", "lb": "load8s", "lbu": "load8"}
        stores = {"sd": "store64", "sw": "store32", "sh": "store16", "sb": "store8"}
        if op in loads:
            return loads[op], register, base_displacement(source, riscv_register)
        if op in stores:
            return stores[op], "", (*base_displacement(source, riscv_register), register)
        if op in {"li", "mv", "sext.w"}:
            operation = "mov32s" if op == "sext.w" else "mov"
            operand = number(source) if op == "li" else riscv_register(source)
            return operation, register, (operand,)
    if len(args) == 3 and op in operations:
        dest, first, second = map(riscv_register, args)
        return operations[op], dest, (first, second)
    if len(args) == 3 and op in immediates:
        dest, source, literal = args
        return immediates[op], riscv_register(dest), (riscv_register(source), number(literal))
    raise ValueError(f"unsupported RV64 instruction: {op}")


def branch(arch, op, args, index):
    unconditional = {"x86_64": "jmp", "aarch64": "b", "riscv64": "j"}
    if op == unconditional[arch] and len(args) == 1 and re.fullmatch(LABEL, args[0]):
        return [Instruction(index, "jmp", args[0])]
    if not args or not re.fullmatch(LABEL, args[-1]):
        return []
    target = args[-1]
    compare = None
    if arch == "x86_64" and len(args) == 1 and op.startswith("j"):
        compare = X86_CC.get(op[1:])
        operands = ("flags_left", "flags_right")
    elif arch == "aarch64" and len(args) == 1 and op.startswith("b."):
        compare = ARM_CC.get(op[2:])
        operands = ("flags_left", "flags_right")
    elif arch == "aarch64" and len(args) == 2 and op in {"cbz", "cbnz"}:
        operand = arm_register(args[0])
        if args[0].startswith("w"):
            temp = Instruction(index, "mov32", "branch_value", (operand,))
            operand = "branch_value"
        else:
            temp = None
        jump = Instruction(index, "brz" if op == "cbz" else "br", target, (operand,))
        return [temp, jump] if temp else [jump]
    elif arch == "riscv64" and len(args) == 2 and op in {"beqz", "bnez"}:
        return [Instruction(index, "brz" if op == "beqz" else "br",
                            target, (riscv_register(args[0]),))]
    elif arch == "riscv64" and len(args) == 3:
        compare = {"beq": "eq", "bne": "ne", "blt": "slt", "bge": "sge",
                   "bltu": "ult", "bgeu": "uge", "bgt": "sgt", "ble": "sle",
                   "bgtu": "ugt", "bleu": "ule"}.get(op)
        if compare:
            operands = tuple(map(riscv_register, args[:2]))
    if compare:
        return [Instruction(index, compare, "branch_value", operands),
                Instruction(index, "br", target, ("branch_value",))]
    return []


def compare_flags(arch, op, args, index):
    # Full-width compare flags can be represented by snapshots of the operands.
    # 32-bit compare first sign-extends the values for signed conditions.
    if len(args) != 2:
        return []
    if arch == "x86_64" and op in {"cmpq", "cmpl", "testq", "testl"}:
        narrow = op.endswith("l")
        register = x86_reg32 if narrow else x86_register
        source, dest = args
        left = register(dest)
        right = immediate(source, "$") if source.startswith("$") else register(source)
        if not narrow and isinstance(right, int) and not -(1 << 31) <= right < (1 << 31):
            raise ValueError("compare requires a signed 32-bit immediate")
    elif arch == "aarch64" and op == "cmp":
        narrow = args[0].startswith("w")
        left, right = map(arm_operand, args)
    else:
        return []
    copy = "mov32s" if narrow else "mov"
    if op.startswith("test"):
        if narrow:
            return [Instruction(index, "and32s", "flags_left", (left, right)),
                    Instruction(index, "mov", "flags_right", (0,))]
        return [Instruction(index, "and", "flags_left", (left, right)),
                Instruction(index, "mov", "flags_right", (0,))]
    return [Instruction(index, copy, "flags_left", (left,)),
            Instruction(index, copy, "flags_right", (right,))]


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
    instructions = []
    after_size = False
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
            if re.fullmatch(AFTER, line):
                after_size = True
                continue
            if after_size:
                raise ValueError("unexpected text after function end")
            if re.fullmatch(r"\.Lfunc_end[0-9]+:", line):
                end_label = line[:-1]
            end = rf"(?:{re.escape(end_label)}|\.)" if end_label else r"\."
            if re.fullmatch(rf"\.size\s+{name}\s*,\s*{end}\s*-\s*{name}", line):
                after_size = True
                continue
            if re.fullmatch(rf"{LABEL}:", line):
                instructions.append(Instruction(index, "label", line[:-1]))
                continue

            op, operands = split_instruction(line)
            if op in ({"ret", "retq"} if arch == "x86_64" else {"ret"}) and not operands:
                instructions.append(Instruction(index, "ret", "", (result,)))
                continue
            lifted = branch(arch, op, operands, index) or compare_flags(arch, op, operands, index)
            if not lifted:
                operation, dest, values = lift(op, operands)
                if dest == zero:
                    if operation in LOADS:
                        raise ValueError("load into the zero register is unsupported")
                    continue
                lifted = [Instruction(index, operation, dest, values)]
                if arch == "x86_64" and not op.startswith("mov"):
                    lifted.extend([Instruction(index, "undef", "flags_left"),
                                   Instruction(index, "undef", "flags_right")])
            for inst in lifted:
                values = tuple(0 if value == zero else value for value in inst.operands)
                instructions.append(Instruction(inst.line, inst.op, inst.destination, values))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    if name is None:
        raise ValueError("missing function label")
    return Function(name, args[:argc], instructions)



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
    parser.add_argument("--from", dest="source", choices=("portable", *TARGETS), default="portable")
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
            ir = llvm_module(portable(source))
        elif options.source == "armv7":
            ir = llvm_ir(armv7(source, options.args, options.clang))
        else:
            ir = llvm_ir(native(source, options.source, options.args))
            # Check operand encodings and assembler expressions after lifting.
            clang(options.clang, TRIPLES[options.source], ["-c", "-x", "assembler", "-Wa,--fatal-warnings"], source)
        if options.emit == "ir":
            output = ir.encode()
        else:
            target = TARGETS.get(options.target, options.target)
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
