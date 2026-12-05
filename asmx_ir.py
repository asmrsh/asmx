"""Control-flow and LLVM lowering shared by all assembly inputs."""

from collections import deque
from dataclasses import dataclass, replace
import re

import asmx_a64_tls as a64_tls
import asmx_arm_tls as arm_tls
import asmx_loong_tls as loong_tls
import asmx_mips_tls as mips_tls
import asmx_power_tls as power_tls
import asmx_rv_tls as rv_tls
import asmx_s390_tls as s390_tls
import asmx_sparc_reloc as sparc_reloc
import asmx_sparc_stack as sparc_stack
import asmx_sparc_tls as sparc_tls
import asmx_tls as elf_tls
import asmx_x86_tls as x86_tls
from asmx_data import Reference, llvm_name, pointer as constant_pointer
from asmx_frame import (
    CALLS, FRAME_ADDRESS, FRAME_ALIGN, FRAME_ANCHOR, FRAME_LOAD_ADDRESS, FRAME_STORE_ADDRESS, LINK, RED_ZONES, FRAME_PRESERVED_LOAD,
    LOONG_FRAME_POINTERS, FRAME_PRESERVED_STORE, OPAQUE_STORE, READ_LINK,
    RESTORE_REGISTER, S390_NILL, S390_SWITCH_SLOT, SAVE_REGISTER, STACK_ADJUST, STACK_REALIGN, STACK_RESET, WRITE_LINK,
    locate_stack, outgoing_stack_size, same_stack_objects, sparc_call_area, stack_access_size, validate_frame,
)
from asmx_os import PARAMETERS as OS_PARAMETERS, symbol
from asmx_types import (MIPS_O32, SPARC_ABIS, MIPS_ABIS, POWER_ABIS, RISCV_ABIS, Signature, TYPES, VECTOR_TYPES, WIDE_VECTOR_TYPES,
                        argument_layout, mips_argument_slots, register_words, rv32_pair, stack_word_size, x86_stack_alignment)
from asmx_vector import VectorOperation, bit_halves, lower_vector, portable_halves, vector
from asmx_x87 import EVAL as X87_EVAL, RESULTS as X87_RESULTS, TYPE as X87_TYPE, validate_depth as validate_x87_depth

IDENT = r"[A-Za-z_][A-Za-z_0-9]*"
LABEL = rf"(?:{IDENT}|\.[A-Za-z_][A-Za-z_0-9.$]*)"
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
RISCV_DIVISION = {"div": "sdiv", "divu": "udiv", "rem": "srem", "remu": "urem"}
# A None result selects the original dividend on a zero divisor.
DIVISION_BY_ZERO = {"zero": (0, 0), "riscv": (-1, None), "dividend": (None, 0)}
TOTAL_DIVISION = {
    **{f"{op}_total{width}": (op, width, "zext", "zero") for op in ("sdiv", "udiv") for width in (32, 64)},
    **{f"rv32_{op}": (operator, 32, "zext", "riscv") for op, operator in RISCV_DIVISION.items()},
    **{f"rv64_{op}": (operator, 64, "zext", "riscv") for op, operator in RISCV_DIVISION.items()},
    **{f"rv64_{op}w": (operator, 32, "sext", "riscv") for op, operator in RISCV_DIVISION.items()},
    **{f"power_{op}{width}": (op, width, "sext" if op.startswith("s") else "zext", "zero")
       for op in ("sdiv", "udiv", "srem", "urem") for width in (32, 64)},
    **{f"loong_{op}{width}": (op, width, "sext", "dividend")
       for op in ("sdiv", "udiv", "srem", "urem") for width in (32, 64)},
}
MIPS_DIVMOD = {f"mips_{prefix}divmod{width}": (prefix, width)
               for prefix in ("s", "u") for width in (32, 64)}
HIGH_PRODUCT = {"mul_hi_signed": (True, True), "mul_hi_unsigned": (False, False),
                "mul_hi_signed_unsigned": (True, False)}
TAIL_CALLS = {"tailcall", "tailcall_indirect"}
TERMINATORS = {"ret", "jmp", "br", "brz", "switch", "os_exit", "trap"} | TAIL_CALLS
I386_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | {"i386_gp"}
ARM_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | arm_tls.OPAQUE
A64_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | a64_tls.OPAQUE
RV_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | rv_tls.OPAQUE
LOONG_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | loong_tls.OPAQUE
S390_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | s390_tls.OPAQUE
POWER_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | power_tls.OPAQUE
MIPS_O32_DISPLACEMENT = {"mips_o32_gp_disp_hi", "mips_o32_gp_disp"}
MIPS_OPAQUE_RELOCATIONS = elf_tls.OPAQUE | mips_tls.OPAQUE | {
    "mips_gp", "mips_got_page", "mips_got_hi", "mips_call_hi",
} | MIPS_O32_DISPLACEMENT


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
    propagate_undefined: bool = False
    source_argument_count: int | None = None
    extra_outputs: tuple[str, ...] = ()
    source_call_signature: Signature | None = None
    source_stack_size: int | None = None
    reference_delta: int = 0
    bytewise: bool = False
    x87_result: bool = False
    clobbers: tuple[str, ...] = ()
    ordering: str | None = None
    register_slice: tuple[int, int] | None = None
    atomic_offset: int = 0
    atomic_indexed: bool = False
    atomic_stack: bool = False
    atomic_reverse_endian: bool = False

    @property
    def outputs(self):
        return ((self.destination,) if self.destination else ()) + ((self.upper,) if self.upper else ()) + self.extra_outputs


def pack_word_pair(line, low, high, destination):
    upper = destination + "_upper"
    return [
        Instruction(line, "mov32", destination, (low,)),
        Instruction(line, "shl", upper, (high, 32)),
        Instruction(line, "or", destination, (destination, upper)),
    ]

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
    internal: bool = False
    hidden: bool = False
    weak: bool = False
    x87_return: bool = False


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
            edges[index] = () if last and last.op in (TAIL_CALLS | {"ret", "os_exit", "trap"}) else (following,)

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
    if inst.op in {"undef", "reloc_high", FRAME_ANCHOR, FRAME_ALIGN, FRAME_LOAD_ADDRESS, RESTORE_REGISTER}:
        return (), (inst.destination, *inst.clobbers)
    return inst.outputs, inst.clobbers


def bind_loong_exclusive_pairs(blocks, reachable):
    if not any(inst.op == "exclusive_store" and inst.alignment == 16
               for index in reachable for inst in blocks[index]):
        return
    for index in reachable:
        block = blocks[index]
        for offset, load in enumerate(block):
            if load.op != "exclusive_load" or load.alignment != 8 or load.atomic_offset:
                continue
            following = offset + 1
            # Clang inserts an acquire DBAR before reading the high word.
            if following < len(block) and block[following].op == "fence":
                following += 1
            if following >= len(block):
                continue
            high = block[following]
            if high.op != "load64" or high.operands != (load.operands[0], 8):
                continue
            upper = f"$loong_pair_high_{load.line}"
            block[offset] = replace(load, upper=upper, alignment=16)
            block[following] = replace(high, op="mov", operands=(upper,))


def bind_exclusive_memory(blocks, edges, reachable, abi):
    loong = abi == "loongarch64"
    power32 = abi == "powerpc"
    power = power32 or abi in POWER_ABIS
    if loong:
        bind_loong_exclusive_pairs(blocks, reachable)
    architecture = "LoongArch" if loong else "PowerPC32" if power32 else "PowerPC64" if power else "AArch64"
    loads = {inst.line: inst for index in reachable for inst in blocks[index] if inst.op == "exclusive_load"}
    pure = BINARY | NARROW | {"mov", "select", "select32", "undef", "br", "brz", "jmp"}
    if loong or power:
        pure.add("fence")
    if power:
        pure.update(("read_part", "write_part"))
    if power32:
        pure.update(("i386_add", "i386_sub"))

    def address_key(inst):
        count = 2 if inst.atomic_indexed else 1
        return inst.operands[:count], inst.atomic_offset, inst.alignment

    origins = {}
    if power:
        for load in loads.values():
            origins.setdefault(load.alignment, load.line)

    def snapshots(load):
        origin = origins[load.alignment] if power else load.line
        first = f"$exclusive_{origin}"
        return (first, first + "_high") if load.upper is not None else (first,)

    def saved_address(load):
        return (f"$exclusive_address_{origins[load.alignment]}",) if power else ()

    def step(state, inst):
        if inst.op == "exclusive_load":
            return {None} if not power and set(inst.operands) & set(inst.outputs) else {inst.line}
        if power and inst.op.startswith(("frame_load", "frame_store")):
            # The source frame is validated and is private to the translated call.
            return state
        if inst.op not in pure:
            return {None}
        if power:
            # The indexed address actually seen by the load is saved and
            # checked at the store, even if the compiler reloads the pointer.
            return state
        writes, kills = register_effects(inst)
        if writes or kills:
            changed = set(writes) | set(kills)
            return {None if line is not None and changed.intersection(loads[line].operands) else line for line in state}
        return state

    incoming = [set() for _ in blocks]
    incoming[0].add(None)
    pending = deque([0])
    while pending:
        index = pending.popleft()
        state = incoming[index]
        for inst in blocks[index]:
            state = step(state, inst)
        for successor in edges[index]:
            # A backward edge must re-establish the reservation.
            outgoing = state if successor > index or power else {None}
            if not outgoing.issubset(incoming[successor]):
                incoming[successor].update(outgoing)
                pending.append(successor)

    paired = set()
    for index in reachable:
        state = incoming[index]
        for offset, inst in enumerate(blocks[index]):
            next_state = step(state, inst)
            if inst.op == "exclusive_load":
                op = "atomic_load_pair" if inst.upper is not None else "atomic_load"
                # A compare failure may branch away before the release store.
                ordering = "seq_cst" if inst.ordering == "acquire" else inst.ordering
                blocks[index][offset] = replace(inst, op=op, extra_outputs=(*snapshots(inst), *saved_address(inst)),
                                                ordering=ordering)
            elif inst.op == "exclusive_store":
                if not state or None in state or not power and len(state) != 1:
                    requirement = "a reaching exclusive load on every path" if power else "one dominating exclusive load"
                    raise ValueError(f"line {inst.line}: {architecture} exclusive store requires {requirement}")
                line = min(state)
                load = loads[line]
                observed = snapshots(load)
                address, _, _ = address_key(inst)
                values = inst.operands[len(address):]
                compatible = (all(loads[site].alignment == inst.alignment for site in state) if power
                              else address_key(load) == address_key(inst))
                if not compatible or len(values) != len(observed):
                    raise ValueError(f"line {inst.line}: {architecture} exclusive address or width differs from the load")
                paired.update(state)
                ordering = "seq_cst" if load.ordering == "acquire" and inst.ordering == "release" else inst.ordering
                op = "atomic_try_store_pair" if len(values) == 2 else "atomic_try_store"
                blocks[index][offset] = replace(inst, op=op, operands=(*address, *saved_address(load), *observed, *values),
                                                ordering=ordering)
            elif inst.op == "exclusive_clear":
                blocks[index][offset] = replace(inst, op="exclusive_end")
            state = next_state
    if unused := loads.keys() - paired:
        raise ValueError(f"line {min(unused)}: {architecture} exclusive load has no verified store")


def scalar_aliases(function):
    if function.native_abi not in {"x86_64", "i386"}:
        return {}
    return {reg.removesuffix("_lo") + "_f32": reg
            for reg in function.arguments if reg.startswith("xmm") and reg.endswith("_lo")}


