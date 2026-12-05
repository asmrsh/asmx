"""Read s390x TLS constant-pool relocations and prove address provenance."""

from collections import defaultdict
from dataclasses import replace
import re

from asmx_data import Reference, STT_TLS, SYMBOL_NAME
from asmx_tls import DIRECT, GD, LD, MODULE_OFFSET, MODULE_TPOFF, OFFSET, PREFIX, TP, TLS_BOUNDARY, materialized_sum

S390_PREFIX = PREFIX + "s390_"
POOL = S390_PREFIX + "pool"
GOT = S390_PREFIX + "got"
IE_CELL = S390_PREFIX + "ie_cell"
IE_GOT_OFFSET = S390_PREFIX + "ie_got_offset"
UPPER_WORD = S390_PREFIX + "tp_high_word"
LOWER_WORD = S390_PREFIX + "tp_low_word"
UPPER_BITS = S390_PREFIX + "tp_high_bits"
OPAQUE = {POOL, GOT, IE_CELL, IE_GOT_OFFSET, UPPER_WORD, LOWER_WORD, UPPER_BITS}
# R_390_TLS_GD64, GOTIE64, LDM64, IE64, LE64 and LDO64.
RELOCATIONS = {41: GD, 44: IE_GOT_OFFSET, 46: LD, 48: IE_CELL, 51: OFFSET, 53: MODULE_OFFSET}
RELOCATION_CODES = {kind: code for code, kind in RELOCATIONS.items()}
CALL = re.compile(rf"__tls_get_offset@plt:tls_(gd|ld)call:({SYMBOL_NAME})", re.I)
INDIRECT_IE = re.compile(rf"({SYMBOL_NAME})@INDNTPOFF", re.I)
GOT_IE = re.compile(rf"({SYMBOL_NAME})@GOTNTPOFF\(%r12\)(?::tls_load:({SYMBOL_NAME}))?", re.I)
MARKED_LOAD = re.compile(rf"(.+):tls_load:({SYMBOL_NAME})", re.I)


def pools(elf, selected):
    """Index private literal-pool labels by their verified ELF relocations."""
    tables = {i: tuple(elf.symbols(i)) for i, section in enumerate(elf.sections) if section.type == 2}
    by_section = defaultdict(dict)
    for index, section in enumerate(elf.sections):
        if section.type != 4 or elf.sections[section.info].name not in selected:
            continue
        for offset, info, addend in elf.relocations(index):
            kind = RELOCATIONS.get(info & 0xffffffff)
            if kind is None:
                continue
            symbols = tables[section.link]
            if info >> 32 >= len(symbols):
                raise ValueError("invalid s390x TLS relocation symbol index")
            symbol = symbols[info >> 32]
            data = elf.section_data(section.info)
            if (symbol.type != STT_TLS or offset % 8 or offset + 8 > len(data)
                    or any(data[offset:offset + 8]) or offset in by_section[section.info]
                    or kind in {GD, LD, IE_CELL, IE_GOT_OFFSET} and addend):
                raise ValueError(f"invalid s390x TLS literal relocation at byte {offset}")
            by_section[section.info][offset] = Reference(symbol.name, addend, kind)

    named = defaultdict(lambda: defaultdict(list))
    for symbols in tables.values():
        for symbol in symbols:
            if symbol.name and symbol.type in {0, 1} and symbol.section in by_section:
                if symbol.binding and any(symbol.offset < start + 8 and start < symbol.offset + max(1, symbol.size)
                                          for start in by_section[symbol.section]):
                    raise ValueError("s390x TLS literals require a private pool label")
                named[symbol.section][symbol.offset].append(symbol)
    labels = {}
    for section, slots in by_section.items():
        groups = named[section]
        positions = sorted(groups)
        assigned = set()
        for index, start in enumerate(positions):
            end = positions[index + 1] if index + 1 < len(positions) else elf.sections[section].size
            entries = tuple((position - start, ref) for position, ref in sorted(slots.items()) if start <= position < end)
            if not entries:
                continue
            if any(symbol.binding != 0 or (symbol.size and symbol.size < entries[-1][0] + 8)
                   for symbol in groups[start]):
                raise ValueError("s390x TLS literals require a private pool label")
            assigned.update(start + offset for offset, _ in entries)
            for symbol in groups[start]:
                labels[symbol.name] = entries
        if assigned != slots.keys():
            raise ValueError("s390x TLS literal has no private pool label")
    return labels, {(section, position): RELOCATION_CODES[ref.kind]
                    for section, slots in by_section.items() for position, ref in slots.items()}


