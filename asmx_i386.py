"""Integer Intel386 System V assembly over the shared register and frame IR."""

import re

from asmx_frame import (
    CALLEE_SAVED, FRAME_ANCHOR, FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE, STACK_ADJUST, STACK_REALIGN, STACK_RESET,
)
from asmx_ir import Instruction, LABEL, LOADS, STORES
from asmx_reloc import reference
from asmx_types import argument_layout

ABI = "i386"
TRIPLE = "i386-linux-gnu"
PRESERVED = CALLEE_SAVED[ABI]
VOLATILE = ("eax", "ecx", "edx")
REGISTERS = set(VOLATILE) | PRESERVED | {"esp"}
SMALL = {
    **{f"%{reg[1:]}": (reg, 16, 0) for reg in REGISTERS},
    **{f"%{reg[1]}{letter}": (reg, 8, shift) for reg in ("eax", "ebx", "ecx", "edx")
       for letter, shift in (("l", 0), ("h", 8))},
}
INTEGER = r"[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)"
ADDRESS = re.compile(rf"({INTEGER})?\((%[a-z]+)?(?:\s*,\s*(%[a-z]+)(?:\s*,\s*([1248]))?)?\)")
FLAGS = ("i386_zero", "i386_sign", "i386_carry", "i386_overflow", "i386_parity")
CC = {
    "e": ("i386_zero", False), "ne": ("i386_zero", True), "z": ("i386_zero", False), "nz": ("i386_zero", True),
    "b": ("i386_carry", False), "c": ("i386_carry", False), "nae": ("i386_carry", False),
    "ae": ("i386_carry", True), "nc": ("i386_carry", True), "nb": ("i386_carry", True),
    "be": ("unsigned_less_equal", False), "na": ("unsigned_less_equal", False),
    "a": ("unsigned_less_equal", True), "nbe": ("unsigned_less_equal", True),
    "l": ("signed_less", False), "nge": ("signed_less", False), "ge": ("signed_less", True), "nl": ("signed_less", True),
    "le": ("signed_less_equal", False), "ng": ("signed_less_equal", False), "g": ("signed_less_equal", True), "nle": ("signed_less_equal", True),
    "s": ("i386_sign", False), "ns": ("i386_sign", True), "o": ("i386_overflow", False), "no": ("i386_overflow", True),
    "p": ("i386_parity", False), "pe": ("i386_parity", False), "np": ("i386_parity", True), "po": ("i386_parity", True),
}
SHIFTS = {"shl": "shl", "sal": "shl", "shr": "lshr", "sar": "ashr"}
MOVES = {"movl": (32, 32, False), "movw": (16, 16, False), "movb": (8, 8, False),
         "movzbl": (8, 32, False), "movzwl": (16, 32, False), "movsbl": (8, 32, True),
         "movswl": (16, 32, True), "movzbw": (8, 16, False), "movsbw": (8, 16, True)}


def literal(token):
    if not re.fullmatch(INTEGER, token):
        raise ValueError(f"invalid i386 integer {token!r}")
    return int(token, 16 if token.lstrip("+-").lower().startswith("0x") else 10)


def register(token):
    if token.startswith("%") and token[1:] in REGISTERS:
        return token[1:], 32, 0
    if token in SMALL:
        return SMALL[token]
    raise ValueError(f"unsupported i386 register {token!r}")


def frame_memory(line, op, value, offset):
    load = op in LOADS
    if value in PRESERVED and op in {"load32", "store32"}:
        operation = FRAME_PRESERVED_LOAD if load else FRAME_PRESERVED_STORE
    else:
        operation = "frame_" + op
    return Instruction(line, operation, value if load else "", (offset,) if load else (offset, value))


