"""Lift RISC-V ELF TLS relocations and verify their register provenance."""

from dataclasses import replace
import re

from asmx_data import Reference, SYMBOL_NAME
from asmx_tls import DESC, DIRECT, GD, OFFSET, PREFIX, TP, TLS_BOUNDARY, TLS_BOUNDARY_ALT_LINK

RV_PREFIX = PREFIX + "rv_"
LE_HIGH = RV_PREFIX + "le_high"
LE_BASE = RV_PREFIX + "le_base"
IE_HIGH = RV_PREFIX + "ie_high"
GD_HIGH = RV_PREFIX + "gd_high"
DESC_HIGH = RV_PREFIX + "desc_high"
DESC_ENTRY = RV_PREFIX + "desc_entry"
OPAQUE = {LE_HIGH, LE_BASE, IE_HIGH, GD_HIGH, DESC_HIGH, DESC_ENTRY}

HIGH = {
    "tprel_hi": LE_HIGH, "tls_ie_pcrel_hi": IE_HIGH,
    "tls_gd_pcrel_hi": GD_HIGH, "tlsdesc_hi": DESC_HIGH,
}
DESCRIPTOR_LOWS = {"tlsdesc_load_lo": DESC_ENTRY, "tlsdesc_add_lo": DESC}
RELOC = re.compile(r"%([a-z0-9_]+)\(([^()]+)\)(?:\(([^()]+)\))?")
THREAD_POINTER = {"tp", "x4"}


def instruction(op, args, line, register, labels, volatile, vector_volatile, xlen=64):
    # The IR module also imports the relocation resolver below.
    from asmx_float import rv_fp
    from asmx_ir import Instruction
    from asmx_reloc import RV_LOADS, RV_STORES, reference

    def writable(token):
        result = register(token)
        if result == "reg0":
            raise ValueError("RISC-V TLS relocation cannot write the zero register")
        return result

    if ((op in {"call", "jal"} and args in (["__tls_get_addr"], ["__tls_get_addr@plt"]))
            or op == "jal" and len(args) == 2 and args[0] in {"ra", "x1"} and args[1] == "__tls_get_addr"):
        return [Instruction(line, TLS_BOUNDARY, ""),
                Instruction(line, "data_addr", "reg10", reference=Reference("", kind=PREFIX + "resolve"),
                            basis="reg10"),
                *(Instruction(line, "undef", reg) for reg in volatile if reg != "reg10")]
    if op in {"la.tls.ie", "la.tls.gd"} and len(args) == 2:
        ref = reference(args[1], OFFSET if op == "la.tls.ie" else GD)
        if ref.offset:
            raise ValueError("RISC-V TLS GOT reference requires an unadjusted symbol")
        return [Instruction(line, "reloc_high", writable(args[0]), reference=ref)]
    copy_tp = (op == "mv" and len(args) == 2) or (op == "addi" and len(args) == 3 and args[2] == "0")
    if copy_tp and args[1] in THREAD_POINTER:
        return [Instruction(line, "reloc_high", writable(args[0]), reference=Reference("", kind=TP))]
    if op == "add" and len(args) == 3 and THREAD_POINTER.intersection(args[1:]):
        reg = args[2] if args[1] in THREAD_POINTER else args[1]
        return [Instruction(line, "data_addr", writable(args[0]), reference=Reference("", kind=RV_PREFIX + "tp_add"),
                            basis=register(reg))]
    if len(args) < 2 or not (match := RELOC.fullmatch(args[-1])):
        return []
    kind, expression, address = match.groups()
    if kind in HIGH:
        required = "lui" if kind == "tprel_hi" else "auipc"
        if op != required or len(args) != 2 or address:
            raise ValueError(f"RISC-V {kind} relocation requires {required.upper()}")
        ref = reference(expression, HIGH[kind], tuple(labels) if op == "auipc" else None)
        if op == "auipc" and ref.offset:
            raise ValueError("RISC-V TLS GOT reference requires an unadjusted symbol")
        return [Instruction(line, "reloc_high", writable(args[0]), reference=ref)]
    if kind == "tprel_add":
        if op != "add" or len(args) != 4 or args[2] not in THREAD_POINTER or address:
            raise ValueError("RISC-V TPREL_ADD requires ADD with tp")
        return [Instruction(line, "reloc_high", writable(args[0]), reference=reference(expression, LE_BASE),
                            basis=register(args[1]))]
    if kind == "tprel_lo":
        ref = reference(expression, RV_PREFIX + "le_low")
        if op == "addi" and len(args) == 3 and not address:
            return [Instruction(line, "data_addr", writable(args[0]), reference=ref, basis=register(args[1]))]
        if len(args) != 2 or not address:
            raise ValueError("unsupported RISC-V TPREL low instruction")
        base = register(address)
        if op in RV_LOADS and (xlen == 64 or op not in {"ld", "lwu"}):
            load = "load32" if xlen == 32 and op == "lw" else RV_LOADS[op]
            return [Instruction(line, "data_" + load, writable(args[0]), reference=ref, basis=base)]
        if op in RV_STORES and (xlen == 64 or op != "sd"):
            return [Instruction(line, "data_" + RV_STORES[op], "", (register(args[0]),), reference=ref, basis=base)]
        if op in {"flw", "fld", "fsw", "fsd"}:
            value = rv_fp(args[0])
            width = "32" if op.endswith("w") else "64"
            if op.startswith("fs"):
                return [Instruction(line, "data_store" + width, "", (value,), reference=ref, basis=base)]
            result = [Instruction(line, "data_load" + width, value, reference=ref, basis=base)]
            if width == "32":
                result.append(Instruction(line, "or", value, (value, 0xFFFFFFFF00000000)))
            return result
        raise ValueError(f"unsupported RISC-V TLS memory instruction {op}")
    if kind in {*DESCRIPTOR_LOWS, "tlsdesc_call"}:
        if not re.fullmatch(SYMBOL_NAME, expression):
            raise ValueError("RISC-V TLSDESC low relocation requires an anchor label")
        ref = Reference("", kind=RV_PREFIX + kind, anchor=expression)
        if kind == "tlsdesc_load_lo" and op == ("lw" if xlen == 32 else "ld") and len(args) == 2 and address:
            return [Instruction(line, "reloc_high", writable(args[0]), reference=ref, basis=register(address))]
        if kind == "tlsdesc_add_lo" and op == "addi" and len(args) == 3 and not address:
            return [Instruction(line, "reloc_high", writable(args[0]), reference=ref, basis=register(args[1]))]
        if kind == "tlsdesc_call" and op == "jalr" and len(args) == 3 and args[0] in {"t0", "x5"} and not address:
            target = re.fullmatch(r"0?\(([^()]+)\)", args[1])
            resolver = register(target[1] if target else args[1])
            return [Instruction(line, TLS_BOUNDARY_ALT_LINK, ""),
                    Instruction(line, "reloc_high", "reg10", reference=ref, basis=resolver),
                    Instruction(line, "undef", "reg5"),
                    *(Instruction(line, "undef", reg) for reg in vector_volatile)]
        raise ValueError(f"unsupported RISC-V {kind} instruction")
    return []


