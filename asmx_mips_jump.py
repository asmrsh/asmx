"""Recover guarded N64 switch dispatches while retaining their delay instruction."""

from dataclasses import dataclass
import re

from asmx_jump import LOCAL, table_candidates
from asmx_mips import INTEGER, MEMORY, RELOC, delay_slots, literal, operand, register

PAGE = re.compile(rf"%got_page\(({LOCAL})\)\((\$\w+)\)")


@dataclass(frozen=True)
class MipsDispatch:
    index: str
    scaled: str
    clobbers: tuple[str, ...]
    labels: tuple[str, ...]
    delay: tuple[int, str, list[str]]
    gp: str | None


def add(row, left, right):
    _, op, args = row
    if op == "daddu" and len(args) == 3 and {operand(arg) for arg in args[1:]} == {left, right}:
        return operand(args[0])
    return None


def load(row, address, relocation):
    _, op, args = row
    if op != "ld" or len(args) != 2:
        return None
    match = re.fullmatch(re.escape(relocation) + r"\((\$\w+)\)", args[1])
    return operand(args[0]) if match and operand(match[1]) == address else None


def guarded_limit(rows, start, selector):
    # Clang can shrink-wrap the call frame and finish GOT setup on the in-bounds edge.
    intervening = {"nop", "sd", "daddiu", "move", "ld"}
    cursor = start - 1
    while cursor >= 0 and rows[cursor][1] in intervening:
        cursor -= 1
    if cursor < 1 or cursor + 1 >= start:
        return None
    _, branch, args = rows[cursor]
    if branch == "beqz" and len(args) == 2:
        condition, label = args
    elif branch == "beq" and len(args) == 3 and sum(register(arg) == "zero" for arg in args[:2]) == 1:
        condition = next(arg for arg in args[:2] if register(arg) != "zero")
        label = args[2]
    else:
        return None
    _, comparison, inputs = rows[cursor - 1]
    if (not re.fullmatch(LOCAL, label) or comparison != "sltiu" or len(inputs) != 3
            or operand(inputs[0]) != operand(condition) or not operand(condition)
            or not re.fullmatch(INTEGER, inputs[2])):
        return None
    checked = operand(inputs[1])
    after = rows[cursor + 1:start]
    writes = [(op, args) for _, op, args in after if op in {"ld", "daddiu", "move"}
              and args and register(args[0]) == selector]
    if writes:
        if cursor < 2 or len(writes) != 1 or writes[0][0] != "ld" or len(writes[0][1]) != 2:
            return None
        slot = writes[0][1][1]
        address = MEMORY.fullmatch(slot)
        _, save, operands = rows[cursor - 2]
        if (not address or not re.fullmatch(INTEGER, address[1] or "0")
                or register(address[2]) not in {"sp", "r30"} or save != "sd" or len(operands) != 2
                or operand(operands[0]) != checked or operands[1] != slot):
            return None
        if any(op != "nop" and (op != "ld" or len(args) != 2 or register(args[0]) == register(address[2]))
               for _, op, args in after):
            return None
    elif checked != selector or operand(condition) == selector:
        return None
    count = literal(inputs[2])
    return count if 0 < count <= 32767 else None


def pic_dispatch(rows, start, tables, scaled):
    if start + 5 >= len(rows):
        return None
    _, op, args = rows[start + 1]
    if op != "ld" or len(args) != 2 or not (page := PAGE.fullmatch(args[1])):
        return None
    table = tables.get(page[1])
    if not table or not table.gp_relative:
        return None
    base, gp = operand(args[0]), operand(page[2])
    if not base or not gp or base == scaled or gp in {base, scaled}:
        return None
    address = add(rows[start + 2], scaled, base)
    delta = address and load(rows[start + 3], address, f"%got_ofst({table.name})")
    target = delta and add(rows[start + 4], gp, delta)
    if not target or gp in {address, delta}:
        return None
    return table, (base, address, delta, target), target, gp, start + 5


def absolute_dispatch(rows, start, tables, scaled, selector, shift_first):
    if start + 8 >= len(rows):
        return None
    _, op, args = rows[start + int(shift_first)]
    reloc = RELOC.fullmatch(args[1]) if op == "lui" and len(args) == 2 else None
    table = tables.get(reloc[2]) if reloc and reloc[1] == "highest" else None
    if not table or table.gp_relative:
        return None
    register = args[0]
    base = operand(register)
    if not base or base == scaled or not shift_first and base == selector:
        return None
    name = table.name
    expected = (("daddiu", [register, register, f"%higher({name})"]),
                ("dsll", [register, register, "16"]),
                ("daddiu", [register, register, f"%hi({name})"]),
                ("dsll", [register, register, "16"]))
    if tuple(row[1:] for row in rows[start + 2:start + 6]) != expected:
        return None
    address = add(rows[start + 6], scaled, base)
    target = address and load(rows[start + 7], address, f"%lo({name})")
    if not target:
        return None
    return table, (base, address, target), target, None, start + 8


def lift_mips_jump_tables(code, data_lines, arch, split):
    tables = table_candidates(data_lines, arch)
    if not tables:
        return code, {}, {}
    lines = code.splitlines()
    slots = delay_slots(code, split)
    slot_lines = {slot[0] for slot in slots.values()}
    rows = [(i, *split(line)) for i, line in enumerate(lines, 1) if line]
    dispatches, selected = {}, {}
    skip_until = -1
    for start, (line, op, args) in enumerate(rows):
        if start <= skip_until:
            continue
        shift_first = op == "dsll"
        if not shift_first and (op != "lui" or start + 1 == len(rows)):
            continue
        _, shift, shift_args = rows[start + int(not shift_first)]
        if shift != "dsll" or len(shift_args) != 3 or shift_args[2] != "3":
            continue
        scaled, selector = map(operand, shift_args[:2])
        if shift_first and start + 1 < len(rows) and rows[start + 1][1] == "ld":
            decoded = pic_dispatch(rows, start, tables, scaled)
        else:
            decoded = absolute_dispatch(rows, start, tables, scaled, selector, shift_first)
        if not decoded:
            continue
        table, clobbers, target, gp, end = decoded
        jump_line, jump, jump_args = rows[end]
        if jump != "jr" or len(jump_args) != 1 or operand(jump_args[0]) != target:
            continue
        count = guarded_limit(rows, start, selector)
        if not count or count > len(table.labels):
            raise ValueError(f"line {line}: jump table {table.name} requires a matching unsigned bounds check")
        if not selector or not scaled or any(row[0] in slot_lines for row in rows[start:end]):
            raise ValueError(f"line {line}: invalid MIPS jump table register or delay slot")
        delay = slots[jump_line]
        dispatches[line] = MipsDispatch(selector, scaled, clobbers, table.labels[:count], delay, gp)
        selected[table.name] = table
        for skipped, _, _ in rows[start + 1:end + 1]:
            lines[skipped - 1] = ""
        lines[delay[0] - 1] = ""
        lines[line - 1] = "#asmx-switch"
        skip_until = end + 1
    return "\n".join(lines), dispatches, selected
