"""Packed z/Architecture vectors over two big-endian numeric doublewords."""

import re

from asmx_s390_float import pack, unpack
from asmx_simd import integer_shape, vec
from asmx_types import s390_vector_halves
from asmx_vector import shape

VREG = re.compile(r"%v(?:[0-9]|[12][0-9]|3[01])")
WIDTH = {"b": 8, "h": 16, "f": 32, "g": 64}
INTEGER = re.compile(r"(va|vs|vml|vceq|vch|vchl)([bhfg])(s?)")
INT_OP = {"va": "add", "vs": "sub", "vml": "mul", "vceq": "cmp_eq", "vch": "cmp_sgt", "vchl": "cmp_ugt"}
FLOAT = re.compile(r"(vfa|vfs|vfm|vfd|vfma|vfce|vfch|vfche|vfsq)([sd])b(s?)")
FP_OP = {"vfa": "add", "vfs": "sub", "vfm": "mul", "vfd": "div", "vfma": "fma",
         "vfce": "cmp_oeq", "vfch": "cmp_ogt", "vfche": "cmp_oge", "vfsq": "sqrt"}
SHIFT = re.compile(r"(vesl|vesrl|vesra)(v?)([bhfg])")
SHIFTS = {"vesl": "shl", "vesrl": "lshr", "vesra": "ashr"}
LANE = re.compile(r"(vrep|vrepi|vlvg|vlgv|vlei|vle|vste|vlrep)([bhfg])")
LOGIC = {"vn": "and", "vnc": "andn", "vo": "or", "voc": "orn", "vx": "xor", "vsel": "bitselect"}
PAIR = integer_shape(64)
BYTES = integer_shape(8)
MASK64 = (1 << 64) - 1


def register(token):
    # LLVM also prints %fN for vector instructions with scalar FPR aliases.
    token = token.replace("%f", "%v", 1)
    if not VREG.fullmatch(token):
        raise ValueError(f"expected a z/Architecture vector register, got {token!r}")
    return int(token[2:])


def head(number):
    return s390_vector_halves(number)[0]


def tail(number):
    return s390_vector_halves(number)[1]


def first(lift, number):
    return pack(lift, f"f{number}", "f64") if number < 16 else head(number)


def read(lift, number):
    return first(lift, number), tail(number)


def write_first(lift, number, bits):
    if number < 16:
        unpack(lift, f"f{number}", "f64", bits)
    else:
        lift.emit("mov", head(number), bits)


def write(lift, number, high, low):
    write_first(lift, number, high)
    lift.emit("mov", tail(number), low)


def vector_value(lift, op, layout, inputs, indices=()):
    name = f"$s390_vec_{lift.line}_{len(lift.instructions)}"
    dest = (name + "_first", name + "_last") if not op.startswith("extract") else (name,)
    lift.instructions.append(vec(lift.line, op, layout, dest, inputs, indices))
    return dest


def packed(lift, op, layout, args, cc=None):
    dst, *src = map(register, args)
    inputs = tuple(part for reg in src for part in read(lift, reg))
    high, low = vector_value(lift, op, layout, inputs)
    write(lift, dst, high, low)
    if cc is not None:
        all_match = lift.value("eq", lift.value("and", high, low), MASK64)
        any_match = lift.value("ne", lift.value("or", high, low), 0)
        lift.emit("select", cc, all_match, 8, lift.value("select", any_match, 4, 1))


def lane_location(width, lane):
    return lane * width // 64, 64 - width - lane * width % 64


def extract(lift, reg, width, lane):
    half, shift = lane_location(width, lane)
    if reg < 16 and half == 0 and width <= 32:
        value = f"f{reg}_{'hi' if shift >= 32 else 'lo'}"
        shift %= 32
    else:
        value = tail(reg) if half else first(lift, reg)
    if shift:
        value = lift.value("lshr", value, shift)
    return lift.value("and", value, (1 << width) - 1) if width < 64 else value


def insert(lift, reg, width, lane, bits):
    half, shift = lane_location(width, lane)
    if width == 64:
        if half:
            lift.emit("mov", tail(reg), bits)
        else:
            write_first(lift, reg, bits)
        return
    if reg < 16 and half == 0:
        component = f"f{reg}_{'hi' if shift >= 32 else 'lo'}"
        if width == 32:
            lift.emit("mov32", component, bits)
            return
        shift %= 32
        old = component
    else:
        old = tail(reg) if half else head(reg)
    mask = (1 << width) - 1
    cleared = lift.value("and", old, MASK64 ^ (mask << shift))
    replacement = lift.value("shl", lift.value("and", bits, mask), shift)
    lift.emit("or", old, cleared, replacement)


