"""Fixed AAPCS32 stack forms translated to the shared source-frame model."""

from dataclasses import replace
import re

from asmx_frame import CALLEE_SAVED, FRAME_ANCHOR, LINK, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST, STACK_RESET
from asmx_ir import Instruction
from asmx_types import vfp_lanes

PRESERVED = CALLEE_SAVED["armv7"]
CORE_ALIASES = {"r13": "sp", "r14": "lr", "r15": "pc", "fp": "r11", "ip": "r12", "sl": "r10", "sb": "r9"}
FRAME_REGISTERS = {"r7", "r11"}
IMMEDIATE = r"#?([+-]?(?:0x[0-9a-f]+|[0-9]+))"
CONDITION = r"eq|ne|hs|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al|cs|cc"
FRAME_OPCODE = re.compile(
    rf"(push|pop|(?:ldm|stm)(?:ia|ib|da|db|fd|fa|ed|ea)?|adds?|subs?|mov|ldrsh|ldrsb|ldrh|ldrb|ldrd|ldr|strh|strb|strd|str)"
    rf"(?:{CONDITION})?(?:\.[nw])?"
)
REGISTER_NUMBER = {f"r{i}": i for i in range(13)} | {"sp": 13, "lr": 14, "pc": 15}
VFP_STACK = re.compile(rf"(vpush|vpop|vldr|vstr|vldmia|vstmia)(?:{CONDITION})?(?:\.(?:[nw]|32|64))?")
VFP_REGISTER = r"[sd](?:[0-9]|[12][0-9]|3[01])"
NEON_STACK = re.compile(rf"(vld1|vst1)(?:{CONDITION})?\.(?:8|16|32|64)")


def number(value):
    return int(value, 16 if value.lstrip("+-").startswith("0x") else 10)


def core(register):
    return CORE_ALIASES.get(register, register)


def frame_arithmetic(op, operands):
    if op == "mov":
        parts = re.fullmatch(r"(\w+)\s*,\s*(\w+)", operands)
        if parts:
            return (*map(core, parts.groups()), 0)
    elif op in {"add", "adds", "sub", "subs"}:
        parts = re.fullmatch(rf"(\w+)\s*,\s*(?:(\w+)\s*,\s*)?{IMMEDIATE}", operands)
        if parts:
            dest, base, delta = parts.groups()
            return core(dest), core(base or dest), (-1 if op.startswith("sub") else 1) * number(delta)
    return None


def frame_pointers(instructions):
    anchors = set()
    for _, text in instructions:
        parts = text.lower().split(None, 1)
        if len(parts) != 2 or not (match := FRAME_OPCODE.fullmatch(parts[0])):
            continue
        arithmetic = frame_arithmetic(match[1], parts[1])
        if arithmetic and arithmetic[0] in FRAME_REGISTERS and arithmetic[1] == "sp":
            anchors.add(arithmetic[0])
    return anchors


def registers(text):
    order = []
    for raw in text.split(","):
        begin, *tail = map(core, re.split(r"\s*-\s*", raw.strip()))
        end = tail[0] if len(tail) == 1 else begin
        if len(tail) > 1 or begin not in REGISTER_NUMBER or end not in REGISTER_NUMBER:
            raise ValueError("unsupported frame register list")
        first, last = REGISTER_NUMBER[begin], REGISTER_NUMBER[end]
        if first > last:
            raise ValueError("descending frame register range")
        order.extend(range(first, last + 1))
    if len(order) != len(set(order)):
        raise ValueError("duplicate registers in frame transfer")
    names = tuple(REGISTER_NUMBER)
    return [names[i] for i in sorted(order)]


def transfer(line, operation, register, offset, basis=None, preserve=True):
    load = operation.startswith("load")
    if register == "pc" and load:
        register = LINK
    if register == "lr":
        register = LINK
    if register in {"sp", "pc"} or register not in REGISTER_NUMBER.keys() | {LINK}:
        raise ValueError("unsupported ARMv7 stack transfer register")
    if operation in {"load32", "store32"} and (register == LINK or preserve and register in PRESERVED):
        return Instruction(line, RESTORE_REGISTER if load else SAVE_REGISTER, register, (offset,), basis=basis,
                           alignment=4)
    if register == LINK:
        raise ValueError("ARMv7 return address requires a word stack transfer")
    return Instruction(line, f"frame_{operation}", register if load else "",
                       (offset,) if load else (offset, register), basis=basis)


