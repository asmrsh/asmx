"""Lift MIPS64 Release 2 N64 assembly with explicit delay slots."""

import re

from asmx_frame import CALLEE_SAVED, FRAME_ANCHOR, LINK, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST, STACK_RESET
from asmx_ir import LABEL, Instruction
from asmx_reloc import reference
from asmx_types import argument_layout

TARGETS = {name: f"{name}-linux-gnuabi64" for name in ("mips64", "mips64el")}
METADATA = (
    r'\.section\s+\.mdebug\.abi64\s*,\s*""\s*,\s*@progbits',
    r"\.nan\s+(?:legacy|2008)",
    r"\.option\s+pic0",
    r"\.set\s+(?:noreorder|reorder|nomacro|macro|noat|at|nomips16|nomicromips|mips64r2|push|pop)",
    r"\.(?:ent|end)\s+[A-Za-z_][A-Za-z_0-9]*",
    r"\.local\s+[A-Za-z_][A-Za-z_0-9]*",
    r"\.frame\s+\$\w+\s*,\s*[0-9]+\s*,\s*\$(?:ra|31)",
    r"\.(?:mask|fmask)\s+0[xX][a-fA-F0-9]+\s*,\s*-?[0-9]+",
)
INTEGER = r"[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)"
GPRS = {"zero": 0, "at": 1, "v0": 2, "v1": 3, **{f"a{i}": i+4 for i in range(8)},
        **{f"t{i}": i+12 for i in range(4)}, **{f"s{i}": i+16 for i in range(8)},
        "t8": 24, "t9": 25, "gp": 28, "sp": 29, "s8": 30, "fp": 30, "ra": 31}
VOLATILE = tuple(f"r{i}" for i in (*range(1, 16), 24, 25)) + ("hi", "lo")
COMPARISON = {"beq": "eq", "bne": "ne", "beqz": "eq", "bnez": "ne",
              "bltz": "slt", "blez": "sle", "bgtz": "sgt", "bgez": "sge"}
LIKELY = {mnemonic + "l": mnemonic for mnemonic in COMPARISON}
CONTROL = set(COMPARISON) | set(LIKELY) | {"b", "j", "jr", "jal", "jalr", "bal"}
RELOC = re.compile(r"%(highest|higher|hi|lo)\(([^()]+)\)")
MEMORY = re.compile(rf"({INTEGER}|%lo\([^()]+\))?\s*\((\$\w+)\)")
LOAD = {"lb": "load8s", "lbu": "load8", "lh": "load16s", "lhu": "load16", "lw": "load32s",
        "lwu": "load32", "ld": "load64"}
STORE = {"sb": "store8", "sh": "store16", "sw": "store32", "sd": "store64"}
ALU = {"addu": "add32s", "addiu": "add32s", "subu": "sub32s", "daddu": "add", "daddiu": "add", "dsubu": "sub",
       "and": "and", "andi": "and", "or": "or", "ori": "or", "xor": "xor", "xori": "xor",
       "slt": "slt", "sltu": "ult", "slti": "slt", "sltiu": "ult", "mul": "mul32s"}
IMMEDIATE_ALU = {"addiu", "daddiu", "andi", "ori", "xori", "slti", "sltiu"}
SHIFT = {spelling: (op + ("32s" if narrow else ""), variable, high)
         for end, op in (("ll", "shl"), ("rl", "lshr"), ("ra", "ashr"))
         for spelling, narrow, variable, high in (
             ("s" + end, True, False, False), ("s" + end + "v", True, True, False),
             ("ds" + end, False, False, False), ("ds" + end + "v", False, True, False),
             ("ds" + end + "32", False, False, True))}


def literal(text):
    if not re.fullmatch(INTEGER, text):
        raise ValueError(f"expected MIPS integer, got {text!r}")
    return int(text, 16 if text.lstrip("+-").lower().startswith("0x") else 10)


def register(text):
    if not text.startswith("$"):
        raise ValueError(f"expected MIPS register, got {text!r}")
    token = text[1:]
    i = int(token) if token.isdecimal() else GPRS.get(token, -1)
    if not (0 <= i <= 25 or 28 <= i <= 31):
        raise ValueError(f"unsupported MIPS register {text!r}")
    return {0: "zero", 29: "sp", 31: LINK}.get(i, f"r{i}")


def operand(text):
    reg = register(text)
    if reg in {LINK, "sp"}:
        raise ValueError("MIPS link and stack addresses are opaque")
    return 0 if reg == "zero" else reg


