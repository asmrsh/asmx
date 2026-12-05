"""Decode RISC-V memory atomics and verify reservation sequences."""

from collections import Counter
from dataclasses import dataclass
import re

from asmx_ir import LABEL, Instruction

ORDER = {None: "monotonic", "aq": "acquire", "rl": "release", "aqrl": "seq_cst"}
AMO = re.compile(r"amo(swap|add|xor|and|or|minu|maxu|min|max|cas)\.([bhwd])(?:\.(aqrl|aq|rl))?")
RESERVED = re.compile(r"(lr|sc)\.([wd])(?:\.(aqrl|aq|rl))?")
ADDRESS = re.compile(r"(?:0)?\(([^()]+)\)")
GUARDS = {"beq", "bne", "beqz", "bnez", "blt", "bge", "bltu", "bgeu"}
PURE = {
    "add", "addi", "sub", "and", "andi", "or", "ori", "xor", "xori",
    "sll", "slli", "srl", "srli", "sra", "srai", "slt", "sltu", "slti", "sltiu",
    "addw", "addiw", "subw", "sllw", "slliw", "srlw", "srliw", "sraw", "sraiw",
    "li", "lui", "mv", "not", "neg", "negw", "seqz", "snez", "sltz", "sgtz", "nop",
    "sext.w", "zext.b",
}
WIDTH = {"b": 8, "h": 16, "w": 32, "d": 64}


@dataclass(frozen=True)
class Reservation:
    load_line: int
    width: int
    load_order: str
    store_order: str


def address(token, register, line):
    match = ADDRESS.fullmatch(token)
    if not match:
        raise ValueError(f"line {line}: RISC-V atomics require a zero-displacement address")
    return register(match[1])


def writable(token, register, line):
    reg = register(token)
    return reg if reg != "reg0" else f"$rv_atomic_discard_{line}"


def retry_branch(row, result, label, register):
    _, opcode, operands = row
    if not operands or operands[-1] != label:
        return False
    if opcode == "bnez" and len(operands) == 2:
        return register(operands[0]) == result
    return opcode == "bne" and len(operands) == 3 and {register(arg) for arg in operands[:-1]} == {result, "reg0"}


def independent_attempt(body, changed, observed, update, register, registers):
    ready = {observed, "reg0"}
    for _, opcode, operands in body:
        if not operands:
            continue
        inputs = operands[:-1] if opcode in GUARDS else operands[1:]
        if any(register(arg) in changed - ready for arg in inputs if arg in registers):
            return False
        if opcode in PURE:
            ready.add(register(operands[0]))
    return update not in changed or update in ready


def reservation(rows, refs, start, register, registers, xlen):
    line, opcode, operands = rows[start]
    _, size, load_bits = RESERVED.fullmatch(opcode).groups()
    width = WIDTH[size]
    if width > xlen or len(operands) != 2 or load_bits == "rl":
        return None
    base = address(operands[1], register, line)
    observed = register(operands[0])
    if observed in {base, "reg0"}:
        return None
    previous = rows[start - 1][1] if start else ""
    label = previous[:-1] if re.fullmatch(rf"{LABEL}:", previous) else None
    guard = None
    join = None
    for cursor in range(start + 1, min(len(rows), start + 15)):
        store_line, op, args = rows[cursor]
        store = RESERVED.fullmatch(op)
        if store and store[1] == "sc":
            if store[2] != size or store[3] == "aq" or len(args) != 3:
                return None
            status = register(args[0])
            if status == base or address(args[2], register, store_line) != base:
                return None
            following = cursor + 1
            retries = label and following < len(rows) and retry_branch(rows[following], status, label, register)
            if not retries or status == "reg0":
                return None
            update = register(args[1])
            body = rows[start + 1:cursor]
            changed = {observed, status} | {register(operands[0]) for _, op, operands in body
                                           if op in PURE and operands}
            if guard is not None:
                target = rows[guard][2][-1]
                if join is not None:
                    if join != cursor - 1 or refs[target] != 1:
                        return None
                    if not independent_attempt(body[:guard - start], changed, observed, update, register, registers):
                        return None
                else:
                    exit_row = following + 1
                    if exit_row >= len(rows) or rows[exit_row][1] != target + ":":
                        return None
            if not independent_attempt(body, changed, observed, update, register, registers):
                return None
            acquire = load_bits in {"aq", "aqrl"}
            release = store[3] in {"rl", "aqrl"}
            load_order = ORDER[load_bits]
            if "aqrl" in {load_bits, store[3]}:
                store_order = "seq_cst"
            elif acquire and release:
                store_order = "acq_rel"
            elif acquire:
                store_order = "acquire"
            else:
                store_order = ORDER[store[3]]
            return store_line, Reservation(line, width, load_order, store_order)
        if join is not None:
            return None
        if op in GUARDS and guard is None and len(args) == (2 if op.endswith("z") else 3):
            guard = cursor
        elif guard is not None and op == rows[guard][2][-1] + ":":
            join = cursor
        elif op not in PURE or (op != "nop" and (not args or register(args[0]) == base)):
            return None
        elif op == "li":
            try:
                if len(args) != 2 or not -2048 <= int(args[1], 0) <= 2047:
                    return None
            except ValueError:
                return None
    return None