class Lift:
    def __init__(self, line):
        self.line = line
        self.code = []

    def emit(self, op, dest="", *values, **fields):
        self.code.append(Instruction(self.line, op, dest, values, **fields))

    def value(self, op, *values, **fields):
        name = f"$i386_{self.line}_{len(self.code)}"
        self.emit(op, name, *values, **fields)
        return name

    def address(self, text):
        match = ADDRESS.fullmatch(text)
        if not match or not (match[2] or match[3]):
            raise ValueError(f"i386 requires numeric base/index addressing, got {text!r}")
        registers = [register(arg) if arg else (None, 32, 0) for arg in match.groups()[1:3]]
        if any(width != 32 for _, width, _ in registers):
            raise ValueError("i386 addressing requires 32-bit registers")
        base, index = (name for name, _, _ in registers)
        if index == "esp":
            raise ValueError("i386 stack addresses cannot serve as an index")
        offset = literal(match[1] or "0")
        if index:
            if base == "esp":
                raise ValueError("i386 indexed source-frame access is unsupported")
            scaled = self.value("mul32", index, int(match[4] or "1"))
            base = self.value("add32", base, scaled) if base else scaled
        return base, offset

    def memory(self, op, value, address):
        prefix, indexed, suffix = address.partition("(")
        if prefix and not re.fullmatch(INTEGER, prefix):
            ref = reference(prefix, "i386_indexed" if indexed else "direct")
            inputs = () if op in LOADS else (value,)
            if indexed:
                base, _ = self.address(indexed + suffix)
                inputs += (self.value("mov32s", base),)
            self.emit("data_" + op, value if op in LOADS else "", *inputs, reference=ref)
            return
        base, offset = self.address(address)
        if base == "esp":
            self.code.append(frame_memory(self.line, op, value, offset))
        elif op in LOADS:
            self.emit(op, value, base, offset, basis=base if base in REGISTERS else None)
        else:
            self.emit(op, "", base, offset, value, basis=base if base in REGISTERS else None)

    def extend(self, value, width):
        if width == 32:
            return self.value("mov32s", value)
        shift = 64 - width
        return self.value("ashr", self.value("shl", value, shift), shift)

    def read(self, text, width=32, signed=False):
        if text.startswith("$"):
            value = literal(text[1:]) & ((1 << width) - 1)
        elif not text.startswith("%"):
            value = f"$i386_mem_{self.line}_{len(self.code)}"
            self.memory(f"load{width}", value, text)
        else:
            reg, actual, shift = register(text)
            if actual != width or reg == "esp":
                raise ValueError(f"i386 operand {text!r} has the wrong width or exposes a source stack address")
            if width == 8:
                value = reg + ("_hi8" if shift else "_lo8")
            elif width == 16:
                value = self.value("or", reg + "_lo8", self.value("shl", reg + "_hi8", 8))
            else:
                value = reg
        return self.extend(value, width) if signed else value

    def aliases(self, reg, value, width=32):
        self.emit("and", reg + "_lo8", value, 255, propagate_undefined=True)
        if width > 8:
            high = self.value("lshr", value, 8, propagate_undefined=True)
            self.emit("and", reg + "_hi8", high, 255, propagate_undefined=True)

    def address_move(self, destination, base, offset=None):
        target, width, _ = register(destination)
        if width != 32 or target == "esp":
            raise ValueError("i386 address move requires a general-purpose destination")
        if base == "esp":
            self.emit(FRAME_ANCHOR, target, offset or 0)
        elif offset is None:
            self.emit("mov32", target, base, basis=base)
        else:
            self.emit("add32", target, base, offset, basis=base)
        self.aliases(target, target)

    def write(self, text, value, width=32):
        if not text.startswith("%"):
            self.memory(f"store{width}", value, text)
            return
        reg, actual, shift = register(text)
        if actual != width or reg == "esp":
            raise ValueError(f"i386 destination {text!r} has the wrong width or writes a source stack address")
        if width == 32:
            self.emit("mov32", reg, value)
            self.aliases(reg, reg)
            return
        mask = (1 << width) - 1
        value = self.value("and", value, mask)
        if shift:
            inserted = self.value("shl", value, shift)
            self.emit("mov", reg + "_hi8", value)
        else:
            inserted = value
            self.aliases(reg, value, width)
        preserved = self.value("and", reg, 0xffffffff ^ (mask << shift), propagate_undefined=True)
        self.emit("or", reg, preserved, inserted, propagate_undefined=True)

    def invalidate(self, *flags):
        for flag in flags or FLAGS:
            self.emit("undef", flag)

    def status(self, result, width):
        self.emit("eq", "i386_zero", result, 0)
        self.emit("ne", "i386_sign", self.value("and", result, 1 << (width - 1)), 0)
        low_byte = self.value("and", result, 255)
        fold = self.value("xor", low_byte, self.value("lshr", low_byte, 4))
        for shift in (2, 1):
            fold = self.value("xor", fold, self.value("lshr", fold, shift))
        self.emit("eq", "i386_parity", self.value("and", fold, 1), 0)

    def condition(self, code):
        if code not in CC:
            raise ValueError(f"unsupported i386 condition {code}")
        flag, negate = CC[code]
        if flag == "unsigned_less_equal":
            flag = self.value("or", "i386_carry", "i386_zero")
        if flag in {"signed_less", "signed_less_equal"}:
            sign = self.value("xor", "i386_sign", "i386_overflow")
            flag = self.value("or", sign, "i386_zero") if flag == "signed_less_equal" else sign
        return self.value("eq", flag, 0) if negate else flag

    def alu(self, op, left, right, width):
        limit = (1 << width) - 1
        if op in {"and", "or", "xor", "test"}:
            result = self.value("and", self.value("and" if op == "test" else op, left, right), limit)
            self.emit("mov", "i386_carry", 0)
            self.emit("mov", "i386_overflow", 0)
        else:
            carry = "i386_carry" if op in {"adc", "sbb"} else 0
            subtraction = op in {"sub", "cmp", "sbb", "dec"}
            math = "sub" if subtraction else "add"
            full_right = self.value("add", right, carry) if carry else right
            full = self.value(math, left, full_right)
            result = self.value("and", full, limit)
            signed_right = self.extend(right, width)
            if carry:
                signed_right = self.value("add", signed_right, carry)
            signed = self.value(math, self.extend(left, width), signed_right)
            lower = -(1 << (width - 1))
            overflow = self.value("or", self.value("slt", signed, lower), self.value("sgt", signed, -lower - 1))
            self.emit("mov", "i386_overflow", overflow)
            if op not in {"inc", "dec"}:
                if subtraction:
                    self.emit("ult", "i386_carry", left, full_right)
                else:
                    self.emit("ugt", "i386_carry", full, limit)
        self.status(result, width)
        return result

    def call(self, callee, contract, pointer=None, tail=False):
        inputs = [pointer] if pointer is not None else []
        for loc in argument_layout(ABI, contract):
            inputs.append(self.value(f"frame_load{loc.width}", loc.offset + (4 if tail else 0)))
        op = ("tailcall" if tail else "call") + ("_indirect" if pointer is not None else "")
        destination = f"$i386_call_{self.line}" if not tail and contract.result != "void" else ""
        self.emit(op, destination, *inputs, callee=callee, signature=contract)
        if tail:
            return
        for reg in VOLATILE:
            self.emit("undef", reg)
            self.emit("undef", reg + "_lo8")
            self.emit("undef", reg + "_hi8")
        self.invalidate()
        if destination:
            self.write("%eax", destination)
            if contract.result == "u64":
                self.write("%edx", self.value("lshr", destination, 32))

    def product(self, op, args):
        if len(args) == 1:
            signed = op == "imull"
            right = self.read(args[0], signed=signed)
            left = self.read("%eax", signed=signed)
            full = self.value("mul", left, right)
            self.write("%eax", full)
            self.write("%edx", self.value("lshr", full, 32))
        elif op == "imull" and len(args) in {2, 3}:
            left = self.read(args[0], signed=True)
            right = self.read(args[1], signed=True)
            full = self.value("mul", left, right)
            self.write(args[-1], full)
        else:
            raise ValueError("invalid i386 multiply operands")
        nonfit = (self.value("ne", self.value("mov32s", full), full)
                  if op == "imull" else self.value("ugt", full, 0xffffffff))
        self.emit("mov", "i386_carry", nonfit)
        self.emit("mov", "i386_overflow", nonfit)
        self.invalidate("i386_zero", "i386_sign", "i386_parity")

    def divide(self, divisor, signed):
        low, high = self.read("%eax"), self.read("%edx")
        dividend = self.value("or", low, self.value("shl", high, 32))
        self.emit("trap_if", "", self.value("eq", divisor, 0))
        if signed:
            negative = self.value("slt", dividend, 0)
            divisor_negative = self.value("slt", divisor, 0)
            sign = self.value("xor", negative, divisor_negative)
            dividend = self.value("select", negative, self.value("sub", 0, dividend), dividend)
            divisor = self.value("select", divisor_negative, self.value("sub", 0, divisor), divisor)
        # A valid hardware quotient fits in 32 bits. Restoring division keeps
        # 32-bit destination builds independent of 64-bit libc division helpers.
        remaining = self.value("lshr", dividend, 32)
        self.emit("trap_if", "", self.value("uge", remaining, divisor))
        incoming = self.value("mov32", dividend)
        quotient = self.value("mov", 0)
        count = self.value("mov", 32)
        loop = f"$i386_divide_{self.line}"
        self.emit("label", loop)
        bit = self.value("lshr32", incoming, 31)
        candidate = self.value("or", self.value("shl", remaining, 1), bit)
        fits = self.value("uge", candidate, divisor)
        self.emit("select", remaining, fits, self.value("sub", candidate, divisor), candidate)
        self.emit("or", quotient, self.value("shl", quotient, 1), fits)
        self.emit("shl32", incoming, incoming, 1)
        self.emit("sub", count, count, 1)
        self.emit("br", loop, count)
        if signed:
            self.emit("select", quotient, sign, self.value("sub", 0, quotient), quotient)
            self.emit("select", remaining, negative, self.value("sub", 0, remaining), remaining)
            fits = self.value("eq", self.value("mov32s", quotient), quotient)
            self.emit("trap_if", "", self.value("eq", fits, 0))
        self.write("%eax", quotient)
        self.write("%edx", remaining)
        self.invalidate()

    def shift(self, op, args):
        root = op[:-1]
        double = root in {"shld", "shrd"}
        left = root in {"shl", "sal", "shld"}
        destination = args[-1]
        value = self.read(destination, signed=root == "sar")
        amount = 1 if len(args) == 1 else self.read(args[0], 8 if args[0] == "%cl" else 32)
        if isinstance(amount, int):
            count = amount & 31
            if not count:
                return
        else:
            count = self.value("and", amount, 31)
            done = f"$i386_shift_{self.line}"
            self.emit("brz", done, count)
        if double:
            source = self.read(args[1])
            backward = self.value("sub", 32, count)
            shifted = self.value("shl32" if left else "lshr32", value, count)
            opposite = self.value("lshr32" if left else "shl32", source, backward)
            result = self.value("or", shifted, opposite)
        else:
            result = self.value(SHIFTS[root] + "32", value, count)
        if not isinstance(count, int) or count != 1:
            self.invalidate("i386_overflow")
        else:
            changed = self.value("xor", value, result) if double or left else value
            overflow = 0 if root == "sar" else self.value("lshr32", changed, 31)
            self.emit("mov", "i386_overflow", overflow)
        at = self.value("sub", 32, count) if left else self.value("sub", count, 1)
        self.emit("and", "i386_carry", self.value("lshr32", value, at), 1)
        self.status(result, 32)
        self.write(destination, result)
        if not isinstance(count, int):
            self.emit("label", done)


