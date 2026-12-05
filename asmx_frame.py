"""Validate source ABI argument slots, private frames and preserved registers."""

from collections import deque
from dataclasses import dataclass, field, replace

from asmx_types import (MIPS_O32, SPARC_ABIS, SPARC32_STACK_ARGUMENTS, SPARC32_WINDOW_BYTES,
                        SPARC_STACK_ARGUMENTS, SPARC_WINDOW_BYTES, Signature, stack_extent, stack_ranges,
                        stack_word_size, x86_stack_alignment)
from asmx_tls import TLS_BOUNDARY, TLS_BOUNDARY_ALT_LINK, TLS_BOUNDARY_ARM_DESC
from asmx_power_tls import requires_toc as power_tls_requires_toc
import asmx_sparc_imm as sparc_imm


STACK_ADJUST = "frame_adjust"
STACK_RESET = "frame_reset"
STACK_REALIGN = "frame_realign"
SAVE_REGISTER = "frame_save_register"
RESTORE_REGISTER = "frame_restore_register"
FRAME_ANCHOR = "frame_anchor"
FRAME_ADDRESS = "frame_address"
FRAME_ALIGN = "frame_align"
FRAME_LOAD_ADDRESS = "frame_load_address"
FRAME_STORE_ADDRESS = "frame_store_address"
OPAQUE_STORE = "frame_opaque_store"
FRAME_PRESERVED_LOAD = "frame_load_preserved"
FRAME_PRESERVED_STORE = "frame_store_preserved"
LOONG_FRAME_INPUT = "frame_loong_vector_input"
LOONG_FRAME_RESULT = "frame_loong_vector_result"
LOONG_FRAME_POINTERS = {LOONG_FRAME_INPUT, LOONG_FRAME_RESULT}
LINK = "link_address"
READ_LINK = "read_link"
WRITE_LINK = "write_link"
POWER_TOC = "$power_toc"
S390_SP = "$s390_sp"
S390_SET_SP = "s390_set_sp"
S390_NILL = "s390_nill"
S390_LINK_LOAD = "frame_s390_link_load"
S390_LINK_STORE = "frame_s390_link_store"
S390_SWITCH_SLOT = "frame_check_switch_slot"
LOONG_SAVED_FPR = frozenset(f"freg{i}_lo" for i in range(24, 32))
MIPS_O32_SAVED_FPR = frozenset(f"freg{i}_lo" for i in range(20, 32))
MIPS_O32_FP64_SAVED_FPR = frozenset(f"freg{i}_{half}" for i in range(20, 32, 2) for half in ("lo", "hi"))
MIPS_SAVED_FPR = frozenset(f"freg{i}_lo" for i in range(24, 32))
SPLIT_SAVED_FPR = {"loongarch64": LOONG_SAVED_FPR, "mips64": MIPS_SAVED_FPR, "mips64el": MIPS_SAVED_FPR}
S390_SAVED_FPR = frozenset(f"f{i}_hi" for i in range(8, 16))
CALLS = {"call", "call_indirect", TLS_BOUNDARY, TLS_BOUNDARY_ALT_LINK, TLS_BOUNDARY_ARM_DESC}
RETURNS = {"ret", "tailcall", "tailcall_indirect"}
FRAME_POINTER = {"x86_64": "rbp", "aarch64": "x29", "riscv32": "reg8", "riscv64": "reg8", "loongarch64": "r22", "s390x": "r11",
                 "mips64": "r30", "mips64el": "r30", **dict.fromkeys(MIPS_O32, "r30"), "i386": "ebp"}
CALLEE_SAVED = {
    **dict.fromkeys(SPARC_ABIS, frozenset()),
    **dict.fromkeys(MIPS_O32, frozenset(f"r{i}" for i in (*range(16, 24), 30)) | MIPS_O32_SAVED_FPR),
    **{abi: frozenset(f"r{i}" for i in (*range(16, 24), 28, 30)) | MIPS_SAVED_FPR
       for abi in ("mips64", "mips64el")},
    "loongarch64": frozenset(f"r{i}" for i in range(22, 32)) | LOONG_SAVED_FPR,
    "s390x": frozenset(f"r{i}" for i in range(6, 14)) | S390_SAVED_FPR,
    "x86_64": frozenset(("rbx", "rbp", "r12", "r13", "r14", "r15")),
    "i386": frozenset(("ebx", "esi", "edi", "ebp")),
    "aarch64": frozenset((*[f"x{i}" for i in range(19, 30)], *[f"v{i}" for i in range(8, 16)])),
    **dict.fromkeys(("riscv32", "riscv64"),
                    frozenset(f"{prefix}{i}" for prefix in ("reg", "freg") for i in (8, 9, *range(18, 28)))),
    "armv7": frozenset([f"r{i}" for i in range(4, 12)] + [f"s{i}" for i in range(16, 32)]),
    "powerpc": frozenset([f"{prefix}{i}" for prefix in ("r", "f") for i in range(14, 32)] + ["cr2", "cr3", "cr4"]),
    "powerpc64le": frozenset([f"{prefix}{i}" for prefix in ("r", "f") for i in range(14, 32)] + ["cr2", "cr3", "cr4"]),
    "powerpc64": frozenset([f"{prefix}{i}" for prefix in ("r", "f") for i in range(14, 32)] + ["cr2", "cr3", "cr4"]),
}
POWER_RED_ZONES = {"powerpc64le": 288, "powerpc64": 288}
RED_ZONES = {**POWER_RED_ZONES, "x86_64": 128}
FIRST_STACK_ARGUMENT = {"x86_64": 8, "i386": 4, "powerpc": 8, "powerpc64le": 96, "powerpc64": 96, "s390x": 160,
                        "sparcv9": SPARC_STACK_ARGUMENTS, "sparc": SPARC32_STACK_ARGUMENTS}


