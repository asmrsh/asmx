"""Recognize SPARC V9 absolute addresses and PC-relative GOT address construction."""

from dataclasses import replace
import re

from asmx_data import Reference, SHF_TLS, STT_TLS, SYMBOL_NAME, jump_table_entries, overlaps
import asmx_sparc_tls as tls


LABEL = r"\.L[\w.$]+"
GOT = "_GLOBAL_OFFSET_TABLE_"
PART = re.compile(r"%(hi|lo|h44|m44|l44|hh|hm|lm)\(([^()]+)\)")
GOT_PART = re.compile(rf"%(hi|lo)\({GOT}([+-]\d+)\)")
GDOP = re.compile(rf"%(gdop_hix22|gdop_lox10|gdop)\(({SYMBOL_NAME})\)")
GDOP_KINDS = {"gdop_hix22": 82, "gdop_lox10": 83, "gdop": 84}
GOT13_ADDRESS = re.compile(rf"\[\s*(%\w+)\s*\+\s*({SYMBOL_NAME})\s*\]")
GOT13_INSN = re.compile(rf"ldx\s+{GOT13_ADDRESS.pattern}\s*,\s*%\w+")
GDOP_REGISTERS = re.compile(r"\[\s*(%\w+)\s*\+\s*(%\w+)\s*\]")
PC_PART = re.compile(rf"%(hi|lo)\({GOT}\s*\+\s*\(\s*({LABEL})\s*-\s*({LABEL})\s*\)\)")
OPAQUE = {
    "sparc_hi", "sparc_h44", "sparc_hh", "sparc_m44_part", "sparc_hm_part",
    "sparc_h44_shifted", "sparc_hh_shifted", "sparc_gothi", "sparc_got_offset", "sparc_low32_part",
    "sparc_got_pchi", "sparc_got_delta", "sparc_got_base", "sparc_pc", "sparc_gdop_hi", "sparc_gdop_low",
} | tls.OPAQUE
GOT_PARTS = {"sparc_hi", "sparc_h44", "sparc_hh", "sparc_m44_part", "sparc_hm_part",
             "sparc_h44_shifted", "sparc_hh_shifted", "sparc_low32_part"}
VIRTUAL = {"sparc_got_pchi", "sparc_got_delta", "sparc_got_base", "sparc_pc"} | tls.VIRTUAL
LOW_BASIS = {
    "sparc_m44_part": "sparc_h44", "sparc_hm_part": "sparc_hh",
    "sparc_low32": "sparc_hi", "sparc_low32_part": "sparc_hi", "sparc_low44": "sparc_h44_shifted",
    "sparc_got_offset": "sparc_gothi", "sparc_got_delta": "sparc_got_pchi", "sparc_gdop_low": "sparc_gdop_hi",
}
SHIFTS = {
    ("sparc_m44_part", 12): "sparc_h44_shifted",
    ("sparc_hm_part", 32): "sparc_hh_shifted",
}
ABS_TEXT_RELOCS = {7, 9, 12, 18, 34, 35, 36, 50, 51, 52}
PIC_TEXT_RELOCS = {7, 13, 15, 16, 17, 18}
PC_REGISTER = "$sparc_pc"


def thunk_setup(rows, start, thunks):
    if start + 2 >= len(rows):
        return None
    setup = rows[start:start + 3]
    high, first, last = setup
    line, op, args = high
    if op != "sethi" or len(args) != 2:
        return None
    dest = args[1]
    hi = GOT_PART.fullmatch(args[0])
    if not hi or hi[1] != "hi":
        return None
    call, low = (first, last) if first[1] == "call" else (last, first)
    if call[1] != "call" or len(call[2]) != 1 or thunks.get(call[2][0]) is None or "%" + thunks[call[2][0]] != dest:
        return None
    if low[1] not in {"add", "or"} or len(low[2]) != 3 or low[2][0] != dest or low[2][2] != dest:
        return None
    lo = GOT_PART.fullmatch(low[2][1])
    expected = ("-4", "+4") if call == first else ("-8", "-4")
    if not lo or lo[1] != "lo" or (hi[2], lo[2]) != expected:
        return None
    return dest, {line: (17, call[0]), low[0]: (16, call[0]), call[0]: (18, call[2][0])}


