"""LoongArch LSX instructions over the scalar FPR alias and a second doubleword."""

import re

from asmx_loong_float import PREDICATES
from asmx_simd import integer_shape, vec
from asmx_vector import shape

REG = re.compile(r"\$vr([0-9]|[12][0-9]|3[01])")
INTEGER = re.compile(r"(vadd|vsub|vmul|vsadd|vssub|vmin|vmax|vseq|vslt|vsle|vsll|vsrl|vsra|vslli|vsrli|vsrai)\.([bhwd])(u?)")
FLOAT = re.compile(r"(vfadd|vfsub|vfmul|vfdiv|vfmadd|vfsqrt|vfcmp\.[cs][a-z]+)\.([sd])")
LANE = re.compile(r"(vinsgr2vr|vpickve2gr|vreplgr2vr|vreplvei|vldrepl|vstelm)\.([bhwd])(u?)")
PERMUTE = re.compile(r"(vilvl|vilvh|vpickev|vpickod|vshuf4i)\.([bhwd])")
WIDTH = {"b": 8, "h": 16, "w": 32, "d": 64}
INT_OP = {"vadd": "add", "vsub": "sub", "vmul": "mul", "vsadd": "add_sat", "vssub": "sub_sat",
          "vmin": "min", "vmax": "max", "vseq": "cmp_eq", "vslt": "cmp_lt", "vsle": "cmp_le",
          "vsll": "shl_lanes", "vsrl": "lshr_lanes", "vsra": "ashr_lanes",
          "vslli": "shl", "vsrli": "lshr", "vsrai": "ashr"}
FP_OP = {"vfadd": "add", "vfsub": "sub", "vfmul": "mul", "vfdiv": "div", "vfmadd": "fma", "vfsqrt": "sqrt"}
LOGIC = {"vand.v": "and", "vandn.v": "andn", "vor.v": "or", "vorn.v": "orn", "vxor.v": "xor",
         "vnor.v": "nor", "vbitsel.v": "bitselect"}
CONVERT = {"vffint.d.l": ("sitofp", 64), "vffint.d.lu": ("uitofp", 64),
           "vftintrz.l.d": ("fptosi", 64), "vftintrz.lu.d": ("fptoui", 64),
           "vffint.s.w": ("sitofp32", 32), "vffint.s.wu": ("uitofp32", 32),
           "vftintrz.w.s": ("fptosi32", 32), "vftintrz.wu.s": ("fptoui32", 32)}


def register(text):
    match = REG.fullmatch(text)
    if not match:
        raise ValueError(f"invalid LSX register {text!r}")
    index = match[1]
    return f"freg{index}", f"$loong_v{index}_1"


def pack(lift, half, **fields):
    return lift.value("or", half + "_lo", lift.value("shl", half + "_hi", 32, **fields), **fields)


def unpack(lift, half, bits, **fields):
    lift.emit("mov32", half + "_lo", bits, **fields)
    lift.emit("lshr", half + "_hi", bits, 32, **fields)


def read(lift, reg):
    return tuple(pack(lift, half) for half in reg)


def write(lift, reg, low, high):
    for half, bits in zip(reg, (low, high)):
        unpack(lift, half, bits)


def copy(lift, dst, src):
    if dst == src:
        return
    for target, source in zip(dst, src):
        for suffix in ("_lo", "_hi"):
            lift.emit("copy_lane", target + suffix, source + suffix)


def packed(lift, dst, operation, layout, sources, indices=()):
    low = f"$lsx_{lift.line}_{len(lift.instructions)}_lo"
    high = low.removesuffix("_lo") + "_hi"
    lift.instructions.append(vec(lift.line, operation, layout, (low, high), sources, indices))
    write(lift, dst, low, high)


def vector_op(lift, operation, layout, args, indices=()):
    dst, *sources = map(register, args)
    values = tuple(part for source in sources for part in read(lift, source))
    packed(lift, dst, operation, layout, values, indices)


