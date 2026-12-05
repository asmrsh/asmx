"""Lift ELF x86-64 TLS operands to the shared symbolic TLS operations."""

from dataclasses import replace
import re

from asmx_data import Reference, SYMBOL_NAME
from asmx_ir import LOADS, STORES, Instruction, clobber_flags
from asmx_x86_tls import DESC, DIRECT, GD, INDEXED, LD, MODULE_OFFSET, OFFSET, PREFIX, TP, TLS_BOUNDARY

NUMBER = r"(?:0[xX][a-fA-F0-9]+|[0-9]+)"
RELOCATION = re.compile(
    rf"({SYMBOL_NAME})@(GOTTPOFF|TPOFF|DTPOFF|TLSGD|TLSLD|TLSDESC|TLSCALL)"
    rf"(\s*[+-]\s*{NUMBER})?(\([^()]+\))?", re.I)
ADDRESS = re.compile(r"\((%\w+)?(?:\s*,\s*(%\w+)(?:\s*,\s*([1248]))?)?\)")
PREFIX_SEQUENCE = re.compile(
    rf"(?im)^(?:data16[ \t]+|data16\n)(?=leaq[ \t]+{SYMBOL_NAME}@TLSGD\(%rip\),[ \t]*%rdi$)"
)
CALL_PREFIXES = re.compile(
    r"(?im)^(?:data16\ndata16|\.value[ \t]+0x6666)\nrex64\n(?=callq?[ \t]+__tls_get_addr@PLT$)"
    r"|^(?:data16|\.byte[ \t]+0x66)\nrex64\n(?=callq?[ \t]+\*__tls_get_addr@GOTPCREL\(%rip\)$)"
)


def normalize_prefixes(code):
    # Preserve source line numbers. Assemble the unchanged source separately.
    def collapse(match):
        return "\n" * match[0].count("\n")

    return CALL_PREFIXES.sub(collapse, PREFIX_SEQUENCE.sub(collapse, code))


def parsed(token, number):
    match = RELOCATION.fullmatch(token)
    if match:
        name, relocation, addend, address = match.groups()
        return Reference(name, number("".join(addend.split())) if addend else 0), relocation.lower(), address


def address_parts(address, register):
    if address is None:
        return None, None, 1
    match = ADDRESS.fullmatch(address)
    if not match or not any(match.groups()[:2]):
        raise ValueError(f"unsupported x86-64 TLS address {address!r}")
    base, index, scale = match.groups()
    return register(base) if base else None, register(index) if index else None, int(scale or 1)


