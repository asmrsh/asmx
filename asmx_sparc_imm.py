"""Fold integer address and frame-size constants with SPARC register widths."""

MASK = (1 << 64) - 1
PROLOGUE = {"sethi", "mov", "clr", "not", "neg", "add", "sub", "and", "or", "xor",
            "andn", "orn", "xnor", "sll", "srl", "sra", "sllx", "srlx", "srax"}
OFFSET = "sparc_frame_offset"
ADJUST = "sparc_frame_adjust_value"


def signed(value, bits=64):
    sign = 1 << (bits - 1)
    return (value & (sign - 1)) - (value & sign)


def get(operand, constants):
    return operand & MASK if isinstance(operand, int) else constants.get(operand)


def fold(inst, constants):
    op = inst.op
    signed_result = op.endswith("32s")
    narrow = op.endswith("32") or signed_result
    operation = op.removesuffix("32s").removesuffix("32")
    if op in {"i386_add", "i386_sub"}:
        operation, narrow = op.removeprefix("i386_"), True
    if operation not in {"mov", "add", "sub", "and", "or", "xor", "shl", "lshr", "ashr"}:
        return None
    values = tuple(get(operand, constants) for operand in inst.operands)
    if any(value is None for value in values):
        return None
    width = 32 if narrow else 64
    mask = (1 << width) - 1
    left = values[0] & mask
    if operation == "mov":
        result = left
    else:
        right = values[1] & mask
        if operation in {"shl", "lshr", "ashr"}:
            right &= width - 1
        if operation == "add":
            result = left + right
        elif operation == "sub":
            result = left - right
        elif operation == "and":
            result = left & right
        elif operation == "or":
            result = left | right
        elif operation == "xor":
            result = left ^ right
        elif operation == "shl":
            result = left << right
        elif operation == "lshr":
            result = left >> right
        else:
            result = signed(left, width) >> right
    return (signed(result, width) if signed_result else result & mask) & MASK
