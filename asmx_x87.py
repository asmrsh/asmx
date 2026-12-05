"""Lift the i386 x87 register stack without rounding intermediates to binary64."""

import re

EVAL = {name: code for code, name in enumerate((
    "from32", "from64", "to32", "to64", "add", "sub", "mul", "div",
    "compare", "sqrt", "from_int", "trunc32", "trunc64",
))}
CONDITIONS = {
    "b": "b", "e": "e", "be": "be", "u": "p",
    "nb": "ae", "ne": "ne", "nbe": "a", "nu": "np",
}


def st(token):
    match = re.fullmatch(r"%st(?:\(([0-7])\))?", token)
    return int(match[1] or 0) if match else None


def slot(index):
    return f"x87_st{index}_significand", f"x87_st{index}_sign_exp"


def use(lift, index):
    lift.emit("x87_depth", "", index + 1, 0)
    return slot(index)


def move(lift, destination, value, op="mov"):
    for dst, src in zip(destination, value, strict=True):
        lift.emit(op, dst, src)


def push(lift, value):
    temp = tuple(lift.value("mov", operand) for operand in value)
    lift.emit("x87_depth", "", 0, 1)
    for i in range(7, 0, -1):
        move(lift, slot(i), slot(i - 1), "copy_lane")
    move(lift, slot(0), temp)


def pop(lift):
    lift.emit("x87_depth", "", 1, -1)
    for i in range(7):
        move(lift, slot(i), slot(i + 1), "copy_lane")
    for reg in slot(7):
        lift.emit("undef", reg)


def evaluate(lift, operation, left, right=(0, 0), pair=True):
    args = (EVAL[operation], *left, *right)
    if not pair:
        return lift.value("x87_eval", *args)
    high = f"$x87_high_{lift.line}_{len(lift.code)}"
    low = lift.value("x87_eval", *args, extra_outputs=(high,))
    return low, high


def from_abi(lift, kind, value):
    push(lift, evaluate(lift, "from" + kind[1:], (value, 0)))


def to_abi(lift, kind):
    return evaluate(lift, "to" + kind[1:], use(lift, 0), pair=False)


def compare(lift, left, right):
    flags = evaluate(lift, "compare", left, right, pair=False)
    for flag, bit in (("carry", 0), ("zero", 1), ("parity", 2)):
        lift.emit("and", "i386_" + flag, lift.value("lshr", flags, bit), 1)
    for flag in ("sign", "overflow"):
        lift.emit("mov", "i386_" + flag, 0)


def arithmetic(lift, op, args):
    match = re.fullmatch(r"f(add|subr?|mul|divr?)([slp]?)", op)
    if not match:
        return False
    operation, form = match.groups()
    reverse = operation.endswith("r")
    operation = operation.removesuffix("r")
    if form in {"s", "l"} and len(args) == 1 and st(args[0]) is None:
        width = 32 if form == "s" else 64
        operand = f"$x87_arg_{lift.line}"
        lift.memory(f"load{width}", operand, args[0])
        other = evaluate(lift, f"from{width}", (operand, 0))
        destination = 0
    elif form in {"", "p"} and len(args) in {0, 1, 2}:
        if not args:
            if form != "p":
                return False
            source, destination = 0, 1
        elif len(args) == 1:
            source, destination = (0, st(args[0])) if form == "p" else (st(args[0]), 0)
        else:
            source, destination = map(st, args)
        if None in (source, destination) or 0 not in (source, destination) or (form == "p" and source != 0):
            return False
        other = use(lift, source)
        # GNU AT&T reverses the names of noncommutative forms whose destination is ST(i).
        if destination and operation in {"sub", "div"}:
            reverse = not reverse
    else:
        return False
    current = use(lift, destination)
    left, right = (other, current) if reverse else (current, other)
    move(lift, slot(destination), evaluate(lift, operation, left, right))
    if form == "p":
        pop(lift)
    return True


