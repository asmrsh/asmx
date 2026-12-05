"""Validate source ABI argument slots, private frames and preserved registers."""

from collections import deque
from dataclasses import dataclass, replace

from asmx_types import Signature, stack_extent, stack_locations, stack_word_size


STACK_ADJUST = "frame_adjust"
STACK_RESET = "frame_reset"
SAVE_REGISTER = "frame_save_register"
RESTORE_REGISTER = "frame_restore_register"
FRAME_ANCHOR = "frame_anchor"
OPAQUE_STORE = "frame_opaque_store"
LINK = "link_address"
CALLS = {"call", "call_indirect"}
RETURNS = {"ret", "tailcall", "tailcall_indirect"}
FRAME_POINTER = {"x86_64": "rbp", "aarch64": "x29", "riscv64": "reg8"}
CALLEE_SAVED = {
    "x86_64": frozenset(("rbx", "rbp", "r12", "r13", "r14", "r15")),
    "aarch64": frozenset((*[f"x{i}" for i in range(19, 30)], *[f"v{i}" for i in range(8, 16)])),
    "riscv64": frozenset(f"{prefix}{i}" for prefix in ("reg", "freg") for i in (8, 9, *range(18, 28))),
    "armv7": frozenset([f"r{i}" for i in range(4, 12)] + [f"s{i}" for i in range(16, 32)]),
    "powerpc64le": frozenset([f"r{i}" for i in range(14, 32)] + ["cr2", "cr3", "cr4"]),
    "powerpc64": frozenset([f"r{i}" for i in range(14, 32)] + ["cr2", "cr3", "cr4"]),
}
LEAF_RED_ZONES = {"powerpc64le": 288, "powerpc64": 288}
FIRST_STACK_ARGUMENT = {"x86_64": 8, "powerpc64le": 96, "powerpc64": 96}


def entry_stack_offset(abi):
    return FIRST_STACK_ARGUMENT.get(abi, 0)


def outgoing_stack_size(abi, inst):
    count = len(inst.operands) - (inst.op == "call_indirect")
    signature = inst.signature or Signature.integers(count)
    if inst.source_argument_count is not None:
        signature = replace(signature, parameters=signature.parameters[:inst.source_argument_count])
    return stack_extent(abi, signature)


def stack_access_size(op, word):
    if op in {SAVE_REGISTER, RESTORE_REGISTER, OPAQUE_STORE}:
        return word
    width = op.removeprefix("frame_").removeprefix("load").removeprefix("store").removesuffix("s")
    return int(width) // 8


@dataclass
class Layout:
    extent: int
    incoming_start: int
    incoming_end: int
    slots: dict[tuple[int, int], int]
    depths: dict[tuple[int, int], int]

    @property
    def size(self):
        return self.extent + self.incoming_end


def locate_stack(abi, signature, blocks, edges, register_effects):
    """Derive source SP/FP coordinates at each access and check call-frame geometry."""
    if abi is None:
        return None
    incoming = stack_extent(abi, signature)
    start = entry_stack_offset(abi) if incoming else 0
    word = stack_word_size(abi)
    red_zone = LEAF_RED_ZONES.get(abi, 0)
    call_alignment = 8 if abi == "armv7" else 16
    stack_alignment = word if abi == "armv7" else 16
    layout = Layout(0, start, start + incoming, {}, {})
    entry = {0: (0, {})}
    pending = deque([0])
    while pending:
        block = pending.popleft()
        depth, anchors = entry[block]
        anchors = anchors.copy()
        line = 1
        for offset, inst in enumerate(blocks[block]):
            line, op = inst.line, inst.op
            key = block, offset
            base = -depth
            if inst.basis and (op.startswith("frame_")):
                if inst.basis not in anchors:
                    raise ValueError(f"line {line}: no matching source frame pointer for {inst.basis}")
                base = anchors[inst.basis]
            writes, kills = register_effects(inst)
            for register in (*writes, *kills):
                anchors.pop(register, None)
            if op == FRAME_ANCHOR:
                anchors[inst.destination] = -depth + inst.operands[0]
            elif op in {STACK_ADJUST, STACK_RESET}:
                depth = depth + inst.operands[0] if op == STACK_ADJUST else -(base + inst.operands[0])
                if not 0 <= depth < (1 << 31):
                    raise ValueError(f"line {line}: source stack adjustment exceeds the private frame")
                if abi != "x86_64" and depth % stack_alignment:
                    raise ValueError(f"line {line}: source stack adjustment breaks {stack_alignment}-byte alignment")
                layout.extent = max(layout.extent, depth)
                layout.depths[key] = depth
            elif op in CALLS:
                if depth % call_alignment != entry_stack_offset(abi):
                    raise ValueError(f"line {line}: source stack is misaligned at call")
                outgoing = outgoing_stack_size(abi, inst)
                if outgoing > depth:
                    raise ValueError(f"line {line}: outgoing stack arguments exceed the private frame")
                layout.depths[key] = depth
            elif op in RETURNS:
                if depth:
                    raise ValueError(f"line {line}: return or tail call with an unbalanced source stack")
            elif op.startswith("frame_"):
                position = base + inst.operands[0]
                end = position + stack_access_size(op, word)
                private = -depth - red_zone <= position and end <= 0
                incoming_slot = start <= position and end <= layout.incoming_end
                if not private and not incoming_slot:
                    raise ValueError(f"line {line}: stack access outside the private frame or incoming arguments")
                if (position + entry_stack_offset(abi)) % inst.alignment:
                    raise ValueError(f"line {line}: source stack access is not {inst.alignment}-byte aligned")
                layout.extent = max(layout.extent, -position)
                layout.slots[key] = position
                if incoming_slot and (inst.destination != LINK or abi == "armv7"):
                    if op == SAVE_REGISTER:
                        blocks[block][offset] = replace(inst, op=f"frame_store{8 * word}", destination="",
                                                        operands=(*inst.operands, inst.destination))
                    elif op == RESTORE_REGISTER:
                        blocks[block][offset] = replace(inst, op=f"frame_load{8 * word}")
        for successor in edges[block]:
            old = entry.get(successor)
            if old is not None and old[0] != depth:
                join_line = blocks[successor][0].line if blocks[successor] else line
                raise ValueError(f"line {join_line}: source stack depths differ at control-flow join")
            shared = anchors.copy() if old is None else {
                reg: value for reg, value in old[1].items() if anchors.get(reg) == value
            }
            incoming_state = depth, shared
            if incoming_state != old:
                entry[successor] = incoming_state
                pending.append(successor)
    return layout


