"""Lift scalar AArch64 synchronization instructions for coherent memory."""

import re

from asmx_ir import Instruction

RMW = re.compile(r"(ld(add|clr|eor|set|smax|smin|umax|umin)|swp|cas)(al|a|l)?([bh])?")
DISCARD = re.compile(r"st(add|clr|eor|set|smax|smin|umax|umin)(l)?([bh])?")
ACCESS = re.compile(r"(ldar|ldapr|stlr)([bh])?")
OPERATION = {"add": "add", "clr": "clear", "eor": "xor", "set": "or", "smax": "max",
             "smin": "min", "umax": "umax", "umin": "umin", "swp": "xchg", "cas": "cas"}
ORDER = {None: "monotonic", "a": "acquire", "l": "release", "al": "acq_rel"}
BARRIERS = {
    scope + suffix: order
    for scope in ("ish", "osh", "nsh")
    for suffix, order in (("", "seq_cst"), ("ld", "acquire"), ("st", "release"))
} | {"sy": "seq_cst", "ld": "acquire", "st": "release"}


def instruction(line, op, operands, register, address):
    if op == "dmb":
        if len(operands) != 1 or operands[0] not in BARRIERS:
            raise ValueError("unsupported AArch64 DMB operand")
        return [Instruction(line, "fence", "", ordering=BARRIERS[operands[0]])]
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
    base, offset = address(operands[-1])
    if offset or base == "sp":
        raise ValueError("AArch64 atomics require a register address with zero displacement")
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
