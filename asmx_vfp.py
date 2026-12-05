"""Scalar VFP semantics shared by the ARM and Thumb frontends."""

import re

from asmx_arm_frame import CONDITION
from asmx_frame import LINK
from asmx_ir import Instruction
from asmx_types import vfp_lanes

VFP_REGISTERS = {f"{prefix}{i}" for prefix in ("s", "d") for i in range(32)}
VFP_VOLATILE = {f"s{i}" for i in range(16)} | {lane for i in range(16, 32) for lane in vfp_lanes(f"d{i}")}
FPSCR_FLAGS = {f"$fpscr_{flag}" for flag in ("NG", "ZR", "CY", "OV")}
FLOAT_OPS = {
    "FLOAT_ADD": "fadd", "FLOAT_SUB": "fsub", "FLOAT_MULT": "fmul", "FLOAT_DIV": "fdiv",
    "FLOAT_NEG": "fneg", "FLOAT_ABS": "fabs", "FLOAT_SQRT": "sqrt",
}
FP_COMPARE = re.compile(rf"vcmpe?(?:{CONDITION})?\.(f32|f64)", re.IGNORECASE)
FP_FLAGS = re.compile(rf"vmrs(?:{CONDITION})?\s+apsr_nzcv\s*,\s*fpscr", re.IGNORECASE)
FP_FUSED = re.compile(rf"(vfma|vfms|vfnma|vfnms)(?:{CONDITION})?\.(f32|f64)", re.IGNORECASE)
FP_CONVERT = re.compile(rf"vcvt(?:{CONDITION})?\.(f32|f64|s32|u32)\.(f32|f64|s32|u32)", re.IGNORECASE)
FP_MOVE_LANE = re.compile(rf"vmov(?:{CONDITION})?\.(?:[su]?32)", re.IGNORECASE)


def pack_vfp(line, register, destination):
    low, high = vfp_lanes(register)
    upper = destination + "_upper"
    return [Instruction(line, "shl", upper, (high, 32)),
            Instruction(line, "or", destination, (low, upper))]


def split_vfp(line, source, register):
    low, high = vfp_lanes(register)
    return [Instruction(line, "mov32", low, (source,)),
            Instruction(line, "lshr", high, (source, 32))]


def read_vfp_lane(scalar, register, width, index):
    bit = width * index
    word = vfp_lanes(register)[bit // 32]
    result = scalar.temporary()
    scalar.result.append(Instruction(scalar.line, "read_part", result, (word,),
                                     register_slice=(bit % 32, width)))
    return result


def write_vfp_lane(scalar, register, width, index, value):
    bit = width * index
    word = vfp_lanes(register)[bit // 32]
    if width == 32:
        scalar.write("mov32", word, value)
    else:
        scalar.result.append(Instruction(scalar.line, "write_part", word, (value,),
                                         register_slice=(bit % 32, width)))


def vfp_override(instruction):
    parts = instruction.lower().split(None, 1)
    if len(parts) != 2:
        return None
    mnemonic, operands = parts
    if FP_FLAGS.fullmatch(instruction):
        return "flags", (), ()
    if FP_MOVE_LANE.fullmatch(mnemonic) and "[" in operands:
        return "lane", (), operands
    if (match := FP_COMPARE.fullmatch(mnemonic)):
        return "compare", match.groups(), operands
    if (match := FP_FUSED.fullmatch(mnemonic)):
        return "fused", match.groups(), operands
    if (match := FP_CONVERT.fullmatch(mnemonic)):
        dest, source = match.groups()
        if dest.startswith("f") != source.startswith("f"):
            return "convert", (dest, source), operands
    return None


def lower_vfp_override(scalar, override, operations):
    kind, types, operands = override
    if kind == "flags":
        for flag in sorted(FPSCR_FLAGS):
            scalar.write("mov", flag.removeprefix("$fpscr_"), flag)
        return
    registers = tuple(value.strip() for value in operands.split(","))
    if kind == "lane":
        def lane_or_register(value):
            if matched := re.fullmatch(r"(d\d+)\s*\[\s*([01])\s*\]", value):
                lanes = vfp_lanes(matched[1])
                if lanes:
                    return lanes[int(matched[2])]
            core = re.fullmatch(r"r(?:[0-9]|1[0-2])|ip|lr", value)
            if core:
                return {"ip": "r12", "lr": LINK}.get(value, value)
            raise scalar.error("unsupported scalar VFP lane move operands")

        dest, source = map(lane_or_register, registers)
        scalar.write("mov32", dest, source)
        return
    if kind == "compare":
        precision, = types
        prefix = "s" if precision == "f32" else "d"
        if (len(registers) != 2 or not registers[0].startswith(prefix) or registers[0] not in VFP_REGISTERS
                or registers[1] not in ({"#0", "#0.0", "#0.0e0"} | VFP_REGISTERS)
                or (registers[1] in VFP_REGISTERS and not registers[1].startswith(prefix))):
            raise scalar.error("unsupported scalar VFP comparison operands")
        a, b = registers
        inputs = scalar.read_bits(a), 0 if b.startswith("#") else scalar.read_bits(b)
        # ARM sets carry on unordered compares as well as equal and greater-than.
        for flag, predicate in (("NG", "olt"), ("ZR", "oeq"), ("CY", "uge"), ("OV", "uno")):
            scalar.floating("fcmp_" + predicate, "$fpscr_" + flag, inputs, precision)
        return
    if kind == "fused":
        operation, precision = types
        if len(registers) != 3 or any(r not in VFP_REGISTERS for r in registers):
            raise scalar.error("unsupported scalar VFP fused operands")
        dest, left, right = registers
        a, b, c = (scalar.read_bits(reg) for reg in (left, right, dest))
        # The raw SLEIGH description expands VFMA to two rounded operations.
        if operation in {"vfms", "vfnma"}:
            a = scalar.float_value("fneg", (a,), precision)
        if operation in {"vfnma", "vfnms"}:
            c = scalar.float_value("fneg", (c,), precision)
        scalar.set_bits(dest, scalar.float_value("fma", (a, b, c), precision))
        return
    dest_type, source_type = types
    dest_fp = dest_type.startswith("f")
    signed = (source_type if dest_fp else dest_type) == "s32"
    userop = ("Vector" + ("Signed" if signed else "Unsigned") + "ToFloat" if dest_fp
              else "VectorFloatTo" + ("Signed" if signed else "Unsigned"))
    calls = [op for op in operations if op.opcode.name == "CALLOTHER"]
    if len(calls) != 1 or calls[0].inputs[0].getUserDefinedOpName() != userop:
        raise scalar.error("unexpected SLEIGH VFP conversion")
    op = calls[0]
    if not dest_fp and (op.inputs[2].space.name != "const" or op.inputs[2].offset != 3):
        raise scalar.error("VFP integer conversion requires truncation toward zero")
    instruction = (("sitofp32" if signed else "uitofp32") if dest_fp else ("fptosi32" if signed else "fptoui32"))
    precision = dest_type if dest_fp else source_type
    value = scalar.float_value(instruction, (scalar.read_value(op.inputs[1]),), precision)
    scalar.set_bits(scalar.operand(op.output), value)
