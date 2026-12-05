"""Recover guarded MIPS switch dispatches while retaining their delay instruction."""

from dataclasses import dataclass
import re

from asmx_jump import LOCAL, table_candidates
from asmx_mips import INTEGER, MEMORY, RELOC, delay_slots, literal, operand, register
from asmx_types import MIPS_O32

PAGE = re.compile(rf"%got_page\(({LOCAL})\)\((\$\w+)\)")
O32_PAGE = re.compile(rf"%got\(({LOCAL})\)\((\$\w+)\)")


@dataclass(frozen=True)
class MipsDispatch:
    index: str
    scaled: str
    clobbers: tuple[str, ...]
    labels: tuple[str, ...]
    delay: tuple[int, str, list[str]]
    gp: str | None


def add(row, left, right, opcode="daddu"):
    _, op, args = row
    if op == opcode and len(args) == 3 and {operand(arg) for arg in args[1:]} == {left, right}:
        return operand(args[0])
    return None


def load(row, address, relocation, opcode="ld"):
    _, op, args = row
    if op != opcode or len(args) != 2:
        return None
    match = re.fullmatch(re.escape(relocation) + r"\((\$\w+)\)", args[1])
    return operand(args[0]) if match and operand(match[1]) == address else None


def guarded_limit(rows, start, selector, o32, slot_lines):
    # Clang can shrink-wrap the call frame and finish GOT setup on the in-bounds edge.
    load_op, store_op = ("lw", "sw") if o32 else ("ld", "sd")
    writes_register = {"addiu", "addu", "move", load_op} if o32 else {"daddiu", "move", load_op}
    intervening = {"nop", store_op} | writes_register
    cursor = start - 1
    while cursor >= 0 and rows[cursor][1] in intervening:
        cursor -= 1
    if cursor < 0:
        return None
    limit_line, branch, args = rows[cursor]
    after = rows[cursor + 1:start]
    writes = [(op, args) for _, op, args in after if op in writes_register
              and args and register(args[0]) == selector]
    if (o32 and branch == "andi" and len(args) == 3 and limit_line not in slot_lines
            and selector and operand(args[0]) == selector and not writes and re.fullmatch(INTEGER, args[2])):
        mask = literal(args[2])
        return mask + 1 if 0 <= mask <= 65535 else None
    if cursor < 1 or not after:
        return None
    if branch == "beqz" and len(args) == 2:
        condition, label = args
    elif branch == "beq" and len(args) == 3 and sum(register(arg) == "zero" for arg in args[:2]) == 1:
        condition = next(arg for arg in args[:2] if register(arg) != "zero")
        label = args[2]
    else:
        return None
    compare_line, comparison, inputs = rows[cursor - 1]
    if (compare_line in slot_lines or not re.fullmatch(LOCAL, label) or comparison != "sltiu" or len(inputs) != 3
            or operand(inputs[0]) != operand(condition) or not operand(condition)
            or not re.fullmatch(INTEGER, inputs[2])):
        return None
    checked = operand(inputs[1])
    if writes:
        if cursor < 2 or len(writes) != 1 or writes[0][0] != load_op or len(writes[0][1]) != 2:
            return None
        slot = writes[0][1][1]
        address = MEMORY.fullmatch(slot)
        save_line, save, operands = rows[cursor - 2]
        if (save_line in slot_lines or not address or not re.fullmatch(INTEGER, address[1] or "0")
                or register(address[2]) not in {"sp", "r30"} or save != store_op or len(operands) != 2
                or operand(operands[0]) != checked or operands[1] != slot):
            return None
        if any(op != "nop" and (op != load_op or len(args) != 2 or register(args[0]) == register(address[2]))
               for _, op, args in after):
            return None
    elif checked != selector or operand(condition) == selector:
        return None
    count = literal(inputs[2])
    return count if 0 < count <= 32767 else None


