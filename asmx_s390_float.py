"""Binary floating-point instructions for the s390x scalar frontend."""

import re
import struct

from asmx_frame import RESTORE_REGISTER, S390_SAVED_FPR, SAVE_REGISTER

FREG = re.compile(r"%f(?:[0-9]|1[0-5])")
OPERATIONS = {
    "aeb": ("fadd", "f32"), "adb": ("fadd", "f64"),
    "seb": ("fsub", "f32"), "sdb": ("fsub", "f64"),
    "meeb": ("fmul", "f32"), "mdb": ("fmul", "f64"),
    "deb": ("fdiv", "f32"), "ddb": ("fdiv", "f64"),
    "sqeb": ("sqrt", "f32"), "sqdb": ("sqrt", "f64"),
    "ceb": ("compare", "f32"), "cdb": ("compare", "f64"),
    "keb": ("compare", "f32"), "kdb": ("compare", "f64"),
    "ldeb": ("fpext", "f32"), "ledb": ("fptrunc", "f64"),
}
SIGNS = {
    "lcebr": ("xor", "f32"), "lcdbr": ("xor", "f64"), "lcdfr": ("xor", None),
    "lpebr": ("and", "f32"), "lpdbr": ("and", "f64"), "lpdfr": ("and", None),
    "lnebr": ("or", "f32"), "lndbr": ("or", "f64"), "lndfr": ("or", None),
}
FUSED = re.compile(r"m([as])([ed])b(r?)")
FROM_INTEGER = re.compile(r"c([ed])(l?)([fg])br(a?)")
VECTOR_SCALAR = re.compile(r"wf([asmd])([sd])b")
TO_INTEGER = re.compile(r"c(l?)([fg])([ed])br")
MEMORY = {"le": ("load32", "f32"), "ley": ("load32", "f32"), "ld": ("load64", "f64"),
          "ldy": ("load64", "f64"), "ste": ("store32", "f32"), "stey": ("store32", "f32"),
          "std": ("store64", "f64"), "stdy": ("store64", "f64")}


def fpr(text):
    if not FREG.fullmatch(text):
        raise ValueError(f"expected z/Architecture floating register, got {text!r}")
    return text[1:]


def pack(lift, reg, precision):
    high = reg + "_hi"
    if precision == "f32":
        return high
    return lift.value("or", lift.value("shl", high, 32), reg + "_lo")


def unpack(lift, reg, precision, bits):
    if precision == "f64":
        lift.emit("mov32", reg + "_lo", bits)
        lift.emit("lshr", reg + "_hi", bits, 32)
    else:
        lift.emit("mov32", reg + "_hi", bits)


def floating(lift, op, precision, *inputs, source=None):
    dest = f"$s390_{lift.line}_{len(lift.instructions)}"
    lift.emit(op, dest, *inputs, precision=precision, input_type=source)
    return dest


def condition(lift, cc, precision, left, right=0, invalid=None):
    equal = floating(lift, "fcmp_oeq", precision, left, right)
    less = floating(lift, "fcmp_olt", precision, left, right)
    greater = floating(lift, "fcmp_ogt", precision, left, right)
    value = lift.value("select", equal, 8, lift.value("select", less, 4, lift.value("select", greater, 2, 1)))
    if invalid:
        value = lift.value("select", invalid, 1, value)
    lift.emit("mov", cc, value)


def memory_operand(lift, text, precision):
    dest = f"$s390_fp_memory_{lift.line}"
    lift.memory("load32" if precision == "f32" else "load64", dest, text, bytewise=True)
    return dest


def fp_memory(lift, op, args):
    operation, precision = MEMORY[op]
    reg = fpr(args[0])
    high = reg + "_hi"
    load = operation.startswith("load")
    source = lift.address(args[1])
    address, offset = source
    if precision == "f64" and high in S390_SAVED_FPR and address is None:
        lift.emit(RESTORE_REGISTER if load else SAVE_REGISTER, high, offset, alignment=8)
        if load:
            lift.emit("undef", reg + "_lo")
    elif load:
        bits = f"$s390_fp_memory_{lift.line}"
        lift.memory_at(operation, bits, source, bytewise=True)
        unpack(lift, reg, precision, bits)
    else:
        lift.memory_at(operation, pack(lift, reg, precision), source, bytewise=True)