def register_parts(reg, start=0, width=None):
    condition = re.fullmatch(r"(?:\$power_fp_)?cr[0-7]", reg)
    unit = 1 if condition else 8
    width = width if width is not None else 4 if condition else 64
    return {f"$defined_part_{reg}_{part}" for part in range(start // unit, (start + width) // unit)}


def update_initialized(state, inst, opaque, partial_registers):
    if inst.op == "write_part" or inst.op == S390_NILL and inst.register_slice:
        reg = inst.destination
        state.update(register_parts(reg, *inst.register_slice))
        if partial_registers[reg] <= state:
            state.add(reg)
        state.update(inst.extra_outputs)
        state.difference_update(inst.clobbers)
        return
    if opaque and (inst.op == FRAME_PRESERVED_LOAD or inst.propagate_undefined and inst.op.startswith("frame_load")):
        writes, _ = register_effects(inst)
        kills, writes = writes, ()
    # A whole-register move can copy an indeterminate lane without reading it as a scalar.
    elif (inst.op == "copy_lane" or inst.propagate_undefined) and any(
            isinstance(value, str) and value not in state for value in inst.operands):
        writes, kills = register_effects(inst)
        kills, writes = (*writes, *kills), ()
    else:
        writes, kills = register_effects(inst)
    state.update(writes)
    state.difference_update(kills)
    for reg in writes:
        if reg in partial_registers:
            state.update(partial_registers[reg])
    for reg in kills:
        if reg in partial_registers:
            state.difference_update(partial_registers[reg])


def check_registers(function, blocks, edges, reachable, arguments, opaque=(), stack_slots=()):
    """Use intersection at joins to require an initialized value on every path."""
    entry_registers = {reg for parts in arguments for reg in parts} | scalar_aliases(function).keys()
    registers = set(entry_registers)
    sliced = {inst.destination if inst.op == "write_part" else inst.operands[0]
              for index in reachable for inst in blocks[index] if inst.register_slice}
    partial_registers = {}
    for reg in sliced:
        arm_word = function.native_abi == "armv7" and re.fullmatch(r"s[0-9]+|\$d[0-9]+_(?:low|high)", reg)
        partial_registers[reg] = register_parts(reg, width=32 if arm_word else None)
    entry = entry_registers.union(*(parts for reg, parts in partial_registers.items() if reg in entry_registers))
    predecessors = {index: [] for index in reachable}
    for index in reachable:
        for inst in blocks[index]:
            writes, _ = register_effects(inst)
            registers.update(writes)
        for successor in edges[index]:
            predecessors[successor].append(index)

    top = registers.union(*partial_registers.values())
    initialized = {index: top.copy() for index in reachable}
    exits = {index: top.copy() for index in reachable}
    changed = True
    while changed:
        changed = False
        for index in reachable:
            incoming = [exits[pred] for pred in predecessors[index]]
            if index == 0:
                incoming.append(entry)
            state = set.intersection(*incoming)
            initialized[index] = state.copy()
            for offset, inst in enumerate(blocks[index]):
                update_initialized(state, inst, (index, offset) in opaque, partial_registers)
            if state != exits[index]:
                exits[index] = state
                changed = True

    undefined_spills = set()
    for index in reachable:
        state = initialized[index]
        for offset, inst in enumerate(blocks[index]):
            missing = next((value for value in inst.operands if isinstance(value, str) and value not in state), None)
            if (missing and inst.register_slice and inst.op in {"read_part", S390_NILL}
                    and register_parts(missing, *inst.register_slice) <= state):
                missing = None
            if inst.op in LOONG_FRAME_POINTERS and (index, offset) in stack_slots:
                missing = None
            if missing is not None:
                spills_register = inst.op.startswith("frame_store") and not inst.vector
                if inst.op != "copy_lane" and not inst.propagate_undefined and not spills_register:
                    raise ValueError(f"line {inst.line}: read of undefined register {missing}")
                undefined_spills.add((index, offset))
            update_initialized(state, inst, (index, offset) in opaque, partial_registers)
    return dict(zip(sorted(registers), range(len(registers)))), undefined_spills


def stack_relocation(abi, layout, key, inst, tags):
    """Track opaque GOT bases in private, fixed-size stack slots."""
    op = inst.op
    word = stack_word_size(abi)
    load, store = f"frame_load{8 * word}", f"frame_store{8 * word}"
    opaque_kinds = {"i386": I386_OPAQUE_RELOCATIONS, "x86_64": elf_tls.OPAQUE,
                    "aarch64": A64_OPAQUE_RELOCATIONS, **dict.fromkeys(RISCV_ABIS, RV_OPAQUE_RELOCATIONS),
                    "armv7": ARM_OPAQUE_RELOCATIONS,
                    "loongarch64": LOONG_OPAQUE_RELOCATIONS, "s390x": S390_OPAQUE_RELOCATIONS,
                    "powerpc": {"power32_absolute_high"},
                    "powerpc64": POWER_OPAQUE_RELOCATIONS, "powerpc64le": POWER_OPAQUE_RELOCATIONS,
                    **dict.fromkeys(SPARC_ABIS, sparc_reloc.OPAQUE),
                    **dict.fromkeys(MIPS_ABIS | MIPS_O32, MIPS_OPAQUE_RELOCATIONS)}.get(abi, ())
    if key in layout.slots:
        start = layout.slots[key]
        if op in {load, RESTORE_REGISTER, FRAME_PRESERVED_LOAD} and (ref := tags.get(start)):
            if inst.destination == LINK:
                raise ValueError(f"line {inst.line}: the source return address cannot be restored from an opaque relocation")
            if ref.kind in arm_tls.CONCRETE:
                return ref, None
            return ref, Instruction(inst.line, "reloc_high", inst.destination, reference=ref)
        if op != SAVE_REGISTER and not inst.atomic_stack and not op.startswith("frame_store"):
            return None, None
        width = stack_access_size(inst, word)
        for address in tuple(tags):
            if isinstance(address, int) and start < address + word and address < start + width:
                if inst.atomic_stack and op != "atomic_store_pair":
                    raise ValueError(f"line {inst.line}: atomic stack access reads an opaque source relocation")
                del tags[address]
        if op in {store, SAVE_REGISTER, FRAME_PRESERVED_STORE} and start < 0:
            source = inst.destination if op == SAVE_REGISTER else inst.operands[1]
            if ref := tags.get(source):
                if ref.kind in opaque_kinds:
                    tags[start] = ref
                    return None, Instruction(inst.line, OPAQUE_STORE, "", (inst.operands[0],), basis=inst.basis)
                if abi == "armv7" and ref.kind in arm_tls.CONCRETE:
                    tags[start] = ref
    elif op in CALLS or op in {STACK_ADJUST, STACK_RESET, STACK_REALIGN}:
        sp = -layout.depths[key]
        start = sp - RED_ZONES.get(abi, 0)
        end = start
        if op in CALLS:
            outgoing = outgoing_stack_size(abi, inst)
            end = sp + outgoing
            if abi in {"powerpc64", "powerpc64le"}:
                end += 96 if outgoing else 32
            elif abi in SPARC_ABIS:
                end += sparc_call_area(inst, abi)
        for address in tuple(tags):
            if isinstance(address, int) and address < end and (op not in CALLS or start < address + word):
                del tags[address]
    return None, None


def resolve_relocations(blocks, edges, names, data_names, relocation_frame=None, tls_names=()):
    """Check that an architecture-specific low relocation uses its matching high part."""
    mips_calls = {"mips_call16", "mips_call_hi"}
    mips_got = {"mips_got_disp", "mips_got_hi"} | mips_calls
    mips_addresses = {"mips_abs", "mips_got_page"} | mips_got
    i386_based = {"i386_got", "i386_gotoff", "i386_gotoff_indexed", "i386_plt", "i386_switch"}
    resolved = {}
    opaque = {}
    abi = relocation_frame[0] if relocation_frame else None
    pointers = {"loongarch64": (loong_tls.TP_REGISTER, elf_tls.TP),
                **dict.fromkeys(SPARC_ABIS, (sparc_tls.TP_REGISTER, sparc_tls.TP))}
    initial = {}
    if abi in pointers:
        register, kind = pointers[abi]
        initial[register] = Reference("", kind=kind)
    entry = {0: initial}
    pending = [0]
    while pending:
        block = pending.pop()
        tags = entry[block].copy()
        for index, inst in enumerate(blocks[block]):
            address = None
            produced = None
            if relocation_frame:
                key = block, index
                address, rewrite = stack_relocation(*relocation_frame, key, inst, tags)
                if rewrite:
                    opaque[key] = rewrite
                else:
                    opaque.pop(key, None)
            if inst.op.startswith("arm_tls_"):
                inst, arm_address = arm_tls.lower_data_access(inst, tags)
                if arm_address is not None:
                    address = arm_address
                opaque[block, index] = inst
            address_add = inst.op in {"i386_register_add", "i386_addr"} or (
                inst.op == "add" and abi in MIPS_ABIS | {"x86_64", "aarch64", "riscv64", "powerpc64", "powerpc64le"}
                or abi in {"riscv32"} | MIPS_O32 and inst.op == "i386_add")
            if address_add and all(isinstance(value, str) for value in inst.operands):
                left, right = (tags.get(operand) for operand in inst.operands)
                ref = elf_tls.materialized_sum(left, right)
                if not ref and abi in MIPS_ABIS | MIPS_O32:
                    ref = mips_tls.join_high(left, right)
                if not ref and abi in MIPS_O32 and left and right:
                    if left.kind == "mips_o32_gp_disp" and right.kind == "mips_entry":
                        ref = replace(right, kind="mips_gp")
                    elif right.kind == "mips_o32_gp_disp" and left.kind == "mips_entry":
                        ref = replace(left, kind="mips_gp")
                if ref:
                    op = "reloc_high" if ref.kind in MIPS_OPAQUE_RELOCATIONS else "data_addr"
                    inst = replace(inst, op=op, operands=(), extra_outputs=(), reference=ref)
                    opaque[block, index] = inst
            if inst.op == "load64" and abi == "aarch64" and inst.operands[1] == 0:
                descriptor = tags.get(inst.operands[0])
                if descriptor and descriptor.kind == elf_tls.DESC:
                    entry_ref = replace(descriptor, kind=a64_tls.ENTRY)
                    inst = replace(inst, op="reloc_high", operands=(), reference=entry_ref)
                    opaque[block, index] = inst
            if abi == "loongarch64" and (ref := loong_tls.plain_address(inst, tags)):
                op = "data_addr" if ref.kind == elf_tls.DIRECT else "reloc_high"
                inst = replace(inst, op=op, operands=(), reference=ref)
                opaque[block, index] = inst
            if abi == "s390x" and (ref := s390_tls.plain_address(inst, tags)):
                op = "data_addr" if ref.kind == elf_tls.DIRECT else "reloc_high"
                inst = replace(inst, op=op, operands=(), reference=ref, extra_outputs=(), clobbers=inst.extra_outputs)
                opaque[block, index] = inst
            if abi in SPARC_ABIS:
                resolved.pop((block, index), None)
                lowered = sparc_reloc.resolve(inst, tags, abi)
                if lowered is not inst:
                    inst = lowered
                    opaque[block, index] = inst
            if inst.reference:
                if abi in RISCV_ABIS and (low := rv_tls.pc_relative_low(
                        inst, tags.get(inst.basis), 32 if abi == "riscv32" else 64)):
                    inst = replace(inst, op="reloc_high", reference=low, basis=None)
                    opaque[block, index] = inst
                ref = inst.reference
                tls = ref.kind.startswith(elf_tls.PREFIX)
                if tls:
                    resolve = x86_tls.resolve
                    if ref.kind.startswith(arm_tls.ARM_PREFIX):
                        resolve = arm_tls.resolve
                    elif ref.kind.startswith(a64_tls.A64_PREFIX):
                        resolve = a64_tls.resolve
                    elif ref.kind.startswith(rv_tls.RV_PREFIX):
                        resolve = rv_tls.resolve
                    elif ref.kind.startswith(loong_tls.LOONG_PREFIX):
                        resolve = loong_tls.resolve
                    elif ref.kind.startswith(s390_tls.S390_PREFIX):
                        resolve = s390_tls.resolve
                    elif ref.kind.startswith(power_tls.POWER_PREFIX):
                        resolve = power_tls.resolve
                    if ref.kind.startswith(mips_tls.MIPS_PREFIX):
                        ref, produced = mips_tls.resolve(inst, tags, abi)
                    else:
                        ref, produced = resolve(inst, tags)
                    if produced and inst.op != "reloc_high":
                        inst = replace(inst, op="reloc_high", reference=produced, basis=None)
                        opaque[block, index] = inst
                elif inst.basis:
                    high = tags.get(inst.basis)
                    got_base = (ref.kind in {"mips_got_disp", "mips_call16"}
                                or ref.kind in {"mips_got_page", "mips_got_hi", "mips_call_hi"}
                                and inst.op == "reloc_high")
                    if ref.kind in i386_based:
                        got_base = True
                        ok = high and high.kind == "i386_gp"
                    elif ref.kind == "rv_low":
                        ok = high and high.kind in {"rv_page", "rv_got"} and ref.anchor in (high.anchor or ())
                    elif ref.kind == "mips_o32_gp_disp":
                        ok = high and high.kind == "mips_o32_gp_disp_hi"
                        if ok:
                            produced = ref
                    elif got_base:
                        ok = high and high.kind == "mips_gp"
                    else:
                        o32_local = abi in MIPS_O32 and ref.kind == "mips_abs" and high and high.kind == "mips_got_page"
                        ok = (high and (ref.symbol, ref.offset) == (high.symbol, high.offset)
                              and (ref.kind == high.kind or o32_local))
                        if ok and ref.kind == "power_toc_slot":
                            ok = ref.anchor == high.anchor
                    if not ok:
                        raise ValueError(f"line {inst.line}: low relocation has no matching high part for {inst.basis}")
                    if not got_base and produced is None:
                        ref = high
                virtual_tls = tls and (ref.kind == elf_tls.TP
                                       or abi in {"i386", "x86_64"} and x86_tls.module_descriptor(ref)
                                       or abi == "armv7" and ref.kind in {arm_tls.GOT_POOL, arm_tls.GOT_BASE}
                                       or abi == "loongarch64" and loong_tls.resolver_symbol(ref)
                                       or abi == "s390x" and s390_tls.virtual(ref)
                                       or abi in MIPS_ABIS | MIPS_O32 and mips_tls.virtual(ref))
                virtual = virtual_tls or ref.kind in MIPS_O32_DISPLACEMENT
                virtual = virtual or abi in SPARC_ABIS and sparc_reloc.virtual(inst)
                if not virtual and ref.symbol not in names:
                    raise ValueError(f"line {inst.line}: no definition or declaration for symbol {ref.symbol}")
                thread_local = tls or ref.kind in sparc_tls.SYMBOLIC
                if not virtual and (ref.symbol in tls_names) != thread_local:
                    raise ValueError(f"line {inst.line}: incompatible thread-local relocation for {ref.symbol}")
                if ref.kind in mips_got and ref.offset:
                    raise ValueError(f"line {inst.line}: MIPS global GOT requires an unadjusted symbol")
                if ref.kind == "i386_got" and ref.offset:
                    raise ValueError(f"line {inst.line}: i386 GOT requires an unadjusted symbol")
                if ref.kind in mips_calls and ref.symbol in data_names:
                    raise ValueError(f"line {inst.line}: MIPS call relocation requires a function symbol")
                if inst.op not in {"reloc_high", "reloc_check"}:
                    got = ref.kind in {"arm_got", "rv_got", "loong_got"}
                    if got and (inst.op != ("data_load32" if abi == "riscv32" else "data_load64") or ref.offset):
                        raise ValueError(f"line {inst.line}: GOT relocation must load a full address")
                    if ref.symbol not in data_names:
                        if inst.op != "data_addr" and not got:
                            raise ValueError(f"line {inst.line}: memory access to non-data symbol {ref.symbol}")
                        if ref.offset:
                            raise ValueError(f"line {inst.line}: address cannot point inside a translated function")
                    # Vector chunks share the encoded relocation before applying their byte offsets.
                    resolved[block, index] = replace(ref, offset=ref.offset + inst.reference_delta) if inst.reference_delta else ref
                    if abi == "armv7" and inst.op == "data_addr" and ref.kind in {elf_tls.DIRECT, elf_tls.INDEXED}:
                        address = arm_tls.POINTER_VALUE
                    if inst.op == "data_addr" and ref.kind in mips_addresses and ref.symbol not in data_names:
                        address = replace(ref, kind="mips_code_address")
            if inst.op == "mov":
                source = tags.get(inst.operands[0])
                if source and source.kind in {"mips_code_address"} | arm_tls.CONCRETE:
                    address = source
                elif source and source.kind in (I386_OPAQUE_RELOCATIONS | a64_tls.OPAQUE | rv_tls.OPAQUE
                                                | loong_tls.OPAQUE | s390_tls.OPAQUE | power_tls.OPAQUE
                                                | MIPS_OPAQUE_RELOCATIONS | arm_tls.OPAQUE | sparc_reloc.OPAQUE | {"power32_absolute_high"}):
                    address = source
                    opaque[block, index] = replace(inst, op="reloc_high", operands=(), basis=None, reference=source)
            writes, kills = register_effects(inst)
            for register in (*writes, *kills):
                tags.pop(register, None)
            if inst.op == "reloc_high":
                tags[inst.destination] = produced or inst.reference
            elif address:
                tags[inst.destination] = address
        for successor in edges[block]:
            previous = entry.get(successor)
            joined = tags.copy() if previous is None else {
                register: tag for register, tag in previous.items() if tags.get(register) == tag
            }
            if joined != previous:
                entry[successor] = joined
                pending.append(successor)
    for (block, index), inst in opaque.items():
        blocks[block][index] = inst
        if inst.op == "reloc_high":
            relocation_frame[1].slots.pop((block, index), None)
    return resolved


def abi_type(kind, vector_abi):
    return "i128" if vector_abi in {"riscv64", "loongarch64"} and register_words(kind) == 2 else TYPES[kind]


WIDE_ALIGNMENT = {"aarch64": 16, "loongarch64": 32, "riscv64": 32, "s390x": 8, "powerpc64le": 32, "powerpc64": 32}


def indirect_align(kind, vector_abi):
    return WIDE_ALIGNMENT.get(vector_abi) if kind in WIDE_VECTOR_TYPES else None


def scalar_extension(kind, abi):
    if kind == "u32":
        if abi in MIPS_ABIS | {"riscv64", "loongarch64"}:
            return "signext"
        if abi in {"s390x", "powerpc64", "powerpc64le", "sparcv9"}:
            return "zeroext"
    return ""


def abi_parameter(kind, vector_abi):
    align = indirect_align(kind, vector_abi)
    if align:
        return f"ptr align {align}"
    parameter = abi_type(kind, vector_abi)
    extension = scalar_extension(kind, vector_abi)
    return f"{parameter} {extension}" if extension else parameter


def abi_result(kind, vector_abi):
    if vector_abi in MIPS_ABIS and kind in VECTOR_TYPES:
        return "inreg { i64, i64 }", None
    align = indirect_align(kind, vector_abi)
    if align:
        return "void", f"ptr sret({TYPES[kind]}) align {align}"
    result = abi_type(kind, vector_abi)
    extension = scalar_extension(kind, vector_abi)
    return (f"{extension} {result}" if extension else result), None


def abi_header(signature, vector_abi, named=False):
    result, hidden = abi_result(signature.result, vector_abi)
    params = [f"{hidden} %wide_result" if named else hidden] if hidden else []
    slots = mips_argument_slots(signature) if vector_abi in MIPS_ABIS else range(len(signature.parameters))
    next_slot = 0
    for index, (slot, kind) in enumerate(zip(slots, signature.parameters)):
        if slot > next_slot:
            params.append(f"i64 %padding{slot}" if named else "i64")
        if vector_abi in MIPS_ABIS and kind in VECTOR_TYPES:
            params.extend(f"i64 inreg %arg{index}_{word}" if named else "i64 inreg" for word in range(2))
            next_slot = slot + 2
            continue
        param = abi_parameter(kind, vector_abi)
        params.append(f"{param} %arg{index}" if named else param)
        next_slot = slot + 1
    return result, ", ".join(params)


class Emitter:
    def __init__(self, registers, signature, intrinsics, abi, vector_abi, x87_return=False, x87_entries=()):
        self.registers = registers
        self.signature = signature
        self.abi = abi
        self.vector_abi = vector_abi
        self.x87_return = x87_return
        self.x87_entries = x87_entries
        self.intrinsics = intrinsics
        self.lines = []
        self.allocations = []
        self.next_id = 0
        self.endian_checked = False
        self.frame_high_words = {}

    def write(self, line):
        self.lines.append(f"  {line}")

    def value(self, expression):
        name = f"%v{self.next_id}"
        self.next_id += 1
        self.write(f"{name} = {expression}")
        return name

    def slot(self, register):
        return f"%r{self.registers[register]}"

    def abi_buffer(self, kind, align):
        name = f"%wide{len(self.allocations)}"
        self.allocations.append(f"  {name} = alloca {TYPES[kind]}, align {align}")
        return name

    def allocate_frame_high_words(self, blocks, layout, incoming=()):
        # Private source bytes keep their 4-byte layout. A separate word
        # retains the upper part of a target pointer across a source spill.
        reads, writes = set(), set(incoming)
        for (block, offset), position in layout.slots.items():
            if self.abi != "armv7" and position >= 0 and position not in incoming:
                continue
            inst = blocks[block][offset]
            if inst.precision == "f64":
                continue
            op = inst.op
            if op in {"frame_load32", FRAME_PRESERVED_LOAD}:
                reads.add(position)
            elif op in {"frame_store32", FRAME_PRESERVED_STORE}:
                writes.add(position)
        for position in sorted(reads & writes):
            offset = position + layout.extent
            name = f"%frame_high{offset}"
            self.frame_high_words[offset] = name
            self.write(f"{name} = alloca i64, align 8")
            self.write(f"store i64 0, ptr {name}, align 8")

    def update_frame_high_words(self, offset, operation, value):
        width = int(operation.removeprefix("store")) // 8
        for position, name in self.frame_high_words.items():
            if position < offset + width and offset < position + 4:
                high = (self.value(f"and i64 {value}, 18446744069414584320")
                        if position == offset and width == 4 else "0")
                self.write(f"store i64 {high}, ptr {name}, align 8")

    def operand(self, operand):
        if isinstance(operand, int):
            return str(operand & MASK)
        return self.value(f"load i64, ptr {self.slot(operand)}, align 8")

    def multiply_high_on_32bit(self, left, right, signed_left, signed_right):
        mask = (1 << 32) - 1
        a0 = self.value(f"and i64 {left}, {mask}")
        a1 = self.value(f"lshr i64 {left}, 32")
        b0 = self.value(f"and i64 {right}, {mask}")
        b1 = self.value(f"lshr i64 {right}, 32")
        low_product = self.value(f"mul i64 {a0}, {b0}")
        low_carry = self.value(f"lshr i64 {low_product}, 32")
        middle_product = self.value(f"mul i64 {a1}, {b0}")
        middle = self.value(f"add i64 {middle_product}, {low_carry}")
        middle_low = self.value(f"and i64 {middle}, {mask}")
        middle_high = self.value(f"lshr i64 {middle}, 32")
        cross = self.value(f"mul i64 {a0}, {b1}")
        cross = self.value(f"add i64 {cross}, {middle_low}")
        cross_carry = self.value(f"lshr i64 {cross}, 32")
        high_product = self.value(f"mul i64 {a1}, {b1}")
        intermediate = self.value(f"add i64 {high_product}, {middle_high}")
        result = self.value(f"add i64 {intermediate}, {cross_carry}")
        if signed_left:
            left_mask = self.value(f"ashr i64 {left}, 63")
            correction = self.value(f"and i64 {left_mask}, {right}")
            result = self.value(f"sub i64 {result}, {correction}")
        if signed_right:
            right_mask = self.value(f"ashr i64 {right}, 63")
            correction = self.value(f"and i64 {right_mask}, {left}")
            result = self.value(f"sub i64 {result}, {correction}")
        return result

    def total_division(self, op, width, extension, zero_policy, dividend, divisor):
        kind = f"i{width}"
        if width == 32:
            dividend, divisor = (self.value(f"trunc i64 {value} to i32") for value in (dividend, divisor))
        zero = self.value(f"icmp eq {kind} {divisor}, 0")
        substitute = zero
        if op.startswith("s"):
            minimum = self.value(f"icmp eq {kind} {dividend}, {-(1 << (width - 1))}")
            minus_one = self.value(f"icmp eq {kind} {divisor}, -1")
            overflow = self.value(f"and i1 {minimum}, {minus_one}")
            substitute = self.value(f"or i1 {zero}, {overflow}")
        safe = self.value(f"select i1 {substitute}, {kind} 1, {kind} {divisor}")
        value = self.value(f"{op} {kind} {dividend}, {safe}")
        fallback = DIVISION_BY_ZERO[zero_policy][op.endswith("rem")]
        on_zero = dividend if fallback is None else fallback
        result = self.value(f"select i1 {zero}, {kind} {on_zero}, {kind} {value}")
        return result if width == 64 else self.value(f"{extension} i32 {result} to i64")

    def binary(self, op, left, right, width):
        if op in HIGH_PRODUCT:
            signed_left, signed_right = HIGH_PRODUCT[op]
            if self.vector_abi == "thumbv7" or stack_word_size(self.vector_abi) == 4:
                return self.multiply_high_on_32bit(left, right, signed_left, signed_right)
            a = self.value(f"{'sext' if signed_left else 'zext'} i64 {left} to i128")
            b = self.value(f"{'sext' if signed_right else 'zext'} i64 {right} to i128")
            product = self.value(f"mul i128 {a}, {b}")
            high = self.value(f"lshr i128 {product}, 64")
            return self.value(f"trunc i128 {high} to i64")
        if op in COMPARE:
            result = self.value(f"icmp {op} i{width} {left}, {right}")
            return self.value(f"zext i1 {result} to i64")
        if op in SHIFTS:
            right = self.value(f"and i{width} {right}, {width - 1}")
        return self.value(f"{op} i{width} {left}, {right}")

    def parallel_bits(self, operation, value, mask):
        # The sparse bit advances through the set bits of the mask in ascending order.
        serial = self.next_id
        self.next_id += 1
        start, loop, step, done = (f"bits_{block}_{serial}" for block in ("start", "loop", "step", "done"))
        next_mask, next_dense, next_result = (f"%bits_{part}_{serial}" for part in ("mask", "dense", "result"))
        self.write(f"br label %{start}")
        self.lines.append(f"{start}:")
        self.write(f"br label %{loop}")
        self.lines.append(f"{loop}:")
        remaining = self.value(f"phi i64 [ {mask}, %{start} ], [ {next_mask}, %{step} ]")
        dense = self.value(f"phi i64 [ 1, %{start} ], [ {next_dense}, %{step} ]")
        result = self.value(f"phi i64 [ 0, %{start} ], [ {next_result}, %{step} ]")
        empty = self.value(f"icmp eq i64 {remaining}, 0")
        self.write(f"br i1 {empty}, label %{done}, label %{step}")
        self.lines.append(f"{step}:")
        negated = self.value(f"sub i64 0, {remaining}")
        sparse = self.value(f"and i64 {remaining}, {negated}")
        source, dest = (dense, sparse) if operation == "bit_deposit" else (sparse, dense)
        bit = self.value(f"and i64 {value}, {source}")
        nonzero = self.value(f"icmp ne i64 {bit}, 0")
        chosen = self.value(f"select i1 {nonzero}, i64 {dest}, i64 0")
        self.write(f"{next_result} = or i64 {result}, {chosen}")
        self.write(f"{next_mask} = xor i64 {remaining}, {sparse}")
        self.write(f"{next_dense} = shl i64 {dense}, 1")
        self.write(f"br label %{loop}")
        self.lines.append(f"{done}:")
        return result

    def split_word_pair(self, value):
        return (self.value(f"and i64 {value}, 4294967295"),
                self.value(f"lshr i64 {value}, 32"))

    def rv32_integer(self, op, left, right):
        a, b = (self.value(f"trunc i64 {value} to i32") for value in (left, right))
        if op in COMPARE:
            return self.binary(op, a, b, 32)
        if op in {"mulh", "mulhu", "mulhsu"}:
            a64 = self.value(f"{'zext' if op == 'mulhu' else 'sext'} i32 {a} to i64")
            b64 = self.value(f"{'sext' if op == 'mulh' else 'zext'} i32 {b} to i64")
            product = self.value(f"mul i64 {a64}, {b64}")
            return self.value(f"lshr i64 {product}, 32")
        raise ValueError(f"unknown RV32 integer operation {op}")

    def i386_address_math(self, op, left, right):
        # A resolved source symbol can occupy a full target address. Numeric
        # guest addresses and arithmetic results still wrap at 32 bits.
        operator = "sub" if op == "i386_sub" else "add"
        small = self.value(f"{operator} i64 {left}, {right}")
        small = self.value(f"and i64 {small}, 4294967295")
        left_host = self.value(f"icmp ugt i64 {left}, 4294967295")
        right_low = self.value(f"trunc i64 {right} to i32")
        right_delta = self.value(f"sext i32 {right_low} to i64")
        from_left = self.value(f"{operator} i64 {left}, {right_delta}")
        if op == "i386_addr":
            return self.value(f"select i1 {left_host}, i64 {from_left}, i64 {small}")
        right_host = self.value(f"icmp ugt i64 {right}, 4294967295")
        if op == "i386_sub":
            left_only = self.value(f"icmp ugt i1 {left_host}, {right_host}")
            return self.value(f"select i1 {left_only}, i64 {from_left}, i64 {small}")
        left_low = self.value(f"trunc i64 {left} to i32")
        left_delta = self.value(f"sext i32 {left_low} to i64")
        from_right = self.value(f"add i64 {right}, {left_delta}")
        adjusted = self.value(f"select i1 {left_host}, i64 {from_left}, i64 {from_right}")
        one_host = self.value(f"xor i1 {left_host}, {right_host}")
        return self.value(f"select i1 {one_host}, i64 {adjusted}, i64 {small}")

    def i386_register_add(self, inst, args):
        left, right = (self.value(f"trunc i64 {value} to i32") for value in args)
        low = self.value(f"add i32 {left}, {right}")
        zero = self.value(f"icmp eq i32 {low}, 0")
        sign = self.value(f"icmp slt i32 {low}, 0")
        carry = self.value(f"icmp ult i32 {low}, {left}")
        left_changed = self.value(f"xor i32 {left}, {low}")
        right_changed = self.value(f"xor i32 {right}, {low}")
        both = self.value(f"and i32 {left_changed}, {right_changed}")
        overflow = self.value(f"icmp slt i32 {both}, 0")
        folded = self.value(f"trunc i32 {low} to i8")
        for bits in (4, 2, 1):
            upper = self.value(f"lshr i8 {folded}, {bits}")
            folded = self.value(f"xor i8 {folded}, {upper}")
        bit = self.value(f"and i8 {folded}, 1")
        parity = self.value(f"icmp eq i8 {bit}, 0")
        for register, value in zip(inst.extra_outputs, (zero, sign, carry, overflow, parity), strict=True):
            result = self.value(f"zext i1 {value} to i64")
            self.write(f"store i64 {result}, ptr {self.slot(register)}, align 8")
        return self.i386_address_math("i386_add", *args)

    def address(self, base, displacement):
        if self.abi in {"sparc", "powerpc"}:
            # Register-indirect addressing may add two interchangeable registers.
            if displacement.isdecimal():
                displacement = str(int(displacement) & 0xffffffff)
            address = self.i386_address_math("i386_add", base, displacement)
        elif self.abi in {"i386", "riscv32"}:
            address = self.i386_address_math("i386_addr", base, displacement)
        else:
            address = self.value(f"add i64 {base}, {displacement}")
        return self.value(f"inttoptr i64 {address} to ptr")

    def trap_when(self, predicate):
        trap, resume = f"trap_{predicate[1:]}", f"resume_{predicate[1:]}"
        self.write(f"br i1 {predicate}, label %{trap}, label %{resume}")
        self.lines.append(f"{trap}:")
        self.intrinsics.add(("llvm.trap", "void", ()))
        self.write("call void @llvm.trap()")
        self.write("unreachable")
        self.lines.append(f"{resume}:")

    def check_x86_alignment(self, inst, pointer):
        if (self.abi == "i386" and inst.alignment > 1) or (self.abi == "x86_64" and inst.alignment == 32):
            address = self.value(f"ptrtoint ptr {pointer} to i64")
            low = self.value(f"and i64 {address}, {inst.alignment - 1}")
            self.trap_when(self.value(f"icmp ne i64 {low}, 0"))

    def atomic_endianness(self):
        if not self.endian_checked:
            # LLVM folds this probe using the output data layout, including for retargetable IR.
            little = "eq" if self.abi in {"mips", "mips64", "powerpc", "powerpc64", "s390x"} | SPARC_ABIS else "ne"
            self.allocations.extend(("  %asmx_endian = alloca i16, align 2",
                                     "  store i16 1, ptr %asmx_endian, align 2",
                                     "  %asmx_low_byte = load i8, ptr %asmx_endian, align 1",
                                     f"  %asmx_swap = icmp {little} i8 %asmx_low_byte, 1"))
            self.endian_checked = True

    def byte_swap(self, value, width):
        kind = f"i{width}"
        intrinsic = f"llvm.bswap.{kind}"
        self.intrinsics.add((intrinsic, kind, (kind,)))
        return self.value(f"call {kind} @{intrinsic}({kind} {value})")

    def atomic_bytes(self, value, width, reverse=False):
        if width == 8:
            return value
        self.atomic_endianness()
        kind = f"i{width}"
        swapped = self.byte_swap(value, width)
        if reverse:
            swapped, value = value, swapped
        return self.value(f"select i1 %asmx_swap, {kind} {swapped}, {kind} {value}")

    def atomic_memory(self, op, pointer, width, value, ordering="monotonic"):
        kind, align = f"i{width}", width // 8
        if value is not None:
            narrow = self.value(f"trunc i64 {value} to {kind}") if width != 64 else value
            encoded = self.atomic_bytes(narrow, width)
            self.write(f"store atomic {kind} {encoded}, ptr {pointer} {ordering}, align {align}")
            return None
        loaded = self.value(f"load atomic {kind}, ptr {pointer} {ordering}, align {align}")
        decoded = self.atomic_bytes(loaded, width)
        if width == 64:
            return decoded
        extension = "sext" if op.endswith("s") else "zext"
        return self.value(f"{extension} {kind} {decoded} to i64")

    def mips_compare_exchange(self, pointer, observed, update, width):
        kind = f"i{width}"
        if width != 64:
            observed = self.value(f"trunc i64 {observed} to {kind}")
            update = self.value(f"trunc i64 {update} to {kind}")
        old = self.atomic_bytes(observed, width)
        new = self.atomic_bytes(update, width)
        attempt = self.value(f"cmpxchg weak ptr {pointer}, {kind} {old}, {kind} {new} "
                             f"monotonic monotonic, align {width // 8}")
        success = self.value(f"extractvalue {{ {kind}, i1 }} {attempt}, 1")
        return self.value(f"zext i1 {success} to i64")

    def atomic_address_test(self, pointer, alignment):
        address = self.value(f"ptrtoint ptr {pointer} to i64")
        low = self.value(f"and i64 {address}, {alignment - 1}")
        return self.value(f"icmp eq i64 {low}, 0")

    def aligned_atomic_memory(self, op, pointer, width, value, order="monotonic"):
        # Aligned RAM accesses are indivisible. Keep the bytewise path for
        # source execution environments that support unaligned ordinary loads.
        if width == 8:
            return self.atomic_memory(op, pointer, width, value, order)
        aligned = self.atomic_address_test(pointer, width // 8)
        fast, slow, done = (f"mem_{part}_{aligned[1:]}" for part in ("aligned", "unaligned", "end"))
        self.write(f"br i1 {aligned}, label %{fast}, label %{slow}")
        self.lines.append(f"{fast}:")
        native = self.atomic_memory(op, pointer, width, value, order)
        self.write(f"br label %{done}")
        self.lines.append(f"{slow}:")
        bytewise = self.memory(op, pointer, value)
        self.write(f"br label %{done}")
        self.lines.append(f"{done}:")
        if value is None:
            return self.value(f"phi i64 [ {native}, %{fast} ], [ {bytewise}, %{slow} ]")
        return None

    def atomic_cmpxchg(self, pointer, width, expected, update, order, weak):
        kind = f"i{width}"
        failure = {"acquire": "acquire", "acq_rel": "acquire", "seq_cst": "seq_cst"}.get(order, "monotonic")
        strength = " weak" if weak else ""
        return self.value(f"cmpxchg{strength} ptr {pointer}, {kind} {expected}, {kind} {update} "
                          f"{order} {failure}, align {width // 8}")

    def atomic_store_status(self, attempt, kind):
        success = self.value(f"extractvalue {{ {kind}, i1 }} {attempt}, 1")
        status = success if self.abi in POWER_ABIS | {"loongarch64", "powerpc"} else self.value(f"xor i1 {success}, true")
        return self.value(f"zext i1 {status} to i64")

    def atomic_pointer(self, inst, base, values, frame_slot):
        if frame_slot is not None:
            return self.value(f"getelementptr i8, ptr %frame, i64 {frame_slot}")
        if inst.atomic_indexed:
            pointer = self.address(base, values.pop(0))
            address = self.value(f"ptrtoint ptr {pointer} to i64")
            if inst.op in {"atomic_load", "atomic_load_pair"}:
                self.write(f"store i64 {address}, ptr {self.slot(inst.extra_outputs[-1])}, align 8")
            else:
                expected = values.pop(0)
                self.trap_when(self.value(f"icmp ne i64 {address}, {expected}"))
            return pointer
        if inst.atomic_offset:
            return self.address(base, inst.atomic_offset)
        return self.value(f"inttoptr i64 {base} to ptr")

    def atomic_pair(self, inst, args, frame_slot=None):
        width = inst.alignment * 8
        half, kind = width // 2, f"i{width}"
        base, *values = args
        pointer = self.atomic_pointer(inst, base, values, frame_slot)
        if frame_slot is None:
            aligned = self.atomic_address_test(pointer, inst.alignment)
            self.trap_when(self.value(f"xor i1 {aligned}, true"))

        def pack(low, high):
            if half == 32:
                low = self.value(f"and i64 {low}, 4294967295")
            else:
                low = self.value(f"zext i64 {low} to {kind}")
                high = self.value(f"zext i64 {high} to {kind}")
            shifted = self.value(f"shl {kind} {high}, {half}")
            return self.atomic_bytes(self.value(f"or {kind} {low}, {shifted}"), width)

        if inst.op == "atomic_load_pair":
            old = self.value(f"load atomic {kind}, ptr {pointer} {inst.ordering}, align {inst.alignment}")
        elif inst.op == "atomic_store_pair":
            update = pack(*values)
            self.write(f"store atomic {kind} {update}, ptr {pointer} {inst.ordering}, align {inst.alignment}")
            return None
        else:
            weak = inst.op == "atomic_try_store_pair"
            expected, update = pack(*values[:2]), pack(*values[2:])
            attempt = self.atomic_cmpxchg(pointer, width, expected, update, inst.ordering, weak)
            if weak:
                return self.atomic_store_status(attempt, kind)
            old = self.value(f"extractvalue {{ {kind}, i1 }} {attempt}, 0")
        old = self.atomic_bytes(old, width)
        high = self.value(f"lshr {kind} {old}, {half}")
        if half == 32:
            return self.value(f"and i64 {old}, 4294967295"), high
        return tuple(self.value(f"trunc {kind} {value} to i64") for value in (old, high))

    def ordered_atomic(self, inst, args, frame_slot=None):
        base, *values = args
        width = inst.alignment * 8
        kind = f"i{width}"
        pointer = self.atomic_pointer(inst, base, values, frame_slot)
        if width > 8 and frame_slot is None:
            aligned = self.atomic_address_test(pointer, inst.alignment)
            self.trap_when(self.value(f"xor i1 {aligned}, true"))
        signed = self.abi in {"riscv64", "loongarch64"}
        suffix = "s" if signed else ""
        if inst.op in {"rv_lr", "atomic_load"}:
            return self.atomic_memory("load" + str(width) + suffix, pointer, width, None, inst.ordering)
        if inst.op == "atomic_store":
            return self.atomic_memory("store" + str(width), pointer, width, values[0], inst.ordering)
        if width != 64:
            values = [self.value(f"trunc i64 {value} to {kind}") for value in values]
        action = inst.op.removeprefix("atomic_rmw_")
        weak = inst.op in {"rv_sc", "atomic_try_store"}
        if weak or action == "cas":
            expected, update = (self.atomic_bytes(value, width, inst.atomic_reverse_endian) for value in values)
            attempt = self.atomic_cmpxchg(pointer, width, expected, update, inst.ordering, weak)
            if weak:
                return self.atomic_store_status(attempt, kind)
            old = self.value(f"extractvalue {{ {kind}, i1 }} {attempt}, 0")
            decoded = self.atomic_bytes(old, width, inst.atomic_reverse_endian)
        elif action in {"xchg", "and", "or", "xor", "clear"} or width == 8 and action != "neg":
            operand = self.atomic_bytes(values[0], width, inst.atomic_reverse_endian)
            if action == "clear":
                operand = self.value(f"xor {kind} {operand}, -1")
                action = "and"
            old = self.value(f"atomicrmw {action} ptr {pointer}, {kind} {operand} {inst.ordering}, align {inst.alignment}")
            decoded = self.atomic_bytes(old, width, inst.atomic_reverse_endian)
        else:
            decoded = self.endian_ordered_rmw(action, pointer, values[0], width, inst.ordering)
        if width == 64:
            return decoded
        extension = "sext" if signed or self.abi == "riscv32" and width < 32 else "zext"
        result = self.value(f"{extension} {kind} {decoded} to i64")
        if self.abi == "riscv32" and width < 32:
            result = self.value(f"and i64 {result}, 4294967295")
        return result

    def endian_ordered_rmw(self, action, pointer, operand, width, order):
        use_native = action != "neg"
        if use_native:
            self.atomic_endianness()
        token = pointer[1:]
        fast, prepare, retry, done = (f"atomic_rmw_{part}_{token}" for part in ("native", "prepare", "retry", "end"))
        kind, align = f"i{width}", width // 8
        if use_native:
            self.write(f"br i1 %asmx_swap, label %{prepare}, label %{fast}")
            self.lines.append(f"{fast}:")
            native = self.value(f"atomicrmw {action} ptr {pointer}, {kind} {operand} {order}, align {align}")
            self.write(f"br label %{done}")
        else:
            self.write(f"br label %{prepare}")
        self.lines.append(f"{prepare}:")
        initial = self.value(f"load atomic {kind}, ptr {pointer} monotonic, align {align}")
        self.write(f"br label %{retry}")
        self.lines.append(f"{retry}:")
        observed = f"%atomic_rmw_observed_{token}"
        expected = self.value(f"phi {kind} [ {initial}, %{prepare} ], [ {observed}, %{retry} ]")
        old = self.atomic_bytes(expected, width)
        if action in {"add", "sub"}:
            update = self.value(f"{action} {kind} {old}, {operand}")
        elif action == "neg":
            update = self.value(f"sub {kind} 0, {old}")
        else:
            compare = {"min": "slt", "max": "sgt", "umin": "ult", "umax": "ugt"}[action]
            keep = self.value(f"icmp {compare} {kind} {old}, {operand}")
            update = self.value(f"select i1 {keep}, {kind} {old}, {kind} {operand}")
        encoded = self.atomic_bytes(update, width)
        attempt = self.atomic_cmpxchg(pointer, width, expected, encoded, order, True)
        self.write(f"{observed} = extractvalue {{ {kind}, i1 }} {attempt}, 0")
        success = self.value(f"extractvalue {{ {kind}, i1 }} {attempt}, 1")
        self.write(f"br i1 {success}, label %{done}, label %{retry}")
        self.lines.append(f"{done}:")
        return self.value(f"phi {kind} [ {native}, %{fast} ], [ {old}, %{retry} ]") if use_native else old

    def memory(self, op, pointer, value=None, source_access=False):
        # Bytewise lowering preserves the source byte order and permits unaligned access.
        width = int(re.search(r"\d+", op).group())
        if source_access and self.abi in MIPS_O32 and width == 64:
            # O32 COP1 doubleword transfers use an aligned floating access.
            # A 64-bit integer atomic would require a runtime on 32-bit targets.
            if value is not None:
                encoded = self.value(f"bitcast i64 {self.atomic_bytes(value, 64)} to double")
                self.write(f"store volatile double {encoded}, ptr {pointer}, align 8")
                return None
            loaded = self.value(f"load volatile double, ptr {pointer}, align 8")
            bits = self.value(f"bitcast double {loaded} to i64")
            return self.atomic_bytes(bits, 64)
        if source_access and self.abi in MIPS_ABIS | MIPS_O32:
            return self.atomic_memory(op, pointer, width, value)
        if source_access and self.abi in RISCV_ABIS | POWER_ABIS | {"aarch64", "loongarch64"} and width <= 8 * stack_word_size(self.abi):
            return self.aligned_atomic_memory(op, pointer, width, value)
        if source_access and self.abi in SPARC_ABIS:
            if width != 8:
                self.trap_when(self.value(f"xor i1 {self.atomic_address_test(pointer, width // 8)}, true"))
            if self.vector_abi == "sparc" or self.abi == "sparc" and width == 64 and stack_word_size(self.vector_abi) == 4:
                # V8 uses aligned loads and stores for ordinary memory accesses.
                # LLVM would otherwise request atomic runtime helpers on a V8 target.
                kind, align = f"i{width}", width // 8
                if value is not None:
                    narrowed = value if width == 64 else self.value(f"trunc i64 {value} to {kind}")
                    encoded = self.atomic_bytes(narrowed, width)
                    self.write(f"store volatile {kind} {encoded}, ptr {pointer}, align {align}")
                    return None
                bits = self.value(f"load volatile {kind}, ptr {pointer}, align {align}")
                decoded = self.atomic_bytes(bits, width)
                if width < 64:
                    extension = "sext" if op.endswith("s") else "zext"
                    decoded = self.value(f"{extension} {kind} {decoded} to i64")
            else:
                decoded = self.atomic_memory(op, pointer, width, value, "acquire" if value is None else "release")
            if self.abi == "sparc" and decoded is not None and op.endswith("s"):
                decoded = self.value(f"and i64 {decoded}, 4294967295")
            return decoded
        if source_access and self.abi in {"x86_64", "s390x"} and width <= 64:
            return self.aligned_atomic_memory(op, pointer, width, value, "acquire" if value is None else "release")
        loaded = "0"
        for index in range(width // 8):
            byte = self.value(f"getelementptr i8, ptr {pointer}, i64 {index}") if index else pointer
            shift = (width // 8 - 1 - index if self.abi in {"powerpc", "powerpc64", "s390x", "mips64", "mips"} | SPARC_ABIS else index) * 8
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
        if scalar == "u32":
            return self.value(f"zext i32 {value} to i64")
        if scalar == "ptr":
            return self.value(f"ptrtoint ptr {value} to i64")
        width = "i32" if scalar == "f32" else "i64"
        bits = self.value(f"bitcast {TYPES[scalar]} {value} to {width}")
        return self.value(f"zext i32 {bits} to i64") if scalar == "f32" else bits

    def to_scalar(self, value, scalar):
        if scalar == "u64":
            return value
        if scalar == "u32":
            return self.value(f"trunc i64 {value} to i32")
        if scalar == "ptr":
            return self.value(f"inttoptr i64 {value} to ptr")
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
        if self.abi in {"x86_64", "i386"}:
            power = 1 << (width - 1)
            threshold = f"{power}.0" if scalar == "f64" else f"{float(power):.16e}"
            invalid = self.value(f"fcmp uge {float_type} {value}, {threshold}")
            integer = self.value(f"select i1 {invalid}, {int_type} {power}, {int_type} {integer}")
        elif self.abi in SPARC_ABIS:
            bits = self.value(f"bitcast {float_type} {value} to i{scalar[1:]}")
            negative = self.value(f"icmp slt i{scalar[1:]} {bits}, 0")
            nan_value = self.value(
                f"select i1 {negative}, {int_type} {-(1 << (width - 1))}, {int_type} {(1 << (width - 1)) - 1}")
            invalid = self.value(f"fcmp uno {float_type} {value}, {value}")
            integer = self.value(f"select i1 {invalid}, {int_type} {nan_value}, {int_type} {integer}")
        elif self.abi in RISCV_ABIS:
            maximum = (1 << (width - (kind == "fptosi"))) - 1
            invalid = self.value(f"fcmp uno {float_type} {value}, {value}")
            integer = self.value(f"select i1 {invalid}, {int_type} {maximum}, {int_type} {integer}")
        if width == 32:
            extension = "sext" if self.abi == "riscv64" else "zext"
            return self.value(f"{extension} i32 {integer} to i64")
        return integer

    def scalar_round(self, operation, value, scalar):
        # Adding 2^mantissa to a positive fraction rounds it to an integer
        # with ties to even. Keep large values and NaNs through the select.
        flavor = TYPES[scalar]
        width, mantissa = (32, 23) if scalar == "f32" else (64, 52)
        sign_bit = 1 << (width - 1)
        limit = f"{1 << mantissa}.0"
        bits = self.from_scalar(value, scalar)
        sign = self.value(f"and i64 {bits}, {sign_bit}")
        absolute = self.value(f"and i64 {bits}, {sign_bit - 1}")
        magnitude = self.to_scalar(absolute, scalar)
        small = self.value(f"fcmp olt {flavor} {magnitude}, {limit}")
        biased = self.value(f"fadd {flavor} {magnitude}, {limit}")
        whole = self.value(f"fsub {flavor} {biased}, {limit}")
        whole_bits = self.from_scalar(whole, scalar)
        signed = self.value(f"or i64 {whole_bits}, {sign}")
        nearest = self.to_scalar(signed, scalar)
        nearest = self.value(f"select i1 {small}, {flavor} {nearest}, {flavor} {value}")
        if operation == "roundeven":
            return nearest
        if operation == "trunc":
            # Correct the absolute magnitude and reapply the input sign, including signed zero.
            overshoot = self.value(f"fcmp ogt {flavor} {whole}, {magnitude}")
            adjust = self.value(f"and i1 {small}, {overshoot}")
            corrected = self.value(f"fsub {flavor} {whole}, 1.0")
        else:
            predicate, delta = ("ogt", "-1.0") if operation == "floor" else ("olt", "1.0")
            adjust = self.value(f"fcmp {predicate} {flavor} {nearest}, {value}")
            corrected = self.value(f"fadd {flavor} {nearest}, {delta}")
        corrected_bits = self.from_scalar(corrected, scalar)
        signed = self.value(f"or i64 {corrected_bits}, {sign}")
        corrected = self.to_scalar(signed, scalar)
        return self.value(f"select i1 {adjust}, {flavor} {corrected}, {flavor} {nearest}")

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
        elif op in {"fmin", "fmax"}:
            left, right = converted
            predicate = "olt" if op == "fmin" else "ogt"
            choose_left = self.value(f"fcmp {predicate} {llvm_type} {left}, {right}")
            value = self.value(f"select i1 {choose_left}, {llvm_type} {left}, {llvm_type} {right}")
        elif op in {"fpext", "fptrunc"}:
            value = self.value(f"{op} {TYPES[source]} {converted[0]} to {llvm_type}")
        elif self.abi in {"loongarch64", "mips64", "mips64el", "x86_64"} | MIPS_O32 and op in {"roundeven", "floor", "ceil", "trunc"}:
            value = self.scalar_round(op, converted[0], scalar)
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

    def from_abi(self, value, kind):
        layout = VECTOR_TYPES.get(kind)
        if layout is None:
            return (self.from_scalar(value, kind),)
        if self.vector_abi in MIPS_ABIS:
            if isinstance(value, str):
                value = tuple(self.value(f"extractvalue {{ i64, i64 }} {value}, {part}") for part in range(2))
            value = vector(self, layout, value, big=self.vector_abi == "mips64")
        if abi_type(kind, self.vector_abi) == "i128":
            value = self.value(f"bitcast i128 {value} to {layout.llvm_type}")
        return bit_halves(self, layout, value, big=self.abi in {"s390x", "mips64"})

    def mips_vector_words(self, bits, layout):
        lanes = vector(self, layout, bits, big=self.abi in {"s390x", "mips64"})
        return bit_halves(self, layout, lanes, big=self.vector_abi == "mips64")

    def to_abi(self, bits, kind):
        layout = VECTOR_TYPES.get(kind)
        if layout is None:
            return self.to_scalar(bits[0], kind)
        if self.vector_abi in MIPS_ABIS:
            result = "poison"
            for index, word in enumerate(self.mips_vector_words(bits, layout)):
                result = self.value(f"insertvalue {{ i64, i64 }} {result}, i64 {word}, {index}")
            return result
        value = vector(self, layout, bits, big=self.abi in {"s390x", "mips64"})
        if abi_type(kind, self.vector_abi) == "i128":
            value = self.value(f"bitcast {layout.llvm_type} {value} to i128")
        return value

    def x87_eval(self, args, extended):
        code, left, left_sign, right, right_sign = args
        left_sign = self.value(f"trunc i64 {left_sign} to i32")
        right_sign = self.value(f"trunc i64 {right_sign} to i32")
        output = self.abi_buffer("u32", 4)
        self.intrinsics.add(("asmx.x87.eval", "i64", ("i32", "i64", "i32", "i64", "i32", "ptr")))
        value = self.value(
            f"call i64 @asmx.x87.eval(i32 {code}, i64 {left}, i32 {left_sign}, i64 {right}, i32 {right_sign}, ptr {output})")
        if not extended:
            return value
        high = self.value(f"load i32, ptr {output}, align 4")
        return value, self.value(f"zext i32 {high} to i64")

    def pack_x87(self, parts):
        low = self.value(f"insertvalue {X87_TYPE} poison, i64 {parts[0]}, 0")
        return self.value(f"insertvalue {X87_TYPE} {low}, i64 {parts[1]}, 1")

    def call(self, inst, args):
        if inst.op in {"call_indirect", "tailcall_indirect"}:
            pointer, *args = args
            callee = self.value(f"inttoptr i64 {pointer} to ptr")
        else:
            callee = f"@{inst.callee}"
        contract = inst.signature or Signature.integers(len(args))
        if self.abi in RISCV_ABIS:
            args = [self.unbox(arg) if loc.floating and loc.type == "f32" else arg
                    for arg, loc in zip(args, argument_layout(self.abi, contract), strict=True)]
        raw_x87 = inst.callee in self.x87_entries
        result, hidden = (X87_TYPE, None) if raw_x87 else abi_result(contract.result, self.vector_abi)
        tail = inst.op in TAIL_CALLS
        out = None
        parameters = []
        if hidden:
            out = "%wide_result" if tail else self.abi_buffer(contract.result, indirect_align(contract.result, self.vector_abi))
            parameters.append(f"{hidden} {out}")
        offset = 0
        uses_argument_buffers = False
        slots = mips_argument_slots(contract) if self.vector_abi in MIPS_ABIS else range(len(contract.parameters))
        next_slot = 0
        for slot, kind in zip(slots, contract.parameters):
            count = register_words(kind)
            if slot > next_slot:
                parameters.append("i64 undef")
            if self.vector_abi in MIPS_ABIS and kind in VECTOR_TYPES:
                words = self.mips_vector_words(args[offset:offset + count], VECTOR_TYPES[kind])
                parameters.extend(f"i64 inreg {word}" for word in words)
                offset += count
                next_slot = slot + count
                continue
            value = self.to_abi(args[offset:offset + count], kind)
            if align := indirect_align(kind, self.vector_abi):
                pointer = self.abi_buffer(kind, align)
                self.write(f"store {TYPES[kind]} {value}, ptr {pointer}, align {align}")
                value = pointer
                uses_argument_buffers = True
            parameters.append(f"{abi_parameter(kind, self.vector_abi)} {value}")
            offset += count
            next_slot = slot + 1
        params = ", ".join(parameters)
        tail_hint = "tail " if tail and not uses_argument_buffers and (not inst.x87_result or raw_x87) else ""
        expression = f"{tail_hint}call {result} {callee}({params})"
        if result == "void":
            self.write(expression)
            if out is None or tail:
                return None
            value = self.value(f"load {TYPES[contract.result]}, ptr {out}, align {indirect_align(contract.result, self.vector_abi)}")
        else:
            value = self.value(expression)
        if inst.x87_result:
            if raw_x87:
                return value if tail else tuple(self.value(f"extractvalue {X87_TYPE} {value}, {i}") for i in range(2))
            bits = self.from_scalar(value, contract.result)
            parts = self.x87_eval((X87_EVAL["from" + contract.result[1:]], bits, 0, 0, 0), extended=True)
            return self.pack_x87(parts) if tail else parts
        if tail:
            if self.abi == "armv7" and contract.result == "u64" and not contract.arm_aapcs:
                return self.value(f"and i64 {value}, 4294967295")
            return value
        if contract.result in VECTOR_TYPES:
            return self.from_abi(value, contract.result)
        if self.abi in {"riscv64", "loongarch64"} and contract.result == "u32":
            return self.value(f"sext i32 {value} to i64")
        bits = self.from_scalar(value, contract.result)
        if self.abi == "riscv32" and contract.result == "u64":
            return self.split_word_pair(bits)
        return self.box(bits) if inst.nanbox and contract.result == "f32" else bits

    def vector_instruction(self, inst, args):
        for register, value in zip(inst.outputs, lower_vector(self, inst.vector, args), strict=True):
            self.write(f"store i64 {value}, ptr {self.slot(register)}, align 8")

    def instruction(self, inst, successors, frame_slot, reference):
        if inst.op in {"reloc_high", "reloc_check", "x87_depth", elf_tls.TLS_BOUNDARY,
                       elf_tls.TLS_BOUNDARY_ALT_LINK, elf_tls.TLS_BOUNDARY_ARM_DESC}:
            return
        if reference is not None:
            if reference.kind in {elf_tls.DIRECT, elf_tls.INDEXED}:
                self.intrinsics.add(("llvm.threadlocal.address.p0", "ptr", ("ptr",)))
                location = self.value(f"call ptr @llvm.threadlocal.address.p0(ptr {llvm_name(reference.symbol)})")
                if reference.offset:
                    location = self.value(f"getelementptr i8, ptr {location}, i64 {reference.offset}")
            else:
                location = constant_pointer(llvm_name(reference.symbol), reference.offset)
            if reference.kind in {"i386_indexed", "i386_gotoff_indexed", elf_tls.INDEXED}:
                displacement = self.operand(inst.operands[-1])
                if self.abi == "armv7" and reference.kind == elf_tls.INDEXED:
                    low = self.value(f"trunc i64 {displacement} to i32")
                    displacement = self.value(f"sext i32 {low} to i64")
                location = self.value(f"getelementptr i8, ptr {location}, i64 {displacement}")
            self.check_x86_alignment(inst, location)
            if inst.op == "data_addr" or reference.kind in {"arm_got", "rv_got", "loong_got"}:
                value = self.value(f"ptrtoint ptr {location} to i64")
            elif inst.op == "data_load_volatile_pointer":
                pointer = self.value(f"load volatile ptr, ptr {location}")
                value = self.value(f"ptrtoint ptr {pointer} to i64")
            elif inst.op.startswith("data_store"):
                self.memory(inst.op.removeprefix("data_"), location, self.operand(inst.operands[0]),
                            source_access=not inst.bytewise)
                return
            else:
                value = self.memory(inst.op.removeprefix("data_"), location, source_access=not inst.bytewise)
            self.write(f"store i64 {value}, ptr {self.slot(inst.destination)}, align 8")
            return
        op, destination = inst.op, inst.destination
        if op == "exclusive_end":
            return
        if op == "fence":
            self.write(f"fence {inst.ordering or 'seq_cst'}")
            return
        if op == FRAME_ADDRESS:
            pointer = self.value(f"getelementptr i8, ptr %frame, i64 {frame_slot}")
            address = self.value(f"ptrtoint ptr {pointer} to i64")
            self.write(f"store i64 {address}, ptr {self.slot(destination)}, align 8")
            return
        if op in {STACK_ADJUST, STACK_RESET, STACK_REALIGN, FRAME_ANCHOR, FRAME_ALIGN, SAVE_REGISTER, RESTORE_REGISTER,
                  FRAME_LOAD_ADDRESS, FRAME_STORE_ADDRESS, OPAQUE_STORE, S390_SWITCH_SLOT, WRITE_LINK}:
            return
        if op == READ_LINK:
            # The source return address is opaque. Frame validation checks every use of this placeholder.
            self.write(f"store i64 0, ptr {self.slot(destination)}, align 8")
            return
        if op in LOONG_FRAME_POINTERS:
            if frame_slot is None:
                value = self.operand(inst.operands[0])
            else:
                pointer = self.value(f"getelementptr i8, ptr %frame, i64 {frame_slot}")
                value = self.value(f"ptrtoint ptr {pointer} to i64")
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        if frame_slot is not None and inst.vector:
            base = self.value(f"ptrtoint ptr %frame to i64")
            args = (base, str(frame_slot), *(self.operand(operand) for operand in inst.operands[1:]))
            self.vector_instruction(inst, args)
            return
        if frame_slot is not None and not inst.atomic_stack:
            pointer = self.value(f"getelementptr i8, ptr %frame, i64 {frame_slot}")
            if ((op == FRAME_PRESERVED_LOAD and inst.upper is not None)
                    or (op == FRAME_PRESERVED_STORE and len(inst.operands) == 3)):
                high_pointer = self.value(f"getelementptr i8, ptr {pointer}, i64 4")
                for address, register in zip((pointer, high_pointer),
                                             (destination, inst.upper) if op == FRAME_PRESERVED_LOAD else inst.operands[1:]):
                    if op == FRAME_PRESERVED_LOAD:
                        value = self.memory("load32", address)
                        self.write(f"store i64 {value}, ptr {self.slot(register)}, align 8")
                    else:
                        self.memory("store32", address, self.operand(register))
                return
            width = 64 if inst.precision == "f64" else 8 * stack_word_size(self.abi)
            operation = {FRAME_PRESERVED_LOAD: f"load{width}", FRAME_PRESERVED_STORE: f"store{width}"}.get(
                op, op.removeprefix("frame_"))
            if operation in STORES:
                value = self.operand(inst.operands[1])
                self.memory(operation, pointer, value)
                if self.frame_high_words:
                    self.update_frame_high_words(frame_slot, operation, value)
            else:
                value = self.memory(operation, pointer)
                if operation == "load32" and (name := self.frame_high_words.get(frame_slot)):
                    high = self.value(f"load i64, ptr {name}, align 8")
                    value = self.value(f"or i64 {value}, {high}")
                self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        args = [self.operand(operand) for operand in inst.operands]
        if op == sparc_stack.SAVE:
            self.intrinsics.add(("llvm.stacksave.p0", "ptr", ()))
            pointer = self.value("call ptr @llvm.stacksave.p0()")
            self.write(f"store i64 {self.value(f'ptrtoint ptr {pointer} to i64')}, ptr {self.slot(destination)}, align 8")
            return
        if op == sparc_stack.RESTORE:
            self.intrinsics.add(("llvm.stackrestore.p0", "void", ("ptr",)))
            pointer = self.value(f"inttoptr i64 {args[0]} to ptr")
            self.write(f"call void @llvm.stackrestore.p0(ptr {pointer})")
            if inst.extra_outputs:
                self.write(f"store i64 {args[1]}, ptr {self.slot(inst.extra_outputs[0])}, align 8")
            return
        if op in {sparc_stack.ENTRY_ADDRESS, sparc_stack.ENTRY_SP_ADDRESS}:
            base, size, offset, reserve, width, scale, unbias = args
            frame = sparc_stack.STACK_ABIS[self.abi]
            if self.abi == "sparc":
                narrow = self.value(f"trunc i64 {offset} to i32")
                offset = self.value(f"sext i32 {narrow} to i64")
            if int(scale) < 0:
                offset = self.value(f"sub i64 0, {offset}")
            if int(unbias):
                offset = self.value(f"sub i64 {offset}, {unbias}")
            if op == sparc_stack.ENTRY_ADDRESS:
                self.trap_when(self.value(f"icmp sgt i64 {offset}, {-int(width)}"))
                depth = self.value(f"sub i64 0, {offset}")
                available = self.value(f"sub i64 {size}, {reserve}")
                self.trap_when(self.value(f"icmp ugt i64 {depth}, {available}"))
            else:
                self.trap_when(self.value(f"icmp ult i64 {offset}, {reserve}"))
                last = self.value(f"sub i64 {size}, {width}")
                self.trap_when(self.value(f"icmp ugt i64 {offset}, {last}"))
                offset = self.value(f"add i64 {offset}, {frame.bias}")
            address = self.value(f"add i64 {base}, {offset}")
            self.write(f"store i64 {address}, ptr {self.slot(destination)}, align 8")
            return
        if op in {sparc_stack.ALLOCATE, sparc_stack.DIRECT_ALLOCATE, sparc_stack.ENTRY_ALLOCATE}:
            frame = sparc_stack.STACK_ABIS[self.abi]
            size = args[0]
            if self.abi == "sparc":
                narrow = self.value(f"trunc i64 {size} to i32")
                size = self.value(f"zext i32 {narrow} to i64")
                self.trap_when(self.value(f"icmp uge i64 {size}, {1 << 31}"))
            entry = op == sparc_stack.ENTRY_ALLOCATE
            direct = op != sparc_stack.ALLOCATE
            padding = int(args[1]) + 1 if op == sparc_stack.DIRECT_ALLOCATE else 1
            bias = frame.bias if direct else args[1]
            low = self.value(f"and i64 {size}, {frame.alignment - 1}")
            self.trap_when(self.value(f"icmp ne i64 {low}, 0"))
            if entry:
                self.trap_when(self.value(f"icmp ult i64 {size}, {args[1]}"))
            # Use the target pointer width, including when this IR is retargeted later.
            widest = self.value("ptrtoint ptr inttoptr (i64 -1 to ptr) to i64")
            maximum = self.value(f"lshr i64 {widest}, 1")
            if padding > 1:
                maximum = self.value(f"sub i64 {maximum}, {padding - 1}")
            self.trap_when(self.value(f"icmp uge i64 {size}, {maximum}"))
            nonzero = self.value(f"add i64 {size}, {padding}")
            pointer = self.value(f"alloca i8, i64 {nonzero}, align {inst.alignment}")
            address = self.value(f"ptrtoint ptr {pointer} to i64")
            biased = self.value(f"sub i64 {address}, {bias}")
            for register in inst.outputs[:2] if entry else inst.outputs:
                self.write(f"store i64 {biased}, ptr {self.slot(register)}, align 8")
            if entry:
                top = self.value(f"add i64 {address}, {size}")
                self.write(f"store i64 {top}, ptr {self.slot(sparc_stack.ENTRY_TOP)}, align 8")
                self.write(f"store i64 {size}, ptr {self.slot(sparc_stack.ENTRY_SIZE)}, align 8")
            return
        if op == "s390_merge32":
            high = self.value(f"and i64 {self.operand(destination)}, -4294967296")
            low = self.value(f"and i64 {args[0]}, 4294967295")
            value = self.value(f"or i64 {high}, {low}")
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        if op == "s390_ipm":
            # Replace only the PSW byte. Linux's default program mask is zero.
            preserved = self.value(f"and i64 {self.operand(destination)}, {~(0xff << 24)}")
            encoded = self.value(f"shl i64 {args[0]}, 24")
            value = self.value(f"or i64 {preserved}, {encoded}")
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        if op == S390_NILL:
            low = self.value(f"and i64 {args[0]}, {args[1]}")
            high = self.value(f"and i64 {args[0]}, -65536")
            value = self.value(f"or i64 {low}, {high}")
            zero = self.value(f"icmp eq i64 {low}, 0")
            cc = self.value(f"select i1 {zero}, i64 8, i64 4")
            self.write(f"store i64 {cc}, ptr {self.slot(inst.extra_outputs[0])}, align 8")
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        if op == "s390_add":
            self.intrinsics.add(("llvm.sadd.with.overflow.i64", "{ i64, i1 }", ("i64", "i64")))
            result = self.value(f"call {{ i64, i1 }} @llvm.sadd.with.overflow.i64(i64 {args[0]}, i64 {args[1]})")
            value = self.value(f"extractvalue {{ i64, i1 }} {result}, 0")
            overflow = self.value(f"extractvalue {{ i64, i1 }} {result}, 1")
            zero = self.value(f"icmp eq i64 {value}, 0")
            negative = self.value(f"icmp slt i64 {value}, 0")
            sign = self.value(f"select i1 {negative}, i64 4, i64 2")
            ordinary = self.value(f"select i1 {zero}, i64 8, i64 {sign}")
            cc = self.value(f"select i1 {overflow}, i64 1, i64 {ordinary}")
            self.write(f"store i64 {cc}, ptr {self.slot(inst.extra_outputs[0])}, align 8")
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        if inst.vector:
            self.vector_instruction(inst, args)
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
            elif self.x87_return:
                value = self.pack_x87(args)
            elif self.signature.result == "void":
                value = None
            else:
                if self.abi in RISCV_ABIS and self.signature.result == "f32":
                    args = [self.unbox(args[0])]
                value = self.to_abi(args, self.signature.result)
                if align := indirect_align(self.signature.result, self.vector_abi):
                    self.write(f"store {TYPES[self.signature.result]} {value}, ptr %wide_result, align {align}")
                    value = None
            suffix = f" {value}" if value is not None else ""
            result = X87_TYPE if self.x87_return else re.sub(
                r"^(?:inreg|signext|zeroext) ", "", abi_result(self.signature.result, self.vector_abi)[0])
            self.write(f"ret {result}{suffix}")
            return
        if op == "os_exit":
            self.write(f"call void @{symbol(op)}(i64 {args[0]})")
            self.write("unreachable")
            return
        if op == "trap":
            self.intrinsics.add(("llvm.trap", "void", ()))
            self.write("call void @llvm.trap()")
            self.write("unreachable")
            return
        if op == "trap_if":
            self.trap_when(self.value(f"icmp ne i64 {args[0]}, 0"))
            return
        if op == "undef":
            return
        if op == "wide_buffer":
            buffer = self.abi_buffer(inst.precision, 32)
            value = self.value(f"ptrtoint ptr {buffer} to i64")
            self.write(f"store i64 {value}, ptr {self.slot(destination)}, align 8")
            return
        if op in STORES:
            pointer = self.address(*args[:2])
            self.check_x86_alignment(inst, pointer)
            self.memory(op, pointer, args[2], source_access=not inst.bytewise)
            return
        if op == "atomic_store":
            self.ordered_atomic(inst, args, frame_slot)
            return
        if op == "read_part":
            shift, width = inst.register_slice
            bits = self.value(f"lshr i64 {args[0]}, {shift}") if shift else args[0]
            value = self.value(f"and i64 {bits}, {(1 << width) - 1}")
        elif op == "write_part":
            shift, width = inst.register_slice
            mask = (1 << width) - 1
            update = self.value(f"and i64 {args[0]}, {mask}")
            if shift:
                update = self.value(f"shl i64 {update}, {shift}")
            before = self.operand(destination)
            keep = self.value(f"and i64 {before}, {MASK ^ (mask << shift)}")
            value = self.value(f"or i64 {keep}, {update}")
        elif op in {"atomic_load_pair", "atomic_store_pair", "atomic_cas_pair", "atomic_try_store_pair"}:
            value = self.atomic_pair(inst, args, frame_slot)
            if inst.upper:
                outputs = inst.outputs[:-1] if inst.atomic_indexed else inst.outputs
                for register, half in zip(outputs, (*value, *value) if inst.extra_outputs else value, strict=True):
                    self.write(f"store i64 {half}, ptr {self.slot(register)}, align 8")
                return
        elif op in {"rv_lr", "rv_sc", "atomic_load", "atomic_try_store"} or op.startswith("atomic_rmw_"):
            value = self.ordered_atomic(inst, args, frame_slot)
            for snapshot in inst.extra_outputs[:-1] if inst.atomic_indexed else inst.extra_outputs:
                self.write(f"store i64 {value}, ptr {self.slot(snapshot)}, align 8")
        elif op in {"mips_sc32", "mips_sc64"}:
            value = self.mips_compare_exchange(self.address(*args[:2]), *args[2:], int(op[-2:]))
        elif op in {"call", "call_indirect"}:
            value = self.call(inst, args)
            if inst.upper is not None:
                for register, half in zip(inst.outputs, value, strict=True):
                    self.write(f"store i64 {half}, ptr {self.slot(register)}, align 8")
                return
        elif op in OS_PARAMETERS:
            params = ", ".join(f"i64 {arg}" for arg in args)
            value = self.value(f"call i64 @{symbol(op)}({params})")
        elif op in LOADS:
            pointer = self.address(*args)
            self.check_x86_alignment(inst, pointer)
            value = self.memory(op, pointer, source_access=not inst.bytewise)
        elif op == "x87_eval":
            value = self.x87_eval(args, extended=bool(inst.extra_outputs))
            if inst.extra_outputs:
                value, upper = value
                self.write(f"store i64 {upper}, ptr {self.slot(inst.extra_outputs[0])}, align 8")
        elif op in {"bit_extract", "bit_deposit"}:
            value = self.parallel_bits(op, *args)
        elif op.startswith(("clz", "ctz", "popcount")):
            name, width = re.fullmatch(r"(clz|ctz|popcount)([0-9]+)", op).groups()
            kind = f"i{width}"
            intrinsic = "llvm." + {"clz": "ctlz", "ctz": "cttz", "popcount": "ctpop"}[name] + "." + kind
            count = args[0] if kind == "i64" else self.value(f"trunc i64 {args[0]} to {kind}")
            signature = (kind,) if name == "popcount" else (kind, "i1")
            operands = f"{kind} {count}" + ("" if name == "popcount" else ", i1 false")
            self.intrinsics.add((intrinsic, kind, signature))
            result = self.value(f"call {kind} @{intrinsic}({operands})")
            value = result if kind == "i64" else self.value(f"zext {kind} {result} to i64")
        elif op == "byte_swap":
            width = inst.alignment * 8
            if width == 64:
                value = self.byte_swap(args[0], width)
            else:
                narrowed = self.value(f"trunc i64 {args[0]} to i{width}")
                swapped = self.byte_swap(narrowed, width)
                value = self.value(f"zext i{width} {swapped} to i64")
        elif op in TOTAL_DIVISION:
            value = self.total_division(*TOTAL_DIVISION[op], *args)
        elif op in MIPS_DIVMOD:
            prefix, width = MIPS_DIVMOD[op]
            value = self.total_division(prefix + "div", width, "sext", "dividend", *args)
            remainder = self.total_division(prefix + "rem", width, "sext", "dividend", *args)
            self.write(f"store i64 {remainder}, ptr {self.slot(inst.extra_outputs[0])}, align 8")
        elif op.startswith("rv32_"):
            value = self.rv32_integer(op.removeprefix("rv32_"), *args)
        elif op in {"i386_addr", "i386_add", "i386_sub"}:
            value = self.i386_address_math(op, *args)
        elif op == "i386_register_add":
            value = self.i386_register_add(inst, args)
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


def llvm_ir(function, names=(), data_names=(), intrinsics=None, vector_abi=None, x87_entries=(), tls_names=()):
    local_declarations = intrinsics is None
    intrinsics = set() if local_declarations else intrinsics
    signature = function.signature or Signature.integers(len(function.arguments))
    source_signature = signature if function.source_argument_count is None else replace(
        signature, parameters=signature.parameters[:function.source_argument_count])
    if vector_abi == "thumbv7" or stack_word_size(vector_abi) == 4:
        from asmx_integer import paired_division
        instructions = []
        for index, inst in enumerate(function.instructions):
            paired = inst.op in MIPS_DIVMOD
            if inst.op not in TOTAL_DIVISION and not paired:
                instructions.append(inst)
                continue
            if paired:
                prefix, width = MIPS_DIVMOD[inst.op]
                operator, extension, zero_policy = prefix + "div", "sext", "dividend"
            else:
                operator, width, extension, zero_policy = TOTAL_DIVISION[inst.op]
            left, right = inst.operands
            zero_q, zero_r = DIVISION_BY_ZERO[zero_policy]
            division, quotient, remainder = paired_division(
                inst.line, width, left, None, right, operator.startswith("s"),
                zero_quotient=zero_q, zero_remainder=zero_r, loop_name=f"$total_divide_{index}")
            instructions.extend(division)
            move = "mov" if width == 64 else "mov32s" if extension == "sext" else "mov32"
            result = remainder if operator.endswith("rem") else quotient
            instructions.append(replace(inst, op=move, operands=(result,), extra_outputs=()))
            if paired:
                instructions.append(Instruction(inst.line, move, inst.extra_outputs[0], (remainder,)))
        function = replace(function, instructions=instructions)
    blocks, labels = blocks_for(function)
    edges, reachable = control_flow(blocks, labels)
    if any(inst.op.startswith("exclusive_") for index in reachable for inst in blocks[index]):
        bind_exclusive_memory(blocks, edges, reachable, function.native_abi)
    if function.native_abi == "i386":
        validate_x87_depth(blocks, edges, signature.result in X87_RESULTS)
    abi = function.native_abi
    abi_alignment = 16
    alignments = ()
    if abi == "x86_64":
        abi_alignment = x86_stack_alignment(source_signature)
        alignments = tuple(
            alignment for block in blocks for inst in block
            for alignment in (inst.operands[0] if inst.op == STACK_REALIGN else inst.alignment,
                              x86_stack_alignment(inst.signature)
                              if inst.op in CALLS | TAIL_CALLS and inst.signature else 1)
            if alignment > abi_alignment
        )
    # The alternate layouts start from the original operands, before stack aliases are lowered.
    pre_frame = None
    if ((abi == "loongarch64" and any(inst.op == STACK_REALIGN or inst.op in LOONG_FRAME_POINTERS
                                      for block in blocks for inst in block))
            or (abi == "s390x" and any(inst.op == S390_NILL or inst.op.startswith("atomic_") and inst.alignment > 8
                                      for block in blocks for inst in block))
            or alignments):
        pre_frame = [block.copy() for block in blocks]
    layout = locate_stack(abi, source_signature, blocks, edges, register_effects)
    if abi in SPARC_ABIS:
        sparc_stack.validate(blocks, edges, layout, register_effects, abi)
    if abi == "s390x":
        abi_alignment = 8
        alignments = tuple(inst.alignment for block in blocks for inst in block
                           if inst.op == FRAME_ALIGN or inst.atomic_stack)
    elif abi == "loongarch64" and pre_frame and any(
            inst.op == STACK_REALIGN or (inst.op in LOONG_FRAME_POINTERS and (index, offset) in layout.slots)
            for index, block in enumerate(blocks) for offset, inst in enumerate(block)):
        alignments = (32,)
    source_alignment = max(alignments, default=abi_alignment)
    refs = (resolve_relocations(blocks, edges, names, data_names, (function.native_abi, layout), tls_names)
            if function.native_abi in (*MIPS_ABIS, *MIPS_O32, "i386", "x86_64", "armv7", "aarch64", "riscv32", "riscv64", "loongarch64", "s390x",
                                       "powerpc", "powerpc64", "powerpc64le", *SPARC_ABIS) else None)
    locations = tuple(argument_layout(function.native_abi, source_signature)) if function.native_abi else ()
    locations += (None,) * (len(signature.parameters) - len(locations))
    argument_parts = []
    for name, kind, loc in zip(function.arguments, signature.parameters, locations, strict=True):
        if loc and loc.upper:
            parts = (name, loc.upper, *loc.extra)
        elif function.native_abi is None and kind in VECTOR_TYPES:
            parts = portable_halves(name, register_words(kind))
        else:
            parts = (name,)
        argument_parts.append(parts)
    stack_slots = layout.slots if layout else ()
    opaque = set()
    while True:
        registers, undefined_spills = check_registers(function, blocks, edges, reachable, argument_parts, opaque, stack_slots)
        abstract_loads, discovered = validate_frame(function.native_abi, source_signature, blocks, edges,
                                                    undefined_spills, layout, register_effects)
        if discovered <= opaque:
            break
        # An opaque reload can leave a later spill and reload indeterminate too.
        opaque.update(discovered)
    for residue in range(abi_alignment, source_alignment, abi_alignment):
        alternate_blocks = [block.copy() for block in pre_frame]
        alternate = locate_stack(abi, source_signature, alternate_blocks, edges, register_effects, entry_residue=residue)
        if alternate_blocks != blocks or not same_stack_objects(abi, blocks, layout, alternate):
            raise ValueError(f"{abi} stack realignment changes the identity of a stack slot")
        if validate_frame(abi, source_signature, alternate_blocks, edges,
                          undefined_spills, alternate, register_effects) != (abstract_loads, opaque):
            raise ValueError(f"{abi} stack realignment changes the saved-register layout")
    frame_alignment = max(16, source_alignment)
    if layout and alignments:
        layout.extent = (layout.extent + frame_alignment - 1) & -frame_alignment
    if refs is None:
        refs = resolve_relocations(blocks, edges, names, data_names)
    emitter = Emitter(registers, signature, intrinsics, function.native_abi, vector_abi, function.x87_return, x87_entries)
    result, params = abi_header(signature, vector_abi, named=True)
    if function.x87_return:
        result = X87_TYPE
    linkage = "internal " if function.internal else "weak " if function.weak else ""
    visibility = "hidden " if function.hidden and not function.internal else ""
    emitter.lines.extend([f"define {linkage}{visibility}{result} @{function.name}({params}) {{", "entry:"])
    if layout and layout.size:
        emitter.write(f"%frame = alloca [{layout.size} x i8], align {frame_alignment}")
        if function.native_abi in {"i386", "riscv32", "armv7", "sparc", "powerpc"} | MIPS_O32:
            incoming = tuple(layout.incoming_start + loc.offset for loc in locations
                             if loc and loc.type == "ptr" and loc.offset is not None)
            emitter.allocate_frame_high_words(blocks, layout, incoming)
    for register in registers:
        emitter.write(f"{emitter.slot(register)} = alloca i64, align 8")
    for register in sorted({inst.destination for index in reachable for inst in blocks[index] if inst.op == "write_part"}):
        emitter.write(f"store i64 0, ptr {emitter.slot(register)}, align 8")
    for register in sorted({inst.destination for block in blocks for inst in block
                            if inst.op in {"s390_merge32", "s390_ipm"}} & registers.keys()):
        # A word-only write preserves the high half when one is live. Initialize the incoming undefined half.
        emitter.write(f"store i64 0, ptr {emitter.slot(register)}, align 8")
    for i, (parts, kind, loc) in enumerate(zip(argument_parts, signature.parameters, locations, strict=True)):
        value = f"%arg{i}"
        if vector_abi in MIPS_ABIS and kind in VECTOR_TYPES:
            value = tuple(f"%arg{i}_{word}" for word in range(2))
        if align := indirect_align(kind, vector_abi):
            value = emitter.value(f"load {TYPES[kind]}, ptr {value}, align {align}")
        if function.native_abi in {"riscv64", "loongarch64"} and kind == "u32":
            bits = (emitter.value(f"sext i32 {value} to i64"),)
        else:
            bits = emitter.from_abi(value, kind)
        paired_words = function.native_abi in {"riscv32", "sparc", "powerpc"}
        if loc and rv32_pair(loc) and (paired_words or function.native_abi in {"armv7"} | MIPS_O32 and loc.width == 32):
            bits = emitter.split_word_pair(bits[0])
            if function.native_abi in {"mips", "sparc", "powerpc"}:
                bits = bits[::-1]
        if loc and loc.upper_offset is not None:
            slot = layout.extent + layout.incoming_start + loc.upper_offset
            pointer = emitter.value(f"getelementptr i8, ptr %frame, i64 {slot}")
            emitter.memory("store32" if paired_words else "store64", pointer, bits[1])
            bits = bits[:1]
        if loc and loc.offset is not None:
            slot = layout.extent + layout.incoming_start + loc.offset
            width = min(loc.width, 64)
            for half, value in enumerate(bits):
                pointer = emitter.value(f"getelementptr i8, ptr %frame, i64 {slot + 8 * half}")
                emitter.memory(f"store{width}", pointer, value)
                if width == 32 and kind == "ptr":
                    emitter.update_frame_high_words(slot, "store32", value)
        else:
            if loc and loc.floating and function.native_abi in RISCV_ABIS and kind == "f32":
                bits = (emitter.box(bits[0]),)
            if loc and not loc.floating and function.native_abi == "loongarch64" and kind == "f32":
                # LP64D leaves these upper bits unspecified. Match Clang's sign extension.
                narrow = emitter.value(f"trunc i64 {bits[0]} to i32")
                bits = (emitter.value(f"sext i32 {narrow} to i64"),)
            for dest, value in zip(parts, bits, strict=True):
                emitter.write(f"store i64 {value}, ptr {emitter.slot(dest)}, align 8")
    for dest, source in scalar_aliases(function).items():
        bits = emitter.value(f"and i64 {emitter.operand(source)}, 4294967295")
        emitter.write(f"store i64 {bits}, ptr {emitter.slot(dest)}, align 8")
    emitter.write("br label %b0")
    for index in reachable:
        emitter.lines.append(f"b{index}:")
        for offset, inst in enumerate(blocks[index]):
            if (index, offset) in undefined_spills or (index, offset) in opaque:
                continue
            if (index, offset) in abstract_loads:
                emitter.write(f"store i64 0, ptr {emitter.slot(inst.destination)}, align 8")
                continue
            key = index, offset
            position = layout.slots.get(key, layout.addresses.get(key)) if layout else None
            emitter.instruction(inst, edges[index], None if position is None else layout.extent + position,
                                refs.get((index, offset)))
        if not blocks[index] or blocks[index][-1].op not in TERMINATORS:
            emitter.write(f"br label %b{edges[index][0]}")
    if any(blocks[i] and blocks[i][-1].op == "switch" and not blocks[i][-1].destination for i in reachable):
        emitter.lines.append("switch_out_of_range:")
        emitter.write("unreachable")
    declarations = intrinsic_declarations(intrinsics) if local_declarations else []
    emitter.lines[2:2] = emitter.allocations
    return "\n".join([*declarations, *emitter.lines, "}", ""])

def intrinsic_declarations(intrinsics):
    return [f"declare {result} @{name}({', '.join(parameters)})"
            for name, result, parameters in sorted(intrinsics)]


def mips_o32_register_leaf(function, signature):
    abi = function.native_abi
    if (abi not in MIPS_O32 or not function.internal
            or any(loc.offset is not None for loc in argument_layout(abi, signature))
            or any(inst.op in CALLS | TAIL_CALLS for inst in function.instructions)):
        return False
    blocks, labels = blocks_for(function)
    edges, _ = control_flow(blocks, labels)
    layout = locate_stack(abi, signature, blocks, edges, register_effects)
    return all(position < 0 for position in layout.slots.values())


def llvm_module(functions, externals=None, data_lines=(), data_names=(), vector_abi=None, tls_names=()):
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
    declarations = []
    for name, contract in externals.items():
        result, params = abi_header(contract, vector_abi)
        declarations.append(f"declare {result} @{name}({params})")
    names = set(contracts).union(data_names)
    intrinsics = set()
    definitions = []
    x87_entries = {function.name for function in functions if function.x87_return}
    # Clang can omit the O32 argument home area for a private, register-only leaf.
    # Verify the leaf never touches caller storage before accepting such calls.
    o32_register_leaves = {function.name for function in functions
                           if mips_o32_register_leaf(function, contracts[function.name])}
    for function in functions:
        caller = contracts[function.name]
        instructions = []
        for inst in function.instructions:
            if inst.op in {"call", "tailcall"}:
                callee = contracts.get(inst.callee)
                if (not callee or inst.signature not in (None, callee)
                        or sum(map(register_words, callee.parameters)) != len(inst.operands)):
                    raise ValueError(f"line {inst.line}: invalid call to {inst.callee} with {len(inst.operands)} arguments")
                inst = replace(inst, signature=callee)
                if (inst.op == "call" and function.native_abi in MIPS_O32 and inst.callee in o32_register_leaves):
                    inst = replace(inst, source_stack_size=0)
            if inst.op in {"call", "tailcall", "call_indirect", "tailcall_indirect"}:
                indirect = inst.op.endswith("_indirect")
                count = len(inst.operands) - indirect
                if inst.signature is None or count != sum(map(register_words, inst.signature.parameters)):
                    raise ValueError(f"line {inst.line}: invalid call arguments for the declared signature")
                if (inst.x87_result and inst.signature.result not in X87_RESULTS
                        or inst.callee in x87_entries and not inst.x87_result):
                    raise ValueError(f"line {inst.line}: invalid x87 call result")
                if inst.op not in TAIL_CALLS:
                    pair = function.native_abi == "riscv32" and inst.signature.result == "u64"
                    count = 2 if inst.x87_result or pair else register_words(inst.signature.result)
                    if len(inst.outputs) != count:
                        raise ValueError(f"line {inst.line}: call result does not match destination")
                elif inst.x87_result != function.x87_return:
                    raise ValueError(f"line {inst.line}: tail call uses the wrong x87 result convention")
            if inst.op == "ret" and len(inst.operands) != (2 if function.x87_return else register_words(caller.result)):
                raise ValueError(f"line {inst.line}: return does not match result type")
            if inst.op in TAIL_CALLS and inst.signature and inst.signature.result != caller.result:
                raise ValueError(f"line {inst.line}: tail call result type differs from the caller")
            instructions.append(inst)
        definitions.append(llvm_ir(replace(function, instructions=instructions), names, data_names, intrinsics,
                                   vector_abi, x87_entries, tls_names))
    metadata = (['!llvm.module.flags = !{!0}', '!0 = !{i32 2, !"s390x-visible-vector-ABI", i32 1}']
                if vector_abi == "s390x" and any(contract.has_vectors for contract in contracts.values()) else [])
    return "\n".join([*declarations, *intrinsic_declarations(intrinsics), *data_lines, *definitions, *metadata])
