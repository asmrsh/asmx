"""Recover guarded switch edges from native dispatch code and static tables."""

from dataclasses import dataclass
import re

LOCAL = r"\.[A-Za-z_][A-Za-z_0-9.]*"
NUMBER = r"(?:0[xX][0-9a-fA-F]+|[0-9]+)"
I386_REGISTER = r"%e(?:ax|bx|cx|dx|si|di|bp)"
I386_SLOT = rf"(?:[+-]?{NUMBER})?\(%e(?:sp|bp)\)"


@dataclass(frozen=True)
class JumpTable:
    name: str
    base: str | None
    width: int
    scale: int
    labels: tuple[str, ...]
    gp_relative: bool = False


@dataclass(frozen=True)
class Dispatch:
    index: str
    clobbers: tuple[str, ...]
    labels: tuple[str, ...]
    scaled: str | None = None
    basis: str | None = None
    moves: tuple[tuple[int, str, list[str]], ...] = ()


def table_candidates(data_lines, arch):
    widths = {
        "x86_64": {".long": 4, ".quad": 8},
        "i386": {".long": 4},
        "aarch64": {".byte": 1, ".hword": 2, ".short": 2, ".word": 4, ".long": 4},
        **dict.fromkeys(("riscv32", "riscv64"), {".word": 4, ".long": 4}),
        **dict.fromkeys(("mips64", "mips64el"), {".8byte": 8, ".dword": 8, ".quad": 8, ".gpdword": 8}),
    }[arch]
    tables = {}
    name = None
    previous = 0
    entries = []
    for line, text in [*data_lines, (0, "")]:
        label = re.fullmatch(rf"({LOCAL}):", text)
        op, *tail = text.split(None, 1) or [""]
        if not text and line and previous + 1 == line:
            previous = line
            continue
        if previous + 1 != line or label or not op or op not in widths:
            if name and entries:
                widths_used = {entry[1:] for entry in entries}
                if len(widths_used) == 1:
                    base, width, scale, gp_relative = widths_used.pop()
                    tables[name] = JumpTable(name, base, width, scale, tuple(target for target, *_ in entries), gp_relative)
            name = label[1] if label else None
            entries = []
        if name and op in widths and tail:
            for value in tail[0].split(","):
                expression = "".join(value.split())
                relative = re.fullmatch(rf"({LOCAL})-({LOCAL})", expression)
                compact = re.fullmatch(rf"\(({LOCAL})-({LOCAL})\)>>2", expression)
                width = widths[op]
                if width == 4 and relative:
                    entries.append((*relative.groups(), width, 1, False))
                elif arch == "aarch64" and width in (1, 2) and compact:
                    entries.append((*compact.groups(), width, 4, False))
                elif arch in {"x86_64", "mips64", "mips64el"} and width == 8 and re.fullmatch(LOCAL, expression):
                    entries.append((expression, None, width, 1, op == ".gpdword"))
                elif arch == "i386" and (target := re.fullmatch(rf"({LOCAL})(@GOTOFF)?", expression)):
                    entries.append((target[1], None, 4, 1, bool(target[2])))
                else:
                    name = None
                    entries = []
                    break
        previous = line
    return tables


def guarded_x86(rows, start, index, reg64, reg32):
    if start < 2:
        return None
    _, cmp_op, operands = rows[start - 2]
    _, branch, destination = rows[start - 1]
    if (cmp_op not in {"cmpq", "cmpl"} or branch not in {"ja", "jnbe"} or len(operands) != 2
            or not re.fullmatch(rf"\${NUMBER}", operands[0])
            or len(destination) != 1 or not re.fullmatch(LOCAL, destination[0])):
        return None
    count, operand = operands
    if cmp_op == "cmpq" and reg64(operand) == index:
        return int(count[1:], 16 if "x" in count.lower() else 10)
    if cmp_op == "cmpl" and start >= 3 and reg32(operand) == index:
        _, prior, args = rows[start - 3]
        writes_low = {"movl", "addl", "subl", "andl", "orl", "xorl", "imull", "leal",
                      "movzbl", "movzwl", "shll", "shrl", "sarl"}
        if prior in writes_low and args and args[-1] == operand:
            return int(count[1:], 16 if "x" in count.lower() else 10)
    return None


