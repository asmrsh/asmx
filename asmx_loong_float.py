"""Scalar LoongArch floating-point instructions and register aliases."""

import re

from asmx_frame import FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE, LOONG_SAVED_FPR

FPRS = {**{f"f{i}": i for i in range(32)}, **{f"fa{i}": i for i in range(8)},
        **{f"ft{i}": i + 8 for i in range(16)}, **{f"fs{i}": i + 24 for i in range(8)}}
BINARY = {"fadd": "fadd", "fsub": "fsub", "fmul": "fmul", "fdiv": "fdiv",
          "fmin": "minnum", "fmax": "maxnum", "fcopysign": "copysign"}
UNARY = {"fabs": "fabs", "fneg": "fneg", "fsqrt": "sqrt", "fmov": "fcopy", "frint": "roundeven"}
FUSED = {"fmadd", "fmsub", "fnmadd", "fnmsub"}
PREDICATES = {"af": "false", "un": "uno", "eq": "oeq", "ueq": "ueq",
              "lt": "olt", "ult": "ult", "le": "ole", "ule": "ule",
              "ne": "one", "or": "ord", "une": "une", "gt": "ogt", "ugt": "ugt",
              "ge": "oge", "uge": "uge"}
MEMORY = re.compile(r"(fld|fst)(x?)\.([sd])")
COMPARE = re.compile(r"fcmp\.[cs]([a-z]+)\.([sd])")
CONVERT = re.compile(r"(fcvt|ffint|ftint(?:rm|rp|rz|rne)?)\.([sdwl])\.([sdwl])")
ROUNDING = {"ftint": "roundeven", "ftintrne": "roundeven", "ftintrm": "floor", "ftintrp": "ceil", "ftintrz": None}


def fpr(text):
    if not text.startswith("$") or text[1:] not in FPRS:
        raise ValueError(f"invalid LoongArch floating register {text!r}")
    return f"freg{FPRS[text[1:]]}"


def condition(text):
    match = re.fullmatch(r"\$fcc([0-7])", text)
    if not match:
        raise ValueError(f"invalid LoongArch floating condition register {text!r}")
    return "fcc" + match[1]


def pack(lift, register, precision):
    if precision == "f32":
        return register + "_lo"
    return lift.value("or", register + "_lo", lift.value("shl", register + "_hi", 32))


def unpack(lift, register, precision, bits):
    lift.emit("mov32", register + "_lo", bits)
    if precision == "f64":
        lift.emit("lshr", register + "_hi", bits, 32)
    else:
        lift.emit("mov", register + "_hi", 0xffffffff)


def fp(lift, op, precision, *inputs, source=None):
    dest = f"$loong_{lift.line}_{len(lift.instructions)}"
    lift.emit(op, dest, *inputs, precision=precision, input_type=source)
    return dest


def floating_memory(lift, op, args, reg, operand, literal):
    match = MEMORY.fullmatch(op)
    if not match or len(args) != 3:
        return False
    direction, indexed, width = match.groups()
    number = fpr(args[0])
    precision = "f32" if width == "s" else "f64"
    operation = ("load" if direction == "fld" else "store") + ("32" if width == "s" else "64")
    ref, basis = lift.address_relocation(args[1], args[2]) if not indexed else (None, None)
    offset = 0
    if ref:
        if ref.kind == "loong_got":
            raise ValueError("LoongArch floating memory cannot load a GOT address")
        base = None
    elif indexed:
        base = lift.value("add", operand(args[1]), operand(args[2]))
    else:
        base = "sp" if reg(args[1]) == "sp" else operand(args[1])
        offset = literal(args[2])

    low = number + "_lo"
    if precision == "f64" and low in LOONG_SAVED_FPR and base == "sp":
        if direction == "fld":
            lift.emit(FRAME_PRESERVED_LOAD, low, offset, upper=number + "_hi", alignment=8)
        else:
            lift.emit(FRAME_PRESERVED_STORE, "", offset, low, number + "_hi", alignment=8)
    elif direction == "fld":
        bits = f"$loong_fp_load_{lift.line}"
        if ref:
            lift.emit("data_" + operation, bits, reference=ref, basis=basis)
        else:
            lift.memory(operation, bits, base, offset)
        unpack(lift, number, precision, bits)
    else:
        bits = pack(lift, number, precision)
        if ref:
            lift.emit("data_" + operation, "", bits, reference=ref, basis=basis)
        else:
            lift.memory(operation, bits, base, offset)
    return True


def copy_double(lift, target, source):
    if target != source:
        for half in ("_lo", "_hi"):
            lift.emit("copy_lane", target + half, source + half)


