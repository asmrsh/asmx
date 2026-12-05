"""Scalar PowerPC floating-point operations with the default FP environment."""

from dataclasses import replace
import re

from asmx_ir import Instruction

FPRS = {f"f{i}" for i in range(32)}
ARITHMETIC = re.compile(r"(?:f(add|sub|mul|div|sqrt)(s?)|xs(add|sub|mul|div|sqrt)(dp|sp))")
FUSED = re.compile(r"(?:f(n?)m(add|sub)(s?)|xs(n?)m(add|sub)([am])(dp|sp))")
UNARY = {"fmr": "mov", "fabs": "fabs", "fnabs": "fnabs", "fneg": "fneg", "xsabsdp": "fabs",
        "xsnabsdp": "fnabs", "xsnegdp": "fneg", "frsp": "single_round", "xsrsp": "single_round",
         "frin": "round", "friz": "trunc", "frip": "ceil", "frim": "floor"}
FROM_INTEGER = {
    "fcfid": (True, False), "fcfidu": (False, False), "fcfids": (True, True), "fcfidus": (False, True),
    "xscvsxddp": (True, False), "xscvuxddp": (False, False),
    "xscvsxdsp": (True, True), "xscvuxdsp": (False, True),
}

TO_INTEGER = {
    "fctidz": (True, 64), "fctiduz": (False, 64), "fctiwz": (True, 32), "fctiwuz": (False, 32),
    "xscvdpsxds": (True, 64), "xscvdpuxds": (False, 64),
}
MOVES = {
    "mtfprd": (True, "mov"), "mtvsrd": (True, "mov"), "mffprd": (False, "mov"), "mfvsrd": (False, "mov"),
    "mtfprwa": (True, "sext32"), "mtvsrwa": (True, "sext32"),
    "mtfprwz": (True, "mov32"), "mtvsrwz": (True, "mov32"), "mfvsrwz": (False, "mov32"),
}


def register(text, scalar):
    match = re.fullmatch(r"(?:f|vs)?([0-9]|[12][0-9]|3[01])", text)
    if not match:
        raise scalar.error(f"unsupported scalar PowerPC64 floating-point register {text}")
    return "f" + match[1]


def single_memory(inst):
    temporary = f"$power_memory_{inst.line}"
    if "load" in inst.op:
        return [replace(inst, destination=temporary),
                Instruction(inst.line, "fpext", inst.destination, (temporary,), precision="f64", input_type="f32")]
    return [Instruction(inst.line, "fptrunc", temporary, (inst.operands[-1],), precision="f32", input_type="f64"),
            replace(inst, operands=(*inst.operands[:-1], temporary))]


def float_result(scalar, op, dest, inputs, single, integer=False, negate=False):
    precision = "f32" if single else "f64"
    if single and not integer:
        converted = []
        for value in inputs:
            temporary = scalar.temporary()
            scalar.floating("fptrunc", temporary, (value,), "f32", "f64")
            converted.append(temporary)
        inputs = converted
    result = scalar.temporary() if single or negate else dest
    scalar.floating(op, result, inputs, precision)
    if negate:
        negated = scalar.temporary() if single else dest
        scalar.floating("fneg", negated, (result,), precision)
        result = negated
    if single:
        scalar.floating("fpext", dest, (result,), "f64", "f32")


