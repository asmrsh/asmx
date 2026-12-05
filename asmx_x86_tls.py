"""Track ELF x86 TLS addresses and lift the Intel386 TLS instruction forms."""

from dataclasses import replace
import re

from asmx_data import Reference, SYMBOL_NAME

REGISTER = r"%e(?:ax|bx|cx|dx|si|di|bp)"
NUMBER = r"(?:0[xX][0-9A-Fa-f]+|[0-9]+)"
ADDRESS = re.compile(rf"\(({REGISTER})?(?:\s*,\s*({REGISTER})(?:\s*,\s*([1248]))?)?\)")
RELOCATION = re.compile(
    rf"({SYMBOL_NAME})@(NTPOFF|GOTNTPOFF|INDNTPOFF|TLSGD|TLSLDM|DTPOFF|TLSDESC|TLSCALL)"
    rf"(\s*[+-]\s*{NUMBER})?(\(.*\))?", re.I)
INDIRECT = re.compile(rf"([+-]?{NUMBER})?(\(.*\))")
TLS_BOUNDARY = "x86_tls_boundary"
PREFIX = "x86_tls_"
TP = PREFIX + "tp"
OFFSET = PREFIX + "offset"
GD = PREFIX + "gd"
LD = PREFIX + "ld"
DESC = PREFIX + "desc"
MODULE = PREFIX + "module"
MODULE_TPOFF = PREFIX + "module_tpoff"
MODULE_OFFSET = PREFIX + "module_offset"
DIRECT = PREFIX + "direct"
INDEXED = PREFIX + "indexed"
OPAQUE = {TP, OFFSET, GD, LD, DESC, MODULE, MODULE_TPOFF, MODULE_OFFSET}
OFFSET_BASES = {OFFSET: TP, MODULE_OFFSET: MODULE}
MODULE_BASE = "_TLS_MODULE_BASE_"


def module_descriptor(ref):
    return ref.symbol == MODULE_BASE and ref.kind in {PREFIX + "got_desc", PREFIX + "desc_call", DESC, MODULE, MODULE_TPOFF}


def number(token):
    token = "".join(token.split())
    return int(token, 16 if token.lstrip("+-").lower().startswith("0x") else 10)


def parts(text):
    if not text:
        return None, None, 1
    match = ADDRESS.fullmatch(text)
    if not match or not any(match.groups()[:2]):
        raise ValueError(f"unsupported i386 TLS address {text!r}")
    return match[1][1:] if match[1] else None, match[2][1:] if match[2] else None, int(match[3] or 1)


def symbol(text):
    match = RELOCATION.fullmatch(text)
    if not match:
        return None
    name, relocation, addend, address = match.groups()
    return Reference(name, number(addend) if addend else 0), relocation.lower(), *parts(address)


def delta(lift, index, scale):
    return (lift.value("mul32s", index, scale),) if index else ()


def materialized_sum(left, right):
    if not left or not right:
        return None
    if right.kind == MODULE_TPOFF:
        left, right = right, left
    if left.kind == MODULE_TPOFF:
        if right.kind == MODULE_OFFSET:
            return replace(right, kind=OFFSET)
        if right.kind == TP:
            return replace(left, kind=MODULE)
    if left.kind in OFFSET_BASES:
        left, right = right, left
    if OFFSET_BASES.get(right.kind) == left.kind:
        return replace(right, kind=DIRECT)
    return None