def pic_dispatch(rows, start, tables, scaled, selector, shift_first, o32):
    if start + 5 >= len(rows):
        return None
    load_op, add_op = ("lw", "addu") if o32 else ("ld", "daddu")
    _, op, args = rows[start + int(shift_first)]
    if op != load_op or len(args) != 2 or not (page := (O32_PAGE if o32 else PAGE).fullmatch(args[1])):
        return None
    table = tables.get(page[1])
    if not table or not table.gp_relative:
        return None
    base, gp = operand(args[0]), operand(page[2])
    if not base or not gp or base == scaled or gp in {base, scaled} or not shift_first and base == selector:
        return None
    address = add(rows[start + 2], scaled, base, add_op)
    low = "lo" if o32 else "got_ofst"
    delta = address and load(rows[start + 3], address, f"%{low}({table.name})", load_op)
    target = delta and add(rows[start + 4], gp, delta, add_op)
    if not target or gp in {address, delta}:
        return None
    return table, (base, address, delta, target), target, gp, start + 5


def absolute_dispatch(rows, start, tables, scaled, selector, shift_first):
    if start + 8 >= len(rows):
        return None
    _, op, args = rows[start + int(shift_first)]
    reloc = RELOC.fullmatch(args[1]) if op == "lui" and len(args) == 2 else None
    table = tables.get(reloc[2]) if reloc and reloc[1] == "highest" else None
    if not table or table.gp_relative or table.base is not None:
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


def o32_absolute_dispatch(rows, start, tables, scaled, selector, shift_first):
    if start + 4 >= len(rows):
        return None
    _, op, args = rows[start + int(shift_first)]
    reloc = RELOC.fullmatch(args[1]) if op == "lui" and len(args) == 2 else None
    table = tables.get(reloc[2]) if reloc and reloc[1] == "hi" else None
    if not table or table.gp_relative or table.base is not None:
        return None
    base = operand(args[0])
    if not base or base == scaled or not shift_first and base == selector:
        return None
    address = add(rows[start + 2], scaled, base, "addu")
    target = address and load(rows[start + 3], address, f"%lo({table.name})", "lw")
    if target:
        return table, (base, address, target), target, None, start + 4
    return None


def lift_mips_jump_tables(code, data_lines, arch, split, pic=False):
    tables = table_candidates(data_lines, arch)
    if not tables:
        return code, {}, {}
    o32 = arch in MIPS_O32
    shift_op, load_op, scale = ("sll", "lw", "2") if o32 else ("dsll", "ld", "3")
    absolute = o32_absolute_dispatch if o32 else absolute_dispatch
    lines = code.splitlines()
    slots, _ = delay_slots(code, split, o32 and pic)
    slot_lines = {slot[0] for slot in slots.values()}
    rows = [(i, *split(line)) for i, line in enumerate(lines, 1) if line]
    dispatches, selected = {}, {}
    skip_until = -1
    for start, (line, op, args) in enumerate(rows):
        if start <= skip_until:
            continue
        shift_first = op == shift_op
        if not shift_first and (op not in {"lui", load_op} or start + 1 == len(rows)):
            continue
        _, shift, shift_args = rows[start + int(not shift_first)]
        if shift != shift_op or len(shift_args) != 3 or shift_args[2] != scale:
            continue
        scaled, selector = map(operand, shift_args[:2])
        prefix = start + int(shift_first)
        if prefix < len(rows) and rows[prefix][1] == load_op:
            decoded = pic_dispatch(rows, start, tables, scaled, selector, shift_first, o32)
        else:
            decoded = absolute(rows, start, tables, scaled, selector, shift_first)
        if not decoded:
            continue
        table, clobbers, target, gp, end = decoded
        jump_line, jump, jump_args = rows[end]
        if jump != "jr" or len(jump_args) != 1 or operand(jump_args[0]) != target:
            continue
        count = guarded_limit(rows, start, selector, o32, slot_lines)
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
