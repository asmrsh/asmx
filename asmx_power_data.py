"""ELFv2 TOC and GOT operands for PowerPC64 symbolic data access."""

from dataclasses import dataclass, replace
import re

from asmx_data import ABS64, Reference
from asmx_ir import Instruction
from asmx_reloc import reference

AT_TOC = re.compile(r"([^@]+)@(toc|got)(?:@(ha|l))?(\s*[+-]\s*(?:0[xX][0-9a-fA-F]+|\d+))?$")
REGISTER = r"r?([0-9]|[12][0-9]|3[01])"
MEMORY = re.compile(rf"(.+?)\(\s*{REGISTER}\s*\)$")
LOADS = {"ld": "load64", "lwz": "load32", "lwa": "load32s", "lhz": "load16", "lha": "load16s", "lbz": "load8"}
STORES = {"std": "store64", "stw": "store32", "sth": "store16", "stb": "store8"}
FP_MEMORY = {"lfs": "load32", "lfd": "load64", "stfs": "store32", "stfd": "store64"}
LOADS.update((op, mode) for op, mode in FP_MEMORY.items() if op.startswith("l"))
STORES.update((op, mode) for op, mode in FP_MEMORY.items() if op.startswith("s"))
DS_FORM = {"ld", "lwa", "std"}
# ELFv2 relocations for D-form and DS-form TOC operands.
TOC_RELOCS = {(None, False): 47, ("l", False): 48, ("ha", False): 50, (None, True): 63, ("l", True): 64}
GOT_RELOCS = {("ha", False): 17, (None, True): 58, ("l", True): 59}


@dataclass(frozen=True)
class Site:
    instruction: Instruction
    expression: Reference
    kind: int


def section_relocations(elf, index, grouped=False):
    result = {}
    shift = 8 if elf.elf32 else 32
    mask = (1 << shift) - 1
    for i, section in enumerate(elf.sections):
        if section.info != index or section.type not in (4, 9):
            continue
        symbols = tuple(elf.symbols(section.link))
        for offset, info, addend in elf.relocations(i):
            if (offset in result and not grouped) or info >> shift >= len(symbols):
                raise ValueError(f"invalid or duplicate PowerPC relocation at byte {offset}")
            entry = (info & mask, symbols[info >> shift], addend)
            if grouped:
                result.setdefault(offset, []).append(entry)
            else:
                result[offset] = entry
    return result


def verify_site(site, actual, symbols, line):
    expected = site.expression
    if actual is not None and site.kind is not None:
        kind, symbol, addend = actual
        if kind == site.kind:
            if symbol.name == expected.symbol and addend == expected.offset:
                return
            # Locally defined labels can be folded into an ELF section symbol and addend.
            if symbol.type == 3 and any(target.name == expected.symbol and target.section == symbol.section
                                       and target.offset + expected.offset == symbol.offset + addend
                                       for target in symbols):
                return
    raise ValueError(f"line {line}: source PowerPC64 relocation does not match {expected.symbol}")


def toc_slots(elf, data_sections, functions):
    indices = [i for i, section in enumerate(elf.sections) if section.name == ".toc"]
    if not indices:
        return {}
    if len(indices) != 1:
        raise ValueError("expected one PowerPC64 TOC section")
    index, = indices
    section = elf.sections[index]
    if section.type != 1 or section.flags != 3 or section.size % 8:
        raise ValueError("PowerPC64 TOC must be an allocated table of eight-byte slots")
    slots = section_relocations(elf, index)
    symbols = [symbol for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i)]
    result = {}
    for slot in symbols:
        if slot.section != index or not slot.name or slot.type == 3:
            continue
        entry = slots.get(slot.offset)
        if entry is None:
            # Distinguish raw TOC entries from ordinary symbols resolved by other sections.
            result[slot.name] = None
            continue
        kind, target, addend = entry
        if (slot.offset % 8 or not 0 <= slot.offset <= section.size - 8 or kind != ABS64["powerpc64"]
                or (0 < target.section < len(elf.sections) and elf.sections[target.section].name == ".toc")):
            raise ValueError(f"unsupported PowerPC64 TOC slot {slot.name}")
        if target.name and target.type != 3:
            ref = Reference(target.name, addend)
        elif target.type == 3 and 0 < target.section < len(elf.sections):
            destination = elf.sections[target.section]
            position = target.offset + addend
            if destination.name in data_sections and 0 <= position <= destination.size:
                ref = Reference(f"asmx.data.{target.section}", position)
            else:
                name = next((symbol.name for symbol in symbols
                             if symbol.name in functions and symbol.section == target.section and symbol.offset == position), None)
                if name is None:
                    raise ValueError(f"unsupported PowerPC64 TOC slot target {slot.name}")
                ref = Reference(name)
        else:
            raise ValueError(f"PowerPC64 TOC slot {slot.name} has no symbol target")
        result[slot.name] = ref
    if any(offset % 8 or not 0 <= offset <= section.size - 8 or kind != ABS64["powerpc64"]
           for offset, (kind, _, _) in slots.items()):
        raise ValueError("unsupported relocation in the PowerPC64 TOC section")
    return result


