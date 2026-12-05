"""Control-flow and LLVM lowering shared by all assembly inputs."""

from dataclasses import dataclass
import re

from asmx_data import Reference, llvm_name, pointer as constant_pointer
from asmx_frame import (
    FRAME_ANCHOR, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST, STACK_RESET,
    locate_stack, stack_argument_count, validate_frame,
)
from asmx_os import PARAMETERS as OS_PARAMETERS, symbol

IDENT = r"[A-Za-z_][A-Za-z_0-9]*"
LABEL = rf"(?:{IDENT}|\.[A-Za-z_][A-Za-z_0-9.]*)"
MASK = (1 << 64) - 1
SHIFTS = {"shl", "lshr", "ashr"}
COMPARE = {"eq", "ne", "slt", "ult", "sle", "ule", "sgt", "ugt", "sge", "uge"}
ARITHMETIC = {"add", "sub", "mul", "and", "or", "xor"} | SHIFTS
BINARY = ARITHMETIC | COMPARE
WIDTHS = (8, 16, 32, 64)
LOADS = {f"load{width}" for width in WIDTHS} | {f"load{width}s" for width in WIDTHS[:-1]}
STORES = {f"store{width}" for width in WIDTHS}
NARROW = {f"{op}32{suffix}" for op in ARITHMETIC for suffix in ("", "s")} | {"mov32", "mov32s"}
TAIL_CALLS = {"tailcall", "tailcall_indirect"}
TERMINATORS = {"ret", "jmp", "br", "brz", "switch", "os_exit"} | TAIL_CALLS


@dataclass(frozen=True)
class Instruction:
    line: int
    op: str
    destination: str
    operands: tuple[str | int, ...] = ()
    callee: str | None = None
    reference: Reference | None = None
    basis: str | None = None
    alignment: int = 1
    cases: tuple[tuple[int, str], ...] = ()


@dataclass(frozen=True)
class Function:
    name: str
    arguments: tuple[str, ...]
    instructions: list[Instruction]
    native_abi: str | None = None


def blocks_for(function):
    blocks = [[]]
    labels = {function.name: 0}
    for inst in function.instructions:
        if inst.op == "label":
            if inst.destination in labels:
                raise ValueError(f"line {inst.line}: duplicate label {inst.destination}")
            if blocks[-1]:
                blocks.append([])
            labels[inst.destination] = len(blocks) - 1
        else:
            if blocks[-1] and blocks[-1][-1].op in TERMINATORS:
                if blocks[-1][-1].op not in {"br", "brz"}:
                    raise ValueError(f"line {inst.line}: instruction after {blocks[-1][-1].op}")
                blocks.append([])
            blocks[-1].append(inst)
    return blocks, labels


def control_flow(blocks, labels):
    edges = {}
    for index, block in enumerate(blocks):
        following = index + 1 if index + 1 < len(blocks) else None
        last = block[-1] if block else None
        if last and last.op in {"jmp", "br", "brz"}:
            if last.destination not in labels:
                raise ValueError(f"line {last.line}: unknown branch label {last.destination}")
            target = labels[last.destination]
            edges[index] = (target,) if last.op == "jmp" else (target, following)
        elif last and last.op == "switch":
            names = [label for _, label in last.cases]
            if last.destination:
                names.insert(0, last.destination)
            invalid = next((label for label in names if label not in labels), None)
            if invalid is not None:
                raise ValueError(f"line {last.line}: unknown switch label {invalid}")
            edges[index] = tuple(labels[label] for label in names)
        else:
            edges[index] = () if last and last.op in (TAIL_CALLS | {"ret", "os_exit"}) else (following,)

    reachable = set()
    pending = [0]
    while pending:
        index = pending.pop()
        if index is None:
            raise ValueError("missing ret: reachable control flow falls off the function")
        if index not in reachable:
            reachable.add(index)
            pending.extend(edges[index])
    return edges, sorted(reachable)


def register_effects(inst):
    if (inst.op in TERMINATORS or inst.op in STORES or inst.op.startswith("frame_store")
            or inst.op.startswith("data_store") or inst.op in {STACK_ADJUST, STACK_RESET, SAVE_REGISTER}):
        return None, None
    if inst.op in {"undef", "reloc_high", FRAME_ANCHOR, RESTORE_REGISTER}:
        return None, inst.destination
    return inst.destination, None