def select_register(lift, args):
    dest, zero, one = map(fpr, args[:3])
    selector = condition(args[3])
    if zero == one:
        copy_double(lift, dest, zero)
        return
    true_label = f"$loong_fsel_true_{lift.line}"
    end = f"$loong_fsel_end_{lift.line}"
    lift.emit("br", true_label, selector)
    copy_double(lift, dest, zero)
    lift.emit("jmp", end)
    lift.emit("label", true_label)
    copy_double(lift, dest, one)
    lift.emit("label", end)


def conversion(lift, match, args):
    op, output, input_kind = match.groups()
    dst, src = map(fpr, args)
    widths = {"s": "f32", "d": "f64"}
    if op == "fcvt" and output in widths and input_kind in widths and output != input_kind:
        from_type, to_type = widths[input_kind], widths[output]
        value = fp(lift, "fpext" if output == "d" else "fptrunc", to_type,
                   pack(lift, src, from_type), source=from_type)
    elif op == "ffint" and output in widths and input_kind in {"w", "l"}:
        to_type = widths[output]
        value = fp(lift, "sitofp32" if input_kind == "w" else "sitofp", to_type,
                   pack(lift, src, "f32" if input_kind == "w" else "f64"))
    elif op in ROUNDING and output in {"w", "l"} and input_kind in widths:
        from_type = widths[input_kind]
        bits = pack(lift, src, from_type)
        if rounding := ROUNDING[op]:
            bits = fp(lift, rounding, from_type, bits)
        value = fp(lift, "fptosi32" if output == "w" else "fptosi", from_type, bits)
        if output == "w":
            lift.emit("mov32", dst + "_lo", value)
            lift.emit("undef", dst + "_hi")
            return
        to_type = "f64"
    else:
        raise ValueError("unsupported LoongArch floating conversion")
    unpack(lift, dst, to_type, value)


def lift_float(lift, op, args, register, operand, literal):
    if floating_memory(lift, op, args, register, operand, literal):
        return True
    if (match := COMPARE.fullmatch(op)) and len(args) == 3:
        predicate = PREDICATES.get(match[1])
        if predicate is None:
            raise ValueError("unsupported LoongArch floating comparison")
        precision = "f32" if match[2] == "s" else "f64"
        inputs = [pack(lift, fpr(text), precision) for text in args[1:]]
        value = fp(lift, "fcmp_" + predicate, precision, *inputs)
        lift.emit("mov", condition(args[0]), value)
    elif op == "fsel" and len(args) == 4:
        select_register(lift, args)
    elif op in {"bceqz", "bcnez"} and len(args) == 2:
        reg = condition(args[0])
        pred = lift.value("eq", reg, 0) if op == "bceqz" else reg
        lift.branch(args[1], pred)
    elif op == "movgr2cf" and len(args) == 2:
        lift.emit("and", condition(args[0]), operand(args[1]), 1)
    elif op == "movcf2gr" and len(args) == 2:
        dest = operand(args[0])
        if dest:
            lift.emit("mov", dest, condition(args[1]))
    elif op in {"movgr2fr.w", "movgr2fr.d", "movgr2frh.w"} and len(args) == 2:
        dest, src = fpr(args[0]), operand(args[1])
        if op.endswith(".d"):
            unpack(lift, dest, "f64", src)
        elif op == "movgr2frh.w":
            lift.emit("mov32", dest + "_hi", src)
        else:
            lift.emit("mov32", dest + "_lo", src)
            lift.emit("undef", dest + "_hi")
    elif op in {"movfr2gr.s", "movfr2gr.d", "movfrh2gr.s"} and len(args) == 2:
        dest, src = operand(args[0]), fpr(args[1])
        if dest and op.endswith(".d"):
            lift.emit("mov", dest, pack(lift, src, "f64"))
        elif dest:
            lift.emit("mov32s", dest, src + ("_hi" if op == "movfrh2gr.s" else "_lo"))
    elif (match := CONVERT.fullmatch(op)) and len(args) == 2:
        conversion(lift, match, args)
    else:
        base, _, width = op.partition(".")
        if width not in {"s", "d"} or base not in BINARY.keys() | UNARY.keys() | FUSED:
            return False
        count = 2 if base in UNARY else 4 if base in FUSED else 3
        if len(args) != count:
            raise ValueError(f"invalid operands for LoongArch floating instruction {op}")
        precision = "f32" if width == "s" else "f64"
        dest = fpr(args[0])
        if base == "fmov" and precision == "f64":
            copy_double(lift, dest, fpr(args[1]))
            return True
        inputs = [pack(lift, fpr(arg), precision) for arg in args[1:]]
        if base in FUSED:
            if base.endswith("sub"):
                inputs[2] = fp(lift, "fneg", precision, inputs[2])
            value = fp(lift, "fma", precision, *inputs)
            if base.startswith("fn"):
                value = fp(lift, "fneg", precision, value)
        else:
            value = fp(lift, (BINARY | UNARY)[base], precision, *inputs)
        unpack(lift, dest, precision, value)
    return True
