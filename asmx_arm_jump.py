"""Recover guarded A32 and Thumb-2 dispatch from assembled inline tables."""

from dataclasses import dataclass
import re

from asmx_arm_frame import core, number

REG = r"(?:r(?:[0-9]|1[0-2])|ip|fp|sl|sb)"
LOCAL = r"\.L[A-Za-z0-9_.$]+"
THUMB = re.compile(rf"(tbb|tbh)(?:\.w)?\s+\[\s*pc\s*,\s*({REG})(\s*,\s*lsl\s*#1)?\s*\]", re.I)
ADR = re.compile(rf"adr\s+({REG})\s*,\s*({LOCAL})", re.I)
LDR = re.compile(rf"ldr\s+({REG}|pc)\s*,\s*\[\s*({REG})\s*,\s*({REG})\s*,\s*lsl\s*#2\s*\]", re.I)
ADD = re.compile(rf"add\s+pc\s*,\s*({REG})\s*,\s*({REG})", re.I)
BRANCH_SLOTS = re.compile(rf"addls\s+pc\s*,\s*pc\s*,\s*({REG})\s*,\s*lsl\s*#2", re.I)
CMP = re.compile(rf"cmp(?:\.[nw])?\s+({REG})\s*,\s*#?(0x[0-9a-f]+|[0-9]+)", re.I)
HI = re.compile(r"bhi(?:\.[nw])?\s+\S+", re.I)
RETURN_HI = re.compile(r"bxhi\s+lr", re.I)
DATA_WIDTH = {"byte": 1, "short": 2, "hword": 2, "2byte": 2, "long": 4, "word": 4, "4byte": 4}


@dataclass(frozen=True)
class Dispatch:
    selector: str
    clobbers: tuple[str, ...]
    targets: tuple[int, ...]
    default: int | None = None


def candidate_source(lines):
    return any(THUMB.fullmatch(line) or ADR.fullmatch(line) for line in lines)


def data_line(text):
    parts = text.split(None, 1)
    if len(parts) == 2 and parts[0].startswith("."):
        width = DATA_WIDTH.get(parts[0][1:])
        values = parts[1].split(",")
        if width and all(re.match(rf"\s*\(?{LOCAL}", value) for value in values):
            return width, len(values)
    return None


def table_runs(body, data, addresses):
    runs = {}
    start = end = 0
    for line, _ in body:
        if line not in data:
            end = 0
            continue
        width, count = data[line]
        address = addresses[line]
        if end and end == address and runs[start][0] == width:
            runs[start] = width, runs[start][1] + count
        else:
            start = address
            runs[start] = width, count
        end = address + width * count
    return runs


def arm_address(encoding, address):
    word = int.from_bytes(encoding, "little")
    opcode = word & 0xffff0000
    if opcode not in {0xe28f0000, 0xe24f0000}:
        raise ValueError("expected an unconditional ARM PC-relative ADR")
    rotate = ((word >> 8) & 15) * 2
    byte = word & 255
    value = (byte >> rotate) | ((byte << (32 - rotate)) & 0xffffffff)
    return address + 8 + (value if opcode == 0xe28f0000 else -value)


def text_relocations(elf, section, tls_input):
    records = {}
    for index, descriptor in enumerate(elf.sections):
        if descriptor.type not in {4, 9}:
            continue
        if descriptor.info != section:
            if not tls_input:
                raise ValueError("ARM jump-table input contains an unexpected relocation section")
            continue
        symbols = list(elf.symbols(descriptor.link))
        for offset, symbol, kind, addend in elf.rel32(index):
            records.setdefault(offset, []).append((symbols[symbol], kind, addend))
    return records


