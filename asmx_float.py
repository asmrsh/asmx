"""Lift scalar native floating-point instructions as IEEE-754 bit values."""

import re
import struct

from asmx_frame import STACK_ADJUST
from asmx_ir import FLAG_CONDITIONS, Instruction
from asmx_reloc import reference
from asmx_types import float_register

FP_BINARY = {"fadd", "fsub", "fmul", "fdiv"}
FP_UNARY = {"fneg", "fabs", "sqrt"}
RV_FLOAT = {
    **{f"f{i}": i for i in range(32)},
    **{f"fa{i}": 10 + i for i in range(8)},
    **{f"fs{i}": register for i, register in enumerate((8, 9, *range(18, 28)))},
    **{f"ft{i}": register for i, register in enumerate((*range(8), *range(28, 32)))},
}


X86_COMPARISONS = {
    "eq": "ueq", "ne": "one", "ult": "ult", "ule": "ule",
    "ugt": "ogt", "uge": "oge", "slt": False, "sge": True,
    "sle": "ueq", "sgt": "one", "uno": "uno", "ord": "ord",
}
X86_MASKS = dict(zip(("eq", "lt", "le", "unord", "neq", "nlt", "nle", "ord"),
                     ("oeq", "olt", "ole", "uno", "une", "uge", "ugt", "ord")))
VEX_MASK_NAMES = (
    "eq", "lt", "le", "unord", "neq", "nlt", "nle", "ord",
    "eq_uq", "nge", "ngt", "false", "neq_oq", "ge", "gt", "true",
    "eq_os", "lt_oq", "le_oq", "unord_s", "neq_us", "nlt_uq", "nle_uq", "ord_s",
    "eq_us", "nge_uq", "ngt_uq", "false_os", "neq_os", "ge_oq", "gt_oq", "true_us",
)
VEX_MASK_PREDICATES = tuple(X86_MASKS.values()) + ("ueq", "ult", "ule", "false", "one", "oge", "ogt", "true")
X86_FP_CONVERSIONS = {"cvtss2sd": ("f32", "f64", "fpext"), "cvtsd2ss": ("f64", "f32", "fptrunc")}
ARM_COMPARISONS = {
    "eq": "oeq", "ne": "une", "ult": "olt", "ule": "ole",
    "ugt": "ugt", "uge": "uge", "slt": "ult", "sle": "ule",
    "sgt": "ogt", "sge": "oge", "mi": "olt", "pl": "uge",
    "vs": "uno", "vc": "ord",
}


def floating_flags(line, scalar, left, right, predicates):
    instructions = []
    for condition in sorted(FLAG_CONDITIONS):
        predicate = predicates.get(condition)
        dest = f"flags_{condition}"
        if isinstance(predicate, str):
            instructions.append(fp(line, "fcmp_" + predicate, dest, (left, right), scalar))
        elif predicate is not None:
            instructions.append(Instruction(line, "mov", dest, (int(predicate),)))
        else:
            instructions.append(Instruction(line, "undef", dest))
    return instructions


def fp(line, op, dest, args, precision, source=None, abi=None):
    return Instruction(line, op, dest, tuple(args), precision=precision, input_type=source,
                       nanbox=abi == "riscv64")


def x86_aliases(line, register, scalar, clear=False):
    prefix = register.rsplit("_", 1)[0]
    if scalar == "f64":
        updates = [Instruction(line, "mov32", prefix + "_f32", (register,))]
    elif clear:
        updates = [Instruction(line, "mov32", prefix + "_lo", (register,))]
    else:
        low, upper = prefix + "_lo", "$xmm_saved_bits"
        updates = [Instruction(line, "and", upper, (low, 0xffffffff00000000), propagate_undefined=True),
                   Instruction(line, "or", low, (upper, register), propagate_undefined=True)]
    if clear:
        updates.append(Instruction(line, "mov", prefix + "_hi", (0,)))
    return updates


