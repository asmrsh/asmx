"""Decode the ARM/Thumb Advanced SIMD structure transfers."""

from dataclasses import dataclass
import re

from asmx_arm_frame import adjustment
from asmx_frame import LINK
from asmx_ir import Instruction
from asmx_vfp import read_vfp_lane, write_vfp_lane


# Type field: number of fields, register stride, number of register groups.
MULTIPLE = {
    0: (4, 1, 1), 1: (4, 2, 1),
    2: (1, 1, 4), 3: (2, 2, 2),
    4: (3, 1, 1), 5: (3, 2, 1),
    6: (1, 1, 3), 7: (1, 1, 1),
    8: (2, 1, 1), 9: (2, 2, 1),
    10: (1, 1, 2),
}
ALIGNMENT = re.compile(r"\[[^\]]*:\s*(\d+)\s*\]")


@dataclass(frozen=True)
class Transfer:
    load: bool
    base: int
    index: int
    width: int
    groups: tuple[tuple[int, ...], ...]
    lane: int | None = None
    replicate: bool = False
    duplicate: bool = False


def decode(encoding, thumb):
    if len(encoding) != 4:
        return None
    word = int.from_bytes(encoding, "little")
    if thumb:
        word = ((word & 0xffff) << 16) | (word >> 16)
    if word & 0xff100000 != (0xf9000000 if thumb else 0xf4000000):
        return None

    load = bool(word & (1 << 21))
    base, index = (word >> 16) & 15, word & 15
    first = ((word >> 18) & 16) | ((word >> 12) & 15)
    kind, options = (word >> 8) & 15, (word >> 4) & 15
    lane, replicate, duplicate = None, False, False
    if not word & (1 << 23):
        if kind not in MULTIPLE:
            raise ValueError("unsupported NEON structure type")
        fields, stride, count = MULTIPLE[kind]
        size = options >> 2
        if size == 3 and fields != 1:
            raise ValueError("invalid NEON structure element width")
        # Full contiguous registers have the same little-endian byte layout
        # regardless of the encoded lane width.
        width = 64 if fields == 1 else 8 << size
    elif kind < 12:
        size = kind >> 2
        fields, count = (kind & 3) + 1, 1
        lane = options >> (size + 1)
        width = 8 << size
        stride = 2 if size and options & (1 << size) else 1
    else:
        fields, count = (kind & 3) + 1, 1
        size = options >> 2
        spaced = bool(options & 2)
        if not load or size == 3 and (fields != 4 or not options & 1):
            raise ValueError("invalid NEON replicate transfer")
        width = 8 << min(size, 2)
        stride = 2 if fields > 1 and spaced else 1
        replicate = True
        duplicate = fields == 1 and spaced
    if base == 15 or first + count - 1 + (fields - 1) * stride + duplicate >= 32:
        raise ValueError("invalid NEON structure register list or base")
    groups = tuple(tuple(first + group + field * stride for field in range(fields)) for group in range(count))
    return Transfer(load, base, index, width, groups, lane, replicate, duplicate)


def core_register(number):
    return {13: "sp", 14: LINK}.get(number, f"r{number}")


def lower_transfer(scalar, transfer, text, anchors, backing_memory):
    line = scalar.line
    base = core_register(transfer.base)
    index = transfer.index
    width = transfer.width
    frame = base == "sp" or base in anchors
    if frame and index != 15 and (base != "sp" or index != 13):
        raise scalar.error("unsupported NEON stack writeback")
    if not (frame or scalar.memory or scalar.tls_input):
        raise scalar.error("NEON structure transfer requires --arm-memory")
    hint = ALIGNMENT.search(text) if frame else None
    alignment = int(hint[1]) // 8 if hint else 1
    if alignment > 8:
        raise scalar.error("NEON stack alignment exceeds the AAPCS32 entry alignment")
    add = "arm_tls_add" if scalar.tls_input else "add32"
    offset = 0

    def access(value=None):
        nonlocal offset
        load = value is None
        op = f"{'load' if load else 'store'}{width}"
        if frame:
            address = (offset,)
        else:
            location = scalar.value(add, base, offset) if offset else base
            if scalar.tls_input:
                op = "arm_tls_" + op
                address = (location, backing_memory) if scalar.memory else (location,)
            else:
                address = backing_memory, location
        dest = scalar.temporary() if load else ""
        operands = address if load else (*address, value)
        scalar.result.append(Instruction(line, ("frame_" if frame else "") + op, dest, operands,
                                         basis=base if frame and base != "sp" else None,
                                         alignment=alignment if not offset else 1))
        offset += width // 8
        return dest

    for group in transfer.groups:
        registers = tuple(f"d{register}" for register in group)
        if transfer.lane is not None:
            for register in registers:
                if transfer.load:
                    write_vfp_lane(scalar, register, width, transfer.lane, access())
                else:
                    access(read_vfp_lane(scalar, register, width, transfer.lane))
            continue
        if transfer.replicate:
            for register in registers:
                value = access()
                splat = ((1 << 64) - 1) // ((1 << width) - 1)
                packed = scalar.value("mul", scalar.value("and", value, (1 << width) - 1), splat)
                scalar.set_bits(register, packed)
                if transfer.duplicate:
                    scalar.set_bits(f"d{group[0] + 1}", packed)
            continue
        if transfer.load:
            packed = [0] * len(registers)
            for shift in range(0, 64, width):
                for field in range(len(registers)):
                    value = access()
                    if width < 64:
                        value = scalar.value("and", value, (1 << width) - 1)
                    if shift:
                        value = scalar.value("shl", value, shift)
                    packed[field] = scalar.value("or", packed[field], value) if shift else value
            for register, value in zip(registers, packed, strict=True):
                scalar.set_bits(register, value)
        else:
            values = tuple(scalar.read_bits(register) for register in registers)
            for shift in range(0, 64, width):
                for value in values:
                    access(scalar.value("lshr", value, shift) if shift else value)
    if index != 15:
        if frame:
            scalar.result.append(adjustment(line, offset))
        else:
            scalar.write(add, base, base, offset if index == 13 else core_register(index))
