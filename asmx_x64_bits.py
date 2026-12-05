"""Lift x86 BMI, BMI2 and bit-count instructions without tying output to x86."""

import re

from asmx_ir import Instruction, clobber_flags


FORMS = re.compile(r"(andn|bextr|blsi|blsmsk|blsr|bzhi|pdep|pext|mulx|rorx|shlx|shrx|sarx|"
                   r"tzcnt|lzcnt|popcnt)([qlw]?)")
COUNTS = {"tzcnt": "ctz", "lzcnt": "clz", "popcnt": "popcount"}
SHIFTS = {"shlx": "shl", "shrx": "lshr", "sarx": "ashr"}
UNARY = {"blsi", "blsmsk", "blsr", *COUNTS}


def instruction(op, args, line, read, write, register, immediate):
    form = FORMS.fullmatch(op)
    if not form or len(args) != (2 if form[1] in UNARY else 3):
        return []
    operation, suffix = form.groups()
    if not suffix:
        dest = args[-1]
        if dest.endswith("w") or dest in {"%ax", "%bx", "%cx", "%dx", "%di", "%si", "%bp", "%sp"}:
            suffix = "w"
        else:
            suffix = "l" if dest.startswith("%e") or dest.endswith("d") else "q"
    if suffix == "w" and operation not in COUNTS:
        raise ValueError(f"{operation.upper()} requires 32- or 64-bit operands")
    width = {"w": 16, "l": 32, "q": 64}[suffix]
    trim = (1 << width) - 1
    shift_suffix = "32" if width == 32 else ""
    register(args[-1], suffix)
    code = []

    def load(token, name, *, register_only=False):
        if register_only:
            register(token, suffix)
        elif token.startswith("$"):
            raise ValueError("expected a register or memory operand")
        temp = "$x86_bits_" + name
        code.extend(read(line, token, suffix, temp))
        return temp

    def calculate(op, name, *values):
        temp = "$x86_bits_" + name
        code.append(Instruction(line, op, temp, values))
        return temp

    def low_mask(count):
        shifted = calculate("shl" + shift_suffix, "mask_bit", 1, count)
        limited = calculate("sub", "mask_limited", shifted, 1)
        full = calculate("uge", "mask_full", count, width)
        return calculate("select", "mask", full, trim, limited)

    if operation == "mulx":
        source, low, high = args
        register(low, suffix)
        a = load(source, "source")
        b = load("%rdx" if width == 64 else "%edx", "implicit")
        if width == 64:
            lo = calculate("mul", "lo", a, b)
            hi = calculate("mul_hi_unsigned", "hi", a, b)
        else:
            product = calculate("mul", "product", a, b)
            lo = product
            hi = calculate("lshr", "hi", product, 32)
        return [*code, *write(line, low, suffix, lo), *write(line, high, suffix, hi)]

    carry = overflow = sign = parity = None
    if operation in COUNTS:
        value = load(args[0], "source")
        result = calculate(COUNTS[operation] + str(width), "result", value)
        carry = 0 if operation == "popcnt" else calculate("eq", "carry", value, 0)
        sign = 0 if operation == "popcnt" else None
        overflow = sign
        parity = sign
    elif operation in UNARY:
        value = load(args[0], "source")
        previous = calculate("sub", "previous", value, 1) if operation != "blsi" else None
        if operation == "blsi":
            negated = calculate("sub", "negative", 0, value)
            result = calculate("and", "result", value, negated)
        else:
            combined = calculate("xor" if operation == "blsmsk" else "and", "combined", previous, value)
            result = calculate("and", "result", combined, trim)
        carry = calculate("ne" if operation == "blsi" else "eq", "carry", value, 0)
        overflow = 0
    elif operation == "andn":
        value = load(args[0], "source")
        mask = load(args[1], "other", register_only=True)
        inverted = calculate("xor", "inverted", mask, trim)
        result = calculate("and", "result", value, inverted)
        carry = overflow = 0
    elif operation in {"bextr", "bzhi"}:
        # The low control byte is an unsigned bit index, independent of operand size.
        value = load(args[1], "source")
        count = load(args[0], "control", register_only=True)
        start = calculate("and", "start", count, 255)
        if operation == "bextr":
            length_byte = calculate("lshr", "length_byte", count, 8)
            length = calculate("and", "length", length_byte, 255)
            mask = low_mask(length)
            extracted = calculate("lshr" + shift_suffix, "shifted", value, start)
            field = calculate("and", "field", extracted, mask)
            valid = calculate("ult", "valid_start", start, width)
            result = calculate("select", "result", valid, field, 0)
            carry = 0
        else:
            mask = low_mask(start)
            result = calculate("and", "result", value, mask)
            carry = calculate("uge", "carry", start, width)
        overflow = 0
    elif operation in {"pdep", "pext"}:
        mask = load(args[0], "mask")
        value = load(args[1], "source", register_only=True)
        result = calculate("bit_deposit" if operation == "pdep" else "bit_extract", "result", value, mask)
    else:
        if operation == "rorx":
            amount = immediate(args[0], "$")
            if not -128 <= amount <= 255:
                raise ValueError("RORX requires an 8-bit rotation count")
            count = amount & (width - 1)
        else:
            count = load(args[0], "count", register_only=True)
        value = load(args[1], "source")
        if operation == "rorx":
            lower = calculate("lshr" + shift_suffix, "lower", value, count)
            upper = calculate("shl" + shift_suffix, "upper", value, (-count) & (width - 1))
            result = calculate("or", "result", lower, upper)
        else:
            result = calculate(SHIFTS[operation] + shift_suffix, "result", value, count)

    if carry is not None:
        zero = calculate("eq", "zero", result, 0)
        if operation in {"andn", "blsi", "blsr", "blsmsk", "bzhi"}:
            sign = calculate("lshr", "sign", result, width - 1)
        code.extend(clobber_flags(line))
        known = {"eq": zero, "ult": carry}
        if overflow is not None:
            known["vs"] = overflow
        if sign is not None:
            known["mi"] = sign
            known["slt"] = sign  # All BMI operations with a defined sign also clear OF.
        if parity is not None:
            known["uno"] = parity
        for flag, complement in (("eq", "ne"), ("ult", "uge"), ("vs", "vc"),
                                 ("mi", "pl"), ("slt", "sge"), ("uno", "ord")):
            if flag in known:
                code.append(Instruction(line, "mov", "flags_" + flag, (known[flag],)))
                code.append(Instruction(line, "xor", "flags_" + complement, (known[flag], 1)))
    return [*code, *write(line, args[-1], suffix, result)]
