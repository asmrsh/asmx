"""ELF32 TLS literal pools and thread-pointer operations for ARM and Thumb."""

from dataclasses import replace
import re

from asmx_data import Reference, STT_TLS, TLS_SECTION
from asmx_tls import DESC, DIRECT, GD, INDEXED, LD, MODULE, MODULE_OFFSET, OFFSET, PREFIX, TP, materialized_sum

ARM_PREFIX = PREFIX + "arm_"
PC_ADD = ARM_PREFIX + "pc_add"
PC_LOAD = ARM_PREFIX + "pc_load"
RESOLVE = ARM_PREFIX + "resolve"
IE_ENTRY = ARM_PREFIX + "ie_entry"
IE_POOL = ARM_PREFIX + "ie_pool"
GD_POOL = ARM_PREFIX + "gd_pool"
LD_POOL = ARM_PREFIX + "ld_pool"
DESC_POOL = ARM_PREFIX + "desc_pool"
DESC_ENTRY = ARM_PREFIX + "desc_entry"
DESC_ADD = ARM_PREFIX + "desc_add"
DESC_LOAD = ARM_PREFIX + "desc_load"
DESC_CALL = ARM_PREFIX + "desc_call"
DESC_INVOKE = ARM_PREFIX + "desc_invoke"
GOT_POOL = ARM_PREFIX + "got_pool"
GOT_BASE = ARM_PREFIX + "got_base"
GOT_SYMBOL = "_GLOBAL_OFFSET_TABLE_"
LE12 = ARM_PREFIX + "le12"
LDO12 = ARM_PREFIX + "ldo12"
IE12GP = ARM_PREFIX + "ie12gp"
POINTER = ARM_PREFIX + "pointer"
POINTER_VALUE = Reference("", kind=POINTER)
INDEXED_OFFSETS = {OFFSET: ARM_PREFIX + "tp_delta", MODULE_OFFSET: ARM_PREFIX + "module_delta"}
INDEXED_BASES = {INDEXED_OFFSETS[OFFSET]: TP, INDEXED_OFFSETS[MODULE_OFFSET]: MODULE}
CONCRETE = {POINTER, *INDEXED_BASES}
OPAQUE = {IE_ENTRY, IE_POOL, GD_POOL, LD_POOL, DESC_POOL, DESC_ENTRY, GOT_POOL, GOT_BASE}
PC_RELATIVE = {IE_POOL: IE_ENTRY, GD_POOL: GD, LD_POOL: LD, GOT_POOL: GOT_BASE}
LITERAL_RELOCS = {25: GOT_POOL, 90: DESC_POOL, 104: GD_POOL, 105: LD_POOL, 106: MODULE_OFFSET, 107: IE_POOL, 108: OFFSET}
SHORT_RELOCS = {109: LDO12, 110: LE12, 111: IE12GP}
DESC_CALL_RELOCS = {91: False, 93: True}
DESC_SEQUENCE_RELOCS = {92: (False, 4), 129: (True, 2), 130: (True, 4)}
POOL_WORD = re.compile(r"(?:(?:[A-Za-z_.$][\w.$]*|[0-9]+):\s*)?\.(?:word|long|4byte)\s+[^,;]+")
TLS_SYNTAX = re.compile(
    r"\((?:TLSGD|TLSLDM|TLSLDO|TPOFF|GOTTPOFF|TLSDESC|TLSCALL)\)|\b(?:__tls_get_addr|__aeabi_read_tp)\b|\bmrc(?:[a-z]{2})?\s+p15\b"
    r"|\.tlsdescseq\b|\bR_ARM_TLS_(?:LE12|LDO12|IE12GP)\b"
    rf"|^\s*(?:\.section\s+)?{TLS_SECTION}(?=[,\s]|$)", re.I | re.M)
HELPERS = {"__tls_get_addr", "__aeabi_read_tp"}


def read_relocations(elf, text, pools, encodings, thumb, ignored=()):
    """Read validated TLS relocations and recover the instruction positions encoded in pool addends."""
    literals, instructions = {}, {}
    for index, section in enumerate(elf.sections):
        if section.info != text or section.type not in {4, 9}:
            continue
        symbols = list(elf.symbols(section.link))
        for offset, symbol_index, kind, addend in elf.rel32(index):
            if offset in ignored:
                continue
            if symbol_index >= len(symbols):
                raise ValueError(f"invalid ARMv7 TLS relocation symbol at text offset {offset}")
            symbol = symbols[symbol_index]
            if kind == 25:
                valid_symbol = symbol.name == GOT_SYMBOL and not symbol.section
            else:
                valid_symbol = symbol.type == STT_TLS
            if not valid_symbol:
                raise ValueError(f"unsupported ARMv7 TLS relocation symbol at text offset {offset}")
            if offset in pools and offset not in literals and kind in LITERAL_RELOCS:
                tag = LITERAL_RELOCS[kind]
                if tag == DESC_POOL:
                    ref = Reference(symbol.name, kind=tag, anchor=(offset - (addend & ~1), addend & 1))
                elif tag in PC_RELATIVE:
                    ref = Reference(symbol.name, kind=tag, anchor=(offset - addend,))
                else:
                    ref = Reference(symbol.name, addend, tag)
                literals[offset] = ref
            elif offset in encodings and offset not in instructions:
                width = len(encodings[offset])
                if DESC_CALL_RELOCS.get(kind) is thumb and width == 4:
                    ref = Reference(symbol.name, kind=DESC_CALL, anchor=(offset, int(thumb)))
                elif DESC_SEQUENCE_RELOCS.get(kind) == (thumb, width):
                    ref = Reference(symbol.name, kind=DESC_INVOKE, anchor=(offset, int(thumb)))
                elif kind in SHORT_RELOCS and not thumb:
                    ref = Reference(symbol.name, kind=SHORT_RELOCS[kind])
                else:
                    raise ValueError(f"unsupported ARMv7 TLS instruction relocation {kind} at text offset {offset}")
                instructions[offset] = ref
            else:
                raise ValueError(f"unsupported ARMv7 TLS relocation at text offset {offset}")
    if literals.keys() != pools:
        raise ValueError("each ARMv7 TLS literal must have a supported ELF relocation")
    return literals, instructions