def relocation_site(text, line, slots, registers):
    parts = text.split(None, 1)
    if len(parts) != 2 or not re.search(r"@(?:toc|got)\b", parts[1]):
        return None
    op, operands = parts[0].lower(), [arg.strip() for arg in parts[1].split(",")]
    floating = op in FP_MEMORY
    value = re.fullmatch(REGISTER.replace("r?", "f?") if floating else REGISTER, operands[0])
    memory = MEMORY.fullmatch(operands[1]) if len(operands) == 2 else None
    if memory:
        symbol = memory[1]
        base = memory[2]
    elif op in {"addi", "addis"} and len(operands) == 3 and (match := re.fullmatch(REGISTER, operands[1])):
        symbol = operands[2]
        base = match[1]
    else:
        raise ValueError(f"line {line}: unsupported PowerPC64 symbolic address")
    match = AT_TOC.fullmatch(symbol)
    if not value or not match:
        raise ValueError(f"line {line}: invalid PowerPC64 symbolic operands")
    value, base = ("f" if floating else "r") + value[1], "r" + base
    if not floating and value not in registers:
        raise ValueError(f"line {line}: unsupported PowerPC64 symbolic register {value}")
    operand, table, field, suffix = match.groups()
    original = reference(operand.strip() + (suffix or ""))
    got = table == "got"
    slot = not got and original.symbol in slots
    if slot:
        target = slots[original.symbol]
        if target is None or original.offset:
            raise ValueError(f"line {line}: PowerPC64 TOC slot must address a single relocated pointer")
        ref = replace(target, kind="power_toc_slot", anchor=original.symbol)
    else:
        if got and original.offset:
            raise ValueError(f"line {line}: PowerPC64 GOT slot must address a symbol without an addend")
        ref = replace(original, kind="power_got" if got else "power_toc")
    kind = (GOT_RELOCS if got else TOC_RELOCS).get((field, op in DS_FORM))
    if op == "addis" and base == "r2" and field == "ha" and value != "r0":
        return Site(Instruction(line, "reloc_high", value, reference=ref), original, kind)
    if not ((field is None and base == "r2") or (field == "l" and base in registers - {"r0"})):
        raise ValueError(f"line {line}: unsupported PowerPC64 TOC or GOT base")
    basis = None if base == "r2" else base
    if (slot or got) and op != "ld":
        raise ValueError(f"line {line}: PowerPC64 TOC and GOT slots require a full pointer load")
    if (slot or got) or op == "addi":
        operation = "data_addr"
    elif op in LOADS:
        operation = "data_" + LOADS[op]
    elif op in STORES:
        instruction = Instruction(line, "data_" + STORES[op], "", (value,), reference=ref, basis=basis)
        return Site(instruction, original, kind)
    else:
        raise ValueError(f"line {line}: unsupported PowerPC64 relocated instruction {op}")
    return Site(Instruction(line, operation, value, reference=ref, basis=basis), original, kind)


ABS32_KIND = "power32_absolute_high"
ABS32_PART = re.compile(r"(.+?)@(ha|l)")
ABS32_LOW = re.compile(rf"(.+?)@l\(\s*{REGISTER}\s*\)$")


def absolute32_site(text, line, registers):
    parts = text.split(None, 1)
    if len(parts) != 2:
        return None
    op, operands = parts
    args = [arg.strip() for arg in operands.split(",")]
    target = "r" + args[0].removeprefix("r")
    floating = op in FP_MEMORY
    if floating:
        target = "f" + args[0].removeprefix("f")
    if target not in registers and not floating:
        return None
    if op in {"lis", "addis"} and len(args) == (2 if op == "lis" else 3):
        high = ABS32_PART.fullmatch(args[-1])
        if high and high[2] == "ha" and (op == "lis" or args[1] in {"0", "r0"}):
            ref = reference(high[1], ABS32_KIND)
            return Site(Instruction(line, "reloc_high", target, reference=ref), ref, 6)
    if op == "addi" and len(args) == 3:
        low = ABS32_PART.fullmatch(args[2])
        if low and low[2] == "l" and re.fullmatch(REGISTER, args[1]):
            symbol, base = low[1], args[1]
        else:
            return None
    elif len(args) == 2 and (op in LOADS | STORES or op == "la") and (low := ABS32_LOW.fullmatch(args[1])):
        symbol, base = low.groups()
    else:
        return None
    reg = "r" + base.removeprefix("r")
    if reg == "r0" or reg not in registers:
        raise ValueError(f"line {line}: PowerPC32 low relocation requires an address register")
    ref = reference(symbol, ABS32_KIND)
    if op in {"addi", "la"}:
        inst = Instruction(line, "data_addr", target, reference=ref, basis=reg)
    elif op in LOADS:
        inst = Instruction(line, "data_" + LOADS[op], target, reference=ref, basis=reg)
    else:
        inst = Instruction(line, "data_" + STORES[op], "", (target,), reference=ref, basis=reg)
    return Site(inst, ref, 4)