def x86_dispatch(rows, start, tables, reg64, reg32):
    _, op, args = rows[start]
    if op in {"jmp", "jmpq"} and len(args) == 1:
        match = re.fullmatch(rf"\*({LOCAL})\(\s*,\s*(%[a-z0-9]+)\s*,\s*8\s*\)", args[0])
        if not match or match[1] not in tables:
            return None
        table, index = tables[match[1]], reg64(match[2])
        if table.width == 8 and table.base is None:
            return table, index, (), start, guarded_x86(rows, start, index, reg64, reg32), None
    if op != "leaq" or len(args) != 2 or not args[0].endswith("(%rip)"):
        return None
    table = tables.get(args[0].removesuffix("(%rip)"))
    if not table or table.base != table.name or table.width != 4 or start + 3 >= len(rows):
        return None
    _, load, load_args = rows[start + 1]
    _, add, add_args = rows[start + 2]
    _, jump, jump_args = rows[start + 3]
    base = args[1]
    if load != "movslq" or len(load_args) != 2:
        return None
    address, offset = load_args
    match = re.fullmatch(r"\((%[a-z0-9]+)\s*,\s*(%[a-z0-9]+)\s*,\s*4\s*\)", address)
    if (not match or match[1] != base or match[2] == base or offset == base
            or add != "addq" or len(add_args) != 2 or set(add_args) != {base, offset}
            or jump not in {"jmp", "jmpq"} or jump_args != ["*" + add_args[1]]):
        return None
    index = reg64(match[2])
    return table, index, (reg64(base), reg64(offset)), start + 3, guarded_x86(rows, start, index, reg64, reg32), None


def guarded_i386(rows, start, index):
    """Find a fallthrough bounds check for the register or its saved copy."""
    cursor = start - 1
    while cursor >= 0:
        _, op, operands = rows[cursor]
        if (op != "movl" or len(operands) != 2 or not re.fullmatch(I386_REGISTER, operands[1])
                or operands[1] == "%ebp" or not re.fullmatch(rf"(?:{I386_REGISTER}|{I386_SLOT})", operands[0])):
            break
        if operands[1] == index:
            index = operands[0]
        cursor -= 1
    if cursor < 1:
        return None
    _, branch, target = rows[cursor]
    _, compare, operands = rows[cursor - 1]
    strict = {"ja", "jnbe"}
    if (branch not in strict | {"jae", "jnb", "jnc"} or len(target) != 1 or not re.fullmatch(LOCAL, target[0])
            or compare not in {"cmpl", "subl"} or len(operands) != 2 or not re.fullmatch(rf"\${NUMBER}", operands[0])):
        return None
    if compare == "subl" or index != operands[1]:
        # Clang -O0 stores the original index before subtracting into the checked register.
        if (cursor < 2 or not re.fullmatch(I386_SLOT, index) or not re.fullmatch(I386_REGISTER, operands[1])
                or (operands[1] == "%ebp" and index.endswith("(%ebp)"))
                or rows[cursor - 2][1:] != ("movl", [operands[1], index])):
            return None
    bound = int(operands[0][1:], 16 if "x" in operands[0].lower() else 10)
    return bound if branch in strict else bound - 1


def i386_dispatch(rows, start, tables, register):
    _, op, args = rows[start]
    address = rf"({LOCAL})(?:@GOTOFF\(({I386_REGISTER})|\()\s*,\s*({I386_REGISTER})\s*,\s*4\s*\)"
    if op in {"jmp", "jmpl"} and len(args) == 1:
        match = re.fullmatch(rf"\*{address}", args[0])
        table = tables.get(match[1]) if match else None
        if table and not match[2] and not table.gp_relative and table.base is None:
            return table, register(match[3]), (), start, guarded_i386(rows, start, match[3]), None
    if op != "movl" or len(args) != 2 or not re.fullmatch(I386_REGISTER, args[1]):
        return None
    match = re.fullmatch(address, args[0])
    table = tables.get(match[1]) if match else None
    if not table or bool(match[2]) != table.gp_relative or table.base is not None:
        return None
    base, index = match[2], match[3]
    offset = args[1]
    if base in {index, offset}:
        return None
    moves = []
    cursor = start + 1
    jump_reg = offset
    clobbers = [offset]
    needs_add = bool(base)
    reserved = {offset, base, "%ebp"}
    while cursor < len(rows):
        _, following, operands = rows[cursor]
        if needs_add and following == "addl" and len(operands) == 2 and set(operands) == {base, offset}:
            jump_reg = operands[1]
            clobbers.append(jump_reg)
            needs_add = False
        elif not needs_add and following in {"jmp", "jmpl"} and operands == ["*" + jump_reg]:
            return (table, register(index), tuple(map(register, dict.fromkeys(clobbers))), cursor,
                    guarded_i386(rows, start, index), None, register(base) if base else None, tuple(moves))
        elif (following == "movl" and len(operands) == 2
              and any(re.fullmatch(I386_SLOT, operand) for operand in operands)
              and any(re.fullmatch(I386_REGISTER, operand) and operand not in reserved for operand in operands)
              and ("%ebp" not in {base, offset} or not any(operand.endswith("(%ebp)") for operand in operands))):
            moves.append(rows[cursor])
        else:
            break
        cursor += 1
    return None


