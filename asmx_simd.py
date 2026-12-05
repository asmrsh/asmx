"""Lift common SSE and NEON operations into the lane-ordered vector IR."""

from dataclasses import replace
import re
import struct

from asmx_float import X86_MASKS, memory, vex_fma_operands, vex_imm8, vex_predicate
from asmx_frame import STACK_ADJUST
from asmx_ir import Instruction
from asmx_reloc import reference
from asmx_types import vector_register_halves
from asmx_vector import Shape, VectorOperation, portable_halves, shape

V128 = shape("i64x2")
X86_REGISTER = r"%xmm(1[0-5]|[0-9])"
YMM_REGISTER = r"%ymm(1[0-5]|[0-9])"
X86_ALIGNED_MOVE = {"movaps", "movapd", "movdqa"}
X86_VECTOR_MOVE = X86_ALIGNED_MOVE | {"movups", "movupd", "movdqu"}
ARM_REGISTER = r"v(3[01]|[12][0-9]|[0-9])"
LANE_LETTERS = {"b": 8, "h": 16, "s": 32, "d": 64, "w": 16, "q": 64}


def vec(line, op, layout, dest, inputs, indices=()):
    low, *upper = dest
    return Instruction(line, "vector", low, tuple(inputs), vector=VectorOperation(op, layout, tuple(indices)),
                       upper=upper[0] if upper else None, extra_outputs=tuple(upper[1:]))


def integer_shape(width):
    return shape(f"i{width}x{128 // width}")


