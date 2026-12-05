"""Shared integer division lowering for targets without a wide division instruction."""

from asmx_ir import Instruction, MASK


def paired_division(line, width, low, high, divisor, signed, *, zero_quotient=0, zero_remainder=0, loop_name=None):
    """Divide a register pair, or a single register when high is None."""
    code = []
    prefix = "$divide_"
    mask = (1 << width) - 1

    def emit(op, name, *inputs):
        dest = prefix + name
        code.append(Instruction(line, op, dest, inputs))
        return dest

    def trim(name, value):
        return emit("and", name, value, mask) if mask != MASK else value

    single = high is None
    low = trim("low", low)
    dividend = low
    high = 0 if single else trim("high", high)
    divisor = trim("divisor", divisor)
    zero_divisor = emit("eq", "zero_divisor", divisor, 0) if single else None
    if signed:
        negative = emit("lshr", "dividend_sign", low if single else high, width - 1)
        negative_divisor = emit("lshr", "divisor_sign", divisor, width - 1)
        sign = emit("xor", "quotient_sign", negative, negative_divisor)
        neg_low = trim("abs_low_bits", emit("sub", "neg_low", 0, low))
        neg_divisor = trim("abs_divisor_bits", emit("sub", "neg_divisor", 0, divisor))
        if not single:
            borrow = emit("ne", "negation_borrow", low, 0)
            neg_high = emit("sub", "neg_high", 0, high)
            neg_high = trim("abs_high_bits", emit("sub", "neg_high_borrow", neg_high, borrow))
            high = emit("select", "abs_high", negative, neg_high, high)
        low = emit("select", "abs_low", negative, neg_low, low)
        divisor = emit("select", "abs_divisor", negative_divisor, neg_divisor, divisor)

    # The high half must be smaller than the divisor for a width-bit quotient.
    # This also catches divisor zero before either output is written.
    if not single:
        invalid = emit("uge", "unsigned_overflow", high, divisor)
        code.append(Instruction(line, "trap_if", "", (invalid,)))
    remaining = emit("mov", "remaining", high)
    incoming = emit("mov", "incoming", low)
    quotient = emit("mov", "quotient", 0)
    count = emit("mov", "count", width)
    loop = loop_name or f"$divide_loop_{line}"
    code.append(Instruction(line, "label", loop, ()))
    bit = emit("lshr", "incoming_bit", incoming, width - 1)
    doubled = emit("shl", "double_remaining", remaining, 1)
    candidate = emit("or", "candidate", doubled, bit)
    fits = emit("uge", "fits", candidate, divisor)
    if width == 64:
        # A 65-bit candidate always fits when the shift carried out.
        overflow = emit("lshr", "candidate_carry", remaining, 63)
        fits = emit("or", "fits_with_carry", fits, overflow)
    reduced = emit("sub", "reduced", candidate, divisor)
    code.append(Instruction(line, "select", remaining, (fits, reduced, candidate)))
    doubled_q = emit("shl", "double_quotient", quotient, 1)
    code.append(Instruction(line, "or", quotient, (doubled_q, fits)))
    shifted = emit("shl", "advance", incoming, 1)
    code.append(Instruction(line, "mov", incoming, (trim("advance_bits", shifted),)))
    code.extend((Instruction(line, "sub", count, (count, 1)), Instruction(line, "br", loop, (count,))))
    if signed:
        if not single:
            limit = emit("add", "signed_limit", (1 << (width - 1)) - 1, sign)
            invalid = emit("ugt", "signed_overflow", quotient, limit)
            code.append(Instruction(line, "trap_if", "", (invalid,)))
        neg_q = emit("sub", "negative_quotient", 0, quotient)
        quotient = emit("select", "signed_quotient", sign, neg_q, quotient)
        neg_r = emit("sub", "negative_remainder", 0, remaining)
        remaining = emit("select", "signed_remainder", negative, neg_r, remaining)
    if single:
        zero_q = dividend if zero_quotient is None else zero_quotient
        zero_r = dividend if zero_remainder is None else zero_remainder
        quotient = emit("select", "quotient_on_divide_by_zero", zero_divisor, zero_q, quotient)
        remaining = emit("select", "remainder_on_divide_by_zero", zero_divisor, zero_r, remaining)
    return code, quotient, remaining