def guarded_arm(rows, start, index, register):
    if start < 2:
        return None
    # Some dispatchers explicitly zero-extend a 32-bit selector after the check.
    _, op, args = rows[start - 1]
    copied = op == "mov" and len(args) == 2 and all(arg.startswith("w") for arg in args) and register(args[0]) == index
    if copied:
        start -= 1
    if start < 2:
        return None
    _, cmp, operands = rows[start - 2]
    _, branch, destination = rows[start - 1]
    if (cmp != "cmp" or branch != "b.hi" or len(operands) != 2
            or not re.fullmatch(rf"#{NUMBER}", operands[1])
            or len(destination) != 1 or not re.fullmatch(LOCAL, destination[0])):
        return None
    operand, count = operands
    if copied:
        if operand != args[1]:
            return None
    elif register(operand) != index:
        return None
    elif operand.startswith("w"):
        if start < 3:
            return None
        _, prior, prior_args = rows[start - 3]
        if prior not in {"mov", "sub", "add", "and", "eor", "orr", "lsl", "lsr"} or not prior_args or prior_args[0] != operand:
            return None
    elif not operand.startswith("x"):
        return None
    return int(count[1:], 16 if "x" in count.lower() else 10)


def arm_dispatch(rows, start, tables, register):
    _, op, args = rows[start]
    if op != "adrp" or len(args) != 2 or args[1] not in tables:
        return None
    table = tables[args[1]]
    if not table.base or start + 5 >= len(rows):
        return None
    base = args[0]
    if rows[start + 1][1:] != ("add", [base, base, ":lo12:" + table.name]):
        return None
    cursor = start + 2
    # The uncompressed form computes the address of its inline PC anchor.
    if rows[cursor][1] == table.base + ":":
        cursor += 1
    if cursor + 3 >= len(rows):
        return None
    _, adr, code = rows[cursor]
    _, load, pair = rows[cursor + 1]
    _, add, arithmetic = rows[cursor + 2]
    _, jump, target = rows[cursor + 3]
    if adr != "adr" or len(code) != 2 or code[1] != table.base or len(pair) != 2:
        return None
    codebase, offset = code[0], pair[0]
    expected_width = {("ldrb", 1, 4): None, ("ldrh", 2, 4): 1, ("ldrsw", 4, 1): 2}
    kind = load, table.width, table.scale
    if kind not in expected_width:
        return None
    address = re.fullmatch(r"\[(x[0-9]+)\s*,\s*(x[0-9]+)(?:\s*,\s*lsl\s+#([0-9]+))?\]", pair[1])
    if not address or address[1] != base or (int(address[3]) if address[3] else None) != expected_width[kind]:
        return None
    physical_offset = "x" + offset[1:]
    expected_add = [codebase, codebase, physical_offset] + (["lsl #2"] if table.scale == 4 else [])
    expected_prefix = "w" if table.scale == 4 else "x"
    if (not offset.startswith(expected_prefix) or not re.fullmatch(r"x[0-9]+", base)
            or not re.fullmatch(r"x[0-9]+", codebase) or not re.fullmatch(r"x[0-9]+", physical_offset)
            or base == codebase or physical_offset == codebase or address[2] in {base, codebase}
            or add != "add" or [" ".join(arg.split()) for arg in arithmetic] != expected_add
            or jump != "br" or target != [codebase]):
        return None
    index = register(address[2])
    clobbers = tuple(map(register, (base, codebase, physical_offset)))
    return table, index, clobbers, cursor + 3, guarded_arm(rows, start, index, register), None


def guarded_rv(rows, start, index, register):
    if start < 2:
        return None
    _, op, args = rows[start - 1]
    if op not in {"bltu", "bgtu"} or len(args) != 3 or not re.fullmatch(LOCAL, args[2]):
        return None
    limit, checked = args[:2] if op == "bltu" else reversed(args[:2])
    if register(checked) != index or register(limit) == index:
        return None
    cursor = start - 2
    while cursor >= 0:
        _, prior, inputs = rows[cursor]
        if (prior not in {"addi", "addiw", "andi", "mv", "sext.w", "slli", "srai", "srli"}
                or not inputs or register(inputs[0]) != index):
            break
        cursor -= 1
    if (cursor < 0 or prior != "li" or len(inputs) != 2 or register(inputs[0]) != register(limit)
            or not re.fullmatch(NUMBER, inputs[1])):
        return None
    return int(inputs[1], 16 if "x" in inputs[1].lower() else 10)


