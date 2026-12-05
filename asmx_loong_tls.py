"""Lift LoongArch ELF TLS instructions and validate symbolic address sequences."""

from dataclasses import replace
import re

from asmx_data import Reference
from asmx_frame import LINK
from asmx_tls import DESC, DIRECT, GD, OFFSET, PREFIX, TP, TLS_BOUNDARY, materialized_sum

LOONG_PREFIX = PREFIX + "loong_"
TP_REGISTER = "$loong_tp"
TP_NAMES = {"$tp", "$r2"}
RESOLVER = "__tls_get_addr"
PART = re.compile(r"%([a-z0-9_]+)\(([^()]+)\)")

LE_HIGH, LE_RELAX_HIGH, LE_RELAX_BASE, LE_LOW, LE_WIDE = (
    LOONG_PREFIX + kind for kind in ("le_high", "le_relax_high", "le_relax_base", "le_low", "le_wide")
)
DESC_ENTRY = LOONG_PREFIX + "desc_entry"
RESOLVER_ENTRY = LOONG_PREFIX + "resolver_entry"
RESOLVER_LOAD = "loong_tls_resolver_load"
PAGE = {"ie_pc_hi20": "ie", "gd_pc_hi20": "gd", "ld_pc_hi20": "gd", "desc_pc_hi20": "desc"}
PCADDI = {"gd_pcrel_20": GD, "ld_pcrel_20": GD, "desc_pcrel_20": DESC}
GOT = {"ie": LOONG_PREFIX + "ie_slot", "gd": GD, "desc": DESC, "resolver": LOONG_PREFIX + "resolver_slot"}
WIDE = {"ie": "ie", "got": "gd", "desc": "desc"}
MACROS = {"la.tls.le": OFFSET, "la.tls.ie": OFFSET, "la.tls.gd": GD, "la.tls.ld": GD, "la.tls.desc": OFFSET}
OPAQUE = {LE_HIGH, LE_RELAX_HIGH, LE_RELAX_BASE, LE_LOW, LE_WIDE, DESC_ENTRY, RESOLVER_ENTRY,
          GOT["ie"], GOT["resolver"]}
OPAQUE.update(LOONG_PREFIX + group + "_" + part for group in GOT for part in ("page", "low12", "low20", "wide"))


def resolver_symbol(ref):
    return ref.symbol == RESOLVER and ref.kind in OPAQUE | {LOONG_PREFIX + "resolver_near"}


def tls_low_relocation(token):
    match = PART.fullmatch(token)
    if match and match[1] == "le_lo12_r":
        return match[2]
    return None


def resolve_call(lift, invalidate, indirect=None):
    lift.emit(TLS_BOUNDARY)
    if indirect:
        lift.emit("data_addr", "r4", reference=Reference("", kind=LOONG_PREFIX + "call_resolver"), basis=indirect)
    else:
        lift.emit("data_addr", "r4", reference=Reference("", kind=PREFIX + "resolve"), basis="r4")
    invalidate({"r4"})


def instruction(lift, op, args, register, operand, loads, stores, invalidate):
    from asmx_reloc import reference

    def writable(token):
        reg = register(token)
        if reg in {"r0", "sp"}:
            raise ValueError("LoongArch TLS relocation requires a writable general register")
        return reg

    if op in MACROS and len(args) == 2:
        dest, source = args
        ref = reference(source, MACROS[op])
        if ref.offset:
            raise ValueError("LoongArch TLS macro requires an unadjusted symbol")
        if op == "la.tls.desc":
            if writable(dest) != "r4":
                raise ValueError("LoongArch TLSDESC macro requires a0")
            lift.emit(TLS_BOUNDARY)
        lift.emit("reloc_high", writable(dest), reference=ref)
        return True
    if op == "bl" and len(args) == 1 and args[0].removesuffix("@PLT") == RESOLVER:
        resolve_call(lift, invalidate)
        return True
    if ((op == "move" and len(args) == 2) or (op == "addi.d" and len(args) == 3 and args[2] == "0")) and args[1] in TP_NAMES:
        lift.emit("reloc_high", writable(args[0]), reference=Reference("", kind=TP))
        return True
    if len(args) < 2 or not (match := PART.fullmatch(args[-1])):
        return False
    kind, symbol = match.groups()
    if op == "pcalau12i" and len(args) == 2 and (kind in PAGE or kind == "got_pc_hi20" and symbol == RESOLVER):
        group = PAGE.get(kind, "resolver")
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LOONG_PREFIX + group + "_page"))
    elif op == "pcaddi" and len(args) == 2 and kind in PCADDI:
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, PCADDI[kind]))
    elif op == "lu12i.w" and len(args) == 2 and kind in {"le_hi20_r", "le_hi20"}:
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LE_RELAX_HIGH if kind.endswith("_r") else LE_HIGH))
    elif op == "add.d" and len(args) == 4 and kind == "le_add_r" and args[2] in TP_NAMES:
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LE_RELAX_BASE), basis=register(args[1]))
    elif (op in loads | stores or op == "addi.d") and len(args) == 3 and kind == "le_lo12_r":
        ref = reference(symbol, LOONG_PREFIX + "le_address")
        basis = register(args[1])
        if op in stores:
            lift.emit("data_" + stores[op], "", operand(args[0]), reference=ref, basis=basis)
        else:
            operation = "data_addr" if op == "addi.d" else "data_" + loads[op]
            lift.emit(operation, writable(args[0]), reference=ref, basis=basis)
    elif op == "ori" and len(args) == 3 and kind == "le_lo12":
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LE_LOW), basis=register(args[1]))
    elif op == "lu32i.d" and len(args) == 2 and kind == "le64_lo20":
        dest = writable(args[0])
        lift.emit("reloc_high", dest, reference=reference(symbol, LE_WIDE), basis=dest)
    elif op == "lu52i.d" and len(args) == 3 and kind == "le64_hi12":
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LOONG_PREFIX + "le_full"), basis=register(args[1]))
    elif op in {"addi.d", "ld.d"} and len(args) == 3 and kind in {"ie_pc_lo12", "got_pc_lo12", "desc_pc_lo12"}:
        group = {"ie_pc_lo12": "ie", "got_pc_lo12": "resolver" if symbol == RESOLVER else "gd",
                 "desc_pc_lo12": "desc"}[kind]
        base = register(args[1])
        if op == "ld.d" and group not in {"ie", "resolver"}:
            return False
        if op == "addi.d" and base != "r0" and group not in {"gd", "desc"}:
            return False
        stage = "low12" if base == "r0" and op == "addi.d" else "near"
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LOONG_PREFIX + group + "_" + stage),
                  basis=base if stage == "near" else None)
    elif (wide := re.fullmatch(r"(ie|got|desc)64_pc_(lo20|hi12)", kind)) and (
            (op == "lu32i.d" and len(args) == 2 and wide[2] == "lo20")
            or (op == "lu52i.d" and len(args) == 3 and wide[2] == "hi12")):
        group = "resolver" if wide[1] == "got" and symbol == RESOLVER else WIDE[wide[1]]
        base = args[0] if wide[2] == "lo20" else args[1]
        stage = "low20" if wide[2] == "lo20" else "wide"
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, LOONG_PREFIX + group + "_" + stage),
                  basis=register(base))
    elif op == "ld.d" and len(args) == 3 and kind == "desc_ld":
        lift.emit("reloc_high", writable(args[0]), reference=reference(symbol, DESC_ENTRY), basis=register(args[1]))
    elif op == "jirl" and len(args) == 3 and kind == "desc_call" and register(args[0]) == LINK:
        lift.emit(TLS_BOUNDARY)
        lift.emit("reloc_high", "r4", reference=reference(symbol, LOONG_PREFIX + "desc_call"), basis=register(args[1]))
    else:
        return False
    return True


