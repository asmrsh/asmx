"""Recover SPARC V9 dynamic stack allocations and check scoped stack restores."""

from collections import deque
from dataclasses import replace
import re

from asmx_frame import CALLS, FRAME_ANCHOR, STACK_ADJUST, outgoing_stack_size, sparc_call_area, stack_access_size
from asmx_sparc_imm import OFFSET as REGISTER_OFFSET
from asmx_types import SPARC_STACK_ARGUMENTS, SPARC_WINDOW_BYTES


BIAS = 2047
OBJECT_OFFSET = BIAS + SPARC_WINDOW_BYTES
STACK_POINTERS = {"%sp", "%o6"}
REGISTER = re.compile(r"%(?:[goli][0-7]|fp|sp)")
ALLOCATE = "sparc_stack_allocate"
DIRECT_ALLOCATE = "sparc_stack_allocate_direct"
ENTRY_ALLOCATE = "sparc_stack_allocate_entry"
ENTRY_ADDRESS = "sparc_stack_entry_address"
ENTRY_SP_ADDRESS = "sparc_stack_entry_sp_address"
WINDOW_START = "sparc_window_start"
WINDOW_END = "sparc_window_end"
ENTRY_TOP = "$sparc_window_top"
ENTRY_SIZE = "$sparc_window_size"
DYNAMIC_SP = "$sparc_dynamic_sp"
SAVE = "sparc_stack_save"
RESTORE = "sparc_stack_restore"
INVALID = None


def integer(text):
    if re.fullmatch(r"[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)", text):
        return int(text, 16 if text.lstrip("+-").lower().startswith("0x") else 10)
    return None


def alignment_mask(token):
    value = integer(token)
    alignment = -value if value is not None else 0
    return alignment if 16 <= alignment <= 4096 and alignment & (alignment - 1) == 0 else None


def allocation_end(parsed, start, register, variant):
    """Recognize the straight-line instructions that publish the new biased SP."""
    addresses = {register: variant}
    alignment = 16
    for position in range(start + 1, len(parsed)):
        op, args = parsed[position]
        if op == "nop" and not args:
            continue
        if op not in {"add", "sub", "mov", "and", "or", "sllx"} or not args or not REGISTER.fullmatch(args[-1]):
            return None
        target = args[-1]
        tag = addresses.get(args[0])
        meaning = None
        if op == "mov" and len(args) == 2:
            meaning = tag
        elif op == "add" and len(args) == 3:
            delta = integer(args[1])
            if tag == "raw" and delta == OBJECT_OFFSET:
                meaning = "object"
            elif tag == "aligned" and delta == -OBJECT_OFFSET:
                meaning = "raw"
        elif op == "and" and len(args) == 3 and tag in {"object", "fixed"}:
            if aligned := alignment_mask(args[1]):
                alignment = max(alignment, aligned)
                meaning = "aligned"
        if target in STACK_POINTERS:
            if meaning == "raw":
                return position, alignment
            return None
        addresses.pop(target, None)
        if meaning:
            addresses[target] = meaning
    return None


def plan(rows, split, controls):
    """Rewrite Clang's runtime and over-aligned stack allocation idioms."""
    parsed = [split(text) for _, text in rows]
    rewritten = rows.copy()
    dynamic = False
    direct = False
    consumed = -1
    for i, (op, args) in enumerate(parsed):
        if i <= consumed or op not in {"sub", "add"} or len(args) != 3:
            continue
        if i and parsed[i - 1][0].split(",")[0] in controls:
            continue
        base, amount, target = args
        if op == "sub" and base in STACK_POINTERS and target in STACK_POINTERS and REGISTER.fullmatch(amount):
            direct = True
            rewritten[i] = rows[i][0], f"{DIRECT_ALLOCATE} {amount}"
            continue
        if not REGISTER.fullmatch(target) or target in STACK_POINTERS | {"%g0"}:
            continue
        from_stack = base in STACK_POINTERS
        if i and not from_stack:
            previous, inputs = parsed[i - 1]
            from_stack = (previous == "mov" and len(inputs) == 2 and inputs[0] in STACK_POINTERS
                          and inputs[1] == base and (i < 2 or parsed[i - 2][0].split(",")[0] not in controls))
        if not from_stack:
            continue
        if op == "sub" and REGISTER.fullmatch(amount):
            kind, bias = "raw", OBJECT_OFFSET
        elif op == "add" and (displacement := integer(amount)) is not None:
            size = OBJECT_OFFSET - displacement
            if not 16 <= size <= 4096 or size % 16:
                continue
            kind, bias, amount = "fixed", 0, str(size)
        else:
            continue
        if not (end := allocation_end(parsed, i, target, kind)):
            continue
        consumed, alignment = end
        if kind == "fixed" and alignment == 16:
            # An ordinary fixed frame address is handled by the regular frame lifter.
            continue
        dynamic = True
        rewritten[i] = rows[i][0], f"{ALLOCATE} {amount}, {target}, {bias}, {alignment}"
        rewritten[consumed] = rows[consumed][0], "nop"
    if direct and dynamic:
        raise ValueError("SPARC function mixes direct and staged dynamic stack allocations")
    return rewritten, direct or dynamic, direct


