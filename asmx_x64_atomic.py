"""Lift locked x86-64 memory operations and their arithmetic flags."""

import re

from asmx_ir import FLAG_CONDITIONS, Instruction, clobber_flags

BITS = {"b": 8, "w": 16, "l": 32, "q": 64}
FORM = re.compile(r"(xadd|xchg|cmpxchg|add|sub|adc|sbb|and|or|xor|inc|dec|neg|not|bts|btr|btc)([bwlq])")
PAIR = {"cmpxchg8b": 8, "cmpxchg16b": 16}
FLAGS = ("eq", "ne", "ult", "uge", "ule", "ugt", "slt", "sge", "sle", "sgt", "mi", "pl", "vs", "vc", "ord", "uno")


def arithmetic_flags(line, operation, width, left, right, carry=None, *, preserve_cf=False, carry_flag=None):
    """Evaluate x86 flags from the original operands and any incoming carry."""
    instructions = []

    def emit(op, name, *args):
        dest = "$x64_flag_" + name
        instructions.append(Instruction(line, op, dest, args))
        return dest

    mask = (1 << width) - 1
    a = emit("and", "left", left, mask)
    b = emit("and", "right", right, mask)
    sum_bits = emit(operation, "raw", a, b)
    cin_bits = None
    if carry is not None:
        cin_bits = emit("and", "without_carry", sum_bits, mask)
        sum_bits = emit(operation, "with_carry", cin_bits, carry)
    value = emit("and", "result", sum_bits, mask)
    if operation in {"add", "sub"}:
        raw_cf = (emit("ult", "carry", cin_bits or value, a) if operation == "add"
                  else emit("ult", "carry", a, b))
        if cin_bits is not None:
            extra_cf = emit("ult", "extra_carry", value if operation == "add" else cin_bits,
                            cin_bits if operation == "add" else carry)
            raw_cf = emit("or", "carry_total", raw_cf, extra_cf)
        if carry_flag:
            inverse = {"ult": "uge", "vs": "vc"}[carry_flag]
            instructions.extend((
                Instruction(line, "mov", "flags_" + carry_flag, (raw_cf,)),
                Instruction(line, "xor", "flags_" + inverse, (raw_cf, 1)),
            ))
            if carry_flag == "vs":
                instructions.extend((
                    Instruction(line, "xor", "flags_slt", ("flags_mi", "flags_vs"), propagate_undefined=True),
                    Instruction(line, "xor", "flags_sge", ("flags_slt", 1), propagate_undefined=True),
                ))
            return instructions, value
        ab = emit("xor", "operands_sign", a, b)
        if operation == "add":
            ab = emit("xor", "same_sign", ab, mask)
        ar = emit("xor", "result_sign", a, value)
        overflow = emit("and", "overflow_bits", ab, ar)
        of = emit("lshr", "overflow", overflow, width - 1)
    else:
        raw_cf, of = 0, 0
    zf = emit("eq", "zero", value, 0)
    sf = emit("lshr", "sign", value, width - 1)
    sl = emit("xor", "signed_less", sf, of)
    parity = emit("and", "parity_byte", value, 255)
    for shift in (4, 2, 1):
        high = emit("lshr", f"parity_upper_{shift}", parity, shift)
        parity = emit("xor", f"parity_fold_{shift}", parity, high)
    odd = emit("and", "parity_odd", parity, 1)

    values = {"eq": zf, "slt": sl, "mi": sf, "vs": of, "ord": odd}
    if not preserve_cf:
        values["ult"] = raw_cf
    for flag, bit in tuple(values.items()):
        values[{"eq": "ne", "ult": "uge", "slt": "sge", "mi": "pl", "vs": "vc", "ord": "uno"}[flag]] = emit(
            "xor", "inverse_" + flag, bit, 1)
    values["sle"] = emit("or", "signed_le", sl, zf)
    values["sgt"] = emit("xor", "signed_gt", values["sle"], 1)
    if not preserve_cf:
        values["ule"] = emit("or", "unsigned_le", raw_cf, zf)
        values["ugt"] = emit("xor", "unsigned_gt", values["ule"], 1)
    instructions.extend(Instruction(line, "mov", "flags_" + name, (values[name],)) for name in FLAGS if name in values)
    return instructions, value