def delay_slots(code, split):
    """Bind explicit delay instructions without letting labels enter their middle."""
    slots = {}
    pending = None
    noreorder = False
    modes = []
    for index, raw in enumerate(code.splitlines(), 1):
        text = raw.strip()
        if not text:
            continue
        op, args = split(text)
        if pending is not None:
            if text.endswith(":") or text.startswith(".") or op in CONTROL:
                raise ValueError(f"line {index}: expected a single instruction in the MIPS delay slot")
            slots[pending] = (index, op, args)
            pending = None
        elif op in CONTROL:
            if not noreorder:
                raise ValueError(f"line {index}: MIPS control transfers require .set noreorder and an explicit delay slot")
            pending = index
        elif op == ".set":
            if args == ["noreorder"]:
                noreorder = True
            elif args == ["reorder"]:
                noreorder = False
            elif args == ["push"]:
                modes.append(noreorder)
            elif args == ["pop"]:
                if not modes:
                    raise ValueError(f"line {index}: unmatched MIPS .set pop")
                noreorder = modes.pop()
    if pending is not None:
        raise ValueError(f"line {pending}: missing MIPS delay slot")
    if modes:
        raise ValueError("unclosed MIPS .set push")
    return slots


def address_prefixes(code, split, delayed):
    """Recognize the contiguous five-instruction N64 absolute-address prefix."""
    lines = [(i, *split(line)) for i, raw in enumerate(code.splitlines(), 1) if (line := raw.strip())]
    starts, consumed = {}, set()
    slots = {value[0] for value in delayed.values()}
    for index, (line, op, args) in enumerate(lines):
        if op != "lui" or len(args) != 2 or not (reloc := RELOC.fullmatch(args[1])) or reloc[1] != "highest":
            continue
        reg, symbol = args[0], reloc[2]
        expected = (
            ("daddiu", [reg, reg, f"%higher({symbol})"]),
            ("dsll", [reg, reg, "16"]),
            ("daddiu", [reg, reg, f"%hi({symbol})"]),
            ("dsll", [reg, reg, "16"]),
        )
        following = lines[index + 1:index + 5]
        if tuple((name, operands) for _, name, operands in following) != expected:
            raise ValueError(f"line {line}: unsupported MIPS absolute-address prefix")
        if line in slots or any(i in slots for i, _, _ in following):
            raise ValueError(f"line {line}: MIPS address prefix cannot overlap a delay slot")
        dest = operand(reg)
        if not dest:
            raise ValueError(f"line {line}: MIPS address prefix requires a writable register")
        starts[line] = Instruction(line, "reloc_high", dest, reference=reference(symbol, "mips_abs"))
        consumed.update(i for i, _, _ in following)
    return starts, consumed


class Lift:
    def __init__(self, line, abi, code=None):
        self.line = line
        self.abi = abi
        self.code = [] if code is None else code

    def emit(self, op, dest="", *args, **fields):
        self.code.append(Instruction(self.line, op, dest, args, **fields))

    def value(self, op, *args):
        result = f"$mips_{self.line}_{len(self.code)}"
        self.emit(op, result, *args)
        return result

    def memory(self, name, args):
        operation = (LOAD | STORE)[name]
        match = MEMORY.fullmatch(args[1])
        if not match:
            raise ValueError("MIPS memory requires an immediate displacement and base register")
        base = register(match[2])
        reg = register(args[0])
        load = name in LOAD
        if reloc := RELOC.fullmatch(match[1] or ""):
            basis, value = operand(match[2]), operand(args[0])
            if not basis:
                raise ValueError("MIPS low relocation requires a base register")
            ref = reference(reloc[2], "mips_abs")
            if load:
                self.emit("data_" + operation, value or "$mips_discard", reference=ref, basis=basis)
            else:
                self.emit("data_" + operation, "", value, reference=ref, basis=basis)
            return
        disp = literal(match[1] or "0")
        if not -32768 <= disp <= 32767:
            raise ValueError("MIPS memory displacement requires a signed 16-bit offset")
        if reg == "sp":
            raise ValueError("MIPS memory cannot load or expose a source stack pointer")
        if operation in {"load64", "store64"} and (reg == LINK or base == "sp" and reg in CALLEE_SAVED[self.abi]):
            if base not in {"sp", "r30"}:
                raise ValueError("MIPS link spills require the source stack")
            self.emit(RESTORE_REGISTER if load else SAVE_REGISTER, reg, disp, basis="r30" if base == "r30" else None)
        else:
            if reg == LINK or base == LINK:
                raise ValueError("unsupported use of the MIPS link register")
            dest = "$mips_discard" if reg == "zero" else reg
            value = 0 if reg == "zero" else reg
            if base == "sp":
                if load:
                    self.emit("frame_" + operation, dest, disp)
                else:
                    self.emit("frame_" + operation, "", disp, value)
            else:
                base = 0 if base == "zero" else base
                if load:
                    self.emit(operation, dest, base, disp)
                else:
                    self.emit(operation, "", base, disp, value)

    def branch(self, label, predicate=None):
        if not re.fullmatch(LABEL, label):
            raise ValueError("MIPS control transfer requires a local label")
        if predicate is None:
            self.emit("jmp", label)
        else:
            self.emit("br", label, predicate)

    def call(self, callee, contract, tail, pointer):
        inputs = [pointer] if pointer is not None else []
        for loc in argument_layout(self.abi, contract):
            if loc.offset is None:
                inputs.append(loc.name)
            else:
                value = f"$mips_arg_{self.line}_{loc.offset}"
                self.emit("frame_load64", value, loc.offset)
                inputs.append(value)
        op = "tailcall" if tail else "call"
        if pointer is not None:
            op += "_indirect"
        dest = "r2" if not tail and contract.result == "u64" else ""
        self.emit(op, dest, *inputs, callee=callee, signature=contract)
        if not tail:
            for reg in VOLATILE:
                if reg != dest:
                    self.emit("undef", reg)