def lower_gcc_thunks(rows, thunks, split, controls):
    """Replace verified GCC PC thunks with the same opaque GOT base used by Clang."""
    if not thunks:
        return rows, {}
    parsed = [(line, *split(text)) for line, text in rows]
    rewritten, expected = rows.copy(), {}
    for i in range(len(rows)):
        setup = thunk_setup(parsed, i, thunks)
        if not setup:
            continue
        if i and parsed[i - 1][1].split(",")[0] in controls:
            raise ValueError("SPARC PC thunk cannot start in a delay slot")
        register, checks = setup
        first_line = rows[i][0]
        call_index = i + 1 if parsed[i + 1][1] == "call" else i + 2
        rewritten[i] = first_line, "nop"
        rewritten[i + 1] = rows[i + 1][0], "asmx_got_link" if call_index == i + 1 else "nop"
        result_index = call_index + 1
        if call_index == i + 2:
            if result_index >= len(rows) or split(rows[result_index][1]) != ("nop", []):
                raise ValueError("SPARC PC thunk with a prepared offset requires an empty delay slot")
            rewritten[i + 2] = rows[i + 2][0], "asmx_got_link"
        rewritten[result_index] = rows[result_index][0], f"asmx_got_base {register}"
        expected.update(checks)
    return rewritten, expected


def got_relocation(text):
    if re.match(r"(?:sethi|xor|ldx)\s", text) and (part := GDOP.search(text)):
        return GDOP_KINDS[part[1]], part[2]
    if slot := GOT13_INSN.fullmatch(text):
        return 14, slot[2]
    return None


def virtual(inst):
    ref = inst.reference
    return ref.kind in VIRTUAL or (ref.symbol == GOT and not ref.offset
                                   and inst.op == "reloc_high" and ref.kind in GOT_PARTS)


