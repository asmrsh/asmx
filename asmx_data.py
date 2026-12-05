"""Read data and absolute pointer relocations from assembled ELF inputs."""

from dataclasses import dataclass
import json
import re
import struct

from asmx_types import MIPS_O32, SPARC_ABIS

DATA_SECTION = r"\.(?:s?rodata|s?data|s?bss)(?:\.[A-Za-z0-9_.]+)?"
TLS_SECTION = r"\.(?:tdata|tbss)(?:\.[A-Za-z0-9_.]+)?"
ARM32 = {"armv7", "thumbv7"}
SHF_TLS = 0x400
STT_TLS = 6
SHN_COMMON = 0xfff2
ELF_HEADER = struct.Struct("<16sHHIQQQIHHHHHH")
SECTION_HEADER = struct.Struct("<IIQQQQIIQQ")
SYMBOL = struct.Struct("<IBBHQQ")
RELA = struct.Struct("<QQq")
ELF32_HEADER = struct.Struct("<16sHHIIIIIHHHHHH")
ELF32_SECTION = struct.Struct("<IIIIIIIIII")
ELF32_SYMBOL = struct.Struct("<IIIBBH")
ELF32_REL = struct.Struct("<II")
ELF32_RELA = struct.Struct("<IIi")
ELF_MACHINE = {**dict.fromkeys(ARM32, 40), "x86_64": 62, "aarch64": 183, "riscv32": 243, "riscv64": 243, "powerpc64le": 21, "powerpc64": 21, "powerpc": 20, "s390x": 22,
               "loongarch64": 258, "mips64": 8, "mips64el": 8, "mips": 8, "mipsel": 8, "i386": 3, "sparc": 2, "sparcv9": 43}
ABS64 = {"x86_64": 1, "aarch64": 257, "riscv64": 2, "powerpc64le": 38, "powerpc64": 38, "s390x": 22,
         "loongarch64": 2, "mips64": 18, "mips64el": 18, "sparcv9": 32}
SYMBOL_NAME = r"[A-Za-z_.$][A-Za-z_0-9.$]*"
I386_THUNK = r"__x86\.get_pc_thunk\.(?:[abcd]x|si|di|bp)"
I386_THUNK_SECTION = rf'\.section\s+\.text\.({I386_THUNK})\s*,\s*"axG"\s*,\s*@progbits\s*,\s*\1\s*,\s*comdat'


@dataclass(frozen=True)
class Reference:
    symbol: str
    offset: int = 0
    kind: str = "direct"
    anchor: str | tuple[str, ...] | None = None


@dataclass(frozen=True)
class Section:
    name: str
    type: int
    flags: int
    offset: int
    size: int
    link: int
    info: int
    alignment: int
    entry_size: int


@dataclass(frozen=True)
class Symbol:
    name: str
    binding: int
    type: int
    visibility: int
    section: int
    offset: int
    size: int


def clean_line(raw, arch):
    # Comments inside string data do not start a source comment.
    comments = {"aarch64": ("//",), **dict.fromkeys(SPARC_ABIS, ("!",))}.get(arch, ("#",))
    if arch in ARM32:
        comments = ("//", "@")
    quoted = False
    position = 0
    while position < len(raw):
        if quoted and raw[position] == "\\":
            position += 2
            continue
        if raw[position] == '"':
            quoted = not quoted
        elif not quoted and raw.startswith(comments, position):
            return raw[:position].strip()
        position += 1
    return raw.strip()