def resolve(inst, tags):
    ref = inst.reference
    high = tags.get(inst.basis)
    kind = ref.kind.removeprefix(LOONG_PREFIX)
    if kind == "call_resolver":
        descriptor = tags.get("r4")
        if not high or high.kind != RESOLVER_ENTRY or not descriptor or descriptor.kind != GD:
            raise ValueError(f"line {inst.line}: LoongArch TLS resolver call requires a GOT resolver and TLS descriptor")
        return replace(descriptor, kind=DIRECT), None
    if inst.basis is None:
        return ref, ref
    if kind == "desc_call":
        if high != replace(ref, kind=DESC_ENTRY) or tags.get("r4") != replace(ref, kind=DESC):
            raise ValueError(f"line {inst.line}: LoongArch TLSDESC call requires matching descriptor and resolver")
        return ref, replace(ref, kind=OFFSET)
    stages = {
        "le_relax_base": (LE_RELAX_HIGH, LE_RELAX_BASE),
        "le_address": (LE_RELAX_BASE, DIRECT),
        "le_low": (LE_HIGH, LE_LOW),
        "le_wide": (LE_LOW, LE_WIDE),
        "le_full": (LE_WIDE, OFFSET),
        "desc_entry": (DESC, DESC_ENTRY),
    }
    for group in GOT:
        stages[group + "_low20"] = (LOONG_PREFIX + group + "_low12", ref.kind)
        stages[group + "_wide"] = (LOONG_PREFIX + group + "_low20", ref.kind)
        stages[group + "_near"] = (LOONG_PREFIX + group + "_page",
                                  {"ie": OFFSET, "resolver": RESOLVER_ENTRY}.get(group, GOT[group]))
    expected, result = stages[kind]
    if high != replace(ref, kind=expected):
        raise ValueError(f"line {inst.line}: LoongArch TLS {kind} has no matching relocation in {inst.basis}")
    bound = replace(ref, kind=result)
    return (bound, None) if result == DIRECT else (ref, bound)


def plain_address(inst, tags):
    if inst.op == "add" and all(isinstance(value, str) for value in inst.operands):
        left, right = (tags.get(reg) for reg in inst.operands)
        if not left or not right:
            return None
        left = replace(left, kind=OFFSET) if left.kind == LE_LOW else left
        right = replace(right, kind=OFFSET) if right.kind == LE_LOW else right
        if ref := materialized_sum(left, right):
            return ref
        for group, kind in GOT.items():
            wide, page = LOONG_PREFIX + group + "_wide", LOONG_PREFIX + group + "_page"
            if {left.kind, right.kind} == {wide, page} and (left.symbol, left.offset) == (right.symbol, right.offset):
                return replace(left, kind=kind)
    elif inst.op in {"load64", RESOLVER_LOAD} and inst.operands[1] == 0:
        base = tags.get(inst.operands[0])
        if base and base.kind == GOT["resolver"]:
            return replace(base, kind=RESOLVER_ENTRY)
        if inst.op == "load64" and base and base.kind == GOT["ie"]:
            return replace(base, kind=OFFSET)
        if inst.op == RESOLVER_LOAD:
            raise ValueError(f"line {inst.line}: LoongArch link-register load requires a TLS resolver GOT slot")
    return None
