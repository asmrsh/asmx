"""LoongArch LSX and LASX over shared scalar and vector register words."""

from functools import partial
import re

from asmx_loong_float import PREDICATES, condition
from asmx_simd import integer_shape, vec
from asmx_vector import shape

REG = re.compile(r"\$([vx])r([0-9]|[12][0-9]|3[01])")
INTEGER = re.compile(r"(vadd|vsub|vmul|vsadd|vssub|vmin|vmax|vseq|vslt|vsle|vsll|vsrl|vsra|vslli|vsrli|vsrai)\.([bhwd])(u?)")
FLOAT = re.compile(r"(vfadd|vfsub|vfmul|vfdiv|vfmadd|vfsqrt|vfcmp\.[cs][a-z]+)\.([sd])")
LANE = re.compile(r"(vinsgr2vr|vpickve2gr|vreplgr2vr|vreplvei|vldrepl|vstelm)\.([bhwd])(u?)")
PERMUTE = re.compile(r"(vilvl|vilvh|vpickev|vpickod|vshuf4i)\.([bhwd])")
TEST = re.compile(r"(vseteqz|vsetnez)\.v|(vsetanyeqz|vsetallnez)\.([bhwd])")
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


def vector_parts(index, wide):
    return (f"freg{index}", *(f"$loong_v{index}_{part}" for part in range(1, 4 if wide else 2)))


def register(text, wide):
    match = REG.fullmatch(text)
    if not match or match[1] != ("x" if wide else "v"):
        raise ValueError(f"invalid {'LASX' if wide else 'LSX'} register {text!r}")
    return vector_parts(match[2], wide)


def pack(lift, half, **fields):
    return lift.value("or", half + "_lo", lift.value("shl", half + "_hi", 32, **fields), **fields)


def unpack(lift, half, bits, **fields):
    lift.emit("mov32", half + "_lo", bits, **fields)
    lift.emit("lshr", half + "_hi", bits, 32, **fields)


def read(lift, reg):
    return tuple(pack(lift, half) for half in reg)


def write(lift, reg, *values):
    for half, bits in zip(reg, values, strict=True):
        unpack(lift, half, bits)


def copy(lift, dst, src):
    if dst == src:
        return
    for target, source in zip(dst, src):
        for suffix in ("_lo", "_hi"):
            lift.emit("copy_lane", target + suffix, source + suffix)


def chunks(reg):
    return tuple(reg[start:start + 2] for start in range(0, len(reg), 2))


def packed(lift, dst, operation, layout, sources, indices=()):
    low = f"$lsx_{lift.line}_{len(lift.instructions)}_lo"
    high = low.removesuffix("_lo") + "_hi"
    lift.instructions.append(vec(lift.line, operation, layout, (low, high), sources, indices))
    write(lift, dst, low, high)


def vector_op(lift, operation, layout, registers, indices=()):
    # LASX permutations in this group operate independently in each 128-bit half.
    for dst, *sources in zip(*(chunks(reg) for reg in registers), strict=True):
        values = tuple(part for source in sources for part in read(lift, source))
        packed(lift, dst, operation, layout, values, indices)


def wide_arithmetic(lift, op, dst, left, right):
    for target, first, second in zip(chunks(dst), chunks(left), chunks(right), strict=True):
        a, b = read(lift, first), read(lift, second)
        low = lift.value(op, a[0], b[0])
        carry = lift.value("ult", low, a[0]) if op == "add" else lift.value("ult", a[0], b[0])
        high = lift.value(op, lift.value(op, a[1], b[1]), carry)
        write(lift, target, low, high)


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
    for target in chunks(dst):
        packed(lift, target, "splat", integer_shape(width), (value,))


def address(lift, base_text, offset_text, indexed, gpr, operand, literal):
    if indexed:
        return lift.value("add", operand(base_text), operand(offset_text)), 0, None, None
    ref, basis = lift.address_relocation(base_text, offset_text)
    if ref:
        if ref.kind == "loong_got":
            raise ValueError("LoongArch vector memory cannot load a GOT address")
        return None, 0, ref, basis
    base = "sp" if gpr(base_text) == "sp" else operand(base_text)
    return base, literal(offset_text), None, None