def text_source(source, arch):
    """Keep instruction line numbers while leaving data directives to Clang."""
    code = []
    selected = set()
    data_lines = []
    data = None
    power = arch in {"powerpc64", "powerpc64le"}
    sections = DATA_SECTION
    if power:
        sections = rf"(?:{DATA_SECTION}|{TLS_SECTION}|\.toc)"
    elif arch in ARM32 | {"i386", "x86_64", "aarch64", "riscv32", "riscv64", "loongarch64", "s390x", "mips64", "mips64el"} | SPARC_ABIS | MIPS_O32:
        sections = rf"(?:{DATA_SECTION}|{TLS_SECTION})"
    common = r"\.comm(?:on)?" if arch in SPARC_ABIS else r"\.comm"
    for index, raw in enumerate(source.splitlines(), 1):
        line = clean_line(raw, arch)
        if arch in SPARC_ABIS:
            line = re.sub(r'^\.section\s+"(\.[a-zA-Z0-9_.]+)"', r".section \1", line)
        switch = re.fullmatch(rf"(?:\.section\s+)?({sections})(?:\s*,\s*\"[a-zA-Z]*\"(?:\s*,\s*[@%]\w+(?:\s*,\s*\d+)?)?)?", line)
        if arch in {"i386", "mips64", "mips64el"} | SPARC_ABIS | MIPS_O32 and re.fullmatch(rf"{common}\s+{SYMBOL_NAME}\s*,\s*\d+\s*,\s*\d+", line):
            selected.add(".bss")
            code.append("")
        elif switch:
            data = switch[1]
            if data != ".toc":
                selected.add(data)
            code.append("")
        elif (line == ".text" or arch in SPARC_ABIS and line == ".section .text" or re.fullmatch(r'\.section\s+"?\.note\.GNU-stack"?\s*,\s*""\s*,\s*[@%]progbits', line)
              or arch == "i386" and re.fullmatch(I386_THUNK_SECTION, line)):
            data = None
            code.append(line)
        elif data is not None:
            if arch in SPARC_ABIS | {"powerpc"} and re.fullmatch(rf"{SYMBOL_NAME}\s*=\s*{SYMBOL_NAME}(?:\s*[+-]\s*\d+)?", line):
                code.append("")
                continue
            if arch in ARM32 | {"aarch64"} and re.fullmatch(r"\.set\s+\.LANCHOR[0-9]+\s*,\s*\.(?:\s*\+\s*[0-9]+)?", line):
                data_lines.append((index, line))
                code.append("")
                continue
            if line and not (re.fullmatch(rf"{SYMBOL_NAME}:", line) or
                             (data == ".toc" and re.fullmatch(r"\.tc\s+[^;]+", line)) or
                             re.fullmatch(r"\.(?:globl|global|local|hidden|weak|type|size|p2align|balign|align|"
                                          r"byte|value|short|hword|word|long|quad|xword|dword|gpdword|gpword|[248]byte|"
                                          r"zero|space|skip|ascii|asciz|string|ident|addrsig|addrsig_sym)"
                                          r"(?:\s+(?:[^;\"\\]|\"(?:[^\"\\]|\\.)*\")*)?", line)):
                raise ValueError(f"line {index}: unsupported directive in data section {data}")
            data_lines.append((index, line))
            code.append("")
        elif re.fullmatch(rf"\.type\s+{SYMBOL_NAME}\s*,\s*[@%](?:object|tls_object)", line):
            code.append("")
        else:
            code.append(line)
    return "\n".join(code), selected, data_lines