def ordinary(lift, op, args, in_slot=False):
    if op == "nop" and not args:
        return
    if op in LOAD | STORE and len(args) == 2:
        lift.memory(op, args)
        return
    if op in {"teq", "tne"} and len(args) in {2, 3}:
        lift.emit("trap_if", "", lift.value("eq" if op == "teq" else "ne", *map(operand, args[:2])))
        return
    if not args:
        raise ValueError(f"unsupported MIPS instruction {op}")
    dest = register(args[0])
    if op == "daddiu" and len(args) == 3 and (reloc := RELOC.fullmatch(args[2])) and reloc[1] == "lo":
        basis = operand(args[1])
        if not basis:
            raise ValueError("MIPS low relocation requires a base register")
        lift.emit("data_addr", operand(args[0]) or "$mips_discard", reference=reference(reloc[2], "mips_abs"), basis=basis)
        return
    if op in {"daddiu", "move"} and len(args) == (3 if op == "daddiu" else 2):
        src = register(args[1])
        offset = literal(args[2]) if op == "daddiu" else 0
        if dest == "sp" and src == "sp":
            lift.emit(STACK_ADJUST, "", -offset)
            return
        if dest == "r30" and src == "sp":
            lift.emit(FRAME_ANCHOR, dest, offset)
            return
        if dest == "sp" and src == "r30":
            lift.emit(STACK_RESET, "", offset, basis="r30")
            return
    dest = operand(args[0]) or "$mips_discard"
    if op in ALU and len(args) == 3:
        right = literal(args[2]) if op in IMMEDIATE_ALU else operand(args[2])
        lift.emit(ALU[op], dest, operand(args[1]), right)
        if op == "mul":
            for reg in ("hi", "lo"):
                lift.emit("undef", reg)
    elif op in SHIFT and len(args) == 3:
        action, variable, high = SHIFT[op]
        amount = operand(args[2]) if variable else literal(args[2]) + 32 * high
        lift.emit(action, dest, operand(args[1]), amount)
    elif op == "nor" and len(args) == 3:
        lift.emit("xor", dest, lift.value("or", *map(operand, args[1:])), -1)
    elif op in {"move", "not", "dnegu", "negu", "seb", "seh"} and len(args) == 2:
        src = operand(args[1])
        if op == "move":
            lift.emit("mov", dest, src)
        elif op == "not":
            lift.emit("xor", dest, src, -1)
        elif op in {"dnegu", "negu"}:
            lift.emit("sub" if op == "dnegu" else "sub32s", dest, 0, src)
        else:
            shift = 56 if op == "seb" else 48
            lift.emit("ashr", dest, lift.value("shl", src, shift), shift)
    elif op in {"li", "dli", "lui"} and len(args) == 2:
        value = literal(args[1])
        if in_slot and op != "lui" and not -32768 <= value <= 65535:
            raise ValueError("a MIPS delay slot cannot contain a multi-instruction immediate")
        lift.emit("mov32s" if op != "dli" else "mov", dest, value << 16 if op == "lui" else value)
    elif op in {"movn", "movz"} and len(args) == 3:
        value, condition = map(operand, args[1:])
        if dest != "$mips_discard":
            pred = lift.value("ne" if op == "movn" else "eq", condition, 0)
            lift.emit("select", dest, pred, value, dest)
    elif op in {"ext", "dext", "dextm", "dextu", "ins", "dins", "dinsm", "dinsu"} and len(args) == 4:
        start, count = map(literal, args[2:])
        width = 64 if op.startswith("d") else 32
        if start < 0 or count < 1 or start + count > width:
            raise ValueError("MIPS bitfield outside the operand width")
        value = operand(args[1])
        mask = (1 << count) - 1
        if "ext" in op:
            shifted = lift.value("lshr", value, start) if start else value
            if op == "ext" and count == 32:
                lift.emit("mov32s", dest, shifted)
            else:
                lift.emit("and", dest, shifted, mask)
        elif dest != "$mips_discard":
            bits = lift.value("and", value, mask)
            if start + count != width or start:
                retained = lift.value("and", dest, ((1 << width) - 1) ^ (mask << start))
                if start:
                    bits = lift.value("shl", bits, start)
                bits = lift.value("or", retained, bits)
            lift.emit("mov32s" if width == 32 else "mov", dest, bits)
    elif op in {"div", "divu", "ddiv", "ddivu"} and len(args) == 3 and dest == "$mips_discard":
        divide(lift, op, *map(operand, args[1:]))
    elif op in {"mult", "multu", "dmult", "dmultu"} and len(args) == 2:
        a, b = map(operand, args)
        if op.startswith("d"):
            lift.emit("mul", "lo", a, b)
            lift.emit("mul_hi_unsigned" if op.endswith("u") else "mul_hi_signed", "hi", a, b)
        else:
            narrow = lift.value("and", a, 0xffffffff) if op.endswith("u") else lift.value("mov32s", a)
            other = lift.value("and", b, 0xffffffff) if op.endswith("u") else lift.value("mov32s", b)
            product = lift.value("mul", narrow, other)
            lift.emit("mov32s", "lo", product)
            lift.emit("ashr", "hi", product, 32)
    elif op in {"mfhi", "mflo", "mthi", "mtlo"} and len(args) == 1:
        reg = op[2:]
        if op.startswith("mf"):
            lift.emit("mov", dest, reg)
        else:
            lift.emit("mov", reg, operand(args[0]))
    else:
        raise ValueError(f"unsupported MIPS instruction {op}")