def adjustment(line, delta):
    return Instruction(line, STACK_ADJUST, "", (-delta,))


def vfp_frame_transfer(line, load, register, offset, basis, preserve):
    lanes = vfp_lanes(register) or (register,)
    for i, lane in enumerate(lanes):
        position = offset + 4 * i
        if preserve and lane in PRESERVED:
            yield Instruction(line, RESTORE_REGISTER if load else SAVE_REGISTER, lane, (position,), basis=basis,
                              alignment=4)
        else:
            yield Instruction(line, f"frame_{'load' if load else 'store'}32", lane if load else "",
                              (position,) if load else (position, lane), basis=basis, alignment=4)


def vfp_register_list(items):
    regs = []
    for item in items.split(","):
        matched = re.fullmatch(rf"\s*({VFP_REGISTER})(?:\s*-\s*({VFP_REGISTER}))?\s*", item)
        if not matched:
            raise ValueError("invalid VFP register list")
        first, last = matched[1], matched[2] or matched[1]
        if first[0] != last[0] or int(first[1:]) > int(last[1:]):
            raise ValueError("invalid VFP register range")
        regs.extend(f"{first[0]}{i}" for i in range(int(first[1:]), int(last[1:]) + 1))
    if regs != [f"{regs[0][0]}{i}" for i in range(int(regs[0][1:]), int(regs[0][1:]) + len(regs))]:
        raise ValueError("VFP register list must be consecutive")
    return regs


def lower_neon_stack(line, operation, operands, anchors):
    listing = re.fullmatch(r"\{([^{}]+)\}\s*,\s*\[\s*(\w+)\s*(?::\s*(64))?\s*\]\s*(!)?", operands)
    if not listing or core(listing[2]) not in anchors | {"sp"}:
        return None
    base = core(listing[2])
    regs = vfp_register_list(listing[1])
    if not regs[0].startswith("d") or (listing[4] and base != "sp"):
        raise ValueError("unsupported NEON stack register list or writeback")
    result = []
    for i, register in enumerate(regs):
        words = list(vfp_frame_transfer(line, operation == "vld1", register, 8 * i,
                                        None if base == "sp" else base, False))
        if listing[3]:
            words[0] = replace(words[0], alignment=8)
        result.extend(words)
    if listing[4]:
        result.append(adjustment(line, 8 * len(regs)))
    return result


def lower_vfp_stack(line, operation, operands, anchors):
    if operation in {"vldr", "vstr"}:
        access = re.fullmatch(rf"({VFP_REGISTER})\s*,\s*\[\s*(\w+)\s*(?:,\s*{IMMEDIATE}\s*)?\]", operands)
        if not access or core(access[2]) not in anchors | {"sp"}:
            return None
        basis = core(access[2])
        return list(vfp_frame_transfer(line, operation == "vldr", access[1], number(access[3]) if access[3] else 0,
                                       None if basis == "sp" else basis, False))
    if operation in {"vpush", "vpop"}:
        listing = re.fullmatch(r"\{([^{}]+)\}", operands)
        if not listing:
            return None
        base, items = "sp", listing[1]
    else:
        listing = re.fullmatch(r"(\w+)\s*,\s*\{([^{}]+)\}", operands)
        if not listing or core(listing[1]) not in anchors | {"sp"}:
            return None
        base, items = core(listing[1]), listing[2]
    regs = vfp_register_list(items)
    width = 8 if regs[0][0] == "d" else 4
    load = operation in {"vpop", "vldmia"}
    preserve = operation in {"vpush", "vpop"}
    result = [adjustment(line, -width * len(regs))] if operation == "vpush" else []
    for i, register in enumerate(regs):
        result.extend(vfp_frame_transfer(line, load, register, width * i, None if base == "sp" else base, preserve))
    if operation == "vpop":
        result.append(adjustment(line, width * len(regs)))
    return result


