"""Lift Linux z/Architecture (s390x) assembly."""

import re

from asmx_frame import (FRAME_ANCHOR, LINK, RESTORE_REGISTER, S390_LINK_LOAD, S390_LINK_STORE, S390_NILL,
                        S390_SET_SP, S390_SP, SAVE_REGISTER, STACK_ADJUST, STACK_RESET, entry_stack_offset)
from asmx_integer import paired_division
from asmx_ir import LABEL, Instruction
from asmx_reloc import reference
import asmx_s390_tls as tls
from asmx_s390_float import lift_float, pack, unpack
from asmx_s390_vector import head as vector_head, lift_vector, tail as vector_tail
from asmx_types import S390_VECTOR_REGISTERS, VECTOR_TYPES, argument_layout, result_register, s390_vector_halves

ABI = "s390x"
TRIPLE = "s390x-linux-gnu"
CC = "$s390_cc"
LINK_GPR = "r14"
WORD_MASK = (1 << 32) - 1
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
    "chi": "slt", "cfi": "slt", "clfi": "ult",
}
CONDITIONAL_MOVE = re.compile(r"(locgr|locghi|locr|locg)([a-z]*)")
COMPARE_BRANCH = re.compile(r"(cgrj|clgrj|cgij|clgij|crj|clrj|cij|clij)([a-z]*)")
COMPARE_RETURN = re.compile(r"(clgib|cgib|clib|cib)([a-z]*)")
MATH = {
    "agr": "add", "aghi": "add", "agfi": "add", "ag": "add", "agrk": "add", "aghik": "add",
    "sgr": "sub", "sg": "sub", "sgrk": "sub",
    "algr": "add", "alg": "add", "algfi": "add", "algrk": "add",
    "slgr": "sub", "slg": "sub", "slgfi": "sub", "slgrk": "sub",
    "msgr": "mul", "msg": "mul", "mghi": "mul", "msgfi": "mul",
    "ngr": "and", "ng": "and", "ngrk": "and",
    "ogr": "or", "og": "or", "ogrk": "or", "xgr": "xor", "xg": "xor", "xgrk": "xor",
}
PAIR_DIVIDE = {
    "d": (32, True, True, "load32s"), "dr": (32, True, True, None),
    "dl": (32, False, True, "load32"), "dlr": (32, False, True, None),
    "dlg": (64, False, True, "load64"), "dlgr": (64, False, True, None),
    "dsg": (64, True, False, "load64"), "dsgr": (64, True, False, None),
    "dsgf": (64, True, False, "load32s"), "dsgfr": (64, True, False, None),
}
PAIR_MULTIPLY = {
    "m": (32, True, "load32s"), "mr": (32, True, None),
    "ml": (32, False, "load32"), "mlr": (32, False, None),
    "mg": (64, True, "load64"), "mgrk": (64, True, None),
    "mlg": (64, False, "load64"), "mlgr": (64, False, None),
}
RECORD_MULTIPLY = {"msc": (32, "load32s"), "msrkc": (32, None),
                   "msgc": (64, "load64"), "msgrkc": (64, None)}
LOAD = {"lg": "load64", "lgf": "load32s", "llgf": "load32", "lgh": "load16s", "llgh": "load16",
        "lgb": "load8s", "llgc": "load8"}
STORE = {"stg": "store64", "sty": "store32", "st": "store32", "sth": "store16", "sthy": "store16",
         "stc": "store8", "stcy": "store8"}
STORE_IMMEDIATE = {"mvghi": "store64", "mvhi": "store32", "mvhhi": "store16"}
MOV = {"lgr": "mov", "lgfr": "mov32s", "llgfr": "mov32", "lghi": "mov", "lgfi": "mov",
       "llilf": "mov", "llill": "mov", "llilh": "mov", "llihf": "mov", "llihl": "mov", "llihh": "mov"}
LOGICAL_REGISTER = {"llcr": 8, "llhr": 16, "llgcr": 8, "llghr": 16}
RELATIVE = {"larl": "data_addr", "lgrl": "data_load64", "lgfrl": "data_load32s", "llgfrl": "data_load32",
            "lghrl": "data_load16s", "llghrl": "data_load16", "stgrl": "data_store64",
            "strl": "data_store32", "sthrl": "data_store16"}
