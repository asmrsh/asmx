"""Read data and absolute pointer relocations from assembled ELF64 inputs."""

from dataclasses import dataclass
import json
import re
import struct

DATA_SECTION = r"\.(?:s?rodata|s?data|s?bss)(?:\.[A-Za-z0-9_.]+)?"
ELF_HEADER = struct.Struct("<16sHHIQQQIHHHHHH")
SECTION_HEADER = struct.Struct("<IIQQQQIIQQ")
SYMBOL = struct.Struct("<IBBHQQ")
RELA = struct.Struct("<QQq")
ELF_MACHINE = {"x86_64": 62, "aarch64": 183, "riscv64": 243}
ABS64 = {"x86_64": 1, "aarch64": 257, "riscv64": 2}
SYMBOL_NAME = r"[A-Za-z_.$][A-Za-z_0-9.$]*"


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
    comment = "//" if arch == "aarch64" else "#"
    quoted = False
    position = 0
    while position < len(raw):
        if quoted and raw[position] == "\\":
            position += 2
            continue
        if raw[position] == '"':
            quoted = not quoted
        elif not quoted and raw.startswith(comment, position):
            return raw[:position].strip()
        position += 1
    return raw.strip()


def text_source(source, arch):
    """Keep instruction line numbers while leaving data directives to Clang."""
    code = []
    selected = set()
    data = None
    for index, raw in enumerate(source.splitlines(), 1):
        line = clean_line(raw, arch)
        switch = re.fullmatch(rf"(?:\.section\s+)?({DATA_SECTION})(?:\s*,\s*\"[a-zA-Z]*\"(?:\s*,\s*[@%]\w+(?:\s*,\s*\d+)?)?)?", line)
        if switch:
            data = switch[1]
            selected.add(data)
            code.append("")
        elif line == ".text" or re.fullmatch(r'\.section\s+"?\.note\.GNU-stack"?\s*,\s*""\s*,\s*[@%]progbits', line):
            data = None
            code.append(line)
        elif data is not None:
            if line and not (re.fullmatch(rf"{SYMBOL_NAME}:", line) or
                             re.fullmatch(r"\.(?:globl|global|local|hidden|weak|type|size|p2align|balign|align|"
                                          r"byte|value|short|hword|word|long|quad|xword|dword|"
                                          r"zero|space|skip|ascii|asciz|string|ident|addrsig|addrsig_sym)"
                                          r"(?:\s+(?:[^;\"\\]|\"(?:[^\"\\]|\\.)*\")*)?", line)):
                raise ValueError(f"line {index}: unsupported directive in data section {data}")
            code.append("")
        elif re.fullmatch(rf"\.type\s+{SYMBOL_NAME}\s*,\s*[@%]object", line):
            code.append("")
        else:
            code.append(line)
    return "\n".join(code), selected


class Elf:
    def __init__(self, data, arch):
        self.data = data
        if len(data) < ELF_HEADER.size:
            raise ValueError("missing assembled ELF64 header")
        ident, file_type, machine, _, _, _, shoff, _, _, _, _, shsize, shcount, shnames = ELF_HEADER.unpack_from(data)
        if (ident[:7] != b"\x7fELF\x02\x01\x01" or file_type != 1 or machine != ELF_MACHINE[arch]
                or shsize != SECTION_HEADER.size or not 0 < shnames < shcount):
            raise ValueError("expected a little-endian relocatable source ELF64 object")
        headers = list(SECTION_HEADER.iter_unpack(self.slice(shoff, shsize * shcount)))
        names = self.slice(headers[shnames][4], headers[shnames][5])
        self.sections = []
        for header in headers:
            name, kind, flags, _, offset, size, link, info, alignment, entry_size = header
            self.sections.append(Section(self.string(names, name), kind, flags, offset, size,
                                         link, info, alignment, entry_size))

    def slice(self, offset, size):
        if offset < 0 or size < 0 or offset + size > len(self.data):
            raise ValueError("invalid offsets in source ELF64 object")
        return self.data[offset:offset + size]

    def section_data(self, index):
        section = self.sections[index]
        return self.slice(section.offset, section.size)

    @staticmethod
    def string(table, offset):
        end = table.find(b"\0", offset)
        if end < 0:
            raise ValueError("invalid source ELF64 string table")
        return table[offset:end].decode()

    def symbols(self, index):
        section = self.sections[index]
        if section.type != 2 or section.entry_size != SYMBOL.size:
            raise ValueError("invalid source ELF64 symbol table")
        names = self.section_data(section.link)
        for name, info, visibility, sec, offset, size in SYMBOL.iter_unpack(self.section_data(index)):
            yield Symbol(self.string(names, name), info >> 4, info & 15, visibility & 3,
                         sec, offset, size)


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


