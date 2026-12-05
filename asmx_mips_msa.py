"""Decode MSA operations into lane-ordered vector IR and shared FPR bits."""

import re

from asmx_ir import Instruction
from asmx_mips_float import pack, unpack
from asmx_simd import integer_shape, vec
from asmx_vector import shape

REG = re.compile(r"\$w([0-9]|[12][0-9]|3[01])")
LANE = re.compile(r"(\$w\d+)\[([0-9]+)\]")
FPR_PART = re.compile(r"freg(\d+)_(?:lo|hi)")
WIDTH = {"b": 8, "h": 16, "w": 32, "d": 64}
INTEGER = {
    "addv": "add", "subv": "sub", "mulv": "mul", "adds_s": "sadd_sat", "adds_u": "uadd_sat",
    "subs_s": "ssub_sat", "subs_u": "usub_sat", "max_s": "smax", "max_u": "umax",
    "min_s": "smin", "min_u": "umin", "ceq": "cmp_eq", "clt_s": "cmp_slt",
    "clt_u": "cmp_ult", "cle_s": "cmp_sle", "cle_u": "cmp_ule", "sll": "shl_lanes",
    "srl": "lshr_lanes", "sra": "ashr_lanes",
}
IMMEDIATE_SHIFT = {"slli": "shl", "srli": "lshr", "srai": "ashr"}
FLOAT = {"fadd": "add", "fsub": "sub", "fmul": "mul", "fdiv": "div", "fmadd": "fma", "fsqrt": "sqrt",
         "fceq": "cmp_oeq", "fclt": "cmp_olt", "fcle": "cmp_ole", "fcun": "cmp_uno",
         "fcueq": "cmp_ueq", "fcult": "cmp_ult", "fcule": "cmp_ule", "fcne": "cmp_one", "fcune": "cmp_une"}
LOGIC = {"and": "and", "or": "or", "xor": "xor", "nor": "nor", "bsel": "bitselect"}
PERMUTE = {"ilvl", "ilvr", "pckev", "pckod"}


def register(text):
    if not (match := REG.fullmatch(text)):
        raise ValueError(f"expected MIPS MSA register, got {text!r}")
    return f"freg{match[1]}", f"$msa{match[1]}"


def scalar_write_aliases(lift, start):
    expanded = []
    for inst in lift.code[start:]:
        expanded.append(inst)
        for dest in inst.outputs:
            if match := FPR_PART.fullmatch(dest):
                expanded.extend(Instruction(inst.line, "undef", f"$msa{match[1]}_{half}") for half in ("lo", "hi"))
    lift.code[start:] = expanded


def read(lift, reg):
    return tuple(pack(lift, part, "f64") for part in reg)


def write(lift, reg, *bits):
    for part, value in zip(reg, bits, strict=True):
        unpack(lift, part, "f64", value)


def apply(lift, op, layout, dest, inputs, indices=()):
    low = f"$msa_result_{lift.line}_{len(lift.code)}"
    high = low + "_high"
    lift.code.append(vec(lift.line, op, layout, (low, high), inputs, indices))
    write(lift, dest, low, high)


def vector_inputs(lift, registers):
    return tuple(bits for text in registers for bits in read(lift, register(text)))