def link_operation(op, args, line, register, number, volatile):
    if len(args) == 1 and op in {"call", "callq"}:
        operand = args[0]
        if operand in {"__tls_get_addr", "__tls_get_addr@PLT", "*__tls_get_addr@GOTPCREL(%rip)"}:
            return [Instruction(line, TLS_BOUNDARY, ""),
                    Instruction(line, "data_addr", "rax", reference=Reference("", kind=PREFIX + "resolve"),
                                basis="rdi"),
                    *(Instruction(line, "undef", reg) for reg in volatile if reg != "rax"),
                    *clobber_flags(line)]
        if operand.startswith("*") and (call := parsed(operand[1:], number)) and call[1] == "tlscall":
            ref, _, address = call
            if address != "(%rax)" or ref.offset:
                raise ValueError("x86-64 TLS descriptor call requires *symbol@TLSCALL(%rax)")
            return [Instruction(line, TLS_BOUNDARY, ""),
                    Instruction(line, "reloc_high", "rax", reference=replace(ref, kind=PREFIX + "desc_call"), basis="rax"),
                    *clobber_flags(line)]
    if len(args) != 2 or op not in {"movq", "leaq", "addq"}:
        return []
    source, dest = args
    if source == "%fs:0" and op in {"movq", "addq"} and dest.startswith("%") and not dest.startswith("%fs:"):
        target = register(dest)
        if op == "movq":
            return [Instruction(line, "reloc_high", target, reference=Reference("", kind=TP))]
        return [Instruction(line, "data_addr", target, reference=Reference("", kind=PREFIX + "offset_address"),
                            basis=target), *clobber_flags(line)]
    match = parsed(source.removeprefix("$"), number)
    if not match:
        return []
    ref, relocation, address = match
    if address == "(%rip)":
        kind = {
            ("movq", "gottpoff"): OFFSET, ("leaq", "tlsgd"): GD, ("leaq", "tlsld"): LD, ("leaq", "tlsdesc"): DESC,
        }.get((op, relocation))
        if kind:
            target = register(dest)
            required = {GD: "rdi", LD: "rdi", DESC: "rax"}.get(kind)
            if ref.offset or required and target != required:
                raise ValueError("invalid x86-64 TLS descriptor or GOT offset")
            return [Instruction(line, "reloc_high", target, reference=replace(ref, kind=kind))]
        if (op, relocation) == ("addq", "gottpoff") and not ref.offset:
            target = register(dest)
            return [Instruction(line, "data_addr", target, reference=replace(ref, kind=PREFIX + "tp_address"),
                                basis=target), *clobber_flags(line)]
    if relocation not in {"tpoff", "dtpoff"} or op not in {"leaq", "addq"}:
        return []
    target = register(dest)
    kind = "tp" if relocation == "tpoff" else "module"
    if op == "addq" and source.startswith("$") and address is None:
        kind = "tp_address" if kind == "tp" else "module_add"
        return [Instruction(line, "data_addr", target, reference=replace(ref, kind=PREFIX + kind),
                            basis=target), *clobber_flags(line)]
    if op == "leaq":
        base, index, scale = address_parts(address, register)
        if base:
            prep, displacement = index_value(line, index, scale)
            suffix = "_indexed" if index else "_address"
            return [*prep, Instruction(line, "data_addr", target, displacement,
                                       reference=replace(ref, kind=PREFIX + kind + suffix), basis=base)]
        if not index:
            return [Instruction(line, "reloc_high", target,
                                reference=replace(ref, kind=OFFSET if kind == "tp" else MODULE_OFFSET))]
    raise ValueError("unsupported x86-64 TLS address calculation")


def index_value(line, index, scale):
    if index:
        return [Instruction(line, "mul", "tls_index", (index, scale))], ("tls_index",)
    return [], ()


def memory_operand(token, register, number):
    segmented = token.startswith("%fs:")
    operand = token[4:] if segmented else token
    if match := parsed(operand, number):
        ref, relocation, address = match
        if relocation not in {"tpoff", "dtpoff"}:
            return None
        base, index, scale = address_parts(address, register)
        if segmented and relocation == "tpoff" and not base:
            kind = INDEXED if index else DIRECT
        elif relocation == "dtpoff" and base:
            kind = PREFIX + ("module_segment_" if segmented else "module_") + ("indexed" if index else "address")
        else:
            raise ValueError(f"unsupported x86-64 TLS operand {token!r}")
    elif segmented and (match := re.fullmatch(rf"([+-]?{NUMBER})?(\([^()]+\))", operand)):
        base, index, scale = address_parts(match[2], register)
        if not base:
            raise ValueError("x86-64 TLS segment access requires an offset register")
        ref = Reference("", number(match[1]) if match[1] else 0)
        kind = PREFIX + ("offset_indexed" if index else "offset_address")
    elif segmented:
        raise ValueError(f"unsupported x86-64 FS operand {token!r}")
    else:
        return None
    return replace(ref, kind=kind), base, index, scale


def memory_operation(op, args, line, register, number, lift):
    for position, token in enumerate(args):
        if operand := memory_operand(token, register, number):
            ref, base, index, scale = operand
            prep, displacement = index_value(line, index, scale)
            # Reuse the ordinary width, operand and SSE checks with a placeholder address.
            synthetic = list(args)
            synthetic[position] = "(%rax)"
            instructions = lift(op, synthetic, line)
            result = []
            for inst in instructions:
                if inst.op in LOADS | STORES and inst.operands[0] == "rax":
                    values = inst.operands[2:] + displacement
                    inst = replace(inst, op="data_" + inst.op, operands=values, reference=ref, basis=base,
                                   reference_delta=inst.operands[1])
                result.append(inst)
            if not any(inst.reference == ref for inst in result):
                raise ValueError("unsupported x86-64 TLS memory operation")
            return [*prep, *result]
    return []