def portable_vector(op, args, line, identifier, number):
    memory_op, dot, memory_shape = op.partition(".")
    if memory_op in {"vload", "vstore"}:
        size = 128
        if dot:
            layout = shape(memory_shape)
            size = layout.width * layout.count
        if len(args) != 3:
            raise ValueError("expected vload vector, base, offset or vstore base, offset, vector")
        name, base, offset = args if memory_op == "vload" else (args[2], args[0], args[1])
        if not re.fullmatch(identifier, name):
            raise ValueError("expected a vector register")
        base, offset = (arg if re.fullmatch(identifier, arg) else number(arg) for arg in (base, offset))
        halves = portable_halves(name, size // 64)
        pointer = "$vector_address"
        result = [Instruction(line, "add", pointer, (base, offset))]
        for part, register in enumerate(halves[:size // 64]):
            displacement = 8 * part
            if memory_op == "vload":
                result.append(Instruction(line, "load64", register, (pointer, displacement)))
            else:
                result.append(Instruction(line, "store64", "", (pointer, displacement, register)))
        if memory_op == "vload" and size == 64:
            result.append(Instruction(line, "mov", halves[1], (0,)))
        return result
    if not op.startswith("v") or "." not in op:
        return []
    mnemonic, name = op[1:].split(".", 1)
    layout = shape(name)
    if not args or not re.fullmatch(identifier, args[0]):
        raise ValueError("expected a vector instruction destination")
    dest, *sources = args
    words = max(2, layout.width * layout.count // 64)
    outputs = portable_halves(dest, words)
    pairs = {"add", "sub", "mul", "div"}
    integer = {"and", "or", "xor", "andn", "orn", "sadd_sat", "uadd_sat", "ssub_sat", "usub_sat"}
    comparisons = {"cmpeq", "cmplt", "cmple", "cmult", "cmule"}
    shifts = {"shl", "lshr", "ashr"}
    floats = {"sqrt", "abs", "neg", "fma"}
    indices = []

    def registers(values):
        if not all(re.fullmatch(identifier, value) for value in values):
            raise ValueError("expected vector register operands")
        return [part for value in values for part in portable_halves(value, words)]

    if mnemonic in pairs | integer | comparisons:
        if len(sources) != 2 or (mnemonic in integer and layout.floating) or (mnemonic == "div" and not layout.floating):
            raise ValueError(f"unsupported operands for {op}")
        inputs = registers(sources)
        if mnemonic in comparisons:
            predicate = {"cmpeq": "eq", "cmplt": "slt", "cmple": "sle", "cmult": "ult", "cmule": "ule"}[mnemonic]
            if layout.floating:
                if mnemonic in {"cmult", "cmule"}:
                    raise ValueError("unsigned predicates require integer lanes")
                predicate = {"eq": "oeq", "slt": "olt", "sle": "ole"}[predicate]
            mnemonic = "cmp_" + predicate
    elif mnemonic in floats:
        count = 3 if mnemonic == "fma" else 1
        if not layout.floating or len(sources) != count:
            raise ValueError(f"unsupported operands for {op}")
        inputs = registers(sources)
    elif mnemonic in shifts:
        if len(sources) != 2 or layout.floating:
            raise ValueError(f"unsupported operands for {op}")
        inputs = registers(sources[:1])
        count = number(sources[1])
        if count < 0:
            raise ValueError("negative vector shift count")
        indices = [count]
    elif mnemonic in {"extract", "insert", "splat"}:
        count = {"extract": 2, "insert": 3, "splat": 1}[mnemonic]
        if len(sources) != count:
            raise ValueError(f"invalid operand count for {op}")
        inputs = registers(sources[:1]) if mnemonic != "splat" else []
        if mnemonic == "extract":
            outputs = (dest,)
        else:
            scalar = sources[0] if mnemonic == "splat" else sources[1]
            inputs.append(scalar if re.fullmatch(identifier, scalar) else number(scalar))
        if mnemonic != "splat":
            index = number(sources[-1])
            if not 0 <= index < layout.count:
                raise ValueError("vector lane index out of range")
            indices = [index]
    elif mnemonic == "shuffle":
        if len(sources) != 2 + layout.count:
            raise ValueError(f"invalid shuffle mask for {op}")
        inputs = registers(sources[:2])
        indices = [number(value) for value in sources[2:]]
        if any(not 0 <= value < 2 * layout.count for value in indices):
            raise ValueError("shuffle lane index out of range")
    else:
        raise ValueError(f"unsupported vector instruction {op}")
    return [vec(line, mnemonic, layout, outputs, inputs, indices)]


def x86_halves(token):
    match = re.fullmatch(X86_REGISTER, token)
    if not match:
        raise ValueError(f"expected a 128-bit XMM register, got {token!r}")
    return f"xmm{match[1]}_lo", f"xmm{match[1]}_hi"


def ymm_parts(token):
    if not (match := re.fullmatch(YMM_REGISTER, token)):
        raise ValueError(f"expected a 256-bit YMM register, got {token!r}")
    return vector_register_halves("x86_64", int(match[1]), 4)


def x86_synced(line, dest):
    return Instruction(line, "mov32", dest[0].removesuffix("_lo") + "_f32", (dest[0],))


def memory_halves(line, registers, operation, base, offset, frame_access, abi, alignment=1, basis=None):
    result = []
    for part, register in enumerate(registers):
        position = offset + 8 * part
        if base == "sp" or basis:
            inst = frame_access(abi, line, operation, register, position, basis=basis)
            if part == 0 and alignment > 1:
                inst = replace(inst, alignment=alignment)
        elif operation.startswith("load"):
            inst = Instruction(line, operation, register, (base, position), alignment=alignment if part == 0 else 1)
        else:
            inst = Instruction(line, operation, "", (base, position, register), alignment=alignment if part == 0 else 1)
        result.append(inst)
    return result


def x86_memory(line, registers, operation, address, parse_address, frame_access, alignment=1):
    if address.endswith("(%rip)"):
        ref = reference(address.removesuffix("(%rip)"))
        return [Instruction(line, "data_" + operation, register if operation.startswith("load") else "",
                            () if operation.startswith("load") else (register,),
                            reference=replace(ref, offset=ref.offset + 8 * i), alignment=alignment if not i else 1)
                for i, register in enumerate(registers)]
    base, offset = parse_address(address)
    return memory_halves(line, registers, operation, base, offset, frame_access, "x86_64", alignment)


X86_PACKED = {
    **{f"{op}{suffix}": (keyword, integer_shape(width)) for op, keyword in
       (("padd", "add"), ("psub", "sub"), ("pcmpeq", "cmp_eq"), ("pcmpgt", "cmp_sgt"))
       for suffix, width in (("b", 8), ("w", 16), ("d", 32), ("q", 64))},
    **{f"p{op}{suffix}": (keyword, integer_shape(width)) for op, keyword in
       (("addus", "uadd_sat"), ("adds", "sadd_sat"), ("subus", "usub_sat"), ("subs", "ssub_sat"))
       for suffix, width in (("b", 8), ("w", 16))},
    "pmullw": ("mul", integer_shape(16)),
    "pmulld": ("mul", integer_shape(32)),
    **{f"p{op}{sign}{suffix}": (sign + op, integer_shape(width))
       for op in ("min", "max") for sign in ("s", "u")
       for suffix, width in (("b", 8), ("w", 16), ("d", 32))},
    **{f"psign{suffix}": ("apply_sign", integer_shape(width))
       for suffix, width in (("b", 8), ("w", 16), ("d", 32))},
    "pavgb": ("average_round_up", integer_shape(8)),
    "pavgw": ("average_round_up", integer_shape(16)),
    **{name: (op, V128) for name, op in
       (("pand", "and"), ("por", "or"), ("pxor", "xor"), ("pandn", "andn"),
        ("andps", "and"), ("andpd", "and"), ("orps", "or"), ("orpd", "or"),
        ("xorps", "xor"), ("xorpd", "xor"), ("andnps", "andn"), ("andnpd", "andn"))},
    **{f"{op}{suffix}": (op, shape(layout)) for op in ("add", "sub", "mul", "div")
       for suffix, layout in (("ps", "f32x4"), ("pd", "f64x2"))},
    **{f"{op}{suffix}": ("f" + op + "_second", shape(layout)) for op in ("min", "max")
       for suffix, layout in (("ps", "f32x4"), ("pd", "f64x2"))},
    **{f"cmp{op}{suffix}": ("cmp_" + predicate, shape(layout)) for op, predicate in X86_MASKS.items()
       for suffix, layout in (("ps", "f32x4"), ("pd", "f64x2"))},
}


def read_lane(line, parts, width, lane, dest):
    layout = integer_shape(width)
    half = lane * width // 64
    inputs = (parts[0], 0) if not half else (0, parts[1])
    return vec(line, "extract", layout, (dest,), inputs, (lane,))


def write_lane(line, target, source, width, lane, scalar):
    half, shift = divmod(width * lane, 64)
    other = 1 - half
    operations = []
    if width < 64:
        mask = (1 << width) - 1
        bits = "$vector_insert_bits"
        old = "$vector_insert_old"
        operations.extend([Instruction(line, "and", bits, (scalar, mask)),
                           Instruction(line, "shl", bits, (bits, shift)),
                           Instruction(line, "and", old, (source[half], ~(mask << shift)))])
        operation, values = "or", (old, bits)
    else:
        operation, values = "mov", (scalar,)
    operations.append(Instruction(line, operation, target[half], values))
    if target[other] != source[other]:
        operations.append(Instruction(line, "copy_lane", target[other], (source[other],)))
    return operations


def x86_lane(op, args, vex, line, access, immediate, reg64, reg32):
    match = re.fullmatch(r"p(extr|insr)([bwdq])", op)
    if not match:
        return []
    width = {"b": 8, "w": 16, "d": 32, "q": 64}[match[2]]
    extract = match[1] == "extr"
    if len(args) != (3 if extract or not vex else 4):
        raise ValueError("invalid x86 vector element operands")
    selector = immediate(args[0], "$")
    if not 0 <= selector <= 255:
        raise ValueError("expected an 8-bit vector element selector")
    lane = selector % (128 // width)
    register = reg64 if width == 64 else reg32
    scratch = "$x86_lane_scalar"
    if extract:
        target = args[2]
        if target.startswith("%") and not target.startswith("%gs:"):
            return [read_lane(line, x86_halves(args[1]), width, lane, register(target))]
        return [read_lane(line, x86_halves(args[1]), width, lane, scratch),
                *access(f"store{width}", scratch, target)]
    source = args[1]
    target = x86_halves(args[-1])
    previous = x86_halves(args[-2]) if vex else target
    if not source.startswith("%") or source.startswith("%gs:"):
        prep = access(f"load{width}", scratch, source)
        value = scratch
    else:
        prep = []
        value = register(source)
    synced = x86_synced(line, target)
    if lane * width >= 64:
        # Upper-lane inserts leave the lower scalar views unchanged.
        prefix = previous[0].removesuffix("_lo")
        synced = Instruction(line, "copy_lane", synced.destination, (prefix + "_f32",))
    return [*prep, *write_lane(line, target, previous, width, lane, value), synced]


def copy_x86_vector(line, dest, source):
    # Register operands and destinations can alias, including across 128-bit lanes.
    temps = tuple(f"$x86_copy_{line}_{i}" for i in range(len(dest)))
    return [*(Instruction(line, "copy_lane", reg, (value,)) for reg, value in zip(temps, source, strict=True)),
            *(Instruction(line, "copy_lane", reg, (value,)) for reg, value in zip(dest, temps, strict=True))]


X86_MASKED_MOVES = {"vmaskmovps": 32, "vmaskmovpd": 64, "vpmaskmovd": 32, "vpmaskmovq": 64}
X86_GATHER_WIDTHS = {
    "vpgatherdd": (32, 32), "vpgatherdq": (64, 32), "vpgatherqd": (32, 64), "vpgatherqq": (64, 64),
    "vgatherdps": (32, 32), "vgatherdpd": (64, 32), "vgatherqps": (32, 64), "vgatherqpd": (64, 64),
}


def vector_frame_access(inst, basis=None):
    vector_op = inst.vector
    mode = "load" if vector_op.op == "mask_load" else "store"
    width = vector_op.shape.width * vector_op.shape.count
    return replace(inst, op=f"frame_{mode}{width}", operands=inst.operands[1:], basis=basis)


def masked_x86(op, args, line, address, parse_address):
    if op not in X86_MASKED_MOVES and op not in X86_GATHER_WIDTHS:
        return []
    if len(args) != 3:
        raise ValueError("expected three AVX masked memory operands")

    def parts(token):
        return ymm_parts(token) if re.fullmatch(YMM_REGISTER, token) else x86_halves(token)

    if op in X86_MASKED_MOVES:
        source, mask, dest = args
        read = bool(re.fullmatch(X86_REGISTER, dest) or re.fullmatch(YMM_REGISTER, dest))
        operand = source if read else dest
        values, masks = parts(dest if read else source), parts(mask)
        if len(values) != len(masks):
            raise ValueError("AVX mask and data registers must have the same width")
        width = X86_MASKED_MOVES[op]
        layout = shape(f"i{width}x{64 * len(values) // width}")
        if operand.endswith(("(%rsp)", "(%rbp)")):
            base, displacement = parse_address(operand)
            prep = []
        else:
            prep, base = address(operand, line)
            displacement = 0
        inputs = (base, displacement, *masks)
        if read:
            inst = vec(line, "mask_load", layout, values, inputs)
        else:
            inst = vec(line, "mask_store", layout, ("",), (*inputs, *values))
        if base == "sp":
            inst = vector_frame_access(inst)
        return [*prep, inst, *([x86_synced(line, values)] if read else [])]

    mask, operand, dest = args
    match = re.fullmatch(r"([^()]*)\(\s*(%[a-z0-9]+)?\s*,\s*(%[xy]mm[0-9]+)\s*(?:,\s*([1248])\s*)?\)", operand)
    if not match:
        raise ValueError(f"expected an AVX VSIB address, got {operand!r}")
    displacement, base_reg, index_reg, scale = match.groups()
    if base_reg == "%rsp":
        raise ValueError("AVX gather cannot use the source stack pointer as its base")
    width, index_width = X86_GATHER_WIDTHS[op]
    values, masks, indices = parts(dest), parts(mask), parts(index_reg)
    if len({values[0], masks[0], indices[0]}) != 3:
        raise ValueError("AVX gather destination, mask and index must be distinct registers")
    count = min(64 * len(values) // width, 64 * len(indices) // index_width)
    if (len(values) != len(masks) or 64 * len(values) != max(128, count * width)
            or 64 * len(indices) != max(128, count * index_width)):
        raise ValueError("invalid AVX gather register widths")
    prep, base = address(f"{displacement}({base_reg})" if base_reg else displacement or "0", line)
    layout = shape(f"i{width}x{64 * len(values) // width}")
    inst = vec(line, "gather", layout, values, (base, 0, *masks, *values, *indices),
               (count, index_width, int(scale or 1)))
    return [*prep, inst, x86_synced(line, values),
            *(Instruction(line, "mov", reg, (0,)) for reg in masks),
            x86_synced(line, masks)]


# Element widths and the conversion before packing the output register.
X86_FP_CONVERT = {
    "cvtdq2ps": ("i32", "f32", "sitofp_vec"),
    "cvtdq2pd": ("i32", "f64", "sitofp_vec"),
    "cvtps2pd": ("f32", "f64", "fpext_vec"),
    "cvtpd2ps": ("f64", "f32", "fptrunc_vec"),
    "cvtps2dq": ("f32", "i32", "x86_fptosi_near"),
    "cvttps2dq": ("f32", "i32", "x86_fptosi_trunc"),
    "cvtpd2dq": ("f64", "i32", "x86_fptosi_near"),
    "cvttpd2dq": ("f64", "i32", "x86_fptosi_trunc"),
}
X86_PACK_SAT = {"packsswb": (16, True), "packuswb": (16, False),
                "packssdw": (32, True), "packusdw": (32, False)}


def x86_half_convert(op, args, line, access):
    if op == "cvtph2ps" and len(args) == 2:
        source, destination = args
        result = ymm_parts(destination) if re.fullmatch(YMM_REGISTER, destination) else x86_halves(destination)
        width = len(result) // 2
        prep = []
        if re.fullmatch(X86_REGISTER, source):
            inputs = x86_halves(source)[:width]
        else:
            inputs = ("$half_low", "$half_high")[:width]
            prep = access(inputs, "load64", source, 1)
        layout = shape(f"i32x{width * 4}")
        return [*prep, vec(line, "binary16_widen", layout, result, inputs), x86_synced(line, result)]
    if op == "cvtps2ph" and len(args) == 3:
        immediate, source, destination = args
        selector = vex_imm8(immediate)
        rounding = 0 if selector & 4 else selector & 3
        inputs = ymm_parts(source) if re.fullmatch(YMM_REGISTER, source) else x86_halves(source)
        layout = shape(f"i16x{len(inputs) * 2}")
        if re.fullmatch(X86_REGISTER, destination):
            result = x86_halves(destination)
            return [vec(line, "binary16_narrow", layout, result, inputs, (rounding,)), x86_synced(line, result)]
        result = ("$half_low", "$half_high")
        stores = access(result[:len(inputs) // 2], "store64", destination, 1)
        return [vec(line, "binary16_narrow", layout, result, inputs, (rounding,)), *stores]
    return []


def x86_packed_convert(op, args, vex, line, scalar_access, vector_access):
    if not args:
        return []
    target = args[-1]
    if not re.fullmatch(X86_REGISTER, target) and not (vex and re.fullmatch(YMM_REGISTER, target)):
        return []
    # Only VEX double narrowing can use an x/y suffix to disambiguate memory width.
    wide_narrowing = vex and op[-1:] in {"x", "y"} and op[:-1] in {"cvtpd2ps", "cvtpd2dq", "cvttpd2dq"}
    conversion = X86_FP_CONVERT.get(op[:-1] if wide_narrowing else op)
    widening = re.fullmatch(r"pmov([sz])x(bw|bd|bq|wd|wq|dq)", op)
    rounding = re.fullmatch(r"roundp([sd])", op)
    if not (conversion or widening or rounding or op in X86_PACK_SAT):
        return []
    dest = ymm_parts(target) if re.fullmatch(YMM_REGISTER, target) else x86_halves(target)
    output_bits = 64 * len(dest)
    prep = []

    def read(token, bits, alignment=1):
        if re.fullmatch(X86_REGISTER, token):
            if bits > 128:
                raise ValueError("packed conversion requires a YMM source")
            return x86_halves(token)[:max(1, bits // 64)]
        if re.fullmatch(YMM_REGISTER, token):
            if not vex or bits != 256:
                raise ValueError("packed conversion requires an XMM source")
            return ymm_parts(token)
        if token.startswith(("%xmm", "%ymm", "%mm", "%zmm")):
            raise ValueError(f"invalid packed conversion operand {token!r}")
        regs = tuple(f"$x86_convert_{i}" for i in range(max(1, bits // 64)))
        if bits < 64:
            prep.extend(scalar_access(f"load{bits}", regs[0], token))
        else:
            prep.extend(vector_access(regs, "load64", token, alignment))
        return regs

    if conversion and len(args) == 2:
        src, dst, operation = conversion
        src_width, dst_width = int(src[1:]), int(dst[1:])
        if src_width > dst_width:
            if output_bits != 128:
                raise ValueError("packed double narrowing requires an XMM destination")
            if wide_narrowing:
                if re.fullmatch(X86_REGISTER, args[0]) or re.fullmatch(YMM_REGISTER, args[0]):
                    raise ValueError("packed double narrowing size suffix requires a memory source")
                source_bits = 256 if op.endswith("y") else 128
            elif vex and not re.fullmatch(X86_REGISTER, args[0]) and not re.fullmatch(YMM_REGISTER, args[0]):
                raise ValueError("packed double narrowing with memory requires an x or y size suffix")
            else:
                source_bits = 256 if re.fullmatch(YMM_REGISTER, args[0]) else 128
            lanes = source_bits // src_width
        else:
            lanes = output_bits // dst_width
        layout = Shape(dst, dst_width, lanes)
        source_bits = lanes * src_width
        access_alignment = 16 if not vex and source_bits == 128 else 1
        inputs = read(args[0], source_bits, access_alignment)
        inst = vec(line, operation, layout, dest, inputs, (src_width,))
    elif widening and len(args) == 2:
        widths = {"b": 8, "w": 16, "d": 32, "q": 64}
        src_width, dst_width = (widths[ch] for ch in widening[2])
        layout = shape(f"i{dst_width}x{output_bits // dst_width}")
        inputs = read(args[0], layout.count * src_width)
        inst = vec(line, "sext_vec" if widening[1] == "s" else "zext_vec", layout, dest, inputs, (src_width,))
    elif rounding and len(args) == 3:
        selector = vex_imm8(args[0])
        mode = 0 if selector & 4 else selector & 3
        width = 32 if rounding[1] == "s" else 64
        layout = shape(f"f{width}x{output_bits // width}")
        inputs = read(args[1], output_bits, 1 if vex else 16)
        inst = vec(line, "x86_round", layout, dest, inputs, (mode,))
    elif op in X86_PACK_SAT and len(args) == (3 if vex else 2):
        width, signed = X86_PACK_SAT[op]
        layout = shape(f"i{width // 2}x{output_bits // (width // 2)}")
        left = (ymm_parts if output_bits == 256 else x86_halves)(args[1])
        right = read(args[0], output_bits, 1 if vex else 16)
        inst = vec(line, "x86_pack_sat", layout, dest, (*left, *right), (signed,))
    else:
        return []
    return [*prep, inst, x86_synced(line, dest)]


X86_GROUPED_ARITHMETIC = {
    "pmulhw": ("mul_high", "i16", (True, False)), "pmulhuw": ("mul_high", "i16", (False, False)),
    "pmulhrsw": ("mul_high", "i16", (True, True)),
    "pmuldq": ("mul_even", "i64", (True,)), "pmuludq": ("mul_even", "i64", (False,)),
    "pmaddwd": ("multiply_add_pairs", "i32", (True,)),
    "pmaddubsw": ("multiply_add_pairs", "i16", (False,)),
    "psadbw": ("byte_sad", "i64", ()), "mpsadbw": ("byte_sad_windows", "i16", ()),
    "dpps": ("dot_product", "f32", ()), "dppd": ("dot_product", "f64", ()),
    **{f"addsubp{suffix}": ("alternating_sub_add", lane, ()) for suffix, lane in (("s", "f32"), ("d", "f64"))},
    **{op + suffix: ("horizontal_arithmetic", lane, (subtract, saturated))
       for op, subtract in (("phadd", False), ("phsub", True), ("hadd", False), ("hsub", True))
       for suffix, lane, saturated in ((("w", "i16", False), ("d", "i32", False), ("sw", "i16", True))
                                      if op.startswith("p") else (("ps", "f32", False), ("pd", "f64", False)))},
}
X86_GROUPED_IMMEDIATE = {"mpsadbw", "dpps", "dppd"}


def x86_grouped_arithmetic(op, args, vex, line, access):
    if op not in X86_GROUPED_ARITHMETIC:
        return []
    immediate = op in X86_GROUPED_IMMEDIATE
    if len(args) != 2 + int(vex) + int(immediate):
        return []
    operation, lane, options = X86_GROUPED_ARITHMETIC[op]
    if immediate:
        options = (vex_imm8(args[0]),)
        args = args[1:]
    wide = vex and re.fullmatch(YMM_REGISTER, args[-1])
    if wide and op == "dppd":
        raise ValueError("VDPPD requires XMM registers")
    parts = ymm_parts if wide else x86_halves
    target = parts(args[-1])
    left = parts(args[1])
    if args[0].startswith(("%xmm", "%ymm")):
        right = parts(args[0])
        prep = []
    else:
        right = tuple(f"$x86_grouped_right_{i}" for i in range(len(target)))
        prep = access(right, "load64", args[0], 1 if vex else 16)
    layout = shape(f"{lane}x{64 * len(target) // int(lane[1:])}")
    inst = vec(line, operation, layout, target, (*left, *right), options)
    return [*prep, inst, x86_synced(line, target)]


def vex_packed_float(op, args, line, vector_access):
    compare = re.fullmatch(r"cmp([a-z_]*)p([sd])", op)
    fused = re.fullmatch(r"(fmadd|fmsub|fnmadd|fnmsub|fmaddsub|fmsubadd)(132|213|231)p([sd])", op)
    if not compare and not fused:
        return []
    selector = None
    if compare and not compare[1] and len(args) == 4:
        selector, *args = args
    if len(args) != 3:
        return []
    source, middle, target = args
    parts = ymm_parts if re.fullmatch(YMM_REGISTER, target) else x86_halves
    dest, left = parts(target), parts(middle)
    precision = fused[3] if fused else compare[2]
    width = 32 if precision == "s" else 64
    lanes = len(dest) * 64 // width
    layout = shape(f"f{width}x{lanes}")
    if compare:
        predicate = vex_predicate(compare[1], selector)
        if predicate is None:
            return []
    prep = []
    if source.startswith(("%xmm", "%ymm")):
        right = parts(source)
    else:
        right = tuple(f"$vex_fp_lane_{i}" for i in range(len(dest)))
        prep = vector_access(right, "load64", source, 1)
    if compare:
        inst = vec(line, "cmp_" + predicate, layout, dest, (*left, *right))
    else:
        multiplicand, multiplier, addend = vex_fma_operands(fused[2], dest, left, right)
        signs = {"fmsub": (False, -1), "fnmadd": (True, 0), "fnmsub": (True, -1),
                 "fmaddsub": (False, (1 << lanes) // 3), "fmsubadd": (False, 2 * ((1 << lanes) // 3))}
        inst = vec(line, "fma", layout, dest, (*multiplicand, *multiplier, *addend), signs.get(fused[1], ()))
    return [*prep, inst, x86_synced(line, dest)]


X86_BLEND_WIDTH = {"pblendw": 16, "pblendd": 32, "blendps": 32, "blendpd": 64,
                   "pblendvb": 8, "blendvps": 32, "blendvpd": 64}
X86_UNPACK_WIDTH = {"bw": 8, "wd": 16, "dq": 32, "qdq": 64, "ps": 32, "pd": 64}
X86_SHUFFLE_WIDTH = {"pshufb": 8, "palignr": 8, "pslldq": 8, "psrldq": 8,
                     "pshuflw": 16, "pshufhw": 16, "pshufd": 32, "shufps": 32, "shufpd": 64,
                     "permilps": 32, "permilpd": 64}
X86_BROADCAST_WIDTH = {"broadcastss": 32, "broadcastsd": 64, "pbroadcastb": 8, "pbroadcastw": 16,
                       "pbroadcastd": 32, "pbroadcastq": 64}


def x86_duplicate(op, args, vex, line, scalar_access, vector_access):
    if len(args) != 2:
        return []
    source, dest = args
    wide = vex and re.fullmatch(YMM_REGISTER, dest)
    if op in X86_BROADCAST_WIDTH and vex:
        if op == "broadcastsd" and not wide:
            raise ValueError("VBROADCASTSD requires a YMM destination")
        target = (ymm_parts if wide else x86_halves)(dest)
        width = X86_BROADCAST_WIDTH[op]
        if re.fullmatch(X86_REGISTER, source):
            low = x86_halves(source)[0]
            value = low if width == 64 else low.removesuffix("_lo") + "_f32"
            prep = []
        else:
            value = "$x86_broadcast_lane"
            prep = scalar_access(f"load{width}", value, source)
        layout = shape(f"i{width}x{64 * len(target) // width}")
        return [*prep, vec(line, "splat", layout, target, (value,)), x86_synced(line, target)]
    if op in {"broadcasti128", "broadcastf128"} and vex:
        target = ymm_parts(dest)
        source_parts = ("$x86_splat128_low", "$x86_splat128_high")
        prep = vector_access(source_parts, "load64", source, 1)
        return [*prep, *copy_x86_vector(line, target, source_parts * 2), x86_synced(line, target)]
    if op not in {"movddup", "movsldup", "movshdup"}:
        return []
    parts = ymm_parts if wide else x86_halves
    target = parts(dest)
    width = 64 if op == "movddup" else 32
    memory_words = 1 if op == "movddup" and not wide else len(target)
    prep = []
    if source.startswith(("%xmm", "%ymm")):
        values = parts(source)[:memory_words]
    else:
        values = tuple(f"$x86_duplicate_{i}" for i in range(memory_words))
        prep = vector_access(values, "load64", source, 1 if vex or memory_words == 1 else 16)
    if width == 64:
        code = copy_x86_vector(line, target, tuple(values[i & ~1] for i in range(len(target))))
    else:
        layout = shape(f"i32x{2 * len(target)}")
        indices = tuple((i & ~1) + int(op == "movshdup") for i in range(layout.count))
        code = [vec(line, "shuffle", layout, target, values * 2, indices)]
    return [*prep, *code, replace(x86_synced(line, target), propagate_undefined=True)]


def x86_vex_lane_moves(op, args, line, access):
    if op not in {"movlps", "movhps", "movlpd", "movhpd", "movhlps", "movlhps"}:
        return []
    high = op in {"movhps", "movhpd", "movlhps"}
    if len(args) == 2 and op not in {"movhlps", "movlhps"}:
        source, dest = args
        return access("store64", x86_halves(source)[high], dest)
    if len(args) != 3:
        return []
    source, merge, dest = args
    target, origin = x86_halves(dest), x86_halves(merge)
    prep = []
    if op in {"movhlps", "movlhps"}:
        value = x86_halves(source)[not high]
    else:
        value = "$x86_lane_load"
        prep = access("load64", value, source)
    inputs = (origin[0], value) if high else (value, origin[1])
    if high and target[0] == origin[0]:
        return [*prep, Instruction(line, "copy_lane", target[1], (value,))]
    result = [*prep, *copy_x86_vector(line, target, inputs)]
    if high:
        single = target[0].removesuffix("_lo") + "_f32"
        alias = origin[0].removesuffix("_lo") + "_f32"
        result.append(Instruction(line, "copy_lane", single, (alias,)))
    else:
        result.append(replace(x86_synced(line, target), propagate_undefined=True))
    return result


def x86_packed_shuffle(op, args, vex, line, access):
    unpack = re.fullmatch(r"(?:punpck([lh])(bw|wd|dq|qdq)|unpck([lh])(ps|pd))", op)
    if not (unpack or op in X86_SHUFFLE_WIDTH or op in X86_BLEND_WIDTH) or not args:
        return []
    if not vex and op in {"pblendd", "permilps", "permilpd"}:
        return []
    dest = args[-1]
    wide = vex and re.fullmatch(YMM_REGISTER, dest)
    parts = ymm_parts if wide else x86_halves
    target = parts(dest)
    width = (X86_UNPACK_WIDTH[unpack[2] or unpack[4]] if unpack else
             X86_BLEND_WIDTH[op] if op in X86_BLEND_WIDTH else X86_SHUFFLE_WIDTH[op])
    count = 64 * len(target) // width
    per_half = 128 // width
    layout = shape(f"i{width}x{count}")
    prep = []

    def read(token):
        if token.startswith(("%xmm", "%ymm")):
            return parts(token)
        registers = tuple(f"$x86_shuffle_{i}" for i in range(len(target)))
        prep.extend(access(registers, "load64", token, 1 if vex else 16))
        return registers

    ordinary = 3 if vex else 2
    if op in {"blendvps", "blendvpd", "pblendvb"}:
        if vex and len(args) == 4:
            mask, source, left, _ = args
        elif not vex and (len(args) == 2 or len(args) == 3 and args[0] == "%xmm0"):
            mask, (source, left) = "%xmm0", args[-2:]
        else:
            return []
        inst = vec(line, "blend_sign", layout, target, (*parts(left), *read(source), *parts(mask)))
    elif op == "pshufb" and len(args) == ordinary:
        inst = vec(line, "permute_within_128", layout, target, (*parts(args[1]), *read(args[0])), (0, 128))
    elif op.startswith("permil") and len(args) == 3 and not args[0].startswith("$"):
        inst = vec(line, "permute_within_128", layout, target, (*parts(args[1]), *read(args[0])), (int(width == 64), 0))
    else:
        zeros = (0,) * len(target)
        zero_lane = 2 * count
        if unpack and len(args) == ordinary:
            left, right = parts(args[1]), read(args[0])
            start = per_half // 2 if (unpack[1] or unpack[3]) == "h" else 0
            indices = tuple(lane + base + source for base in range(0, count, per_half)
                            for lane in range(start, start + per_half // 2) for source in (0, count))
        elif op in {"palignr", "shufps", "shufpd", "pblendw", "pblendd", "blendps", "blendpd"} and len(args) == ordinary + 1:
            selector = vex_imm8(args[0])
            left, right = parts(args[2]), read(args[1])
            if op == "palignr":
                left, right = right, left
                indices = tuple((base + (lane % 16) + (count if lane >= 16 else 0)) if lane < 32 else zero_lane
                                for base in range(0, count, 16) for lane in range(selector, selector + 16))
            elif op == "shufps":
                indices = tuple(base + ((selector >> (2 * lane)) & 3) + (count if lane >= 2 else 0)
                                for base in range(0, count, 4) for lane in range(4))
            elif op == "shufpd":
                indices = tuple((lane & ~1) + ((selector >> lane) & 1) + (count if lane & 1 else 0)
                                for lane in range(count))
            else:
                indices = tuple(lane + (count if selector & (1 << (lane & 7)) else 0) for lane in range(count))
        elif (op in {"pslldq", "psrldq", "pshufd", "pshuflw", "pshufhw", "permilps", "permilpd"}
              and len(args) == (ordinary if op in {"pslldq", "psrldq"} else 3)):
            selector = vex_imm8(args[0])
            if op == "pshufd" and selector == 0 and not vex and not args[1].startswith("%"):
                # The other bytes can be ABI padding and do not contribute to the splat.
                current = "$x86_splat"
                return [*access((current,), "load32", args[1], 16), vec(line, "splat", layout, target, (current,)),
                        x86_synced(line, target)]
            shift_bytes = op in {"pslldq", "psrldq"}
            left, right = (parts(args[1]) if shift_bytes else read(args[1])), zeros
            if shift_bytes:
                shift = selector if op == "psrldq" else -selector
                indices = tuple(base + lane if 0 <= lane < 16 else zero_lane for base in range(0, count, 16)
                                for lane in range(shift, shift + 16))
            elif op in {"pshuflw", "pshufhw"}:
                start = 4 if op == "pshufhw" else 0
                indices = tuple(base + (start + ((selector >> (2 * (lane - start))) & 3)
                                        if start <= lane < start + 4 else lane)
                                for base in range(0, count, 8) for lane in range(8))
            elif op == "permilpd":
                indices = tuple((lane & ~1) + ((selector >> lane) & 1) for lane in range(count))
            else:
                indices = tuple(base + ((selector >> (2 * lane)) & 3)
                                for base in range(0, count, 4) for lane in range(4))
        else:
            return []
        operation = "shuffle_with_zero" if zero_lane in indices else "shuffle"
        inst = vec(line, operation, layout, target, (*left, *right), indices)
    return [*prep, inst, x86_synced(line, target)]


def x86_vector_test(op, args, vex, line, access):
    if len(args) != 2 or not (op == "ptest" or vex and op in {"testps", "testpd"}):
        return []
    source, dest = args
    parts = ymm_parts if vex and re.fullmatch(YMM_REGISTER, dest) else x86_halves
    left = parts(dest)
    if source.startswith(("%xmm", "%ymm")):
        right, code = parts(source), []
    else:
        right = tuple(f"$x86_test_memory_{i}" for i in range(len(left)))
        code = access(right, "load64", source, 1 if vex else 16)
    mask = {"testps": 0x8000000080000000, "testpd": 0x8000000000000000}.get(op, (1 << 64) - 1)

    def calculation(operation, name, *operands):
        dest = "$x86_vector_test_" + name
        code.append(Instruction(line, operation, dest, operands))
        return dest

    inside, outside = 0, 0
    for i, (a, b) in enumerate(zip(left, right, strict=True)):
        source_bits = calculation("and", f"source_{i}", b, mask) if op != "ptest" else b
        common = calculation("and", f"common_{i}", a, source_bits)
        inverted = calculation("xor", f"inverted_{i}", a, mask)
        extra = calculation("and", f"extra_{i}", inverted, source_bits)
        inside = calculation("or", f"inside_{i}", inside, common)
        outside = calculation("or", f"outside_{i}", outside, extra)
    code.extend((
        Instruction(line, "eq", "flags_eq", (inside, 0)),
        Instruction(line, "eq", "flags_ult", (outside, 0)),
        Instruction(line, "xor", "flags_ne", ("flags_eq", 1)),
        Instruction(line, "xor", "flags_uge", ("flags_ult", 1)),
        Instruction(line, "or", "flags_ule", ("flags_eq", "flags_ult")),
        Instruction(line, "xor", "flags_ugt", ("flags_ule", 1)),
        Instruction(line, "mov", "flags_sle", ("flags_eq",)),
        Instruction(line, "mov", "flags_sgt", ("flags_ne",)),
    ))
    code.extend(Instruction(line, "mov", "flags_" + flag, (value,))
                for value, flags in ((0, ("slt", "mi", "vs", "uno")), (1, ("sge", "pl", "vc", "ord")))
                for flag in flags)
    return code


def x86_integer_unary(op, args, vex, line, access):
    if len(args) != 2 or op not in {"pabsb", "pabsw", "pabsd", "phminposuw"}:
        return []
    source, dest = args
    wide = vex and re.fullmatch(YMM_REGISTER, dest)
    if wide and op == "phminposuw":
        raise ValueError("VPHMINPOSUW requires an XMM destination")
    parts = ymm_parts if wide else x86_halves
    target = parts(dest)
    if source.startswith(("%xmm", "%ymm")):
        values, prep = parts(source), []
    else:
        values = tuple(f"$x86_integer_unary_{i}" for i in range(len(target)))
        prep = access(values, "load64", source, 1 if vex else 16)
    width = 16 if op == "phminposuw" else {"b": 8, "w": 16, "d": 32}[op[-1]]
    layout = shape(f"i{width}x{64 * len(target) // width}")
    arithmetic = "min_position_unsigned" if op == "phminposuw" else "abs_wrap"
    return [*prep, vec(line, arithmetic, layout, target, values), x86_synced(line, target)]


def x86_variable_shift(op, args, line, access):
    match = re.fullmatch(r"ps(ll|rl|ra)v([dq])", op)
    if not match or len(args) != 3:
        return []
    counts, values, dest = args
    parts = ymm_parts if re.fullmatch(YMM_REGISTER, dest) else x86_halves
    target = parts(dest)
    if counts.startswith(("%xmm", "%ymm")):
        control, prep = parts(counts), []
    else:
        control = tuple(f"$x86_variable_shift_{i}" for i in range(len(target)))
        prep = access(control, "load64", counts, 1)
    operation = {"ll": "shl", "rl": "lshr", "ra": "ashr"}[match[1]]
    width = 32 if match[2] == "d" else 64
    layout = shape(f"i{width}x{64 * len(target) // width}")
    return [*prep, vec(line, operation + "_lanes_bounded", layout, target, (*parts(values), *control)),
            x86_synced(line, target)]


def packed_ymm(op, args, line, vector_access, immediate, reg32):
    wide = shape("i64x4")
    prelude = []

    def read(token, align=1, width=32):
        if re.fullmatch(YMM_REGISTER if width == 32 else X86_REGISTER, token):
            return ymm_parts(token) if width == 32 else x86_halves(token)
        if token.startswith("%") and not token.startswith(("%fs:", "%gs:")):
            raise ValueError(f"unexpected AVX vector operand {token!r}")
        regs = tuple(f"$ymm_mem_{line}_{i}" for i in range(width // 8))
        prelude.extend(vector_access(regs, "load64", token, align))
        return regs

    def selector():
        mask = immediate(args[0], "$")
        if not 0 <= mask < 256:
            raise ValueError("AVX vector selector must fit in a byte")
        return mask

    def finish(destination, code):
        return [*prelude, *code, replace(x86_synced(line, destination), propagate_undefined=True)]

    if op in X86_VECTOR_MOVE and len(args) == 2:
        src, dest = args
        alignment = 32 if op in X86_ALIGNED_MOVE else 1
        if not re.fullmatch(YMM_REGISTER, dest):
            return vector_access(ymm_parts(src), "store64", dest, alignment)
        target = ymm_parts(dest)
        return finish(target, copy_x86_vector(line, target, read(src, alignment)))
    if op in {"extracti128", "extractf128"} and len(args) == 3:
        start = 2 * (selector() & 1)
        values = ymm_parts(args[1])[start:start + 2]
        if not re.fullmatch(X86_REGISTER, args[2]):
            return vector_access(values, "store64", args[2], 1)
        target = x86_halves(args[2])
        return finish(target, copy_x86_vector(line, target, values))
    if op in {"pmovmskb", "movmskps", "movmskpd"} and len(args) == 2:
        width = {"pmovmskb": 8, "movmskps": 32, "movmskpd": 64}[op]
        layout = shape(f"i{width}x{256 // width}")
        return [vec(line, "movemask", layout, (reg32(args[1]),), ymm_parts(args[0]))]

    if not args or not re.fullmatch(YMM_REGISTER, args[-1]):
        return []
    target = ymm_parts(args[-1])
    if (op in {"inserti128", "insertf128", "perm2i128", "perm2f128"} and len(args) == 4):
        mask = selector()
        left = ymm_parts(args[2])
        if op.startswith("insert"):
            inserted = read(args[1], width=16)
            values = left[:2] + inserted if mask & 1 else inserted + left[2:]
        else:
            halves = left + read(args[1])
            low, high = mask & 3, (mask >> 4) & 3
            values = ((0, 0) if mask & 8 else halves[low * 2:low * 2 + 2]) + (
                      (0, 0) if mask & 128 else halves[high * 2:high * 2 + 2])
        return finish(target, copy_x86_vector(line, target, values))
    if op in X86_PACKED and len(args) == 3:
        calculation, layout = X86_PACKED[op]
        layout = replace(layout, count=2 * layout.count)
        if calculation == "xor" and args[0] == args[1]:
            return finish(target, [Instruction(line, "mov", part, (0,)) for part in target])
        left, right = ymm_parts(args[1]), read(args[0])
        if calculation == "andn":
            left, right = right, left
        inst = vec(line, calculation, layout, target, (*left, *right))
    elif op in {"sqrtps", "sqrtpd"} and len(args) == 2:
        inst = vec(line, "sqrt", shape("f32x8" if op == "sqrtps" else "f64x4"), target, read(args[0]))
    elif op in {"permq", "permpd"} and len(args) == 3:
        mask = selector()
        indices = tuple((mask >> (2 * i)) & 3 for i in range(4))
        inst = vec(line, "shuffle", wide, target, (*read(args[1]), 0, 0, 0, 0), indices)
    elif op in {"permd", "permps"} and len(args) == 3:
        inst = vec(line, "permute_words_256", shape("i32x8"), target, (*read(args[0]), *ymm_parts(args[1])))
    elif (match := re.fullmatch(r"ps(ll|rl|ra)([wdq])", op)) and len(args) == 3:
        operation = {"ll": "shl", "rl": "lshr", "ra": "ashr"}[match[1]]
        width = {"w": 16, "d": 32, "q": 64}[match[2]]
        layout = shape(f"i{width}x{256 // width}")
        if args[0].startswith("$"):
            inst = vec(line, operation, layout, target, read(args[1]), (selector(),))
        else:
            inst = vec(line, operation + "_bounded", layout, target, (*ymm_parts(args[1]), read(args[0], width=16)[0]))
    else:
        return []
    return finish(target, [inst])


def packed_x86(op, args, line, parse_address, frame_access, immediate, reg64, reg32, *,
               load_store=None, vector_memory=None):
    def scalar_access(operation, register, token):
        if load_store:
            return load_store(operation, register, token)
        return [memory(line, operation, register, token, parse_address, frame_access, "x86_64")]

    def vector_access(registers, operation, token, alignment):
        if vector_memory:
            return vector_memory(registers, operation, token, alignment)
        return x86_memory(line, registers, operation, token, parse_address, frame_access, alignment)

    vex = op.startswith("v")
    op = op[1:] if vex else op
    if vex and not vector_memory and (half := x86_half_convert(op, args, line, vector_access)):
        return half
    if not vex or not vector_memory:
        if tested := x86_vector_test(op, args, vex, line, vector_access):
            return tested
        if unary := x86_integer_unary(op, args, vex, line, vector_access):
            return unary
        if converted := x86_packed_convert(op, args, vex, line, scalar_access, vector_access):
            return converted
        if arithmetic := x86_grouped_arithmetic(op, args, vex, line, vector_access):
            return arithmetic
        if duplicated := x86_duplicate(op, args, vex, line, scalar_access, vector_access):
            return duplicated
        if shuffled := x86_packed_shuffle(op, args, vex, line, vector_access):
            return shuffled
    if vex and not vector_memory and (shifted := x86_variable_shift(op, args, line, vector_access)):
        return shifted
    if vex and not vector_memory and (moved := x86_vex_lane_moves(op, args, line, scalar_access)):
        return moved
    if vex and not vector_memory and (floating := vex_packed_float(op, args, line, vector_access)):
        return floating
    if vex and not vector_memory and any(re.fullmatch(YMM_REGISTER, arg) for arg in args):
        return packed_ymm(op, args, line, vector_access, immediate, reg32)
    vectors = tuple(arg for arg in args if re.fullmatch(X86_REGISTER, arg))
    if not vectors:
        return []
    lane = x86_lane(op, args, vex, line, scalar_access, immediate, reg64, reg32)
    if lane:
        return lane
    prep = []
    load = ("$x86_vec_low", "$x86_vec_high")

    def operand(token, alignment=16):
        if re.fullmatch(X86_REGISTER, token):
            return x86_halves(token)
        prep.extend(vector_access(load, "load64", token, alignment))
        return load

    if op in X86_VECTOR_MOVE and len(args) == 2:
        source, dest = args
        alignment = 16 if op in X86_ALIGNED_MOVE else 1
        if not re.fullmatch(X86_REGISTER, dest):
            return vector_access(x86_halves(source), "store64", dest, alignment)
        target = x86_halves(dest)
        if re.fullmatch(X86_REGISTER, source):
            source_halves = x86_halves(source)
            result = [Instruction(line, "copy_lane", reg, (value,)) for reg, value in zip(target, source_halves)]
            dest_single = target[0].removesuffix("_lo") + "_f32"
            source_single = source_halves[0].removesuffix("_lo") + "_f32"
            return [*result, Instruction(line, "copy_lane", dest_single, (source_single,))]
        result = vector_access(target, "load64", source, alignment)
        return [*result, x86_synced(line, target)]
    if not vex and op in {"movlps", "movhps", "movlpd", "movhpd", "movhlps", "movlhps"} and len(args) == 2:
        source, dest = args
        if op in {"movhlps", "movlhps"}:
            target, origin = x86_halves(dest), x86_halves(source)
            high = op == "movlhps"
            result = [Instruction(line, "copy_lane", target[high], (origin[not high],))]
            if not high:
                result.append(Instruction(line, "mov32", target[0].removesuffix("_lo") + "_f32",
                                          (origin[1],), propagate_undefined=True))
            return result
        high = op.startswith("movh")
        if source.startswith("%") and not source.startswith("%gs:"):
            return scalar_access("store64", x86_halves(source)[high], dest)
        target = x86_halves(dest)
        result = scalar_access("load64", target[high], source)
        return result if high else [*result, x86_synced(line, target)]
    if op in {"pmovmskb", "movmskps", "movmskpd"} and len(args) == 2:
        width = {"pmovmskb": 8, "movmskps": 32, "movmskpd": 64}[op]
        return [vec(line, "movemask", integer_shape(width), (reg32(args[1]),), x86_halves(args[0]))]
    if not re.fullmatch(X86_REGISTER, args[-1]):
        return []
    target = x86_halves(args[-1])
    if not vex and op in {"cmpps", "cmppd"} and len(args) == 3:
        mask = immediate(args[0], "$")
        if not 0 <= mask <= 255:
            raise ValueError("expected an 8-bit SSE comparison immediate")
        op = "cmp" + tuple(X86_MASKS)[mask & 7] + op[-2:]
        args = args[1:]
    if op in X86_PACKED and len(args) == (3 if vex else 2):
        calculation, layout = X86_PACKED[op]
        lhs = x86_halves(args[1] if vex else args[-1])
        if calculation == "xor" and args[0] == (args[1] if vex else args[-1]):
            return [*(Instruction(line, "mov", part, (0,)) for part in target), x86_synced(line, target)]
        rhs = operand(args[0], 1 if vex else 16)
        if calculation == "andn":
            lhs, rhs = rhs, lhs
        inst = vec(line, calculation, layout, target, lhs + rhs)
    elif op in {"sqrtps", "sqrtpd"} and len(args) == 2:
        inst = vec(line, "sqrt", shape("f32x4" if op == "sqrtps" else "f64x2"), target, operand(args[0], 1 if vex else 16))
    elif op in {"psllw", "pslld", "psllq", "psrlw", "psrld", "psrlq", "psraw", "psrad"} and len(args) == (3 if vex else 2):
        calculation = {"psll": "shl", "psrl": "lshr", "psra": "ashr"}[op[:-1]]
        layout = integer_shape({"w": 16, "d": 32, "q": 64}[op[-1]])
        source = x86_halves(args[1] if vex else args[-1])
        if args[0].startswith("$"):
            shift = immediate(args[0], "$")
            if not 0 <= shift <= 255:
                raise ValueError("expected an 8-bit vector shift count")
            inst = vec(line, calculation, layout, target, source, (shift,))
        else:
            if args[0].startswith("%"):
                count = x86_halves(args[0])[0]
            else:
                count = "$x86_shift_count"
                prep.extend(vector_access((count,), "load64", args[0], 1 if vex else 16))
            inst = vec(line, calculation + "_bounded", layout, target, (*source, count))
    else:
        return []
    return [*prep, inst, x86_synced(line, target)]


def arm_vector(token, floating=False):
    match = re.fullmatch(rf"{ARM_REGISTER}\.([1-9][0-9]*)([bhsd])", token)
    if not match:
        raise ValueError(f"expected a NEON register with lane layout, got {token!r}")
    index, count, letter = match.groups()
    layout = shape(f"{'f' if floating else 'i'}{LANE_LETTERS[letter]}x{count}")
    return (f"v{index}", f"v{index}_hi"), layout


def arm_vector_memory(op, args, line, parse_address, frame_access, literal):
    if op not in {"ldr", "ldur", "str", "stur", "ldp", "stp", "ld1", "st1"} or not args:
        return []
    pair = op in {"ldp", "stp"}
    count = 2 if pair else 1
    structure = op in {"ld1", "st1"}
    regs = []
    vector_bits = 128
    if structure:
        item = re.fullmatch(r"\{\s*(v[0-9]+\.[0-9]+[bhsd])\s*\}", args[0])
        if not item:
            return []
        names, layout = arm_vector(item[1])
        vector_bits = layout.width * layout.count
        regs.append(names)
    else:
        quad = r"q(3[01]|[12][0-9]|[0-9])"
        if not re.fullmatch(quad, args[0]):
            return []
        for token in args[:count]:
            match = re.fullmatch(quad, token)
            if not match:
                raise ValueError("expected a 128-bit NEON register")
            regs.append((f"v{match[1]}", f"v{match[1]}_hi"))
    if len(args) not in {count + 1, count + 2}:
        raise ValueError("invalid vector memory operands")
    load = op.startswith("ld")
    if load and len(set(regs)) != count:
        raise ValueError("vector pair load requires distinct registers")
    operation = "load64" if load else "store64"
    address = args[count]
    pre = address.endswith("!")
    post = args[count + 1:]
    result = []
    symbolic = re.fullmatch(r"\[(x[0-9]+)\s*,\s*:lo12:([^\]]+)\]", address)
    if symbolic:
        if pre or post or pair:
            raise ValueError("unsupported writeback or pair with a symbolic vector address")
        # Address generation stays in the same architecture relocation dataflow as scalar loads.
        base = "$arm_vec_address"
        result.append(Instruction(line, "data_addr", base,
                                  reference=reference(symbolic[2], "arm_page"), basis=symbolic[1]))
        displacement = 0
    else:
        base, displacement = parse_address(address.removesuffix("!"))
    if pre and post:
        raise ValueError("vector memory cannot have both pre- and post-indexing")
    if pre:
        change = (Instruction(line, STACK_ADJUST, "", (-displacement,)) if base == "sp"
                  else Instruction(line, "add", base, (base, displacement)))
        result.append(change)
        displacement = 0
    for n, names in enumerate(regs):
        active = names if vector_bits == 128 else names[:1]
        result.extend(memory_halves(line, active, operation, base, displacement + n * 16,
                                    frame_access, "aarch64"))
        if load and vector_bits == 64:
            result.append(Instruction(line, "mov", names[1], (0,)))
    if post:
        offset = literal(post[0], "#")
        result.append(Instruction(line, STACK_ADJUST, "", (-offset,)) if base == "sp"
                      else Instruction(line, "add", base, (base, offset)))
    return result


ARM_PACKED = {
    "add": "add", "sub": "sub", "mul": "mul",
    "uqadd": "uadd_sat", "sqadd": "sadd_sat", "uqsub": "usub_sat", "sqsub": "ssub_sat",
    "and": "and", "orr": "or", "eor": "xor", "bic": "andn", "orn": "orn",
    "cmeq": "cmp_eq", "cmgt": "cmp_sgt", "cmge": "cmp_sge", "cmhi": "cmp_ugt", "cmhs": "cmp_uge",
    "fadd": "add", "fsub": "sub", "fmul": "mul", "fdiv": "div",
    "fcmeq": "cmp_oeq", "fcmgt": "cmp_ogt", "fcmge": "cmp_oge",
}


def arm_lane(token):
    match = re.fullmatch(rf"{ARM_REGISTER}\.([bhsd])\[([0-9]+)\]", token)
    if not match:
        return None
    register, letter, number = match.groups()
    width, lane = LANE_LETTERS[letter], int(number)
    if lane >= 128 // width:
        raise ValueError("vector lane index out of range")
    return (f"v{register}", f"v{register}_hi"), width, lane


def packed_arm(op, args, line, parse_address, frame_access, integer, literal):
    if not args:
        return []
    mem = arm_vector_memory(op, args, line, parse_address, frame_access, literal)
    if mem:
        return mem
    if op in {"umov", "smov", "mov"} and len(args) == 2 and args[0].startswith(("w", "x")):
        source = arm_lane(args[1])
        if not source:
            return []
        parts, width, position = source
        dest = integer(args[0])
        if op != "smov":
            return [read_lane(line, parts, width, position, dest)]
        tmp = "$signed_lane"
        result = [read_lane(line, parts, width, position, tmp),
                  Instruction(line, "shl", tmp, (tmp, 64 - width)),
                  Instruction(line, "ashr", dest, (tmp, 64 - width))]
        if args[0].startswith("w"):
            result.append(Instruction(line, "mov32", dest, (dest,)))
        return result
    if op in {"ins", "mov"} and len(args) == 2 and "[" in args[0]:
        destination = arm_lane(args[0])
        if not destination:
            return []
        target, width, position = destination
        source = arm_lane(args[1])
        prep = []
        if source:
            parts, source_width, lane = source
            if source_width != width:
                raise ValueError("vector element widths differ")
            value = "$arm_lane_value"
            prep.append(read_lane(line, parts, width, lane, value))
        elif args[1].startswith(("w", "x")):
            value = integer(args[1])
        else:
            return []
        return [*prep, *write_lane(line, target, target, width, position, value)]
    if op in {"dup", "mov"} and len(args) == 2:
        scalar = re.fullmatch(r"([bhsd])(3[01]|[12][0-9]|[0-9])", args[0])
        source = arm_lane(args[1])
        if scalar and source:
            inputs, width, lane = source
            if LANE_LETTERS[scalar[1]] != width:
                raise ValueError("vector element widths differ")
            dest = f"v{scalar[2]}"
            return [read_lane(line, inputs, width, lane, dest), Instruction(line, "mov", dest + "_hi", (0,))]
    if not re.fullmatch(rf"{ARM_REGISTER}\.[0-9]+[bhsd]", args[0]):
        return []
    floating = op.startswith("f")
    target, layout = arm_vector(args[0], floating)

    def source(token):
        names, source_layout = arm_vector(token, floating)
        if source_layout != layout:
            raise ValueError("NEON source lane layout does not match the destination")
        if layout.width * layout.count == 64:
            return names[0], 0
        return names

    if op == "eor" and len(args) == 3 and args[1] == args[2]:
        source(args[1])  # check the source layout even though its bits are irrelevant
        return [Instruction(line, "mov", register, (0,)) for register in target]
    if op in ARM_PACKED and len(args) == 3:
        left = source(args[1])
        if op.startswith(("cm", "fcm")) and args[2] in {"#0", "#0.0"}:
            right = 0, 0
        else:
            right = source(args[2])
        inst = vec(line, ARM_PACKED[op], layout, target, left + right)
    elif op in {"fsqrt", "fabs", "fneg"} and len(args) == 2:
        inst = vec(line, op[1:], layout, target, source(args[1]))
    elif op == "fmla" and len(args) == 3:
        inst = vec(line, "fma", layout, target, source(args[1]) + source(args[2]) + source(args[0]))
    elif op == "mov" and len(args) == 2:
        lo, hi = source(args[1])
        return [Instruction(line, "copy_lane", target[0], (lo,)), Instruction(line, "copy_lane", target[1], (hi,))]
    elif op in {"shl", "ushr", "sshr"} and len(args) == 3:
        amount = literal(args[2], "#")
        if amount < 0:
            raise ValueError("negative vector shift count")
        calculation = {"shl": "shl", "ushr": "lshr", "sshr": "ashr"}[op]
        inst = vec(line, calculation, layout, target, source(args[1]), (amount,))
    elif op in {"movi", "fmov", "dup"} and len(args) in {2, 3}:
        if op == "dup" and len(args) == 2:
            source_lane = arm_lane(args[1])
            if source_lane:
                names, width, lane = source_lane
                if width != layout.width:
                    raise ValueError("vector element widths differ")
                scalar = "$arm_lane_value"
                inst = vec(line, "splat", layout, target, (scalar,))
                return [read_lane(line, names, width, lane, scalar), inst]
            scalar = integer(args[1])
        elif op == "fmov" and len(args) == 2 and args[1].startswith("#"):
            try:
                text = args[1][1:]
                value = float.fromhex(text) if "0x" in text.lower() else float(text)
                packed = struct.pack("<f" if layout.width == 32 else "<d", value)
            except (OverflowError, ValueError) as error:
                raise ValueError(f"invalid vector floating literal {args[1]}") from error
            scalar = int.from_bytes(packed, "little")
        elif op == "movi":
            scalar = literal(args[1], "#")
            if len(args) == 3:
                shift = re.fullmatch(r"(lsl|msl)\s+#([0-9]+)", args[2])
                if not shift or int(shift[2]) > layout.width:
                    raise ValueError("invalid NEON immediate shift")
                amount = int(shift[2])
                scalar = (scalar << amount) | (((1 << amount) - 1) if shift[1] == "msl" else 0)
        else:
            return []
        inst = vec(line, "splat", layout, target, (scalar,))
    elif op in {"rev16", "rev32", "rev64"} and len(args) == 2:
        group = int(op[3:]) // layout.width
        if not group or layout.count % group:
            raise ValueError("invalid NEON reversal layout")
        indices = tuple(base + lane for base in range(0, layout.count, group) for lane in reversed(range(group)))
        vector = source(args[1])
        inst = vec(line, "shuffle", layout, target, vector + vector, indices)
    elif op in {"zip1", "zip2", "uzp1", "uzp2", "trn1", "trn2"} and len(args) == 3:
        n = layout.count
        side = int(op[-1]) - 1
        if op.startswith("zip"):
            indices = tuple(i for lane in range(side * n // 2, (side + 1) * n // 2) for i in (lane, lane + n))
        elif op.startswith("uzp"):
            indices = tuple(range(side, n * 2, 2))
        else:
            indices = tuple(i for lane in range(side, n, 2) for i in (lane, lane + n))
        inst = vec(line, "shuffle", layout, target, source(args[1]) + source(args[2]), indices)
    elif op == "ext" and len(args) == 4 and layout.width == 8:
        start = literal(args[3], "#")
        if not 0 <= start < layout.count:
            raise ValueError("NEON extract offset out of range")
        inst = vec(line, "shuffle", layout, target, source(args[1]) + source(args[2]),
                   range(start, start + layout.count))
    elif op == "bsl" and len(args) == 3:
        inst = vec(line, "bitselect", layout, target, source(args[0]) + source(args[1]) + source(args[2]))
    else:
        return []
    return [inst]


RVV_WIDTHS = (8, 16, 32, 64)
RVV_TAGS = tuple(f"$rvv_e{width}" for width in RVV_WIDTHS)
RVV_HALVES = {f"v{index}": (f"$rvv{index}_low", f"$rvv{index}_high") for index in range(32)}
RVV_PACKED = {
    "vadd": "add", "vsub": "sub", "vmul": "mul", "vand": "and", "vor": "or", "vxor": "xor",
    "vsaddu": "uadd_sat", "vsadd": "sadd_sat", "vssubu": "usub_sat", "vssub": "ssub_sat",
    "vfadd": "add", "vfsub": "sub", "vfmul": "mul", "vfdiv": "div", "vfmacc": "fma",
}


def setup_rvv(args, line, integer, number):
    if len(args) != 6 or not re.fullmatch(r"e(8|16|32|64)", args[2]):
        raise ValueError("expected a fixed vsetivli rd, VL, SEW, m1, ta, ma")
    width = int(args[2][1:])
    count = number(args[1])
    if count * width != 128 or args[3:] != ["m1", "ta", "ma"]:
        raise ValueError("RVV input requires 128 active bits with LMUL=m1 and ta, ma")
    register = integer(args[0])
    tag = f"$rvv_e{width}"
    result = [Instruction(line, "undef", name) for name in RVV_TAGS if name != tag]
    result.append(Instruction(line, "mov", tag, (0,)))
    if register != "reg0":
        result.append(Instruction(line, "mov", register, (count,)))
    return width, result


def packed_rv(op, args, line, width, parse_address, frame_access, integer, number):
    if not op.startswith("v") or not args:
        return []
    if width is None:
        raise ValueError("RVV instruction requires a preceding fixed vsetivli configuration")
    tag = f"$rvv_e{width}"
    checked = Instruction(line, "mov", "$rvv_configuration", (tag,))

    def reg(name):
        if name not in RVV_HALVES:
            raise ValueError(f"expected an RVV register, got {name!r}")
        return RVV_HALVES[name]

    access = re.fullmatch(r"(vle|vse)(8|16|32|64)\.v", op)
    if access and len(args) == 2:
        if int(access[2]) != width or not re.fullmatch(r"\([^)]+\)", args[1]):
            raise ValueError("RVV unit-stride memory width must match the configured SEW")
        base, offset = parse_address(args[1])
        operation = "load64" if access[1] == "vle" else "store64"
        return [checked, *memory_halves(line, reg(args[0]), operation, base, offset, frame_access, "riscv64")]
    if op == "vmv.v.v" and len(args) == 2:
        return [checked, *(Instruction(line, "mov", out, (value,)) for out, value in zip(reg(args[0]), reg(args[1])))]
    if op in {"vmv.v.x", "vmv.v.i"} and len(args) == 2:
        scalar = integer(args[1]) if op.endswith(".x") else number(args[1])
        return [checked, vec(line, "splat", integer_shape(width), reg(args[0]), (scalar,))]
    mnemonic, _, form = op.partition(".")
    if mnemonic in RVV_PACKED and form == "vv" and len(args) == 3:
        target = reg(args[0])
        left, right = reg(args[1]), reg(args[2])
        if mnemonic == "vxor" and left == right:
            return [checked, *(Instruction(line, "mov", register, (0,)) for register in target)]
        if mnemonic.startswith("vf"):
            if width not in (32, 64):
                raise ValueError("RVV floating operations require SEW=32 or 64")
            layout = shape(f"f{width}x{128 // width}")
        else:
            layout = integer_shape(width)
        calculation = RVV_PACKED[mnemonic]
        inputs = left + right + (target if calculation == "fma" else ())
        return [checked, vec(line, calculation, layout, target, inputs)]
    if mnemonic in {"vsll", "vsrl", "vsra"} and form in {"vi", "vx"} and len(args) == 3:
        calculation = {"vsll": "shl", "vsrl": "lshr", "vsra": "ashr"}[mnemonic]
        target = reg(args[0])
        layout = integer_shape(width)
        if form == "vi":
            return [checked, vec(line, calculation, layout, target, reg(args[1]), (number(args[2]) % width,))]
        return [checked, vec(line, calculation + "_scalar", layout, target, (*reg(args[1]), integer(args[2])))]
    raise ValueError(f"unsupported RVV instruction or masking mode: {op}")