def pc_relative_low(inst, high, xlen=64):
    if inst.reference.kind != "rv_low" or not high or high.kind not in {IE_HIGH, GD_HIGH}:
        return None
    expected, kind = (f"data_load{xlen}", OFFSET) if high.kind == IE_HIGH else ("data_addr", GD)
    if inst.op != expected or inst.reference.anchor not in high.anchor:
        raise ValueError(f"line {inst.line}: RISC-V TLS PC-relative low relocation requires a matching high and opcode")
    return replace(high, kind=kind, anchor=None)


def resolve(inst, tags):
    ref = inst.reference
    high = tags.get(inst.basis)
    if ref.kind == LE_BASE:
        if high != replace(ref, kind=LE_HIGH):
            raise ValueError(f"line {inst.line}: RISC-V TPREL_ADD requires the matching TPREL_HI20")
    elif ref.kind == RV_PREFIX + "le_low":
        if high != replace(ref, kind=LE_BASE):
            raise ValueError(f"line {inst.line}: RISC-V TPREL low requires a matching TPREL_ADD")
        return replace(ref, kind=DIRECT), None
    elif ref.kind == RV_PREFIX + "tp_add":
        if not high or high.kind != OFFSET:
            raise ValueError(f"line {inst.line}: RISC-V TLS pointer addition requires a proven TP-relative offset")
        return replace(high, kind=DIRECT), None
    elif ref.kind == RV_PREFIX + "tlsdesc_call":
        desc = tags.get("reg10")
        if not high or high.kind != DESC_ENTRY or high.anchor != ref.anchor or desc != replace(high, kind=DESC):
            raise ValueError(f"line {inst.line}: RISC-V TLSDESC call requires matching descriptor, resolver and anchor")
        return high, replace(high, kind=OFFSET, anchor=None)
    elif (kind := ref.kind.removeprefix(RV_PREFIX)) in DESCRIPTOR_LOWS:
        if not high or high.kind != DESC_HIGH or ref.anchor not in high.anchor:
            raise ValueError(f"line {inst.line}: RISC-V TLSDESC low requires a matching high relocation")
        return high, replace(high, kind=DESCRIPTOR_LOWS[kind], anchor=ref.anchor)
    return ref, ref