def memory(lift, op, value, text, displacement):
    segmented = text.startswith("%gs:")
    operand = text[4:] if segmented else text
    parsed = symbol(operand)
    if parsed is not None:
        ref, relocation, base, index, scale = parsed
        if segmented and relocation == "ntpoff" and not base:
            kind = INDEXED if index else DIRECT
        elif relocation == "dtpoff" and base:
            kind = PREFIX + ("module_segment_" if segmented else "module_") + ("indexed" if index else "address")
        else:
            raise ValueError(f"unsupported i386 TLS memory relocation {text!r}")
    elif segmented and (match := INDIRECT.fullmatch(operand)):
        base, index, scale = parts(match[2])
        if not base:
            raise ValueError("i386 TLS segment access requires a known offset register")
        ref = Reference("", number(match[1]) if match[1] else 0)
        kind = PREFIX + ("offset_indexed" if index else "offset_address")
    elif segmented:
        raise ValueError(f"unsupported i386 GS operand {text!r}")
    else:
        return False
    load = op.startswith("load")
    inputs = (() if load else (value,)) + delta(lift, index, scale)
    lift.emit("data_" + op, value if load else "", *inputs, reference=replace(ref, kind=kind), basis=base,
              reference_delta=displacement)
    return True


def instruction(lift, op, args, clobber):
    if op in {"call", "calll"} and len(args) == 1:
        if args[0].startswith("*") and (match := symbol(args[0][1:])) and match[1] == "tlscall":
            ref, _, base, index, _ = match
            if base != "eax" or index or ref.offset:
                raise ValueError("i386 GNU2 TLS call requires *symbol@TLSCALL(%eax)")
            lift.emit(TLS_BOUNDARY)
            lift.emit("reloc_high", "eax", reference=replace(ref, kind=PREFIX + "desc_call", anchor="ebx"), basis="eax")
            lift.invalidate()
            lift.aliases("eax", "eax")
            return True
        indirect = re.fullmatch(rf"\*___tls_get_addr@GOT\(({REGISTER})\)", args[0], re.I)
        if indirect or args[0] in {"___tls_get_addr@PLT", "___tls_get_addr"}:
            got = indirect[1][1:] if indirect else "ebx"
            lift.emit(TLS_BOUNDARY)
            lift.emit("data_addr", "eax", reference=Reference("", kind=PREFIX + "resolve", anchor=got), basis="eax")
            clobber()
            lift.aliases("eax", "eax")
            return True
    if op not in {"leal", "movl", "addl"} or len(args) != 2:
        return False
    src, dst = args
    parsed = symbol(src)
    if src != "%gs:0" and (parsed is None or (parsed[1] == "dtpoff" and op != "leal")):
        return False
    if not re.fullmatch(REGISTER, dst):
        raise ValueError("i386 TLS address calculation requires a 32-bit integer destination")
    target = dst[1:]
    if src == "%gs:0":
        if op == "movl":
            lift.emit("reloc_high", target, reference=Reference("", kind=TP))
            lift.aliases(target, target)
            return True
        if op == "addl":
            lift.emit("data_addr", target, reference=Reference("", kind=PREFIX + "offset_address"), basis=target)
            lift.invalidate()
            lift.aliases(target, target)
            return True
        return False
    ref, relocation, base, index, scale = parsed
    if op == "movl" and relocation in {"gotntpoff", "indntpoff"}:
        if index or ref.offset or bool(base) != (relocation == "gotntpoff"):
            raise ValueError("invalid i386 initial-exec TLS offset")
        lift.emit("reloc_high", target, reference=replace(ref, kind=PREFIX + "got_offset" if base else OFFSET), basis=base)
    elif op == "leal" and relocation in {"tlsgd", "tlsldm"}:
        if ref.offset or scale != 1 or (base is None) == (index is None) or target != "eax":
            raise ValueError("invalid i386 GNU TLS descriptor")
        kind = PREFIX + ("got_gd" if relocation == "tlsgd" else "got_ld")
        lift.emit("reloc_high", target, reference=replace(ref, kind=kind), basis=base or index)
    elif op == "leal" and relocation == "tlsdesc":
        if not base or index or ref.offset or target != "eax":
            raise ValueError("invalid i386 GNU2 TLS descriptor")
        lift.emit("reloc_high", target, reference=replace(ref, kind=PREFIX + "got_desc"), basis=base)
    elif op == "leal" and relocation == "ntpoff":
        if base:
            kind = PREFIX + ("tp_indexed" if index else "tp_address")
            lift.emit("data_addr", target, *delta(lift, index, scale), reference=replace(ref, kind=kind), basis=base)
        elif not index:
            lift.emit("reloc_high", target, reference=replace(ref, kind=OFFSET))
        else:
            raise ValueError("indexed i386 TLS offset requires a thread pointer")
    elif op == "leal" and relocation == "dtpoff":
        if base:
            kind = PREFIX + ("module_indexed" if index else "module_address")
            lift.emit("data_addr", target, *delta(lift, index, scale), reference=replace(ref, kind=kind), basis=base)
        elif not index:
            lift.emit("reloc_high", target, reference=replace(ref, kind=MODULE_OFFSET))
        else:
            raise ValueError("indexed i386 TLS offset requires a module base")
    elif op == "addl" and relocation == "gotntpoff" and base and not index and not ref.offset:
        lift.emit("data_addr", target, reference=replace(ref, kind=PREFIX + "got_address"), basis=base)
        lift.invalidate()
    else:
        return False
    lift.aliases(target, target)
    return True