def check_registers(function, blocks, edges, reachable):
    """Use intersection at joins to require an initialized value on every path."""
    registers = set(function.arguments)
    predecessors = {index: [] for index in reachable}
    for index in reachable:
        for inst in blocks[index]:
            write, kill = register_effects(inst)
            if write:
                registers.add(write)
        for successor in edges[index]:
            predecessors[successor].append(index)

    initialized = {index: registers.copy() for index in reachable}
    exits = {index: registers.copy() for index in reachable}
    changed = True
    while changed:
        changed = False
        for index in reachable:
            incoming = [exits[pred] for pred in predecessors[index]]
            if index == 0:
                incoming.append(set(function.arguments))
            state = set.intersection(*incoming)
            initialized[index] = state.copy()
            for inst in blocks[index]:
                write, kill = register_effects(inst)
                if write:
                    state.add(write)
                if kill:
                    state.discard(kill)
            if state != exits[index]:
                exits[index] = state
                changed = True

    undefined_spills = set()
    for index in reachable:
        state = initialized[index]
        for offset, inst in enumerate(blocks[index]):
            missing = next((value for value in inst.operands if isinstance(value, str) and value not in state), None)
            if missing is not None:
                if not inst.op.startswith("frame_store"):
                    raise ValueError(f"line {inst.line}: read of undefined register {missing}")
                undefined_spills.add((index, offset))
            write, kill = register_effects(inst)
            if write:
                state.add(write)
            if kill:
                state.discard(kill)
    return dict(zip(sorted(registers), range(len(registers)))), undefined_spills


def resolve_relocations(blocks, edges, names, data_names):
    """Check that an architecture-specific low relocation uses its matching high part."""
    resolved = {}
    entry = {0: {}}
    pending = [0]
    while pending:
        block = pending.pop()
        tags = entry[block].copy()
        for index, inst in enumerate(blocks[block]):
            if inst.reference:
                ref = inst.reference
                if inst.basis:
                    high = tags.get(inst.basis)
                    if ref.kind == "rv_low":
                        ok = high and high.kind in {"rv_page", "rv_got"} and ref.anchor in (high.anchor or ())
                    else:
                        ok = high and (ref.symbol, ref.offset, ref.kind) == (high.symbol, high.offset, high.kind)
                    if not ok:
                        raise ValueError(f"line {inst.line}: low relocation has no matching high part for {inst.basis}")
                    ref = high
                if ref.symbol not in names:
                    raise ValueError(f"line {inst.line}: no definition or declaration for symbol {ref.symbol}")
                if inst.op != "reloc_high":
                    got = ref.kind in {"arm_got", "rv_got"}
                    if got and (inst.op != "data_load64" or ref.offset):
                        raise ValueError(f"line {inst.line}: GOT relocation must load a full address")
                    if ref.symbol not in data_names:
                        if inst.op != "data_addr" and not got:
                            raise ValueError(f"line {inst.line}: memory access to non-data symbol {ref.symbol}")
                        if ref.offset:
                            raise ValueError(f"line {inst.line}: address cannot point inside a translated function")
                    resolved[block, index] = ref
            write, kill = register_effects(inst)
            if write or kill:
                tags.pop(write or kill, None)
            if inst.op == "reloc_high":
                tags[inst.destination] = inst.reference
        for successor in edges[block]:
            previous = entry.get(successor)
            joined = tags.copy() if previous is None else {
                register: tag for register, tag in previous.items() if tags.get(register) == tag
            }
            if joined != previous:
                entry[successor] = joined
                pending.append(successor)
    return resolved