def render_data(file, arch, selected, external_data, functions):
    elf = Elf(file, arch)
    section_names = {i: section.name for i, section in enumerate(elf.sections) if section.name in selected}
    tables = {i: list(elf.symbols(i)) for i, section in enumerate(elf.sections) if section.type == 2}
    globals_ = {}
    entries = {}
    for table in tables.values():
        for sym in table:
            if sym.name in functions and 0 < sym.section < len(elf.sections) and elf.sections[sym.section].flags & 4:
                entries[sym.section, sym.offset] = sym.name
            if sym.section not in section_names or not sym.name:
                continue
            if arch in {"aarch64", "riscv64"} and sym.binding == 0 and sym.type == 0:
                if sym.name.startswith(("$d", "$x")):
                    continue
            if sym.name.startswith("asmx.data."):
                raise ValueError(f"reserved native data symbol {sym.name}")
            if sym.name in globals_ or sym.name in (external_data | functions):
                raise ValueError(f"duplicate data symbol {sym.name}")
            if sym.type not in (0, 1) or sym.binding not in (0, 1, 2) or sym.visibility not in (0, 2):
                raise ValueError(f"unsupported data linkage for {sym.name}")
            globals_[sym.name] = sym

    relocs = {i: {} for i in section_names}
    for i, section in enumerate(elf.sections):
        if section.info not in section_names or section.type not in (4, 9):
            continue
        if section.type != 4 or section.link not in tables or section.entry_size != RELA.size:
            raise ValueError(f"unsupported relocation format in {elf.sections[section.info].name}")
        for offset, info, addend in RELA.iter_unpack(elf.section_data(i)):
            if info & 0xFFFFFFFF != ABS64[arch] or offset in relocs[section.info]:
                raise ValueError(f"unsupported pointer relocation in {elf.sections[section.info].name} at byte {offset}")
            sym = tables[section.link][info >> 32]
            if sym.name in functions and addend:
                raise ValueError("data relocation cannot point inside a translated function")
            if sym.name in globals_ or sym.name in external_data | functions:
                base = llvm_name(sym.name)
            elif sym.type == 3 and sym.section in section_names:
                base = f"@asmx.data.{sym.section}"
            elif sym.type == 3 and elf.sections[sym.section].flags & 4:
                entry = entries.get((sym.section, addend))
                if not entry:
                    raise ValueError("data relocation cannot point inside a translated function")
                base, addend = llvm_name(entry), 0
            else:
                raise ValueError(f"data relocation target {sym.name or '(section)'} has no supported definition")
            relocs[section.info][offset] = pointer(base, addend)

    lines = [f"{llvm_name(name)} = external global i8" for name in sorted(external_data)]
    for index, name in section_names.items():
        section = elf.sections[index]
        if section.type not in (1, 8) or section.flags & (4 | 0x400) or not (section.flags & 2):
            raise ValueError(f"unsupported native data section {name}")
        if section.type == 8:
            if relocs[index]:
                raise ValueError(f"zero-fill data section {name} contains relocations")
            fields = [(f"[{section.size} x i8]", "zeroinitializer")]
        else:
            data = elf.section_data(index)
            fields = []
            start = 0
            for offset, value in sorted(relocs[index].items()):
                if offset < start or offset + 8 > len(data):
                    raise ValueError(f"overlapping or out-of-range pointer relocation in {name}")
                fields.extend(chunk(data[start:offset]))
                fields.append(("ptr", value))
                start = offset + 8
            fields.extend(chunk(data[start:]))
            if not fields:
                fields = [("[0 x i8]", "zeroinitializer")]
        if len(fields) == 1:
            datatype, initializer = fields[0]
        else:
            datatype = "<{ " + ", ".join(kind for kind, _ in fields) + " }>"
            initializer = "<{ " + ", ".join(f"{kind} {value}" for kind, value in fields) + " }>"
        mode = "global" if section.flags & 1 and not name.startswith(".data.rel.ro") else "constant"
        lines.append(f"@asmx.data.{index} = private {mode} {datatype} {initializer}, align {section.alignment or 1}")
    for name, sym in globals_.items():
        section = elf.sections[sym.section]
        if sym.offset + sym.size > section.size:
            raise ValueError(f"data symbol {name} extends outside its section")
        linkage = {0: "internal ", 1: "", 2: "weak "}[sym.binding]
        visibility = "hidden " if sym.visibility == 2 and sym.binding else ""
        dest = pointer(f"@asmx.data.{sym.section}", sym.offset)
        lines.append(f"{llvm_name(name)} = {linkage}{visibility}alias [{sym.size} x i8], ptr {dest}")
    return lines, set(globals_) | external_data, any(relocs.values())
