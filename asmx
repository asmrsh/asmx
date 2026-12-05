#!/usr/bin/env python3
"""Lift native assembly or compile portable integer assembly."""

import argparse
from dataclasses import replace
from pathlib import Path
import re
import subprocess
import sys

from asmx_data import clean_line, portable_data, render_data, text_source
from asmx_frame import CALLEE_SAVED, FRAME_ANCHOR, LINK, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST
from asmx_ir import (
    BINARY, IDENT, LABEL, LOADS, MASK, NARROW, STORES,
    Function, Instruction, llvm_ir, llvm_module,
)
from asmx_os import LITERALS as OS_LITERALS, PARAMETERS as OS_PARAMETERS, bind_os, ir_declarations
from asmx_os import symbol as os_symbol
from asmx_reloc import arm_relocation, reference, rv_relocation, x86_relocation
from asmx_sleigh import ARMV7_TRIPLE, armv7

TRIPLES = {
    "x86_64": "x86_64-linux-gnu",
    "aarch64": "aarch64-linux-gnu",
    "riscv64": "riscv64-linux-gnu",
}
TARGETS = {**TRIPLES, "armv7": ARMV7_TRIPLE}
X86_ARGS = ("rdi", "rsi", "rdx", "rcx", "r8", "r9")
RISCV_REGS = {
    **{f"x{i}": f"reg{i}" for i in (0, *range(5, 32))},
    "zero": "reg0", "fp": "reg8",
    **{f"s{i}": f"reg{reg}" for i, reg in enumerate((8, 9, *range(18, 28)))},
    **{f"a{i}": f"reg{i + 10}" for i in range(8)},
    **{f"t{i}": f"reg{reg}" for i, reg in enumerate((5, 6, 7, 28, 29, 30, 31))},
}
NATIVE_ABI = {
    "x86_64": (X86_ARGS, "rax", None, (*X86_ARGS, "rax", "r10", "r11")),
    "aarch64": (tuple(f"x{i}" for i in range(8)), "x0", "xzr", tuple(f"x{i}" for i in range(18))),
    "riscv64": (tuple(f"reg{i}" for i in range(10, 18)), "reg10", "reg0",
                tuple(sorted(set(RISCV_REGS.values()) - {"reg0"} - CALLEE_SAVED["riscv64"]))),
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


def portable_signature(index, line, directive):
    match = re.fullmatch(rf"\.{directive}\s+({IDENT})\s*\(([^()]*)\)", line)
    if not match:
        raise ValueError(f"line {index}: expected .{directive} name(arguments)")
    name, parameters = match.groups()
    params = tuple(arg.strip() for arg in parameters.split(",")) if parameters.strip() else ()
    if not all(re.fullmatch(IDENT, arg) for arg in params) or len(set(params)) != len(params):
        raise ValueError(f"line {index}: invalid or duplicate parameter")
    return name, params


def portable_function(declaration, lines):
    name, params = portable_signature(*declaration, "func")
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
            if op == "addr" and len(args) == 2 and re.fullmatch(IDENT, args[0]):
                ref = reference(args[1])
                if not re.fullmatch(IDENT, ref.symbol):
                    raise ValueError("addr requires a declared module symbol")
                instructions.append(Instruction(index, "data_addr", args[0], reference=ref))
                continue
            if op == "call" and len(args) >= 2 and all(re.fullmatch(IDENT, arg) for arg in args[:2]):
                destination, callee, *inputs = args
            elif op in {"br", "brz"} and len(args) == 2 and re.fullmatch(LABEL, args[1]):
                inputs, destination = args[:1], args[1]
            elif op == "os_exit" and len(args) == len(OS_PARAMETERS[op]):
                destination, inputs = "", args
            elif (op in OS_PARAMETERS and op != "os_exit"
                  and len(args) == 1 + len(OS_PARAMETERS[op]) and re.fullmatch(IDENT, args[0])):
                destination, *inputs = args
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
            if op in OS_PARAMETERS:
                inputs = [OS_LITERALS.get(parameter, {}).get(arg, arg)
                          for parameter, arg in zip(OS_PARAMETERS[op], inputs)]
            operands = tuple(arg if re.fullmatch(IDENT, arg) else number(arg) for arg in inputs)
            instructions.append(Instruction(index, op, destination, operands, callee))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    return Function(name, params, instructions)


def portable(source):
    groups = []
    externals = {}
    data = {}
    for index, raw in enumerate(source.splitlines(), 1):
        line = clean_line(raw, "x86_64")
        if not line:
            continue
        if re.match(r"\.extern(?:\s|$)", line):
            if groups:
                raise ValueError(f"line {index}: .extern declarations must precede functions")
            name, params = portable_signature(index, line, "extern")
            if name in externals:
                raise ValueError(f"line {index}: duplicate external {name}")
            externals[name] = len(params)
            continue
        if re.match(r"\.(?:data|const|zero)(?:\s|$)", line):
            if groups:
                raise ValueError(f"line {index}: data declarations must precede functions")
            try:
                name, declaration = portable_data(line, number)
                if name in data:
                    raise ValueError(f"duplicate data symbol {name}")
                data[name] = declaration
            except ValueError as error:
                raise ValueError(f"line {index}: {error}") from error
            continue
        if line == ".func" or re.match(r"\.func\s", line):
            groups.append([])
        if not groups:
            raise ValueError(f"line {index}: expected a .func declaration")
        groups[-1].append((index, line))
    if not groups:
        raise ValueError("expected a .func declaration")
    return [portable_function(group[0], group[1:]) for group in groups], externals, data



def x86_register(token):
    if token.startswith("%") and token[1:] in (*NATIVE_ABI["x86_64"][3], *CALLEE_SAVED["x86_64"]):
        return token[1:]
    raise ValueError(f"unsupported x86-64 register: {token!r}")


X86_32 = {
    **{f"%e{name[1:]}": name for name in ("rax", "rdi", "rsi", "rdx", "rcx", "rbx", "rbp")},
    **{f"%{name}d": name for name in tuple(f"r{i}" for i in range(8, 16))},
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


def x86_address(token):
    return base_displacement(token, lambda reg: "sp" if reg == "%rsp" else x86_register(reg))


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
        return loads[op], register(dest), x86_address(source)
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
        return f"store{width}", "", (*x86_address(dest), value)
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
    if token in {"xzr", "wzr"} or re.fullmatch(r"[xw](?:[0-9]|1[0-7]|19|2[0-9])", token):
        return "x" + token[1:]
    raise ValueError(f"unsupported AArch64 register: {token!r}")


def arm_operand(token):
    return immediate(token, "#") if token.startswith("#") else arm_register(token)


def arm_address(token):
    match = re.fullmatch(rf"\[(x[0-9]+|sp)(?:\s*,\s*#({INTEGER}))?\]", token)
    if not match:
        raise ValueError(f"unsupported AArch64 address: {token!r}")
    base, offset = match.groups()
    return (base if base == "sp" else arm_register(base)), number(offset) if offset else 0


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


def riscv_address(token):
    return base_displacement(token, lambda reg: "sp" if reg in {"sp", "x2"} else riscv_register(reg))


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
            return loads[op], register, riscv_address(source)
        if op in stores:
            return stores[op], "", (*riscv_address(source), register)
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
UNWIND = (
    r"\.cfi_(?:startproc|endproc|remember_state|restore_state)",
    r"\.cfi_(?:def_cfa|def_cfa_offset|def_cfa_register|adjust_cfa_offset|offset|restore)\s+[%A-Za-z0-9_, +\-]+",
)
TRAILER = (r"\.addrsig", rf"\.addrsig_sym\s+{IDENT}", r'\.ident\s+"[^"\\]*"')
AFTER = r'\.section\s+"?\.note\.GNU-stack"?\s*,\s*""\s*,\s*[@%]progbits'
X86_METADATA = (r"\.att_syntax", r"\.prefalign\s+[0-9]+\s*,\s*\.Lfunc_end[0-9]+\s*,\s*nop")
RISCV_ATTRIBUTES = (r'\.attribute\s+4\s*,\s*16', r'\.attribute\s+5\s*,\s*"rv64[a-z0-9_]+"')


def clobber_flags(index):
    return [Instruction(index, "undef", name) for name in ("flags_left", "flags_right")]


def frame_access(arch, index, operation, register, offset):
    if register in CALLEE_SAVED[arch] | {LINK} and operation in {"load64", "store64"}:
        preserve = SAVE_REGISTER if operation == "store64" else RESTORE_REGISTER
        return Instruction(index, preserve, register, (offset,))
    if operation in STORES:
        return Instruction(index, f"frame_{operation}", "", (offset, register))
    if register == NATIVE_ABI[arch][2]:
        raise ValueError("load into the zero register is unsupported")
    return Instruction(index, f"frame_{operation}", register, (offset,))


def arm_stack_pair(op, args, index):
    if op not in {"stp", "ldp"} or len(args) not in {3, 4}:
        return []
    first, second, address, *tail = args
    if not all(reg.startswith("x") or reg == "lr" for reg in (first, second)):
        raise ValueError("only 64-bit AArch64 stack register pairs are supported")
    first, second = tuple(LINK if reg in {"x30", "lr"} else arm_register(reg) for reg in (first, second))
    if op == "ldp" and first == second:
        raise ValueError("AArch64 pair load requires distinct registers")
    preindex = address.endswith("!")
    base, displacement = arm_address(address.removesuffix("!"))
    if base != "sp" or (preindex and tail):
        raise ValueError("AArch64 pair access requires a private stack address")
    instructions = []
    if preindex:
        instructions.append(Instruction(index, STACK_ADJUST, "", (-displacement,)))
        displacement = 0
    operation = "load64" if op == "ldp" else "store64"
    instructions.extend((frame_access("aarch64", index, operation, first, displacement),
                         frame_access("aarch64", index, operation, second, displacement + 8)))
    if tail:
        instructions.append(Instruction(index, STACK_ADJUST, "", (-immediate(tail[0], "#"),)))
    return instructions


def x86_memory_arithmetic(op, args, line):
    if len(args) != 2 or op[:-1] not in {"add", "sub", "and", "or", "xor", "imul"}:
        return []
    if op[-1] not in "ql" or "(" not in args[0]:
        return []
    base, displacement = x86_address(args[0])
    width = 32 if op.endswith("l") else 64
    dest = (x86_reg32 if width == 32 else x86_register)(args[1])
    root = "mul" if op[:-1] == "imul" else op[:-1]
    operation = root + ("32" if width == 32 else "")
    register = "memory_value"
    load = (frame_access("x86_64", line, f"load{width}", register, displacement) if base == "sp"
            else Instruction(line, f"load{width}", register, (base, displacement)))
    return [load, Instruction(line, operation, dest, (dest, register)), *clobber_flags(line)]


def stack_instruction(arch, op, args, index):
    if arch == "x86_64":
        if len(args) == 2 and op in {"addq", "subq"} and args[1] == "%rsp":
            value = immediate(args[0], "$")
            if not -(1 << 31) <= value < (1 << 31):
                raise ValueError("stack adjustment requires a signed 32-bit immediate")
            depth = value if op == "subq" else -value
            return [Instruction(index, STACK_ADJUST, "", (depth,)), *clobber_flags(index)]
        if len(args) == 1 and op in {"push", "pushq", "pop", "popq"}:
            register = x86_register(args[0])
            if op.startswith("push"):
                return [Instruction(index, STACK_ADJUST, "", (8,)),
                        frame_access(arch, index, "store64", register, 0)]
            return [frame_access(arch, index, "load64", register, 0),
                    Instruction(index, STACK_ADJUST, "", (-8,))]
        if op == "movq" and args == ["%rsp", "%rbp"]:
            return [Instruction(index, FRAME_ANCHOR, "rbp")]
    elif arch == "aarch64":
        if len(args) == 3 and op in {"add", "sub"} and args[:2] == ["sp", "sp"]:
            value = immediate(args[2], "#")
            return [Instruction(index, STACK_ADJUST, "", (value if op == "sub" else -value,))]
        if len(args) == 2 and op in {"str", "ldr", "stur", "ldur"} and args[0] in {"x30", "lr"}:
            base, offset = arm_address(args[1])
            if base != "sp":
                raise ValueError("AArch64 link register requires a private stack slot")
            operation = "store64" if op.startswith("st") else "load64"
            return [frame_access(arch, index, operation, LINK, offset)]
        if op == "mov" and args == ["x29", "sp"]:
            return [Instruction(index, FRAME_ANCHOR, "x29")]
        return arm_stack_pair(op, args, index)
    elif arch == "riscv64":
        if len(args) == 3 and op == "addi" and all(arg in {"sp", "x2"} for arg in args[:2]):
            return [Instruction(index, STACK_ADJUST, "", (-number(args[2]),))]
        if len(args) == 2 and op in {"sd", "ld"} and args[0] in {"ra", "x1"}:
            base, offset = riscv_address(args[1])
            if base != "sp":
                raise ValueError("RV64 link register requires a private stack slot")
            return [frame_access(arch, index, "store64" if op == "sd" else "load64", LINK, offset)]
    return []


def indirect_target(arch, op, operands, index):
    if arch == "x86_64" and op in {"call", "callq", "jmp", "jmpq"}:
        if len(operands) == 1 and operands[0].startswith("*"):
            operand = operands[0][1:]
            tail = op.startswith("jmp")
            if "(" in operand:
                base, displacement = x86_address(operand)
                target = "indirect_target"
                load = (frame_access(arch, index, "load64", target, displacement) if base == "sp"
                        else Instruction(index, "load64", target, (base, displacement)))
                return target, tail, [load]
            return x86_register(operand), tail, []
    elif arch == "aarch64" and op in {"blr", "br"} and len(operands) == 1:
        register = arm_register(operands[0])
        if not operands[0].startswith("x") or register == "xzr":
            raise ValueError("AArch64 indirect calls require a 64-bit function pointer register")
        return register, op == "br", []
    elif arch == "riscv64":
        if op in {"jalr", "jr"} and len(operands) == 1:
            return riscv_register(operands[0]), op == "jr", []
        if op == "jalr" and len(operands) in {2, 3}:
            link, target, *tail = operands
            if link not in {"ra", "x1", "zero", "x0"}:
                raise ValueError("RV64 indirect calls support only the ABI link register or zero")
            if tail:
                register, offset = riscv_register(target), number(tail[0])
            elif "(" in target:
                register, offset = base_displacement(target, riscv_register)
            else:
                register, offset = riscv_register(target), 0
            if offset:
                raise ValueError("RV64 indirect calls require an unadjusted function pointer")
            return register, link in {"zero", "x0"}, []
    return None


def native_call(arch, op, operands, index, signatures, caller, indirect):
    args, result, _, volatile = NATIVE_ABI[arch]
    pointer = indirect_target(arch, op, operands, index)
    preparation = []
    if pointer is not None:
        if index not in indirect:
            raise ValueError(f"indirect call requires --indirect {index}=COUNT")
        register, tail, preparation = pointer
        if register == NATIVE_ABI[arch][2]:
            raise ValueError("indirect calls require a function pointer register")
        inputs = (register, *args[:indirect.pop(index)])
        if tail:
            return [*preparation, Instruction(index, "tailcall_indirect", "", inputs)]
        invoke = Instruction(index, "call_indirect", result, inputs)
    else:
        call = (arch == "x86_64" and op in {"call", "callq"} or
                arch == "aarch64" and op == "bl" or
                arch == "riscv64" and op in {"call", "jal"})
        jump = (arch == "x86_64" and op in {"jmp", "jmpq"} or
                arch == "aarch64" and op == "b" or
                arch == "riscv64" and op == "j")
        if arch == "riscv64" and op == "jal" and len(operands) == 2 and operands[0] in {"ra", "x1"}:
            operands = operands[1:]
        callee = re.sub(r"@(?:PLT|plt)$", "", operands[0]) if len(operands) == 1 else None
        tail = (arch == "riscv64" and op == "tail" or
                jump and callee in signatures and callee != caller)
        if not call and not tail:
            return []
        if callee not in signatures:
            raise ValueError("direct call requires a named function with an input signature")
        inputs = args[:signatures[callee]]
        if tail:
            return [Instruction(index, "tailcall", "", inputs, callee)]
        invoke = Instruction(index, "call", result, inputs, callee)
    return [*preparation, invoke, *(Instruction(index, "undef", name) for name in volatile if name != result),
            *clobber_flags(index)]


def native(source, arch, argc, signatures, externals, indirect):
    lift = {"x86_64": x86_instruction, "aarch64": arm_instruction, "riscv64": riscv_instruction}[arch]
    args, result, zero, _ = NATIVE_ABI[arch]
    signatures = signatures.copy()
    indirect = indirect.copy()
    if signatures.keys() & externals.keys():
        raise ValueError("a native function cannot have both --signature and --extern")
    provided_counts = [argc] if argc is not None else list(signatures.values())
    if any(not 0 <= count <= len(args) for count in
           (*provided_counts, *externals.values(), *indirect.values())):
        raise ValueError(f"{arch} supports 0–{len(args)} arguments")

    functions = {}
    name = end_label = None
    instructions = None
    after_size = after_note = False
    labels = []
    metadata = BEFORE + (rf"\.extern\s+{IDENT}",) + {
        "x86_64": X86_METADATA, "riscv64": RISCV_ATTRIBUTES,
    }.get(arch, ())
    for index, raw in enumerate(source.splitlines(), 1):
        line = raw.strip()
        if not line:
            continue
        try:
            if any(re.fullmatch(pattern, line) for pattern in TRAILER):
                continue
            if after_note:
                raise ValueError("unexpected text after assembly metadata")
            if re.fullmatch(AFTER, line) and name:
                after_note = True
                continue
            if any(re.fullmatch(pattern, line) for pattern in metadata + UNWIND):
                if line.startswith((".align", ".p2align", ".prefalign", ".text")):
                    labels.clear()
                continue
            label = re.fullmatch(rf"({LABEL}):", line)
            if label:
                symbol = label[1]
                if name is None and argc is not None and re.fullmatch(IDENT, symbol):
                    signatures[symbol] = argc
                if symbol in externals:
                    raise ValueError(f"external function {symbol} also has a definition")
                if symbol in signatures:
                    if symbol in functions:
                        raise ValueError(f"duplicate function {symbol}")
                    name, end_label, after_size = symbol, None, False
                    labels = [symbol]
                    instructions = []
                    functions[symbol] = Function(symbol, args[:signatures[symbol]], instructions, arch)
                    continue
                if name and not after_size:
                    if re.fullmatch(r"\.Lfunc_end[0-9]+", symbol):
                        end_label = symbol
                    instructions.append(Instruction(index, "label", symbol))
                    labels.append(symbol)
                    continue
                raise ValueError(f"no input signature for function {symbol}")
            if not name:
                raise ValueError("expected a function label or supported metadata")
            end = rf"(?:{re.escape(end_label)}|\.)" if end_label else r"\."
            if re.fullmatch(rf"\.size\s+{name}\s*,\s*{end}\s*-\s*{name}", line):
                after_size = True
                continue
            if after_size:
                raise ValueError("unexpected text after function end")

            op, operands = split_instruction(line)
            if op in ({"ret", "retq"} if arch == "x86_64" else {"ret"}) and not operands:
                instructions.append(Instruction(index, "ret", "", (result,)))
                labels.clear()
                continue
            if arch == "x86_64":
                relocated = (x86_relocation(op, operands, index, x86_register, x86_reg32, immediate)
                             or x86_memory_arithmetic(op, operands, index))
            elif arch == "aarch64":
                relocated = arm_relocation(op, operands, index, arm_register)
            else:
                relocated = rv_relocation(op, operands, index, riscv_register, labels)
            labels.clear()
            lifted = (relocated or native_call(arch, op, operands, index, signatures | externals, name, indirect)
                      or stack_instruction(arch, op, operands, index)
                      or branch(arch, op, operands, index)
                      or compare_flags(arch, op, operands, index))
            if not lifted:
                operation, dest, values = lift(op, operands)
                if dest == zero:
                    if operation in LOADS:
                        raise ValueError("load into the zero register is unsupported")
                    continue
                if operation in LOADS | STORES and values[0] == "sp":
                    register = dest if operation in LOADS else values[2]
                    lifted = [frame_access(arch, index, operation, register, values[1])]
                else:
                    lifted = [Instruction(index, operation, dest, values)]
                if arch == "x86_64" and not op.startswith("mov"):
                    lifted.extend(clobber_flags(index))
            for inst in lifted:
                values = tuple(0 if value == zero else value for value in inst.operands)
                instructions.append(replace(inst, operands=values))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    if not functions:
        raise ValueError("missing function label")
    missing = signatures.keys() - functions.keys()
    if missing:
        raise ValueError(f"signatures without function definitions: {', '.join(sorted(missing))}")
    if indirect:
        locations = ", ".join(map(str, sorted(indirect)))
        raise ValueError(f"--indirect does not match an indirect call at line(s) {locations}")
    return list(functions.values())


def indirect_signature(value):
    match = re.fullmatch(r"([1-9][0-9]*)=([0-9]+)", value)
    if not match:
        raise argparse.ArgumentTypeError("expected LINE=COUNT")
    return int(match[1]), int(match[2])


def native_signature(value):
    match = re.fullmatch(rf"({IDENT})=([0-9]+)", value)
    if not match:
        raise argparse.ArgumentTypeError("expected NAME=COUNT")
    return match[1], int(match[2])



def clang(tool, target, flags, source):
    command = [tool, "--no-default-config", f"--target={target}", *flags, "-o", "-", "-"]
    process = subprocess.run(command, input=source.encode(), capture_output=True)
    if process.returncode:
        raise ValueError(process.stderr.decode(errors="replace").strip() or "Clang failed")
    if process.stderr:
        sys.stderr.buffer.write(process.stderr)
    return process.stdout


def portable_ir(source, target, tool, os_runtime):
    functions, externals, data = portable(source)
    ir = llvm_module(functions, externals, data.values(), data.keys())
    operations = {}
    for function in functions:
        for instruction in function.instructions:
            if instruction.op in OS_PARAMETERS:
                operations.setdefault(instruction.op, instruction.line)
    if not operations:
        return ir

    names = externals.keys() | data.keys() | {function.name for function in functions}
    if conflicts := names & {os_symbol(operation) for operation in operations}:
        raise ValueError(f"function {min(conflicts)} conflicts with the portable OS ABI")
    if target is None or os_runtime == "external":
        runtime = ir_declarations(operations)
    else:
        macros = clang(tool, target, ["-dM", "-E", "-x", "c"], "").decode()
        runtime = bind_os(operations, names, target, macros)
    return ir + "\n" + runtime + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--from", dest="source", choices=("portable", *TARGETS), default="portable")
    signature = parser.add_mutually_exclusive_group()
    signature.add_argument("--args", type=int, help="number of integer ABI arguments for a single native function")
    signature.add_argument("--signature", action="append", type=native_signature, metavar="NAME=COUNT",
                           help="repeat for each function in a native assembly module")
    parser.add_argument("--extern", action="append", type=native_signature, metavar="NAME=COUNT",
                        help="declare a native call to a function supplied by the linker")
    parser.add_argument("--extern-data", action="append", metavar="NAME",
                        help="declare a data symbol supplied by the target linker")
    parser.add_argument("--indirect", action="append", type=indirect_signature, metavar="LINE=COUNT",
                        help="declare the argument count of an indirect call or tail call")
    parser.add_argument("--target", help="target alias or target triple understood by Clang")
    parser.add_argument("--emit", choices=("asm", "obj", "ir"), default="asm")
    parser.add_argument("--os-runtime", choices=("system", "external"), default="system",
                        help="bind OS instructions to the system ABI or to caller-supplied asmx_os_* symbols")
    parser.add_argument("--clang", default="clang", help="Clang executable")
    parser.add_argument("-o", type=Path, help="output file (default: stdout)")
    options = parser.parse_args()
    has_signature = options.args is not None or options.signature is not None
    if (options.source != "portable") != has_signature:
        parser.error("use --args or --signature for native input")
    signatures = dict(options.signature or [])
    if options.signature and len(signatures) != len(options.signature):
        parser.error("duplicate --signature")
    externals = dict(options.extern or [])
    external_data = set(options.extern_data or [])
    indirect = dict(options.indirect or [])
    if any(not re.fullmatch(IDENT, name) for name in external_data):
        parser.error("--extern-data requires an identifier")
    if len(external_data) != len(options.extern_data or []) or external_data & externals.keys():
        parser.error("duplicate --extern-data or conflicting --extern")
    if len(externals) != len(options.extern or []) or len(indirect) != len(options.indirect or []):
        parser.error("duplicate --extern or --indirect")
    if (externals or external_data or indirect) and options.source not in TRIPLES:
        parser.error("--extern, --extern-data and --indirect require x86_64, aarch64 or riscv64 input")
    if options.source == "armv7" and options.args is None:
        parser.error("ARMv7 input requires --args")
    if options.emit != "ir" and not options.target:
        parser.error("--target is required for assembly and object output")
    if options.o and options.o.resolve() == options.input.resolve():
        parser.error("input and output refer to the same path")
    try:
        source = options.input.read_text()
        target = TARGETS.get(options.target, options.target)
        if options.source == "portable":
            ir = portable_ir(source, target, options.clang, options.os_runtime)
        elif options.source == "armv7":
            ir = llvm_ir(armv7(source, options.args, options.clang))
        else:
            code, sections = text_source(source, options.source)
            functions = native(code, options.source, options.args, signatures, externals, indirect)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            obj = clang(options.clang, TRIPLES[options.source],
                        ["-c", "-x", "assembler", "-Wa,--fatal-warnings,-L"], source)
            data, data_names, pointers = render_data(obj, options.source, sections, external_data, names)
            if pointers and target:
                macros = clang(options.clang, target, ["-dM", "-E", "-x", "c"], "").decode()
                if (not re.search(r"(?m)^#define __SIZEOF_POINTER__ 8$", macros)
                        or not re.search(r"(?m)^#define __BYTE_ORDER__ __ORDER_LITTLE_ENDIAN__$", macros)):
                    raise ValueError("source data pointer relocations require a 64-bit little-endian target")
            ir = llvm_module(functions, externals, data, data_names)
        if target is None:
            output = ir.encode()
        else:
            modes = {"asm": ["-S"], "obj": ["-c"], "ir": ["-S", "-emit-llvm"]}
            output = clang(options.clang, target, [
                *modes[options.emit], "-x", "ir", "-O2", "-Wno-override-module", "-fno-addrsig", "-fno-ident",
            ], ir)
        if options.o:
            options.o.write_bytes(output)
        else:
            sys.stdout.buffer.write(output)
    except (OSError, ValueError) as error:
        parser.exit(1, f"asmx: {options.input}: {error}\n")


if __name__ == "__main__":
    main()