def entry_stack_offset(abi):
    return FIRST_STACK_ARGUMENT.get(abi, 0)


def outgoing_stack_size(abi, inst):
    if inst.source_stack_size is not None:
        return inst.source_stack_size
    count = len(inst.operands) - (inst.op == "call_indirect")
    signature = inst.source_call_signature or inst.signature or Signature.integers(count)
    if inst.source_argument_count is not None:
        signature = replace(signature, parameters=signature.parameters[:inst.source_argument_count])
    return stack_extent(abi, signature)


def stack_access_size(inst, word):
    op = inst.op
    if inst.atomic_stack:
        return inst.alignment
    if op in LOONG_FRAME_POINTERS:
        return 32
    if op in {SAVE_REGISTER, RESTORE_REGISTER, OPAQUE_STORE, FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE,
              FRAME_LOAD_ADDRESS, FRAME_STORE_ADDRESS}:
        return 8 if inst.precision == "f64" else word
    width = op.removeprefix("frame_").removeprefix("load").removeprefix("store").removesuffix("s")
    return int(width) // 8


def i386_frame_alias(inst, anchors, possible):
    """Resolve uses of a private stack address without materializing a guest pointer."""
    basis = inst.basis
    if basis in possible and not inst.op.startswith("frame_"):
        if basis not in anchors:
            raise ValueError(f"line {inst.line}: ambiguous i386 source stack address in {basis}")
        if inst.op in {"mov", "i386_addr"}:
            offset = inst.operands[1] if inst.op == "i386_addr" else 0
            return replace(inst, op=FRAME_ANCHOR, operands=(offset,))
        op = "frame_" + inst.op
        operands = inst.operands[1:]
        if inst.op == "store32" and operands[1] in CALLEE_SAVED["i386"]:
            op = FRAME_PRESERVED_STORE
        elif inst.op == "load32" and inst.destination in CALLEE_SAVED["i386"]:
            op = FRAME_PRESERVED_LOAD
        inst = replace(inst, op=op, operands=operands)
    if not inst.propagate_undefined and any(value in possible for value in inst.operands):
        raise ValueError(f"line {inst.line}: i386 source stack address used as ordinary data")
    return inst


def sparc_frame_alias(abi, inst, anchors, constants):
    bias, width = (0, 32) if abi == "sparc" else (2047, 64)
    if not inst.operands:
        return inst
    first, *rest = inst.operands
    if inst.op in {sparc_imm.ADJUST, sparc_imm.OFFSET}:
        value = sparc_imm.get(first, constants)
        if value is None:
            raise ValueError(f"line {inst.line}: SPARC frame offset requires a constant register value")
        offset = sparc_imm.signed(value * rest[0], width)
        if inst.op == sparc_imm.ADJUST:
            return replace(inst, op=STACK_ADJUST, operands=(offset,))
        return replace(inst, op=FRAME_ANCHOR, operands=(offset - bias,))
    if (inst.atomic_stack or inst.op.startswith(("frame_load", "frame_store"))) and isinstance(first, str):
        value = sparc_imm.get(first, constants)
        if value is None:
            raise ValueError(f"line {inst.line}: SPARC indexed frame access requires a constant register value")
        return replace(inst, operands=(sparc_imm.signed(value, width) - bias, *rest))
    if first not in anchors:
        return inst
    if inst.op.startswith("atomic_rmw_"):
        return replace(inst, atomic_stack=True, operands=(inst.atomic_offset, *rest), basis=first,
                       atomic_offset=0)
    if inst.op.startswith("store") and (value := sparc_imm.get(rest[0], constants)) is not None:
        lowered = replace(inst, op="frame_" + inst.op, basis=first,
                          operands=(sparc_imm.signed(value, width), *rest[1:]))
        return replace(lowered, alignment=stack_access_size(lowered, 8))
    if inst.op == "mov":
        return replace(inst, op=FRAME_ANCHOR, basis=first, operands=(0,))
    if inst.op in {"add", "sub", "i386_add", "i386_sub"} and (value := sparc_imm.get(rest[0], constants)) is not None:
        offset = sparc_imm.signed(value if inst.op.endswith("add") else -value, width)
        return replace(inst, op=FRAME_ANCHOR, basis=first, operands=(offset,))
    if inst.op == "or" and (value := sparc_imm.get(rest[0], constants)) is not None and value < (8 if abi == "sparc" else 16):
        # The source entry stack is aligned, so its low address bits are known.
        offset = value & ~anchors[first]
        return replace(inst, op=FRAME_ANCHOR, basis=first, operands=(offset,))
    return inst


