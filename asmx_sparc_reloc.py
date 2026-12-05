"""Recognize SPARC V9 absolute addresses and PC-relative GOT address construction."""

from dataclasses import replace
import re

from asmx_data import Reference, SHF_TLS, STT_TLS
import asmx_sparc_tls as tls


LABEL = r"\.L[\w.$]+"
GOT = "_GLOBAL_OFFSET_TABLE_"
PART = re.compile(r"%(hi|lo|h44|m44|l44|hh|hm|lm)\(([^()]+)\)")
PC_PART = re.compile(rf"%(hi|lo)\({GOT}\s*\+\s*\(\s*({LABEL})\s*-\s*({LABEL})\s*\)\)")
OPAQUE = {
    "sparc_hi", "sparc_h44", "sparc_hh", "sparc_m44_part", "sparc_hm_part",
    "sparc_h44_shifted", "sparc_hh_shifted", "sparc_gothi", "sparc_got_offset", "sparc_low32_part",
    "sparc_got_pchi", "sparc_got_delta", "sparc_got_base", "sparc_pc",
} | tls.OPAQUE
GOT_PARTS = {"sparc_hi", "sparc_h44", "sparc_hh", "sparc_m44_part", "sparc_hm_part",
             "sparc_h44_shifted", "sparc_hh_shifted", "sparc_low32_part"}
VIRTUAL = {"sparc_got_pchi", "sparc_got_delta", "sparc_got_base", "sparc_pc"} | tls.VIRTUAL
LOW_BASIS = {
    "sparc_m44_part": "sparc_h44", "sparc_hm_part": "sparc_hh",
    "sparc_low32": "sparc_hi", "sparc_low32_part": "sparc_hi", "sparc_low44": "sparc_h44_shifted",
    "sparc_got_offset": "sparc_gothi", "sparc_got_delta": "sparc_got_pchi",
}
SHIFTS = {
    ("sparc_m44_part", 12): "sparc_h44_shifted",
    ("sparc_hm_part", 32): "sparc_hh_shifted",
}
ABS_TEXT_RELOCS = {7, 9, 12, 18, 34, 35, 36, 50, 51, 52}
PIC_TEXT_RELOCS = {7, 13, 15, 16, 17, 18}
PC_REGISTER = "$sparc_pc"


def virtual(inst):
    ref = inst.reference
    return ref.kind in VIRTUAL or (ref.symbol == GOT and not ref.offset
                                   and inst.op == "reloc_high" and ref.kind in GOT_PARTS)


def verify_text_relocations(elf, source, pic):
    kinds = (PIC_TEXT_RELOCS if pic else ABS_TEXT_RELOCS) | tls.TEXT_RELOCS
    tables = {index: tuple(elf.symbols(index)) for index, section in enumerate(elf.sections) if section.type == 2}
    labels = {sym.name: sym for table in tables.values() for sym in table
              if sym.name and 0 < sym.section < len(elf.sections) and elf.sections[sym.section].flags & 4}
    offsets = {}
    for index, section in enumerate(elf.sections):
        if section.type != 4 or not 0 < section.info < len(elf.sections) or not elf.sections[section.info].flags & 4:
            continue
        table = tables.get(section.link, ())
        for offset, info, addend in elf.relocations(index):
            kind, symbol = info & 0xffffffff, info >> 32
            if kind not in kinds or symbol >= len(table):
                raise ValueError(f"unsupported SPARC text relocation {kind} at byte {offset}")
            if kind in tls.TEXT_RELOCS:
                sym = table[symbol]
                if sym.type != STT_TLS or addend:
                    raise ValueError("SPARC TLS relocation requires an unadjusted TLS symbol")
                if kind in tls.LOCAL_DYNAMIC and not (0 < sym.section < len(elf.sections)
                        and elf.sections[sym.section].flags & SHF_TLS):
                    raise ValueError("SPARC local-dynamic relocation requires a TLS definition in the source module")
            if kind in {16, 17}:
                offsets[section.info, offset] = kind, table[symbol].name, addend

    for line in source.splitlines():
        if not re.match(r"(?:sethi|or)\s", line) or not (pc := PC_PART.search(line)):
            continue
        kind, here, start = pc.groups()
        site, reader = labels.get(here), labels.get(start)
        if site is None or reader is None or site.section != reader.section:
            raise ValueError("SPARC GOT PC relocation must name its own instruction and the PC read")
        expected = (17 if kind == "hi" else 16, GOT, site.offset - reader.offset)
        image = elf.section_data(site.section)
        # RD %pc, %o7, the instruction whose address is used as the GOT anchor.
        if (offsets.pop((site.section, site.offset), None) != expected
                or image[reader.offset:reader.offset + 4] != bytes.fromhex("9f414000")):
            raise ValueError("SPARC GOT PC relocation must name its own instruction and the PC read")
    if offsets:
        raise ValueError("unrecognized SPARC PC-relative text relocation")


def wide_symbols(rows):
    from asmx_reloc import reference

    return {reference(match[1]) for _, text in rows
            if (match := re.fullmatch(r"sethi\s+%hh\(([^()]+)\)\s*,\s*%\w+", text))}