def sign(lift, op, args, cc):
    operation, precision = SIGNS[op]
    dst, src = map(fpr, args)
    high = lift.value(operation, src + "_hi", 0x7fffffff if operation == "and" else 0x80000000)
    lift.emit("mov", dst + "_hi", high)
    if precision != "f32" and dst != src:
        lift.emit("copy_lane", dst + "_lo", src + "_lo")
    if precision:
        condition(lift, cc, precision, pack(lift, dst, precision))


def convert_from_integer(lift, match, args, gpr, literal):
    width, logical, size, modifier = match.groups()
    if logical or modifier:
        if len(args) != 4 or literal(args[1]) not in {0, 4} or literal(args[3]) not in {0, 4}:
            raise ValueError("z/Architecture conversion requires nearest-even rounding")
        operand = gpr(args[2])
    else:
        if len(args) != 2:
            raise ValueError("invalid z/Architecture integer-to-float operands")
        operand = gpr(args[1])
    precision = "f32" if width == "e" else "f64"
    op = ("uitofp" if logical else "sitofp") + ("32" if size == "f" else "")
    unpack(lift, fpr(args[0]), precision, floating(lift, op, precision, operand))


def float_bound(number, precision):
    return int.from_bytes(struct.pack(">f" if precision == "f32" else ">d", number), "big")


def round_integral(lift, rounding, precision, source):
    # Adding 2^p rounds a magnitude below 2^p to an integer in the default mode.
    sign_bit = 1 << (31 if precision == "f32" else 63)
    sign = lift.value("and", source, sign_bit)
    magnitude = lift.value("and", source, sign_bit - 1)
    limit = float_bound(1 << (23 if precision == "f32" else 52), precision)
    small = lift.value("ult", magnitude, limit)
    added = floating(lift, "fadd", precision, magnitude, limit)
    nearest = floating(lift, "fsub", precision, added, limit)
    unit = float_bound(1, precision)
    if rounding == "round":
        fraction = floating(lift, "fsub", precision, magnitude, nearest)
        tie = lift.value("eq", fraction, float_bound(0.5, precision))
        nearest = lift.value("select", tie, floating(lift, "fadd", precision, nearest, unit), nearest)
    result = lift.value("or", nearest, sign)
    if rounding in {"ceil", "floor"}:
        ceiling = rounding == "ceil"
        adjust = floating(lift, "fcmp_ogt" if ceiling else "fcmp_olt", precision, source, result)
        moved = floating(lift, "fadd" if ceiling else "fsub", precision, result, unit)
        result = lift.value("select", adjust, moved, result)
    return lift.value("select", small, result, source)

def convert_to_integer(lift, match, args, cc, gpr, literal):
    logical, size, width = match.groups()
    if len(args) not in ({4} if logical else {3}):
        raise ValueError("invalid z/Architecture float-to-integer operands")
    rounding = {0: "roundeven", 1: "round", 4: "roundeven", 5: "trunc", 6: "ceil", 7: "floor"}.get(literal(args[1]))
    if rounding is None or (logical and literal(args[3]) not in {0, 4}):
        raise ValueError("unsupported z/Architecture float-to-integer rounding mode")
    precision = "f32" if width == "e" else "f64"
    bits = 32 if size == "f" else 64
    dest = gpr(args[0])
    source = pack(lift, fpr(args[2]), precision)
    operation = ("fptoui" if logical else "fptosi") + ("32" if bits == 32 else "")
    rounded = source if rounding == "trunc" else round_integral(lift, rounding, precision, source)
    result = floating(lift, operation, precision, rounded)
    nan = floating(lift, "fcmp_uno", precision, source, source)
    if not logical:
        result = lift.value("select", nan, 1 << (bits - 1), result)
    if bits == 32:
        result = lift.value("or", lift.value("and", dest, 0xffffffff00000000), result)
    lift.emit("mov", dest, result)
    limit = 1 << (bits if logical else bits - 1)
    high = floating(lift, "fcmp_oge", precision, rounded, float_bound(limit, precision))
    # Toward-zero uses the original input above. Negative fractions above -1
    # truncate to representable unsigned zero.
    low = floating(lift, "fcmp_ole" if logical and rounding == "trunc" else "fcmp_olt", precision, rounded,
                   float_bound((-1 if rounding == "trunc" else 0) if logical else -limit, precision))
    condition(lift, cc, precision, source, invalid=lift.value("or", high, low))


