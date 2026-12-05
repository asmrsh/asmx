"""Verify and lift PowerPC64 ELFv2 TLS references."""

from dataclasses import replace
import re

from asmx_data import Reference, SYMBOL_NAME
from asmx_tls import DIRECT, GD, LD, MODULE, MODULE_OFFSET, OFFSET, PREFIX, TLS_BOUNDARY

POWER_PREFIX = PREFIX + "power_"
RELOCATED = re.compile(rf"({SYMBOL_NAME})@(got@)?(tprel|dtprel|tlsgd|tlsld)(?:@(ha|l))?"
                       r"(\s*[+-]\s*(?:0[xX][0-9a-fA-F]+|\d+))?")
TLS_REGISTER = re.compile(rf"({SYMBOL_NAME})@tls")
TLS_CALL = re.compile(rf"bl\s+(__tls_get_addr)(@notoc)?\(({SYMBOL_NAME})@(tlsgd|tlsld)\)")
REGISTER = re.compile(r"r?([0-9]|[12][0-9]|3[01])")
MODES = {
    "tprel": (69, 70, 72, 95, 96),
    "dtprel": (74, 75, 77, 101, 102),
    "got_tlsgd": (79, 80, 82, None, None),
    "got_tlsld": (83, 84, 86, None, None),
    "got_tprel": (None, None, 90, 87, 88),
    "got_dtprel": (None, None, 94, 91, 92),
}
GOT_KINDS = {"got_tprel": OFFSET, "got_dtprel": MODULE_OFFSET, "got_tlsgd": GD, "got_tlsld": LD}
OPAQUE = {POWER_PREFIX + mode + "_high" for mode in MODES}
TOC_INPUTS = {POWER_PREFIX + mode + "_" + part for mode in GOT_KINDS for part in ("high", "low")}
TOC_CALLS = {POWER_PREFIX + "tlsgd_call", POWER_PREFIX + "tlsld_call"}


def requires_toc(inst):
    ref = inst.reference
    return ref.kind in TOC_INPUTS and not inst.basis or ref.kind in TOC_CALLS and ref.anchor != "notoc"


def site(text, line, registers):
    """Return the lift, exact relocations, and whether they address a whole instruction."""
    from asmx_ir import Instruction
    from asmx_power_data import DS_FORM, MEMORY, Site
    from asmx_reloc import reference

    if call := TLS_CALL.fullmatch(text):
        _, notoc, symbol, mode = call.groups()
        code = 107 if mode == "tlsgd" else 108
        ref = Reference(symbol, kind=POWER_PREFIX + mode + "_call", anchor="notoc" if notoc else None)
        inst = Instruction(line, "data_addr", "r3", reference=ref, basis="r3")
        return inst, (Site(inst, Reference(symbol), code), Site(inst, Reference(call[1]), 116 if notoc else 10)), True

    parts = text.split(None, 1)
    if len(parts) != 2 or not re.search(r"@(?:tprel|dtprel|tlsgd|tlsld|tls)\b", parts[1]):
        return None
    op, args = parts[0], [token.strip() for token in parts[1].split(",")]

    if len(args) == 3 and (marker := TLS_REGISTER.fullmatch(args[2])):
        use = REGISTER.fullmatch(args[1])
        kind = POWER_PREFIX + "offset_address"
        base = "r" + use[1] if use else None
        original = Reference(marker[1])
        if base not in registers or base == "r0" and op != "add":
            raise ValueError(f"line {line}: invalid PowerPC64 TLS indexed offset register")
        inst = address_operation(op, args[0], line, replace(original, kind=kind), base, registers, indexed=True)
        return inst, (Site(inst, original, 67),), True
    if len(args) == 3 and op == "add" and (marker := TLS_REGISTER.fullmatch(args[1])):
        return site(f"add {args[0]},{args[2]},{args[1]}", line, registers)

    if len(args) == 3 and op in {"addi", "addis"} and (base_register := REGISTER.fullmatch(args[1])):
        base, expression = "r" + base_register[1], args[2]
    elif len(args) == 2 and (memory := MEMORY.fullmatch(args[1])):
        base, expression = "r" + memory[2], memory[1]
    else:
        raise ValueError(f"line {line}: unsupported PowerPC64 TLS operand")
    match = RELOCATED.fullmatch(expression)
    if not match:
        raise ValueError(f"line {line}: invalid PowerPC64 TLS relocation")
    symbol, got, model, field, suffix = match.groups()
    family = ("got_" if got else "") + model
    if family not in MODES:
        raise ValueError(f"line {line}: unsupported PowerPC64 TLS relocation {expression}")
    original = reference(symbol + (suffix or ""))
    low, low_field, high, low_ds, low_field_ds = MODES[family]
    code = high if field == "ha" else (low_field_ds if field else low_ds) if op in DS_FORM else (low_field if field else low)
    if code is None or (got and original.offset):
        raise ValueError(f"line {line}: invalid PowerPC64 TLS relocation for {op}")
    ref = replace(original, kind=POWER_PREFIX + family + ("_high" if field == "ha" else "_low"))
    if field == "ha":
        expected = "r2" if got else "r13" if model == "tprel" else base
        rd = REGISTER.fullmatch(args[0])
        dest = "r" + rd[1] if rd else None
        if op != "addis" or base != expected or dest not in registers - {"r0"}:
            raise ValueError(f"line {line}: invalid PowerPC64 TLS high instruction")
        inst = Instruction(line, "reloc_high", dest, reference=ref, basis=base if model == "dtprel" and not got else None)
    else:
        if got:
            required = "ld" if model in {"tprel", "dtprel"} else "addi"
            if op != required or (base != "r2" if field is None else base not in registers - {"r0"}):
                raise ValueError(f"line {line}: unsupported PowerPC64 TLS GOT operand")
            rd = REGISTER.fullmatch(args[0])
            dest = "r" + rd[1] if rd else None
            if dest not in registers:
                raise ValueError(f"line {line}: invalid PowerPC64 TLS GOT destination")
            inst = Instruction(line, "reloc_high", dest, reference=ref, basis=None if base == "r2" else base)
        else:
            if field is None and model == "tprel":
                if base != "r13":
                    raise ValueError(f"line {line}: PowerPC64 TPREL operand requires r13")
                base = None
            elif model == "dtprel" and field is None:
                ref = replace(ref, kind=POWER_PREFIX + "dtprel_short")
            elif base not in registers - {"r0"}:
                raise ValueError(f"line {line}: invalid PowerPC64 TLS low base")
            inst = address_operation(op, args[0], line, ref, base, registers)
    return inst, (Site(inst, original, code),), False


