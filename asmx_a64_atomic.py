"""Lift scalar AArch64 synchronization instructions for coherent memory."""

import re

from asmx_ir import Instruction

RMW = re.compile(r"(ld(add|clr|eor|set|smax|smin|umax|umin)|swp|cas)(al|a|l)?([bh])?")
DISCARD = re.compile(r"st(add|clr|eor|set|smax|smin|umax|umin)(l)?([bh])?")
ACCESS = re.compile(r"(ldar|ldapr|stlr)([bh])?")
EXCLUSIVE = re.compile(r"(ldxr|ldaxr|stxr|stlxr)([bh])?")
EXCLUSIVE_PAIR = {"ldxp", "ldaxp", "stxp", "stlxp"}
CAS_PAIR = re.compile(r"casp(al|a|l)?")
OPERATION = {"add": "add", "clr": "clear", "eor": "xor", "set": "or", "smax": "max",
             "smin": "min", "umax": "umax", "umin": "umin", "swp": "xchg", "cas": "cas"}
# Arm uses the same acquire-release encoding for both C acq_rel and seq_cst RMW.
ORDER = {None: "monotonic", "a": "acquire", "l": "release", "al": "seq_cst"}
BARRIERS = {
    scope + suffix: order
    for scope in ("ish", "osh", "nsh")
    for suffix, order in (("", "seq_cst"), ("ld", "acquire"), ("st", "release"))
} | {"sy": "seq_cst", "ld": "acquire", "st": "release"}


def atomic_address(token, address):
    base, offset = address(token)
    if offset or base == "sp":
        raise ValueError("AArch64 atomics require a register address with zero displacement")
    return base


def pair_instruction(line, op, operands, register, address, cas):
    load = op.startswith("ld")
    if len(operands) != (5 if cas else 3 if load else 4):
        raise ValueError(f"invalid AArch64 register-pair operands for {op}")
    base = atomic_address(operands[-1], address)
    values = operands[:-1]
    status = None
    if not load and not cas:
        status, *values = values
        if not status.startswith("w"):
            raise ValueError("AArch64 exclusive status must be a W register")
        status = register(status)
    prefix = values[0][:1]
    if prefix not in {"x", "w"} or any(not value.startswith(prefix) for value in values):
        raise ValueError(f"AArch64 register pair widths do not match {op}")
    regs = tuple(map(register, values))
    align = 16 if prefix == "x" else 8
    if cas:
        numbers = tuple(31 if reg == "xzr" else int(reg[1:]) for reg in regs)
        if any(first % 2 or second != first + 1 for first, second in (numbers[:2], numbers[2:])):
            raise ValueError("the first AArch64 CASP register in each pair must be even and followed by the next register")
    if status is not None:
        if status != "xzr" and status in (*regs, base):
            raise ValueError("overlapping AArch64 exclusive registers")
        dest = status if status != "xzr" else f"$a64_exclusive_discard_{line}"
        return Instruction(line, "exclusive_store", dest, (base, *regs), alignment=align,
                           ordering="release" if op == "stlxp" else "monotonic")
    if regs[0] == regs[1] or load and base in regs:
        raise ValueError("overlapping AArch64 atomic pair registers")
    dest, upper = (reg if reg != "xzr" else f"$a64_pair_discard_{line}_{i}" for i, reg in enumerate(regs[:2]))
    if cas:
        return Instruction(line, "atomic_cas_pair", dest, (base, *regs), upper=upper,
                           alignment=align, ordering=ORDER[cas[1]])
    return Instruction(line, "exclusive_load", dest, (base,), upper=upper, alignment=align,
                       ordering="acquire" if op == "ldaxp" else "monotonic")


def instruction(line, op, operands, register, address):
    if op == "dmb":
        if len(operands) != 1 or operands[0] not in BARRIERS:
            raise ValueError("unsupported AArch64 DMB operand")
        return [Instruction(line, "fence", "", ordering=BARRIERS[operands[0]])]
    if op == "clrex":
        if operands and (len(operands) != 1 or not re.fullmatch(r"#?(?:0[xX][0-9a-fA-F]+|[0-9]+)", operands[0])):
            raise ValueError("invalid AArch64 CLREX operand")
        return [Instruction(line, "exclusive_clear", "")]
    cas = CAS_PAIR.fullmatch(op)
    if cas or op in EXCLUSIVE_PAIR:
        return [pair_instruction(line, op, operands, register, address, cas)]
    if match := EXCLUSIVE.fullmatch(op):
        action, size = match.groups()
        load = action.startswith("ld")
        if len(operands) != (2 if load else 3):
            raise ValueError(f"invalid AArch64 exclusive operands for {op}")
        base = atomic_address(operands[-1], address)
        value = operands[-2]
        width = {"b": 8, "h": 16, None: 32 if value.startswith("w") else 64}[size]
        if not value.startswith("x" if width == 64 else "w") or not load and not operands[0].startswith("w"):
            raise ValueError(f"AArch64 exclusive register width does not match {op}")
        dest = register(operands[0])
        if dest == base or not load and dest != "xzr" and dest == register(value):
            raise ValueError("overlapping AArch64 exclusive registers")
        if dest == "xzr":
            dest = f"$a64_exclusive_discard_{line}"
        args = (base,) if load else (base, register(value))
        ordering = {"ldaxr": "acquire", "stlxr": "release"}.get(action, "monotonic")
        return [Instruction(line, "exclusive_load" if load else "exclusive_store", dest, args,
                            alignment=width // 8, ordering=ordering)]
    if access := ACCESS.fullmatch(op):
        action, size = access.groups()
        count = 2
    elif update := RMW.fullmatch(op):
        mnemonic, action, order, size = update.groups()
        action = action or mnemonic
        count = 3
    elif discard := DISCARD.fullmatch(op):
        action, order, size = discard.groups()
        count = 2
    else:
        return []

    if len(operands) != count:
        raise ValueError(f"invalid AArch64 atomic operands for {op}")
    base = atomic_address(operands[-1], address)
    width = {"b": 8, "h": 16, None: 32 if operands[0].startswith("w") else 64}[size]
    prefix = "x" if width == 64 else "w"
    if any(not word.startswith(prefix) for word in operands[:-1]):
        raise ValueError(f"AArch64 atomic register width does not match {op}")
    registers = tuple(map(register, operands[:-1]))
    sink = f"$a64_atomic_discard_{line}"
    if access:
        if action == "stlr":
            return [Instruction(line, "atomic_store", "", (base, registers[0]),
                                alignment=width // 8, ordering="seq_cst")]
        destination = registers[0] if registers[0] != "xzr" else sink
        ordering = "seq_cst" if action == "ldar" else "acquire"
        return [Instruction(line, "atomic_load", destination, (base,), alignment=width // 8, ordering=ordering)]

    dest = registers[0 if action == "cas" else 1] if update else "xzr"
    if dest == "xzr":
        dest = sink
        order = "l" if order in {"l", "al"} else None
    values = registers if action == "cas" else registers[:1]
    return [Instruction(line, "atomic_rmw_" + OPERATION[action], dest, (base, *values),
                        alignment=width // 8, ordering=ORDER[order])]