def lane_integer(text, literal, width):
    address = re.fullmatch(r"([^()]+)(?:\(%r0\))?", text)
    if not address:
        raise ValueError("z/Architecture vector element index must be constant")
    return literal(address[1]) % (128 // width)


def gpr_lane(lift, base, width, args, gpr):
    load = base == "vlvg"
    physical = register(args[0 if load else 1])
    scalar = gpr(args[1 if load else 0])
    address, offset = lift.address(args[2])
    if address is None:
        raise ValueError("unsupported stack-based z/Architecture vector element index")
    if address == 0:
        lane = offset % (128 // width)
        if load:
            insert(lift, physical, width, lane, scalar)
        else:
            lift.emit("mov", scalar, extract(lift, physical, width, lane))
        return
    selector = lift.value("add", address, offset) if offset else address
    layout = integer_shape(width)
    reversal = (64 // width - 1,)
    inputs = read(lift, physical)
    if load:
        write(lift, physical, *vector_value(lift, "insert_dynamic", layout, (*inputs, scalar, selector), reversal))
    else:
        value, = vector_value(lift, "extract_dynamic", layout, (*inputs, selector), reversal)
        lift.emit("mov", scalar, value)


def lane_instruction(lift, match, args, gpr, literal):
    base, letter = match.groups()
    width = WIDTH[letter]
    operation = "load" if base.startswith("vl") else "store"
    if base in {"vlvg", "vlgv"}:
        gpr_lane(lift, base, width, args, gpr)
        return
    dest = register(args[0])
    if base in {"vrep", "vrepi", "vlrep"}:
        if base == "vrep":
            value = extract(lift, register(args[1]), width, lane_integer(args[2], literal, width))
        elif base == "vrepi":
            value = literal(args[1])
        else:
            value = f"$s390_vec_load_{lift.line}"
            lift.memory(f"load{width}", value, args[1])
        write(lift, dest, *vector_value(lift, "splat", integer_shape(width), (value,)))
    else:
        lane = lane_integer(args[2], literal, width)
        if base == "vlei":
            insert(lift, dest, width, lane, literal(args[1]))
        elif base == "vle":
            value = f"$s390_vec_load_{lift.line}"
            lift.memory(f"{operation}{width}", value, args[1])
            insert(lift, dest, width, lane, value)
        else:
            lift.memory(f"{operation}{width}", extract(lift, dest, width, lane), args[1])


def transfer(lift, op, args):
    start = register(args[0])
    multiple = op in {"vlm", "vstm"}
    finish = register(args[1]) if multiple else start
    base, displacement = lift.address(args[2 if multiple else 1])
    count = (finish - start) % 32 + 1
    for i in range(count):
        physical = (start + i) % 32
        offset = displacement + i * 16
        if op.startswith("vl"):
            high, low = f"$s390_vload_{lift.line}_{i}_0", f"$s390_vload_{lift.line}_{i}_1"
            lift.memory_at("load64", high, (base, offset))
            lift.memory_at("load64", low, (base, offset + 8))
            write(lift, physical, high, low)
        else:
            high, low = read(lift, physical)
            lift.memory_at("store64", high, (base, offset))
            lift.memory_at("store64", low, (base, offset + 8))


def vector_form(op, args, literal):
    """Normalize explicitly sized instruction forms to their assembler aliases."""
    compare = op in {"vceq", "vch", "vchl", "vfce", "vfch", "vfche"}
    if op in INT_OP or op in SHIFTS or op in {"veslv", "vesrlv", "vesrav", "vrep", "vrepi", "vlvg", "vlgv", "vlrep"}:
        count = 2 if op in {"vrepi", "vlrep"} else 3
        if len(args) != count + 1 + compare:
            return op, args
        size = literal(args[count])
        flags = literal(args[-1]) if compare else 0
        if not 0 <= size < 4 or flags not in {0, 1}:
            raise ValueError("unsupported z/Architecture vector size or condition-code control")
        return op + "bhfg"[size] + ("s" if flags else ""), args[:count]
    if op in FP_OP:
        count = 2 if op == "vfsq" else 4 if op == "vfma" else 3
        if len(args) != count + 2 + compare:
            return op, args
        size = literal(args[count])
        single_element = literal(args[count + 1])
        flags = literal(args[-1]) if compare else 0
        if size not in {2, 3} or single_element or flags not in {0, 1}:
            raise ValueError("unsupported z/Architecture vector floating-point controls")
        return op + ("sb" if size == 2 else "db") + ("s" if flags else ""), args[:count]
    return op, args


def lift_vector(lift, op, args, cc, gpr, literal):
    op, args = vector_form(op, args, literal)
    if op in {"vl", "vst", "vlm", "vstm"}:
        count = 3 if op in {"vlm", "vstm"} else 2
        if len(args) not in {count, count + 1}:
            raise ValueError("invalid z/Architecture vector load/store operands")
        transfer(lift, op, args)
    elif op == "vlr" and len(args) == 2:
        dest, source = map(register, args)
        if dest == source:
            return True
        if dest < 16 and source < 16:
            for part in ("hi", "lo"):
                lift.emit("copy_lane", f"f{dest}_{part}", f"f{source}_{part}")
            lift.emit("copy_lane", tail(dest), tail(source))
        else:
            write(lift, dest, *read(lift, source))
    elif op == "vlvgp" and len(args) == 3:
        write(lift, register(args[0]), gpr(args[1]), gpr(args[2]))
    elif op == "vgbm" and len(args) == 2:
        mask = literal(args[1])
        halves = tuple(sum(255 << (8 * j) for j in range(8) if mask & (1 << (i + j))) for i in (8, 0))
        write(lift, register(args[0]), *halves)
    elif op in {"vzero", "vone"} and len(args) == 1:
        bits = 0 if op == "vzero" else MASK64
        write(lift, register(args[0]), bits, bits)
    elif op in LOGIC and len(args) == (4 if op == "vsel" else 3):
        operands = [args[0], args[3], args[1], args[2]] if op == "vsel" else args
        packed(lift, LOGIC[op], PAIR, operands)
    elif op == "vperm" and len(args) == 4:
        dest, *src = map(register, args)
        inputs = tuple(part for reg in src for part in read(lift, reg))
        write(lift, dest, *vector_value(lift, "permute_bytes", BYTES, inputs, (7,)))
    elif op == "vpdi" and len(args) == 4:
        dest, a, b = map(register, args[:3])
        control = literal(args[3])
        x = tail(a) if control & 4 else first(lift, a)
        y = tail(b) if control & 1 else first(lift, b)
        # Stage both operands before updating an aliased destination.
        write(lift, dest, lift.value("mov", x), lift.value("mov", y))
    elif (match := INTEGER.fullmatch(op)) and len(args) == 3:
        base, letter, flags = match.groups()
        if flags and not base.startswith("vc"):
            return False
        packed(lift, INT_OP[base], integer_shape(WIDTH[letter]), args, cc if flags else None)
    elif (match := FLOAT.fullmatch(op)):
        base, letter, flags = match.groups()
        count = 2 if base == "vfsq" else 4 if base == "vfma" else 3
        if len(args) != count or (flags and not base.startswith("vfc")):
            return False
        width = 32 if letter == "s" else 64
        packed(lift, FP_OP[base], shape(f"f{width}x{128 // width}"), args, cc if flags else None)
    elif (match := SHIFT.fullmatch(op)) and len(args) == 3:
        base, variable, letter = match.groups()
        width = WIDTH[letter]
        if variable:
            packed(lift, SHIFTS[base] + "_lanes", integer_shape(width), args)
        else:
            address, offset = lift.address(args[2])
            if address is None:
                raise ValueError("unsupported stack-based z/Architecture vector shift")
            count = lift.value("add", address, offset) if address else offset
            inputs = (*read(lift, register(args[1])), count)
            write(lift, register(args[0]), *vector_value(lift, SHIFTS[base] + "_scalar", integer_shape(width), inputs))
    elif (match := LANE.fullmatch(op)) and len(args) == (2 if match[1] in {"vrepi", "vlrep"} else 3):
        lane_instruction(lift, match, args, gpr, literal)
    else:
        return False
    return True