def direct_slots(code, runtime_window=False):
    """Separate dynamic objects from the reserved outgoing argument area."""
    outgoing = (outgoing_stack_size("sparcv9", call) + sparc_call_area(call) for call in code if call.op in CALLS)
    minimum = SPARC_WINDOW_BYTES if runtime_window else SPARC_STACK_ARGUMENTS
    reserved = (max(minimum, max(outgoing, default=0)) + 15) & -16
    result = []
    for index, inst in enumerate(code):
        op, args = inst.op, inst.operands
        if op in {DIRECT_ALLOCATE, ENTRY_ALLOCATE}:
            outputs = (f"$sparc_stack_at_{inst.line}",)
            if op == ENTRY_ALLOCATE:
                outputs += ENTRY_TOP, ENTRY_SIZE
            inst = replace(inst, operands=(*args, reserved), extra_outputs=outputs)
        elif op in {WINDOW_START, WINDOW_END}:
            delta = reserved if op == WINDOW_START else -reserved
            inst = replace(inst, op=STACK_ADJUST, operands=(delta,))
        elif runtime_window and inst.basis == "fp" and (
                op == REGISTER_OFFSET or op.startswith(("frame_load", "frame_store")) or inst.atomic_stack or op == FRAME_ANCHOR):
            if not isinstance(args[0], int):
                raise ValueError(f"line {inst.line}: SPARC runtime window requires a constant FP displacement")
            displacement = args[0]
            if displacement < 0 or op == FRAME_ANCHOR and displacement == 0:
                if op == FRAME_ANCHOR:
                    inst = replace(inst, op=ENTRY_ADDRESS, basis=None,
                                   operands=(ENTRY_TOP, ENTRY_SIZE, displacement, reserved))
                else:
                    if displacement + stack_access_size(inst, 8) > 0:
                        raise ValueError(f"line {inst.line}: SPARC runtime frame access crosses the saved frame pointer")
                    address = f"$sparc_window_addr_{index}"
                    result.append(replace(inst, op=ENTRY_ADDRESS, destination=address, basis=None, reference=None,
                                          operands=(ENTRY_TOP, ENTRY_SIZE, displacement, reserved), atomic_stack=False))
                    if inst.atomic_stack:
                        inst = replace(inst, basis=None, atomic_stack=False, operands=(address, *args[1:]))
                    else:
                        inst = replace(inst, op=op.removeprefix("frame_"), basis=None, operands=(address, 0, *args[1:]))
        elif inst.basis is None and args and isinstance(args[0], int) and args[0] >= reserved:
            if runtime_window and (op == FRAME_ANCHOR or op.startswith(("frame_load", "frame_store"))
                                   or inst.atomic_stack):
                width = 0 if op == FRAME_ANCHOR else stack_access_size(inst, 8)
                address = inst.destination if op == FRAME_ANCHOR else f"$sparc_window_addr_{index}"
                checked = (DYNAMIC_SP, ENTRY_SIZE, args[0], width)
                result.append(replace(inst, op=ENTRY_SP_ADDRESS, destination=address, reference=None,
                                      operands=checked, atomic_stack=False))
                if op == FRAME_ANCHOR:
                    continue
                if inst.atomic_stack:
                    inst = replace(inst, atomic_stack=False, atomic_offset=0, operands=(address, *args[1:]))
                else:
                    inst = replace(inst, op=op.removeprefix("frame_"), operands=(address, 0, *args[1:]))
                result.append(inst)
                continue
            if op == FRAME_ANCHOR:
                inst = replace(inst, op="add", operands=(DYNAMIC_SP, BIAS + args[0]))
            elif op.startswith(("frame_load", "frame_store")):
                inst = replace(inst, op=op.removeprefix("frame_"), operands=(DYNAMIC_SP, BIAS + args[0], *args[1:]))
            elif inst.atomic_stack:
                inst = replace(inst, atomic_stack=False, atomic_offset=BIAS + args[0],
                               operands=(DYNAMIC_SP, *args[1:]))
        result.append(inst)
    return result


