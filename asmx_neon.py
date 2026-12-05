"""AArch32 NEON operations with Q/D/S register overlap."""

import re

from asmx_arm_frame import CONDITION, core, number
from asmx_ir import Instruction
from asmx_vector import VectorOperation, shape
from asmx_vfp import pack_vfp, split_vfp


REGISTER = r"(?:q(?:[0-9]|1[0-5])|d(?:[0-9]|[12][0-9]|3[01]))"
CORE = re.compile(r"r(?:[0-9]|1[0-2])")
LANE = re.compile(rf"({REGISTER})\[(\d+)\]")
BINARY = {
    "vadd": "add", "vsub": "sub", "vmul": "mul", "vmax": "max", "vmin": "min",
    "vceq": "cmp_eq", "vcge": "cmp_ge", "vcgt": "cmp_gt", "vcle": "cmp_le", "vclt": "cmp_lt",
    "vqadd": "add_sat", "vqsub": "sub_sat",
}
BITS = {"vand": "and", "vorr": "or", "veor": "xor", "vbic": "andn", "vorn": "orn"}
TABLE = {
    **BITS, **BINARY, "vmla": "mla", "vmls": "mls", "vmov": "move", "vmvn": "not",
    "vbsl": "bitselect", "vbit": "bitselect", "vbif": "bitselect",
    "vshl": "shl", "vshr": "shr", "vdup": "dup", "vext": "ext",
    "vrev16": "reverse", "vrev32": "reverse", "vrev64": "reverse",
    "vzip": "zip", "vuzp": "unzip", "vtrn": "transpose", "vswp": "swap",
    "vaddl": "widen_add", "vsubl": "widen_sub", "vmull": "widen_mul", "vmovl": "widen_add",
    "vaddw": "widen_add", "vsubw": "widen_sub",
}
INSTRUCTION = re.compile(rf"({'|'.join(sorted(TABLE, key=len, reverse=True))})(?:{CONDITION})?"
                         r"(?:\.([isuf]?)(8|16|32|64))?")


def double_registers(register):
    if register.startswith("d"):
        return (register,)
    index = int(register[1:]) * 2
    return f"d{index}", f"d{index + 1}"


def override(text):
    parts = text.lower().split(None, 1)
    if len(parts) != 2 or not (match := INSTRUCTION.fullmatch(parts[0])):
        return None
    mnemonic, signedness, width = match.groups()
    if signedness == "f" and (width != "32" or mnemonic not in BINARY.keys() | {"vmla", "vmls"}):
        return None
    operands = tuple(core(operand.strip()) for operand in parts[1].split(","))
    if not any(re.fullmatch(REGISTER, operand) or LANE.fullmatch(operand) for operand in operands):
        return None
    if mnemonic == "vmov" and any(operand.startswith("s") or operand in {"lr", "sp", "pc"} for operand in operands):
        return None
    if mnemonic == "vmov" and (len(operands) != 2 or
            width == "32" and any(LANE.fullmatch(operand) for operand in operands)):
        return None
    return mnemonic, signedness, int(width or "8"), operands


