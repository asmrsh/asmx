"""Track the source ABI's private stack and link-register state."""

from collections import deque
from dataclasses import dataclass


STACK_ADJUST = "frame_adjust"
SAVE_REGISTER = "frame_save_register"
RESTORE_REGISTER = "frame_restore_register"
FRAME_ANCHOR = "frame_anchor"
LINK = "link_address"
CALLEE_SAVED = {
    "x86_64": frozenset(("rbx", "rbp", "r12", "r13", "r14", "r15")),
    "aarch64": frozenset(f"x{i}" for i in range(19, 30)),
    "riscv64": frozenset(f"reg{i}" for i in (8, 9, *range(18, 28))),
}


@dataclass(frozen=True)
class State:
    depth: int = 0
    data: frozenset[int] = frozenset()
    saved: frozenset[tuple[int, str]] = frozenset()
    dirty: frozenset[str] = frozenset()

    def join(self, other, line):
        if self.depth != other.depth:
            raise ValueError(f"line {line}: source stack depths differ at control-flow join")
        return State(self.depth, self.data & other.data, self.saved & other.saved,
                     self.dirty | other.dirty)


def validate_frame(abi, blocks, edges, undefined_spills):
    """Derive fixed frame offsets and require initialization along every path."""
    if abi is None:
        return 0, {}
    slots = {}
    preserved = CALLEE_SAVED[abi]
    extent = 0
    entry = {0: State()}
    queue = deque([0])
    while queue:
        index = queue.popleft()
        state = entry[index]
        depth, data, saved, dirty = (
            state.depth, set(state.data), set(state.saved), set(state.dirty),
        )
        line = 1
        for offset, inst in enumerate(blocks[index]):
            line, op = inst.line, inst.op
            if inst.destination in preserved and op not in {SAVE_REGISTER, RESTORE_REGISTER}:
                dirty.add(inst.destination)
            if op == FRAME_ANCHOR:
                continue
            if op == STACK_ADJUST:
                depth += inst.operands[0]
                if not 0 <= depth < (1 << 31):
                    raise ValueError(f"line {line}: source stack adjustment exceeds the private frame")
                if abi != "x86_64" and depth % 16:
                    raise ValueError(f"line {line}: source stack adjustment breaks 16-byte alignment")
                if depth > extent:
                    extent = depth
                data = {byte for byte in data if byte >= -depth}
                saved = {(start, reg) for start, reg in saved if start >= -depth}
            elif op in {"call", "call_indirect"}:
                entry_alignment = 8 if abi == "x86_64" else 0
                if depth % 16 != entry_alignment:
                    raise ValueError(f"line {line}: source stack is misaligned at call")
                if abi != "x86_64":
                    dirty.add(LINK)
            elif op in {"ret", "tailcall", "tailcall_indirect"}:
                if depth:
                    raise ValueError(f"line {line}: return or tail call with an unbalanced source stack")
                if LINK in dirty:
                    raise ValueError(f"line {line}: return without restoring the source link register")
                if dirty:
                    raise ValueError(f"line {line}: return with modified callee-saved registers: {', '.join(sorted(dirty))}")
            elif op.startswith("frame_"):
                operation = op.removeprefix("frame_").removesuffix("s")
                size = 8 if op in {SAVE_REGISTER, RESTORE_REGISTER} else int(operation.removeprefix("load").removeprefix("store")) // 8
                displacement = inst.operands[0]
                position = displacement - depth
                if displacement < 0 or position + size > 0:
                    raise ValueError(f"line {line}: stack access outside the private frame")
                bytes_used = set(range(position, position + size))
                if op == SAVE_REGISTER:
                    register = inst.destination
                    if register in dirty:
                        description = "source link register" if register == LINK else register
                        raise ValueError(f"line {line}: {description} no longer holds its incoming value")
                    data.difference_update(bytes_used)
                    saved = {(start, reg) for start, reg in saved
                             if start + 8 <= position or start >= position + size}
                    saved.add((position, register))
                elif op == RESTORE_REGISTER:
                    register = inst.destination
                    if (position, register) not in saved:
                        expected = "the source return address" if register == LINK else f"the saved register {register}"
                        raise ValueError(f"line {line}: stack slot does not hold {expected}")
                    dirty.discard(register)
                elif operation.startswith("load"):
                    if not bytes_used <= data:
                        raise ValueError(f"line {line}: read of uninitialized stack data")
                    slots[index, offset] = position
                else:
                    if (index, offset) in undefined_spills:
                        data.difference_update(bytes_used)
                    else:
                        data.update(bytes_used)
                        slots[index, offset] = position
                    saved = {(start, reg) for start, reg in saved
                             if start + 8 <= position or start >= position + size}
        outgoing = State(depth, frozenset(data), frozenset(saved), frozenset(dirty))
        for successor in edges[index]:
            if successor not in entry:
                entry[successor] = outgoing
                queue.append(successor)
            else:
                joined = entry[successor].join(outgoing, blocks[successor][0].line if blocks[successor] else line)
                if joined != entry[successor]:
                    entry[successor] = joined
                    queue.append(successor)
    return extent, slots
