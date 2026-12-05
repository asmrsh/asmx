"""Normalize data-address relocation forms from supported native ISAs."""

from dataclasses import replace
import re

from asmx_data import Reference, SYMBOL_NAME
from asmx_ir import Instruction, clobber_flags

EXPRESSION = rf"(?P<name>{SYMBOL_NAME})(?P<addend>\s*[+-]\s*(?:0[xX][a-fA-F0-9]+|[0-9]+))?"
RV_LOADS = {"ld": "load64", "lw": "load32s", "lwu": "load32", "lh": "load16s",
            "lhu": "load16", "lb": "load8s", "lbu": "load8"}
RV_STORES = {"sd": "store64", "sw": "store32", "sh": "store16", "sb": "store8"}


def reference(text, kind="direct", anchor=None):
    match = re.fullmatch(EXPRESSION, text)
    if not match:
        raise ValueError(f"unsupported symbol expression {text!r}")
    addend = "".join((match["addend"] or "0").split())
    offset = int(addend, 16 if "0x" in addend.lower() else 10)
    if not -(1 << 63) <= offset < (1 << 63):
        raise ValueError("symbol offset outside signed 64-bit range")
    return Reference(match["name"], offset, kind, anchor)


def x86_relocation(op, operands, line, reg64, reg32, literal):
    if len(operands) != 2:
        return []
    positions = [index for index, operand in enumerate(operands) if operand.endswith("(%rip)")]
    if not positions:
        return []
    if len(positions) != 1:
        raise ValueError("multiple RIP-relative operands")
    position = positions[0]
    token = operands[position].removesuffix("(%rip)")
    got = token.endswith(("@GOTPCREL", "@GOTPCRELX"))
    ref = reference(re.sub(r"@GOTPCRELX?$", "", token) if got else token)
    dest = operands[1]
    loads = {"movq": "load64", "movl": "load32", "movzbl": "load8", "movzbq": "load8",
             "movzwl": "load16", "movzwq": "load16", "movslq": "load32s", "movsbq": "load8s",
             "movswq": "load16s"}
    if position == 0:
        if (op == "leaq" and not got) or (op == "movq" and got):
            return [Instruction(line, "data_addr", reg64(dest), reference=ref)]
        if got:
            raise ValueError("RIP-relative GOT access requires movq")
        register = reg32 if op.endswith("l") else reg64
        if op in loads:
            return [Instruction(line, "data_" + loads[op], register(dest), reference=ref)]
        arithmetic = {"add", "sub", "and", "or", "xor", "imul"}
        if op[:-1] in arithmetic and op[-1] in "ql":
            target = register(dest)
            operation = "mul" if op[:-1] == "imul" else op[:-1]
            width = "32" if op.endswith("l") else "64"
            if width == "32":
                operation += "32"
            return [Instruction(line, f"data_load{width}", "symbol_value", reference=ref),
                    Instruction(line, operation, target, (target, "symbol_value")),
                    *clobber_flags(line)]
    elif op in {"movq", "movl"} and not got:
        src = operands[0]
        width = 64 if op.endswith("q") else 32
        value = literal(src, "$") if src.startswith("$") else (reg64 if width == 64 else reg32)(src)
        if width == 64 and isinstance(value, int) and not -(1 << 31) <= value < (1 << 31):
            raise ValueError("RIP-relative movq requires a signed 32-bit immediate")
        return [Instruction(line, f"data_store{width}", "", (value,), reference=ref)]
    raise ValueError(f"unsupported RIP-relative instruction: {op}")