def short_access(encoding, line):
    word = int.from_bytes(encoding, "little")
    if word & 0x0f200000 != 0x05000000:
        raise ValueError(f"line {line}: ARMv7 12-bit TLS relocation requires an immediate LDR or STR without writeback")
    displacement = word & 0xfff
    if not word & (1 << 23):
        displacement = -displacement
    mode = "load" if word & (1 << 20) else "store"
    width = 8 if word & (1 << 22) else 32
    return f"{mode}{width}", (word >> 12) & 15, (word >> 16) & 15, displacement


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
    if ref.kind in {LE12, LDO12, IE12GP}:
        expected = {LE12: TP, LDO12: MODULE, IE12GP: GOT_BASE}[ref.kind]
        if not high or high.kind != expected:
            raise ValueError(f"line {inst.line}: ARMv7 12-bit TLS access requires a proven {expected.removeprefix(PREFIX)} base")
        if ref.kind == IE12GP:
            if ref.offset or inst.op != "reloc_high":
                raise ValueError(f"line {inst.line}: ARMv7 IE12GP requires an unadjusted word load")
            return ref, replace(ref, kind=OFFSET)
        return replace(ref, kind=DIRECT), None
    if ref.kind in {DESC_CALL, DESC_ADD, DESC_LOAD, DESC_INVOKE}:
        expected = {DESC_CALL: DESC_POOL, DESC_ADD: DESC_POOL, DESC_LOAD: DESC, DESC_INVOKE: DESC_ENTRY}[ref.kind]
        if not high or high.kind != expected or high.symbol != ref.symbol:
            raise ValueError(f"line {inst.line}: ARMv7 TLSDESC instruction requires the matching relocated descriptor")
        if ref.kind in {DESC_CALL, DESC_ADD} and high.anchor != ref.anchor:
            raise ValueError(f"line {inst.line}: ARMv7 TLSDESC literal has the wrong instruction address or mode")
        if ref.kind == DESC_INVOKE and tags.get("r0") != replace(high, kind=DESC):
            raise ValueError(f"line {inst.line}: ARMv7 TLSDESC resolver requires its descriptor in r0")
        kind = {DESC_CALL: OFFSET, DESC_ADD: DESC, DESC_LOAD: DESC_ENTRY, DESC_INVOKE: OFFSET}[ref.kind]
        return high, replace(high, kind=kind, anchor=None)
    if ref.kind == RESOLVE:
        if high and high.kind == GD:
            return replace(high, kind=DIRECT), None
        if high and high.kind == LD:
            return high, replace(high, kind=MODULE)
        raise ValueError(f"line {inst.line}: ARMv7 TLS resolver requires a proven descriptor in r0")
    return ref, ref


def lower_add(inst, left, right):
    source, other = inst.operands
    if ref := materialized_sum(left, right):
        return replace(inst, op="data_addr", operands=(), reference=ref), POINTER_VALUE
    if source == 0 or other == 0:
        return replace(inst, op="mov", operands=(other if source == 0 else source,)), None
    for ref, register, basis in ((left, source, right), (right, other, left)):
        if ref and basis and INDEXED_BASES.get(ref.kind) == basis.kind:
            return replace(inst, op="data_addr", operands=(register,), reference=replace(ref, kind=INDEXED)), POINTER_VALUE
    if right:
        left, right = right, left
        source, other = other, source
    if left and not right:
        if left.kind in INDEXED_OFFSETS:
            return replace(inst, op="mov32", operands=(other,)), replace(left, kind=INDEXED_OFFSETS[left.kind])
        if left.kind in INDEXED_BASES:
            return replace(inst, op="add32"), left
        if left == POINTER_VALUE:
            return replace(inst, op="i386_add"), POINTER_VALUE
    return replace(inst, op="add32"), None


def lower_data_access(inst, tags):
    source = inst.operands[0]
    tag = tags.get(source)
    if inst.op == "arm_tls_add":
        return lower_add(inst, tag, tags.get(inst.operands[1]))
    if inst.op == "arm_tls_sub":
        right = tags.get(inst.operands[1])
        if tag and not right:
            if tag == POINTER_VALUE:
                return replace(inst, op="i386_sub"), POINTER_VALUE
            if tag.kind in INDEXED_BASES:
                return replace(inst, op="sub32"), tag
            if tag.kind in INDEXED_OFFSETS:
                return replace(inst, op="sub32", operands=(0, inst.operands[1])), replace(
                    tag, kind=INDEXED_OFFSETS[tag.kind])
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