def xmm(token, scalar):
    match = re.fullmatch(r"%xmm(1[0-5]|[0-9])", token)
    if not match:
        raise ValueError(f"expected SSE register, got {token!r}")
    return float_register("x86_64", int(match[1]), scalar)


def arm_fp(token, scalar=None):
    match = re.fullmatch(r"([sd])(3[01]|[12][0-9]|[0-9])", token)
    if not match:
        raise ValueError(f"expected AArch64 scalar floating register, got {token!r}")
    kind = "f32" if match[1] == "s" else "f64"
    if scalar and scalar != kind:
        raise ValueError("AArch64 floating operands must have the same precision")
    return float_register("aarch64", int(match[2]), kind), kind


def rv_fp(token):
    if token not in RV_FLOAT:
        raise ValueError(f"expected RV64 floating register, got {token!r}")
    return f"freg{RV_FLOAT[token]}"


def memory(line, operation, register, address, address_parser, frame_access, abi):
    if abi == "x86_64" and address.endswith("(%rip)"):
        ref = reference(address.removesuffix("(%rip)"))
        if operation.startswith("load"):
            return Instruction(line, "data_" + operation, register, reference=ref)
        return Instruction(line, "data_" + operation, "", (register,), reference=ref)
    base, displacement = address_parser(address)
    if base == "sp":
        return frame_access(abi, line, operation, register, displacement)
    if operation.startswith("load"):
        return Instruction(line, operation, register, (base, displacement))
    return Instruction(line, operation, "", (base, displacement, register))


def vex_predicate(name, immediate=None):
    # Selectors 16–31 repeat the boolean relations with different exception behavior.
    if immediate is None:
        return VEX_MASK_PREDICATES[VEX_MASK_NAMES.index(name) & 15] if name in VEX_MASK_NAMES else None
    index = vex_imm8(immediate)
    return VEX_MASK_PREDICATES[index & 15]


def vex_imm8(token):
    if not re.fullmatch(r"\$[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)", token):
        raise ValueError("expected an 8-bit AVX immediate")
    text = token[1:]
    result = int(text, 16 if text.lstrip("+-").lower().startswith("0x") else 10)
    if not -128 <= result <= 255:
        raise ValueError("expected an 8-bit AVX immediate")
    return result


def vex_scalar_aliases(line, dest, scalar, merge):
    low = xmm(dest, "f64")
    high = low.removesuffix("_lo") + "_hi"
    merge_low = xmm(merge, "f64")
    merge_high = merge_low.removesuffix("_lo") + "_hi"
    copy_high = [Instruction(line, "copy_lane", high, (merge_high,))] if high != merge_high else []
    if scalar == "f64" or dest == merge:
        return [*x86_aliases(line, xmm(dest, scalar), scalar), *copy_high]
    upper = "$xmm_vex_upper_bits"
    return [
        Instruction(line, "and", upper, (merge_low, 0xffffffff00000000), propagate_undefined=True),
        Instruction(line, "or", low, (upper, xmm(dest, scalar)), propagate_undefined=True),
        *copy_high,
    ]


def vex_fma_operands(order, target, middle, right):
    return {"132": (target, right, middle), "213": (middle, target, right),
            "231": (middle, right, target)}[order]