def address_operation(op, value, line, ref, base, registers, indexed=False):
    from asmx_ir import Instruction
    from asmx_power_data import FP_MEMORY, LOADS, STORES

    vsx = {"lxsdx": "lfd", "stxsdx": "stfd", "lxsspx": "lfs", "stxsspx": "stfs"}
    plain = vsx.get(op, op.removesuffix("x")) if indexed else op
    if indexed and not op.endswith("x") and op != "add":
        raise ValueError(f"line {line}: invalid PowerPC64 TLS indexed opcode")
    floating = plain in FP_MEMORY
    match = re.fullmatch(r"(?:f|vs)?([0-9]|[12][0-9]|3[01])", value) if floating else REGISTER.fullmatch(value)
    reg = ("f" if floating else "r") + match[1] if match else None
    if not reg or not floating and reg not in registers:
        raise ValueError(f"line {line}: invalid PowerPC64 TLS register")
    if plain in STORES:
        return Instruction(line, "data_" + STORES[plain], "", (reg,), reference=ref, basis=base)
    if plain in LOADS or plain in {"addi", "add"}:
        operation = "data_" + LOADS[plain] if plain in LOADS else "data_addr"
        return Instruction(line, operation, reg, reference=ref, basis=base)
    raise ValueError(f"line {line}: unsupported PowerPC64 TLS opcode {op}")


def call_instructions(inst):
    from asmx_frame import POWER_TOC
    from asmx_ir import Instruction

    volatile = ("r0", *(f"r{i}" for i in range(4, 13)), "CTR", "cr0", "cr1", "cr5", "cr6", "cr7",
                "xer_ca", "xer_ov")
    if inst.reference.anchor == "notoc":
        volatile += (POWER_TOC,)
    return [Instruction(inst.line, TLS_BOUNDARY, ""), inst,
            *(Instruction(inst.line, "undef", reg) for reg in volatile)]


def resolve(inst, tags):
    ref = inst.reference
    basis = tags.get(inst.basis)
    kind = ref.kind.removeprefix(POWER_PREFIX)
    if kind in {"tlsgd_call", "tlsld_call"}:
        expected = GD if kind == "tlsgd_call" else LD
        target = replace(ref, kind=expected, anchor=None)
        if basis != target:
            raise ValueError(f"line {inst.line}: PowerPC64 TLS call requires the matching descriptor in r3")
        return (replace(target, kind=DIRECT), None) if expected == GD else (ref, replace(target, kind=MODULE))
    if kind == "offset_address":
        if basis != replace(ref, kind=OFFSET):
            raise ValueError(f"line {inst.line}: PowerPC64 @tls operand has no matching TLS offset")
        return replace(ref, kind=DIRECT), None
    if kind == "dtprel_high" or kind == "dtprel_short":
        if not basis or basis.kind != MODULE:
            raise ValueError(f"line {inst.line}: PowerPC64 DTPREL operand requires a module base")
        return (ref, ref) if kind.endswith("_high") else (replace(ref, kind=DIRECT), None)
    if kind.endswith("_high"):
        return ref, ref
    model = kind.removesuffix("_low")
    if inst.basis and basis != replace(ref, kind=POWER_PREFIX + model + "_high"):
        raise ValueError(f"line {inst.line}: PowerPC64 TLS low operand has no matching high relocation")
    if model in GOT_KINDS:
        return ref, replace(ref, kind=GOT_KINDS[model])
    return replace(ref, kind=DIRECT), None
