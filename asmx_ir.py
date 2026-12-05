"""Control-flow and LLVM lowering shared by all assembly inputs."""

from dataclasses import dataclass, replace
import re

from asmx_data import Reference, llvm_name, pointer as constant_pointer
from asmx_frame import (
    FRAME_ANCHOR, OPAQUE_STORE, READ_LINK, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST, STACK_RESET, WRITE_LINK,
    locate_stack, validate_frame,
)
from asmx_os import PARAMETERS as OS_PARAMETERS, symbol
from asmx_types import Signature, TYPES, argument_layout
from asmx_vector import VectorOperation, lower_vector

IDENT = r"[A-Za-z_][A-Za-z_0-9]*"
LABEL = rf"(?:{IDENT}|\.[A-Za-z_][A-Za-z_0-9.]*)"
MASK = (1 << 64) - 1
SHIFTS = {"shl", "lshr", "ashr"}
COMPARE = {"eq", "ne", "slt", "ult", "sle", "ule", "sgt", "ugt", "sge", "uge"}
FLAG_CONDITIONS = COMPARE | {"uno", "ord", "mi", "pl", "vs", "vc"}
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
    signature: Signature | None = None
    precision: str | None = None
    input_type: str | None = None
    nanbox: bool = False
    vector: VectorOperation | None = None
    upper: str | None = None
    source_argument_count: int | None = None


def clobber_flags(line):
    return [Instruction(line, "undef", "flags_" + condition) for condition in sorted(FLAG_CONDITIONS)]


@dataclass(frozen=True)
class Function:
    name: str
    arguments: tuple[str, ...]
    instructions: list[Instruction]
    native_abi: str | None = None
    signature: Signature | None = None
    source_argument_count: int | None = None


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
        return (), ()
    if inst.op in {"undef", "reloc_high", FRAME_ANCHOR, RESTORE_REGISTER}:
        return (), (inst.destination,)
    if inst.upper is not None:
        return (inst.destination, inst.upper), ()
    return ((inst.destination,) if inst.destination else ()), ()


def scalar_aliases(function):
    if function.native_abi != "x86_64":
        return {}
    return {reg.removesuffix("_lo") + "_f32": reg
            for reg in function.arguments if reg.startswith("xmm") and reg.endswith("_lo")}


def update_initialized(state, inst):
    # A whole-register move can copy an indeterminate lane without reading it as a scalar.
    if inst.op == "copy_lane" and inst.operands[0] not in state:
        state.discard(inst.destination)
        return
    writes, kills = register_effects(inst)
    state.update(writes)
    state.difference_update(kills)