def instruction(line, op, operands, memory_address, read, write, immediate, split):
    if op in {"mfence", "lfence", "sfence"} and not operands:
        return [Instruction(line, "fence", "", ordering={"mfence": "seq_cst", "lfence": "acquire",
                                                         "sfence": "release"}[op])]
    locked = op in {"lock", "lock;"}
    if locked:
        op, operands = split(", ".join(operands).lstrip("; "))
    if locked and op in PAIR:
        if len(operands) != 1:
            raise ValueError("x86 pair compare-exchange requires one memory operand")
        prep, base = memory_address(operands[0], line)
        width = PAIR[op] * 4
        mask = (1 << width) - 1
        lo, hi = "$x64_atomic_old_low", "$x64_atomic_old_high"
        same, high_equal = "$x64_atomic_equal", "$x64_atomic_high_equal"
        return [*prep, Instruction(line, "atomic_cas_pair", lo, (base, "rax", "rdx", "rbx", "rcx"),
                                   upper=hi, alignment=PAIR[op], ordering="seq_cst"),
                Instruction(line, "and", "$x64_pair_expected_low", ("rax", mask)),
                Instruction(line, "and", "$x64_pair_expected_high", ("rdx", mask)),
                Instruction(line, "eq", same, ("$x64_pair_expected_low", lo)),
                Instruction(line, "eq", high_equal, ("$x64_pair_expected_high", hi)),
                Instruction(line, "and", "flags_eq", (same, high_equal)),
                Instruction(line, "xor", "flags_ne", ("flags_eq", 1)),
                Instruction(line, "select", "rax", ("flags_eq", "rax", lo)),
                Instruction(line, "select", "rdx", ("flags_eq", "rdx", hi))]
    form = FORM.fullmatch(op)
    if form and not locked and form[1] in {"cmpxchg", "xadd"} and any("(" in part for part in operands):
        raise ValueError(f"x86 memory {op} requires LOCK for atomic translation")
    if not form or not locked and not (form[1] == "xchg" and any("(" in part for part in operands)):
        if locked:
            raise ValueError(f"unsupported x86 LOCK instruction: {op}")
        return []

    action, suffix = form.groups()
    width = BITS[suffix]
    unary = action in {"inc", "dec", "neg", "not"}
    if len(operands) != (1 if unary else 2):
        raise ValueError(f"invalid x86 atomic operands for {op}")
    if action == "xchg" and "(" in operands[0]:
        operands = operands[::-1]
    if locked and action == "or" and operands[0] == "$0" and len(operands) == 2:
        # Clang emits this full barrier using a private word in the red zone.
        if op == "orl" and operands[1] == "-64(%rsp)":
            return [Instruction(line, "fence", "", ordering="seq_cst"), *clobber_flags(line)]
    token = operands[-1]
    if "(" not in token:
        raise ValueError("x86 LOCK and atomic XCHG require a memory operand")
    prep, base = memory_address(token, line)
    current = "$x64_atomic_old"
    rhs = "$x64_atomic_source"
    if unary:
        value = 1 if action in {"inc", "dec"} else (1 << width) - 1
        prep.append(Instruction(line, "mov", rhs, (value,)))
    elif operands[0].startswith("$"):
        prep.append(Instruction(line, "mov", rhs, (immediate(operands[0], "$"),)))
    else:
        prep.extend(read(line, operands[0], suffix, rhs))
    arithmetic = {"xadd": "add", "inc": "add", "dec": "sub", "adc": "add", "sbb": "sub",
                  "neg": "neg", "not": "xor", "bts": "or", "btr": "clear", "btc": "xor"}.get(action, action)
    successor = rhs
    carry = None
    if action in {"adc", "sbb"}:
        carry, successor = "flags_ult", "$x64_atomic_with_carry"
        prep.append(Instruction(line, "add", successor, (rhs, carry)))
    bit = None
    if action in {"bts", "btr", "btc"}:
        if width == 8:
            raise ValueError("x86 memory bit operations require a width of at least 16 bits")
        bit = "$x64_atomic_bit"
        if not operands[0].startswith("$"):
            index = "$x64_atomic_signed_index"
            if width < 64:
                prep.extend([Instruction(line, "shl", index, (rhs, 64 - width)),
                             Instruction(line, "ashr", index, (index, 64 - width))])
            else:
                prep.append(Instruction(line, "mov", index, (rhs,)))
            prep.extend([Instruction(line, "ashr", "$x64_atomic_word_index", (index, width.bit_length() - 1)),
                         Instruction(line, "mul", "$x64_atomic_byte_index", ("$x64_atomic_word_index", width // 8)),
                         Instruction(line, "add", "$x64_atomic_bit_address", (base, "$x64_atomic_byte_index"))])
            base = "$x64_atomic_bit_address"
        prep.extend([Instruction(line, "and", bit, (rhs, width - 1)),
                     Instruction(line, "shl", "$x64_atomic_bit_mask", (1, bit))])
        successor = "$x64_atomic_bit_mask"
    values = (base, successor)
    if action == "cmpxchg":
        accumulator = {"b": "%al", "w": "%ax", "l": "%rax", "q": "%rax"}[suffix]
        prep.extend(read(line, accumulator, "q" if suffix == "l" else suffix, "$x64_atomic_expected"))
        values = (base, "$x64_atomic_expected", successor)
        arithmetic = "cas"
    prep.append(Instruction(line, "atomic_rmw_" + arithmetic, current, values,
                            alignment=width // 8, ordering="seq_cst"))
    if bit:
        return [*prep, Instruction(line, "lshr", "$x64_atomic_old_bit", (current, bit)),
                Instruction(line, "and", "flags_ult", ("$x64_atomic_old_bit", 1)),
                Instruction(line, "xor", "flags_uge", ("flags_ult", 1)),
                *(Instruction(line, "undef", "flags_" + flag) for flag in sorted(FLAG_CONDITIONS - {"ult", "uge", "eq", "ne"}))]
    if action == "cmpxchg":
        flags, _ = arithmetic_flags(line, "sub", width, "$x64_atomic_expected", current)
        if width == 32:
            writes = [Instruction(line, "select", "rax", ("flags_eq", "$x64_atomic_expected", current))]
        else:
            writes = write(line, "%" + {"b": "al", "w": "ax", "q": "rax"}[suffix], suffix, current)
        return [*prep, *flags, *writes]
    if action in {"xchg", "xadd"}:
        writes = write(line, operands[0], suffix, current)
    else:
        writes = []
    if action in {"xchg", "not"}:
        return [*prep, *writes]
    left, right = (0, current) if action == "neg" else (current, rhs)
    flags, _ = arithmetic_flags(line, "sub" if action == "neg" else arithmetic, width, left, right, carry,
                                preserve_cf=action in {"inc", "dec"})
    return [*prep, *flags, *writes]