def verify_text_relocations(elf, source, pic, embedded, thunks, sites, pcrel, abi="sparcv9"):
    got_kinds = {14, *GDOP_KINDS.values()}
    tls_kinds = tls.text_relocations(abi)
    kinds = (PIC_TEXT_RELOCS | got_kinds if pic else ABS_TEXT_RELOCS) | tls_kinds
    tables = {index: tuple(elf.symbols(index)) for index, section in enumerate(elf.sections) if section.type == 2}
    labels = {sym.name: sym for table in tables.values() for sym in table
              if sym.name and 0 < sym.section < len(elf.sections) and elf.sections[sym.section].flags & 4}
    text = {i: section.name for i, section in enumerate(elf.sections) if section.flags & 4}
    ranges, table_relocations = jump_table_entries(elf, text, tables, embedded, abi, {})
    for name, register in thunks.items():
        sym = labels.get(name)
        dest = 16 + int(register[1])
        add = (0x80000000 | (dest << 25) | (15 << 14) | dest).to_bytes(4, "big")
        ret = bytes.fromhex("81c3e008")
        nop = bytes.fromhex("01000000")
        if (not sym or sym.binding != 2 or sym.visibility != 2 or sym.offset
                or elf.sections[sym.section].name != ".text." + name
                or elf.section_data(sym.section) not in {ret + add, add + ret + nop}):
            raise ValueError("SPARC PC thunk has an unexpected ELF definition")
    all_symbols = {sym.name: sym for table in tables.values() for sym in table if sym.name}
    offsets, calls, accesses = {}, {}, {}
    for index, section in enumerate(elf.sections):
        if section.type != 4 or not 0 < section.info < len(elf.sections) or not elf.sections[section.info].flags & 4:
            continue
        table = tables.get(section.link, ())
        for offset, info, addend in elf.relocations(index):
            shift = 8 if elf.elf32 else 32
            kind, symbol = info & ((1 << shift) - 1), info >> shift
            if symbol >= len(table):
                raise ValueError("invalid SPARC text relocation symbol")
            sym = table[symbol]
            if overlaps(ranges, section.info, offset):
                slot = table_relocations.get((section.info, offset), [])
                actual = kind, sym.section, sym.offset + addend
                if actual not in slot:
                    raise ValueError(f"unexpected SPARC jump table relocation at byte {offset}")
                slot.remove(actual)
                continue
            if kind not in kinds:
                raise ValueError(f"unsupported SPARC text relocation {kind} at byte {offset}")
            if kind in tls_kinds:
                if sym.type != STT_TLS or addend:
                    raise ValueError("SPARC TLS relocation requires an unadjusted TLS symbol")
                if kind in tls.LOCAL_DYNAMIC and not (0 < sym.section < len(elf.sections)
                        and elf.sections[sym.section].flags & SHF_TLS):
                    raise ValueError("SPARC local-dynamic relocation requires a TLS definition in the source module")
            if kind in {16, 17}:
                offsets[section.info, offset] = kind, sym.name, addend
            elif kind == 18 and sym.name in thunks:
                calls[section.info, offset] = sym.name, addend
            elif kind in got_kinds:
                accesses[section.info, offset] = kind, sym, addend

    if any(table_relocations.values()):
        raise ValueError("missing SPARC jump table relocation")
    for lineno, (kind, basis) in pcrel.items():
        site = labels.get(sites.get(lineno))
        if not site:
            raise ValueError("missing SPARC GOT instruction symbol")
        location = site.section, site.offset
        if kind == 18:
            if calls.pop(location, None) != (basis, 0):
                raise ValueError("SPARC PC thunk call does not match its ELF relocation")
            continue
        anchor = labels.get(sites.get(basis)) if isinstance(basis, int) else all_symbols.get(basis)
        if not anchor or anchor.section != site.section:
            raise ValueError("SPARC GOT relocation requires a same-section anchor")
        if offsets.pop(location, None) != (kind, GOT, site.offset - anchor.offset):
            raise ValueError("SPARC GOT relocation does not match the assembled offset")

    for lineno, line in enumerate(source.splitlines(), 1):
        expected = got_relocation(line)
        if not expected:
            continue
        site = labels.get(sites.get(lineno))
        if not site or not (actual := accesses.pop((site.section, site.offset), None)):
            raise ValueError(f"line {lineno}: missing SPARC GOT data relocation")
        kind, symbol = expected
        emitted, target, addend = actual
        entry = all_symbols.get(symbol)
        section_form = (kind == 84 and entry and target.type == 3 and entry.binding == 0
                        and target.section == entry.section and target.offset + addend == entry.offset)
        if emitted != kind or not (target.name == symbol and not addend or section_form):
            raise ValueError(f"line {lineno}: SPARC GOT data relocation does not match its instruction")
    if accesses:
        raise ValueError("unrecognized SPARC GOT data relocation")

    for line in source.splitlines():
        if not re.match(r"(?:sethi|or)\s", line) or not (pc := PC_PART.search(line)):
            continue
        kind, here, start = pc.groups()
        site, reader = labels.get(here), labels.get(start)
        if site is None or reader is None or site.section != reader.section:
            raise ValueError("SPARC GOT PC relocation must name its own instruction and the PC read")
        expected = (17 if kind == "hi" else 16, GOT, site.offset - reader.offset)
        image = elf.section_data(site.section)
        # V8 materializes the PC with CALL .+8; V9 reads it directly.
        instruction = bytes.fromhex("40000002" if abi == "sparc" else "9f414000")
        if (offsets.pop((site.section, site.offset), None) != expected
                or image[reader.offset:reader.offset + 4] != instruction):
            raise ValueError("SPARC GOT PC relocation must name its own instruction and the PC read")
    if offsets or calls:
        raise ValueError("unrecognized SPARC PC-relative text relocation")


def wide_symbols(rows):
    from asmx_reloc import reference

    return {reference(match[1]) for _, text in rows
            if (match := re.fullmatch(r"sethi\s+%hh\(([^()]+)\)\s*,\s*%\w+", text))}