@dataclass(frozen=True)
class State:
    data: frozenset[int]
    saved: frozenset[tuple[int, str]] = frozenset()
    dirty: frozenset[str] = frozenset()

    def join(self, other):
        return State(self.data & other.data, self.saved & other.saved, self.dirty | other.dirty)


def without_overlap(saved, start, end, word):
    return {(position, reg) for position, reg in saved if position + word <= start or position >= end}


def validate_frame(abi, signature, blocks, edges, undefined_spills, layout, register_effects):
    """Require initialized bytes and an intact return convention on every path."""
    if layout is None:
        return
    preserved = CALLEE_SAVED[abi] | {LINK}
    word = stack_word_size(abi)
    red_zone = LEAF_RED_ZONES.get(abi, 0)
    incoming = frozenset(layout.incoming_start + loc.offset + byte
                         for loc in stack_locations(abi, signature) for byte in range(loc.width // 8))
    entry = {0: State(incoming)}
    pending = deque([0])
    while pending:
        block = pending.popleft()
        state = entry[block]
        data, saved, dirty = set(state.data), set(state.saved), set(state.dirty)
        for offset, inst in enumerate(blocks[block]):
            line, op = inst.line, inst.op
            key = block, offset
            writes, kills = register_effects(inst)
            if op != RESTORE_REGISTER:
                dirty.update(preserved.intersection((*writes, *kills)))
            if op in {STACK_ADJUST, STACK_RESET}:
                start = -layout.depths[key] - red_zone
                data = {byte for byte in data if byte >= start}
                saved = {(position, reg) for position, reg in saved if position >= start}
            elif op in CALLS:
                outgoing = outgoing_stack_size(abi, inst)
                if outgoing:
                    start = -layout.depths[key]
                    end = start + outgoing
                    data.difference_update(range(start, end))
                    saved = without_overlap(saved, start, end, word)
                if abi != "x86_64":
                    dirty.add(LINK)
            elif op in RETURNS:
                if LINK in dirty:
                    raise ValueError(f"line {line}: return without restoring the source link register")
                if dirty:
                    raise ValueError(f"line {line}: return with modified callee-saved registers: {', '.join(sorted(dirty))}")
            elif key in layout.slots:
                position = layout.slots[key]
                end = position + stack_access_size(op, word)
                bytes_used = set(range(position, end))
                if op == SAVE_REGISTER:
                    register = inst.destination
                    if register in dirty:
                        description = "source link register" if register == LINK else register
                        raise ValueError(f"line {line}: {description} no longer holds its incoming value")
                    data.difference_update(bytes_used)
                    saved = without_overlap(saved, position, end, word)
                    saved.add((position, register))
                elif op == RESTORE_REGISTER:
                    register = inst.destination
                    if (position, register) not in saved:
                        expected = "the source return address" if register == LINK else f"the saved register {register}"
                        raise ValueError(f"line {line}: stack slot does not hold {expected}")
                    dirty.discard(register)
                elif op.startswith("frame_load"):
                    if not bytes_used <= data:
                        raise ValueError(f"line {line}: read of uninitialized stack data")
                else:
                    if op == OPAQUE_STORE or key in undefined_spills:
                        data.difference_update(bytes_used)
                    else:
                        data.update(bytes_used)
                    saved = without_overlap(saved, position, end, word)
        outgoing_state = State(frozenset(data), frozenset(saved), frozenset(dirty))
        for successor in edges[block]:
            old = entry.get(successor)
            joined = outgoing_state if old is None else old.join(outgoing_state)
            if joined != old:
                entry[successor] = joined
                pending.append(successor)