def word_frame_alias(abi, inst, possible):
    if not inst.operands:
        return inst
    first, *rest = inst.operands
    if first in possible:
        if inst.op.startswith(("load", "store")):
            if inst.op.startswith("store") and rest[-1] in possible:
                raise ValueError(f"line {inst.line}: {abi} source stack address used as ordinary data")
            op = "frame_" + inst.op
            register = rest[-1] if inst.op.startswith("store") else inst.destination
            if abi == "riscv32" and register in CALLEE_SAVED[abi]:
                if inst.op in {"load32", "store32"} and register.startswith("reg"):
                    op = FRAME_PRESERVED_LOAD if inst.op == "load32" else FRAME_PRESERVED_STORE
                elif inst.op in {"load64", "store64"} and register.startswith("freg"):
                    op = FRAME_PRESERVED_LOAD if inst.op == "load64" else FRAME_PRESERVED_STORE
                    inst = replace(inst, precision="f64")
            return replace(inst, op=op, basis=first, operands=tuple(rest))
        if inst.op == "mov":
            return replace(inst, op=FRAME_ANCHOR, basis=first, operands=(0,))
        if inst.op in {"i386_add", "i386_sub"} and isinstance(rest[0], int):
            offset = rest[0] if inst.op == "i386_add" else -rest[0]
            return replace(inst, op=FRAME_ANCHOR, basis=first, operands=(offset,))
    if any(operand in possible for operand in inst.operands):
        raise ValueError(f"line {inst.line}: {abi} source stack address used as ordinary data")
    return inst


def s390_frame_alias(inst, anchors, possible):
    """Resolve private z/Architecture stack pointers before checking register reads."""
    op = inst.op
    if op == S390_SET_SP:
        basis, = inst.operands
        if basis not in anchors:
            raise ValueError(f"line {inst.line}: source stack pointer requires an unambiguous frame address")
        return replace(inst, op=STACK_RESET, operands=(0,), basis=basis)
    if op in {S390_LINK_LOAD, S390_LINK_STORE} and inst.basis and inst.basis not in possible:
        offset, = inst.operands
        if op == S390_LINK_LOAD:
            return replace(inst, op="load64", destination="r14", operands=(inst.basis, offset), basis=None, clobbers=(LINK,))
        if "r14" in possible:
            raise ValueError(f"line {inst.line}: source stack pointer escapes the private frame")
        return replace(inst, op="store64", operands=(inst.basis, offset, "r14"), basis=None)
    if not inst.operands:
        return inst
    if op == "frame_store64" and inst.operands[1] in anchors:
        return replace(inst, op=FRAME_STORE_ADDRESS)
    first, *rest = inst.operands
    if first in anchors:
        if op in {"mov", "add", "s390_add"} and (not rest or isinstance(rest[0], int)):
            return replace(inst, op=FRAME_ANCHOR, operands=(rest[0] if rest else 0,), basis=first,
                           clobbers=(*inst.clobbers, *inst.extra_outputs), extra_outputs=())
        if op == S390_NILL:
            return replace(inst, op=FRAME_ALIGN, operands=(), basis=first,
                           clobbers=(*inst.clobbers, *inst.extra_outputs), extra_outputs=(), register_slice=None)
        if op.startswith("atomic_") and not any(value in possible for value in rest):
            return replace(inst, atomic_stack=True, atomic_offset=0,
                           operands=(inst.atomic_offset, *rest), basis=first)
        if op == "store64" and rest[-1] in anchors:
            return replace(inst, op=FRAME_STORE_ADDRESS, operands=tuple(rest), basis=first)
        if op.startswith(("load", "store")) and not any(value in possible for value in rest):
            return replace(inst, op="frame_" + op, operands=tuple(rest), basis=first)
    if any(value in possible for value in inst.operands):
        raise ValueError(f"line {inst.line}: ambiguous or unsupported use of source stack address")
    return inst