class Emitter:
    def __init__(self, registers):
        self.registers = registers
        self.lines = []
        self.next_id = 0

    def write(self, line):
        self.lines.append(f"  {line}")

    def value(self, expression):
        name = f"%v{self.next_id}"
        self.next_id += 1
        self.write(f"{name} = {expression}")
        return name

    def slot(self, register):
        return f"%r{self.registers[register]}"

    def operand(self, operand):
        if isinstance(operand, int):
            return str(operand & MASK)
        return self.value(f"load i64, ptr {self.slot(operand)}, align 8")

    def binary(self, op, left, right, width):
        if op in COMPARE:
            result = self.value(f"icmp {op} i{width} {left}, {right}")
            return self.value(f"zext i1 {result} to i64")
        if op in SHIFTS:
            right = self.value(f"and i{width} {right}, {width - 1}")
        return self.value(f"{op} i{width} {left}, {right}")

    def address(self, base, displacement):
        address = self.value(f"add i64 {base}, {displacement}")
        return self.value(f"inttoptr i64 {address} to ptr")

    def memory(self, op, pointer, value=None):
        # Bytewise lowering specifies little endian and permits unaligned access.
        width = int(re.search(r"\d+", op).group())
        loaded = "0"
        for index in range(width // 8):
            byte = self.value(f"getelementptr i8, ptr {pointer}, i64 {index}") if index else pointer
            shift = index * 8
            if value is None:
                part = self.value(f"load i8, ptr {byte}, align 1")
                part = self.value(f"zext i8 {part} to i{width}") if width != 8 else part
                part = self.value(f"shl i{width} {part}, {shift}") if shift else part
                loaded = self.value(f"or i{width} {loaded}, {part}")
            else:
                part = self.value(f"lshr i64 {value}, {shift}") if shift else value
                part = self.value(f"trunc i64 {part} to i8")
                self.write(f"store i8 {part}, ptr {byte}, align 1")
        if value is None:
            if width == 64:
                return loaded
            extension = "sext" if op.endswith("s") else "zext"
            return self.value(f"{extension} i{width} {loaded} to i64")
        return None

    def call(self, inst, args):
        if inst.op in {"call_indirect", "tailcall_indirect"}:
            pointer, *args = args
            callee = self.value(f"inttoptr i64 {pointer} to ptr")
        else:
            callee = f"@{inst.callee}"
        params = ", ".join(f"i64 {arg}" for arg in args)
        tail = "tail " if inst.op in TAIL_CALLS else ""
        return self.value(f"{tail}call i64 {callee}({params})")

    def instruction(self, inst, successors, frame_slot, reference):
        if inst.op == "reloc_high":
            return
        if reference is not None:
            location = constant_pointer(llvm_name(reference.symbol), reference.offset)
            if inst.op == "data_addr" or reference.kind in {"arm_got", "rv_got"}:
                value = self.value(f"ptrtoint ptr {location} to i64")
            elif inst.op.startswith("data_store"):
                self.memory(inst.op.removeprefix("data_"), location, self.operand(inst.operands[0]))
                return
            else:
                value = self.memory(inst.op.removeprefix("data_"), location)
            self.write(f"store i64 {value}, ptr {self.slot(inst.destination)}, align 8")
            return
        op, destination = inst.op, inst.destination
        if op in {STACK_ADJUST, STACK_RESET, FRAME_ANCHOR, SAVE_REGISTER, RESTORE_REGISTER}:
            return
        if frame_slot is not None:
            pointer = self.value(f"getelementptr i8, ptr %frame, i64 {frame_slot}")
            operation = op.removeprefix("frame_")
            if operation in STORES:
                self.memory(operation, pointer, self.operand(inst.operands[1]))
            else:
                value = self.memory(operation, pointer)
                self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        args = [self.operand(operand) for operand in inst.operands]
        if op in {"jmp", "br", "brz"}:
            if op == "jmp":
                self.write(f"br label %b{successors[0]}")
            else:
                comparison = "eq" if op == "brz" else "ne"
                condition = self.value(f"icmp {comparison} i64 {args[0]}, 0")
                self.write(f"br i1 {condition}, label %b{successors[0]}, label %b{successors[1]}")
            return
        if op == "switch":
            if destination:
                default, *targets = (f"%b{block}" for block in successors)
            else:
                default, targets = "%switch_out_of_range", [f"%b{block}" for block in successors]
            self.write(f"switch i64 {args[0]}, label {default} [")
            for (value, _), target in zip(inst.cases, targets):
                self.write(f"  i64 {value}, label {target}")
            self.write("]")
            return
        if op == "ret" or op in TAIL_CALLS:
            value = args[0] if op == "ret" else self.call(inst, args)
            self.write(f"ret i64 {value}")
            return
        if op == "os_exit":
            self.write(f"call void @{symbol(op)}(i64 {args[0]})")
            self.write("unreachable")
            return
        if op == "undef":
            return
        if op in STORES:
            self.memory(op, self.address(*args[:2]), args[2])
            return
        if op in {"call", "call_indirect"}:
            value = self.call(inst, args)
        elif op in OS_PARAMETERS:
            params = ", ".join(f"i64 {arg}" for arg in args)
            value = self.value(f"call i64 @{symbol(op)}({params})")
        elif op in LOADS:
            value = self.memory(op, self.address(*args))
        elif op in NARROW:
            narrow = op.removesuffix("s").removesuffix("32")
            parts = [self.value(f"trunc i64 {arg} to i32") for arg in args]
            value = parts[0] if narrow == "mov" else self.binary(narrow, *parts, 32)
            extension = "sext" if op.endswith("s") else "zext"
            value = self.value(f"{extension} i32 {value} to i64")
        elif op == "mov":
            value = args[0]
        else:
            value = self.binary(op, *args, 64)
        self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")


def llvm_ir(function, names=(), data_names=()):
    blocks, labels = blocks_for(function)
    edges, reachable = control_flow(blocks, labels)
    layout = locate_stack(function.native_abi, len(function.arguments), blocks, edges, register_effects)
    registers, undefined_spills = check_registers(function, blocks, edges, reachable)
    validate_frame(function.native_abi, blocks, edges, undefined_spills, layout, register_effects)
    refs = resolve_relocations(blocks, edges, names, data_names)
    emitter = Emitter(registers)
    params = ", ".join(f"i64 %arg{i}" for i in range(len(function.arguments)))
    emitter.lines.extend([f"define i64 @{function.name}({params}) {{", "entry:"])
    if layout and layout.size:
        emitter.write(f"%frame = alloca [{layout.size} x i8], align 16")
        incoming = stack_argument_count(function.native_abi, len(function.arguments))
        for index in range(incoming):
            argument = len(function.arguments) - incoming + index
            slot = layout.extent + layout.incoming_start + 8 * index
            pointer = emitter.value(f"getelementptr i8, ptr %frame, i64 {slot}")
            emitter.memory("store64", pointer, f"%arg{argument}")
    for register in registers:
        emitter.write(f"{emitter.slot(register)} = alloca i64, align 8")
    for i, register in enumerate(function.arguments):
        emitter.write(f"store i64 %arg{i}, ptr {emitter.slot(register)}, align 8")
    emitter.write("br label %b0")
    for index in reachable:
        emitter.lines.append(f"b{index}:")
        for offset, inst in enumerate(blocks[index]):
            if (index, offset) in undefined_spills:
                continue
            position = layout.slots.get((index, offset)) if layout else None
            emitter.instruction(inst, edges[index], None if position is None else layout.extent + position,
                                refs.get((index, offset)))
        if not blocks[index] or blocks[index][-1].op not in TERMINATORS:
            emitter.write(f"br label %b{edges[index][0]}")
    if any(blocks[i] and blocks[i][-1].op == "switch" and not blocks[i][-1].destination for i in reachable):
        emitter.lines.append("switch_out_of_range:")
        emitter.write("unreachable")
    return "\n".join([*emitter.lines, "}", ""])

def llvm_module(functions, externals=None, data_lines=(), data_names=()):
    arities = dict(externals or {})
    for function in functions:
        if function.name in arities:
            raise ValueError(f"duplicate function {function.name}")
        arities[function.name] = len(function.arguments)
    conflicts = arities.keys() & set(data_names)
    if conflicts:
        raise ValueError(f"symbol {min(conflicts)} is both a function and data")
    for function in functions:
        for inst in function.instructions:
            if inst.op in {"call", "tailcall"} and arities.get(inst.callee) != len(inst.operands):
                raise ValueError(f"line {inst.line}: invalid call to {inst.callee} with {len(inst.operands)} arguments")
    declarations = [f"declare i64 @{name}({', '.join(['i64'] * arity)})"
                    for name, arity in (externals or {}).items()]
    names = set(arities).union(data_names)
    return "\n".join([*declarations, *data_lines, *(llvm_ir(function, names, data_names) for function in functions)])
