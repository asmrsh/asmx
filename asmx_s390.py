"""Lift Linux z/Architecture (s390x) assembly."""

import re

from asmx_frame import (FRAME_ANCHOR, LINK, RESTORE_REGISTER, S390_FRAME_CHECK, S390_SP, SAVE_REGISTER,
                        STACK_ADJUST, STACK_RESET, entry_stack_offset)
from asmx_ir import LABEL, Instruction
from asmx_reloc import reference
import asmx_s390_tls as tls
from asmx_s390_float import lift_float, pack, unpack
from asmx_s390_vector import head as vector_head, lift_vector, tail as vector_tail
from asmx_types import S390_VECTOR_REGISTERS, VECTOR_TYPES, argument_layout, result_register, s390_vector_halves

ABI = "s390x"
TRIPLE = "s390x-linux-gnu"
CC = "$s390_cc"
MNEMONIC_MASK = {
    "o": 1, "h": 2, "nle": 3, "l": 4, "nhe": 5, "lh": 6, "ne": 7, "nz": 7,
    "e": 8, "z": 8, "nlh": 9, "he": 10, "nl": 11, "le": 12, "nh": 13, "no": 14,
}
REG = r"%r(?:[0-9]|1[0-5])"
NUMBER = r"[+-]?(?:0x[\da-f]+|\d+)"
ADDRESS = re.compile(rf"({NUMBER})(?:\(\s*({REG})(?:\s*,\s*({REG}))?\s*\))?", re.I)
COMPARE = {
    "cgr": "slt", "cghi": "slt", "clgr": "ult", "clgfi": "ult",
    "cg": "slt", "clg": "ult", "cr": "slt", "clr": "ult",
}
CONDITIONAL_MOVE = re.compile(r"(locgr|locghi|locg)([a-z]*)")
COMPARE_BRANCH = re.compile(r"(cgrj|clgrj|cgij|clgij|crj|clrj|cij|clij)([a-z]*)")
MATH = {
    "agr": "add", "aghi": "add", "agfi": "add", "ag": "add", "agrk": "add",
    "sgr": "sub", "sg": "sub", "sgrk": "sub",
    "algr": "add", "alg": "add", "algfi": "add", "algrk": "add",
    "slgr": "sub", "slg": "sub", "slgfi": "sub", "slgrk": "sub",
    "msgr": "mul", "msg": "mul", "mghi": "mul", "msgfi": "mul",
    "ngr": "and", "ng": "and", "ngrk": "and",
    "ogr": "or", "og": "or", "ogrk": "or", "xgr": "xor", "xg": "xor", "xgrk": "xor",
}
LOAD = {"lg": "load64", "lgf": "load32s", "llgf": "load32", "lgh": "load16s", "llgh": "load16",
        "lgb": "load8s", "llgc": "load8"}
STORE = {"stg": "store64", "sty": "store32", "st": "store32", "sth": "store16", "sthy": "store16",
         "stc": "store8", "stcy": "store8"}
MOV = {"lgr": "mov", "lgfr": "mov32s", "llgfr": "mov32", "lghi": "mov", "lgfi": "mov",
       "llilf": "mov", "llill": "mov", "llilh": "mov", "llihf": "mov", "llihl": "mov", "llihh": "mov"}
RELATIVE = {"larl": "data_addr", "lgrl": "data_load64", "lgfrl": "data_load32s", "llgfrl": "data_load32",
            "lghrl": "data_load16s", "llghrl": "data_load16", "stgrl": "data_store64",
            "strl": "data_store32", "sthrl": "data_store16"}
SHIFT = {"sllg": "shl", "srlg": "lshr", "srag": "ashr"}
IMMEDIATE_FIELDS = {"hh": (48, 16), "hl": (32, 16), "lh": (16, 16), "ll": (0, 16),
                    "hf": (32, 32), "lf": (0, 32)}
IMMEDIATE_LOGIC = {"ii": "insert", "oi": "or", "ni": "and", "xi": "xor"}



def integer(value):
    if not re.fullmatch(NUMBER, value, re.I):
        raise ValueError(f"expected z/Architecture integer, got {value!r}")
    return int(value, 16 if value.lstrip("+-").lower().startswith("0x") else 10)


def gpr(token):
    if not re.fullmatch(REG, token):
        raise ValueError(f"expected z/Architecture general register, got {token!r}")
    if token in {"%r14", "%r15"}:
        raise ValueError("unsupported general use of z/Architecture link or stack register")
    return token[1:]


