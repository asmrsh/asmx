"""Lift MIPS ELF TLS operands with checked register provenance."""

from dataclasses import replace
import re

from asmx_data import Reference, STT_TLS
from asmx_types import MIPS_O32
from asmx_tls import DIRECT, GD, LD, MODULE, MODULE_OFFSET, OFFSET, PREFIX, TP, TLS_BOUNDARY

MIPS_PREFIX = PREFIX + "mips_"
LE_HIGH = MIPS_PREFIX + "le_high"
LD_HIGH = MIPS_PREFIX + "ld_high"
LE_BASE = MIPS_PREFIX + "le_base"
LD_BASE = MIPS_PREFIX + "ld_base"
LE_LOW = MIPS_PREFIX + "le_low"
LD_LOW = MIPS_PREFIX + "ld_low"
ENTRY = MIPS_PREFIX + "entry"
ENTRY_HIGH = MIPS_PREFIX + "entry_high"
ENTRY_LOW = MIPS_PREFIX + "entry_low"
ENTRY_CHECK = MIPS_PREFIX + "entry_check"
RESOLVE = MIPS_PREFIX + "resolve"
IE = MIPS_PREFIX + "ie"
OPAQUE = {LE_HIGH, LD_HIGH, LE_BASE, LD_BASE, ENTRY, ENTRY_HIGH}
RESOLVER = "__tls_get_addr"
HIGH = {"tprel_hi": LE_HIGH, "dtprel_hi": LD_HIGH}
LOW = {"tprel_lo": LE_LOW, "dtprel_lo": LD_LOW}
DESCRIPTORS = {"tlsgd": GD, "tlsldm": LD}
EXPRESSIONS = "tprel_lo|dtprel_lo|gottprel"
RELOC = re.compile(r"%(tprel_hi|dtprel_hi|tprel_lo|dtprel_lo|tlsgd|tlsldm)\(([^()]+)\)")


def immediate(lift, op, args, operand, reference):
    if op == "rdhwr":
        if len(args) != 2 or args[1] != "$29":
            raise ValueError("MIPS TLS supports only RDHWR hardware register 29")
        destination = operand(args[0])
        if destination:
            lift.emit("reloc_high", destination, reference=Reference("", kind=TP))
        return True
    if len(args) < 2 or not (match := RELOC.fullmatch(args[-1])):
        return False
    kind, expression = match.groups()
    destination = operand(args[0]) or "$mips_discard"
    if kind in HIGH and op == "lui" and len(args) == 2:
        lift.emit("reloc_high", destination, reference=reference(expression, HIGH[kind]))
        return True
    add = "addiu" if lift.abi in MIPS_O32 else "daddiu"
    if kind in LOW and op == add and len(args) == 3:
        lift.emit("data_addr", destination, reference=reference(expression, LOW[kind]), basis=operand(args[1]))
        return True
    if kind in DESCRIPTORS and op == add and len(args) == 3:
        ref = reference(expression, DESCRIPTORS[kind])
        if ref.offset:
            raise ValueError("MIPS TLS descriptor requires an unadjusted symbol")
        lift.emit("reloc_high", destination, reference=ref, basis=operand(args[1]))
        return True
    raise ValueError(f"unsupported MIPS TLS relocation {kind} on {op}")


def memory(lift, displacement, operation, register, base, reference):
    if match := re.fullmatch(rf"%({EXPRESSIONS})\(([^()]+)\)", displacement):
        kind, expression = match.groups()
        if kind == "gottprel":
            ref = reference(expression, IE)
            expected = "load32" if lift.abi in MIPS_O32 else "load64"
            if operation != expected or not register or ref.offset:
                raise ValueError("MIPS GOTTPREL requires a pointer-width load of an unadjusted symbol")
            lift.emit("reloc_high", register, reference=ref, basis=base)
        else:
            ref = reference(expression, LOW[kind])
            if operation.startswith("load"):
                lift.emit("data_" + operation, register or "$mips_discard", reference=ref, basis=base)
            else:
                lift.emit("data_" + operation, "", register, reference=ref, basis=base)
        return True
    return False


def resolver_call(lift, volatile):
    lift.emit(TLS_BOUNDARY)
    lift.emit("data_addr", "r2", reference=Reference("", kind=RESOLVE), basis="r4")
    for register in (*volatile, "r28") if lift.abi in MIPS_O32 else volatile:
        if register != "r2":
            lift.emit("undef", register)


def join_high(left, right):
    if not left or not right:
        return None
    if right.kind in HIGH.values():
        left, right = right, left
    if (left.kind, right.kind) == (LE_HIGH, TP):
        return replace(left, kind=LE_BASE)
    if (left.kind, right.kind) == (LD_HIGH, MODULE):
        return replace(left, kind=LD_BASE)
    return None


def resolve(inst, tags, abi):
    ref = inst.reference
    base = tags.get(inst.basis)
    kind = ref.kind
    if kind in {IE, GD, LD, ENTRY, ENTRY_HIGH}:
        if not base or base.kind != "mips_gp":
            mode = "O32" if abi in MIPS_O32 else "N64"
            raise ValueError(f"line {inst.line}: MIPS TLS GOT access requires a proven {mode} GOT base")
        return ref, replace(ref, kind=OFFSET) if kind == IE else ref
    if kind == ENTRY_LOW:
        if base != replace(ref, kind=ENTRY_HIGH):
            raise ValueError(f"line {inst.line}: MIPS TLS resolver CALL_LO requires its matching CALL_HI")
        return base, replace(ref, kind=ENTRY)
    if kind == ENTRY_CHECK:
        if not base or base.kind != ENTRY:
            raise ValueError(f"line {inst.line}: MIPS TLS call requires the resolver address in $25")
        return base, None
    if kind == RESOLVE:
        if base and base.kind == GD:
            return replace(base, kind=DIRECT), None
        if base and base.kind == LD:
            return base, replace(base, kind=MODULE)
        raise ValueError(f"line {inst.line}: MIPS TLS call requires a descriptor in $4 after its delay slot")
    if kind in {LE_LOW, LD_LOW}:
        full, partial, relative = (LE_BASE, LE_HIGH, OFFSET) if kind == LE_LOW else (LD_BASE, LD_HIGH, MODULE_OFFSET)
        if base == replace(ref, kind=full):
            return replace(ref, kind=DIRECT), None
        if inst.op == "data_addr" and base == replace(ref, kind=partial):
            return ref, replace(ref, kind=relative)
        raise ValueError(f"line {inst.line}: MIPS TLS low relocation requires its matching high part and base")
    return ref, ref


def virtual(ref):
    return ref.kind in {ENTRY, ENTRY_HIGH, MODULE}


def source_symbols(symbols, external_data, functions):
    if any(inst.reference and inst.reference.kind == ENTRY_CHECK
           for function in functions for inst in function.instructions) and any(
               symbol.name == RESOLVER and symbol.section for symbol in symbols):
        raise ValueError("MIPS TLS input cannot replace the system resolver")
    return {symbol.name for symbol in symbols
            if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
