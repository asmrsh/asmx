"""Scalar operations in MIPS paired and 64-bit floating-point register files."""

import re
import struct

from asmx_types import MIPS_O32

FPR = re.compile(r"\$f([0-9]|[12][0-9]|3[01])")
FCC = re.compile(r"\$fcc([0-7])")
BINARY = {"add": "fadd", "sub": "fsub", "mul": "fmul", "div": "fdiv"}
UNARY = {"abs": "fabs", "neg": "fneg", "sqrt": "sqrt"}
ACCUMULATE = {"madd", "msub", "nmadd", "nmsub"}
PREDICATES = {
    "f": "false", "un": "uno", "eq": "oeq", "ueq": "ueq",
    "olt": "olt", "ult": "ult", "ole": "ole", "ule": "ule",
    "sf": "false", "ngle": "uno", "seq": "oeq", "ngl": "ueq",
    "lt": "olt", "nge": "ult", "le": "ole", "ngt": "ule",
}
PRECISION = {"s": "f32", "d": "f64"}
TRANSFERS = {"mfc1", "mfhc1", "dmfc1", "mtc1", "mthc1", "dmtc1"}


def fpr(text):
    if not (match := FPR.fullmatch(text)):
        raise ValueError(f"expected MIPS floating register, got {text!r}")
    return "freg" + match[1]


def condition(text):
    if not (match := FCC.fullmatch(text)):
        raise ValueError(f"expected MIPS floating condition register, got {text!r}")
    return "fcc" + match[1]


def double_high(lift, reg):
    if lift.abi not in MIPS_O32:
        return reg + "_hi"
    index = int(reg.removeprefix("freg"))
    if index % 2:
        raise ValueError("MIPS O32 double precision requires an even floating register")
    return f"freg{index + 1}_lo"


def pack(lift, reg, precision):
    low = reg + "_lo"
    return low if precision == "f32" else lift.value("or", low, lift.value("shl", double_high(lift, reg), 32))


def unpack(lift, reg, precision, bits):
    lift.emit("mov32", reg + "_lo", bits)
    if precision == "f64":
        lift.emit("lshr", double_high(lift, reg), bits, 32)
    elif lift.abi not in MIPS_O32:
        lift.emit("undef", reg + "_hi")


def fp(lift, op, precision, *inputs, source=None):
    result = f"$mips_fp_{lift.line}_{len(lift.code)}"
    lift.emit(op, result, *inputs, precision=precision, input_type=source)
    return result


def move(lift, dest, source, precision):
    lift.emit("copy_lane", dest + "_lo", source + "_lo")
    if precision == "f64":
        lift.emit("copy_lane", double_high(lift, dest), double_high(lift, source))
    elif lift.abi not in MIPS_O32:
        lift.emit("undef", dest + "_hi")


def transfer(lift, op, args, operand):
    general, floating = operand(args[0]), fpr(args[1])
    if op in {"mfc1", "mfhc1", "dmfc1"}:
        if general:
            if op == "dmfc1":
                lift.emit("mov", general, pack(lift, floating, "f64"))
            else:
                lift.emit("mov32s", general, double_high(lift, floating) if op == "mfhc1" else floating + "_lo")
    elif op == "mthc1":
        lift.emit("mov32", double_high(lift, floating), general)
    else:
        unpack(lift, floating, "f64" if op == "dmtc1" else "f32", general)


def float_bits(value, precision):
    return int.from_bytes(struct.pack(">f" if precision == "f32" else ">d", value), "big")


