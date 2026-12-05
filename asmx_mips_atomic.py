"""Verify MIPS LL/SC loops that can be represented as LLVM atomics."""

import re

LINKED = {"ll": ("sc", 4), "lld": ("scd", 8)}
CONDITIONAL = {store for store, _ in LINKED.values()}
GUARDS = {"beq", "bne", "beqz", "bnez"}
PURE = {"move", "addu", "daddu", "addiu", "daddiu", "subu", "dsubu", "and", "andi",
        "or", "ori", "xor", "xori", "nor", "slt", "sltu", "slti", "sltiu",
        "movn", "movz", "not", "li", "nop", "sll", "srl", "sra", "dsll", "dsrl", "dsra",
        "sllv", "srlv", "srav", "dsllv", "dsrlv", "dsrav", "seb", "seh"}
LOCAL_LABEL = re.compile(r"\.[A-Za-z_][A-Za-z_0-9.]*:")


def retry_branch(row, result, label, register):
    _, op, args = row
    if not args or args[-1] != label:
        return False
    if op == "beqz" and len(args) == 2:
        return register(args[0]) == result
    return op == "beq" and len(args) == 3 and {register(arg) for arg in args[:-1]} == {result, "zero"}


def independent_attempt(rows, observed, result, register):
    # Every register changed by an attempt must be reset before being read on a retry.
    overwritten = {observed, result}
    overwritten.update(register(args[0]) for _, op, args in rows if args and op not in GUARDS)
    defined = {observed}
    for _, op, args in rows:
        if not args:
            continue
        if op in GUARDS:
            inputs = args[:-1]
        else:
            inputs = args if op in {"movz", "movn"} else args[1:]
        if any(register(arg) in overwritten - defined for arg in inputs if arg.startswith("$")):
            return False
        if op not in GUARDS:
            defined.add(register(args[0]))
    return result in defined


def loop(rows, start, register, memory):
    line, op, args = rows[start]
    store, width = LINKED[op]
    if start == 0 or not LOCAL_LABEL.fullmatch(rows[start - 1][1]) or len(args) != 2:
        return None
    retry = rows[start - 1][1][:-1]
    base, displacement = memory(args[1])
    observed = register(args[0])
    if base in {"sp", "link_address"} or observed in {base, "zero", "sp", "link_address"}:
        return None
    cursor = start + 1
    mismatch = None
    while cursor < len(rows):
        _, operation, operands = rows[cursor]
        if operation == store:
            break
        if operation in GUARDS and mismatch is None:
            expected_count = 2 if operation.endswith("z") else 3
            if (len(operands) != expected_count or cursor + 1 == len(rows)
                    or rows[cursor + 1][1:] != ("nop", [])):
                return None
            mismatch = operands[-1]
            cursor += 2
            continue
        if operation not in PURE or (operation != "nop" and
                                     (not operands or register(operands[0]) in {base, "sp", "link_address"})):
            return None
        cursor += 1
    if cursor + 2 >= len(rows):
        return None
    end, operation, operands = rows[cursor]
    if operation != store or len(operands) != 2 or memory(operands[1]) != (base, displacement):
        return None
    result = register(operands[0])
    if (result in {base, "zero", "sp", "link_address"} or not retry_branch(rows[cursor + 1], result, retry, register)
            or rows[cursor + 2][1:] != ("nop", [])):
        return None
    if mismatch and mismatch != retry and (cursor + 3 == len(rows) or rows[cursor + 3][1] != mismatch + ":"):
        return None
    if not independent_attempt(rows[start + 1:cursor], observed, result, register):
        return None
    return end, width


def pairs(code, split, register, memory, delay_slots):
    rows = [(line, *split(raw)) for line, raw in enumerate(code.splitlines(), 1) if raw]
    atomics = {}
    slots = {slot[0] for slot in delay_slots.values()}
    for i, (line, operation, _) in enumerate(rows):
        if operation in LINKED:
            pair = None if line in slots else loop(rows, i, register, memory)
            if not pair:
                raise ValueError(f"line {line}: MIPS LL/SC requires a guarded retry loop with a stable address")
            store, width = pair
            atomics[line] = atomics[store] = line, width
        elif operation in CONDITIONAL and line not in atomics:
            raise ValueError(f"line {line}: MIPS store-conditional has no verified load-linked")
    return atomics