class Elf:
    def __init__(self, data, arch):
        self.data = data
        self.elf32 = arch in ARM32 | {"i386", "riscv32", "sparc", "powerpc"} | MIPS_O32
        formats = (ELF32_HEADER, ELF32_SECTION, ELF32_SYMBOL, ELF32_RELA) if self.elf32 else (ELF_HEADER, SECTION_HEADER, SYMBOL, RELA)
        if len(data) < formats[0].size:
            raise ValueError("missing assembled ELF header")
        big = arch in {"powerpc", "powerpc64", "s390x", "mips64", "mips"} | SPARC_ABIS
        endianness = ">" if big else "<"
        self.byte_order = "big" if big else "little"
        self.rel = struct.Struct(endianness + ELF32_REL.format[1:])
        header, sections, self.symbol, self.rela = (struct.Struct(endianness + schema.format[1:])
                                                    for schema in formats)
        ident, file_type, machine, _, _, _, shoff, flags, _, _, _, shsize, shcount, shnames = header.unpack_from(data)
        encoding = b"\x02" if big else b"\x01"
        elf_class = b"\x01" if self.elf32 else b"\x02"
        if (ident[:7] != b"\x7fELF" + elf_class + encoding + b"\x01" or file_type != 1 or machine != ELF_MACHINE[arch]
                or shsize != sections.size or not 0 < shnames < shcount):
            raise ValueError(f"expected a relocatable source ELF object for {arch}")
        if arch in {"powerpc64le", "powerpc64"} and (flags & 3) != 2:
            raise ValueError("PowerPC64 object must declare the ELFv2 ABI")
        if arch == "riscv32" and flags & 0xe != 4:
            raise ValueError("RV32 source object must use the ILP32D ABI")
        if arch in MIPS_O32 and flags & 0xf000 != 0x1000:
            raise ValueError("MIPS32 source object must use the O32 ABI")
        if arch == "loongarch64" and flags & 7 != 3:
            raise ValueError("LoongArch64 object must use the LP64D ABI")
        headers = list(sections.iter_unpack(self.slice(shoff, shsize * shcount)))
        names = self.slice(headers[shnames][4], headers[shnames][5])
        self.sections = []
        for header in headers:
            name, kind, flags, _, offset, size, link, info, alignment, entry_size = header
            self.sections.append(Section(self.string(names, name), kind, flags, offset, size,
                                         link, info, alignment, entry_size))

    def slice(self, offset, size):
        if offset < 0 or size < 0 or offset + size > len(self.data):
            raise ValueError("invalid offsets in source ELF object")
        return self.data[offset:offset + size]

    def section_data(self, index):
        section = self.sections[index]
        return self.slice(section.offset, section.size)

    @staticmethod
    def string(table, offset):
        end = table.find(b"\0", offset)
        if end < 0:
            raise ValueError("invalid source ELF string table")
        return table[offset:end].decode()

    def symbols(self, index):
        section = self.sections[index]
        if section.type != 2 or section.entry_size != self.symbol.size:
            raise ValueError("invalid source ELF symbol table")
        names = self.section_data(section.link)
        for fields in self.symbol.iter_unpack(self.section_data(index)):
            if self.elf32:
                name, offset, size, info, visibility, sec = fields
            else:
                name, info, visibility, sec, offset, size = fields
            yield Symbol(self.string(names, name), info >> 4, info & 15, visibility & 3,
                         sec, offset, size)

    def relocations(self, index):
        section = self.sections[index]
        if section.type != 4 or section.entry_size != self.rela.size:
            raise ValueError(f"unsupported relocation format in {self.sections[section.info].name}")
        return self.rela.iter_unpack(self.section_data(index))

    def rel32(self, index):
        section = self.sections[index]
        target = self.sections[section.info]
        if section.type != 9 or section.entry_size != self.rel.size or target.type != 1:
            raise ValueError(f"unsupported ELF32 relocation format in {target.name}")
        for offset, info in self.rel.iter_unpack(self.section_data(index)):
            if offset + 4 > target.size:
                raise ValueError(f"out-of-range ELF32 relocation in {target.name}")
            addend = int.from_bytes(self.slice(target.offset + offset, 4), self.byte_order, signed=True)
            yield offset, info >> 8, info & 0xff, addend


def llvm_name(name):
    if not re.fullmatch(SYMBOL_NAME, name):
        raise ValueError(f"unsupported data symbol {name!r}")
    return "@" + name


def pointer(base, offset):
    return f"getelementptr (i8, ptr {base}, i64 {offset})" if offset else base


def chunk(data):
    if not data:
        return []
    value = "".join(f"\\{byte:02X}" for byte in data)
    return [(f"[{len(data)} x i8]", f'c"{value}"' if any(data) else "zeroinitializer")]


def portable_data(line, number):
    directive, *tail = line.split(None, 1)
    name, separator, values = (tail[0] if tail else "").partition(",")
    name, values = name.strip(), values.strip()
    if not separator or not re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*", name):
        raise ValueError(f"expected {directive} name, initializer")
    mode = "constant" if directive == ".const" else "global"
    if directive == ".zero":
        size = number(values)
        if not 0 <= size < (1 << 63):
            raise ValueError(".zero size must be a non-negative signed 64-bit integer")
        field = f"[{size} x i8] zeroinitializer"
    elif values.startswith('"'):
        data = json.loads(values).encode("utf-8")
        field = " ".join(chunk(data)[0]) if data else "[0 x i8] zeroinitializer"
    else:
        data = bytes(number(part.strip()) for part in values.split(","))
        field = " ".join(chunk(data)[0])
    return name, f"{llvm_name(name)} = {mode} {field}, align 1"


