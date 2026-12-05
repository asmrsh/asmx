"""Decode AArch64 ELF TLS accesses and validate the register-pair provenance."""

from dataclasses import replace
import re

from asmx_data import Reference, SYMBOL_NAME
from asmx_frame import LINK
from asmx_tls import DESC, DIRECT, GD, LD, MODULE, OFFSET, PREFIX, TP, TLS_BOUNDARY

A64_PREFIX = PREFIX + "a64_"
ENTRY = A64_PREFIX + "entry"
PAGE_KINDS = {"tprel_hi12", "dtprel_hi12", "gottprel", "tlsdesc", "tlsgd", "tlsldm"}
LOW_KINDS = {
    "tprel_lo12": ("tprel_hi12", DIRECT),
    "tprel_lo12_nc": ("tprel_hi12", DIRECT),
    "dtprel_lo12": ("dtprel_hi12", DIRECT),
    "dtprel_lo12_nc": ("dtprel_hi12", DIRECT),
    "gottprel_lo12": ("gottprel", OFFSET),
    "tlsdesc_lo12": ("tlsdesc", DESC),
    "tlsdesc_entry": ("tlsdesc", ENTRY),
    "tlsgd_lo12": ("tlsgd", GD),
    "tlsldm_lo12_nc": ("tlsldm", LD),
}
OPAQUE = {ENTRY, *(A64_PREFIX + kind for kind in PAGE_KINDS)}
RELOC = re.compile(rf"#?:([a-z0-9_]+):({SYMBOL_NAME})(\s*[+-]\s*(?:0[xX][\da-fA-F]+|\d+))?")


def mark_calls(code):
    lines = code.splitlines()
    pending = None
    for index, line in enumerate(lines):
        if not line:
            continue
        if pending is not None:
            site, symbol = pending
            call = re.fullmatch(r"blr\s+(x[0-9]+)", line)
            if not call:
                raise ValueError(f"line {site + 1}: .tlsdesccall must be followed by BLR")
            lines[site] = ""
            lines[index] = f".tlsdesccall {symbol}, {call[1]}"
            pending = None
        elif marker := re.fullmatch(rf"\.tlsdesccall\s+({SYMBOL_NAME})", line):
            pending = index, marker[1]
    if pending is not None:
        raise ValueError(f"line {pending[0] + 1}: missing TLSDESC BLR")
    return "\n".join(lines)


def instruction(op, args, line, register, number, volatile):
    from asmx_ir import Instruction, clobber_flags

    def tls_register(token):
        return LINK if token in {"x30", "lr"} else register(token)

    if op == "mrs" and len(args) == 2 and args[1].lower() == "tpidr_el0":
        return [Instruction(line, "reloc_high", register(args[0]), reference=Reference("", kind=TP))]
    if op == ".tlsdesccall" and len(args) == 2:
        symbol, resolver = args
        return [Instruction(line, TLS_BOUNDARY, ""),
                Instruction(line, "reloc_high", "x0", reference=Reference(symbol, kind=A64_PREFIX + "call"),
                            basis=tls_register(resolver)), *clobber_flags(line)]
    if op == "bl" and args in (["__tls_get_addr"], ["__tls_get_addr@PLT"]):
        return [Instruction(line, TLS_BOUNDARY, ""),
                Instruction(line, "data_addr", "x0", reference=Reference("", kind=PREFIX + "resolve"), basis="x0"),
                *(Instruction(line, "undef", reg) for reg in volatile if reg != "x0"), *clobber_flags(line)]

    basis = None
    if op == "ldr" and len(args) == 2:
        access = re.fullmatch(r"\[(x[0-9]+),\s*(#?:[^]]+)\]", args[1])
        basis, token = access.groups() if access else (None, args[1])
    elif op in {"adr", "adrp", "add"} and len(args) >= 2:
        token = args[2] if op == "add" and len(args) >= 3 else args[1]
        basis = args[1] if op == "add" else None
    else:
        return []
    match = RELOC.fullmatch(token)
    if not match or match[1] not in PAGE_KINDS | LOW_KINDS.keys():
        return []
    kind, symbol, addend = match.groups()
    offset = number("".join(addend.split())) if addend else 0
    target = args[0]
    if not target.startswith("x") or target == "xzr" or basis and (not basis.startswith("x") or basis == "xzr"):
        raise ValueError("AArch64 TLS address relocation requires 64-bit general registers")
    if op == "ldr" and kind == "tlsdesc_lo12":
        kind = "tlsdesc_entry"
    if op == "adr" and len(args) == 2 and kind in {"tlsgd", "tlsldm", "tlsdesc"} and not offset:
        full = {"tlsgd": GD, "tlsldm": LD, "tlsdesc": DESC}[kind]
        return [Instruction(line, "reloc_high", tls_register(target), reference=Reference(symbol, kind=full))]
    if op == "ldr" and basis is None and kind == "gottprel" and not offset:
        return [Instruction(line, "reloc_high", tls_register(target), reference=Reference(symbol, kind=OFFSET))]
    if op in {"adr", "adrp"}:
        valid = op == "adrp" and len(args) == 2 and kind in PAGE_KINDS - {"tprel_hi12", "dtprel_hi12"}
    elif op == "ldr":
        valid = kind in {"gottprel_lo12", "tlsdesc_entry"}
    else:
        high = kind in {"tprel_hi12", "dtprel_hi12"}
        valid = (high and (len(args) == 3 or len(args) == 4 and args[3] == "lsl #12")
                 or len(args) == 3 and kind in LOW_KINDS.keys() - {"gottprel_lo12", "tlsdesc_entry"})
    if not valid or offset and not kind.startswith(("tprel_", "dtprel_")):
        raise ValueError(f"invalid AArch64 TLS {kind} relocation on {op}")
    output = "data_addr" if kind.startswith(("tprel_lo12", "dtprel_lo12")) else "reloc_high"
    return [Instruction(line, output, tls_register(target), reference=Reference(symbol, offset, A64_PREFIX + kind),
                        basis=tls_register(basis) if basis else None)]


def resolve(inst, tags):
    ref = inst.reference
    kind = ref.kind.removeprefix(A64_PREFIX)
    high = tags.get(inst.basis)
    if kind in PAGE_KINDS:
        expected = {"tprel_hi12": TP, "dtprel_hi12": MODULE}.get(kind)
        if expected and (not high or high.kind != expected):
            raise ValueError(f"line {inst.line}: AArch64 TLS {kind} requires its matching base")
        return ref, ref
    if kind == "call":
        desc = tags.get("x0")
        if desc != replace(ref, kind=DESC) or high != replace(ref, kind=ENTRY):
            raise ValueError(f"line {inst.line}: TLSDESC call requires matching descriptor and resolver registers")
        return ref, replace(ref, kind=OFFSET)
    if kind == "entry":
        return ref, ref
    page, result = LOW_KINDS[kind]
    checked = {"tprel_lo12": TP, "dtprel_lo12": MODULE}.get(kind)
    if high != replace(ref, kind=A64_PREFIX + page) and (not checked or not high or high.kind != checked):
        raise ValueError(f"line {inst.line}: AArch64 TLS {kind} has no matching high relocation in {inst.basis}")
    bound = replace(ref, kind=result)
    return (bound, None) if result == DIRECT else (ref, bound)