@dataclass
class Layout:
    extent: int
    incoming_start: int
    incoming_end: int
    slots: dict[tuple[int, int], int]
    depths: dict[tuple[int, int], int]
    linkage_end: int = 0
    result_slots: dict[str, int] = field(default_factory=dict)
    addresses: dict[tuple[int, int], int] = field(default_factory=dict)

    @property
    def size(self):
        return self.extent + max(self.incoming_end, self.linkage_end)


def sparc_call_area(inst, abi="sparcv9"):
    # The TLS resolver takes a descriptor in %o0 and needs no argument home area.
    return SPARC_WINDOW_BYTES if abi == "sparcv9" and inst.op == TLS_BOUNDARY else entry_stack_offset(abi)


def locate_stack(abi, signature, blocks, edges, register_effects, entry_residue=0):
    """Derive source SP/FP coordinates at each access and check call-frame geometry."""
    if abi is None:
        return None
    incoming = stack_extent(abi, signature)
    argument_offset = entry_stack_offset(abi)
    start = argument_offset if incoming else 0
    stack_origin = 0 if abi in {"sparc", "powerpc"} else argument_offset
    window = SPARC32_WINDOW_BYTES if abi == "sparc" else SPARC_WINDOW_BYTES
    word = stack_word_size(abi)
    red_zone = RED_ZONES.get(abi, 0)
    call_alignment = 8 if abi in {"armv7", "s390x", "sparc"} | MIPS_O32 else 16
    stack_alignment = 8 if abi == "sparc" else word if abi in {"armv7", "s390x", "i386"} | MIPS_O32 else 16
    power = abi in POWER_RED_ZONES
    s390 = abi == "s390x"
    linkage = 24 if power else 8 if abi == "powerpc" else 0
    layout = Layout(0, start, start + incoming, {}, {}, linkage_end=linkage)
    entry = {0: (0, {}, set(), {})}
    spilled_at_entry = {0: {}}
    pending = deque([0])
    # Keep the original operands available while another predecessor can still reach a join.
    normalized = {}
    while pending:
        block = pending.popleft()
        depth, anchors, possible, constants = entry[block]
        anchors = anchors.copy()
        constants = constants.copy()
        possible = possible.copy()
        spilled_addresses = spilled_at_entry[block].copy()
        line = 1
        for offset, inst in enumerate(blocks[block]):
            key = block, offset
            if abi in SPARC_ABIS:
                layout.addresses.pop(key, None)
            if abi in {"i386", "riscv32"} | MIPS_O32 | SPARC_ABIS or s390:
                if s390:
                    lowered = s390_frame_alias(inst, anchors, possible)
                elif abi == "i386":
                    lowered = i386_frame_alias(inst, anchors, possible)
                elif abi in SPARC_ABIS:
                    lowered = sparc_frame_alias(abi, inst, anchors, constants)
                else:
                    lowered = word_frame_alias(abi, inst, possible)
                if lowered is not inst:
                    normalized[key] = lowered
                else:
                    normalized.pop(key, None)
                inst = lowered
            line = inst.line
            base = -depth
            if abi in SPARC_ABIS and inst.op.startswith("load"):
                pointer, displacement, *_ = inst.operands
                if pointer in anchors and (value := sparc_imm.get(displacement, constants)) is not None:
                    position = anchors[pointer] + sparc_imm.signed(value, 8 * word)
                    width = stack_access_size(replace(inst, op="frame_" + inst.op), word)
                    private = -depth + window <= position and position + width <= 0
                    incoming = (window <= position
                                and position + width <= max(layout.incoming_end, argument_offset))
                    if not private and not incoming:
                        raise ValueError(f"line {line}: SPARC aliased access overlaps inaccessible window space")
            if inst.basis and (inst.atomic_stack or inst.op.startswith("frame_")):
                if inst.basis not in anchors:
                    raise ValueError(f"line {line}: no matching source frame pointer for {inst.basis}")
                base = anchors[inst.basis]
            if inst.op in {S390_LINK_LOAD, S390_LINK_STORE}:
                offset, = inst.operands
                load_link = inst.op == S390_LINK_LOAD
                if base + offset == 14 * word:
                    inst = replace(inst, op=RESTORE_REGISTER if load_link else SAVE_REGISTER, destination=LINK,
                                   clobbers=("r14",) if load_link else (), alignment=8)
                elif load_link:
                    inst = replace(inst, op="frame_load64", destination="r14", clobbers=(LINK,))
                else:
                    spilled = "r14" in anchors
                    if not spilled and "r14" in possible:
                        raise ValueError(f"line {line}: ambiguous source stack address in r14")
                    inst = replace(inst, op=FRAME_STORE_ADDRESS if spilled else "frame_store64",
                                   operands=(offset, "r14"))
                normalized[key] = inst
            op = inst.op
            writes, kills = register_effects(inst)
            folded = sparc_imm.fold(inst, constants) if abi in SPARC_ABIS else None
            for register in (*writes, *kills):
                anchors.pop(register, None)
                possible.discard(register)
                constants.pop(register, None)
            if folded is not None and inst.destination:
                constants[inst.destination] = folded
            if op in {FRAME_ANCHOR, FRAME_ALIGN}:
                position = base + inst.operands[0] if op == FRAME_ANCHOR else base - (base + entry_residue) % inst.alignment
                anchors[inst.destination] = position
                if abi in SPARC_ABIS and inst.destination != "fp":
                    private = -depth + window <= position <= 0
                    incoming = window <= position <= max(layout.incoming_end, argument_offset)
                    if not private and not incoming:
                        raise ValueError(f"line {line}: SPARC frame address overlaps inaccessible window space")
                    if incoming:
                        layout.linkage_end = max(layout.linkage_end, argument_offset)
                    layout.addresses[key] = position
                if abi in {"i386", "riscv32", "s390x"} | MIPS_O32:
                    possible.add(inst.destination)
            elif op in {STACK_ADJUST, STACK_RESET, STACK_REALIGN}:
                if op == STACK_REALIGN:
                    alignment = inst.operands[0] if inst.operands else 32
                    depth += (entry_residue - stack_origin - depth) % alignment
                else:
                    depth = depth + inst.operands[0] if op == STACK_ADJUST else -(base + inst.operands[0])
                if not 0 <= depth < (1 << 31):
                    raise ValueError(f"line {line}: source stack adjustment exceeds the private frame")
                if abi != "x86_64" and depth % stack_alignment:
                    raise ValueError(f"line {line}: source stack adjustment breaks {stack_alignment}-byte alignment")
                layout.extent = max(layout.extent, depth)
                layout.depths[key] = depth
                spilled_addresses = {position: address for position, address in spilled_addresses.items()
                                     if position >= -depth}
            elif op in LOONG_FRAME_POINTERS:
                position = anchors.get(inst.operands[0])
                if position is None:
                    layout.slots.pop(key, None)
                    layout.result_slots.pop(inst.destination, None)
                else:
                    if position < -depth or position + 32 > 0:
                        raise ValueError(f"line {line}: LoongArch vector pointer outside the private frame")
                    if (position + entry_residue) % 32:
                        raise ValueError(f"line {line}: LoongArch vector pointer is not 32-byte aligned")
                    layout.slots[key] = position
                    if op == LOONG_FRAME_RESULT:
                        layout.result_slots[inst.destination] = position
            elif op in CALLS:
                if abi == "x86_64" and inst.signature:
                    alignment = x86_stack_alignment(inst.signature)
                else:
                    alignment = 4 if op == TLS_BOUNDARY_ARM_DESC else call_alignment
                if (entry_residue - stack_origin - depth) % alignment:
                    raise ValueError(f"line {line}: source stack is misaligned at call")
                if power and depth < 32:
                    raise ValueError(f"line {line}: PowerPC64 call requires a 32-byte linkage area")
                outgoing = outgoing_stack_size(abi, inst)
                needed = outgoing
                if power:
                    needed += 96 if outgoing else 32
                elif s390 or abi == "powerpc":
                    needed += entry_stack_offset(abi)
                elif abi in SPARC_ABIS:
                    needed += sparc_call_area(inst, abi)
                if needed > depth:
                    raise ValueError(f"line {line}: outgoing stack arguments exceed the private frame")
                layout.depths[key] = depth
                spilled_addresses = dict(without_overlap(spilled_addresses.items(), -depth, -depth + needed, word))
            elif op in RETURNS:
                if depth:
                    raise ValueError(f"line {line}: return or tail call with an unbalanced source stack")
                if (abi == "x86_64" and op != "ret" and inst.signature
                        and entry_residue % x86_stack_alignment(inst.signature)):
                    raise ValueError(f"line {line}: source stack is misaligned at tail call")
            elif op == S390_SWITCH_SLOT:
                position = base + inst.operands[0]
                if position < -depth or position + word > 0:
                    raise ValueError(f"line {line}: jump table selector spill is outside the private frame")
            elif inst.atomic_stack or op.startswith("frame_"):
                position = base + inst.operands[0]
                end = position + stack_access_size(inst, word)
                private = -depth - red_zone <= position and end <= 0
                if abi in SPARC_ABIS and private and position < -depth + window:
                    raise ValueError(f"line {line}: source access overlaps the SPARC register-window spill area")
                if inst.atomic_stack and not private:
                    raise ValueError(f"line {line}: atomic stack access outside the private frame")
                incoming_slot = start <= position and end <= layout.incoming_end
                linkage_slot = (power and 16 <= position and end <= layout.linkage_end
                                or abi == "powerpc" and 4 <= position and end <= layout.linkage_end)
                if abi in SPARC_ABIS and window <= position and end <= argument_offset:
                    linkage_slot = True
                    layout.linkage_end = max(layout.linkage_end, end)
                if (s390 and op in {SAVE_REGISTER, RESTORE_REGISTER}
                        and inst.destination not in S390_SAVED_FPR):
                    if op == SAVE_REGISTER and inst.destination == S390_SP and depth:
                        raise ValueError(f"line {line}: cannot save an adjusted z/Architecture stack pointer as the entry value")
                    saved_number = {LINK: 14, S390_SP: 15}.get(inst.destination)
                    if saved_number is None and inst.destination in CALLEE_SAVED[abi]:
                        saved_number = int(inst.destination[1:])
                    if saved_number is None or position != saved_number * word:
                        raise ValueError(f"line {line}: invalid z/Architecture register save slot")
                    linkage_slot = True
                    layout.linkage_end = max(layout.linkage_end, end)
                if not private and not incoming_slot and not linkage_slot:
                    raise ValueError(f"line {line}: stack access outside the private frame or incoming arguments")
                if (position + entry_residue - stack_origin) % inst.alignment:
                    raise ValueError(f"line {line}: source stack access is not {inst.alignment}-byte aligned")
                layout.extent = max(layout.extent, -position)
                layout.slots[key] = position
                if s390:
                    if op == "frame_load64" and position in spilled_addresses:
                        anchors[inst.destination] = spilled_addresses[position]
                        possible.add(inst.destination)
                        normalized[key] = replace(inst, op=FRAME_LOAD_ADDRESS)
                    elif op.startswith("frame_store") or op == SAVE_REGISTER or (inst.atomic_stack and op != "atomic_load_pair"):
                        spilled_addresses = dict(without_overlap(spilled_addresses.items(), position, end, word))
                        if op == FRAME_STORE_ADDRESS:
                            if not private:
                                raise ValueError(f"line {line}: source stack pointer stored outside the private frame")
                            spilled_addresses[position] = anchors[inst.operands[1]]
                            normalized[key] = replace(inst, operands=(inst.operands[0],))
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
            common_constants = constants.copy() if old is None else {
                register: value for register, value in old[3].items() if constants.get(register) == value
            }
            incoming_state = depth, shared, possible.copy() if old is None else old[2] | possible, common_constants
            old_spills = spilled_at_entry.get(successor)
            shared_spills = spilled_addresses.copy() if old_spills is None else {
                position: address for position, address in old_spills.items() if spilled_addresses.get(position) == address
            }
            if incoming_state != old or shared_spills != old_spills:
                entry[successor] = incoming_state
                spilled_at_entry[successor] = shared_spills
                pending.append(successor)
    for (block, offset), instruction in normalized.items():
        blocks[block][offset] = instruction
    for block, offset in layout.addresses:
        blocks[block][offset] = replace(blocks[block][offset], op=FRAME_ADDRESS)
    return layout