def component(reg, width, lane):
    offset = width * lane
    return reg[offset // 64] + ("_hi" if offset % 64 >= 32 else "_lo"), offset % 32


def extract(lift, reg, width, lane):
    if width == 64:
        return pack(lift, reg[lane], "f64")
    source, shift = component(reg, width, lane)
    return lift.value("and", lift.value("lshr", source, shift) if shift else source, (1 << width) - 1)


def insert(lift, reg, width, lane, value):
    if width == 64:
        unpack(lift, reg[lane], "f64", value)
        return
    dest, shift = component(reg, width, lane)
    if width == 32:
        lift.emit("mov32", dest, value)
        return
    mask = (1 << width) - 1
    bits = lift.value("and", value, mask)
    if shift:
        bits = lift.value("shl", bits, shift)
    remaining = lift.value("and", dest, 0xffffffff ^ (mask << shift))
    lift.emit("or", dest, remaining, bits)


def lane(text, width):
    if not (match := LANE.fullmatch(text)) or int(match[2]) >= 128 // width:
        raise ValueError(f"invalid MIPS MSA lane {text!r}")
    return register(match[1]), int(match[2])


def memory(lift, load, dest, width, text, address):
    base, displacement = address(text)
    size = width // 8
    if displacement % size or not -512 <= displacement // size < 512:
        raise ValueError("MIPS MSA displacement must fit the signed scaled 10-bit field")
    if load:
        # The narrower loads assemble new words without reading previous register contents.
        for part in dest:
            lift.emit("mov", part + "_lo", 0)
            lift.emit("mov", part + "_hi", 0)
    op = ("load" if load else "store") + str(width)
    for index in range(128 // width):
        offset = displacement + size * index
        if load:
            value = f"$msa_memory_{lift.line}_{index}"
            lift.msa_memory(op, value, base, offset)
            insert(lift, dest, width, index, value)
        else:
            lift.msa_memory(op, extract(lift, dest, width, index), base, offset)


def permutation(op, count):
    if op in {"ilvl", "ilvr"}:
        start = count // 2 if op == "ilvl" else 0
        return tuple(index + side for index in range(start, start + count // 2) for side in (count, 0))
    start = 1 if op == "pckod" else 0
    return tuple(index + side for side in (count, 0) for index in range(start, count, 2))


def lift_msa(lift, opcode, args, operand, literal, address):
    op, dot, suffix = opcode.partition(".")
    if not dot:
        return False
    if suffix == "v":
        if op == "move" and len(args) == 2:
            for target, source in zip(register(args[0]), register(args[1]), strict=True):
                for part in ("lo", "hi"):
                    lift.emit("copy_lane", target + "_" + part, source + "_" + part)
            return True
        if op in LOGIC and len(args) == 3:
            inputs = (args[0], args[2], args[1]) if op == "bsel" else args[1:]
            apply(lift, LOGIC[op], integer_shape(64), register(args[0]), vector_inputs(lift, inputs))
            return True
        return False
    if suffix not in WIDTH:
        return False
    width = WIDTH[suffix]
    layout = integer_shape(width)
    if op in INTEGER and len(args) == 3:
        apply(lift, INTEGER[op], layout, register(args[0]), vector_inputs(lift, args[1:]))
    elif op in IMMEDIATE_SHIFT and len(args) == 3:
        count = literal(args[2])
        if not 0 <= count < width:
            raise ValueError("MIPS MSA shift immediate is outside the lane width")
        apply(lift, IMMEDIATE_SHIFT[op], layout, register(args[0]), vector_inputs(lift, args[1:2]), (count,))
    elif op in FLOAT and suffix in {"w", "d"} and len(args) == (2 if op == "fsqrt" else 3):
        fp_layout = shape(f"f{width}x{128 // width}")
        inputs = [*args[1:], args[0]] if op == "fmadd" else args[1:]
        apply(lift, FLOAT[op], fp_layout, register(args[0]), vector_inputs(lift, inputs))
    elif op in {"ld", "st"} and len(args) == 2:
        memory(lift, op == "ld", register(args[0]), width, args[1], address)
    elif op in {"ldi", "fill"} and len(args) == 2:
        scalar = literal(args[1]) if op == "ldi" else operand(args[1])
        apply(lift, "splat", layout, register(args[0]), (scalar,))
    elif op == "splati" and len(args) == 2:
        source, index = lane(args[1], width)
        apply(lift, "splat", layout, register(args[0]), (extract(lift, source, width, index),))
    elif op in {"copy_s", "copy_u"} and len(args) == 2:
        dest = operand(args[0])
        source, index = lane(args[1], width)
        if dest:
            value = extract(lift, source, width, index)
            if op == "copy_s" and width < 64:
                shift = 64 - width
                value = lift.value("ashr", lift.value("shl", value, shift), shift)
            lift.emit("mov", dest, value)
    elif op == "insert" and len(args) == 2:
        dest, index = lane(args[0], width)
        insert(lift, dest, width, index, operand(args[1]))
    elif op in PERMUTE and len(args) == 3:
        apply(lift, "shuffle", layout, register(args[0]), vector_inputs(lift, args[1:]), permutation(op, layout.count))
    elif op == "shf" and suffix != "d" and len(args) == 3:
        mask = literal(args[2])
        indices = tuple((index & ~3) + ((mask >> (2 * (index & 3))) & 3) for index in range(layout.count))
        apply(lift, "shuffle", layout, register(args[0]), vector_inputs(lift, (args[1], args[1])), indices)
    else:
        return False
    return True