def wide_arithmetic(lift, op, args):
    dst, left, right = map(register, args)
    a, b = read(lift, left), read(lift, right)
    low = lift.value(op, a[0], b[0])
    carry = lift.value("ult", low, a[0]) if op == "add" else lift.value("ult", a[0], b[0])
    high = lift.value(op, lift.value(op, a[1], b[1]), carry)
    write(lift, dst, low, high)


def extract(lift, reg, width, lane):
    bit = width * lane
    half = reg[bit // 64]
    if width == 64:
        return pack(lift, half)
    value = half + ("_hi" if bit % 64 >= 32 else "_lo")
    shift = bit % 32
    if shift:
        value = lift.value("lshr", value, shift)
    return lift.value("and", value, (1 << width) - 1) if width < 64 else value


def insert(lift, reg, width, lane, value):
    bit = width * lane
    half = reg[bit // 64]
    if width == 64:
        unpack(lift, half, value)
        return
    component = half + ("_hi" if bit % 64 >= 32 else "_lo")
    if width == 32:
        lift.emit("mov32", component, value)
        return
    shift = bit % 32
    mask = (1 << width) - 1
    bits = lift.value("shl", lift.value("and", value, mask), shift)
    lift.emit("or", component, lift.value("and", component, 0xffffffff ^ (mask << shift)), bits)


def splat(lift, dst, width, value):
    packed(lift, dst, "splat", integer_shape(width), (value,))


def address(lift, base_text, offset_text, indexed, gpr, operand, literal):
    if indexed:
        return lift.value("add", operand(base_text), operand(offset_text)), 0
    ref, basis = lift.address_relocation(base_text, offset_text)
    if ref:
        if ref.kind == "loong_got":
            raise ValueError("LSX memory cannot load a GOT address")
        base = f"$lsx_address_{lift.line}"
        lift.emit("data_addr", base, reference=ref, basis=basis)
        return base, 0
    base = "sp" if gpr(base_text) == "sp" else operand(base_text)
    return base, literal(offset_text)


def memory(lift, op, args, gpr, operand, literal):
    reg = register(args[0])
    base, offset = address(lift, *args[1:], op.endswith("x"), gpr, operand, literal)
    if op.startswith("vld"):
        for index, half in enumerate(reg):
            value = f"$lsx_memory_{lift.line}_{index}"
            lift.memory("load64", value, base, offset + 8 * index)
            unpack(lift, half, value)
    else:
        low, high = read(lift, reg)
        lift.memory("store64", low, base, offset)
        lift.memory("store64", high, base, offset + 8)


def immediate_bits(imm):
    if not -4096 <= imm <= 4095:
        raise ValueError("LSX vldi immediate outside signed 13-bit range")
    if imm >= 0:
        width = 8 << (imm >> 10)
        signed = (imm & 0x1ff) - (imm & 0x200)
        return sum((signed & ((1 << width) - 1)) << shift for shift in range(0, 64, width))
    mode, byte = imm >> 8 & 15, imm & 255
    if mode < 4:
        return byte << (8 * mode) | byte << (32 + 8 * mode)
    if mode in {4, 5, 8}:
        stride = 8 if mode == 8 else 16
        return sum(byte << (shift + (8 if mode == 5 else 0)) for shift in range(0, 64, stride))
    if mode in {6, 7}:
        shift = 8 * (mode - 5)
        word = byte << shift | ((1 << shift) - 1)
        return word | word << 32
    if mode == 9:
        return sum(255 << (8 * bit) for bit in range(8) if byte & (1 << bit))
    sign, exponent, fraction = byte >> 7, byte >> 6 & 1, byte & 63
    if mode in {10, 11}:
        word = sign << 31 | ((0x7c if exponent else 0x80) + (fraction >> 4)) << 23 | (fraction & 15) << 19
        return word | word << 32 if mode == 10 else word
    if mode == 12:
        return sign << 63 | ((0x3fc if exponent else 0x400) + (fraction >> 4)) << 52 | (fraction & 15) << 48
    raise ValueError("reserved LSX vldi immediate")


def permutation(lift, mnemonic, width, args, literal):
    layout = integer_shape(width)
    count = layout.count
    if mnemonic == "vshuf4i":
        imm = literal(args[2])
        if not 0 <= imm <= 255:
            raise ValueError("LSX shuffle immediate outside byte range")
        if width == 64:
            dst, src = map(register, args[:2])
            values = [extract(lift, src if imm & (2 << (2 * i)) else dst, 64, (imm >> (2 * i)) & 1)
                      for i in range(2)]
            write(lift, dst, *values)
        else:
            indices = tuple((i & ~3) | ((imm >> (2 * (i % 4))) & 3) for i in range(count))
            vector_op(lift, "shuffle", layout, [args[0], args[1], args[1]], indices)
    else:
        half = count // 2
        if mnemonic.startswith("vilv"):
            start = half if mnemonic == "vilvh" else 0
            indices = tuple(start + i // 2 + (count if i % 2 else 0) for i in range(count))
        else:
            start = int(mnemonic == "vpickod")
            indices = tuple(start + 2 * (i % half) + (count if i >= half else 0) for i in range(count))
        vector_op(lift, "shuffle", layout, [args[0], args[2], args[1]], indices)


def lane_operation(lift, mnemonic, width, unsigned, args, gpr, operand, literal):
    if mnemonic == "vreplgr2vr":
        splat(lift, register(args[0]), width, operand(args[1]))
        return
    if mnemonic == "vldrepl":
        base, offset = address(lift, *args[1:], False, gpr, operand, literal)
        value = f"$lsx_replicate_{lift.line}"
        lift.memory(f"load{width}", value, base, offset)
        splat(lift, register(args[0]), width, value)
        return
    lane = literal(args[-1])
    if not 0 <= lane < 128 // width:
        raise ValueError("LSX lane index outside the vector")
    if mnemonic == "vinsgr2vr":
        insert(lift, register(args[0]), width, lane, operand(args[1]))
    elif mnemonic == "vreplvei":
        splat(lift, register(args[0]), width, extract(lift, register(args[1]), width, lane))
    elif mnemonic == "vstelm":
        base, offset = address(lift, args[1], args[2], False, gpr, operand, literal)
        lift.memory(f"store{width}", extract(lift, register(args[0]), width, lane), base, offset)
    else:
        dest = operand(args[0])
        if dest:
            value = extract(lift, register(args[1]), width, lane)
            if not unsigned and width < 64:
                value = lift.value("ashr", lift.value("shl", value, 64 - width), 64 - width)
            lift.emit("mov", dest, value)


def convert(lift, operation, width, dst, src):
    # Each vector lane is independent. A scalar ABI argument can leave the
    # upper lane unspecified, without making conversion of the low lane invalid.
    fields = {"propagate_undefined": True}
    for target, source in zip(dst, src):
        if width == 64:
            bits = lift.value(operation, pack(lift, source, **fields), precision="f64", **fields)
            unpack(lift, target, bits, **fields)
        else:
            for suffix in ("_lo", "_hi"):
                lift.emit(operation, target + suffix, source + suffix, precision="f32", **fields)


def lift_lsx(lift, op, args, gpr, operand, literal):
    if op in {"vld", "vst", "vldx", "vstx"} and len(args) == 3:
        memory(lift, op, args, gpr, operand, literal)
    elif op == "vldi" and len(args) == 2:
        bits = immediate_bits(literal(args[1]))
        write(lift, register(args[0]), bits, bits)
    elif op in CONVERT and len(args) == 2:
        convert(lift, *CONVERT[op], *map(register, args))
    elif op in {f"vextrins.{suffix}" for suffix in WIDTH} and len(args) == 3:
        width = WIDTH[op[-1]]
        imm = literal(args[2])
        if not 0 <= imm <= 255:
            raise ValueError("LSX lane-transfer immediate outside byte range")
        mask = 128 // width - 1
        value = extract(lift, register(args[1]), width, imm & mask)
        insert(lift, register(args[0]), width, (imm >> 4) & mask, value)
    elif op == "vpermi.w" and len(args) == 3:
        dst, src = map(register, args[:2])
        imm = literal(args[2])
        if not 0 <= imm <= 255:
            raise ValueError("LSX permutation immediate outside byte range")
        values = [extract(lift, src if i < 2 else dst, 32, (imm >> (2 * i)) & 3) for i in range(4)]
        for lane, value in enumerate(values):
            insert(lift, dst, 32, lane, value)
    elif op in {"vadd.q", "vsub.q"} and len(args) == 3:
        wide_arithmetic(lift, op[1:4], args)
    elif (match := LANE.fullmatch(op)):
        mnemonic, suffix, unsigned = match.groups()
        count = {"vldrepl": 3, "vstelm": 4, "vreplgr2vr": 2}.get(mnemonic, 3)
        if len(args) != count or (unsigned and mnemonic != "vpickve2gr"):
            raise ValueError(f"invalid operands for {op}")
        lane_operation(lift, mnemonic, WIDTH[suffix], unsigned, args, gpr, operand, literal)
    elif (match := INTEGER.fullmatch(op)) and len(args) == 3:
        mnemonic, suffix, unsigned = match.groups()
        width = WIDTH[suffix]
        operation = INT_OP[mnemonic]
        signedness = "u" if unsigned else "s"
        if operation in {"add_sat", "sub_sat", "min", "max"}:
            operation = signedness + operation
        elif operation in {"cmp_lt", "cmp_le"}:
            operation = "cmp_" + signedness + operation[4:]
        if operation in {"shl", "lshr", "ashr"}:
            shift = literal(args[2])
            if not 0 <= shift < width:
                raise ValueError("LSX shift amount outside the lane width")
            vector_op(lift, operation, integer_shape(width), args[:2], (shift,))
        else:
            vector_op(lift, operation, integer_shape(width), args)
    elif (match := FLOAT.fullmatch(op)):
        mnemonic, suffix = match.groups()
        operation = FP_OP.get(mnemonic)
        if operation is None:
            predicate = PREDICATES.get(mnemonic.split(".")[1][1:])
            if predicate is None:
                raise ValueError(f"unsupported LSX predicate in {op}")
            operation = "cmp_" + predicate
        count = {"sqrt": 2, "fma": 4}.get(operation, 3)
        if len(args) != count:
            raise ValueError(f"invalid operands for {op}")
        vector_op(lift, operation, shape("f32x4" if suffix == "s" else "f64x2"), args)
    elif (match := PERMUTE.fullmatch(op)) and len(args) == 3:
        permutation(lift, match[1], WIDTH[match[2]], args, literal)
    elif op == "vshuf.b" and len(args) == 4:
        vector_op(lift, "permute_bytes", integer_shape(8), [args[0], args[2], args[1], args[3]], (0,))
    elif op in {"vshuf.h", "vshuf.w", "vshuf.d"} and len(args) == 3:
        vector_op(lift, "permute_lanes", integer_shape(WIDTH[op[-1]]), [args[0], args[2], args[1], args[0]], (0,))
    elif op == "vbitsel.v" and len(args) == 4:
        vector_op(lift, "bitselect", integer_shape(64), [args[0], args[3], args[2], args[1]])
    elif op in LOGIC and len(args) == 3:
        if args[1] == args[2] and op == "vor.v":
            copy(lift, *map(register, args[:2]))
        elif args[1] == args[2] and op in {"vxor.v", "vandn.v"}:
            write(lift, register(args[0]), 0, 0)
        else:
            if op == "vandn.v":
                args = [args[0], args[2], args[1]]
            vector_op(lift, LOGIC[op], integer_shape(64), args)
    else:
        return False
    return True
