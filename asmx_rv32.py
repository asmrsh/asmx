"""RV32 integer instruction widths and ABI word-pair lowering."""

from asmx_ir import Instruction

REGISTER_OPS = {
    "add": "i386_add", "sub": "i386_sub", "mul": "mul32",
    "and": "and32", "or": "or32", "xor": "xor32",
    "sll": "shl32", "srl": "lshr32", "sra": "ashr32",
    "slt": "rv32_slt", "sltu": "rv32_ult",
    **{op: "rv32_" + op for op in ("div", "divu", "rem", "remu", "mulh", "mulhu", "mulhsu")},
}
IMMEDIATE_OPS = {name + "i": REGISTER_OPS[name]
                 for name in ("add", "and", "or", "xor", "sll", "srl", "sra", "slt")}
IMMEDIATE_OPS["sltiu"] = REGISTER_OPS["sltu"]
PSEUDOS = {"neg": "sub32", "not": "xor32", "seqz": "eq", "snez": "ne",
           "sltz": "rv32_slt", "sgtz": "rv32_sgt"}


def integer(op, args, register, address, number, loads, stores):
    if len(args) == 2:
        dest, source = args
        dest = register(dest)
        if op in loads and op not in {"ld", "lwu"}:
            return ("load32" if op == "lw" else loads[op]), dest, address(source)
        if op in stores and op != "sd":
            return stores[op], "", (*address(source), dest)
        if op == "mv":
            return "mov", dest, (register(source),)
        if op in {"li", "lui"}:
            value = number(source) << (12 if op == "lui" else 0)
            return "mov", dest, (value & 0xffffffff,)
        if op in PSEUDOS:
            value = register(source)
            operands = (0, value) if op == "neg" else (value, -1 if op == "not" else 0)
            return PSEUDOS[op], dest, operands
    if len(args) == 3:
        dest, first, second = args
        if op in REGISTER_OPS:
            return REGISTER_OPS[op], register(dest), (register(first), register(second))
        if op in IMMEDIATE_OPS:
            value = number(second)
            if op == "addi" and value == 0:
                return "mov", register(dest), (register(first),)
            return IMMEDIATE_OPS[op], register(dest), (register(first), value)
        if op in {"sgt", "sgtu"}:
            return REGISTER_OPS["slt" if op == "sgt" else "sltu"], register(dest), (register(second), register(first))
    raise ValueError(f"unsupported RV32 instruction: {op}")


def pack(line, low, high, destination):
    upper = destination + "_upper"
    return [
        Instruction(line, "mov32", destination, (low,)),
        Instruction(line, "shl", upper, (high, 32)),
        Instruction(line, "or", destination, (destination, upper)),
    ]
