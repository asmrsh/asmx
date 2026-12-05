"""Lift ELF SPARC TLS sequences without exposing source TLS offsets."""

from dataclasses import replace
import re

from asmx_tls import DIRECT


PREFIX = "sparc_tls_"
TP = PREFIX + "tp"
TP_REGISTER = "$sparc_tp"
MODULE = PREFIX + "module"
RESOLVER = "__tls_get_addr"
PART = re.compile(r"%(t(?:le|ie|gd|ldm|ldo)_\w+)\(([^()]+)\)")
HIGH = {"tle_hix22", "tie_hi22", "tgd_hi22", "tldm_hi22", "tldo_hix22"}
LOW = {
    "tle_lox10": ("xor", "tle_hix22"),
    "tie_lo10": ("add", "tie_hi22"),
    "tgd_lo10": ("add", "tgd_hi22"),
    "tldm_lo10": ("add", "tldm_hi22"),
    "tldo_lox10": ("xor", "tldo_hix22"),
}
PAIRS = {
    "tie_load": ("tie_lo10", "sparc_got_base"),
    "tie_add": ("tie_load", TP),
    "tgd_add": ("tgd_lo10", "sparc_got_base"),
    "tldm_add": ("tldm_lo10", "sparc_got_base"),
    "tldo_add": ("tldo_lox10", MODULE),
}
CALLS = {"tgd_call": "tgd_add", "tldm_call": "tldm_add"}
SYMBOLIC = {PREFIX + name for name in HIGH | LOW.keys() | PAIRS.keys() | CALLS.keys()}
OPAQUE = SYMBOLIC | {TP, MODULE}
VIRTUAL = {TP, MODULE}

# IE_LD and IE_LDX load GOT entries for the 32- and 64-bit ABIs respectively.
def text_relocations(abi):
    return set(range(56, 74)) - {70 if abi == "sparc" else 69}


LOCAL_DYNAMIC = set(range(60, 67))


def relocation(token):
    from asmx_reloc import reference

    if match := PART.fullmatch(token):
        ref = reference(match[2], PREFIX + match[1])
        if ref.offset:
            raise ValueError("SPARC TLS relocation requires an unadjusted symbol")
        return match[1], ref
    return None


def instruction(lift, op, args, memory):
    parts = [(i, part) for i, arg in enumerate(args) if (part := relocation(arg))]
    if not parts:
        return False
    if len(parts) != 1:
        raise ValueError("SPARC TLS instruction requires one relocation")
    (index, (name, ref)), = parts
    if name in HIGH and (op, len(args), index) == ("sethi", 2, 0):
        target, inputs = args[1], ()
    elif name in LOW and (op, len(args), index) == (LOW[name][0], 3, 1):
        target, inputs = args[2], (args[0],)
    elif (name, op, len(args), index) == (("tie_ld", "ld", 3, 2) if lift.word else ("tie_ldx", "ldx", 3, 2)):
        ref = replace(ref, kind=PREFIX + "tie_load")
        address = memory.fullmatch(args[0])
        if not address or address[2] != "+" or not address[3].startswith("%"):
            raise ValueError("SPARC TLS IE GOT load requires two registers")
        target, inputs = args[1], (address[1], address[3])
    elif name in PAIRS and name != "tie_load" and (op, len(args), index) == ("add", 4, 3):
        target, inputs = args[2], args[:2]
    else:
        raise ValueError(f"unsupported SPARC %{name} relocation in {op}")
    dest = lift.reg(target)
    operands = tuple(map(lift.reg, inputs))
    if not dest or not all(operands):
        raise ValueError("SPARC TLS relocation requires nonzero registers")
    lift.emit("reloc_high", dest, *operands, reference=ref)
    return True


def call_reference(args):
    if not args or args[0].removesuffix("@PLT") != RESOLVER:
        return None
    part = relocation(args[1]) if len(args) == 2 else None
    if not part or part[0] not in CALLS:
        raise ValueError("SPARC TLS resolver requires a matching call relocation")
    return part[1]


def resolve(inst, tags):
    ref = inst.reference
    if ref and ref.kind in SYMBOLIC:
        name = ref.kind.removeprefix(PREFIX)

        def matching(tag, expected):
            return tag and tag.kind == PREFIX + expected and tag.symbol == ref.symbol

        if name in HIGH:
            return inst
        inputs = tuple(tags.get(reg) for reg in inst.operands)
        output = ref.kind
        if name in LOW:
            valid = matching(inputs[0], LOW[name][1])
        elif name in PAIRS:
            symbolic, base = PAIRS[name]
            valid = any(matching(a, symbolic) and b and b.kind == base for a, b in (inputs, inputs[::-1]))
            if name in {"tie_add", "tldo_add"}:
                output = DIRECT
        else:
            valid = matching(inputs[0], CALLS[name])
            output = DIRECT if name == "tgd_call" else MODULE
        if not valid:
            raise ValueError(f"line {inst.line}: SPARC %{name} has no matching TLS sequence")
        op = "data_addr" if output == DIRECT else "reloc_high"
        result = replace(ref, kind=output) if output != MODULE else replace(ref, symbol="", kind=MODULE)
        return replace(inst, op=op, operands=(), reference=result)
    access = inst.op.startswith(("load", "store"))
    if inst.op in {"add", "i386_add"} or access:
        left, right = (tags.get(operand) for operand in inst.operands[:2])
        if left and right:
            parts = {left.kind: left, right.kind: right}
            for offset in (PREFIX + "tle_lox10", PREFIX + "tie_load"):
                if parts.keys() == {TP, offset}:
                    op = "data_" + inst.op if access else "data_addr"
                    return replace(inst, op=op, operands=inst.operands[2:],
                                   reference=replace(parts[offset], kind=DIRECT))
    return inst