def access(lift, op, value, location, displacement=0):
    base, offset, ref, basis = location
    if not ref:
        lift.memory(op, value, base, offset + displacement)
    elif op.startswith("load"):
        lift.emit("data_" + op, value, reference=ref, basis=basis, reference_delta=displacement)
    else:
        lift.emit("data_" + op, "", value, reference=ref, basis=basis, reference_delta=displacement)


def memory(lift, op, reg, args, gpr, operand, literal):
    location = address(lift, *args, op.endswith("x"), gpr, operand, literal)
    if op.startswith("vld"):
        for index, half in enumerate(reg):
            value = f"$lsx_memory_{lift.line}_{index}"
            access(lift, "load64", value, location, 8 * index)
            unpack(lift, half, value)
    else:
        for index, value in enumerate(read(lift, reg)):
            access(lift, "store64", value, location, 8 * index)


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


def permutation(lift, mnemonic, width, dst, src, other):
    layout = integer_shape(width)
    count = layout.count
    if mnemonic == "vshuf4i":
        imm = other
        if not 0 <= imm <= 255:
            raise ValueError("LSX shuffle immediate outside byte range")
        if width == 64:
            for target, source in zip(chunks(dst), chunks(src), strict=True):
                values = [extract(lift, source if imm & (2 << (2 * i)) else target, 64, (imm >> (2 * i)) & 1)
                          for i in range(2)]
                write(lift, target, *values)
        else:
            indices = tuple((i & ~3) | ((imm >> (2 * (i % 4))) & 3) for i in range(count))
            vector_op(lift, "shuffle", layout, (dst, src, src), indices)
    else:
        half = count // 2
        if mnemonic.startswith("vilv"):
            start = half if mnemonic == "vilvh" else 0
            indices = tuple(start + i // 2 + (count if i % 2 else 0) for i in range(count))
        else:
            start = int(mnemonic == "vpickod")
            indices = tuple(start + 2 * (i % half) + (count if i >= half else 0) for i in range(count))
        vector_op(lift, "shuffle", layout, (dst, other, src), indices)


def lane_operation(lift, mnemonic, width, unsigned, args, reg, gpr, operand, literal):
    if mnemonic == "vreplgr2vr":
        splat(lift, reg(args[0]), width, operand(args[1]))
        return
    if mnemonic == "vldrepl":
        location = address(lift, *args[1:], False, gpr, operand, literal)
        value = f"$lsx_replicate_{lift.line}"
        access(lift, f"load{width}", value, location)
        splat(lift, reg(args[0]), width, value)
        return
    lane = literal(args[-1])
    vector = reg(args[1] if mnemonic == "vpickve2gr" else args[0])
    if not 0 <= lane < 64 * len(vector) // width:
        raise ValueError("LoongArch lane index outside the vector")
    if mnemonic == "vinsgr2vr":
        insert(lift, vector, width, lane, operand(args[1]))
    elif mnemonic == "vreplvei":
        splat(lift, vector, width, extract(lift, reg(args[1]), width, lane))
    elif mnemonic == "vstelm":
        location = address(lift, args[1], args[2], False, gpr, operand, literal)
        access(lift, f"store{width}", extract(lift, vector, width, lane), location)
    else:
        dest = operand(args[0])
        if dest:
            value = extract(lift, vector, width, lane)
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


def copy_words(lift, dst, sources):
    # Read all selected words before writing an overlapping destination.
    values = [lift.value("copy_lane", word) for word in sources]
    for target, value in zip(dst, values, strict=True):
        lift.emit("copy_lane", target, value)


def words(reg):
    return tuple(half + suffix for half in reg for suffix in ("_lo", "_hi"))


def lasx_specific(lift, op, args, reg, literal):
    if op == "vperm.w" and len(args) == 3:
        dst, src, control = map(reg, args)
        values = read(lift, src)
        for target, selectors in zip(chunks(dst), chunks(control), strict=True):
            packed(lift, target, "permute_words_256", integer_shape(32), (*values, *read(lift, selectors)))
    elif op in {"vpermi.d", "vpermi.q"} and len(args) == 3:
        dst, src = map(reg, args[:2])
        imm = literal(args[2])
        if not 0 <= imm <= 255:
            raise ValueError("LASX permutation immediate outside byte range")
        if op == "vpermi.d":
            values = tuple(src[(imm >> (2 * i)) & 3] for i in range(4))
        else:
            available = (*chunks(src), *chunks(dst))
            values = (*available[imm & 3], *available[(imm >> 4) & 3])
        copy_words(lift, words(dst), words(values))
    elif op in {"vinsve0.w", "vinsve0.d", "vpickve.w", "vpickve.d"} and len(args) == 3:
        dst, src = map(reg, args[:2])
        width, lane = WIDTH[op[-1]], literal(args[2])
        if not 0 <= lane < 256 // width:
            raise ValueError("LASX lane index outside the vector")
        if op.startswith("vinsve0"):
            insert(lift, dst, width, lane, extract(lift, src, width, 0))
        else:
            value = lift.value("mov", extract(lift, src, width, lane))
            write(lift, dst, 0, 0, 0, 0)
            insert(lift, dst, width, 0, value)
    elif op in {f"vreplve0.{suffix}" for suffix in (*WIDTH, "q")} and len(args) == 2:
        dst, src = map(reg, args)
        if op.endswith(".q"):
            copy_words(lift, words(dst), words(src[:2] * 2))
        else:
            width = WIDTH[op[-1]]
            splat(lift, dst, width, extract(lift, src, width, 0))
    elif op in {f"vrepl128vei.{suffix}" for suffix in WIDTH} and len(args) == 3:
        dst, src = map(reg, args[:2])
        width, lane = WIDTH[op[-1]], literal(args[2])
        if not 0 <= lane < 128 // width:
            raise ValueError("LASX lane index outside the 128-bit half")
        for target, source in zip(chunks(dst), chunks(src), strict=True):
            splat(lift, target, width, extract(lift, source, width, lane))
    else:
        return False
    return True


def vector_test(lift, match, flag, src):
    if match[1]:
        values = read(lift, src)
        operation = "eq" if match[1] == "vseteqz" else "ne"
    else:
        width = WIDTH[match[3]]
        values = tuple(extract(lift, src, width, lane) for lane in range(64 * len(src) // width))
        operation = "ne" if match[2] == "vsetallnez" else "eq"
    combine = "or" if match[1] == "vsetnez" or match[2] == "vsetanyeqz" else "and"
    result = lift.value(operation, values[0], 0)
    for value in values[1:]:
        result = lift.value(combine, result, lift.value(operation, value, 0))
    lift.emit("mov", condition(flag), result)


def lift_simd(lift, op, args, gpr, operand, literal):
    if not op.startswith(("v", "xv")):
        return False
    wide = op.startswith("xv")
    op = op[1:] if wide else op
    reg = partial(register, wide=wide)
    if wide and lasx_specific(lift, op, args, reg, literal):
        return True
    if op in {"vld", "vst", "vldx", "vstx"} and len(args) == 3:
        memory(lift, op, reg(args[0]), args[1:], gpr, operand, literal)
    elif op == "vldi" and len(args) == 2:
        dst = reg(args[0])
        bits = immediate_bits(literal(args[1]))
        write(lift, dst, *([bits] * len(dst)))
    elif op in CONVERT and len(args) == 2:
        convert(lift, *CONVERT[op], *map(reg, args))
    elif op in {f"vextrins.{suffix}" for suffix in WIDTH} and len(args) == 3:
        dst, src = map(reg, args[:2])
        width = WIDTH[op[-1]]
        imm = literal(args[2])
        if not 0 <= imm <= 255:
            raise ValueError("LSX lane-transfer immediate outside byte range")
        mask = 128 // width - 1
        for target, source in zip(chunks(dst), chunks(src), strict=True):
            value = extract(lift, source, width, imm & mask)
            insert(lift, target, width, (imm >> 4) & mask, value)
    elif op == "vpermi.w" and len(args) == 3:
        dst, src = map(reg, args[:2])
        imm = literal(args[2])
        if not 0 <= imm <= 255:
            raise ValueError("LSX permutation immediate outside byte range")
        for target, source in zip(chunks(dst), chunks(src), strict=True):
            values = tuple(words(source if i < 2 else target)[(imm >> (2 * i)) & 3] for i in range(4))
            copy_words(lift, words(target), values)
    elif op in {"vadd.q", "vsub.q"} and len(args) == 3:
        wide_arithmetic(lift, op[1:4], *map(reg, args))
    elif op in {"vbsll.v", "vbsrl.v"} and len(args) == 3:
        dst, src = map(reg, args[:2])
        imm = literal(args[2])
        if not 0 <= imm <= 31:
            raise ValueError("LoongArch vector byte shift immediate outside range")
        shift = (imm & 15) * (-1 if op == "vbsll.v" else 1)
        indices = tuple(i + shift if 0 <= i + shift < 16 else 16 for i in range(16))
        for target, source in zip(chunks(dst), chunks(src), strict=True):
            packed(lift, target, "shuffle", integer_shape(8), (*read(lift, source), 0, 0), indices)
    elif (match := TEST.fullmatch(op)) and len(args) == 2:
        vector_test(lift, match, args[0], reg(args[1]))
    elif (match := LANE.fullmatch(op)):
        mnemonic, suffix, unsigned = match.groups()
        count = {"vldrepl": 3, "vstelm": 4, "vreplgr2vr": 2}.get(mnemonic, 3)
        if len(args) != count or (unsigned and mnemonic != "vpickve2gr"):
            raise ValueError(f"invalid operands for {op}")
        lane_operation(lift, mnemonic, WIDTH[suffix], unsigned, args, reg, gpr, operand, literal)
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
            vector_op(lift, operation, integer_shape(width), tuple(map(reg, args[:2])), (shift,))
        else:
            vector_op(lift, operation, integer_shape(width), tuple(map(reg, args)))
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
        vector_op(lift, operation, shape("f32x4" if suffix == "s" else "f64x2"), tuple(map(reg, args)))
    elif (match := PERMUTE.fullmatch(op)) and len(args) == 3:
        other = literal(args[2]) if match[1] == "vshuf4i" else reg(args[2])
        permutation(lift, match[1], WIDTH[match[2]], *map(reg, args[:2]), other)
    elif op == "vshuf.b" and len(args) == 4:
        dst, first, second, control = map(reg, args)
        vector_op(lift, "permute_bytes", integer_shape(8), (dst, second, first, control), (0,))
    elif op in {"vshuf.h", "vshuf.w", "vshuf.d"} and len(args) == 3:
        dst, first, second = map(reg, args)
        vector_op(lift, "permute_lanes", integer_shape(WIDTH[op[-1]]), (dst, second, first, dst), (0,))
    elif op == "vbitsel.v" and len(args) == 4:
        dst, first, second, mask = map(reg, args)
        vector_op(lift, "bitselect", integer_shape(64), (dst, mask, second, first))
    elif op in LOGIC and len(args) == 3:
        dst, first, second = map(reg, args)
        if first == second and op == "vor.v":
            copy(lift, dst, first)
        elif first == second and op in {"vxor.v", "vandn.v"}:
            write(lift, dst, *([0] * len(dst)))
        else:
            if op == "vandn.v":
                first, second = second, first
            vector_op(lift, LOGIC[op], integer_shape(64), (dst, first, second))
    else:
        return False
    return True