class Neon:
    def __init__(self, scalar):
        self.scalar = scalar
        self.line = scalar.line

    def layout(self, register, width):
        bits = 128 if register.startswith("q") else 64
        return shape(f"i{width}x{bits // width}")

    def read(self, register):
        halves = []
        for name in double_registers(register):
            value = self.scalar.temporary()
            self.scalar.result.extend(pack_vfp(self.line, name, value))
            halves.append(value)
        return tuple(halves) if len(halves) == 2 else (halves[0], 0)

    def write(self, register, halves):
        for name, half in zip(double_registers(register), halves):
            self.scalar.result.extend(split_vfp(self.line, half, name))

    def vector(self, op, layout, args, indices=(), words=2):
        lower = self.scalar.temporary()
        upper = self.scalar.temporary() if words == 2 else None
        self.scalar.result.append(Instruction(self.line, "vector", lower, args, upper=upper,
                                              vector=VectorOperation(op, layout, indices)))
        return (lower, upper) if upper else (lower,)

    def binary(self, opcode, dest, width, left, right):
        layout = self.layout(dest, width)
        self.write(dest, self.vector(opcode, layout, (*left, *right)))

    def transfer_lane(self, dest, source, width, signedness):
        if match := LANE.fullmatch(source):
            register, index = match.groups()
            layout = self.layout(register, width)
            value, = self.vector("extract", layout, self.read(register), (int(index),), words=1)
            if signedness == "s":
                value = self.scalar.signed(value, width)
            self.scalar.write("mov32", dest, value)
        else:
            register, index = LANE.fullmatch(dest).groups()
            layout = self.layout(register, width)
            self.write(register, self.vector("insert", layout, (*self.read(register), source), (int(index),)))

    def lower(self, mnemonic, signedness, width, operands):
        op = TABLE[mnemonic]
        dest, source, *rest = operands
        if op == "move" and (LANE.fullmatch(dest) or LANE.fullmatch(source)):
            self.transfer_lane(dest, source, width, signedness)
            return
        layout = self.layout(dest, width)
        if op == "dup":
            if match := LANE.fullmatch(source):
                register, index = match.groups()
                scalar, = self.vector("extract", self.layout(register, width), self.read(register),
                                      (int(index),), words=1)
            elif CORE.fullmatch(source):
                scalar = source
            else:
                raise self.scalar.error("unsupported NEON duplicate operand")
            self.write(dest, self.vector("splat", layout, (scalar,)))
            return
        if op in {"zip", "unzip", "transpose", "swap"}:
            left, right = self.read(dest), self.read(source)
            if op == "swap" or dest == source:
                if op == "swap":
                    self.write(dest, right)
                    self.write(source, left)
                    return
                raise self.scalar.error("overlapping NEON permutation destinations")
            count = layout.count
            if op == "zip":
                lanes = tuple(index for i in range(count) for index in (i, i + count))
            elif op == "unzip":
                lanes = (*range(0, count * 2, 2), *range(1, count * 2, 2))
            else:
                lanes = tuple(i + offset for half in range(2) for i in range(half, count, 2)
                              for offset in (0, count))
            self.write(dest, self.vector("shuffle", layout, (*left, *right), lanes[:count]))
            self.write(source, self.vector("shuffle", layout, (*left, *right), lanes[count:]))
            return
        if op in {"ext", "reverse"}:
            left = self.read(source)
            count = layout.count
            if op == "ext":
                other, offset = rest
                start = number(offset.lstrip("#"))
                right = self.read(other)
                lanes = tuple(range(start, start + count))
            else:
                block = int(mnemonic[4:]) // width
                right = (0, 0)
                lanes = tuple(i ^ (block - 1) for i in range(count))
            self.write(dest, self.vector("shuffle", layout, (*left, *right), lanes))
            return
        if op in {"move", "not"}:
            values = (self.vector("splat", layout, (number(source[1:]),)) if source.startswith("#")
                      else self.read(source))
            if op == "not":
                values = self.vector("xor", layout, (*values, -1, -1))
            self.write(dest, values)
            return
        if op.startswith("widen_"):
            left = self.read(source)
            right = self.read(rest[0]) if rest else (0, 0)
            expanded = self.layout(dest, width * 2)
            self.write(dest, self.vector(op, expanded, (*left, *right),
                                         (int(signedness == "s"), int(mnemonic.endswith("w")))))
            return
        if op in {"shl", "shr"}:
            shift = rest[0]
            if shift.startswith("#"):
                opcode = "shl" if op == "shl" else "ashr" if signedness == "s" else "lshr"
                self.write(dest, self.vector(opcode, layout, self.read(source), (number(shift[1:]),)))
            else:
                self.write(dest, self.vector("signed_byte_shift", layout, (*self.read(source), *self.read(shift)),
                                             (int(signedness == "s"),)))
            return
        if op in BITS.values() and source.startswith("#"):
            values = self.vector("splat", layout, (number(source[1:]),))
            self.binary(op, dest, width, self.read(dest), values)
            return
        left = self.read(source)
        right = self.read(rest[0]) if rest and re.fullmatch(REGISTER, rest[0]) else (0, 0)
        if rest and not re.fullmatch(REGISTER, rest[0]) and rest[0] not in {"#0", "#0.0"}:
            raise self.scalar.error("unsupported NEON operand")
        if signedness == "f":
            # ARMv7 Advanced SIMD uses its standard FP environment, separately
            # from the scalar VFP instructions that read FPSCR settings.
            if op in {"mla", "mls"}:
                product = self.vector("arm_f32_mul", layout, (*left, *right))
                opcode = "arm_f32_add" if op == "mla" else "arm_f32_sub"
                self.binary(opcode, dest, width, self.read(dest), product)
            else:
                self.binary("arm_f32_" + op, dest, width, left, right)
        elif op in {"mla", "mls"}:
            product = self.vector("mul", layout, (*left, *right))
            self.binary("add" if op == "mla" else "sub", dest, width, self.read(dest), product)
        elif op == "bitselect":
            before = self.read(dest)
            inputs = {"vbsl": (*before, *left, *right), "vbit": (*right, *left, *before),
                      "vbif": (*right, *before, *left)}
            self.write(dest, self.vector(op, layout, inputs[mnemonic]))
        else:
            sign = "u" if signedness == "u" else "s"
            if op in {"max", "min", "add_sat", "sub_sat"}:
                op = sign + op
            elif op.startswith("cmp_") and op != "cmp_eq":
                op = "cmp_" + sign + op[4:]
            self.binary(op, dest, width, left, right)