def reservations(source, split, register, registers, xlen):
    rows = [(line, *split(text)) for line, text in enumerate(source.splitlines(), 1) if text]
    refs = Counter(operands[-1] for _, _, operands in rows if operands)
    result = {}
    for index, (line, op, _) in enumerate(rows):
        if not (match := RESERVED.fullmatch(op)):
            continue
        if match[1] == "lr":
            pair = reservation(rows, refs, index, register, registers, xlen)
            if pair is None:
                raise ValueError(f"line {line}: RISC-V LR/SC requires a bounded retry loop with a stable address")
            store, spec = pair
            result[line] = result[store] = spec
        elif line not in result:
            raise ValueError(f"line {line}: RISC-V SC has no verified LR")
    return result


def instruction(line, op, operands, register, xlen, paired):
    if op == "fence.tso" and not operands:
        return [Instruction(line, "fence", "", ordering="acq_rel")]
    if op == "fence":
        if not operands or operands in (["iorw", "iorw"], ["rw", "rw"]):
            return [Instruction(line, "fence", "", ordering="seq_cst")]
        if len(operands) == 2 and all(arg in {"r", "w", "rw"} for arg in operands):
            ordering = {("r", "rw"): "acquire", ("rw", "w"): "release"}.get(tuple(operands), "seq_cst")
            return [Instruction(line, "fence", "", ordering=ordering)]
        raise ValueError("unsupported RISC-V I/O fence")
    if paired:
        alignment = paired.width // 8
        base = address(operands[-1], register, line)
        dest = writable(operands[0], register, line)
        observed = f"$rv_lr_{paired.load_line}"
        if line == paired.load_line:
            return [Instruction(line, "rv_lr", observed, (base,), alignment=alignment, ordering=paired.load_order),
                    Instruction(line, "mov", dest, (observed,))]
        source = register(operands[1])
        return [Instruction(line, "rv_sc", dest, (base, observed, source),
                            alignment=alignment, ordering=paired.store_order)]
    if match := AMO.fullmatch(op):
        action, size, order = match.groups()
        width = WIDTH[size]
        if len(operands) != 3 or width > xlen:
            raise ValueError("RISC-V AMO requires three operands and a width no larger than XLEN")
        dest = writable(operands[0], register, line)
        value = register(operands[1])
        base = address(operands[2], register, line)
        arguments = (base, register(operands[0]), value) if action == "cas" else (base, value)
        operation = {"swap": "xchg", "minu": "umin", "maxu": "umax"}.get(action, action)
        return [Instruction(line, "atomic_rmw_" + operation, dest, arguments,
                            alignment=width // 8, ordering=ORDER[order])]
    return []
