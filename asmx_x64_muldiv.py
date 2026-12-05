"""Lift x86-64 implicit accumulator pairs and multiply condition flags."""

import re

from asmx_integer import paired_division
from asmx_ir import Instruction, clobber_flags


WIDTHS = {"b": 8, "w": 16, "l": 32, "q": 64}
LOW = {"b": "%al", "w": "%ax", "l": "%eax", "q": "%rax"}
HIGH = {"b": "%ah", "w": "%dx", "l": "%edx", "q": "%rdx"}
WIDEN = {
    "cbtw": "bw", "cbw": "bw", "cwtl": "wl", "cwde": "wl", "cltq": "lq", "cdqe": "lq",
}
EXTEND_PAIR = {
    "cwtd": "w", "cwd": "w", "cltd": "l", "cdq": "l", "cqto": "q", "cqo": "q",
}


def instruction(op, args, line, read, write, immediate):
    form = re.fullmatch(r"(imul|mul|idiv|div)([bwlq])", op)
    if not form and (args or op not in WIDEN and op not in EXTEND_PAIR):
        return []
    code = []

    def emit(operation, name, *inputs):
        dest = "$x64_muldiv_" + name
        code.append(Instruction(line, operation, dest, inputs))
        return dest

    def load(token, width_suffix, name):
        dest = "$x64_muldiv_" + name
        code.extend(read(line, token, width_suffix, dest))
        return dest

    def extend(value, width, name):
        if width == 64:
            return value
        shift = 64 - width
        shifted = emit("shl", name + "_shifted", value, shift)
        return emit("ashr", name, shifted, shift)

    if op in WIDEN:
        source, dest = WIDEN[op]
        value = extend(load(LOW[source], source, "accumulator"), WIDTHS[source], "extended")
        return [*code, *write(line, LOW[dest], dest, value)]
    if op in EXTEND_PAIR:
        suffix = EXTEND_PAIR[op]
        value = extend(load(LOW[suffix], suffix, "accumulator"), WIDTHS[suffix], "extended")
        high = emit("ashr", "sign", value, 63)
        return [*code, *write(line, HIGH[suffix], suffix, high)]

    action, suffix = form.groups()
    width = WIDTHS[suffix]
    signed = action.startswith("i")
    unary = len(args) == 1
    if unary:
        if args[0].startswith("$"):
            raise ValueError("x86 multiply and divide require a register or memory operand")
        right = load(args[0], suffix, "right")
        left = load(LOW[suffix], suffix, "low")
    elif action == "imul" and width != 8 and len(args) in {2, 3}:
        source, dest = args[-2:]
        if len(args) == 3 or source.startswith("$"):
            literal = args[0]
            source = dest if len(args) == 2 else source
            bits = min(width, 32)
            right = immediate(literal, "$")
            if not -(1 << (bits - 1)) <= right < (1 << bits) or width == 64 and right >= 1 << 31:
                raise ValueError(f"x86 IMUL immediate does not fit its {bits}-bit encoding")
            left = load(source, suffix, "left")
        else:
            right = load(source, suffix, "right")
            left = load(dest, suffix, "left")
    else:
        return []

    if action.endswith("div"):
        high = load(HIGH[suffix], suffix, "dividend_high")
        division, quotient, remainder = paired_division(line, width, left, high, right, signed)
        return [*code, *division, *write(line, LOW[suffix], suffix, quotient),
                *write(line, HIGH[suffix], suffix, remainder), *clobber_flags(line)]

    if signed:
        left = extend(left, width, "signed_left")
        right = extend(right, width, "signed_right")
    product = emit("mul", "product", left, right)
    if width == 64:
        high = emit("mul_hi_signed" if signed else "mul_hi_unsigned", "product_high", left, right)
        expected = emit("ashr", "product_sign", product, 63) if signed else 0
        overflow = emit("ne", "overflow", high, expected)
    else:
        high = emit("lshr", "product_high", product, width)
        overflow = emit("ne", "overflow", extend(product, width, "sign_extended_product"), product) if signed else (
            emit("ne", "overflow", high, 0))
    flags = [*clobber_flags(line), Instruction(line, "mov", "flags_ult", (overflow,)),
             Instruction(line, "mov", "flags_vs", (overflow,)), Instruction(line, "xor", "flags_uge", (overflow, 1)),
             Instruction(line, "xor", "flags_vc", (overflow, 1))]
    if not unary:
        writes = write(line, args[-1], suffix, product)
    elif width == 8:
        writes = write(line, "%ax", "w", product)
    else:
        writes = [*write(line, LOW[suffix], suffix, product), *write(line, HIGH[suffix], suffix, high)]
    return [*code, *flags, *writes]
