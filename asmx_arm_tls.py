"""ELF32 TLS literal pools and thread-pointer operations for ARM and Thumb."""

from dataclasses import replace
import re

from asmx_data import Reference, STT_TLS, TLS_SECTION
from asmx_tls import DIRECT, GD, LD, MODULE, MODULE_OFFSET, OFFSET, PREFIX, materialized_sum

ARM_PREFIX = PREFIX + "arm_"
PC_ADD = ARM_PREFIX + "pc_add"
PC_LOAD = ARM_PREFIX + "pc_load"
RESOLVE = ARM_PREFIX + "resolve"
IE_ENTRY = ARM_PREFIX + "ie_entry"
IE_POOL = ARM_PREFIX + "ie_pool"
GD_POOL = ARM_PREFIX + "gd_pool"
LD_POOL = ARM_PREFIX + "ld_pool"
POINTER = ARM_PREFIX + "pointer"
POINTER_VALUE = Reference("", kind=POINTER)
OPAQUE = {IE_ENTRY, IE_POOL, GD_POOL, LD_POOL}
PC_RELATIVE = {IE_POOL: IE_ENTRY, GD_POOL: GD, LD_POOL: LD}
RELOCATIONS = {104: GD_POOL, 105: LD_POOL, 106: MODULE_OFFSET, 107: IE_POOL, 108: OFFSET}
POOL_WORD = re.compile(r"(?:(?:[A-Za-z_.$][\w.$]*|[0-9]+):\s*)?\.(?:word|long|4byte)\s+[^,;]+")
TLS_SYNTAX = re.compile(
    r"\((?:TLSGD|TLSLDM|TLSLDO|TPOFF|GOTTPOFF)\)|\b(?:__tls_get_addr|__aeabi_read_tp)\b|\bmrc(?:[a-z]{2})?\s+p15\b"
    rf"|^\s*(?:\.section\s+)?{TLS_SECTION}(?=[,\s]|$)", re.I | re.M)
HELPERS = {"__tls_get_addr", "__aeabi_read_tp"}


def pool_references(elf, text, pools):
    """Read the original ELF addends, including the exact PC expected by each GOT reference."""
    found = {}
    for index, section in enumerate(elf.sections):
        if section.info != text or section.type not in {4, 9}:
            continue
        symbols = list(elf.symbols(section.link))
        for offset, symbol_index, kind, addend in elf.rel32(index):
            if (offset not in pools or offset in found or kind not in RELOCATIONS
                    or symbol_index >= len(symbols) or symbols[symbol_index].type != STT_TLS):
                raise ValueError(f"unsupported ARMv7 TLS relocation at text offset {offset}")
            symbol = symbols[symbol_index]
            tag = RELOCATIONS[kind]
            if tag in PC_RELATIVE:
                found[offset] = Reference(symbol.name, kind=tag, anchor=(offset - addend,))
            else:
                found[offset] = Reference(symbol.name, addend, tag)
    if found.keys() != pools:
        raise ValueError("each ARMv7 TLS literal must have a supported ELF relocation")
    return found


def literal_operand(encoding, address, thumb):
    """Return the destination and effective location of a PC-relative literal load."""
    word = int.from_bytes(encoding, "little")
    if not thumb and word & 0x0f7f0000 == 0x051f0000:
        delta = word & 0xfff
        return (word >> 12) & 15, address + 8 + (delta if word & (1 << 23) else -delta)
    pc = (address + 4) & ~3
    if thumb and len(encoding) == 2 and word & 0xf800 == 0x4800:
        return (word >> 8) & 7, pc + (word & 0xff) * 4
    if thumb and len(encoding) == 4 and word & 0xff7f == 0xf85f:
        delta = (word >> 16) & 0xfff
        return word >> 28, pc + (delta if word & 0x80 else -delta)
    return None


def resolve(inst, tags):
    ref = inst.reference
    high = tags.get(inst.basis)
    if ref.kind in {PC_ADD, PC_LOAD}:
        if not high or high.anchor != ref.anchor or high.kind not in PC_RELATIVE:
            raise ValueError(f"line {inst.line}: ARMv7 TLS PC use requires the matching relocated literal")
        kind = PC_RELATIVE[high.kind]
        if ref.kind == PC_LOAD:
            if kind != IE_ENTRY:
                raise ValueError(f"line {inst.line}: ARMv7 TLS PC-relative load requires an IE GOT entry")
            kind = OFFSET
        return high, replace(high, kind=kind, anchor=None)
    if ref.kind == RESOLVE:
        if high and high.kind == GD:
            return replace(high, kind=DIRECT), None
        if high and high.kind == LD:
            return high, replace(high, kind=MODULE)
        raise ValueError(f"line {inst.line}: ARMv7 TLS resolver requires a proven descriptor in r0")
    return ref, ref


def lower_data_access(inst, tags):
    source = inst.operands[0]
    tag = tags.get(source)
    if inst.op == "arm_tls_add":
        other = inst.operands[1]
        right = tags.get(other)
        if ref := materialized_sum(tag, right):
            return replace(inst, op="data_addr", operands=(), reference=ref), POINTER_VALUE
        if source == 0 or other == 0:
            return replace(inst, op="mov", operands=(other if source == 0 else source,)), None
        if (tag == POINTER_VALUE and not right) or (right == POINTER_VALUE and not tag):
            return replace(inst, op="i386_add"), POINTER_VALUE
        return replace(inst, op="add32"), None
    if inst.op == "arm_tls_sub":
        right = tags.get(inst.operands[1])
        if tag == POINTER_VALUE and not right:
            return replace(inst, op="i386_sub"), POINTER_VALUE
        return replace(inst, op="sub32"), None
    op = inst.op.removeprefix("arm_tls_")
    load = op.startswith("load")
    value = () if load else (inst.operands[-1],)
    if tag and tag.kind == IE_ENTRY and op == "load32":
        return replace(inst, op="reloc_high", operands=(), reference=replace(tag, kind=OFFSET)), None
    if tag == POINTER_VALUE:
        return replace(inst, op=op, operands=(source, 0, *value)), None
    if len(inst.operands) == (2 if load else 3):
        return replace(inst, op=op, operands=(inst.operands[1], source, *value)), None
    raise ValueError(f"line {inst.line}: ARMv7 memory requires a proven TLS pointer or --arm-memory")