def arm_relocation(op, args, line, register):
    if op in {"adr", "adrp"} and len(args) == 2:
        dest, source = args
        if not re.fullmatch(r"x[0-9]+", dest):
            raise ValueError("AArch64 symbolic addresses require a 64-bit general register")
        if op == "adr":
            return [Instruction(line, "data_addr", register(dest), reference=reference(source))]
        got = source.startswith(":got:")
        kind = "arm_got" if got else "arm_page"
        return [Instruction(line, "reloc_high", register(dest),
                            reference=reference(source.removeprefix(":got:"), kind))]
    if op == "add" and len(args) == 3 and args[2].startswith(":lo12:"):
        dest, base, source = args
        if not all(re.fullmatch(r"x[0-9]+", reg) for reg in (dest, base)):
            raise ValueError("AArch64 symbolic addresses require 64-bit general registers")
        return [Instruction(line, "data_addr", register(dest),
                            reference=reference(source.removeprefix(":lo12:"), "arm_page"),
                            basis=register(base))]
    if len(args) != 2 or ":lo12:" not in args[1] and ":got_lo12:" not in args[1]:
        return []
    match = re.fullmatch(r"\[\s*(x[0-9]+)\s*,\s*:(lo12|got_lo12):([^\]]+)\s*\]", args[1])
    if not match:
        raise ValueError("unsupported AArch64 symbolic memory address")
    base, syntax, source = match.groups()
    value = register(args[0])
    width = 32 if args[0].startswith("w") else 64
    loads = {"ldr": f"load{width}", "ldrb": "load8", "ldrh": "load16", "ldrsw": "load32s"}
    stores = {"str": f"store{width}", "strb": "store8", "strh": "store16"}
    if syntax == "got_lo12" and (op != "ldr" or width != 64):
        raise ValueError("AArch64 GOT relocation requires ldr of an address")
    ref = reference(source.strip(), "arm_got" if syntax == "got_lo12" else "arm_page")
    if op in loads and value != "xzr":
        return [Instruction(line, "data_" + loads[op], value, reference=ref, basis=register(base))]
    if op in stores and syntax == "lo12":
        return [Instruction(line, "data_" + stores[op], "", (value,), reference=ref, basis=register(base))]
    raise ValueError(f"unsupported AArch64 relocated instruction: {op}")


def rv_pair(operator, source):
    low = re.fullmatch(r"%((?:pcrel_)?lo)\(([^()]+)\)", source)
    if not low:
        raise ValueError(f"unsupported RISC-V symbol expression in {operator}")
    kind, expression = low.groups()
    if kind == "pcrel_lo":
        if not re.fullmatch(SYMBOL_NAME, expression):
            raise ValueError("unsupported RISC-V PC-relative relocation anchor")
        return Reference("", kind="rv_low", anchor=expression)
    return reference(expression, "rv_hi")


def rv_relocation(op, args, line, register, labels, xlen=64):
    if op in {"la", "lla"} and len(args) == 2:
        dest = register(args[0])
        if dest == "reg0":
            raise ValueError("RISC-V relocated address cannot target the zero register")
        return [Instruction(line, "data_addr", dest, reference=reference(args[1]))]
    if op in {"lui", "auipc"} and len(args) == 2:
        match = re.fullmatch(r"%(hi|pcrel_hi|got_pcrel_hi)\(([^()]+)\)", args[1])
        if match:
            syntax, source = match.groups()
            if (syntax == "hi") != (op == "lui"):
                raise ValueError("RISC-V high relocation does not match its opcode")
            kind = {"hi": "rv_hi", "pcrel_hi": "rv_page", "got_pcrel_hi": "rv_got"}[syntax]
            ref = reference(source, kind)
            dest = register(args[0])
            if dest == "reg0":
                raise ValueError("RISC-V high relocation cannot target the zero register")
            entries = tuple(labels) if op == "auipc" else ()
            return [Instruction(line, "reloc_high", dest, reference=replace(ref, anchor=entries))]
    if op == "addi" and len(args) == 3 and args[2].startswith("%"):
        dest = register(args[0])
        if dest == "reg0":
            raise ValueError("RISC-V relocated address cannot target the zero register")
        return [Instruction(line, "data_addr", dest,
                            reference=rv_pair(op, args[2]), basis=register(args[1]))]
    if len(args) != 2 or not args[1].startswith("%"):
        return []
    match = re.fullmatch(r"(%(?:pcrel_)?lo\([^()]+\))\(([^()]+)\)", args[1])
    if not match:
        raise ValueError(f"unsupported RISC-V symbolic address in {op}")
    low, base = match.groups()
    ref = rv_pair(op, low)
    basis = register(base)
    if op in RV_LOADS and (xlen == 64 or op not in {"ld", "lwu"}):
        value = register(args[0])
        if value != "reg0":
            load = "load32" if xlen == 32 and op == "lw" else RV_LOADS[op]
            return [Instruction(line, "data_" + load, value, reference=ref, basis=basis)]
    if op in RV_STORES and (xlen == 64 or op != "sd"):
        return [Instruction(line, "data_" + RV_STORES[op], "", (register(args[0]),), reference=ref, basis=basis)]
    if xlen == 32 and op in {"flw", "fld", "fsw", "fsd"}:
        from asmx_float import rv_fp

        value = rv_fp(args[0])
        width = "32" if op.endswith("w") else "64"
        if op.startswith("fs"):
            return [Instruction(line, "data_store" + width, "", (value,), reference=ref, basis=basis)]
        result = [Instruction(line, "data_load" + width, value, reference=ref, basis=basis)]
        if width == "32":
            result.append(Instruction(line, "or", value, (value, 0xFFFFFFFF00000000)))
        return result
    raise ValueError(f"unsupported RISC-V relocated instruction: {op}")
