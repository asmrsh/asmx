"""Lane-ordered SIMD lowering over 64-bit register words."""

from dataclasses import dataclass
import re


@dataclass(frozen=True)
class Shape:
    lane: str
    width: int
    count: int

    @property
    def floating(self):
        return self.lane.startswith("f")

    @property
    def llvm_lane(self):
        return {"f32": "float", "f64": "double"}.get(self.lane, self.lane)

    @property
    def llvm_type(self):
        return f"<{self.count} x {self.llvm_lane}>"


def shape(name):
    match = re.fullmatch(r"(i8|i16|i32|i64|f32|f64)x([1-9][0-9]*)", name)
    if not match or int(match[1][1:]) * int(match[2]) not in {64, 128, 256}:
        raise ValueError("expected a 64-, 128-, or 256-bit vector shape such as i32x4 or f64x4")
    return Shape(match[1], int(match[1][1:]), int(match[2]))


@dataclass(frozen=True)
class VectorOperation:
    op: str
    shape: Shape
    indices: tuple[int, ...] = ()


def portable_halves(name, count=2):
    return (f"{name}$low", f"{name}$high", *(f"{name}${word}" for word in range(2, count)))


def vector(emitter, layout, halves, big=False):
    """Build an LLVM vector from numeric halves in the source lane order."""
    result = "poison"
    for index in range(layout.count):
        bit = index * layout.width
        source = halves[bit // 64]
        shift = 64 - layout.width - bit % 64 if big else bit % 64
        if shift:
            source = emitter.value(f"lshr i64 {source}, {shift}")
        bits = f"i{layout.width}"
        if layout.width != 64:
            source = emitter.value(f"trunc i64 {source} to {bits}")
        if layout.floating:
            source = emitter.value(f"bitcast {bits} {source} to {layout.llvm_lane}")
        result = emitter.value(f"insertelement {layout.llvm_type} {result}, {layout.llvm_lane} {source}, i32 {index}")
    return result


def lane_bits(emitter, layout, value, index, index_type="i32"):
    bits = f"i{layout.width}"
    lane = emitter.value(f"extractelement {layout.llvm_type} {value}, {index_type} {index}")
    if layout.floating:
        lane = emitter.value(f"bitcast {layout.llvm_lane} {lane} to {bits}")
    return emitter.value(f"zext {bits} {lane} to i64") if layout.width != 64 else lane


def bit_halves(emitter, layout, value, big=False):
    halves = ["0"] * max(2, layout.width * layout.count // 64)
    for index in range(layout.count):
        bit = layout.width * index
        lane = lane_bits(emitter, layout, value, index)
        shift = 64 - layout.width - bit % 64 if big else bit % 64
        if shift:
            lane = emitter.value(f"shl i64 {lane}, {shift}")
        half = bit // 64
        halves[half] = emitter.value(f"or i64 {halves[half]}, {lane}")
    return halves


def integer_splat(layout, value):
    return "<" + ", ".join([f"{layout.llvm_lane} {value}"] * layout.count) + ">"


def broadcast(emitter, layout, scalar):
    kind = layout.llvm_type
    one = emitter.value(f"insertelement {kind} poison, {layout.llvm_lane} {scalar}, i32 0")
    return emitter.value(f"shufflevector {kind} {one}, {kind} poison, <{layout.count} x i32> zeroinitializer")


def permute_lanes(emitter, layout, left, right, control, lane_xor):
    """Use each control lane to select from two concatenated integer vectors."""
    count = layout.count * 2
    wide = f"<{count} x {layout.llvm_lane}>"
    order = ", ".join(f"i32 {i}" for i in range(count))
    values = emitter.value(f"shufflevector {layout.llvm_type} {left}, {layout.llvm_type} {right}, "
                           f"<{count} x i32> <{order}>")
    result = "poison"
    for index in range(layout.count):
        selector = lane_bits(emitter, layout, control, index)
        selector = emitter.value(f"and i64 {selector}, {count - 1}")
        if lane_xor:
            selector = emitter.value(f"xor i64 {selector}, {lane_xor}")
        lane = emitter.value(f"extractelement {wide} {values}, i64 {selector}")
        result = emitter.value(f"insertelement {layout.llvm_type} {result}, {layout.llvm_lane} {lane}, i32 {index}")
    return result


def masked_memory(emitter, operation, args):
    layout = operation.shape
    kind, bits = layout.llvm_type, layout.llvm_lane
    words = layout.width * layout.count // 64
    base, offset, *registers = args
    if offset != "0":
        base = emitter.value(f"add i64 {base}, {offset}")
    mask = vector(emitter, layout, registers[:words])
    gather = operation.op == "gather"
    store = operation.op == "mask_store"
    if gather:
        active_lanes, index_width, scale = operation.indices
        index_layout = Shape(f"i{index_width}", index_width, active_lanes)
        indices = vector(emitter, index_layout, registers[2 * words:])
    else:
        active_lanes = layout.count
    data = vector(emitter, layout, registers[words:2 * words]) if store or gather else None
    result = "zeroinitializer"
    for lane in range(active_lanes):
        sign = emitter.value(f"extractelement {kind} {mask}, i32 {lane}")
        enabled = emitter.value(f"icmp slt {bits} {sign}, 0")
        active, inactive, done = (f"mask_{part}_{enabled[1:]}" for part in ("access", "skip", "done"))
        emitter.write(f"br i1 {enabled}, label %{active}, label %{inactive}")
        emitter.lines.append(f"{active}:")
        if gather:
            index = emitter.value(f"extractelement {index_layout.llvm_type} {indices}, i32 {lane}")
            if index_width == 32:
                index = emitter.value(f"sext i32 {index} to i64")
            displacement = emitter.value(f"mul i64 {index}, {scale}") if scale != 1 else index
        else:
            displacement = lane * (layout.width // 8)
        pointer = emitter.address(base, displacement)
        if store:
            value = lane_bits(emitter, layout, data, lane)
            emitter.memory(f"store{layout.width}", pointer, value)
        else:
            loaded = emitter.memory(f"load{layout.width}", pointer)
            if layout.width != 64:
                loaded = emitter.value(f"trunc i64 {loaded} to {bits}")
        emitter.write(f"br label %{done}")
        emitter.lines.append(f"{inactive}:")
        previous = emitter.value(f"extractelement {kind} {data}, i32 {lane}") if gather else "0"
        emitter.write(f"br label %{done}")
        emitter.lines.append(f"{done}:")
        if not store:
            value = emitter.value(f"phi {bits} [ {loaded}, %{active} ], [ {previous}, %{inactive} ]")
            result = emitter.value(f"insertelement {kind} {result}, {bits} {value}, i32 {lane}")
    return [] if store else bit_halves(emitter, layout, result)


def round_x86_vector(emitter, layout, value, mode):
    result = "poison"
    for lane in range(layout.count):
        scalar = emitter.value(f"extractelement {layout.llvm_type} {value}, i32 {lane}")
        rounded = emitter.scalar_round(mode, scalar, layout.lane)
        result = emitter.value(f"insertelement {layout.llvm_type} {result}, {layout.llvm_lane} {rounded}, i32 {lane}")
    return result


def convert_vector(emitter, operation, args):
    layout = operation.shape
    op = operation.op
    source_width = operation.indices[0]
    source_kind = "i" if op in {"sext_vec", "zext_vec", "sitofp_vec"} else "f"
    source = Shape(f"{source_kind}{source_width}", source_width, layout.count)
    incoming, outgoing = source.llvm_type, layout.llvm_type
    value = vector(emitter, source, args)
    if op.startswith("x86_fptosi"):
        if op == "x86_fptosi_near":
            value = round_x86_vector(emitter, source, value, "roundeven")
        name = f"llvm.fptosi.sat.v{layout.count}i32.v{layout.count}{source.lane}"
        emitter.intrinsics.add((name, outgoing, (incoming,)))
        converted = emitter.value(f"call {outgoing} @{name}({incoming} {value})")
        limit = integer_splat(source, "2147483648.0")
        invalid = emitter.value(f"fcmp uge {incoming} {value}, {limit}")
        indefinite = integer_splat(layout, -2147483648)
        result = emitter.value(f"select <{layout.count} x i1> {invalid}, {outgoing} {indefinite}, {outgoing} {converted}")
    else:
        result = emitter.value(f"{op.removesuffix('_vec')} {incoming} {value} to {outgoing}")
    return bit_halves(emitter, layout, result)


def pack_x86_saturating(emitter, operation, args):
    layout = operation.shape
    count = layout.count // 2
    source = Shape(f"i{layout.width * 2}", layout.width * 2, count)
    kind = source.llvm_type
    words = count * source.width // 64
    signed, = operation.indices
    minimum = -(1 << (layout.width - 1)) if signed else 0
    maximum = (1 << (layout.width - int(signed))) - 1
    narrow = f"<{count} x {layout.llvm_lane}>"
    inputs = []
    for regs in (args[:words], args[words:]):
        value = vector(emitter, source, regs)
        for op, limit in (("smax", minimum), ("smin", maximum)):
            name = f"llvm.{op}.v{count}{source.lane}"
            emitter.intrinsics.add((name, kind, (kind, kind)))
            value = emitter.value(f"call {kind} @{name}({kind} {value}, {kind} {integer_splat(source, limit)})")
        inputs.append(emitter.value(f"trunc {kind} {value} to {narrow}"))
    per_half = 128 // source.width
    order = (lane + base for half in range(0, count, per_half) for base in (half, half + count)
             for lane in range(per_half))
    mask = ", ".join(f"i32 {lane}" for lane in order)
    result = emitter.value(f"shufflevector {narrow} {inputs[0]}, {narrow} {inputs[1]}, <{layout.count} x i32> <{mask}>")
    return bit_halves(emitter, layout, result)


def lower_binary16(emitter, operation, args):
    layout = operation.shape
    widen = operation.op == "binary16_widen"
    source_width = 16 if widen else 32
    source = Shape(f"i{source_width}", source_width, layout.count)
    bits = Shape("i32", 32, layout.count)
    kind = bits.llvm_type
    predicate = f"<{bits.count} x i1>"
    value = vector(emitter, source, args)
    if widen:
        value = emitter.value(f"zext {source.llvm_type} {value} to {kind}")

    def literal(value):
        return integer_splat(bits, value) if isinstance(value, int) else value

    def binary(op, left, right):
        return emitter.value(f"{op} {kind} {literal(left)}, {literal(right)}")

    def compare(op, left, right):
        return emitter.value(f"icmp {op} {kind} {literal(left)}, {literal(right)}")

    def select(condition, true, false):
        return emitter.value(f"select {predicate} {condition}, {kind} {literal(true)}, {kind} {literal(false)}")

    if widen:
        sign = binary("shl", binary("and", value, 0x8000), 16)
        exponent = binary("and", binary("lshr", value, 10), 31)
        fraction = binary("and", value, 1023)
        normal = binary("or", binary("shl", binary("add", exponent, 112), 23), binary("shl", fraction, 13))

        # Move the leading one of a half subnormal to bit 10 before re-biasing.
        count_zero = f"llvm.ctlz.v{bits.count}i32"
        emitter.intrinsics.add((count_zero, kind, (kind, "i1")))
        leading = emitter.value(f"call {kind} @{count_zero}({kind} {fraction}, i1 false)")
        shift = binary("sub", leading, 21)
        normalized = binary("and", binary("shl", fraction, shift), 1023)
        subnormal = binary("or", binary("shl", binary("sub", 113, shift), 23), binary("shl", normalized, 13))
        zero = compare("eq", fraction, 0)
        finite = select(compare("eq", exponent, 0), select(zero, 0, subnormal), normal)
        special = binary("or", select(zero, 0x7f800000, 0x7fc00000), binary("shl", fraction, 13))
        magnitude = select(compare("eq", exponent, 31), special, finite)
    else:
        mode, = operation.indices
        sign = binary("and", binary("lshr", value, 16), 0x8000)
        exponent = binary("and", binary("lshr", value, 23), 255)
        fraction = binary("and", value, 0x7fffff)
        normal = compare("uge", exponent, 113)
        # Adjust the shift for half subnormals. Shifts beyond 31 have the same
        # rounding decisions because the scaled significand is below 2^24.
        sub_shift = select(compare("ult", exponent, 95), 31, binary("sub", 126, exponent))
        shift = select(normal, 13, sub_shift)
        hidden = select(compare("eq", exponent, 0), 0, 1 << 23)
        significand = binary("or", fraction, hidden)
        whole = binary("lshr", significand, shift)
        lost = binary("and", significand, binary("sub", binary("shl", 1, shift), 1))
        if mode == 0:
            tie = binary("shl", 1, binary("sub", shift, 1))
            # A tie increments only an odd retained significand.
            threshold = binary("sub", tie, binary("and", whole, 1))
            increment = select(compare("ugt", lost, threshold), 1, 0)
            overflow = 0x7c00
        elif mode in {1, 2}:
            outward = compare("ne" if mode == 1 else "eq", sign, 0)
            increment = select(outward, select(compare("ne", lost, 0), 1, 0), 0)
            overflow = select(outward, 0x7c00, 0x7bff)
        else:
            increment = 0
            overflow = 0x7bff
        # A carry from the retained significand also increments the exponent.
        bias = select(normal, binary("shl", binary("sub", exponent, 113), 10), 0)
        rounded = binary("add", binary("add", whole, increment), bias)
        finite = select(compare("uge", exponent, 143), overflow, rounded)
        payload = binary("lshr", fraction, 13)
        special = binary("or", select(compare("eq", fraction, 0), 0x7c00, 0x7e00), payload)
        magnitude = select(compare("eq", exponent, 255), special, finite)
    result = binary("or", sign, magnitude)
    if not widen:
        result = emitter.value(f"trunc {kind} {result} to {layout.llvm_type}")
    return bit_halves(emitter, layout, result)


def shuffle_lanes(emitter, kind, left, order, right="poison"):
    indices = tuple(order)
    mask = ", ".join(f"i32 {lane}" for lane in indices)
    return emitter.value(f"shufflevector {kind} {left}, {kind} {right}, <{len(indices)} x i32> <{mask}>")


def reduce_adjacent_pairs(emitter, lane, count, value, depth, opcode):
    for _ in range(depth):
        kind = f"<{count} x {lane}>"
        even = shuffle_lanes(emitter, kind, value, range(0, count, 2))
        odd = shuffle_lanes(emitter, kind, value, range(1, count, 2))
        count //= 2
        value = emitter.value(f"{opcode} <{count} x {lane}> {even}, {odd}")
    return value


def multiply_grouped(emitter, operation, args):
    layout = operation.shape
    name = operation.op
    if name == "mul_high":
        source = layout
        signed, rounded = operation.indices
        left_signed = right_signed = signed
    elif name == "mul_even":
        source = Shape("i32", 32, layout.count * 2)
        left_signed = right_signed = operation.indices[0]
    else:
        words = operation.indices[0]
        width = 16 if words else 8
        source = Shape(f"i{width}", width, layout.count * 2)
        left_signed, right_signed = words, True
    words = source.width * source.count // 64
    values = [vector(emitter, source, halves) for halves in (args[:words], args[words:])]
    if name == "mul_even":
        order = range(0, source.count, 2)
        values = [shuffle_lanes(emitter, source.llvm_type, value, order) for value in values]
    count = layout.count if name == "mul_even" else source.count
    wide_lane = "i64" if name == "mul_even" else "i32"
    kind = f"<{count} x {wide_lane}>"
    narrowed = f"<{count} x {source.llvm_lane}>"
    left, right = (emitter.value(f"{'sext' if signed else 'zext'} {narrowed} {value} to {kind}")
                   for value, signed in zip(values, (left_signed, right_signed), strict=True))
    product = emitter.value(f"mul {kind} {left}, {right}")
    if name == "mul_even":
        result = product
    elif name == "mul_high":
        wide = Shape("i32", 32, count)
        if rounded:
            product = emitter.value(f"add {kind} {product}, {integer_splat(wide, 16384)}")
        shifted = emitter.value(f"lshr {kind} {product}, {integer_splat(wide, 15 if rounded else 16)}")
        result = emitter.value(f"trunc {kind} {shifted} to {layout.llvm_type}")
    else:
        result = reduce_adjacent_pairs(emitter, "i32", count, product, 1, "add")
        if layout.width == 16:
            wide = Shape("i32", 32, layout.count)
            for opcode, bound in (("smax", -32768), ("smin", 32767)):
                intrinsic = f"llvm.{opcode}.v{wide.count}i32"
                kind = wide.llvm_type
                emitter.intrinsics.add((intrinsic, kind, (kind, kind)))
                result = emitter.value(f"call {kind} @{intrinsic}({kind} {result}, {kind} {integer_splat(wide, bound)})")
            result = emitter.value(f"trunc {wide.llvm_type} {result} to {layout.llvm_type}")
    return bit_halves(emitter, layout, result)


def sum_byte_distances(emitter, operation, args):
    layout = operation.shape
    words = layout.width * layout.count // 64
    source = Shape("i8", 8, words * 8)
    left, right = (vector(emitter, source, halves) for halves in (args[:words], args[words:]))

    def distances(left, right, count):
        narrow, wide = f"<{count} x i8>", f"<{count} x i16>"
        a = emitter.value(f"zext {narrow} {left} to {wide}")
        b = emitter.value(f"zext {narrow} {right} to {wide}")
        d = emitter.value(f"sub {wide} {a}, {b}")
        intrinsic = f"llvm.abs.v{count}i16"
        emitter.intrinsics.add((intrinsic, wide, (wide, "i1")))
        return emitter.value(f"call {wide} @{intrinsic}({wide} {d}, i1 true)")

    if operation.op == "byte_sad":
        absolute = distances(left, right, source.count)
        reduced = reduce_adjacent_pairs(emitter, "i16", source.count, absolute, 3, "add")
        result = emitter.value(f"zext <{layout.count} x i16> {reduced} to {layout.llvm_type}")
    else:
        selector, = operation.indices
        result = "zeroinitializer"
        for byte in range(4):
            a, b = [], []
            for base in range(0, source.count, 16):
                control = selector >> (3 * (base // 16))
                a.extend(base + 4 * ((control >> 2) & 1) + lane + byte for lane in range(8))
                b.extend([base + 4 * (control & 3) + byte] * 8)
            x = shuffle_lanes(emitter, source.llvm_type, left, a)
            y = shuffle_lanes(emitter, source.llvm_type, right, b)
            value = distances(x, y, layout.count)
            result = emitter.value(f"add {layout.llvm_type} {result}, {value}")
    return bit_halves(emitter, layout, result)


def grouped_lane_arithmetic(emitter, operation, args):
    layout = operation.shape
    name = operation.op
    words = layout.width * layout.count // 64
    kind = layout.llvm_type
    left, right = (vector(emitter, layout, parts) for parts in (args[:words], args[words:]))
    per_half = 128 // layout.width
    if name == "horizontal_arithmetic":
        subtract, saturate = operation.indices
        even_lanes = tuple(operand + base + lane for base in range(0, layout.count, per_half)
                           for operand in (0, layout.count) for lane in range(0, per_half, 2))
        even = shuffle_lanes(emitter, kind, left, even_lanes, right)
        odd = shuffle_lanes(emitter, kind, left, (lane + 1 for lane in even_lanes), right)
        op = "sub" if subtract else "add"
        if saturate:
            intrinsic = f"llvm.s{op}.sat.v{layout.count}i16"
            emitter.intrinsics.add((intrinsic, kind, (kind, kind)))
            result = emitter.value(f"call {kind} @{intrinsic}({kind} {even}, {kind} {odd})")
        else:
            opcode = "f" + op if layout.floating else op
            result = emitter.value(f"{opcode} {kind} {even}, {odd}")
    elif name == "alternating_sub_add":
        added = emitter.value(f"fadd {kind} {left}, {right}")
        subtracted = emitter.value(f"fsub {kind} {left}, {right}")
        result = shuffle_lanes(emitter, kind, subtracted,
                               (lane + layout.count * (lane % 2) for lane in range(layout.count)), added)
    else:
        select, = operation.indices
        product = emitter.value(f"fmul {kind} {left}, {right}")
        product = shuffle_lanes(emitter, kind, product,
                                (lane if select & (16 << (lane % per_half)) else layout.count
                                 for lane in range(layout.count)), "zeroinitializer")
        totals = reduce_adjacent_pairs(emitter, layout.llvm_lane, layout.count, product, per_half // 2, "fadd")
        halves = layout.count // per_half
        result = shuffle_lanes(emitter, f"<{halves} x {layout.llvm_lane}>", totals,
                               (lane // per_half if select & (1 << (lane % per_half)) else halves
                                for lane in range(layout.count)), "zeroinitializer")
    return bit_halves(emitter, layout, result)


def arm_neon_float(emitter, operation, args):
    layout = operation.shape
    kind = layout.llvm_type
    floats = f"<{layout.count} x float>"
    predicate = f"<{layout.count} x i1>"
    op = operation.op.removeprefix("arm_f32_")

    def flush(bits):
        exponent = emitter.value(f"and {kind} {bits}, {integer_splat(layout, 0x7f800000)}")
        tiny = emitter.value(f"icmp eq {kind} {exponent}, zeroinitializer")
        sign = emitter.value(f"and {kind} {bits}, {integer_splat(layout, 0x80000000)}")
        return emitter.value(f"select {predicate} {tiny}, {kind} {sign}, {kind} {bits}")

    left, right = (emitter.value(f"bitcast {kind} {flush(vector(emitter, layout, halves))} to {floats}")
                   for halves in (args[:2], args[2:]))
    if op.startswith("cmp_"):
        test = emitter.value(f"fcmp o{op[4:]} {floats} {left}, {right}")
        bits = emitter.value(f"sext {predicate} {test} to {kind}")
    else:
        if op in {"min", "max"}:
            order = "olt" if op == "min" else "ogt"
            ordered = emitter.value(f"fcmp {order} {floats} {left}, {right}")
            equal = emitter.value(f"fcmp oeq {floats} {left}, {right}")
            unordered = emitter.value(f"fcmp uno {floats} {left}, {right}")
            left_bits = emitter.value(f"bitcast {floats} {left} to {kind}")
            right_bits = emitter.value(f"bitcast {floats} {right} to {kind}")
            chosen = emitter.value(f"select {predicate} {ordered}, {kind} {left_bits}, {kind} {right_bits}")
            # The only different bit patterns that compare equal are the two signed zeros.
            equal_bits = emitter.value(f"{'or' if op == 'min' else 'and'} {kind} {left_bits}, {right_bits}")
            flushed = emitter.value(f"select {predicate} {equal}, {kind} {equal_bits}, {kind} {chosen}")
        elif op == "mul":
            # Binary64 represents the exact product of any two finite binary32
            # inputs. ARM tests tininess before rounding back to binary32.
            doubles = f"<{layout.count} x double>"
            exact_left = emitter.value(f"fpext {floats} {left} to {doubles}")
            exact_right = emitter.value(f"fpext {floats} {right} to {doubles}")
            product = emitter.value(f"fmul {doubles} {exact_left}, {exact_right}")
            lower = "<" + ", ".join(["double 0xB810000000000000"] * layout.count) + ">"
            upper = "<" + ", ".join(["double 0x3810000000000000"] * layout.count) + ">"
            negative_bound = emitter.value(f"fcmp ogt {doubles} {product}, {lower}")
            positive_bound = emitter.value(f"fcmp olt {doubles} {product}, {upper}")
            tiny = emitter.value(f"and {predicate} {negative_bound}, {positive_bound}")
            value = emitter.value(f"fptrunc {doubles} {product} to {floats}")
            raw = emitter.value(f"bitcast {floats} {value} to {kind}")
            sign = emitter.value(f"and {kind} {raw}, {integer_splat(layout, 0x80000000)}")
            flushed = emitter.value(f"select {predicate} {tiny}, {kind} {sign}, {kind} {raw}")
            unordered = emitter.value(f"fcmp uno {doubles} {product}, {product}")
        else:
            value = emitter.value(f"f{op} {floats} {left}, {right}")
            raw = emitter.value(f"bitcast {floats} {value} to {kind}")
            flushed = flush(raw)
            unordered = emitter.value(f"fcmp uno {floats} {value}, {value}")
        canonical = integer_splat(layout, 0x7fc00000)
        bits = emitter.value(f"select {predicate} {unordered}, {kind} {canonical}, {kind} {flushed}")
    return bit_halves(emitter, layout, bits)


def widen_vector_arithmetic(emitter, operation, args):
    layout = operation.shape
    signed, left_wide = operation.indices
    narrow = Shape(f"i{layout.width // 2}", layout.width // 2, layout.count)
    extension = "sext" if signed else "zext"

    def widen(halves):
        word = vector(emitter, narrow, halves)
        return emitter.value(f"{extension} {narrow.llvm_type} {word} to {layout.llvm_type}")

    left = vector(emitter, layout, args[:2]) if left_wide else widen(args[:2])
    right = widen(args[2:])
    opcode = operation.op.removeprefix("widen_")
    result = emitter.value(f"{opcode} {layout.llvm_type} {left}, {right}")
    return bit_halves(emitter, layout, result)


def signed_byte_shift(emitter, layout, left, right, arithmetic):
    kind = layout.llvm_type
    predicate = f"<{layout.count} x i1>"
    if layout.width > 8:
        byte = f"<{layout.count} x i8>"
        right = emitter.value(f"trunc {kind} {right} to {byte}")
        right = emitter.value(f"sext {byte} {right} to {kind}")
    negative = emitter.value(f"icmp slt {kind} {right}, zeroinitializer")
    opposite = emitter.value(f"sub {kind} zeroinitializer, {right}")
    magnitude = emitter.value(f"select {predicate} {negative}, {kind} {opposite}, {kind} {right}")
    maximum = integer_splat(layout, layout.width - 1)
    outside = emitter.value(f"icmp ugt {kind} {magnitude}, {maximum}")
    count = emitter.value(f"select {predicate} {outside}, {kind} {maximum}, {kind} {magnitude}")
    shifted_left = emitter.value(f"shl {kind} {left}, {count}")
    shifted_right = emitter.value(f"{'ashr' if arithmetic else 'lshr'} {kind} {left}, {count}")
    shifted = emitter.value(f"select {predicate} {negative}, {kind} {shifted_right}, {kind} {shifted_left}")
    if arithmetic:
        leftward = emitter.value(f"icmp eq {predicate} {negative}, zeroinitializer")
        outside = emitter.value(f"and {predicate} {outside}, {leftward}")
    return emitter.value(f"select {predicate} {outside}, {kind} zeroinitializer, {kind} {shifted}")


def lower_vector(emitter, operation, args):
    layout = operation.shape
    op = operation.op
    kind = layout.llvm_type
    words = max(2, layout.width * layout.count // 64)
    if op.startswith("arm_f32_"):
        return arm_neon_float(emitter, operation, args)
    if op in {"widen_add", "widen_sub", "widen_mul"}:
        return widen_vector_arithmetic(emitter, operation, args)
    if op in {"mul_high", "mul_even", "multiply_add_pairs"}:
        return multiply_grouped(emitter, operation, args)
    if op in {"byte_sad", "byte_sad_windows"}:
        return sum_byte_distances(emitter, operation, args)
    if op in {"horizontal_arithmetic", "alternating_sub_add", "dot_product"}:
        return grouped_lane_arithmetic(emitter, operation, args)
    if op in {"binary16_widen", "binary16_narrow"}:
        return lower_binary16(emitter, operation, args)
    if op in {"sext_vec", "zext_vec", "sitofp_vec", "fpext_vec", "fptrunc_vec", "x86_fptosi_near", "x86_fptosi_trunc"}:
        return convert_vector(emitter, operation, args)
    if op == "x86_pack_sat":
        return pack_x86_saturating(emitter, operation, args)
    if op == "x86_round":
        value = vector(emitter, layout, args)
        mode = ("roundeven", "floor", "ceil", "trunc")[operation.indices[0]]
        return bit_halves(emitter, layout, round_x86_vector(emitter, layout, value, mode))
    if op in {"mask_load", "mask_store", "gather"}:
        return masked_memory(emitter, operation, args)
    if op == "permute_words_256":
        source = vector(emitter, Shape("i32", 32, 8), args[:4])
        controls = vector(emitter, layout, args[4:])
        result = "poison"
        for index in range(layout.count):
            control = lane_bits(emitter, layout, controls, index)
            marked = emitter.value(f"and i64 {control}, 7")
            lane = emitter.value(f"extractelement <8 x i32> {source}, i64 {marked}")
            result = emitter.value(f"insertelement {kind} {result}, i32 {lane}, i32 {index}")
        return bit_halves(emitter, layout, result)
    if op == "splat":
        scalar = args[0]
        if layout.width != 64:
            scalar = emitter.value(f"trunc i64 {scalar} to i{layout.width}")
        if layout.floating:
            scalar = emitter.value(f"bitcast i{layout.width} {scalar} to {layout.llvm_lane}")
        result = broadcast(emitter, layout, scalar)
    else:
        left = vector(emitter, layout, args[:words])
        if op == "min_position_unsigned":
            name = f"llvm.vector.reduce.umin.v{layout.count}i16"
            emitter.intrinsics.add((name, "i16", (kind,)))
            minimum = emitter.value(f"call i16 @{name}({kind} {left})")
            minima = broadcast(emitter, layout, minimum)
            matching = emitter.value(f"icmp eq {kind} {left}, {minima}")
            indexes = ", ".join(f"i16 {index}" for index in range(layout.count))
            candidates = emitter.value(f"select <{layout.count} x i1> {matching}, "
                                       f"{kind} <{indexes}>, {kind} {integer_splat(layout, layout.count)}")
            first = emitter.value(f"call i16 @{name}({kind} {candidates})")
            result = emitter.value(f"insertelement {kind} zeroinitializer, i16 {minimum}, i32 0")
            result = emitter.value(f"insertelement {kind} {result}, i16 {first}, i32 1")
            return bit_halves(emitter, layout, result)
        if op == "abs_wrap":
            name = f"llvm.abs.v{layout.count}i{layout.width}"
            emitter.intrinsics.add((name, kind, (kind, "i1")))
            result = emitter.value(f"call {kind} @{name}({kind} {left}, i1 false)")
            return bit_halves(emitter, layout, result)
        if op == "extract":
            return [lane_bits(emitter, layout, left, operation.indices[0])]
        if op == "movemask":
            result = "0"
            for index in range(layout.count):
                lane = lane_bits(emitter, layout, left, index)
                sign = emitter.value(f"lshr i64 {lane}, {layout.width - 1}")
                bit = emitter.value(f"shl i64 {sign}, {index}") if index else sign
                result = emitter.value(f"or i64 {result}, {bit}")
            return [result]
        if op == "permute_within_128":
            control = vector(emitter, layout, args[words:])
            shift, zero_bit = operation.indices
            per_half = 128 // layout.width
            lane_kind = layout.llvm_lane
            result = "poison"
            for index in range(layout.count):
                selector = lane_bits(emitter, layout, control, index)
                control_bits = emitter.value(f"lshr i64 {selector}, {shift}") if shift else selector
                within = emitter.value(f"and i64 {control_bits}, {per_half - 1}")
                base = index & -per_half
                source = emitter.value(f"or i64 {within}, {base}") if base else within
                lane = emitter.value(f"extractelement {kind} {left}, i64 {source}")
                if zero_bit:
                    disable = emitter.value(f"icmp uge i64 {selector}, {zero_bit}")
                    lane = emitter.value(f"select i1 {disable}, {lane_kind} 0, {lane_kind} {lane}")
                result = emitter.value(f"insertelement {kind} {result}, {lane_kind} {lane}, i32 {index}")
            return bit_halves(emitter, layout, result)
        if op in {"extract_dynamic", "insert_dynamic"}:
            index = emitter.value(f"and i64 {args[-1]}, {layout.count - 1}")
            if operation.indices[0]:
                index = emitter.value(f"xor i64 {index}, {operation.indices[0]}")
            if op == "extract_dynamic":
                return [lane_bits(emitter, layout, left, index, "i64")]
            scalar = args[words]
            if layout.width != 64:
                scalar = emitter.value(f"trunc i64 {scalar} to {layout.llvm_lane}")
            result = emitter.value(f"insertelement {kind} {left}, {layout.llvm_lane} {scalar}, i64 {index}")
            return bit_halves(emitter, layout, result)
        if op in {"shl", "lshr", "ashr"}:
            amount = operation.indices[0]
            if amount >= layout.width and op != "ashr":
                return ["0"] * words
            amount = min(amount, layout.width - 1)
            result = emitter.value(f"{op} {kind} {left}, {integer_splat(layout, amount)}")
        elif op in {"shl_scalar", "lshr_scalar", "ashr_scalar"}:
            shift = emitter.value(f"and i64 {args[words]}, {layout.width - 1}")
            if layout.width != 64:
                shift = emitter.value(f"trunc i64 {shift} to i{layout.width}")
            amounts = broadcast(emitter, layout, shift)
            result = emitter.value(f"{op.removesuffix('_scalar')} {kind} {left}, {amounts}")
        elif op in {"shl_bounded", "lshr_bounded", "ashr_bounded"}:
            count = args[words]
            outside = emitter.value(f"icmp uge i64 {count}, {layout.width}")
            amount = emitter.value(f"select i1 {outside}, i64 {layout.width - 1}, i64 {count}")
            if layout.width != 64:
                amount = emitter.value(f"trunc i64 {amount} to i{layout.width}")
            amounts = broadcast(emitter, layout, amount)
            result = emitter.value(f"{op.removesuffix('_bounded')} {kind} {left}, {amounts}")
            if op != "ashr_bounded":
                result = emitter.value(f"select i1 {outside}, {kind} zeroinitializer, {kind} {result}")
        elif op in {"sqrt", "abs", "neg"}:
            if op == "neg":
                result = emitter.value(f"fneg {kind} {left}")
            else:
                name = f"llvm.{'sqrt' if op == 'sqrt' else 'fabs'}.v{layout.count}f{layout.width}"
                emitter.intrinsics.add((name, kind, (kind,)))
                result = emitter.value(f"call {kind} @{name}({kind} {left})")
        elif op == "insert":
            scalar = args[words]
            if layout.width != 64:
                scalar = emitter.value(f"trunc i64 {scalar} to i{layout.width}")
            if layout.floating:
                scalar = emitter.value(f"bitcast i{layout.width} {scalar} to {layout.llvm_lane}")
            result = emitter.value(f"insertelement {kind} {left}, {layout.llvm_lane} {scalar}, i32 {operation.indices[0]}")
        else:
            right = vector(emitter, layout, args[words:2 * words])
            if op in {"shuffle", "shuffle_with_zero"}:
                indices = operation.indices
                if op == "shuffle_with_zero":
                    live = tuple(index < 2 * layout.count for index in indices)
                    indices = tuple(index if valid else 0 for index, valid in zip(indices, live, strict=True))
                result = shuffle_lanes(emitter, kind, left, indices, right)
                if op == "shuffle_with_zero":
                    valid_lanes = ", ".join(f"i1 {str(valid).lower()}" for valid in live)
                    result = emitter.value(f"select <{layout.count} x i1> <{valid_lanes}>, "
                                           f"{kind} {result}, {kind} zeroinitializer")
            elif op == "blend_sign":
                control = vector(emitter, layout, args[2 * words:3 * words])
                predicate = f"<{layout.count} x i1>"
                negative = emitter.value(f"icmp slt {kind} {control}, zeroinitializer")
                result = emitter.value(f"select {predicate} {negative}, {kind} {right}, {kind} {left}")
            elif op in {"permute_bytes", "permute_lanes"}:
                control = vector(emitter, layout, args[2 * words:3 * words])
                result = permute_lanes(emitter, layout, left, right, control, operation.indices[0])
            elif op == "signed_byte_shift":
                result = signed_byte_shift(emitter, layout, left, right, operation.indices[0])
            elif op in {"shl_lanes", "lshr_lanes", "ashr_lanes"}:
                shift = emitter.value(f"and {kind} {right}, {integer_splat(layout, layout.width - 1)}")
                result = emitter.value(f"{op.removesuffix('_lanes')} {kind} {left}, {shift}")
            elif op in {"shl_lanes_bounded", "lshr_lanes_bounded", "ashr_lanes_bounded"}:
                predicate = f"<{layout.count} x i1>"
                cap = integer_splat(layout, layout.width - 1)
                outside = emitter.value(f"icmp ugt {kind} {right}, {cap}")
                shift = emitter.value(f"select {predicate} {outside}, {kind} {cap}, {kind} {right}")
                result = emitter.value(f"{op.removesuffix('_lanes_bounded')} {kind} {left}, {shift}")
                if op != "ashr_lanes_bounded":
                    result = emitter.value(f"select {predicate} {outside}, {kind} zeroinitializer, {kind} {result}")
            elif op in {"sadd_sat", "uadd_sat", "ssub_sat", "usub_sat"}:
                name = f"llvm.{op.replace('_', '.')}.v{layout.count}i{layout.width}"
                emitter.intrinsics.add((name, kind, (kind, kind)))
                result = emitter.value(f"call {kind} @{name}({kind} {left}, {kind} {right})")
            elif op == "average_round_up":
                either = emitter.value(f"or {kind} {left}, {right}")
                differences = emitter.value(f"xor {kind} {left}, {right}")
                correction = emitter.value(f"lshr {kind} {differences}, {integer_splat(layout, 1)}")
                result = emitter.value(f"sub {kind} {either}, {correction}")
            elif op == "apply_sign":
                predicate = f"<{layout.count} x i1>"
                negative = emitter.value(f"icmp slt {kind} {right}, zeroinitializer")
                zero = emitter.value(f"icmp eq {kind} {right}, zeroinitializer")
                negated = emitter.value(f"sub {kind} zeroinitializer, {left}")
                signed = emitter.value(f"select {predicate} {negative}, {kind} {negated}, {kind} {left}")
                result = emitter.value(f"select {predicate} {zero}, {kind} zeroinitializer, {kind} {signed}")
            elif op in {"smin", "umin", "smax", "umax"}:
                name = f"llvm.{op}.v{layout.count}i{layout.width}"
                emitter.intrinsics.add((name, kind, (kind, kind)))
                result = emitter.value(f"call {kind} @{name}({kind} {left}, {kind} {right})")
            elif op in {"fmin_second", "fmax_second"}:
                predicate = "olt" if op == "fmin_second" else "ogt"
                choose_left = emitter.value(f"fcmp {predicate} {kind} {left}, {right}")
                result = emitter.value(f"select <{layout.count} x i1> {choose_left}, {kind} {left}, {kind} {right}")
            elif op == "fma":
                third = vector(emitter, layout, args[2 * words:3 * words])
                if operation.indices:
                    negate_product, addend_mask = operation.indices
                    if negate_product:
                        left = emitter.value(f"fneg {kind} {left}")
                    if addend_mask:
                        negative = emitter.value(f"fneg {kind} {third}")
                        if addend_mask == -1:
                            third = negative
                        else:
                            lanes = ", ".join(f"i1 {str(bool(addend_mask & (1 << lane))).lower()}"
                                              for lane in range(layout.count))
                            third = emitter.value(f"select <{layout.count} x i1> <{lanes}>, "
                                                  f"{kind} {negative}, {kind} {third}")
                name = f"llvm.fma.v{layout.count}f{layout.width}"
                emitter.intrinsics.add((name, kind, (kind, kind, kind)))
                result = emitter.value(f"call {kind} @{name}({kind} {left}, {kind} {right}, {kind} {third})")
            elif op == "bitselect":
                third = vector(emitter, layout, args[2 * words:3 * words])
                on = emitter.value(f"and {kind} {left}, {right}")
                mask = emitter.value(f"xor {kind} {left}, {integer_splat(layout, -1)}")
                off = emitter.value(f"and {kind} {mask}, {third}")
                result = emitter.value(f"or {kind} {on}, {off}")
            elif op.startswith("cmp_"):
                comparison = "fcmp" if layout.floating else "icmp"
                condition = emitter.value(f"{comparison} {op[4:]} {kind} {left}, {right}")
                # ISA comparisons produce all-one integer lane masks.
                integer = Shape(f"i{layout.width}", layout.width, layout.count)
                layout = integer
                result = emitter.value(f"sext <{layout.count} x i1> {condition} to {layout.llvm_type}")
            else:
                if op in {"andn", "orn"}:
                    right = emitter.value(f"xor {kind} {right}, {integer_splat(layout, -1)}")
                    op = op[:-1]
                opcode = "f" + op if layout.floating else "or" if op == "nor" else op
                result = emitter.value(f"{opcode} {kind} {left}, {right}")
                if op == "nor":
                    result = emitter.value(f"xor {kind} {result}, {integer_splat(layout, -1)}")
    return bit_halves(emitter, layout, result)
