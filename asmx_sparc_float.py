"""SPARC V9 scalar floating-point instructions and register aliases."""

import re


FP_TYPES = {"f32", "f64"}
FPRS = tuple(f"f{i}" for i in range(64))
FCC = tuple(f"fcc{i}" for i in range(4))
FCC_MATCHES = {
    "n": (), "ne": (1, 2, 3), "lg": (1, 2), "ul": (1, 3), "l": (1,), "ug": (2, 3),
    "g": (2,), "u": (3,), "a": (0, 1, 2, 3), "e": (0,), "ue": (0, 3), "ge": (0, 2),
    "uge": (0, 2, 3), "le": (0, 1), "ule": (0, 1, 3), "o": (0, 1, 2),
}
FCC_MATCHES.update(z=FCC_MATCHES["e"], nz=FCC_MATCHES["ne"])
PRECISION = {"s": "f32", "d": "f64", "i": "f32", "x": "f64"}
ARITHMETIC = re.compile(r"f(add|sub|mul|div|sqrt|abs|neg|mov)([sd])")
CONVERSION = re.compile(r"f([sdix])to([sdix])")
COMPARE = re.compile(r"fcmpe?([sd])")
CONDITIONAL_MOVE = re.compile(r"fmov(r?)([sd])([a-z]+)")


def fpr(text, precision):
    if not re.fullmatch(r"%f[0-9]+", text):
        raise ValueError(f"expected SPARC floating register, got {text}")
    number = int(text[2:])
    if precision == "f32" and number < 32 or precision == "f64" and number < 64 and number % 2 == 0:
        return number
    raise ValueError(f"invalid SPARC {precision} register {text}")


def read(lift, number, precision):
    first = FPRS[number]
    if precision == "f32":
        return first
    high = lift.value("shl", first, 32)
    return lift.value("or", high, FPRS[number + 1])


def write(lift, number, precision, value):
    first = FPRS[number]
    if precision == "f32":
        lift.emit("mov32", first, value)
    else:
        high = lift.value("lshr", value, 32)
        lift.emit("mov32", FPRS[number + 1], value)
        lift.emit("mov", first, high)


def predicate(lift, condition, cc):
    if cc[1:] not in FCC or condition not in FCC_MATCHES:
        raise ValueError("invalid SPARC floating condition or condition-code register")
    values = FCC_MATCHES[condition]
    if len(values) in {0, 4}:
        return int(len(values) == 4)
    if len(values) == 3:
        missing, = set(range(4)) - set(values)
        return lift.value("ne", cc[1:], missing)
    first, *second = (lift.value("eq", cc[1:], value) for value in values)
    return lift.value("or", first, second[0]) if second else first


def read_operand(lift, operand, precision):
    return read(lift, fpr(operand, precision), precision)


def memory(lift, op, args):
    if len(args) != 2 or op not in {"ld", "ldd", "st", "std"}:
        return False
    load = op.startswith("ld")
    operand = args[1] if load else args[0]
    if not operand.startswith("%f") or operand == "%fp":
        return False
    precision = "f64" if op in {"ldd", "std"} else "f32"
    number = fpr(operand, precision)
    width = precision[1:]
    if load:
        value = lift.temp()
        lift.memory("load" + width, args, value)
        write(lift, number, precision, value)
    else:
        lift.memory("store" + width, args, read(lift, number, precision))
    return True


def convert(lift, source, target, args):
    if source == target or source in "ix" and target in "ix" or len(args) != 2:
        raise ValueError("invalid SPARC floating conversion")
    source_type, target_type = PRECISION[source], PRECISION[target]
    value = read_operand(lift, args[0], source_type)
    if source in "ix":
        result = lift.value("sitofp32" if source == "i" else "sitofp", value, precision=target_type)
    elif target in "ix":
        result = lift.value("fptosi32" if target == "i" else "fptosi", value, precision=source_type)
    else:
        result = lift.value("fpext" if source == "s" else "fptrunc", value,
                            precision=target_type, input_type=source_type)
    write(lift, fpr(args[1], target_type), target_type, result)


def instruction(lift, op, args, register_conditions):
    if memory(lift, op, args):
        return True
    if match := ARITHMETIC.fullmatch(op):
        action, size = match.groups()
        precision = PRECISION[size]
        count = 3 if action in {"add", "sub", "mul", "div"} else 2
        if len(args) != count:
            raise ValueError(f"invalid operands for {op}")
        values = [read_operand(lift, operand, precision) for operand in args[:-1]]
        operation = {"abs": "fabs", "neg": "fneg", "sqrt": "sqrt"}.get(action, "f" + action)
        result = values[0] if action == "mov" else lift.value(operation, *values, precision=precision)
        write(lift, fpr(args[-1], precision), precision, result)
    elif op == "fsmuld" and len(args) == 3:
        values = [lift.value("fpext", read_operand(lift, arg, "f32"), precision="f64", input_type="f32")
                  for arg in args[:2]]
        write(lift, fpr(args[2], "f64"), "f64", lift.value("fmul", *values, precision="f64"))
    elif match := CONVERSION.fullmatch(op):
        convert(lift, *match.groups(), args)
    elif match := COMPARE.fullmatch(op):
        if len(args) == 2:
            args = ["%fcc0", *args]
        if len(args) != 3 or args[0] not in {"%" + cc for cc in FCC}:
            raise ValueError("invalid SPARC floating comparison operands")
        precision = PRECISION[match[1]]
        left, right = (read_operand(lift, operand, precision) for operand in args[1:])
        less, greater, equal = (lift.value("fcmp_" + pred, left, right, precision=precision)
                                for pred in ("olt", "ogt", "oeq"))
        relation = lift.value("select", equal, 0, 3)
        relation = lift.value("select", greater, 2, relation)
        lift.emit("select", args[0][1:], less, 1, relation)
    elif match := CONDITIONAL_MOVE.fullmatch(op):
        if len(args) != 3:
            raise ValueError(f"invalid operands for {op}")
        register, size, condition = match.groups()
        precision = PRECISION[size]
        if register:
            if condition not in register_conditions:
                raise ValueError(f"invalid register predicate for {op}")
            pred = lift.value(register_conditions[condition], lift.reg(args[0]), 0)
        else:
            pred = lift.condition(condition, args[0])
        src, dst = map(lambda arg: fpr(arg, precision), args[1:])
        incoming = read(lift, src, precision)
        previous = read(lift, dst, precision)
        write(lift, dst, precision, lift.value("select", pred, incoming, previous))
    else:
        return False
    return True
