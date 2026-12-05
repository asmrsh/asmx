"""Scalar floating helper operations from the AArch32 Run-time ABI."""

from asmx_ir import Function, Instruction
from asmx_types import Signature


def floating_helpers():
    helpers = {}

    def define(symbol, operation, result, parameters, precision, input_type=None, reverse=False):
        name = f"__aeabi_{symbol}"
        args = ("left", "right")[:len(parameters)]
        signature = Signature(parameters, result, arm_aapcs=True, arm_soft_float=True)
        body = [
            Instruction(0, operation, "value", args[::-1] if reverse else args,
                        precision=precision, input_type=input_type),
            Instruction(0, "ret", "", ("value",)),
        ]
        helpers[name] = Function(f"asmx.arm.{name}", args, body, signature=signature, internal=True)

    for prefix, precision in (("f", "f32"), ("d", "f64")):
        pair = (precision, precision)
        for name, op in (("add", "fadd"), ("sub", "fsub"), ("rsub", "fsub"), ("mul", "fmul"), ("div", "fdiv")):
            define(prefix + name, op, precision, pair, precision, reverse=name == "rsub")
        for name, predicate in (("eq", "oeq"), ("lt", "olt"), ("le", "ole"),
                                ("ge", "oge"), ("gt", "ogt"), ("un", "uno")):
            define(prefix + "cmp" + name, "fcmp_" + predicate, "u32", pair, precision)
        for postfix, kind, integer_to_float, float_to_integer in (
            ("i", "u32", "sitofp32", "fptosi32"), ("ui", "u32", "uitofp32", "fptoui32"),
            ("l", "u64", "sitofp", "fptosi"), ("ul", "u64", "uitofp", "fptoui"),
        ):
            define(postfix + "2" + prefix, integer_to_float, precision, (kind,), precision)
            define(prefix + "2" + postfix + "z", float_to_integer, kind, (precision,), precision)
    define("f2d", "fpext", "f64", ("f32",), "f64", input_type="f32")
    define("d2f", "fptrunc", "f32", ("f64",), "f32", input_type="f64")
    return helpers