def multiple_transfer(line, operation, operands, anchors):
    store = operation == "push" or operation.startswith("stm")
    if operation in {"push", "pop"}:
        listing = re.fullmatch(r"\{([^{}]+)\}", operands)
        if not listing:
            return None
        base, writeback, register_list = "sp", True, listing[1]
        mode = "db" if store else "ia"
    else:
        listing = re.fullmatch(r"(\w+)\s*(!?)\s*,\s*\{([^{}]+)\}", operands)
        if not listing or core(listing[1]) not in anchors | {"sp"}:
            return None
        base, writeback, register_list = core(listing[1]), bool(listing[2]), listing[3]
        aliases = dict(fd="db", fa="ib", ed="da", ea="ia") if store else dict(fd="ia", fa="da", ed="ib", ea="db")
        mode = aliases.get(operation[3:], operation[3:] or "ia")
    ordered = registers(register_list)
    if writeback and (base != "sp" or base in ordered):
        raise ValueError("unsupported stack register-list writeback")
    if (store and "pc" in ordered) or (not store and "pc" in ordered and "lr" in ordered):
        raise ValueError("unsupported stack transfer of the ARMv7 program counter")
    width = 4 * len(ordered)
    first = {"ia": 0, "ib": 4, "da": 4 - width, "db": -width}[mode]
    descending = mode.startswith("d")
    result = []
    if writeback and descending:
        result.append(adjustment(line, -width))
        first += width
    for i, reg in enumerate(ordered):
        result.append(transfer(line, "store32" if store else "load32", reg, first + 4 * i,
                               basis=None if base == "sp" else base, preserve=writeback))
    if writeback and not descending:
        result.append(adjustment(line, width))
    if "pc" in ordered:
        result.append(Instruction(line, "ret", "", ("r0",)))
    return result


def lower_frame(line, text, anchors):
    parts = text.lower().split(None, 1)
    if len(parts) != 2:
        return None
    if match := NEON_STACK.fullmatch(parts[0]):
        return lower_neon_stack(line, match[1], parts[1], anchors)
    if match := VFP_STACK.fullmatch(parts[0]):
        return lower_vfp_stack(line, match[1], parts[1], anchors)
    if not (match := FRAME_OPCODE.fullmatch(parts[0])):
        return None
    operation, operands = match[1], parts[1]
    arithmetic = frame_arithmetic(operation, operands)
    if arithmetic:
        dest, base, delta = arithmetic
        if (dest, base) == ("sp", "sp") and not operation.endswith("s"):
            return [adjustment(line, delta)]
        if dest in anchors and (base == "sp" or base == dest):
            result = [Instruction(line, FRAME_ANCHOR, dest, (delta,), basis=base if base == dest else None)]
            if operation.endswith("s"):
                result.extend(Instruction(line, "undef", flag) for flag in ("CY", "NG", "OV", "ZR"))
            return result
        if dest == "sp" and base in anchors:
            return [Instruction(line, STACK_RESET, "", (delta,), basis=base)]
        return None
    if operation in {"push", "pop"} or operation.startswith(("ldm", "stm")):
        return multiple_transfer(line, operation, operands, anchors)
    access = re.fullmatch(
        rf"(\w+)\s*,\s*(?:(\w+)\s*,\s*)?\[\s*(\w+)\s*(?:,\s*{IMMEDIATE}\s*)?\]\s*(!|,\s*{IMMEDIATE})?",
        operands,
    )
    if not access:
        return None
    first, second, base, inside, writeback, outside = access.groups()
    registers_used = [core(first)] + ([core(second)] if second else [])
    base = core(base)
    if base not in anchors | {"sp"}:
        return None
    displacement = number(inside) if inside else 0
    if (writeback and base != "sp") or (outside and inside) or (writeback and base in registers_used):
        raise ValueError("unsupported ARMv7 stack address writeback")
    result = []
    if writeback == "!":
        result.append(adjustment(line, displacement))
        displacement = 0
    suffix = operation[3:]
    if (suffix == "d") != bool(second):
        return None
    width = {"": 32, "b": 8, "sb": 8, "h": 16, "sh": 16, "d": 32}[suffix]
    load = operation.startswith("ldr")
    mode = f"{'load' if load else 'store'}{width}{'s' if suffix.startswith('s') else ''}"
    if "pc" in registers_used and (mode != "load32" or second):
        raise ValueError("unsupported ARMv7 stack transfer to pc")
    for i, register in enumerate(registers_used):
        result.append(transfer(line, mode, register, displacement + 4 * i, basis=None if base == "sp" else base,
                               preserve=bool(writeback)))
    if outside:
        result.append(adjustment(line, number(outside)))
    if registers_used[0] == "pc":
        result.append(Instruction(line, "ret", "", ("r0",)))
    return result