def instruction(line, op, args, contracts, name, indirect):
    lift = Lift(line)
    if op in {"ret", "retl"} and not args:
        signature = contracts[name]
        if signature.result == "void":
            lift.emit("ret")
        else:
            value = "eax" if signature.result == "u32" else lift.value("or", "eax", lift.value("shl", "edx", 32))
            lift.emit("ret", "", value)
    elif op in {"call", "calll", "jmp", "jmpl"} and len(args) == 1:
        target = args[0]
        tail = op.startswith("jmp")
        if target.startswith("*"):
            contract = indirect.pop(line, None)
            if contract is None:
                raise ValueError(f"i386 callback requires --indirect {line}=SIGNATURE")
            lift.call(None, contract, lift.read(target[1:]), tail)
        elif tail and (target == name or target not in contracts) and re.fullmatch(LABEL, target):
            lift.emit("jmp", target)
        else:
            if target not in contracts:
                raise ValueError(f"i386 call requires a signature for {target}")
            lift.call(target, contracts[target], tail=tail)
    elif op in {"push", "pushl"} and len(args) == 1:
        direct = args[0].removeprefix("%")
        value = direct if args[0].startswith("%") and direct in PRESERVED else lift.read(args[0])
        lift.emit(STACK_ADJUST, "", 4)
        lift.code.append(frame_memory(line, "store32", value, 0))
    elif op in {"pop", "popl"} and len(args) == 1:
        reg, width, _ = register(args[0])
        if reg == "esp" or width != 32:
            raise ValueError("i386 pop requires a 32-bit non-stack destination")
        lift.code.append(frame_memory(line, "load32", reg, 0))
        lift.aliases(reg, reg)
        lift.emit(STACK_ADJUST, "", -4)
    elif op == "leave" or op == "leavel":
        if args:
            raise ValueError("i386 leave does not take operands")
        lift.emit(STACK_RESET, "", 0, basis="ebp")
        lift.code.append(frame_memory(line, "load32", "ebp", 0))
        lift.aliases("ebp", "ebp")
        lift.emit(STACK_ADJUST, "", -4)
    elif op == "movl" and len(args) == 2 and args[0].startswith("%") and args[1] == "%esp":
        base, width, _ = register(args[0])
        if width != 32:
            raise ValueError("i386 stack restoration requires a 32-bit register")
        if base != "esp":
            lift.emit(STACK_RESET, "", 0, basis=base)
    elif op == "andl" and len(args) == 2 and args[1] == "%esp" and args[0].startswith("$"):
        mask = literal(args[0][1:]) & 0xffffffff
        if mask not in (0xfffffffc, 0xfffffff8, 0xfffffff0):
            raise ValueError("i386 source stack realignment requires a 4-, 8-, or 16-byte boundary")
        lift.emit(STACK_REALIGN, "", (1 << 32) - mask)
        lift.invalidate()
    elif op in {"addl", "subl"} and len(args) == 2 and args[1] == "%esp" and args[0].startswith("$"):
        lift.emit(STACK_ADJUST, "", literal(args[0][1:]) * (1 if op == "subl" else -1))
        lift.invalidate()
    elif op == "leal" and len(args) == 2:
        base, offset = lift.address(args[0])
        if base == "esp" and args[1] == "%esp":
            lift.emit(STACK_ADJUST, "", -offset)
        elif base in REGISTERS and args[1] == "%esp":
            lift.emit(STACK_RESET, "", offset, basis=base)
        else:
            lift.address_move(args[1], base, offset)
    elif op.startswith("j") and op[1:] in CC and len(args) == 1 and re.fullmatch(LABEL, args[0]):
        lift.emit("br", args[0], lift.condition(op[1:]))
    elif op.startswith("set") and len(args) == 1:
        lift.write(args[0], lift.condition(op[3:]), 8)
    elif op.startswith("cmov") and op.endswith("l") and len(args) == 2:
        choice = lift.value("select", lift.condition(op[4:-1]), lift.read(args[0]), lift.read(args[1]))
        lift.write(args[1], choice)
    elif op == "movl" and len(args) == 2 and all(arg.startswith("%") for arg in args):
        base, width, _ = register(args[0])
        if width != 32:
            raise ValueError("i386 movl requires a 32-bit source")
        lift.address_move(args[1], base)
    elif op == "movl" and len(args) == 2 and not args[0].startswith(("%", "$")) and args[1].startswith("%"):
        dest, width, _ = register(args[1])
        if width != 32 or dest == "esp":
            raise ValueError("i386 movl requires a non-stack 32-bit destination")
        lift.memory("load32", dest, args[0])
        lift.aliases(dest, dest)
    elif op in MOVES and len(args) == 2:
        source, dest, signed = MOVES[op]
        if op == "movl" and args[0].startswith("$") and not re.fullmatch(INTEGER, args[0][1:]):
            value = f"$i386_symbol_{line}"
            lift.emit("data_addr", value, reference=reference(args[0][1:]))
        else:
            value = lift.read(args[0], source, signed)
        lift.write(args[1], value, dest)
    elif op in {"cltd", "cdq"} and not args:
        lift.write("%edx", lift.value("ashr32", lift.read("%eax"), 31))
    elif op in {"mull", "imull"}:
        lift.product(op, args)
    elif op in {"divl", "idivl"} and len(args) == 1:
        lift.divide(lift.read(args[0], signed=op == "idivl"), op == "idivl")
    elif op in {"nop", "nopl", "nopw", "endbr32"}:
        pass
    else:
        width = {"b": 8, "w": 16, "l": 32}.get(op[-1:])
        root = op[:-1]
        if width and root in {"cmp", "test", "add", "sub", "and", "or", "xor", "adc", "sbb"} and len(args) == 2:
            zero_idiom = root in {"sub", "xor"} and args[0] == args[1] and args[0].startswith("%")
            left = 0 if zero_idiom else lift.read(args[1], width)
            right = 0 if zero_idiom else lift.read(args[0], width)
            result = lift.alu(root, left, right, width)
            if root not in {"cmp", "test"}:
                lift.write(args[1], result, width)
        elif width and root in {"inc", "dec", "neg", "not"} and len(args) == 1:
            value = lift.read(args[0], width)
            if root == "not":
                result = lift.value("xor", value, (1 << width) - 1)
            elif root == "neg":
                result = lift.alu("sub", 0, value, width)
            else:
                result = lift.alu(root, value, 1, width)
            lift.write(args[0], result, width)
        elif width == 32 and (root in SHIFTS and len(args) in {1, 2} or
                              root in {"shld", "shrd"} and len(args) == 3):
            lift.shift(op, args)
        else:
            raise ValueError(f"unsupported i386 instruction {op}")
    return lift.code