def x86_vex_scalar(op, args, line, access, indirect, reg64, reg32):
    # The low scalar and the independently merged XMM bits have separate IR aliases.
    prep = []

    def read(token, scalar, register=None, width=None):
        if not indirect(token):
            return register(token) if register else xmm(token, scalar)
        width = width or (32 if scalar == "f32" else 64)
        prep.extend(access(f"load{width}", "$vex_fp_memory", token))
        return "$vex_fp_memory"

    fma = re.fullmatch(r"v(fmadd|fmsub|fnmadd|fnmsub)(132|213|231)s([sd])", op)
    convert_int = re.fullmatch(r"vcvtsi2s([sd])([ql]?)", op)
    convert_rounded = re.fullmatch(r"vcvts([sd])2si([ql]?)", op)
    convert_float = X86_FP_CONVERSIONS.get(op[1:])
    simple = re.fullmatch(r"v(mov|add|sub|mul|div|min|max|sqrt|round)s([sd])", op)
    compare = re.fullmatch(r"vcmp([a-z_]*)s([sd])", op)
    if convert_rounded and len(args) == 2:
        scalar = "f32" if convert_rounded[1] == "s" else "f64"
        source, dest = args
        width32 = convert_rounded[2] == "l" or not convert_rounded[2] and (dest.startswith("%e") or dest.endswith("d"))
        reg = (reg32 if width32 else reg64)(dest)
        value = read(source, scalar)
        rounded = "$vex_fp_rounded"
        return [*prep, fp(line, "roundeven", rounded, (value,), scalar),
                fp(line, "fptosi32" if width32 else "fptosi", reg, (rounded,), scalar)]
    if not (fma or convert_int or convert_float or simple or compare) or len(args) not in {3, 4}:
        return []

    immediate = None
    if len(args) == 4:
        immediate, *args = args
        if not (simple and simple[1] == "round" or compare and not compare[1]):
            return []
    source, merge, dest = args
    if fma:
        scalar = "f32" if fma[3] == "s" else "f64"
        target, middle = xmm(dest, scalar), xmm(merge, scalar)
        right = read(source, scalar)
        left, right, addend = vex_fma_operands(fma[2], target, middle, right)
        sign = 1 << (31 if scalar == "f32" else 63)
        if fma[1].startswith("fn"):
            prep.append(Instruction(line, "xor", "$vex_neg_product", (left, sign)))
            left = "$vex_neg_product"
        if fma[1].endswith("sub"):
            prep.append(Instruction(line, "xor", "$vex_neg_addend", (addend, sign)))
            addend = "$vex_neg_addend"
        return [*prep, fp(line, "fma", target, (left, right, addend), scalar),
                *x86_aliases(line, target, scalar)]
    if convert_int:
        scalar = "f32" if convert_int[1] == "s" else "f64"
        suffix = convert_int[2]
        if not suffix and indirect(source):
            raise ValueError("integer-to-float memory operands require an explicit x86 operand size")
        narrow = suffix == "l" or not suffix and (source.startswith("%e") or source.endswith("d"))
        value = read(source, scalar, reg32 if narrow else reg64, 32 if narrow else 64)
        inst = fp(line, "sitofp32" if narrow else "sitofp", xmm(dest, scalar), (value,), scalar, "u64")
    elif convert_float:
        incoming, scalar, kind = convert_float
        value = read(source, incoming)
        inst = fp(line, kind, xmm(dest, scalar), (value,), scalar, incoming)
    else:
        scalar = "f32" if (simple or compare)[2] == "s" else "f64"
        target = xmm(dest, scalar)
        value = read(source, scalar)
        if compare:
            predicate = vex_predicate(compare[1], immediate)
            if predicate is None:
                return []
            cmp = "$vex_fp_cmp"
            prep.append(fp(line, "fcmp_" + predicate, cmp, (xmm(merge, scalar), value), scalar))
            inst = Instruction(line, "sub32" if scalar == "f32" else "sub", target, (0, cmp))
        elif simple[1] == "mov":
            if indirect(source):
                raise ValueError("three-operand scalar AVX move requires register operands")
            inst = Instruction(line, "mov", target, (value,))
        elif simple[1] == "round":
            if immediate is None:
                return []
            selector = vex_imm8(immediate)
            mode = 0 if selector & 4 else selector & 3
            inst = fp(line, ("roundeven", "floor", "ceil", "trunc")[mode], target, (value,), scalar)
        elif simple[1] == "sqrt":
            inst = fp(line, "sqrt", target, (value,), scalar)
        else:
            inst = fp(line, "f" + simple[1], target, (xmm(merge, scalar), value), scalar)
    return [*prep, inst, *vex_scalar_aliases(line, dest, scalar, merge)]


