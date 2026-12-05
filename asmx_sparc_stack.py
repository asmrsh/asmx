"""Recover SPARC dynamic stack allocations and check scoped stack restores."""

from collections import deque
from dataclasses import dataclass, replace
import re

from asmx_frame import CALLS, FRAME_ANCHOR, STACK_ADJUST, outgoing_stack_size, sparc_call_area, stack_access_size
from asmx_sparc_imm import OFFSET as REGISTER_OFFSET
from asmx_types import SPARC32_STACK_ARGUMENTS, SPARC32_WINDOW_BYTES, SPARC_STACK_ARGUMENTS, SPARC_WINDOW_BYTES


BIAS = 2047


@dataclass(frozen=True)
class StackABI:
    word: int
    window: int
    stack_arguments: int
    bias: int
    reserve: int
    staged_adjustment: int

    @property
    def alignment(self):
        return self.word * 2

    @property
    def object_offset(self):
        return self.bias + self.reserve - self.staged_adjustment


STACK_ABIS = {
    "sparc": StackABI(4, SPARC32_WINDOW_BYTES, SPARC32_STACK_ARGUMENTS, 0, 96, 8),
    "sparcv9": StackABI(8, SPARC_WINDOW_BYTES, SPARC_STACK_ARGUMENTS, BIAS, SPARC_WINDOW_BYTES, 0),
}


CAPTURE = "asmx_sparc_stack_capture"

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


def alignment_mask(token, minimum):
    value = integer(token)
    alignment = -value if value is not None else 0
    return alignment if minimum <= alignment <= 4096 and alignment & (alignment - 1) == 0 else None


def allocation_end(parsed, start, register, variant, frame):
    """Recognize the straight-line instructions that publish the new biased SP."""
    addresses = {register: variant}
    alignment = frame.alignment
    captures = []
    call_slot = False
    for position in range(start + 1, len(parsed)):
        op, args = parsed[position]
        if call_slot and (not args or args[-1] not in STACK_POINTERS):
            return None
        if op == "call" and len(args) in {1, 2}:
            # A call's delay slot may publish the stack used by the callee.
            call_slot = True
            continue
        if op == "nop" and not args:
            continue
        if op in {"st", "stb", "sth", "stx", "std"} and len(args) == 2 and not any(reg in args[1] for reg in STACK_POINTERS):
            continue
        if op not in {"add", "sub", "mov", "and", "or", "sll", "sllx"} or not args or not REGISTER.fullmatch(args[-1]):
            return None
        target = args[-1]
        tag = addresses.get(args[0])
        meaning = None
        if op == "mov" and len(args) == 2:
            if args[0] in STACK_POINTERS and target not in STACK_POINTERS | {"%g0"}:
                captures.append((position, target))
            meaning = tag
        elif op == "add" and len(args) == 3:
            delta = integer(args[1])
            if tag == "raw" and delta == frame.object_offset:
                meaning = "object"
            elif (tag == "aligned" and delta == -(frame.bias + frame.reserve)
                  or tag == "raw" and delta == -frame.staged_adjustment):
                meaning = "stack"
        elif op == "and" and len(args) == 3 and tag in {"object", "fixed"}:
            if aligned := alignment_mask(args[1], frame.alignment):
                alignment = max(alignment, aligned)
                meaning = "aligned"
        if target in STACK_POINTERS:
            if meaning == "stack" or meaning == "raw" and not frame.staged_adjustment:
                return position, alignment, captures
            return None
        addresses.pop(target, None)
        if meaning:
            addresses[target] = meaning
    return None


def plan(rows, split, controls, abi):
    """Rewrite Clang's runtime and over-aligned stack allocation idioms."""
    frame = STACK_ABIS[abi]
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
            kind, bias = "raw", frame.object_offset
        elif op == "add" and (displacement := integer(amount)) is not None:
            size = frame.object_offset - displacement
            if not frame.alignment <= size <= 4096 or size % frame.alignment:
                continue
            kind, bias, amount = "fixed", 0, str(size)
        else:
            continue
        if not (end := allocation_end(parsed, i, target, kind, frame)):
            continue
        consumed, alignment, captures = end
        if kind == "fixed" and alignment == frame.alignment:
            # An ordinary fixed frame address is handled by the regular frame lifter.
            continue
        dynamic = True
        capture = f"$sparc_before_alloca_{rows[i][0]}" if captures else ""
        rewritten[i] = rows[i][0], f"{ALLOCATE} {amount}, {target}, {bias}, {alignment}" + (f", {capture}" if capture else "")
        for position, register in captures:
            rewritten[position] = rows[position][0], f"{CAPTURE} {capture}, {register}"
        rewritten[consumed] = rows[consumed][0], "nop"
    if direct and dynamic:
        raise ValueError("SPARC function mixes direct and staged dynamic stack allocations")
    return rewritten, direct or dynamic, direct