def instruction(lift, op, args):
    from asmx_reloc import reference

    if op == "rd" and args == ["%pc", "%o7"]:
        if not lift.pic or not lift.framed or not lift.label:
            raise ValueError("SPARC GOT setup requires a labelled PC read in a saved window")
        lift.emit("reloc_high", PC_REGISTER, reference=Reference(GOT, kind="sparc_pc", anchor=lift.label))
        return True
    if op == "mov" and len(args) == 2 and (low := address(args[0])):
        if lift.pic:
            raise ValueError("SPARC PIC cannot move an absolute relocation field")
        dest = lift.reg(args[1])
        if dest:
            full = lift.value("data_addr", reference=replace(low, kind="direct"))
            mask = 0xfff if low.kind == "sparc_low44" else 0x3ff
            lift.emit("and", dest, full, mask)
        return True
    if op == "sethi" and len(args) == 2:
        token, target = args
        basis = None
    elif op in {"add", "or"} and len(args) == 3:
        base, token, target = args
        basis = base
    else:
        return False
    if pc := PC_PART.fullmatch(token):
        part, here, start = pc.groups()
        if not lift.pic or here != lift.label or (op, part) not in {("sethi", "hi"), ("or", "lo")}:
            raise ValueError("SPARC GOT PC relocation must name its own instruction and the PC read")
        kind = "sparc_got_pchi" if part == "hi" else "sparc_got_delta"
        ref = Reference(GOT, kind=kind, anchor=start)
    elif match := PART.fullmatch(token):
        part, symbol = match.groups()
        if lift.pic:
            kinds = {"hi": "sparc_gothi", "lo": "sparc_got_offset"}
        else:
            kinds = {"hi": "sparc_hi", "lo": "sparc_low32", "h44": "sparc_h44", "m44": "sparc_m44_part",
                     "l44": "sparc_low44", "hh": "sparc_hh", "hm": "sparc_hm_part", "lm": "sparc_hi"}
        kind = kinds.get(part)
        if not kind or (basis is not None) != (kind in LOW_BASIS):
            raise ValueError(f"unsupported SPARC %{part} relocation in {op}")
        if kind == "sparc_low32" and reference(symbol) in lift.wide_symbols:
            kind = "sparc_low32_part"
        ref = reference(symbol, kind)
        if lift.pic and ref.offset:
            raise ValueError("SPARC GOT relocations require an unadjusted symbol")
    else:
        return False
    dest = lift.reg(target)
    if not dest or dest == PC_REGISTER:
        raise ValueError("SPARC relocation requires an ordinary writable register")
    operation = "data_addr" if ref.kind in {"sparc_low32", "sparc_low44"} else "reloc_high"
    reaching = lift.reg(basis) if basis is not None else None
    if basis is not None and not reaching:
        raise ValueError("SPARC low relocation requires a register base")
    lift.emit(operation, dest, reference=ref, basis=reaching)
    return True


def address(token):
    from asmx_reloc import reference

    match = PART.fullmatch(token)
    if not match or match[1] not in {"lo", "l44"}:
        return None
    return reference(match[2], "sparc_low32" if match[1] == "lo" else "sparc_low44")


def same_symbol(left, right):
    return (left.symbol, left.offset, left.anchor) == (right.symbol, right.offset, right.anchor)


def resolve(inst, tags):
    """Resolve symbolic operations before generic register and data-access checks."""
    lowered = tls.resolve(inst, tags)
    if lowered is not inst:
        return lowered
    ref = inst.reference
    if ref and ref.kind in LOW_BASIS:
        high = tags.get(inst.basis)
        if not high or high.kind != LOW_BASIS[ref.kind] or not same_symbol(high, ref):
            raise ValueError(f"line {inst.line}: SPARC low relocation has no matching high part")
        if ref.symbol == GOT and inst.op == "data_addr" and not ref.offset:
            return replace(inst, op="reloc_high", reference=Reference(GOT, kind="sparc_got_base"), basis=None)
        return replace(inst, basis=None)
    if inst.op in {"shl", "shl32"}:
        left, amount = inst.operands
        high = tags.get(left)
        kind = SHIFTS.get((high.kind, amount)) if high else None
        # LLVM's static TLS GOT setup spells this shift as SLL in a low-address image.
        if inst.op == "shl32" and not (kind == "sparc_h44_shifted" and high.symbol == GOT):
            kind = None
        if kind:
            return replace(inst, op="reloc_high", operands=(), reference=replace(high, kind=kind))
    access = inst.op.startswith(("load", "store"))
    if inst.op in {"add", "or"} or access:
        left, right = (tags.get(value) for value in inst.operands[:2])
        if left is None or right is None:
            return inst
        pair = {left.kind: left, right.kind: right}
        if pair.keys() == {"sparc_pc", "sparc_got_delta"} and inst.op == "add" and same_symbol(left, right):
            ref = Reference(GOT, kind="sparc_got_base")
            return replace(inst, op="reloc_high", operands=(), reference=ref)
        if pair.keys() == {"sparc_got_base", "sparc_got_offset"} and inst.op == "load64":
            return replace(inst, op="data_addr", operands=(),
                           reference=replace(pair["sparc_got_offset"], kind="direct"))
        if pair.keys() == {"sparc_hh_shifted", "sparc_low32_part"} and same_symbol(left, right):
            if left.symbol == GOT and not left.offset and not access:
                return replace(inst, op="reloc_high", operands=(), reference=Reference(GOT, kind="sparc_got_base"))
            operation = "data_" + inst.op if access else "data_addr"
            return replace(inst, op=operation, operands=inst.operands[2:],
                           reference=replace(left, kind="direct"))
    return inst