def x86_float(op, args, line, x86_address, frame_access, reg64, reg32, *, load_store=None, mode32=False):
    def access(operation, register, token):
        if load_store:
            return load_store(operation, register, token)
        return [memory(line, operation, register, token, x86_address, frame_access, "x86_64")]

    def indirect(token):
        return not token.startswith(("%", "$")) or token.startswith("%gs:") if mode32 else "(" in token

    if op.startswith("v") and not mode32:
        if len(args) == 2 and (op in {"vmovd", "vmovq", "vcomiss", "vcomisd", "vucomiss", "vucomisd"}
                               or re.fullmatch(r"vcvtts[sd]2si[ql]?", op)
                               or op in {"vmovss", "vmovsd"} and any(indirect(arg) for arg in args)):
            op = op[1:]
        else:
            return x86_vex_scalar(op, args, line, access, indirect, reg64, reg32)

    predicate = re.fullmatch(r"cmp(eq|lt|le|unord|neq|nlt|nle|ord)s([sd])", op)
    if op in {"cmpss", "cmpsd"} and len(args) == 3 and args[0].startswith("$"):
        token = args[0][1:]
        index = int(token, 16 if token.lstrip("+-").lower().startswith("0x") else 10)
        if not 0 <= index <= 255:
            raise ValueError("expected an 8-bit SSE comparison immediate")
        op = "cmp" + tuple(X86_MASKS)[index & 7] + op[-2:]
        predicate = re.fullmatch(r"cmp(eq|lt|le|unord|neq|nlt|nle|ord)s([sd])", op)
        args = args[1:]
    if len(args) != 2:
        return []
    source, dest = args
    if op in {"xorps", "xorpd", "pxor"} and source == dest and dest.startswith("%xmm"):
        target = xmm(dest, "f64")
        return [Instruction(line, "mov", target, (0,)), *x86_aliases(line, target, "f64", clear=True)]
    if op in {"movd", "movq"} and any(arg.startswith("%xmm") for arg in args):
        scalar = "f32" if op == "movd" else "f64"
        register = reg32 if scalar == "f32" else reg64
        narrow = "mov32" if scalar == "f32" else "mov"
        if dest.startswith("%xmm"):
            target = xmm(dest, scalar)
            width = "32" if scalar == "f32" else "64"
            if indirect(source):
                values = access("load" + width, target, source)
            else:
                values = [Instruction(line, narrow, target, (xmm(source, scalar) if source.startswith("%xmm") else register(source),))]
            return [*values, *x86_aliases(line, target, scalar, clear=True)]
        if indirect(dest):
            width = "32" if scalar == "f32" else "64"
            return access("store" + width, xmm(source, scalar), dest)
        return [Instruction(line, narrow, register(dest), (xmm(source, scalar),))]
    compare = re.fullmatch(r"(?:u)?comis([sd])", op)
    if compare:
        scalar = "f32" if compare[1] == "s" else "f64"
        target = xmm(dest, scalar)
        if indirect(source):
            width = "32" if scalar == "f32" else "64"
            return [*access("load" + width, "fp_memory", source),
                    *floating_flags(line, scalar, target, "fp_memory", X86_COMPARISONS)]
        return floating_flags(line, scalar, target, xmm(source, scalar), X86_COMPARISONS)
    conversion = X86_FP_CONVERSIONS
    trunc = re.fullmatch(r"cvtts([sd])2si([ql]?)", op)
    if trunc:
        scalar = "f32" if trunc[1] == "s" else "f64"
        width32 = trunc[2] == "l" or not trunc[2] and (dest.startswith("%e") or dest.endswith("d"))
        reg = (reg32 if width32 else reg64)(dest)
        prep = []
        if indirect(source):
            width = 32 if scalar == "f32" else 64
            prep.extend(access(f"load{width}", "fp_memory", source))
            value = "fp_memory"
        else:
            value = xmm(source, scalar)
        return [*prep, fp(line, "fptosi32" if width32 else "fptosi", reg, (value,), scalar)]
    int_match = re.fullmatch(r"cvtsi2s([sd])([ql]?)", op)
    if int_match:
        scalar = "f32" if int_match[1] == "s" else "f64"
        width = 64 if int_match[2] == "q" or not int_match[2] and not source.startswith("%e") and not source.endswith("d") else 32
        if not int_match[2] and indirect(source) and not mode32:
            raise ValueError("integer-to-float memory operands require an explicit x86 operand size")
        if mode32 and not int_match[2]:
            width = 32
        target = xmm(dest, scalar)
        prep = []
        if indirect(source):
            prep.extend(access(f"load{width}", "fp_memory", source))
            value = "fp_memory"
        else:
            value = (reg64 if width == 64 else reg32)(source)
        op = "sitofp" if width == 64 else "sitofp32"
        return [*prep, fp(line, op, target, (value,), scalar, "u64"), *x86_aliases(line, target, scalar)]
    if predicate:
        source_type = scalar = "f32" if predicate[2] == "s" else "f64"
        operation = "cmp_mask"
    elif op in conversion:
        source_type, scalar, operation = conversion[op]
    else:
        match = re.fullmatch(r"(mov|add|sub|mul|div|min|max|sqrt)s([sd])", op)
        if not match:
            return []
        source_type = scalar = "f32" if match[2] == "s" else "f64"
        operation = "f" + match[1] if match[1] not in {"mov", "sqrt"} else match[1]
    if operation == "mov" and indirect(dest):
        width = "32" if scalar == "f32" else "64"
        return access("store" + width, xmm(source, scalar), dest)
    target = xmm(dest, scalar)
    if operation == "mov" and indirect(source):
        width = "32" if scalar == "f32" else "64"
        return [*access("load" + width, target, source), *x86_aliases(line, target, scalar, clear=True)]
    prep = []
    if indirect(source):
        width = "32" if source_type == "f32" else "64"
        prep.extend(access("load" + width, "fp_memory", source))
        value = "fp_memory"
    else:
        value = xmm(source, source_type)
    operands = (target, value) if operation in FP_BINARY | {"fmin", "fmax"} else (value,)
    if operation == "cmp_mask":
        test = "$x86_mask"
        prep.append(fp(line, "fcmp_" + X86_MASKS[predicate[1]], test, (target, value), scalar))
        lifted = Instruction(line, "sub32" if scalar == "f32" else "sub", target, (0, test))
    elif operation == "mov":
        lifted = Instruction(line, "mov", target, operands)
    else:
        lifted = fp(line, operation, target, operands, scalar, source_type)
    return [*prep, lifted, *x86_aliases(line, target, scalar)]