def entry_slots(inst, index, reserved, frame):
    """Map private accesses onto the runtime allocation, preserving ABI stack slots."""
    pointer = inst.op in {FRAME_ANCHOR, REGISTER_OFFSET} and inst.destination != "fp"
    if not (pointer or inst.atomic_stack or inst.op.startswith(("frame_load", "frame_store"))):
        return None
    offset, *values = inst.operands
    indexed = isinstance(offset, str)
    top = inst.basis == "fp"
    width = 0 if pointer else stack_access_size(inst, frame.word)
    if not indexed:
        if (top and (offset > 0 or offset == 0 and width)) or (not top and offset < reserved):
            return None
        if top and offset + width > 0:
            raise ValueError(f"line {inst.line}: SPARC runtime frame access crosses the saved frame pointer")
    scale = values[0] if inst.op == REGISTER_OFFSET else 1
    address = inst.destination if pointer else f"$sparc_window_addr_{index}"
    operation = ENTRY_ADDRESS if top else ENTRY_SP_ADDRESS
    base = ENTRY_TOP if top else DYNAMIC_SP
    args = (base, ENTRY_SIZE, offset, reserved, width, scale, frame.bias if indexed else 0)
    check = replace(inst, op=operation, destination=address, operands=args, basis=None,
                    reference=None, atomic_stack=False)
    if pointer:
        return (check,)
    if inst.atomic_stack:
        access = replace(inst, atomic_stack=False, atomic_offset=0, operands=(address, *values), basis=None)
    else:
        access = replace(inst, op=inst.op.removeprefix("frame_"), operands=(address, 0, *values), basis=None)
    return check, access


def direct_slots(code, runtime_window, abi):
    """Separate dynamic objects from the reserved outgoing argument area."""
    frame = STACK_ABIS[abi]
    outgoing = (outgoing_stack_size(abi, call) + sparc_call_area(call, abi) for call in code if call.op in CALLS)
    minimum = frame.window if runtime_window else frame.stack_arguments
    reserved = (max(minimum, max(outgoing, default=0)) + frame.alignment - 1) & -frame.alignment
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
        elif runtime_window and (access := entry_slots(inst, index, reserved, frame)):
            result.extend(access)
            continue
        elif inst.basis is None and args and isinstance(args[0], int) and args[0] >= reserved:
            if op == FRAME_ANCHOR:
                inst = replace(inst, op="add", operands=(DYNAMIC_SP, frame.bias + args[0]))
            elif op.startswith(("frame_load", "frame_store")):
                inst = replace(inst, op=op.removeprefix("frame_"), operands=(DYNAMIC_SP, frame.bias + args[0], *args[1:]))
            elif inst.atomic_stack:
                inst = replace(inst, atomic_stack=False, atomic_offset=frame.bias + args[0],
                               operands=(DYNAMIC_SP, *args[1:]))
        result.append(inst)
    return result


def validate(blocks, edges, layout, register_effects, abi):
    """Track stack-save values through copies and fixed spill slots and check their scopes."""
    allocations = {(block, i): inst for block, instructions in enumerate(blocks) for i, inst in enumerate(instructions)
                   if inst.op in {ALLOCATE, DIRECT_ALLOCATE, ENTRY_ALLOCATE}}
    if not allocations:
        return
    frame = STACK_ABIS[abi]
    first = next(iter(allocations.values()))
    direct = first.op in {DIRECT_ALLOCATE, ENTRY_ALLOCATE}
    reserve_bytes = first.operands[1] if direct else frame.reserve
    load_word, store_word = f"frame_load{frame.word * 8}", f"frame_store{frame.word * 8}"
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
            minimum_shift = 0 if direct else frame.staged_adjustment * len(scope)
            if scope and key in layout.addresses:
                address = layout.addresses[key]
                if (inst.basis is None and address >= reserve) or (inst.basis is not None and address < reserve - minimum_shift):
                    raise ValueError(f"line {inst.line}: SPARC frame address requires the live dynamic stack base")
            if scope and position is not None:
                end = position + stack_access_size(inst, frame.word)
                if inst.basis is None and end > reserve:
                    raise ValueError(f"line {inst.line}: SPARC SP-relative access escapes the outgoing area of a dynamic frame")
                if inst.basis is not None and position < reserve - minimum_shift:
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
                needed = outgoing_stack_size(abi, inst) + sparc_call_area(inst, abi)
                if scope and needed > depth - fixed + reserve_bytes:
                    raise ValueError(f"line {inst.line}: SPARC call area overlaps a dynamic allocation")
                for offset in tuple(tokens):
                    if isinstance(offset, int) and -depth < offset + frame.word and offset < -depth + needed:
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
                width = stack_access_size(inst, frame.word)
                if op == load_word:
                    found = tokens.get(position)
                elif op == store_word:
                    found = tokens.get(args[1])
                for offset in tuple(tokens):
                    if isinstance(offset, int) and position < offset + frame.word and offset < position + width:
                        if op.startswith("frame_store") or inst.atomic_stack:
                            if position <= offset and offset + frame.word <= position + width:
                                del tokens[offset]
                            else:
                                tokens[offset] = frozenset((INVALID,))
                        elif offset != position or op != load_word:
                            raise ValueError(f"line {inst.line}: partial read of a saved SP")
            if op not in {RESTORE, "mov", store_word} and any(
                    isinstance(reg, str) and reg in tokens for reg in args):
                raise ValueError(f"line {inst.line}: saved SP used as ordinary data")
            writes, kills = register_effects(inst)
            for reg in (*writes, *kills):
                tokens.pop(reg, None)
            if found:
                place = position if op == store_word else inst.destination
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