def gdop_instruction(lift, op, args):
    if not lift.pic:
        raise ValueError("SPARC GOTDATA_OP requires PIC")
    if op == "sethi" and len(args) == 2 and (part := GDOP.fullmatch(args[0])) and part[1] == "gdop_hix22":
        target, inputs, kind, action = args[1], (), "sparc_gdop_hi", "reloc_high"
    elif op == "xor" and len(args) == 3 and (part := GDOP.fullmatch(args[1])) and part[1] == "gdop_lox10":
        target, inputs, kind, action = args[2], (args[0],), "sparc_gdop_low", "reloc_high"
    elif (op == "ldx" and len(args) == 3 and (part := GDOP.fullmatch(args[2])) and part[1] == "gdop"
          and (address := GDOP_REGISTERS.fullmatch(args[0]))):
        target, inputs, kind, action = args[1], address.groups(), "sparc_gdop_load", "data_addr"
    else:
        raise ValueError("unsupported SPARC GOTDATA_OP instruction")
    dest = lift.reg(target)
    registers = tuple(map(lift.reg, inputs))
    if not dest or not all(registers):
        raise ValueError("SPARC GOTDATA_OP requires nonzero registers")
    fields = {"reference": Reference(part[2], kind=kind)}
    if kind == "sparc_gdop_low":
        fields["basis"], = registers
        registers = ()
    lift.emit(action, dest, *registers, **fields)
    return True


def instruction(lift, op, args):
    from asmx_reloc import reference

    if op == "asmx_got_link":
        lift.emit("undef", PC_REGISTER)
        return True
    if op == "asmx_got_base":
        lift.emit("reloc_high", lift.reg(args[0]), reference=Reference(GOT, kind="sparc_got_base"))
        return True
    if op == "ldx" and len(args) == 2 and (slot := GOT13_ADDRESS.fullmatch(args[0])):
        base, dest = lift.reg(slot[1]), lift.reg(args[1])
        if not lift.pic or not base or not dest:
            raise ValueError("SPARC GOT13 load requires PIC and nonzero registers")
        lift.emit("data_addr", dest, reference=Reference(slot[2], kind="sparc_got13"), basis=base)
        return True
    if any(GDOP.fullmatch(arg) for arg in args):
        return gdop_instruction(lift, op, args)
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


def resolve(inst, tags, abi="sparcv9"):
    """Resolve symbolic operations before generic register and data-access checks."""
    lowered = tls.resolve(inst, tags)
    if lowered is not inst:
        return lowered
    ref = inst.reference
    if ref and ref.kind == "sparc_got13":
        base = tags.get(inst.basis)
        if not base or base.kind != "sparc_got_base":
            raise ValueError(f"line {inst.line}: SPARC GOT13 load requires a matching GOT base")
        return replace(inst, reference=replace(ref, kind="direct"), basis=None)
    if ref and ref.kind == "sparc_gdop_load":
        left, right = (tags.get(reg) for reg in inst.operands)
        parts = {tag.kind: tag for tag in (left, right) if tag}
        if parts.keys() != {"sparc_got_base", "sparc_gdop_low"} or not same_symbol(parts["sparc_gdop_low"], ref):
            raise ValueError(f"line {inst.line}: SPARC GOTDATA_OP load has no matching GOT base and offset")
        return replace(inst, reference=replace(ref, kind="direct"), operands=())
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
    if inst.op in {"add", "i386_add", "or"} or access:
        left, right = (tags.get(value) for value in inst.operands[:2])
        if left is None or right is None:
            return inst
        pair = {left.kind: left, right.kind: right}
        if pair.keys() == {"sparc_pc", "sparc_got_delta"} and inst.op in {"add", "i386_add"} and same_symbol(left, right):
            ref = Reference(GOT, kind="sparc_got_base")
            return replace(inst, op="reloc_high", operands=(), reference=ref)
        got_load = "load32" if abi == "sparc" else "load64"
        if pair.keys() == {"sparc_got_base", "sparc_got_offset"} and inst.op == got_load:
            return replace(inst, op="data_addr", operands=(),
                           reference=replace(pair["sparc_got_offset"], kind="direct"))
        if pair.keys() == {"sparc_hh_shifted", "sparc_low32_part"} and same_symbol(left, right):
            if left.symbol == GOT and not left.offset and not access:
                return replace(inst, op="reloc_high", operands=(), reference=Reference(GOT, kind="sparc_got_base"))
            operation = "data_" + inst.op if access else "data_addr"
            return replace(inst, op=operation, operands=inst.operands[2:],
                           reference=replace(left, kind="direct"))
    return inst