SHIFT = {"sllg": "shl", "srlg": "lshr", "srag": "ashr"}
WORD_SHIFT = {"sll": "shl", "srl": "lshr", "sra": "ashr"}
WORD_LOAD = {"l": "load32s", "ly": "load32s", "lb": "load8s", "lh": "load16s",
             "lhy": "load16s", "llc": "load8", "llh": "load16"}
WORD_MATH = {"a": "add", "ay": "add", "ar": "add", "ahi": "add", "afi": "add",
             "alfi": "add", "sr": "sub", "nr": "and", "or": "or", "xr": "xor",
             "nrk": "and", "ork": "or", "xrk": "xor", "msr": "mul"}
LOAD_OPERATE = {"laa": "add", "laal": "add", "lan": "and", "lao": "or", "lax": "xor"}
COMPARE_SWAP = {"cs": 32, "csy": 32, "csg": 64, "cds": 32, "cdsy": 32, "cdsg": 64}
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
    if token == "%r15":
        raise ValueError("unsupported general use of z/Architecture stack register")
    return token[1:]


def pair(token):
    high = gpr(token)
    first = int(high[1:])
    if first % 2:
        raise ValueError("z/Architecture register pairs require an even first register")
    return high, gpr(f"%r{first + 1}")


class Lift:
    def __init__(self, line):
        self.line = line
        self.instructions = []

    def emit(self, op, dest="", *values, **fields):
        if dest == LINK_GPR and op != "undef":
            fields["clobbers"] = (*fields.get("clobbers", ()), LINK)
            if op == "s390_merge32":
                op = "write_part"
                fields["register_slice"] = (0, 32)
        self.instructions.append(Instruction(self.line, op, dest, values, **fields))

    def value(self, op, *values, **fields):
        dest = f"$s390_{self.line}_{len(self.instructions)}"
        self.emit(op, dest, *values, **fields)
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
        if not load and op != "store64":
            reg = self.word(reg)
        dest = reg if load else ""
        if address is None:
            self.emit("frame_" + op, dest, *((offset,) if load else (offset, reg)))
        else:
            self.emit(op, dest, *((address, offset) if load else (address, offset, reg)))

    def source(self, token):
        return gpr(token) if token.startswith("%") else integer(token)

    def word(self, operand):
        if operand == LINK_GPR:
            return self.value("read_part", operand, register_slice=(0, 32))
        return operand

    def comparison(self, operation, left, right, **fields):
        equal = self.value("eq", left, right, **fields)
        low = self.value(operation, left, right, **fields)
        sign = self.value("select", low, 4, 2, **fields)
        return self.value("select", equal, 8, sign, **fields)

    def condition(self, mask, target, cc=CC):
        if not re.fullmatch(LABEL, target):
            raise ValueError("z/Architecture branch requires a local label")
        if mask == 15:
            self.emit("jmp", target)
        elif mask:
            self.emit("br", target, self.value("and", cc, mask))

    def return_from(self, contract):
        if contract.result in VECTOR_TYPES:
            values = s390_vector_halves(S390_VECTOR_REGISTERS[0])
        else:
            result = result_register(ABI, contract, "r2")
            if result == "f0":
                result = pack(self, result, "f64")
            values = (result,) if result else ()
        self.emit("ret", "", *values)

    def muldiv_operand(self, token, load):
        if load is None:
            return gpr(token)
        source = f"$s390_muldiv_memory_{self.line}"
        self.memory(load, source, token)
        return source

    def divide_pair(self, op, args):
        even, odd = pair(args[0])
        width, signed, paired, load = PAIR_DIVIDE[op]
        divisor = self.muldiv_operand(args[1], load)
        if op == "dsgfr":
            divisor = self.value("mov32s", self.word(divisor))
        low = self.word(odd) if width == 32 else odd
        high = (self.word(even) if width == 32 else even) if paired else self.value("ashr", low, 63)
        code, quotient, remainder = paired_division(self.line, width, low, high, divisor, signed)
        self.instructions.extend(code)
        move = "s390_merge32" if width == 32 else "mov"
        self.emit(move, even, remainder)
        self.emit(move, odd, quotient)

    def multiply_pair(self, op, args):
        even, odd = pair(args[0])
        width, signed, load = PAIR_MULTIPLY[op]
        left = gpr(args[2]) if op == "mgrk" else odd
        right = self.muldiv_operand(args[1], load)
        if width == 32:
            cast = "mov32s" if signed else "mov32"
            left, right = (self.value(cast, self.word(value)) for value in (left, right))
        product = self.value("mul", left, right)
        high = (self.value("lshr", product, 32) if width == 32 else
                self.value("mul_hi_signed" if signed else "mul_hi_unsigned", left, right))
        move = "s390_merge32" if width == 32 else "mov"
        self.emit(move, even, high)
        self.emit(move, odd, product)

    def multiply_and_record(self, op, args):
        dest = gpr(args[0])
        width, load = RECORD_MULTIPLY[op]
        left = gpr(args[1]) if load is None else dest
        right = self.muldiv_operand(args[-1], load)
        if width == 32:
            left, right = (self.value("mov32s", self.word(value)) for value in (left, right))
        product = self.value("mul", left, right)
        if width == 32:
            result = self.value("mov32s", product)
            overflow = self.value("ne", result, product)
        else:
            result = product
            high = self.value("mul_hi_signed", left, right)
            overflow = self.value("ne", high, self.value("ashr", product, 63))
        self.emit("s390_merge32" if width == 32 else "mov", dest, result)
        self.emit("select", CC, overflow, 1, self.comparison("slt", result, 0))

    def arithmetic(self, op, args):
        dest = gpr(args[0])
        kind = MATH[op]
        left = gpr(args[1]) if len(args) == 3 else dest
        if op in {"ag", "sg", "alg", "slg", "msg", "ng", "og", "xg"}:
            right = f"$s390_memory_{self.line}"
            self.memory("load64", right, args[-1])
        else:
            right = self.source(args[-1])
        if op in {"ag", "agr", "agrk", "aghi", "agfi", "aghik"}:
            self.emit("s390_add", dest, left, right, extra_outputs=(CC,))
        else:
            result = self.arithmetic_value(op, kind, left, right)
            self.emit("mov", dest, result)

    def arithmetic_value(self, op, kind, left, right, narrow=False):
        logical = op.startswith(("al", "sl"))
        suffix = ("32" if logical else "32s") if narrow else ""
        result = self.value(kind + suffix, left, right)
        if kind in {"and", "or", "xor"}:
            self.emit("select", CC, self.value("eq", result, 0), 8, 4)
        elif logical:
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

    def word_shift(self, op, args):
        dest, source = gpr(args[0]), gpr(args[-2])
        source = self.word(source)
        address, offset = self.address(args[-1])
        if address is None:
            raise ValueError("unsupported z/Architecture stack-based shift")
        count = self.value("add", address, offset) if address else offset
        if op == "rll":
            left = self.value("shl32", source, count)
            right = self.value("lshr32", source, self.value("sub", 0, count))
            result = self.value("or", left, right)
        else:
            kind = WORD_SHIFT[op.removesuffix("k")]
            count = self.value("and", count, 63)
            result = self.value(kind + ("32s" if kind == "ashr" else "32"), source, count)
            excess = self.value("ashr32s", source, 31) if kind == "ashr" else 0
            result = self.value("select", self.value("ult", count, 32), result, excess)
            if kind == "ashr":
                self.emit("mov", CC, self.comparison("slt", result, 0))
        self.emit("s390_merge32", dest, result)

    def test_mask(self, op, args):
        shift, _ = IMMEDIATE_FIELDS[op[2:]]
        mask = integer(args[1]) & 0xffff
        source = gpr(args[0])
        if mask == 0:
            self.emit("mov", CC, 8)
            return
        field = self.value("read_part", source, register_slice=(shift, 16))
        selected = self.value("and", field, mask)
        top = 1 << (mask.bit_length() - 1)
        mixed = self.value("select", self.value("and", selected, top), 2, 4)
        full = self.value("select", self.value("eq", selected, mask), 1, mixed)
        self.emit("select", CC, self.value("eq", selected, 0), 8, full)

    def insert_program_mask(self, destination):
        # The source program's default program mask occupies the low nibble.
        encoded = 0
        for code in (1, 2, 3):
            encoded = self.value("select", self.value("eq", CC, 8 >> code), code << 4, encoded)
        if destination == LINK_GPR:
            self.emit("write_part", destination, encoded, register_slice=(24, 8))
        else:
            self.emit("s390_ipm", destination, encoded)

    def atomic(self, op, destination, address, *values, **fields):
        base, offset = address
        if base is None:
            self.emit(op, destination, offset, *values, atomic_stack=True, **fields)
        else:
            self.emit(op, destination, base, *values, atomic_offset=offset, **fields)

    def interlocked(self, op, args):
        address = self.address(args[-1])
        fields = {"ordering": "seq_cst"}
        if op == "ts":
            old = f"$s390_old_{self.line}"
            self.atomic("atomic_rmw_xchg", old, address, 255, **fields)
            self.emit("select", CC, self.value("and", old, 128), 4, 8)
            return
        dest, source = map(gpr, args[:2])
        if op not in COMPARE_SWAP:
            width = 64 if op.endswith("g") else 32
            operation = LOAD_OPERATE[op.removesuffix("g")]
            cast = "mov" if width == 64 else "mov32" if op.startswith("laal") else "mov32s"
            operand = self.value(cast, self.word(source) if width == 32 else source)
            old = f"$s390_old_{self.line}"
            self.atomic("atomic_rmw_" + operation, old, address, operand, alignment=width // 8, **fields)
            # The interlocked addition uses the same flags as its noninterlocked counterpart.
            flags = "al" if op.startswith("laal") else op
            self.arithmetic_value(flags, operation, self.value(cast, old), operand, narrow=width == 32)
            self.emit("s390_merge32" if width == 32 else "mov", dest, old)
            return
        width = COMPARE_SWAP[op]
        write = "s390_merge32" if width == 32 else "mov"
        cast = "mov32" if width == 32 else "mov"
        if width == 32:
            source = self.word(source)
        expected = self.value(cast, self.word(dest) if width == 32 else dest)
        old = f"$s390_old_{self.line}"
        if op.startswith("cd"):
            _, low_dest = pair(args[0])
            _, low_source = pair(args[1])
            expected_low = self.value(cast, low_dest)
            old_low = f"$s390_old_low_{self.line}"
            self.atomic("atomic_cas_pair", old_low, address, expected_low, expected, low_source, source,
                        upper=old, alignment=width // 4, **fields)
            same_low = self.value("eq", old_low, expected_low)
            same = self.value("and", same_low, self.value("eq", old, expected))
            self.emit(write, low_dest, old_low)
        else:
            self.atomic("atomic_rmw_cas", old, address, expected, source, alignment=width // 8, **fields)
            same = self.value("eq", old, expected)
        self.emit(write, dest, old)
        self.emit("select", CC, same, 8, 4)

    def quadword(self, op, args):
        high, low = pair(args[0])
        address = self.address(args[1])
        if op == "lpq":
            self.atomic("atomic_load_pair", low, address, upper=high, alignment=16, ordering="acquire")
        else:
            self.atomic("atomic_store_pair", "", address, low, high, alignment=16, ordering="release")

    def rotate_selected(self, op, args):
        dest, source = map(gpr, args[:2])
        start, end, shift = map(integer, args[2:])
        first, last = start & 63, end & 63
        all_bits = (1 << 64) - 1
        from_first, through_last = all_bits >> first, all_bits ^ (all_bits >> (last + 1))
        mask = (from_first & through_last) if first <= last else (from_first | through_last)
        shift &= 63
        source_mask = (mask >> shift) | ((mask << (64 - shift)) & all_bits)
        if source_mask <= WORD_MASK:
            source = self.word(source)
        rotated = self.value("or", self.value("shl", source, shift),
                             self.value("lshr", source, 64 - shift)) if shift else source
        if op in {"risbg", "risbgn"}:
            selected = self.value("and", rotated, mask)
            if end & 128 or mask == all_bits:
                self.emit("mov", dest, selected)
            elif dest == LINK_GPR and mask <= WORD_MASK:
                kept = self.value("and", self.word(dest), WORD_MASK ^ mask) if mask != WORD_MASK else 0
                self.emit("s390_merge32", dest, self.value("or", kept, selected))
            else:
                self.emit("or", dest, self.value("and", dest, all_bits ^ mask), selected)
            if op == "risbg":
                # The flags depend on the opaque upper word until all 64 bits are defined.
                fields = {"propagate_undefined": dest == LINK_GPR}
                self.emit("mov", CC, self.comparison("slt", dest, 0, **fields), **fields)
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
        for reg in ("r0", "r1", "r2", "r3", "r4", "r5", LINK_GPR, CC, *volatile_fprs):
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
        if not re.fullmatch(REG, first) or not re.fullmatch(REG, last):
            raise ValueError("unsupported z/Architecture register save area")
        start, stop = int(first[2:]), int(last[2:])
        if not 6 <= start <= stop <= 15:
            raise ValueError("unsupported z/Architecture saved register range")
        basis = None
        if address is not None:
            # LMG uses the old effective address even when it overwrites the base.
            if not isinstance(address, str):
                raise ValueError("unsupported z/Architecture absolute register save area")
            basis = f"$s390_save_base_{self.line}"
            self.emit(FRAME_ANCHOR, basis, 0, basis=address)
        for i in range(start, stop + 1):
            field = f"r{i}" if i < 14 else LINK if i == 14 else S390_SP
            self.emit(SAVE_REGISTER if op.startswith("st") else RESTORE_REGISTER, field,
                      offset + (i - start) * 8, alignment=8, basis=basis)
            if field == LINK and op.startswith("l"):
                self.emit("undef", LINK_GPR)
        if stop == 15 and op.startswith("l"):
            self.emit(STACK_RESET, "", offset - 8 * start, basis=basis)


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
    if op == "br" and args == ["%r14"] and lift.line not in indirect:
        lift.return_from(contracts[current])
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
        if args[0] == "%r15":
            lift.save_restore(op, args)
        else:
            base, offset = lift.address(args[1])
            if base is None or base == "r11":
                lift.emit(S390_LINK_LOAD if op == "lg" else S390_LINK_STORE, "", offset, basis=base)
            else:
                lift.memory_at(LOAD[op] if op == "lg" else STORE[op], gpr(args[0]), (base, offset))
    elif ((op in {"aghi", "agfi"} and len(args) == 2) or (op == "aghik" and len(args) == 3)) and args[-2] == "%r15":
        offset = integer(args[-1])
        if args[0] == "%r15":
            lift.emit(STACK_ADJUST, "", -offset)
        else:
            lift.emit(FRAME_ANCHOR, gpr(args[0]), offset)
        lift.emit("undef", CC)
    elif op == "lgr" and len(args) == 2 and args[1] == "%r15":
        if args[0] != "%r15":
            lift.emit(FRAME_ANCHOR, gpr(args[0]), 0)
    elif op == "lgr" and len(args) == 2 and args[0] == "%r15":
        lift.emit(S390_SET_SP, "", gpr(args[1]))
    elif lift_float(lift, op, args, CC, gpr, integer):
        changed = {inst.destination for inst in lift.instructions if inst.op != SAVE_REGISTER}
        for i in range(16):
            if f"f{i}_hi" in changed or f"f{i}_lo" in changed:
                lift.emit("undef", vector_tail(i))
    elif lift_vector(lift, op, args, CC, gpr, integer):
        return
    elif ((op in COMPARE_SWAP or op.removesuffix("g") in LOAD_OPERATE) and len(args) == 3
          or op == "ts" and len(args) == 1):
        lift.interlocked(op, args)
    elif op in {"lpq", "stpq"} and len(args) == 2:
        lift.quadword(op, args)
    elif op == "bcr" and len(args) == 2 and args[1] == "%r0":
        mask = integer(args[0])
        if mask in {14, 15}:
            lift.emit("fence")
    elif op == "ipm" and len(args) == 1:
        lift.insert_program_mask(gpr(args[0]))
    elif op in {"tmhh", "tmhl", "tmlh", "tmll"} and len(args) == 2:
        lift.test_mask(op, args)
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
            lift.emit(operation, "", reg if operation == "data_store64" else lift.word(reg), reference=ref)
        else:
            lift.emit(operation, reg, reference=ref)
    elif op in LOAD and len(args) == 2:
        lift.memory(LOAD[op], gpr(args[0]), args[1])
    elif op in STORE and len(args) == 2:
        lift.memory(STORE[op], gpr(args[0]), args[1])
    elif op in STORE_IMMEDIATE and len(args) == 2:
        value = ((integer(args[1]) + 32768) & 65535) - 32768
        lift.memory(STORE_IMMEDIATE[op], value, args[0])
    elif op in {"la", "lay"} and len(args) == 2:
        address, offset = lift.address(args[1])
        if address is None:
            if args[0] == "%r15":
                lift.emit(STACK_ADJUST, "", -offset)
            else:
                lift.emit(FRAME_ANCHOR, gpr(args[0]), offset)
        else:
            lift.emit("add", gpr(args[0]), address, offset)
    elif op in MOV and len(args) == 2:
        operand = lift.source(args[1])
        if MOV[op] != "mov":
            operand = lift.word(operand)
        shift = {"llilh": 16, "llihf": 32, "llihl": 32, "llihh": 48}.get(op, 0)
        lift.emit(MOV[op], gpr(args[0]), operand << shift if shift else operand)
    elif op in LOGICAL_REGISTER and len(args) == 2:
        dest, source = map(gpr, args)
        value = lift.value("and", lift.word(source), (1 << LOGICAL_REGISTER[op]) - 1)
        lift.emit("mov" if op.startswith("llg") else "s390_merge32", dest, value)
    elif op in WORD_MATH and op.endswith("k") and len(args) == 3:
        dest, left, right = map(gpr, args)
        value = lift.arithmetic_value(op, WORD_MATH[op], lift.word(left), lift.word(right), narrow=True)
        lift.emit("s390_merge32", dest, value)
    elif op in WORD_LOAD.keys() | WORD_MATH.keys() | {"lr", "lhi", "lcr", "lcgr"} and len(args) == 2:
        dest = gpr(args[0])
        if op in WORD_LOAD or op in {"a", "ay"}:
            value = f"$s390_word_{lift.line}"
            lift.memory(WORD_LOAD.get(op, "load32s"), value, args[1])
        else:
            value = lift.source(args[1])
            if op != "lcgr":
                value = lift.word(value)
        if op in WORD_MATH:
            cast = "mov32" if op == "alfi" else "mov32s"
            lhs = lift.value(cast, lift.word(dest))
            rhs = lift.value(cast, value)
            value = lift.arithmetic_value(op, WORD_MATH[op], lhs, rhs, narrow=True)
        elif op in {"lcr", "lcgr"}:
            narrow = op == "lcr"
            value = lift.arithmetic_value(op, "sub", 0, lift.value("mov32s", value) if narrow else value, narrow=narrow)
        lift.emit("mov" if op == "lcgr" else "s390_merge32", dest, value)
    elif op[:2] in IMMEDIATE_LOGIC and op[2:] in IMMEDIATE_FIELDS and len(args) == 2:
        operation = IMMEDIATE_LOGIC[op[:2]]
        shift, width = IMMEDIATE_FIELDS[op[2:]]
        dest = gpr(args[0])
        field = ((1 << width) - 1) << shift
        immediate = integer(args[1]) << shift
        bits = (immediate & field) >> shift
        alignment = 0x10000 - bits
        if op == "nill" and not alignment & (alignment - 1):
            fields = {"register_slice": (0, 16)} if dest == LINK_GPR else {}
            lift.emit(S390_NILL, dest, dest, bits, alignment=alignment, extra_outputs=(CC,), **fields)
        elif dest == LINK_GPR:
            if operation != "insert":
                previous = lift.value("read_part", dest, register_slice=(shift, width))
                bits = lift.value(operation, previous, bits)
                lift.emit("select", CC, lift.value("eq", bits, 0), 8, 4)
            lift.emit("write_part", dest, bits, register_slice=(shift, width))
        elif operation == "insert":
            lift.emit("or", dest, lift.value("and", dest, ~field), immediate)
        else:
            lift.emit(operation, dest, dest, immediate | ~field if operation == "and" else immediate)
            lift.emit("select", CC, lift.value("eq", lift.value("and", dest, field), 0), 8, 4)
    elif op in {"risbg", "risbgn", "rnsbg", "rosbg", "rxsbg"} and len(args) == 5:
        lift.rotate_selected(op, args)
    elif (op in WORD_SHIFT and len(args) == 2
          or (op == "rll" or op.endswith("k") and op[:-1] in WORD_SHIFT) and len(args) == 3):
        lift.word_shift(op, args)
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
    elif op in PAIR_DIVIDE and len(args) == 2:
        lift.divide_pair(op, args)
    elif op in PAIR_MULTIPLY and len(args) == (3 if op == "mgrk" else 2):
        lift.multiply_pair(op, args)
    elif op in RECORD_MULTIPLY and len(args) == (3 if op.endswith("kc") else 2):
        lift.multiply_and_record(op, args)
    elif op in MATH and len(args) == (3 if op.endswith("k") else 2):
        lift.arithmetic(op, args)
    elif op in {"ltgr", "ltgfr"} and len(args) == 2:
        source = gpr(args[1])
        lift.emit("mov" if op == "ltgr" else "mov32s", gpr(args[0]), source if op == "ltgr" else lift.word(source))
        lift.emit("mov", CC, lift.comparison("slt", gpr(args[0]), 0))
    elif op in COMPARE and len(args) == 2:
        left = gpr(args[0])
        if op in {"cg", "clg"}:
            right = f"$s390_memory_{lift.line}"
            lift.memory("load64", right, args[1])
        else:
            right = lift.source(args[1])
        condition = COMPARE[op]
        if op in {"cr", "clr", "chi", "cfi", "clfi"}:
            narrow = "mov32s" if condition == "slt" else "mov32"
            left, right = lift.value(narrow, lift.word(left)), lift.value(narrow, lift.word(right))
        lift.emit("mov", CC, lift.comparison(condition, left, right))
    elif ((match := COMPARE_RETURN.fullmatch(op)) and len(args) in {3, 4}
          and re.fullmatch(r"0\(\s*%r14\s*\)", args[-1])):
        base, suffix = match.groups()
        if (suffix and (suffix not in MNEMONIC_MASK or len(args) != 3)) or (not suffix and len(args) != 4):
            raise ValueError("invalid z/Architecture compare-and-return condition")
        mask = MNEMONIC_MASK[suffix] if suffix else integer(args[2])
        if not 0 <= mask <= 15:
            raise ValueError("z/Architecture branch mask outside 0–15")
        if mask:
            if mask != 15:
                kind = "ult" if base.startswith("cl") else "slt"
                left, right = gpr(args[0]), integer(args[1])
                if base in {"cib", "clib"}:
                    cast = "mov32" if kind == "ult" else "mov32s"
                    left, right = lift.value(cast, lift.word(left)), lift.value(cast, right)
                cc = lift.comparison(kind, left, right)
                skip = f"$s390_skip_{lift.line}"
                lift.emit("brz", skip, lift.value("and", cc, mask))
            lift.return_from(contracts[current])
            if mask != 15:
                lift.emit("label", skip)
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
            left, right = lift.value(narrow, lift.word(left)), lift.value(narrow, lift.word(right))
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
                source = lift.source(args[1])
                lift.emit("s390_merge32" if base == "locr" else "mov", dest, lift.word(source) if base == "locr" else source)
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
            low = lift.value("sub32", lift.word(register), 1)
            lift.emit("s390_merge32", register, low)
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