def lift_float(text, scalar, gprs):
    parts = text.lower().split(None, 1)
    mnemonic = parts[0].rstrip(".")
    arithmetic = ARITHMETIC.fullmatch(mnemonic)
    fused = FUSED.fullmatch(mnemonic)
    compare = mnemonic in {"fcmpu", "fcmpo", "xscmpudp", "xscmpodp"}
    copies = mnemonic in {"xxlor", "xxlxor"}
    if not (arithmetic or fused or compare or copies or mnemonic in UNARY or mnemonic in FROM_INTEGER
            or mnemonic in TO_INTEGER or mnemonic in MOVES):
        return None
    if parts[0].endswith("."):
        raise scalar.error("PowerPC64 floating-point record form requires FPSCR support")
    args = [arg.strip() for arg in parts[1].split(",")]
    if compare:
        field = re.fullmatch(r"(?:cr)?([0-7])", args[0])
        if not field or len(args) != 3:
            raise scalar.error("unsupported PowerPC64 floating-point comparison operands")
        cr = "cr" + field[1]
        inputs = tuple(register(arg, scalar) for arg in args[1:])
        combined = 0
        for predicate, shift in (("olt", 3), ("ogt", 2), ("oeq", 1), ("uno", 0)):
            bit = scalar.float_value("fcmp_" + predicate, inputs, "f64")
            combined = scalar.value("or", combined, scalar.value("shl", bit, shift))
        scalar.write("mov", cr, combined)
        scalar.write("mov", "$power_fp_" + cr, cr)
        return scalar.result
    if mnemonic in MOVES:
        to_float, operation = MOVES[mnemonic]
        floating, integer = args if to_float else args[::-1]
        fpr = register(floating, scalar)
        gpr = "r" + integer.removeprefix("r")
        if gpr not in gprs:
            raise scalar.error(f"unsupported PowerPC64 general-purpose register {integer}")
        dest, src = (fpr, gpr) if to_float else (gpr, fpr)
        if operation == "sext32":
            scalar.write("mov", dest, scalar.signed(src, 32))
        else:
            scalar.write(operation, dest, src)
        return scalar.result
    dest, *inputs = [register(arg, scalar) for arg in args]
    if arithmetic:
        base = arithmetic[1] or arithmetic[3]
        single = arithmetic[2] == "s" or arithmetic[4] == "sp"
        float_result(scalar, base if base == "sqrt" else "f" + base, dest, inputs, single)
    elif fused:
        if fused[2]:
            left, right, addend = inputs
        elif fused[6] == "a":
            left, right, addend = *inputs, dest
        else:
            left, right, addend = dest, *inputs
        if (fused[2] or fused[5]) == "sub":
            addend = scalar.float_value("fneg", (addend,), "f64")
        float_result(scalar, "fma", dest, (left, right, addend),
                     fused[3] == "s" or fused[7] == "sp", negate=bool(fused[1] or fused[4]))
    elif mnemonic in FROM_INTEGER:
        signed, single = FROM_INTEGER[mnemonic]
        float_result(scalar, "sitofp" if signed else "uitofp", dest, inputs, single, integer=True)
    elif mnemonic in TO_INTEGER:
        signed, width = TO_INTEGER[mnemonic]
        operation = ("fptosi" if signed else "fptoui") + ("32" if width == 32 else "")
        result = scalar.float_value(operation, inputs, "f64")
        if signed:
            unordered = scalar.float_value("fcmp_uno", (inputs[0], inputs[0]), "f64")
            result = scalar.value("select", unordered, 1 << (width - 1), result)
        scalar.write("mov", dest, result)
    elif copies:
        if len(inputs) != 2 or inputs[0] != inputs[1]:
            raise scalar.error("PowerPC64 vector logical instruction requires identical inputs for scalar alias")
        scalar.write("mov", dest, inputs[0] if mnemonic == "xxlor" else 0)
    else:
        operation = UNARY[mnemonic]
        if operation == "mov":
            scalar.write("mov", dest, *inputs)
        elif operation == "single_round":
            rounded = scalar.temporary()
            scalar.floating("fptrunc", rounded, inputs, "f32", "f64")
            scalar.floating("fpext", dest, (rounded,), "f64", "f32")
        elif operation == "fnabs":
            magnitude = scalar.float_value("fabs", inputs, "f64")
            scalar.floating("fneg", dest, (magnitude,), "f64")
        else:
            scalar.floating(operation, dest, inputs, "f64")
    return scalar.result