def divide(lift, op, a, b):
    wide = op.startswith("d")
    signed = not op.endswith("u")
    if not wide:
        word = "mov32s" if signed else "mov32"
        a, b = lift.value(word, a), lift.value(word, b)
    invalid = lift.value("eq", b, 0)
    if signed and wide:
        overflow = lift.value("and", lift.value("eq", a, -(1 << 63)), lift.value("eq", b, -1))
        invalid = lift.value("or", invalid, overflow)
    divisor = lift.value("select", invalid, 1, b)
    prefix = "s" if signed else "u"
    for result, action in (("lo", "div"), ("hi", "rem")):
        bits = lift.value(prefix + action, a, divisor)
        lift.emit("mov" if wide else "mov32s", result, bits)


def instruction(line, op, args, contracts, name, indirect, delayed, abi):
    lift = Lift(line, abi)
    if op not in CONTROL:
        ordinary(lift, op, args)
        return lift.code
    slot_line, slot_op, slot_args = delayed[line]
    if any(re.search(r"\$(?:ra|31)\b", arg) for arg in slot_args):
        raise ValueError(f"line {slot_line}: a MIPS delay slot cannot access the opaque link register")
    condition_op = LIKELY.get(op, op)
    if condition_op in COMPARISON:
        count = 2 if condition_op in {"beq", "bne"} else 1
        if len(args) != count + 1:
            raise ValueError(f"invalid operands for MIPS {op}")
        left, right = operand(args[0]), operand(args[1]) if count == 2 else 0
        predicate = lift.value(COMPARISON[condition_op], left, right)
        if op in LIKELY:
            taken, done = f"$mips_taken_{line}", f"$mips_done_{line}"
            lift.emit("br", taken, predicate)
            lift.emit("jmp", done)
            lift.emit("label", taken)
        ordinary(Lift(slot_line, abi, lift.code), slot_op, slot_args, in_slot=True)
        if op in LIKELY:
            lift.branch(args[-1])
            lift.emit("label", done)
        else:
            lift.branch(args[-1], predicate)
        return lift.code

    pointer, returning = None, False
    if op in {"jr", "jalr"}:
        if len(args) == 2 and op == "jalr" and register(args[0]) == LINK:
            args = args[1:]
        if len(args) != 1:
            raise ValueError(f"invalid operands for MIPS {op}")
        returning = op == "jr" and register(args[0]) == LINK
        if not returning:
            pointer = lift.value("mov", operand(args[0]))
    elif len(args) != 1:
        raise ValueError(f"invalid operands for MIPS {op}")

    ordinary(Lift(slot_line, abi, lift.code), slot_op, slot_args, in_slot=True)
    if returning:
        lift.emit("ret", "", *(("r2",) if contracts[name].result == "u64" else ()))
    elif pointer is not None:
        contract = indirect.pop(line, None)
        if contract is None:
            raise ValueError(f"MIPS indirect transfer requires --indirect {line}=COUNT")
        lift.call(None, contract, op == "jr", pointer)
    elif op in {"jal", "bal"} or args[0] in contracts and args[0] != name:
        if args[0] not in contracts:
            raise ValueError(f"MIPS call requires a signature for {args[0]}")
        lift.call(args[0], contracts[args[0]], op in {"b", "j"}, None)
    else:
        lift.branch(args[0])
    return lift.code