def jump_table_entries(elf, section_names, symbol_tables, jump_tables, arch, aliases):
    """Check table targets and the byte-level encoding produced by the source assembler."""
    symbols = {sym.name: sym for table in symbol_tables.values() for sym in table if sym.name}
    ranges = {}
    expected = {}
    for name, table in jump_tables.items():
        symbol = symbols.get(aliases.get(name, name))
        if (symbol is None or symbol.section not in section_names or symbol.binding != 0
                or elf.sections[symbol.section].type != 1 or elf.sections[symbol.section].flags & 1):
            raise ValueError(f"jump table {name} must be local read-only data")
        size = table.width * len(table.labels)
        end = symbol.offset + size
        if symbol.size and symbol.size != size:
            raise ValueError(f"jump table {name} has an inconsistent symbol size")
        if end > elf.sections[symbol.section].size:
            raise ValueError(f"jump table {name} extends outside its section")
        spans = ranges.setdefault(symbol.section, [])
        if any(first < end and last > symbol.offset for first, last in spans):
            raise ValueError(f"jump table {name} overlaps another jump table")
        spans.append((symbol.offset, end))
        image = elf.section_data(symbol.section)
        base = symbols.get(aliases.get(table.base, table.base))
        if table.base and not base:
            raise ValueError(f"jump table {name} has no base symbol")
        for i, label in enumerate(table.labels):
            target = symbols.get(aliases.get(label, label))
            if not target or not 0 < target.section < len(elf.sections) or not elf.sections[target.section].flags & 4:
                raise ValueError(f"jump table {name} does not target executable code at {label}")
            position = symbol.offset + i * table.width
            value = int.from_bytes(image[position:position + table.width], elf.byte_order)
            if base and base.section == target.section:
                displacement = target.offset - base.offset
                if table.scale != 1:
                    if displacement % table.scale or not 0 <= displacement // table.scale < 1 << (8 * table.width):
                        raise ValueError(f"jump table {name} has an invalid compact offset for {label}")
                elif not -(1 << (8 * table.width - 1)) <= displacement < 1 << (8 * table.width - 1):
                    raise ValueError(f"jump table {name} has an out-of-range offset for {label}")
                encoded = (displacement // table.scale) % (1 << (8 * table.width))
                if encoded != value:
                    raise ValueError(f"jump table {name} does not encode {label}")
                relocations = []
            elif arch in {"mips64", "mips64el"} and table.gp_relative:
                # N64 composes R_MIPS_GPREL32 (12) with R_MIPS_64 (18).
                relocations = [(0x120C, target.section, target.offset)]
            elif arch in MIPS_O32 and table.base is None:
                relocations = [(12 if table.gp_relative else 2, target.section, target.offset)]
            elif arch == "i386" and table.base is None:
                relocations = [(9 if table.gp_relative else 1, target.section, target.offset)]
            elif arch in SPARC_ABIS and table.base is None and (table.width == 4 or arch == "sparcv9"):
                relocations = [(3 if table.width == 4 else ABS64[arch], target.section, target.offset)]
            elif arch in {"x86_64", "s390x", "mips64", "mips64el"} and table.base is None:
                relocations = [(ABS64[arch], target.section, target.offset)]
            elif table.base == table.name and arch in SPARC_ABIS:
                relocations = [(6, target.section, target.offset + position - symbol.offset)]
            elif table.base == table.name and arch in {"x86_64", "aarch64"}:
                pc32 = 2 if arch == "x86_64" else 261
                relocations = [(pc32, target.section, target.offset + position - symbol.offset)]
            elif table.base == table.name and arch == "s390x":
                relocations = [(5 if table.width == 4 else 23, target.section,
                                target.offset + position - symbol.offset)]
            elif arch in {"riscv32", "riscv64"} and table.base == table.name:
                relocations = [(35, target.section, target.offset), (39, base.section, base.offset)]
            else:
                raise ValueError(f"jump table {name} has an unsupported base or encoding")
            if relocations and value and arch not in {"i386"} | MIPS_O32:
                raise ValueError(f"jump table {name} has an unexpected relocation addend in its data")
            expected[symbol.section, position] = relocations
    return ranges, expected


def overlaps(ranges, section, offset, duration=1):
    return any(first < offset + duration and last > offset for first, last in ranges.get(section, ()))


def render_data(file, arch, selected, external_data, functions, jump_tables=None, aliases=None, tls_names=(), tls_slots=None):
    elf = Elf(file, arch)
    pointer_width = 4 if elf.elf32 else 8
    pointer_relocation = 3 if arch == "sparc" else 2 if arch in ARM32 | MIPS_O32 else 1 if elf.elf32 else ABS64[arch]
    section_names = {i: section.name for i, section in enumerate(elf.sections) if section.name in selected}
    tables = {i: list(elf.symbols(i)) for i, section in enumerate(elf.sections) if section.type == 2}
    backing_prefix = "asmx.data."
    if arch in SPARC_ABIS:
        used = {symbol.name for table in tables.values() for symbol in table} | external_data | functions
        while any(f"{backing_prefix}{index}" in used for index in section_names):
            backing_prefix = "_" + backing_prefix
    aliases = aliases or {}
    tls_slots = tls_slots or {}
    verifier_symbols = set(aliases.values())
    ranges, table_relocations = jump_table_entries(elf, section_names, tables, jump_tables or {}, arch, aliases)
    globals_ = {}
    commons = {}
    entries = {}
    for table in tables.values():
        for sym in table:
            if sym.name in functions and 0 < sym.section < len(elf.sections) and elf.sections[sym.section].flags & 4:
                entries[sym.section, sym.offset] = sym.name
            if arch in MIPS_O32 | SPARC_ABIS and sym.section == SHN_COMMON:
                alignment = sym.offset
                if (sym.binding != 1 or sym.type not in {1, 5} or sym.visibility not in (0, 2)
                        or not alignment or alignment & (alignment - 1)):
                    raise ValueError(f"unsupported common data symbol {sym.name}")
                if arch not in SPARC_ABIS and sym.name.startswith("asmx.data."):
                    raise ValueError(f"reserved native data symbol {sym.name}")
                if sym.name in commons or sym.name in globals_ or sym.name in external_data | functions:
                    raise ValueError(f"duplicate data symbol {sym.name}")
                commons[sym.name] = sym
                continue
            if sym.section not in section_names or not sym.name:
                continue
            if sym.binding == 0 and sym.type in {0, STT_TLS}:
                mapping = r"\$[adt](?:\..+)?" if arch in ARM32 else r"\$[dx](?:\..+)?"
                if arch in ARM32 | {"aarch64", "riscv32", "riscv64"} and re.fullmatch(mapping, sym.name):
                    continue
            if sym.name in (jump_tables or {}) or sym.name in verifier_symbols:
                continue
            if overlaps(ranges, sym.section, sym.offset, max(1, sym.size)):
                raise ValueError(f"data symbol {sym.name} overlaps a translated jump table")
            if arch not in SPARC_ABIS and sym.name.startswith("asmx.data."):
                raise ValueError(f"reserved native data symbol {sym.name}")
            if sym.name in globals_ or sym.name in commons or sym.name in (external_data | functions):
                raise ValueError(f"duplicate data symbol {sym.name}")
            expected_types = (STT_TLS,) if sym.name in tls_names else (0, 1)
            if sym.type not in expected_types or sym.binding not in (0, 1, 2) or sym.visibility not in (0, 2):
                raise ValueError(f"unsupported data linkage for {sym.name}")
            globals_[sym.name] = sym

    names = globals_.keys() | commons.keys() | external_data
    relocs = {i: {} for i in section_names}
    for i, section in enumerate(elf.sections):
        if section.info not in section_names or section.type not in (4, 9):
            continue
        if section.link not in tables:
            raise ValueError(f"unsupported relocation format in {elf.sections[section.info].name}")
        if elf.elf32:
            if section.type == 9:
                decoded = elf.rel32(i)
            else:
                decoded = ((offset, info >> 8, info & 0xff, addend) for offset, info, addend in elf.relocations(i))
        elif arch == "mips64el":
            # N64 stores a 32-bit symbol followed by four individual bytes.
            decoded = ((offset, info & 0xffffffff, int.from_bytes((info >> 32).to_bytes(4, "little"), "big"), addend)
                       for offset, info, addend in elf.relocations(i))
        else:
            decoded = ((offset, info >> 32, info & 0xffffffff, addend) for offset, info, addend in elf.relocations(i))
        for offset, symbol_index, kind, addend in decoded:
            if symbol_index >= len(tables[section.link]):
                raise ValueError("invalid source relocation symbol index")
            sym = tables[section.link][symbol_index]
            if tls_slots.get((section.info, offset)) == kind:
                continue
            if overlaps(ranges, section.info, offset):
                actual = kind, sym.section, sym.offset + addend
                slot = table_relocations.get((section.info, offset), [])
                if actual not in slot:
                    raise ValueError(f"unexpected jump table relocation at byte {offset}")
                slot.remove(actual)
                continue
            if kind != pointer_relocation or offset in relocs[section.info]:
                raise ValueError(f"unsupported pointer relocation in {elf.sections[section.info].name} at byte {offset}")
            if overlaps(ranges, sym.section, sym.offset + addend):
                raise ValueError("data relocation exposes the storage of a translated jump table")
            if any(sym.section == owner and start <= sym.offset + addend < start + 8 for owner, start in tls_slots):
                raise ValueError("data relocation exposes a symbolic TLS pool slot")
            if sym.type == STT_TLS or (sym.section in section_names and elf.sections[sym.section].flags & SHF_TLS):
                raise ValueError("absolute pointer initializer cannot target thread-local data")
            if sym.name in functions and addend:
                raise ValueError("data relocation cannot point inside a translated function")
            if sym.name in names or sym.name in functions:
                base = llvm_name(sym.name)
            elif sym.type == 3 and sym.section in section_names:
                base = llvm_name(f"{backing_prefix}{sym.section}")
            elif sym.type == 3 and elf.sections[sym.section].flags & 4:
                entry = entries.get((sym.section, addend))
                if not entry:
                    raise ValueError("data relocation cannot point inside a translated function")
                base, addend = llvm_name(entry), 0
            else:
                raise ValueError(f"data relocation target {sym.name or '(section)'} has no supported definition")
            relocs[section.info][offset] = pointer(base, addend)

    if any(table_relocations.values()):
        raise ValueError("missing source jump table relocation")
    lines = [f"{llvm_name(name)} = external {'thread_local ' if name in tls_names else ''}global i8"
             for name in sorted(external_data)]
    for name, sym in commons.items():
        visibility = "hidden " if sym.visibility == 2 else ""
        lines.append(f"{llvm_name(name)} = common {visibility}global [{sym.size} x i8] zeroinitializer, align {sym.offset}")
    for index, name in section_names.items():
        section = elf.sections[index]
        tls = bool(section.flags & SHF_TLS)
        if (section.type not in (1, 8) or section.flags & 4 or not (section.flags & 2)
                or (tls and arch not in ARM32 | {"i386", "x86_64", "aarch64", "riscv32", "riscv64", "loongarch64", "s390x",
                                         "powerpc64", "powerpc64le", "mips64", "mips64el"} | MIPS_O32 | SPARC_ABIS)):
            raise ValueError(f"unsupported native data section {name}")
        if section.type == 8:
            if relocs[index]:
                raise ValueError(f"zero-fill data section {name} contains relocations")
            fields = [(f"[{section.size} x i8]", "zeroinitializer")]
        else:
            data = elf.section_data(index)
            if index in ranges:
                neutral = bytearray(data)
                for first, last in ranges[index]:
                    neutral[first:last] = bytes(last - first)
                data = bytes(neutral)
            fields = []
            start = 0
            for offset, value in sorted(relocs[index].items()):
                if offset < start or offset + pointer_width > len(data):
                    raise ValueError(f"overlapping or out-of-range pointer relocation in {name}")
                fields.extend(chunk(data[start:offset]))
                fields.append(("i32", f"ptrtoint (ptr {value} to i32)") if elf.elf32 else ("ptr", value))
                start = offset + pointer_width
            fields.extend(chunk(data[start:]))
            if not fields:
                fields = [("[0 x i8]", "zeroinitializer")]
        if len(fields) == 1:
            datatype, initializer = fields[0]
        else:
            datatype = "<{ " + ", ".join(kind for kind, _ in fields) + " }>"
            initializer = "<{ " + ", ".join(f"{kind} {value}" for kind, value in fields) + " }>"
        mode = "global" if section.flags & 1 and not name.startswith(".data.rel.ro") else "constant"
        storage = "thread_local " if tls else ""
        lines.append(f"{llvm_name(f'{backing_prefix}{index}')} = private {storage}{mode} {datatype} {initializer}, align {section.alignment or 1}")
    for name, sym in globals_.items():
        section = elf.sections[sym.section]
        if sym.offset + sym.size > section.size:
            raise ValueError(f"data symbol {name} extends outside its section")
        linkage = {0: "internal ", 1: "", 2: "weak "}[sym.binding]
        if sym.binding == 0 and name.startswith(".L"):
            # LLVM adds its private prefix so source labels cannot shadow backend
            # temporaries such as its own .LCPI constant-pool entries.
            linkage = "private "
        visibility = "hidden " if sym.visibility == 2 and sym.binding else ""
        dest = pointer(llvm_name(f"{backing_prefix}{sym.section}"), sym.offset)
        tls = "thread_local " if name in tls_names else ""
        if bool(tls) != bool(section.flags & SHF_TLS):
            raise ValueError(f"thread-local symbol {name} has incompatible source section")
        lines.append(f"{llvm_name(name)} = {linkage}{visibility}{tls}alias [{sym.size} x i8], ptr {dest}")
    if arch in {"powerpc64", "powerpc64le"}:
        names.update(f"asmx.data.{index}" for index in section_names)
    return lines, names, any(relocs.values())