def validate(blocks, edges, layout, register_effects):
    """Track stack-save values through copies and fixed spill slots and check their scopes."""
    allocations = {(block, i): inst for block, instructions in enumerate(blocks) for i, inst in enumerate(instructions)
                   if inst.op in {ALLOCATE, DIRECT_ALLOCATE, ENTRY_ALLOCATE}}
    if not allocations:
        return
    direct = next(iter(allocations.values())).op in {DIRECT_ALLOCATE, ENTRY_ALLOCATE}
    reserve_bytes = next(iter(allocations.values())).operands[1] if direct else SPARC_WINDOW_BYTES
    restore_values = {}
    fixed = next(layout.depths[0, i] for i, inst in enumerate(blocks[0]) if inst.op == STACK_ADJUST)
    reserve = -fixed + reserve_bytes
    entry = 0, ()
    entries = {entry: (0, {})}
    pending = deque([entry])
    while pending:
        block, scope = pending.popleft()
        depth, incoming = entries[block, scope]
        tokens = incoming.copy()
        for i, inst in enumerate(blocks[block]):
            key = block, i
            op, args = inst.op, inst.operands
            position = layout.slots.get(key)
            if scope and key in layout.addresses:
                address = layout.addresses[key]
                if (inst.basis is None and address >= reserve) or (inst.basis is not None and address < reserve):
                    raise ValueError(f"line {inst.line}: SPARC frame address requires the live dynamic stack base")
            if scope and position is not None:
                end = position + stack_access_size(inst, 8)
                if inst.basis is None and end > reserve:
                    raise ValueError(f"line {inst.line}: SPARC SP-relative access escapes the outgoing area of a dynamic frame")
                if inst.basis is not None and position < reserve:
                    raise ValueError(f"line {inst.line}: SPARC fixed frame access overlaps the dynamic call area")
            if DYNAMIC_SP in args and (not scope or depth != fixed):
                raise ValueError(f"line {inst.line}: SPARC dynamically allocated address requires a live SP")
            if op in {ALLOCATE, DIRECT_ALLOCATE, ENTRY_ALLOCATE, SAVE, RESTORE} and depth != fixed:
                raise ValueError(f"line {inst.line}: SPARC dynamic stack operation with a temporary call area open")
            if op in {ALLOCATE, DIRECT_ALLOCATE, ENTRY_ALLOCATE}:
                if key in scope:
                    raise ValueError(f"line {inst.line}: SPARC loop may re-enter a live stack allocation")
                scope += (key,)
            elif op == RESTORE:
                choices = tokens.get(args[0], frozenset())
                if len(choices) != 1 or INVALID in choices:
                    raise ValueError(f"line {inst.line}: SPARC stack restore requires one live saved SP")
                saved, = choices
                if scope[:len(saved)] != saved:
                    raise ValueError(f"line {inst.line}: SPARC stack restore uses an expired saved SP")
                scope = saved
                if direct:
                    # Each allocation site has its own saved base. It cannot be re-entered while live.
                    base = allocations[scope[-1]].extra_outputs[0] if scope else 0
                    if restore_values.setdefault(key, base) != base:
                        raise ValueError(f"line {inst.line}: SPARC stack restore has ambiguous dynamic base")
                for place, marks in tokens.items():
                    tokens[place] = frozenset(mark if mark is not INVALID and scope[:len(mark)] == mark else INVALID
                                              for mark in marks)
            elif op in CALLS:
                needed = outgoing_stack_size("sparcv9", inst) + sparc_call_area(inst)
                if scope and needed > depth - fixed + reserve_bytes:
                    raise ValueError(f"line {inst.line}: SPARC call area overlaps a dynamic allocation")
                for offset in tuple(tokens):
                    if isinstance(offset, int) and -depth < offset + 8 and offset < -depth + needed:
                        del tokens[offset]
            elif op == STACK_ADJUST:
                depth = layout.depths[key]
                for offset in tuple(tokens):
                    if isinstance(offset, int) and offset < -depth:
                        del tokens[offset]

            found = None
            if op == SAVE:
                found = frozenset((scope,))
            elif op == "mov":
                found = tokens.get(args[0])
            elif position is not None:
                width = stack_access_size(inst, 8)
                if op == "frame_load64":
                    found = tokens.get(position)
                elif op == "frame_store64":
                    found = tokens.get(args[1])
                for offset in tuple(tokens):
                    if isinstance(offset, int) and position < offset + 8 and offset < position + width:
                        if op.startswith("frame_store") or inst.atomic_stack:
                            if position <= offset and offset + 8 <= position + width:
                                del tokens[offset]
                            else:
                                tokens[offset] = frozenset((INVALID,))
                        elif offset != position or op != "frame_load64":
                            raise ValueError(f"line {inst.line}: partial read of a saved SP")
            if op not in {RESTORE, "mov", "frame_store64"} and any(
                    isinstance(reg, str) and reg in tokens for reg in args):
                raise ValueError(f"line {inst.line}: saved SP used as ordinary data")
            writes, kills = register_effects(inst)
            for reg in (*writes, *kills):
                tokens.pop(reg, None)
            if found:
                place = position if op == "frame_store64" else inst.destination
                tokens[place] = found
        for successor in edges[block]:
            path = successor, scope
            previous = entries.get(path)
            if previous is None:
                joined = tokens.copy()
            else:
                previous_depth, previous_tokens = previous
                if previous_depth != depth:
                    raise ValueError("SPARC temporary stack depths differ at a control-flow join")
                joined = {place: previous_tokens.get(place, frozenset((INVALID,))) |
                          tokens.get(place, frozenset((INVALID,))) for place in previous_tokens.keys() | tokens.keys()}
            state = depth, joined
            if previous != state:
                entries[path] = state
                pending.append(path)
    for (block, i), base in restore_values.items():
        inst = blocks[block][i]
        blocks[block][i] = replace(inst, operands=(*inst.operands, base), extra_outputs=(DYNAMIC_SP,))