def lift_float(lift, op, args, cc, gpr, literal):
    if op in MEMORY and len(args) == 2:
        fp_memory(lift, op, args)
    elif op in {"ldgr", "lgdr"} and len(args) == 2:
        if op == "ldgr":
            unpack(lift, fpr(args[0]), "f64", gpr(args[1]))
        else:
            lift.emit("mov", gpr(args[0]), pack(lift, fpr(args[1]), "f64"))
    elif op in {"ler", "ldr", "ltebr", "ltdbr"} and len(args) == 2:
        dst, src = map(fpr, args)
        precision = "f32" if op in {"ler", "ltebr"} else "f64"
        if dst != src:
            lift.emit("mov", dst + "_hi", src + "_hi")
            if precision == "f64":
                lift.emit("copy_lane", dst + "_lo", src + "_lo")
        if op.startswith("lt"):
            condition(lift, cc, precision, pack(lift, dst, precision))
    elif op in {"lde", "lder"} and len(args) == 2:
        # Lengthening hexadecimal FP appends zero bits without interpreting the high word.
        bits = pack(lift, fpr(args[1]), "f32") if op == "lder" else memory_operand(lift, args[1], "f32")
        dest = fpr(args[0])
        lift.emit("mov", dest + "_hi", bits)
        lift.emit("mov", dest + "_lo", 0)
    elif op in {"lzer", "lzdr"} and len(args) == 1:
        unpack(lift, fpr(args[0]), "f32" if op == "lzer" else "f64", 0)
    elif op in SIGNS and len(args) == 2:
        sign(lift, op, args, cc)
    elif op == "ledbra" and len(args) == 4:
        if literal(args[1]) not in {0, 4} or literal(args[3]) not in {0, 4}:
            raise ValueError("z/Architecture conversion requires nearest-even rounding")
        right = pack(lift, fpr(args[2]), "f64")
        unpack(lift, fpr(args[0]), "f32", floating(lift, "fptrunc", "f32", right, source="f64"))
    elif (match := VECTOR_SCALAR.fullmatch(op)) and len(args) == 3:
        base, width = match.groups()
        precision = "f32" if width == "s" else "f64"
        operation = {"a": "fadd", "s": "fsub", "m": "fmul", "d": "fdiv"}[base]
        dest, left_reg, right_reg = (fpr(value.replace("%v", "%f", 1)) for value in args)
        left, right = pack(lift, left_reg, precision), pack(lift, right_reg, precision)
        unpack(lift, dest, precision, floating(lift, operation, precision, left, right))
        if precision == "f32":
            # The short result occupies element zero. Other vector elements become unpredictable.
            lift.emit("undef", dest + "_lo")
    elif (match := FROM_INTEGER.fullmatch(op)):
        convert_from_integer(lift, match, args, gpr, literal)
    elif (match := TO_INTEGER.fullmatch(op)):
        convert_to_integer(lift, match, args, cc, gpr, literal)
    elif (match := FUSED.fullmatch(op)) and len(args) == 3:
        mode, width, register = match.groups()
        precision = "f32" if width == "e" else "f64"
        dst = fpr(args[0])
        addend = pack(lift, dst, precision)
        left = pack(lift, fpr(args[1]), precision)
        right = pack(lift, fpr(args[2]), precision) if register else memory_operand(lift, args[2], precision)
        if mode == "s":
            addend = floating(lift, "fneg", precision, addend)
        unpack(lift, dst, precision, floating(lift, "fma", precision, left, right, addend))
    elif len(args) == 2 and op.removesuffix("r") in OPERATIONS and op not in {"keb", "kdb", "ledb"}:
        operation, precision = OPERATIONS[op.removesuffix("r")]
        dest = fpr(args[0])
        right = pack(lift, fpr(args[1]), precision) if op.endswith("r") else memory_operand(lift, args[1], precision)
        if operation == "compare":
            condition(lift, cc, precision, pack(lift, dest, precision), right)
        else:
            output = {"fpext": "f64", "fptrunc": "f32"}.get(operation, precision)
            unary = operation in {"sqrt", "fpext", "fptrunc"}
            operands = (right,) if unary else (pack(lift, dest, precision), right)
            result = floating(lift, operation, output, *operands, source=precision)
            unpack(lift, dest, output, result)
            if operation in {"fadd", "fsub"}:
                condition(lift, cc, output, result)
    else:
        return False
    return True