def same_stack_objects(abi, blocks, original, alternate):
    """Prove that differing entry alignment only renames private stack bytes."""
    if original.slots.keys() != alternate.slots.keys():
        return False
    forward, backward = {}, {}
    for key, position in original.slots.items():
        block, index = key
        inst = blocks[block][index]
        width = stack_access_size(inst, stack_word_size(abi))
        other = alternate.slots[key]
        if (position + width > 0 or other + width > 0) and position != other:
            return False
        for left, right in zip(range(position, position + width), range(other, other + width)):
            if forward.setdefault(left, right) != right or backward.setdefault(right, left) != left:
                return False
    for key, depth in original.depths.items():
        block, index = key
        inst = blocks[block][index]
        if inst.op in CALLS:
            outgoing = outgoing_stack_size(abi, inst)
            if abi in {"s390x", "powerpc"}:
                outgoing += entry_stack_offset(abi)
            other_depth = alternate.depths[key]
            red_zone = RED_ZONES.get(abi, 0)
            for left, right in forward.items():
                if (-depth - red_zone <= left < -depth + outgoing) != (-other_depth - red_zone <= right < -other_depth + outgoing):
                    return False
    return True


@dataclass(frozen=True)
class State:
    data: frozenset[int]
    saved: frozenset[tuple[int, str]] = frozenset()
    dirty: frozenset[str] = frozenset()
    tokens: frozenset[tuple[str, str]] = frozenset()
    possible_tokens: frozenset[tuple[str, str]] = frozenset()

    def join(self, other):
        return State(self.data & other.data, self.saved & other.saved, self.dirty | other.dirty,
                     self.tokens & other.tokens, self.possible_tokens | other.possible_tokens)