def arm_float(op, args, line, address_parser, frame_access, integer, literal, conditions):
    if op in {"fcmp", "fcmpe"} and len(args) == 2:
        left, scalar = arm_fp(args[0])
        if args[1].startswith("#"):
            if float(args[1][1:]) != 0:
                raise ValueError("AArch64 fcmp immediate must be zero")
            right = 0
        else:
            right = arm_fp(args[1], scalar)[0]
        return floating_flags(line, scalar, left, right, ARM_COMPARISONS)
    if op == "fcsel" and len(args) == 4:
        dest, scalar = arm_fp(args[0])
        left, right = (arm_fp(token, scalar)[0] for token in args[1:3])
        condition = conditions.get(args[3])
        if condition is None:
            raise ValueError(f"unsupported floating condition {args[3]}")
        return [Instruction(line, "select32" if scalar == "f32" else "select",
                            dest, ("flags_" + condition, left, right))]
    if op == "fcvt" and len(args) == 2:
        dest, scalar = arm_fp(args[0])
        source, from_type = arm_fp(args[1])
        if from_type == scalar:
            raise ValueError("fcvt requires different scalar precisions")
        return [fp(line, "fpext" if scalar == "f64" else "fptrunc", dest, (source,), scalar, from_type)]
    if op in {"scvtf", "ucvtf"} and len(args) == 2 and args[1].startswith(("x", "w")):
        dest, scalar = arm_fp(args[0])
        operation = "sitofp" if op == "scvtf" else "uitofp"
        if args[1].startswith("w"):
            operation += "32"
        return [fp(line, operation, dest, (integer(args[1]),), scalar, "u64")]
    if op in {"fcvtzs", "fcvtzu"} and len(args) == 2 and args[0].startswith(("x", "w")):
        dest = integer(args[0])
        source, scalar = arm_fp(args[1])
        operation = "fptosi" if op == "fcvtzs" else "fptoui"
        if args[0].startswith("w"):
            operation += "32"
        return [fp(line, operation, dest, (source,), scalar)]
    if op == "fmov" and len(args) == 2:
        left, right = args
        if left.startswith(("x", "w")):
            source, scalar = arm_fp(right)
            return [Instruction(line, "mov32" if scalar == "f32" else "mov", integer(left), (source,))]
        dest, scalar = arm_fp(left)
        if right.startswith("#"):
            text = right[1:]
            try:
                immediate = float.fromhex(text) if "0x" in text.lower() else float(text)
                value = int.from_bytes(struct.pack("<f" if scalar == "f32" else "<d", immediate), "little")
            except (OverflowError, ValueError) as error:
                raise ValueError(f"invalid AArch64 floating literal: {right}") from error
        else:
            value = integer(right) if right.startswith(("x", "w")) else arm_fp(right, scalar)[0]
        return [Instruction(line, "mov32" if scalar == "f32" else "mov", dest, (value,))]
    if op in FP_BINARY | {"fsqrt", "fabs", "fneg", "fmadd"}:
        count = 4 if op == "fmadd" else 3 if op in FP_BINARY else 2
        if len(args) != count:
            return []
        dest, scalar = arm_fp(args[0])
        sources = tuple(arm_fp(token, scalar)[0] for token in args[1:])
        operation = {"fsqrt": "sqrt", "fmadd": "fma"}.get(op, op)
        return [fp(line, operation, dest, sources, scalar)]
    if op not in {"ldr", "ldur", "str", "stur", "ldp", "stp"} or not args or not re.fullmatch(r"[sd][0-9]+", args[0]):
        return []
    pair = op in {"ldp", "stp"}
    count = 2 if pair else 1
    regs = [arm_fp(arg) for arg in args[:count]]
    if len(args) not in {count + 1, count + 2} or any(reg[1] != regs[0][1] for reg in regs):
        raise ValueError("invalid scalar floating memory operands")
    address = args[count]
    postindex = args[count + 1:]
    preindex = address.endswith("!")
    base, displacement = address_parser(address.removesuffix("!"))
    result = []
    if preindex or postindex:
        if base != "sp" or preindex and postindex:
            raise ValueError("scalar floating writeback requires the stack pointer")
        if preindex:
            result.append(Instruction(line, STACK_ADJUST, "", (-displacement,)))
            displacement = 0
    operation = "load" if op.startswith("ld") else "store"
    width = 32 if regs[0][1] == "f32" else 64
    if pair and base not in {"sp", "x29"}:
        raise ValueError("scalar floating pair requires a stack or frame pointer")
    for i, (dest, _) in enumerate(regs):
        offset = displacement + i * (width // 8)
        memop = f"{operation}{width}"
        if base == "sp" or pair:
            result.append(frame_access("aarch64", line, memop, dest, offset, basis=None if base == "sp" else base))
        elif operation == "load":
            result.append(Instruction(line, memop, dest, (base, offset)))
        else:
            result.append(Instruction(line, memop, "", (base, offset, dest)))
    if postindex:
        result.append(Instruction(line, STACK_ADJUST, "", (-literal(postindex[0], "#"),)))
    return result


def rv_float(op, args, line, address_parser, frame_access, integer, abi="riscv64"):
    if op in {"flw", "fld", "fsw", "fsd"} and len(args) == 2:
        dest = rv_fp(args[0])
        width = 32 if op.endswith("w") else 64
        load = op.startswith("fl")
        operation = ("load" if load else "store") + str(width)
        inst = memory(line, operation, dest, args[1], address_parser, frame_access, abi)
        return [inst, Instruction(line, "or", dest, (dest, 0xFFFFFFFF00000000))] if load and width == 32 else [inst]
    if op in {"fmv.x.d", "fmv.x.w", "fmv.d.x", "fmv.w.x"} and len(args) == 2:
        _, result, source = op.split(".")
        if result == "x":
            return [Instruction(line, "mov32" if source == "w" and abi == "riscv32" else "mov32s" if source == "w" else "mov", integer(args[0]), (rv_fp(args[1]),))]
        dest = rv_fp(args[0])
        if result == "w":
            return [Instruction(line, "mov32", dest, (integer(args[1]),)),
                    Instruction(line, "or", dest, (dest, 0xFFFFFFFF00000000))]
        return [Instruction(line, "mov", dest, (integer(args[1]),))]
    if op in {"fcvt.d.s", "fcvt.s.d"} and len(args) in {2, 3}:
        if len(args) == 3 and args[2] not in {"rne", "dyn"}:
            raise ValueError("unsupported RV floating rounding mode")
        scalar = "f64" if op == "fcvt.d.s" else "f32"
        source = "f32" if scalar == "f64" else "f64"
        return [fp(line, "fpext" if scalar == "f64" else "fptrunc", rv_fp(args[0]), (rv_fp(args[1]),),
                   scalar, source, "riscv64")]
    trunc = re.fullmatch(r"fcvt\.(w|wu|l|lu)\.([sd])", op)
    if trunc:
        if len(args) != 3 or args[2] != "rtz":
            raise ValueError("RV floating-to-integer conversion requires rtz")
        kind = "fptoui" if trunc[1].endswith("u") else "fptosi"
        if trunc[1].startswith("w"):
            kind += "32"
        scalar = "f32" if trunc[2] == "s" else "f64"
        return [fp(line, kind, integer(args[0]), (rv_fp(args[1]),), scalar, abi="riscv64")]
    cast = re.fullmatch(r"fcvt\.([sd])\.(w|wu|l|lu)", op)
    if cast and len(args) in {2, 3}:
        if len(args) == 3 and args[2] not in {"rne", "dyn"}:
            raise ValueError("unsupported RV floating rounding mode")
        operation = "uitofp" if cast[2].endswith("u") else "sitofp"
        if cast[2].startswith("w"):
            operation += "32"
        scalar = "f32" if cast[1] == "s" else "f64"
        return [fp(line, operation, rv_fp(args[0]), (integer(args[1]),), scalar, "u64", "riscv64")]
    match = re.fullmatch(r"(fadd|fsub|fmul|fdiv|fsqrt|fabs|fneg|fmadd|fmv|feq|flt|fle)\.([sd])", op)
    if not match:
        return []
    operation, precision = match.groups()
    scalar = "f32" if precision == "s" else "f64"
    operation = {"fsqrt": "sqrt", "fmadd": "fma", "fmv": "fcopy",
                 "feq": "fcmpeq", "flt": "fcmplt", "fle": "fcmple"}.get(operation, operation)
    comparison = operation.startswith("fcmp")
    count = 4 if operation == "fma" else 3 if operation in FP_BINARY or comparison else 2
    if len(args) == count + 1 and args[-1] in {"rne", "dyn"} and operation in FP_BINARY | {"fma", "sqrt"}:
        args = args[:-1]
    if len(args) != count:
        raise ValueError("unsupported RV floating operands or rounding mode")
    dest = integer(args[0]) if comparison else rv_fp(args[0])
    return [fp(line, operation, dest, tuple(map(rv_fp, args[1:])), scalar, abi="riscv64")]