def resolve(inst, tags):
    """Resolve a TLS operand to a named variable or a new opaque source value."""
    ref = inst.reference
    kind = ref.kind.removeprefix(PREFIX)
    high = tags.get(inst.basis)
    underlying = high.kind if high else None
    if kind.startswith("got_"):
        expected = "i386_gp"
        if underlying != expected:
            raise ValueError(f"line {inst.line}: i386 TLS relocation requires a GOT base in {inst.basis}")
        if kind == "got_address":
            target = tags.get(inst.destination)
            if target is None or target.kind != TP:
                raise ValueError(f"line {inst.line}: i386 TLS addition requires a source thread pointer")
            return replace(ref, kind=DIRECT), None
        produced = {"got_offset": OFFSET, "got_gd": GD, "got_ld": LD, "got_desc": DESC}[kind]
        return ref, replace(ref, kind=produced)
    elif kind == "desc_call":
        if underlying != DESC or high.symbol != ref.symbol:
            raise ValueError(f"line {inst.line}: GNU2 TLS call requires a matching descriptor in {inst.basis}")
        got = tags.get(ref.anchor)
        if ref.anchor and (got is None or got.kind != "i386_gp"):
            raise ValueError(f"line {inst.line}: i386 GNU2 TLS call requires a GOT base in ebx")
        return ref, replace(ref, kind=MODULE_TPOFF if ref.symbol == MODULE_BASE else OFFSET)
    elif kind == "resolve":
        if underlying not in {GD, LD}:
            raise ValueError(f"line {inst.line}: TLS resolver requires a descriptor in {inst.basis}")
        got = tags.get(ref.anchor)
        if ref.anchor and (got is None or got.kind != "i386_gp"):
            raise ValueError(f"line {inst.line}: i386 TLS resolver requires a GOT base in {ref.anchor}")
        if underlying == GD:
            return replace(high, kind=DIRECT), None
        return high, replace(high, kind=MODULE)
    elif kind == "offset_address" and inst.op == "data_addr" and underlying == MODULE_TPOFF and not ref.offset:
        return high, replace(high, kind=MODULE)
    elif kind.startswith("offset_"):
        expected = OFFSET
    elif kind.startswith("tp_"):
        expected = TP
    elif kind == "module_add" and underlying == MODULE_TPOFF:
        return ref, replace(ref, kind=OFFSET)
    elif kind in {"module_address", "module_indexed", "module_add"}:
        expected = MODULE
    elif kind.startswith("module_segment_"):
        expected = MODULE_TPOFF
    else:
        return ref, ref if ref.kind in OPAQUE else None
    if underlying != expected:
        abi = "x86-64" if inst.basis.startswith("r") else "i386"
        raise ValueError(f"line {inst.line}: no matching {abi} TLS relocation for {inst.basis}")
    symbol = high.symbol if expected == OFFSET else ref.symbol
    offset = ref.offset + (high.offset if expected == OFFSET else 0)
    return Reference(symbol, offset, INDEXED if kind.endswith("_indexed") else DIRECT), None