class Lift:
    def __init__(self, line):
        self.line = line
        self.instructions = []

    def emit(self, op, dest="", *values, **fields):
        self.instructions.append(Instruction(self.line, op, dest, values, **fields))

    def value(self, op, *values):
        dest = f"$s390_{self.line}_{len(self.instructions)}"
        self.emit(op, dest, *values)
        return dest

    def address(self, text):
        match = ADDRESS.fullmatch(text)
        if not match:
            raise ValueError(f"unsupported z/Architecture address {text!r}")
        offset = integer(match[1])
        bases = [base for base in match.groups()[1:] if base and base != "%r0"]
        if bases == ["%r15"]:
            return None, offset
        terms = [gpr(base) for base in bases]
        return (self.value("add", *terms) if len(terms) == 2 else terms[0] if terms else 0), offset

    def memory(self, op, reg, text):
        self.memory_at(op, reg, self.address(text))

    def memory_at(self, op, reg, source):
        address, offset = source
        load = op.startswith("load")
        dest = reg if load else ""
        if address is None:
            self.emit("frame_" + op, dest, *((offset,) if load else (offset, reg)))
        else:
            self.emit(op, dest, *((address, offset) if load else (address, offset, reg)))

    def source(self, token):
        return gpr(token) if token.startswith("%") else integer(token)

    def comparison(self, operation, left, right):
        equal = self.value("eq", left, right)
        low = self.value(operation, left, right)
        return self.value("select", equal, 8, self.value("select", low, 4, 2))

    def condition(self, mask, target, cc=CC):
        if not re.fullmatch(LABEL, target):
            raise ValueError("z/Architecture branch requires a local label")
        if mask == 15:
            self.emit("jmp", target)
        elif mask:
            self.emit("br", target, self.value("and", cc, mask))

    def arithmetic(self, op, args):
        dest = gpr(args[0])
        kind = MATH[op]
        left = gpr(args[1]) if len(args) == 3 else dest
        if op in {"ag", "sg", "alg", "slg", "msg", "ng", "og", "xg"}:
            right = f"$s390_memory_{self.line}"
            self.memory("load64", right, args[-1])
        else:
            right = self.source(args[-1])
        if op in {"ag", "agr", "agrk"}:
            self.emit("s390_add", dest, left, right, extra_outputs=(CC,))
        else:
            result = self.arithmetic_value(op, kind, left, right)
            self.emit("mov", dest, result)

    def arithmetic_value(self, op, kind, left, right, narrow=False):
        result = self.value(kind + "32s" if narrow else kind, left, right)
        if kind in {"and", "or", "xor"}:
            self.emit("select", CC, self.value("eq", result, 0), 8, 4)
        elif op.startswith(("al", "sl")):
            # Logical subtraction sets the carry bit when there is no borrow.
            carry = self.value("ult", result, left) if kind == "add" else self.value("uge", left, right)
            nonzero = self.value("ne", result, 0)
            code = self.value("or", self.value("shl", carry, 1), nonzero)
            self.emit("lshr", CC, 8, code)
        elif kind in {"add", "sub"}:
            a = self.value("xor", left, right)
            b = self.value("xor", left, result)
            if kind == "add":
                a = self.value("xor", a, -1)
            overflow = self.value("slt", self.value("and", a, b), 0)
            self.emit("select", CC, overflow, 1, self.comparison("slt", result, 0))
        return result

    def rotate_selected(self, op, args):
        dest, source = map(gpr, args[:2])
        start, end, shift = map(integer, args[2:])
        first, last = start & 63, end & 63
        all_bits = (1 << 64) - 1
        from_first, through_last = all_bits >> first, all_bits ^ (all_bits >> (last + 1))
        mask = (from_first & through_last) if first <= last else (from_first | through_last)
        shift &= 63
        rotated = self.value("or", self.value("shl", source, shift),
                             self.value("lshr", source, 64 - shift)) if shift else source
        if op in {"risbg", "risbgn"}:
            selected = self.value("and", rotated, mask)
            if end & 128 or mask == all_bits:
                self.emit("mov", dest, selected)
            else:
                self.emit("or", dest, self.value("and", dest, all_bits ^ mask), selected)
            if op == "risbg":
                self.emit("mov", CC, self.comparison("slt", dest, 0))
        else:
            kind = {"rnsbg": "and", "rosbg": "or", "rxsbg": "xor"}[op]
            operand = (self.value("or", rotated, all_bits ^ mask) if kind == "and"
                       else self.value("and", rotated, mask))
            result = self.value(kind, dest, operand)
            self.emit("select", CC, self.value("eq", self.value("and", result, mask), 0), 8, 4)
            if not start & 128:
                self.emit("mov", dest, result)

    def call(self, target, contract, tail, pointer=None):
        params = [pointer] if pointer else []
        for loc in argument_layout(ABI, contract):
            if loc.offset is None:
                params.append(pack(self, loc.name, "f64") if loc.type == "f64" else loc.name)
                if loc.upper:
                    params.append(loc.upper)
            else:
                for half in range(2 if loc.width == 128 else 1):
                    offset = loc.offset + 8 * half
                    name = f"$s390_call_{self.line}_{offset}"
                    self.emit(f"frame_load{min(loc.width, 64)}", name, entry_stack_offset(ABI) + offset)
                    params.append(name)
        operation = "tailcall" if tail else "call"
        if pointer:
            operation += "_indirect"
        result = "" if tail else result_register(ABI, contract, "r2")
        call_result = f"$s390_result_{self.line}" if result == "f0" else result
        upper = s390_vector_halves(S390_VECTOR_REGISTERS[0])[1] if not tail and contract.result in VECTOR_TYPES else None
        self.emit(operation, call_result, *params, callee=target, signature=contract, upper=upper)
        if not tail:
            kept = {result, upper}
            if result == "f0":
                unpack(self, result, "f64", call_result)
                kept.update(("f0_hi", "f0_lo"))
            self.invalidate_call(kept)

    def invalidate_call(self, kept):
        volatile_fprs = (f"f{i}_{half}" for i in range(8) for half in ("hi", "lo"))
        for reg in ("r0", "r1", "r2", "r3", "r4", "r5", CC, *volatile_fprs):
            if reg not in kept:
                self.emit("undef", reg)
        for i in range(32):
            if vector_tail(i) not in kept:
                self.emit("undef", vector_tail(i))
            if i >= 16 and vector_head(i) not in kept:
                self.emit("undef", vector_head(i))

    def save_restore(self, op, args):
        first, last = args[:2] if op in {"stmg", "lmg"} else (args[0], args[0])
        address, offset = self.address(args[-1])
        if address == "r11":
            self.emit(S390_FRAME_CHECK, basis="r11")
            address = None
        if address is not None or not re.fullmatch(REG, first) or not re.fullmatch(REG, last):
            raise ValueError("unsupported z/Architecture register save area")
        start, stop = int(first[2:]), int(last[2:])
        if not 6 <= start <= stop <= 15:
            raise ValueError("unsupported z/Architecture saved register range")
        for i in range(start, stop + 1):
            field = f"r{i}" if i < 14 else LINK if i == 14 else S390_SP
            self.emit(SAVE_REGISTER if op.startswith("st") else RESTORE_REGISTER, field,
                      offset + (i - start) * 8, alignment=8)
        if stop == 15 and op.startswith("l"):
            self.emit(STACK_RESET, "", offset - 8 * start)