def instruction(lift, op, args):
    if op in {"fldz", "fld1"} and not args:
        push(lift, (0, 0) if op == "fldz" else (1 << 63, 0x3fff))
    elif op == "fld" and len(args) == 1 and (reg := st(args[0])) is not None:
        push(lift, use(lift, reg))
    elif op in {"fldt", "fstpt"} and len(args) == 1:
        address = args[0]
        if op == "fldt":
            low, high = f"$x87_load_{lift.line}", f"$x87_load_high_{lift.line}"
            lift.memory("load64", low, address)
            lift.memory("load16", high, address, displacement=8)
            push(lift, (low, high))
        else:
            low, high = use(lift, 0)
            lift.memory("store64", low, address)
            lift.memory("store16", high, address, displacement=8)
            pop(lift)
    elif op in {"flds", "fldl", "filds", "fildl", "fildll", "fildq"} and len(args) == 1:
        integer = op.startswith("fi")
        width = (16 if op == "filds" else 32 if op == "fildl" else 64) if integer else (32 if op == "flds" else 64)
        value = f"$x87_load_{lift.line}"
        lift.memory(f"load{width}", value, args[0])
        if integer and width < 64:
            value = lift.extend(value, width)
        push(lift, evaluate(lift, "from_int" if integer else f"from{width}", (value, 0)))
    elif op in {"fst", "fstp"} and len(args) == 1 and (reg := st(args[0])) is not None:
        value = use(lift, 0)
        use(lift, reg)
        move(lift, slot(reg), value)
        if op == "fstp":
            pop(lift)
    elif op in {"fsts", "fstl", "fstps", "fstpl", "fisttpl", "fisttpll", "fisttpq"} and len(args) == 1:
        width = 32 if op in {"fsts", "fstps", "fisttpl"} else 64
        value = evaluate(lift, ("trunc" if op.startswith("fi") else "to") + str(width), use(lift, 0), pair=False)
        lift.memory(f"store{width}", value, args[0])
        if "p" in op:
            pop(lift)
    elif op == "fxch" and (not args or len(args) == 1 and st(args[0]) is not None):
        reg = st(args[0]) if args else 1
        other = use(lift, reg)
        current = tuple(lift.value("mov", value) for value in use(lift, 0))
        move(lift, slot(0), other)
        move(lift, slot(reg), current)
    elif op in {"fabs", "fchs", "fsqrt"} and not args:
        value = use(lift, 0)
        if op == "fsqrt":
            move(lift, slot(0), evaluate(lift, "sqrt", value))
        else:
            lift.emit("and" if op == "fabs" else "xor", value[1], value[1], 0x7fff if op == "fabs" else 0x8000)
    elif op in {"fcomi", "fucomi", "fcomip", "fucomip", "fcompi", "fucompi"} and len(args) in {1, 2} and (reg := st(args[0])) is not None:
        if len(args) == 2 and st(args[1]) != 0:
            return False
        compare(lift, use(lift, 0), use(lift, reg))
        if op.endswith(("ip", "pi")):
            pop(lift)
    elif op.startswith("fcmov") and len(args) == 2 and (reg := st(args[0])) is not None and st(args[1]) == 0:
        condition = CONDITIONS.get(op[5:])
        if condition is None:
            return False
        flag = lift.condition(condition)
        for dest, src in zip(use(lift, 0), use(lift, reg), strict=True):
            lift.emit("select", dest, flag, src, dest)
    else:
        return arithmetic(lift, op, args)
    return True


def validate_depth(blocks, edges, floating_result):
    incoming = {0: 0}
    pending = [0]
    while pending:
        block = pending.pop()
        depth = incoming[block]
        line = 1
        for inst in blocks[block]:
            line = inst.line
            if inst.op == "x87_depth":
                required, adjustment = inst.operands
                if depth < required:
                    raise ValueError(f"line {inst.line}: x87 stack underflow")
                depth += adjustment
                if depth > 8:
                    raise ValueError(f"line {inst.line}: x87 stack overflow")
            elif inst.op in {"call", "call_indirect", "tailcall", "tailcall_indirect"} and depth:
                raise ValueError(f"line {inst.line}: x87 stack must be empty at a call")
            elif inst.op == "ret" and depth != int(floating_result):
                raise ValueError(f"line {inst.line}: incorrect x87 stack depth at return")
        for successor in edges[block]:
            if successor not in incoming:
                incoming[successor] = depth
                pending.append(successor)
            elif incoming[successor] != depth:
                raise ValueError(f"line {line}: inconsistent x87 stack depths at control-flow join")