def rv_dispatch(rows, start, tables, register):
    _, anchor, _ = rows[start]
    if not re.fullmatch(rf"{LOCAL}:", anchor) or start + 7 >= len(rows):
        return None
    _, op, args = rows[start + 1]
    if op != "auipc" or len(args) != 2:
        return None
    match = re.fullmatch(rf"%pcrel_hi\(({LOCAL})\)", args[1])
    table = tables.get(match[1]) if match else None
    if not table or table.base != table.name or table.width != 4:
        return None
    base = args[0]
    first, second = rows[start + 2:start + 4]
    shift_row, low = (first, second) if first[1] == "slli" else (second, first)
    _, shift, shift_args = shift_row
    if (shift != "slli" or len(shift_args) != 3 or shift_args[2] != "2"
            or low[1:] != ("addi", [base, base, f"%pcrel_lo({anchor[:-1]})"])):
        return None
    scaled, selector = shift_args[:2]
    base_register = register(base)
    if base_register in {register(scaled), register(selector)}:
        return None
    _, add, address = rows[start + 4]
    _, load, load_args = rows[start + 5]
    _, add_delta, delta = rows[start + 6]
    _, jump, target = rows[start + 7]
    if (add != "add" or len(address) != 3 or set(address[1:]) != {scaled, base}
            or load != "lw" or len(load_args) != 2 or load_args[1] not in {f"0({address[0]})", f"({address[0]})"}
            or add_delta != "add" or len(delta) != 3 or set(delta[1:]) != {load_args[0], base}
            or base_register in {register(address[0]), register(load_args[0])}
            or jump != "jr" or target != [delta[0]]):
        return None
    index = register(selector)
    clobbers = tuple(map(register, (base, address[0], load_args[0], delta[0])))
    shift_register = register(scaled)
    surviving_scaled = shift_register if shift_register not in clobbers else None
    return table, index, clobbers, start + 7, guarded_rv(rows, start, index, register), surviving_scaled


def lift_jump_tables(code, data_lines, arch, split_instruction, register, reg32=None):
    tables = table_candidates(data_lines, arch)
    if not tables:
        return code, {}, {}
    lines = code.splitlines()
    rows = [(index, *split_instruction(line)) for index, line in enumerate(lines, 1)
            if line and not (arch == "i386" and line.startswith(".cfi_"))]
    dispatches = {}
    selected = {}
    decoder = {"x86_64": x86_dispatch, "i386": i386_dispatch, "aarch64": arm_dispatch, "riscv64": rv_dispatch, "riscv32": rv_dispatch}[arch]
    skip_until = -1
    for index in range(len(rows)):
        if index <= skip_until:
            continue
        decoded = (decoder(rows, index, tables, register, reg32) if arch == "x86_64"
                   else decoder(rows, index, tables, register))
        if not decoded:
            continue
        table, selector, clobbers, end, limit, scaled, *extensions = decoded
        line = rows[index][0]
        if limit is None or not 0 <= limit < len(table.labels):
            raise ValueError(f"line {line}: jump table {table.name} requires a matching unsigned bounds check")
        if selector in {"xzr", "reg0"} or any(reg in {"xzr", "reg0"} for reg in clobbers) or scaled == "reg0":
            raise ValueError(f"line {line}: jump table dispatch cannot use a zero register as scratch state")
        dispatches[line] = Dispatch(selector, clobbers, table.labels[:limit + 1], scaled, *extensions)
        selected[table.name] = table
        for row in rows[index + 1:end + 1]:
            lines[row[0] - 1] = ""
        # Keep this line nonempty so the lifter handles the synthetic terminator at its original location.
        lines[line - 1] = "#asmx-switch"
        skip_until = end
    return "\n".join(lines), dispatches, selected


def verifier_aliases(source, tables):
    """Force source local labels into the ELF symbol table without moving code."""
    names = set()
    for table in tables.values():
        names.update((table.name, *table.labels))
        if table.base:
            names.add(table.base)
    aliases = {}
    definitions = []
    counter = 0
    for name in sorted(names):
        alias = f"asmx_jump_verify_{counter}"
        while alias in source:
            counter += 1
            alias = f"asmx_jump_verify_{counter}"
        counter += 1
        aliases[name] = alias
        definitions.extend((f".local {alias}", f".set {alias}, {name}"))
    return "\n".join((source, *definitions, "")), aliases