def check_registers(function, blocks, edges, reachable):
    """Use intersection at joins to require an initialized value on every path."""
    entry_registers = set(function.arguments) | scalar_aliases(function).keys()
    registers = set(entry_registers)
    predecessors = {index: [] for index in reachable}
    for index in reachable:
        for inst in blocks[index]:
            writes, _ = register_effects(inst)
            registers.update(writes)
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
                incoming.append(entry_registers)
            state = set.intersection(*incoming)
            initialized[index] = state.copy()
            for inst in blocks[index]:
                update_initialized(state, inst)
            if state != exits[index]:
                exits[index] = state
                changed = True

    undefined_spills = set()
    for index in reachable:
        state = initialized[index]
        for offset, inst in enumerate(blocks[index]):
            missing = next((value for value in inst.operands if isinstance(value, str) and value not in state), None)
            if missing is not None:
                if inst.op != "copy_lane" and not inst.op.startswith("frame_store"):
                    raise ValueError(f"line {inst.line}: read of undefined register {missing}")
                undefined_spills.add((index, offset))
            update_initialized(state, inst)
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
                        if ok and ref.kind == "power_toc_slot":
                            ok = ref.anchor == high.anchor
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
            writes, kills = register_effects(inst)
            for register in (*writes, *kills):
                tags.pop(register, None)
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
    def __init__(self, registers, signature, intrinsics, abi):
        self.registers = registers
        self.signature = signature
        self.abi = abi
        self.intrinsics = intrinsics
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
        # Bytewise lowering preserves the source byte order and permits unaligned access.
        width = int(re.search(r"\d+", op).group())
        loaded = "0"
        for index in range(width // 8):
            byte = self.value(f"getelementptr i8, ptr {pointer}, i64 {index}") if index else pointer
            shift = (width // 8 - 1 - index if self.abi in {"powerpc64", "s390x"} else index) * 8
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

    def from_scalar(self, value, scalar):
        if scalar == "u64":
            return value
        width = "i32" if scalar == "f32" else "i64"
        bits = self.value(f"bitcast {TYPES[scalar]} {value} to {width}")
        return self.value(f"zext i32 {bits} to i64") if scalar == "f32" else bits

    def to_scalar(self, value, scalar):
        if scalar == "u64":
            return value
        width = "i32" if scalar == "f32" else "i64"
        if scalar == "f32":
            value = self.value(f"trunc i64 {value} to i32")
        return self.value(f"bitcast {width} {value} to {TYPES[scalar]}")

    def box(self, value):
        return self.value(f"or i64 {value}, 18446744069414584320")

    def unbox(self, value):
        hi = self.value(f"lshr i64 {value}, 32")
        valid = self.value(f"icmp eq i64 {hi}, 4294967295")
        return self.value(f"select i1 {valid}, i64 {value}, i64 2143289344")

    def float_to_integer(self, op, value, scalar):
        width = 32 if op.endswith("32") else 64
        kind = op.removesuffix("32")
        int_type = f"i{width}"
        float_type = TYPES[scalar]
        intrinsic = f"llvm.{kind}.sat.{int_type}.{scalar}"
        self.intrinsics.add((intrinsic, int_type, (float_type,)))
        integer = self.value(f"call {int_type} @{intrinsic}({float_type} {value})")
        if self.abi == "x86_64":
            power = 1 << (width - 1)
            threshold = f"{power}.0" if scalar == "f64" else f"{float(power):.16e}"
            invalid = self.value(f"fcmp uge {float_type} {value}, {threshold}")
            integer = self.value(f"select i1 {invalid}, {int_type} {power}, {int_type} {integer}")
        elif self.abi == "riscv64":
            maximum = (1 << (width - (kind == "fptosi"))) - 1
            invalid = self.value(f"fcmp uno {float_type} {value}, {value}")
            integer = self.value(f"select i1 {invalid}, {int_type} {maximum}, {int_type} {integer}")
        if width == 32:
            extension = "sext" if self.abi == "riscv64" else "zext"
            return self.value(f"{extension} i32 {integer} to i64")
        return integer

    def floating(self, inst, args):
        op, scalar = inst.op, inst.precision
        source = inst.input_type or scalar
        integer_input = op in {"sitofp", "uitofp", "sitofp32", "uitofp32"}
        if inst.nanbox and source == "f32" and not integer_input:
            args = [self.unbox(arg) for arg in args]
        llvm_type = TYPES[scalar]
        converted = args if integer_input else [self.to_scalar(arg, source) for arg in args]
        if op in {"fptosi", "fptoui", "fptosi32", "fptoui32"}:
            return self.float_to_integer(op, converted[0], scalar)
        if op.startswith("fcmp"):
            predicate = op[5:] if op.startswith("fcmp_") else f"o{op[4:]}"
            condition = self.value(f"fcmp {predicate} {llvm_type} {', '.join(converted)}")
            return self.value(f"zext i1 {condition} to i64")
        if op == "fcopy":
            value = converted[0]
        elif op in {"fadd", "fsub", "fmul", "fdiv", "fneg"}:
            value = self.value(f"{op} {llvm_type} {', '.join(converted)}")
        elif op in {"fpext", "fptrunc"}:
            value = self.value(f"{op} {TYPES[source]} {converted[0]} to {llvm_type}")
        elif integer_input:
            operand = converted[0]
            width = "i32" if op.endswith("32") else "i64"
            if width == "i32":
                operand = self.value(f"trunc i64 {operand} to i32")
            value = self.value(f"{op.removesuffix('32')} {width} {operand} to {llvm_type}")
        else:
            suffix = scalar
            intrinsic = f"llvm.{op}.{suffix}"
            self.intrinsics.add((intrinsic, llvm_type, (llvm_type,) * len(converted)))
            params = ", ".join(f"{llvm_type} {arg}" for arg in converted)
            value = self.value(f"call {llvm_type} @{intrinsic}({params})")
        bits = self.from_scalar(value, scalar)
        if inst.nanbox and op not in {"fabs", "fneg", "fcopy"}:
            unordered = self.value(f"fcmp uno {llvm_type} {value}, {value}")
            canonical = 0x7FC00000 if scalar == "f32" else 0x7FF8000000000000
            bits = self.value(f"select i1 {unordered}, i64 {canonical}, i64 {bits}")
        return self.box(bits) if inst.nanbox and scalar == "f32" else bits

    def call(self, inst, args):
        if inst.op in {"call_indirect", "tailcall_indirect"}:
            pointer, *args = args
            callee = self.value(f"inttoptr i64 {pointer} to ptr")
        else:
            callee = f"@{inst.callee}"
        contract = inst.signature or Signature.integers(len(args))
        if self.abi == "riscv64":
            args = [self.unbox(arg) if loc.floating and loc.type == "f32" else arg
                    for arg, loc in zip(args, argument_layout(self.abi, contract), strict=True)]
        params = ", ".join(f"{TYPES[scalar]} {self.to_scalar(arg, scalar)}"
                           for arg, scalar in zip(args, contract.parameters, strict=True))
        tail = "tail " if inst.op in TAIL_CALLS else ""
        expression = f"{tail}call {TYPES[contract.result]} {callee}({params})"
        if contract.result == "void":
            self.write(expression)
            return None
        value = self.value(expression)
        if tail:
            if self.abi == "armv7" and contract.result == "u64":
                return self.value(f"and i64 {value}, 4294967295")
            return value
        bits = self.from_scalar(value, contract.result)
        return self.box(bits) if inst.nanbox and contract.result == "f32" else bits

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
        if op in {STACK_ADJUST, STACK_RESET, FRAME_ANCHOR, SAVE_REGISTER, RESTORE_REGISTER, OPAQUE_STORE, WRITE_LINK}:
            return
        if op == READ_LINK:
            # The source return address is opaque. Frame validation checks every use of this placeholder.
            self.write(f"store i64 0, ptr {self.slot(destination)}, align 8")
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
        if inst.vector:
            outputs = (destination, inst.upper) if inst.upper is not None else (destination,)
            for register, value in zip(outputs, lower_vector(self, inst.vector, args), strict=True):
                self.write(f"store i64 {value}, ptr {self.slot(register)}, align 8")
            return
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
            if op in TAIL_CALLS:
                value = self.call(inst, args)
            elif self.signature.result == "void":
                value = None
            else:
                bits = self.unbox(args[0]) if self.abi == "riscv64" and self.signature.result == "f32" else args[0]
                value = self.to_scalar(bits, self.signature.result)
            suffix = f" {value}" if value is not None else ""
            self.write(f"ret {TYPES[self.signature.result]}{suffix}")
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
        elif op in {"select", "select32"}:
            condition = self.value(f"icmp ne i64 {args[0]}, 0")
            value = self.value(f"select i1 {condition}, i64 {args[1]}, i64 {args[2]}")
            if op == "select32":
                value = self.value(f"and i64 {value}, 4294967295")
        elif op in NARROW:
            narrow = op.removesuffix("s").removesuffix("32")
            parts = [self.value(f"trunc i64 {arg} to i32") for arg in args]
            value = parts[0] if narrow == "mov" else self.binary(narrow, *parts, 32)
            extension = "sext" if op.endswith("s") else "zext"
            value = self.value(f"{extension} i32 {value} to i64")
        elif inst.precision:
            value = self.floating(inst, args)
        elif op in {"mov", "copy_lane"}:
            value = args[0]
        else:
            value = self.binary(op, *args, 64)
        if value is not None:
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")


def llvm_ir(function, names=(), data_names=(), intrinsics=None):
    local_declarations = intrinsics is None
    intrinsics = set() if local_declarations else intrinsics
    signature = function.signature or Signature.integers(len(function.arguments))
    source_signature = signature if function.source_argument_count is None else replace(
        signature, parameters=signature.parameters[:function.source_argument_count])
    blocks, labels = blocks_for(function)
    edges, reachable = control_flow(blocks, labels)
    layout = locate_stack(function.native_abi, source_signature, blocks, edges, register_effects)
    registers, undefined_spills = check_registers(function, blocks, edges, reachable)
    abstract_loads = validate_frame(function.native_abi, source_signature, blocks, edges, undefined_spills, layout,
                                    register_effects)
    refs = resolve_relocations(blocks, edges, names, data_names)
    emitter = Emitter(registers, signature, intrinsics, function.native_abi)
    params = ", ".join(f"{TYPES[scalar]} %arg{i}" for i, scalar in enumerate(signature.parameters))
    emitter.lines.extend([f"define {TYPES[signature.result]} @{function.name}({params}) {{", "entry:"])
    if layout and layout.size:
        emitter.write(f"%frame = alloca [{layout.size} x i8], align 16")
    for register in registers:
        emitter.write(f"{emitter.slot(register)} = alloca i64, align 8")
    locations = tuple(argument_layout(function.native_abi, source_signature)) if function.native_abi else ()
    locations += (None,) * (len(signature.parameters) - len(locations))
    for i, (register, scalar, loc) in enumerate(zip(function.arguments, signature.parameters, locations, strict=True)):
        bits = emitter.from_scalar(f"%arg{i}", scalar)
        if loc and loc.offset is not None:
            slot = layout.extent + layout.incoming_start + loc.offset
            pointer = emitter.value(f"getelementptr i8, ptr %frame, i64 {slot}")
            emitter.memory(f"store{loc.width}", pointer, bits)
        else:
            if loc and loc.floating and function.native_abi == "riscv64" and scalar == "f32":
                bits = emitter.box(bits)
            emitter.write(f"store i64 {bits}, ptr {emitter.slot(register)}, align 8")
    for dest, source in scalar_aliases(function).items():
        bits = emitter.value(f"and i64 {emitter.operand(source)}, 4294967295")
        emitter.write(f"store i64 {bits}, ptr {emitter.slot(dest)}, align 8")
    emitter.write("br label %b0")
    for index in reachable:
        emitter.lines.append(f"b{index}:")
        for offset, inst in enumerate(blocks[index]):
            if (index, offset) in undefined_spills:
                continue
            if (index, offset) in abstract_loads:
                emitter.write(f"store i64 0, ptr {emitter.slot(inst.destination)}, align 8")
                continue
            position = layout.slots.get((index, offset)) if layout else None
            emitter.instruction(inst, edges[index], None if position is None else layout.extent + position,
                                refs.get((index, offset)))
        if not blocks[index] or blocks[index][-1].op not in TERMINATORS:
            emitter.write(f"br label %b{edges[index][0]}")
    if any(blocks[i] and blocks[i][-1].op == "switch" and not blocks[i][-1].destination for i in reachable):
        emitter.lines.append("switch_out_of_range:")
        emitter.write("unreachable")
    declarations = intrinsic_declarations(intrinsics) if local_declarations else []
    return "\n".join([*declarations, *emitter.lines, "}", ""])

def intrinsic_declarations(intrinsics):
    return [f"declare {result} @{name}({', '.join(parameters)})"
            for name, result, parameters in sorted(intrinsics)]


def llvm_module(functions, externals=None, data_lines=(), data_names=()):
    externals = {name: Signature.integers(value) if isinstance(value, int) else value
                 for name, value in (externals or {}).items()}
    contracts = externals.copy()
    for function in functions:
        if function.name in contracts:
            raise ValueError(f"duplicate function {function.name}")
        contracts[function.name] = function.signature or Signature.integers(len(function.arguments))
    conflicts = contracts.keys() & set(data_names)
    if conflicts:
        raise ValueError(f"symbol {min(conflicts)} is both a function and data")
    declarations = [
        f"declare {TYPES[contract.result]} @{name}({', '.join(TYPES[param] for param in contract.parameters)})"
        for name, contract in externals.items()
    ]
    names = set(contracts).union(data_names)
    intrinsics = set()
    definitions = []
    for function in functions:
        caller = contracts[function.name]
        instructions = []
        for inst in function.instructions:
            if inst.op in {"call", "tailcall"}:
                callee = contracts.get(inst.callee)
                if not callee or len(callee.parameters) != len(inst.operands) or inst.signature not in (None, callee):
                    raise ValueError(f"line {inst.line}: invalid call to {inst.callee} with {len(inst.operands)} arguments")
                inst = replace(inst, signature=callee)
            if inst.op == "call" and (inst.signature.result == "void") == bool(inst.destination):
                raise ValueError(f"line {inst.line}: call result does not match destination")
            if inst.op == "ret" and len(inst.operands) != (caller.result != "void"):
                raise ValueError(f"line {inst.line}: return does not match result type")
            if inst.op in TAIL_CALLS and inst.signature and inst.signature.result != caller.result:
                raise ValueError(f"line {inst.line}: tail call result type differs from the caller")
            instructions.append(inst)
        definitions.append(llvm_ir(replace(function, instructions=instructions), names, data_names, intrinsics))
    return "\n".join([*declarations, *intrinsic_declarations(intrinsics), *data_lines, *definitions])