def recover(function, elf, section, code, addresses, encodings, it_slots, tls_input):
    tables = table_runs(function.body, function.jump_data, addresses)
    records = text_relocations(elf, section, tls_input)
    consumed = set()
    setups, dispatches, protected, used_tables = set(), {}, {}, set()
    rows = function.instructions
    for index, (line, text) in enumerate(rows):
        address = addresses[line]
        mark = lambda message: ValueError(f"line {line}: {message}")
        if function.thumb:
            match = THUMB.fullmatch(text)
            if not match:
                continue
            mnemonic, source, scale = match.groups()
            width = 1 if mnemonic.lower() == "tbb" else 2
            selector = core(source.lower())
            word = int.from_bytes(encodings[address], "little")
            reg = int(selector[1:])
            expected = (0xe8df | ((0xf000 | (width - 1) << 4 | reg) << 16))
            if bool(scale) != (width == 2) or word != expected:
                raise mark("unexpected Thumb table-branch encoding")
            table, relative, branch = address + 4, True, address + 4
            prelude, writes, count = (), (), 1
        else:
            match = ADR.fullmatch(text)
            if not match or index + 1 >= len(rows):
                continue
            base = core(match[1].lower())
            load = LDR.fullmatch(rows[index + 1][1])
            if not load or core(load[2].lower()) != base:
                continue
            dest, selector = (core(load[i].lower()) for i in (1, 3))
            if base == selector:
                raise mark("ARM jump table overwrites its selector")
            relative = dest != "pc"
            count = 3 if relative else 2
            if relative:
                add = ADD.fullmatch(rows[index + 2][1]) if index + 2 < len(rows) else None
                if not add or tuple(core(reg.lower()) for reg in add.groups()) != (base, dest) or base == dest:
                    continue
            width, branch = 4, None
            table = arm_address(encodings[address], address)
            prelude = tuple(row[0] for row in rows[index:index + count - 1])
            writes = (base, dest) if relative else (base,)
        if table not in tables or tables[table][0] != width:
            raise mark("table branch requires an inline jump table of the encoded width")
        entries = tables[table][1]
        returning = index > 0 and RETURN_HI.fullmatch(rows[index - 1][1])
        uses_it = function.thumb and returning
        guard_at = index - (3 if uses_it else 2)
        if guard_at < 0:
            raise mark("ARM jump table requires a matching unsigned bounds check")
        compare, condition = rows[guard_at], rows[index - 1]
        bound = CMP.fullmatch(compare[1])
        limit = number(bound[2].lower()) if bound else -1
        condition_address = addresses[condition[0]]
        if (not bound or core(bound[1].lower()) != selector or not 0 <= limit < entries
                or not (returning or HI.fullmatch(condition[1]))
                or uses_it and (rows[index - 2][1].lower().split() != ["it", "hi"]
                                or it_slots.get(condition_address) != 8)):
            raise mark("ARM jump table requires a matching unsigned bounds check")
        sequence = [addresses[row[0]] for row in rows[guard_at:index + count]]
        if (any(site in it_slots and not (uses_it and site == condition_address) for site in sequence)
                or any(a + len(encodings[a]) != b for a, b in zip(sequence, sequence[1:]))):
            raise mark("ARM jump table guard and dispatch must be contiguous")
        targets = []
        for entry in range(entries):
            position = table + entry * width
            value = int.from_bytes(code[position:position + width], "little", signed=width == 4)
            relocations = records.get(position, ())
            if relative:
                if relocations:
                    raise mark("relative ARM jump table entries cannot carry relocations")
                target = branch + 2 * value if function.thumb else table + value
            else:
                if len(relocations) != 1:
                    raise mark("absolute ARM jump table entries require one code relocation")
                symbol, kind, addend = relocations[0]
                if symbol.section != section or symbol.binding != 0 or kind != 2:
                    raise mark("absolute ARM jump table entries require local R_ARM_ABS32")
                target = symbol.offset + addend
                consumed.add(position)
            if target not in encodings or target in it_slots:
                raise mark("ARM jump table entry does not target an instruction in this function")
            targets.append(target)
        for offset in range(table, table + entries * width):
            if offset >= len(code) or offset in encodings:
                raise mark("ARM jump table overlaps executable instructions")
        setups.update(prelude)
        dispatches[rows[index + count - 1][0]] = Dispatch(selector, writes, tuple(targets[:limit + 1]))
        for site in sequence[1:]:
            protected[site] = condition[0] if returning and site == address else None
        used_tables.add(table)
    if tables.keys() - used_tables:
        raise ValueError("ARM inline data must be used by a verified jump table")
    if not tls_input and records.keys() - consumed:
        raise ValueError("ARM jump-table input contains an unsupported relocation")
    return setups, dispatches, protected, consumed


def branch_slots(function, addresses, encodings):
    """Recognize the A32 ADDLS dispatch followed by one branch per slot."""
    dispatches, protected = {}, {}
    if function.thumb:
        return dispatches, protected
    for index, (line, text) in enumerate(function.instructions):
        matched = BRANCH_SLOTS.fullmatch(text)
        if not matched:
            continue
        selector = core(matched[1].lower())
        address = addresses[line]
        opcode = int.from_bytes(encodings[address], "little")
        if opcode != (0x908ff100 | int(selector[1:])):
            raise ValueError(f"line {line}: unexpected ARM branch table encoding")
        if index == 0:
            raise ValueError(f"line {line}: ARM branch table requires a matching unsigned bounds check")
        previous, compare = function.instructions[index - 1]
        guard = CMP.fullmatch(compare)
        if not guard or core(guard[1].lower()) != selector or addresses[previous] + 4 != address:
            raise ValueError(f"line {line}: ARM branch table requires a matching unsigned bounds check")
        limit = number(guard[2].lower())
        if limit + 2 > len(function.instructions) - index - 1:
            raise ValueError(f"line {line}: ARM branch table exceeds the function")
        default = address + 4
        targets = tuple(range(address + 8, address + 8 + (limit + 1) * 4, 4))
        if any(site not in encodings or int.from_bytes(encodings[site], "little") >> 24 != 0xea
               for site in (default, *targets)):
            raise ValueError(f"line {line}: ARM branch table requires unconditional branch slots")
        dispatches[line] = Dispatch(selector, (), targets, default)
        protected[address] = None
    return dispatches, protected