def instruction(lift, op, args, gpr, invalidate, labels):
    from asmx_reloc import reference

    if op == "ear" and len(args) == 2 and args[1] in {"%a0", "%a1"}:
        dest = gpr(args[0])
        kind = UPPER_WORD if args[1] == "%a0" else LOWER_WORD
        lift.emit("reloc_high", dest, reference=Reference("", kind=kind), basis=dest)
        return True
    if op == "brasl" and len(args) == 2 and args[0] == "%r14" and (match := CALL.fullmatch(args[1])):
        mode, symbol = match.groups()
        lift.emit(TLS_BOUNDARY)
        lift.emit("reloc_high", "r2", reference=Reference(symbol, kind=S390_PREFIX + mode.lower() + "_call"), basis="r2")
        invalidate({"r2"})
        return True
    if len(args) != 2 or op not in {"larl", "lgrl", "lg"}:
        return False
    operand = args[1]
    if op == "larl" and operand == "_GLOBAL_OFFSET_TABLE_":
        lift.emit("reloc_high", gpr(args[0]), reference=Reference("", kind=GOT))
        return True
    if op in {"larl", "lgrl"} and (match := INDIRECT_IE.fullmatch(operand)):
        lift.emit("reloc_high", gpr(args[0]), reference=Reference(match[1], kind=IE_CELL if op == "larl" else OFFSET))
        return True
    if op == "lg" and (match := GOT_IE.fullmatch(operand)):
        if match[2] and match[2] != match[1]:
            raise ValueError("s390x TLS load marker must name the GOT symbol")
        lift.emit("reloc_high", gpr(args[0]), reference=Reference(match[1], kind=S390_PREFIX + "got_ie"), basis="r12")
        return True
    if op == "lg" and (match := MARKED_LOAD.fullmatch(operand)):
        base, displacement = lift.address(match[1])
        if not base or displacement:
            raise ValueError("s390x marked TLS load requires an unadjusted GOT slot")
        lift.emit("reloc_high", gpr(args[0]), reference=Reference(match[2], kind=S390_PREFIX + "marked_load"), basis=base)
        return True
    if op in {"larl", "lgrl"} and "@" not in operand:
        addr = reference(operand)
        if entries := labels.get(addr.symbol):
            if op == "larl":
                lift.emit("reloc_high", gpr(args[0]), reference=Reference("", addr.offset, POOL, entries))
            else:
                literal = dict(entries).get(addr.offset)
                if literal is None:
                    raise ValueError("s390x TLS literal load requires the start of a relocated slot")
                lift.emit("reloc_high", gpr(args[0]), reference=literal)
            return True
    return False


def virtual(ref):
    return ref.kind in {POOL, GOT, UPPER_WORD, UPPER_BITS, LOWER_WORD}


def resolve(inst, tags):
    ref = inst.reference
    basis = tags.get(inst.basis)
    if ref.kind == LOWER_WORD and basis and basis.kind in {UPPER_BITS, TP}:
        return ref, Reference("", kind=TP)
    if ref.kind == S390_PREFIX + "got_ie":
        if not basis or basis.kind != GOT:
            raise ValueError(f"line {inst.line}: s390x initial-exec GOT access requires the GOT in r12")
        return ref, replace(ref, kind=OFFSET)
    if ref.kind == S390_PREFIX + "marked_load":
        if basis != replace(ref, kind=IE_CELL):
            raise ValueError(f"line {inst.line}: s390x TLS load marker requires a matching GOT slot")
        return ref, replace(ref, kind=OFFSET)
    if ref.kind in {S390_PREFIX + "gd_call", S390_PREFIX + "ld_call"}:
        expected = GD if ref.kind == S390_PREFIX + "gd_call" else LD
        got = tags.get("r12")
        if not basis or basis.kind != expected or basis.symbol != ref.symbol or not got or got.kind != GOT:
            raise ValueError(f"line {inst.line}: s390x TLS resolver requires matching descriptor in r2 and GOT in r12")
        return ref, replace(ref, kind=OFFSET if expected == GD else MODULE_TPOFF)
    return ref, ref


def plain_address(inst, tags):
    op = inst.op
    if op in {"add", "s390_add"}:
        left, right = (tags.get(operand) if isinstance(operand, str) else None for operand in inst.operands)
        if ref := materialized_sum(left, right):
            return ref
        if left and right and {left.kind, right.kind} == {GOT, IE_GOT_OFFSET}:
            return replace(left if left.kind == IE_GOT_OFFSET else right, kind=IE_CELL)
        if left and left.kind == POOL and isinstance(inst.operands[1], int):
            return replace(left, offset=left.offset + inst.operands[1])
    elif op == "load64":
        base = tags.get(inst.operands[0])
        if base and base.kind == POOL:
            if ref := dict(base.anchor).get(base.offset + inst.operands[1]):
                return ref
            raise ValueError(f"line {inst.line}: s390x TLS pool load does not select a relocated slot")
        if base and base.kind == IE_CELL and inst.operands[1] == 0:
            return replace(base, kind=OFFSET)
    elif op == "shl" and inst.operands[1] == 32:
        base = tags.get(inst.operands[0])
        if base and base.kind == UPPER_WORD:
            return replace(base, kind=UPPER_BITS)
    elif op == "s390_merge32":
        low = tags.get(inst.operands[0]) if isinstance(inst.operands[0], str) else None
        high = tags.get(inst.destination)
        if low and low.kind in {UPPER_WORD, LOWER_WORD}:
            if low.kind == LOWER_WORD and high and high.kind in {UPPER_BITS, TP}:
                return Reference("", kind=TP)
            return low
    return None