def entry_registers(line, locations):
    lift = Lift(line)
    for loc in locations:
        if loc.floating and loc.type == "f64":
            unpack(lift, loc.name, "f64", loc.name)
    return lift.instructions


def instruction(line, op, args, contracts, current, indirect, tls_labels):
    lift = Lift(line)
    try:
        if not tls.instruction(lift, op, args, gpr, lift.invalidate_call, tls_labels):
            lower(lift, op, args, contracts, current, indirect)
    except (IndexError, TypeError) as error:
        raise ValueError(f"invalid operands for z/Architecture instruction {op}") from error
    return lift.instructions


def lower(lift, op, args, contracts, current, indirect):
    branch_suffix = op[2:] if op.startswith("jg") else op[1:]
    if op == "br" and args == ["%r14"]:
        contract = contracts[current]
        if contract.result in VECTOR_TYPES:
            lift.emit("ret", "", *s390_vector_halves(S390_VECTOR_REGISTERS[0]))
        else:
            result = result_register(ABI, contract, "r2")
            if result == "f0":
                result = pack(lift, result, "f64")
            lift.emit("ret", "", *((result,) if result else ()))
    elif (op == "br" and len(args) == 1) or (op == "basr" and len(args) == 2 and args[0] == "%r14"):
        pointer = gpr(args[-1])
        if pointer == "r0":
            raise ValueError("z/Architecture indirect transfer cannot use r0")
        contract = indirect.pop(lift.line, None)
        if contract is None:
            raise ValueError(f"z/Architecture indirect transfer requires --indirect {lift.line}=COUNT")
        lift.call(None, contract, op == "br", pointer)
    elif op == "brasl" and len(args) == 2 and args[0] == "%r14":
        target = args[1].removesuffix("@PLT")
        if target not in contracts:
            raise ValueError(f"z/Architecture call requires a signature for {target}")
        lift.call(target, contracts[target], False)
    elif op in {"j", "jg"} and len(args) == 1 and args[0].removesuffix("@PLT") in contracts and args[0] != current:
        target = args[0].removesuffix("@PLT")
        lift.call(target, contracts[target], True)
    elif op in {"stmg", "lmg"} and len(args) == 3:
        lift.save_restore(op, args)
    elif op in {"lg", "stg"} and len(args) == 2 and args[0] in {"%r14", "%r15"}:
        lift.save_restore(op, args)
    elif op in {"aghi", "agfi"} and len(args) == 2 and args[0] == "%r15":
        lift.emit(STACK_ADJUST, "", -integer(args[1]))
        lift.emit("undef", CC)
    elif op == "lgr" and args == ["%r11", "%r15"]:
        lift.emit(FRAME_ANCHOR, "r11", 0)
    elif lift_float(lift, op, args, CC, gpr, integer):
        changed = {inst.destination for inst in lift.instructions if inst.op != SAVE_REGISTER}
        for i in range(16):
            if f"f{i}_hi" in changed or f"f{i}_lo" in changed:
                lift.emit("undef", vector_tail(i))
    elif lift_vector(lift, op, args, CC, gpr, integer):
        return
    elif op in RELATIVE and len(args) == 2:
        operation = RELATIVE[op]
        got = op == "lgrl" and args[1].endswith("@GOT")
        ref = reference(args[1].removesuffix("@GOT") if got else args[1])
        if got:
            if ref.offset:
                raise ValueError("z/Architecture GOT slots require an unadjusted symbol")
            operation = "data_addr"
        if ref.offset % 2:
            raise ValueError("z/Architecture PC-relative symbol offset must be even")
        reg = gpr(args[0])
        if operation.startswith("data_store"):
            lift.emit(operation, "", reg, reference=ref)
        else:
            lift.emit(operation, reg, reference=ref)
    elif op in LOAD and len(args) == 2:
        lift.memory(LOAD[op], gpr(args[0]), args[1])
    elif op in STORE and len(args) == 2:
        lift.memory(STORE[op], gpr(args[0]), args[1])
    elif op in {"la", "lay"} and len(args) == 2:
        address, offset = lift.address(args[1])
        if address is None:
            raise ValueError("z/Architecture stack pointer cannot escape as an ordinary address")
        lift.emit("add", gpr(args[0]), address, offset)
    elif op in MOV and len(args) == 2:
        operand = lift.source(args[1])
        shift = {"llilh": 16, "llihf": 32, "llihl": 32, "llihh": 48}.get(op, 0)
        lift.emit(MOV[op], gpr(args[0]), operand << shift if shift else operand)
    elif op in {"lr", "lhi", "l", "ly", "a", "ay", "ar", "ahi"} and len(args) == 2:
        dest = gpr(args[0])
        if op in {"l", "ly", "a", "ay"}:
            value = f"$s390_word_{lift.line}"
            lift.memory("load32s", value, args[1])
        else:
            value = lift.source(args[1])
        if op in {"a", "ay", "ar", "ahi"}:
            lhs = lift.value("mov32s", dest)
            rhs = lift.value("mov32s", value)
            value = lift.arithmetic_value(op, "add", lhs, rhs, narrow=True)
        lift.emit("s390_merge32", dest, value)
    elif op[:2] in IMMEDIATE_LOGIC and op[2:] in IMMEDIATE_FIELDS and len(args) == 2:
        operation = IMMEDIATE_LOGIC[op[:2]]
        shift, width = IMMEDIATE_FIELDS[op[2:]]
        dest = gpr(args[0])
        field = ((1 << width) - 1) << shift
        immediate = integer(args[1]) << shift
        if operation == "insert":
            lift.emit("or", dest, lift.value("and", dest, ~field), immediate)
        else:
            lift.emit(operation, dest, dest, immediate | ~field if operation == "and" else immediate)
            lift.emit("select", CC, lift.value("eq", lift.value("and", dest, field), 0), 8, 4)
    elif op in {"risbg", "risbgn", "rnsbg", "rosbg", "rxsbg"} and len(args) == 5:
        lift.rotate_selected(op, args)
    elif op in SHIFT and len(args) == 3:
        address, offset = lift.address(args[2])
        if address is None:
            raise ValueError("unsupported z/Architecture stack-based shift")
        lift.emit(SHIFT[op], gpr(args[0]), gpr(args[1]), lift.value("add", address, offset) if address else offset)
        if op == "srag":
            lift.emit("mov", CC, lift.comparison("slt", gpr(args[0]), 0))
    elif op in {"agsi", "algsi"} and len(args) == 2:
        old = f"$s390_memory_{lift.line}"
        lift.memory("load64", old, args[0])
        updated = lift.arithmetic_value(op, "add", old, integer(args[1]))
        lift.memory("store64", updated, args[0])
    elif op in MATH and len(args) == (3 if op.endswith("k") else 2):
        lift.arithmetic(op, args)
    elif op in {"ltgr", "ltgfr"} and len(args) == 2:
        lift.emit("mov" if op == "ltgr" else "mov32s", gpr(args[0]), gpr(args[1]))
        lift.emit("mov", CC, lift.comparison("slt", gpr(args[0]), 0))
    elif op in COMPARE and len(args) == 2:
        left = gpr(args[0])
        if op in {"cg", "clg"}:
            right = f"$s390_memory_{lift.line}"
            lift.memory("load64", right, args[1])
        else:
            right = lift.source(args[1])
        condition = COMPARE[op]
        if op in {"cr", "clr"}:
            narrow = "mov32s" if condition == "slt" else "mov32"
            left, right = lift.value(narrow, left), lift.value(narrow, right)
        lift.emit("mov", CC, lift.comparison(condition, left, right))
    elif (match := COMPARE_BRANCH.fullmatch(op)) and len(args) in {3, 4}:
        base, suffix = match.groups()
        if (suffix and (suffix not in MNEMONIC_MASK or len(args) != 3)) or (not suffix and len(args) != 4):
            raise ValueError("invalid z/Architecture compare-and-branch condition")
        mask = MNEMONIC_MASK[suffix] if suffix else integer(args[2])
        if not 0 <= mask <= 15:
            raise ValueError("z/Architecture branch mask outside 0–15")
        kind = "ult" if base.startswith("cl") else "slt"
        left, right = gpr(args[0]), lift.source(args[1])
        if base in {"crj", "clrj", "cij", "clij"}:
            narrow = "mov32" if kind == "ult" else "mov32s"
            left, right = lift.value(narrow, left), lift.value(narrow, right)
        lift.condition(mask, args[-1], lift.comparison(kind, left, right))
    elif (match := CONDITIONAL_MOVE.fullmatch(op)) and len(args) in {2, 3}:
        base, suffix = match.groups()
        if (suffix and (suffix not in MNEMONIC_MASK or len(args) != 2)) or (not suffix and len(args) != 3):
            raise ValueError("invalid z/Architecture conditional load condition")
        mask = MNEMONIC_MASK[suffix] if suffix else integer(args[2])
        if not 0 <= mask <= 15:
            raise ValueError("z/Architecture conditional load mask outside 0–15")
        dest = gpr(args[0])
        if mask not in {0, 15}:
            end = f"$s390_skip_{lift.line}"
            condition = lift.value("and", CC, mask)
            lift.emit("brz", end, condition)
        if mask:
            if base == "locg":
                lift.memory("load64", dest, args[1])
            else:
                lift.emit("mov", dest, lift.source(args[1]))
        if mask not in {0, 15}:
            lift.emit("label", end)
    elif op in {"brc", "brcl"} and len(args) == 2:
        mask = integer(args[0])
        if not 0 <= mask <= 15:
            raise ValueError("z/Architecture branch mask outside 0–15")
        lift.condition(mask, args[1])
    elif op in {"brct", "brctg"} and len(args) == 2:
        register = gpr(args[0])
        if op == "brct":
            low = lift.value("sub32", register, 1)
            high = lift.value("and", register, 0xffffffff00000000)
            lift.emit("or", register, low, high)
        else:
            lift.emit("sub", register, register, 1)
            low = register
        if not re.fullmatch(LABEL, args[1]):
            raise ValueError("z/Architecture count branch requires a local label")
        lift.emit("br", args[1], low)
    elif op in {"j", "jg"} and len(args) == 1:
        lift.condition(15, args[0])
    elif op.startswith("j") and len(args) == 1 and branch_suffix in MNEMONIC_MASK:
        lift.condition(MNEMONIC_MASK[branch_suffix], args[0])
    else:
        raise ValueError(f"unsupported z/Architecture instruction {op}")