def without_overlap(saved, start, end, word):
    return {(position, reg) for position, reg in saved if position + word <= start or position >= end}


def validate_frame(abi, signature, blocks, edges, undefined_spills, layout, register_effects):
    """Require initialized bytes and an intact return convention on every path."""
    if layout is None:
        return set(), set()
    preserved = CALLEE_SAVED[abi] | {LINK}
    if abi in MIPS_O32 and signature.mips_o32_float == "fp64":
        preserved = (preserved - MIPS_O32_SAVED_FPR) | MIPS_O32_FP64_SAVED_FPR
    word = stack_word_size(abi)
    red_zone = RED_ZONES.get(abi, 0)
    incoming = frozenset(layout.incoming_start + start + byte
                         for start, size in stack_ranges(abi, signature) for byte in range(size))
    power = abi in POWER_RED_ZONES
    s390 = abi == "s390x"
    incoming_tokens = frozenset((reg, reg) for reg in CALLEE_SAVED[abi]) if power else frozenset()
    if power:
        preserved |= {POWER_TOC}
    token_moves = {"mov", "frame_store64", WRITE_LINK}
    if abi == "powerpc":
        token_moves.add("frame_store32")
    split_fpr = SPLIT_SAVED_FPR.get(abi, ())
    entry = {0: State(incoming, tokens=incoming_tokens, possible_tokens=incoming_tokens)}
    abstract_loads = set()
    opaque_restores = set()
    opaque_saves = set()
    pending = deque([0])
    while pending:
        block = pending.popleft()
        state = entry[block]
        data, saved, dirty = set(state.data), set(state.saved), set(state.dirty)
        tokens, possible_tokens = set(state.tokens), set(state.possible_tokens)
        for offset, inst in enumerate(blocks[block]):
            line, op = inst.line, inst.op
            key = block, offset
            writes, kills = register_effects(inst)
            save_slot_restore = op == FRAME_PRESERVED_LOAD and (layout.slots[key], inst.destination) in saved
            if (power and POWER_TOC in dirty and inst.reference
                    and (power_tls_requires_toc(inst) or not inst.basis
                         and inst.reference.kind in {"power_toc", "power_toc_slot", "power_got"})):
                raise ValueError(f"line {line}: PowerPC64 TOC access requires restoring r2 after an indirect call")
            token_inputs = {(reg, origin) for reg, origin in possible_tokens if reg in inst.operands}
            origin = None
            if token_inputs:
                if op not in token_moves or len(token_inputs) != 1 or not token_inputs <= tokens:
                    raise ValueError(f"line {line}: source return address or preserved register used as ordinary data")
                _, origin = next(iter(token_inputs))
            changed = set(writes) | set(kills)
            tokens = {pair for pair in tokens if pair[0] not in changed}
            possible_tokens = {pair for pair in possible_tokens if pair[0] not in changed}
            if op != RESTORE_REGISTER and not save_slot_restore:
                dirty.update(preserved.intersection((*writes, *kills)))
                if s390:
                    # The ABI saves the entire FPR, including writes to its lower word.
                    dirty.update(reg.removesuffix("_lo") + "_hi" for reg in writes
                                 if reg.endswith("_lo") and reg.removesuffix("_lo") + "_hi" in S390_SAVED_FPR)
                if split_fpr:
                    dirty.update(reg.removesuffix("_hi") + "_lo" for reg in writes
                                 if reg.endswith("_hi") and reg.removesuffix("_hi") + "_lo" in split_fpr)
            if op == READ_LINK:
                if LINK in dirty:
                    raise ValueError(f"line {line}: source link register no longer holds the incoming return address")
                tokens.add((inst.destination, LINK))
                possible_tokens.add((inst.destination, LINK))
            elif op == WRITE_LINK:
                if origin != LINK:
                    raise ValueError(f"line {line}: source link register requires the saved return address")
                dirty.discard(LINK)
            elif op == "mov" and origin is not None:
                tokens.add((inst.destination, origin))
                possible_tokens.add((inst.destination, origin))
                if inst.destination == origin:
                    dirty.discard(origin)
            elif op in {STACK_ADJUST, STACK_RESET, STACK_REALIGN}:
                start = -layout.depths[key] - red_zone
                data = {byte for byte in data if byte >= start}
                saved = {(position, reg) for position, reg in saved if position >= start}
            elif op in CALLS:
                outgoing = outgoing_stack_size(abi, inst)
                if power:
                    sp = -layout.depths[key]
                    # The callee can use its red zone, linkage slots, and allocated parameter save area.
                    start, end = sp - red_zone, sp + (96 + outgoing if outgoing else 32)
                    toc_slot = (sp + 24, POWER_TOC)
                    toc_saved = toc_slot in saved
                    data.difference_update(range(start, end))
                    saved = without_overlap(saved, start, end, word)
                    if toc_saved:
                        saved.add(toc_slot)
                    if op == "call_indirect":
                        dirty.add(POWER_TOC)
                elif outgoing or s390 or red_zone or abi in SPARC_ABIS | {"powerpc"}:
                    sp = -layout.depths[key]
                    start = sp - red_zone
                    end = sp + outgoing
                    if s390 or abi == "powerpc":
                        end += entry_stack_offset(abi)
                    elif abi in SPARC_ABIS:
                        end += sparc_call_area(inst, abi)
                    data.difference_update(range(start, end))
                    saved = without_overlap(saved, start, end, word)
                # SPARC calls overwrite %o7 while the saved window retains %i7.
                if abi not in {"x86_64", "i386"} | SPARC_ABIS and op != TLS_BOUNDARY_ALT_LINK:
                    dirty.add(LINK)
                if layout.result_slots:
                    for operand in inst.operands:
                        if operand in layout.result_slots:
                            position = layout.result_slots[operand]
                            saved = without_overlap(saved, position, position + 32, word)
                            data.update(range(position, position + 32))
            elif op in RETURNS:
                if LINK in dirty:
                    raise ValueError(f"line {line}: return without restoring the source link register")
                if modified := dirty - {POWER_TOC}:
                    raise ValueError(f"line {line}: return with modified callee-saved registers: {', '.join(sorted(modified))}")
            elif key in layout.slots:
                position = layout.slots[key]
                end = position + stack_access_size(inst, word)
                bytes_used = set(range(position, end))
                if inst.atomic_stack and op != "atomic_store_pair" and not bytes_used <= data:
                    raise ValueError(f"line {line}: atomic read of uninitialized stack data")
                if op in LOONG_FRAME_POINTERS:
                    if op == LOONG_FRAME_INPUT and not bytes_used <= data:
                        raise ValueError(f"line {line}: read of uninitialized LoongArch vector input")
                elif op == FRAME_PRESERVED_STORE and position < 0 and inst.operands[1] not in dirty:
                    opaque_saves.add(key)
                    data.difference_update(bytes_used)
                    saved = without_overlap(saved, position, end, word)
                    saved.add((position, inst.operands[1]))
                elif save_slot_restore:
                    opaque_restores.add(key)
                    dirty.discard(inst.destination)
                elif op == SAVE_REGISTER:
                    register = inst.destination
                    if register in dirty:
                        if register == POWER_TOC:
                            raise ValueError(f"line {line}: cannot save a clobbered PowerPC64 TOC pointer")
                        description = "source link register" if register == LINK else register
                        raise ValueError(f"line {line}: {description} no longer holds its incoming value")
                    data.difference_update(bytes_used)
                    saved = without_overlap(saved, position, end, word)
                    saved.add((position, register))
                elif op == RESTORE_REGISTER:
                    register = inst.destination
                    if (position, register) not in saved:
                        if register == POWER_TOC:
                            raise ValueError(f"line {line}: stack slot does not hold the saved PowerPC64 TOC pointer")
                        expected = "the source return address" if register == LINK else f"the saved register {register}"
                        raise ValueError(f"line {line}: stack slot does not hold {expected}")
                    dirty.discard(register)
                elif op == FRAME_LOAD_ADDRESS or op == "atomic_load_pair" and inst.atomic_stack:
                    continue
                elif inst.vector and inst.vector.op == "mask_store":
                    # A conditional write can invalidate a save but cannot initialize a slot on every path.
                    saved = without_overlap(saved, position, end, word)
                elif op.startswith("frame_load"):
                    opaque_restores.discard(key)
                    restored = next((reg for slot, reg in saved if slot == position), None) if power or abi == "powerpc" else None
                    if op == f"frame_load{8 * word}" and restored is not None:
                        abstract_loads.add(key)
                        tokens.add((inst.destination, restored))
                        possible_tokens.add((inst.destination, restored))
                        if inst.destination == restored:
                            dirty.discard(restored)
                    elif not bytes_used <= data:
                        if inst.propagate_undefined:
                            opaque_restores.add(key)
                        else:
                            raise ValueError(f"line {line}: read of uninitialized stack data")
                else:
                    opaque_saves.discard(key)
                    saved = without_overlap(saved, position, end, word)
                    if origin is not None:
                        data.difference_update(bytes_used)
                        saved.add((position, origin))
                    elif op in {OPAQUE_STORE, FRAME_STORE_ADDRESS} or key in undefined_spills:
                        data.difference_update(bytes_used)
                    else:
                        data.update(bytes_used)
        outgoing_state = State(frozenset(data), frozenset(saved), frozenset(dirty),
                               frozenset(tokens), frozenset(possible_tokens))
        for successor in edges[block]:
            old = entry.get(successor)
            joined = outgoing_state if old is None else old.join(outgoing_state)
            if joined != old:
                entry[successor] = joined
                pending.append(successor)
    return abstract_loads, opaque_saves | opaque_restores