def to_integer(lift, op, width, precision, bits):
    if op != "trunc":
        bits = fp(lift, "roundeven" if op in {"round", "cvt"} else op, precision, bits)
    value = fp(lift, "fptosi32" if width == "w" else "fptosi", precision, bits)
    if lift.nan2008:
        return value
    limit = 1 << (31 if width == "w" else 63)
    high = fp(lift, "fcmp_uge", precision, bits, float_bits(limit, precision))
    # A double just below INT32_MIN may still truncate to INT32_MIN.
    fractional_boundary = op == "trunc" and width == "w" and precision == "f64"
    lower_bound = -limit - int(fractional_boundary)
    low = fp(lift, "fcmp_ole" if fractional_boundary else "fcmp_olt",
             precision, bits, float_bits(lower_bound, precision))
    return lift.value("select", lift.value("or", high, low), limit - 1, value)


def conversion(lift, op, width, source, args):
    dest, src = map(fpr, args)
    if op == "cvt" and width in PRECISION:
        precision = PRECISION[width]
        if source in PRECISION and width != source:
            origin = PRECISION[source]
            value = fp(lift, "fpext" if width == "d" else "fptrunc", precision,
                       pack(lift, src, origin), source=origin)
        elif source in {"w", "l"}:
            bits = pack(lift, src, "f32" if source == "w" else "f64")
            value = fp(lift, "sitofp32" if source == "w" else "sitofp", precision, bits)
        else:
            raise ValueError("unsupported MIPS floating conversion")
    elif op in {"trunc", "round", "floor", "ceil", "cvt"} and width in {"w", "l"} and source in PRECISION:
        origin = PRECISION[source]
        value = to_integer(lift, op, width, origin, pack(lift, src, origin))
        precision = "f32" if width == "w" else "f64"
    else:
        raise ValueError("unsupported MIPS floating conversion")
    unpack(lift, dest, precision, value)


def lift_float(lift, op, args, operand):
    if op in TRANSFERS and len(args) == 2:
        transfer(lift, op, args, operand)
        return True
    parts = op.split(".")
    if len(parts) == 3 and parts[0] == "c" and parts[1] in PREDICATES and parts[2] in PRECISION:
        if len(args) not in {2, 3}:
            raise ValueError(f"invalid operands for MIPS {op}")
        target = condition(args[0]) if len(args) == 3 else "fcc0"
        precision = PRECISION[parts[2]]
        sources = [pack(lift, fpr(arg), precision) for arg in args[-2:]]
        predicate = fp(lift, "fcmp_" + PREDICATES[parts[1]], precision, *sources)
        lift.emit("mov", target, predicate)
        return True
    if len(parts) == 3 and parts[0] in {"cvt", "trunc", "round", "floor", "ceil"} and len(args) == 2:
        conversion(lift, *parts, args)
        return True
    if len(parts) != 2 or parts[1] not in PRECISION:
        return False
    base, precision = parts[0], PRECISION[parts[1]]
    if base == "mov" and len(args) == 2:
        move(lift, fpr(args[0]), fpr(args[1]), precision)
    elif base in {"movt", "movf", "movn", "movz"} and len(args) == 3:
        selector = condition(args[2]) if base in {"movt", "movf"} else operand(args[2])
        keep = lift.value("eq" if base in {"movt", "movn"} else "ne", selector, 0)
        label = f"$mips_fp_keep_{lift.line}"
        lift.emit("br", label, keep)
        move(lift, fpr(args[0]), fpr(args[1]), precision)
        lift.emit("label", label)
    elif (base in BINARY and len(args) == 3 or base in UNARY and len(args) == 2
          or base in ACCUMULATE and len(args) == 4):
        dest = fpr(args[0])
        inputs = [pack(lift, fpr(arg), precision) for arg in args[1:]]
        if base in ACCUMULATE:
            addend, left, right = inputs
            product = fp(lift, "fmul", precision, left, right)
            result = fp(lift, "fsub" if base.endswith("sub") else "fadd", precision, product, addend)
            if base.startswith("n"):
                result = fp(lift, "fneg", precision, result)
        else:
            result = fp(lift, (BINARY | UNARY)[base], precision, *inputs)
        unpack(lift, dest, precision, result)
    else:
        return False
    return True
