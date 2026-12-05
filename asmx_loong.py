"""Linux LoongArch64 assembly and the LP64D calling convention."""

import re
from itertools import pairwise

import asmx_loong_tls as tls
from asmx_frame import (CALLEE_SAVED, FRAME_ANCHOR, LINK, LOONG_FRAME_INPUT, FRAME_PRESERVED_LOAD,
                        LOONG_FRAME_RESULT, FRAME_PRESERVED_STORE, RESTORE_REGISTER, SAVE_REGISTER,
                        STACK_ADJUST, STACK_REALIGN, STACK_RESET)
from asmx_ir import LABEL, Instruction
from asmx_loong_atomic import instruction as atomic_instruction
from asmx_loong_float import lift_float, pack, unpack
from asmx_loong_lsx import lift_simd, vector_parts
from asmx_loong_wide import physical_signature
from asmx_reloc import reference
from asmx_types import VECTOR_TYPES, WIDE_VECTOR_TYPES, argument_layout, result_register, vector_register_halves

ABI = "loongarch64"
TRIPLE = "loongarch64-linux-gnu"
GPRS = {
    **{f"a{i}": f"r{i + 4}" for i in range(8)},
    **{f"t{i}": f"r{i + 12}" for i in range(9)},
    **{f"s{i}": f"r{i + 23}" for i in range(9)},
    **{f"r{i}": f"r{i}" for i in (0, *range(4, 21), *range(22, 32))},
    "zero": "r0", "ra": LINK, "r1": LINK, "sp": "sp", "r3": "sp", "fp": "r22",
}
INTEGER = r"[+-]?(?:0x[0-9a-fA-F]+|[0-9]+)"
SYMBOL = r"[A-Za-z_][A-Za-z_0-9]*"
CALL_HIGH = re.compile(rf"pcaddu18i\s+(\$\w+)\s*,\s*%call36\(({SYMBOL})\)")
HIGH_RELOC = re.compile(r"%(pc_hi20|got_pc_hi20)\(([^()]+)\)")
LOW_RELOC = re.compile(r"%(pc_lo12|got_pc_lo12)\(([^()]+)\)")
JIRL = re.compile(rf"jirl\s+(\$\w+)\s*,\s*(\$\w+)\s*,\s*({INTEGER})")
BRANCH = {"beq": "eq", "bne": "ne", "blt": "slt", "bge": "sge", "bltu": "ult", "bgeu": "uge",
          "bgt": "sgt", "ble": "sle", "bgtu": "ugt", "bleu": "ule"}
ZERO_BRANCH = {"beqz": "eq", "bnez": "ne", "bltz": "slt", "bgez": "sge", "bgtz": "sgt", "blez": "sle"}
COMPARE = {"slt": "slt", "slti": "slt", "sltu": "ult", "sltui": "ult"}
MATH = {"add": "add", "sub": "sub", "mul": "mul", "addi": "add",
        "sll": "shl", "slli": "shl", "srl": "lshr", "srli": "lshr", "sra": "ashr", "srai": "ashr"}
BITWISE = {"and": "and", "or": "or", "xor": "xor", "andi": "and", "ori": "or", "xori": "xor",
           "andn": "and", "orn": "or", "nor": "or"}
LOAD = {"ld.b": "load8s", "ld.bu": "load8", "ld.h": "load16s", "ld.hu": "load16",
        "ld.w": "load32s", "ld.wu": "load32", "ld.d": "load64", "ldptr.w": "load32s", "ldptr.d": "load64"}
STORE = {"st.b": "store8", "st.h": "store16", "st.w": "store32", "st.d": "store64",
         "stptr.w": "store32", "stptr.d": "store64"}
INDEXED_MEMORY = {name[:2] + "x" + name[2:]: operation for name, operation in (LOAD | STORE).items()
                  if name.startswith(("ld.", "st."))}
VOLATILE = tuple(f"r{i}" for i in range(4, 21))


def integer(text):
    if not re.fullmatch(INTEGER, text):
        raise ValueError(f"expected LoongArch integer, got {text!r}")
    return int(text, 16 if text.lstrip("+-").lower().startswith("0x") else 10)


def register(token):
    if not token.startswith("$") or token[1:] not in GPRS:
        raise ValueError(f"unsupported LoongArch register {token!r}")
    return GPRS[token[1:]]


def operand(token):
    if token in tls.TP_NAMES:
        return tls.TP_REGISTER
    reg = register(token)
    if reg in {LINK, "sp"}:
        raise ValueError("LoongArch link and stack addresses are opaque")
    return 0 if reg == "r0" else reg


def assembler_source(source):
    # LLVM prints a redundant limit for some loop alignments and warns when reassembling it.
    def alignment(match):
        exponent, limit = map(int, match.groups())
        return f".p2align {exponent}" if exponent <= 31 and limit >= 1 << exponent else match[0]
    return re.sub(r"(?m)^[ \t]*\.p2align[ \t]+(\d+)[ \t]*,[ \t]*,[ \t]*(\d+)(?=[ \t]*(?:#.*)?$)", alignment, source)


def long_calls(code):
    """Bind the two instructions of a CALL36 sequence before resolving calls."""
    live = [(i, line) for i, line in enumerate(code.splitlines(), 1) if line]
    calls = {}
    for (line, text), (following, jump) in pairwise(live):
        high = CALL_HIGH.fullmatch(text)
        if not high:
            continue
        low = JIRL.fullmatch(jump)
        scratch = register(high[1])
        if (not low or scratch in {"r0", "sp"} or register(low[2]) != scratch
                or register(low[1]) not in {"r0", LINK} or integer(low[3])):
            raise ValueError(f"line {line}: CALL36 requires an adjacent matching jirl")
        if scratch != LINK and scratch not in VOLATILE:
            raise ValueError(f"line {line}: unsupported CALL36 scratch register")
        calls[line] = None
        calls[following] = high[2], register(low[1]) == "r0", scratch
    return calls


class Lift:
    def __init__(self, line):
        self.line = line
        self.instructions = []

    def emit(self, op, dest="", *inputs, **fields):
        if dest == tls.TP_REGISTER:
            raise ValueError("writes to the LoongArch thread pointer are unsupported")
        self.instructions.append(Instruction(self.line, op, dest, inputs, **fields))

    def value(self, op, *args, **fields):
        result = f"$loong_{self.line}_{len(self.instructions)}"
        self.emit(op, result, *args, **fields)
        return result

    def memory(self, op, reg, base, offset):
        load = op.startswith("load")
        if op in {"load64", "store64"} and reg == LINK:
            if base not in {"sp", "r22"}:
                raise ValueError("LoongArch link spills require the source stack")
            basis = "r22" if base == "r22" else None
            self.emit(RESTORE_REGISTER if load else SAVE_REGISTER, reg, offset, basis=basis)
        elif op in {"load64", "store64"} and base == "sp" and reg in CALLEE_SAVED[ABI]:
            if load:
                self.emit(FRAME_PRESERVED_LOAD, reg, offset)
            else:
                self.emit(FRAME_PRESERVED_STORE, "", offset, reg)
        elif base == "sp":
            if load:
                self.emit("frame_" + op, reg, offset)
            else:
                self.emit("frame_" + op, "", offset, reg)
        elif reg == LINK:
            raise ValueError("LoongArch link spills require a full-width source stack slot")
        elif load:
            self.emit(op, reg, base, offset)
        else:
            self.emit(op, "", base, offset, reg)

    def address_relocation(self, register_text, relocation):
        if symbol := tls.tls_low_relocation(relocation):
            return reference(symbol, tls.LOONG_PREFIX + "le_address"), operand(register_text)
        match = LOW_RELOC.fullmatch(relocation)
        if not match:
            return None, None
        base = operand(register_text)
        if not base:
            raise ValueError("LoongArch low relocation requires a base register")
        kind = "loong_got" if match[1].startswith("got") else "loong_page"
        return reference(match[2], kind), base

    def call(self, target, contract, tail, pointer=None, scratch=None):
        logical = contract
        contract = physical_signature(logical)
        inputs = [pointer] if pointer is not None else []
        hidden = logical.result in WIDE_VECTOR_TYPES
        raw_types = (("result",) if hidden else ()) + logical.parameters
        for index, loc in enumerate(argument_layout(ABI, contract)):
            if loc.offset is None:
                if scratch and scratch in (loc.name, loc.upper):
                    raise ValueError("CALL36 scratch register overlaps a call argument")
                kind = raw_types[index]
                if kind == "result" or kind in WIDE_VECTOR_TYPES:
                    op = LOONG_FRAME_RESULT if kind == "result" else LOONG_FRAME_INPUT
                    inputs.append(self.value(op, loc.name))
                else:
                    inputs.append(pack(self, loc.name, "f64") if loc.floating and loc.type == "f64" else loc.name)
                if loc.upper:
                    inputs.append(loc.upper)
                elif loc.upper_offset is not None:
                    inputs.append(self.call_stack_arg(loc.upper_offset, 64))
            else:
                inputs.append(self.call_stack_arg(loc.offset, min(loc.width, 64)))
                if loc.width == 128:
                    inputs.append(self.call_stack_arg(loc.offset + 8, 64))
        op = "tailcall" if tail else "call"
        if pointer is not None:
            op += "_indirect"
        result = "" if tail else result_register(ABI, contract, "r4")
        upper = vector_register_halves(ABI, 0)[1] if not tail and contract.result in VECTOR_TYPES else None
        target_result = f"$loong_result_{self.line}" if result == "freg0" else result
        self.emit(op, target_result, *inputs, callee=target, signature=logical if pointer is not None else contract,
                  upper=upper)
        if not tail:
            kept = {result, upper}
            if result == "freg0":
                unpack(self, result, "f64", target_result)
                kept.update(("freg0_lo", "freg0_hi"))
            self.invalidate_call(kept)

    def invalidate_call(self, kept):
        volatile_fprs = (f"freg{i}_{half}" for i in range(24) for half in ("lo", "hi"))
        for reg in (*VOLATILE, *volatile_fprs, *(f"fcc{i}" for i in range(8))):
            if reg not in kept:
                self.emit("undef", reg)
        for i in range(32):
            for part in vector_parts(i, wide=True)[1:]:
                self.emit("undef", part + "_lo")
                self.emit("undef", part + "_hi")

    def call_stack_arg(self, offset, width):
        name = f"$loong_arg_{self.line}_{offset}"
        self.emit(f"frame_load{width}", name, offset)
        return name

    def branch(self, target, predicate=None):
        if not re.fullmatch(LABEL, target):
            raise ValueError("LoongArch branches require a local label")
        if predicate is None:
            self.emit("jmp", target)
        else:
            self.emit("br", target, predicate)


def symbolic(lift, op, args):
    if op in {"la.pcrel", "la.local", "la.global", "la.got"} and len(args) == 2:
        dest = operand(args[0])
        if not dest:
            raise ValueError("LoongArch address construction requires a writable register")
        target = reference(args[1])
        if target.offset and op in {"la.global", "la.got"}:
            raise ValueError("LoongArch GOT address requires a symbol without an addend")
        lift.emit("data_addr", dest, reference=target)
    elif op == "pcalau12i" and len(args) == 2 and (match := HIGH_RELOC.fullmatch(args[1])):
        dest = operand(args[0])
        if not dest:
            raise ValueError("LoongArch relocation requires a writable register")
        kind = "loong_got" if match[1].startswith("got") else "loong_page"
        lift.emit("reloc_high", dest, reference=reference(match[2], kind))
    elif (op in LOAD or op in STORE or op == "addi.d") and len(args) == 3 and (match := LOW_RELOC.fullmatch(args[2])):
        target, address = lift.address_relocation(args[1], args[2])
        value = operand(args[0])
        if target.kind == "loong_got" and op != "ld.d":
            raise ValueError("LoongArch GOT relocation requires a full pointer load")
        if op in STORE:
            lift.emit("data_" + STORE[op], "", value, reference=target, basis=address)
        else:
            if not value:
                raise ValueError("LoongArch relocation requires a writable register")
            operation = "data_addr" if op == "addi.d" else "data_" + LOAD[op]
            lift.emit(operation, value, reference=target, basis=address)
    else:
        return False
    return True


def instruction(line, op, args, contracts, name, indirect, calls):
    if line in calls and calls[line] is None:
        return []
    lift = Lift(line)
    if line in calls:
        target, tail, scratch = calls[line]
        if target == tls.RESOLVER and not tail:
            if scratch == "r4":
                raise ValueError("LoongArch TLS resolver CALL36 would overwrite a0")
            tls.resolve_call(lift, lift.invalidate_call)
        elif target not in contracts:
            raise ValueError(f"LoongArch call requires a signature for {target}")
        else:
            lift.call(target, contracts[target], tail, scratch=scratch)
    elif (atomic_instruction(lift, op, args, operand, integer)
          or tls.instruction(lift, op, args, register, operand, LOAD, STORE, lift.invalidate_call)):
        pass
    elif (op == "jirl" and len(args) == 3 and line not in indirect and args[2] == "0"
          and register(args[0]) == register(args[1]) == LINK):
        tls.resolve_call(lift, lift.invalidate_call, indirect=LINK)
    elif op == "ldx.d" and len(args) == 3 and register(args[0]) == LINK:
        base = lift.value("add", register(args[1]), register(args[2]))
        lift.emit(tls.RESOLVER_LOAD, LINK, base, 0)
    elif (op == "ret" and not args) or (op in {"jr", "jirl"} and return_jump(op, args)):
        contract = physical_signature(contracts[name])
        result = result_register(ABI, contract, "r4")
        if result == "freg0":
            result = pack(lift, result, "f64")
        values = vector_register_halves(ABI, 0) if contract.result in VECTOR_TYPES else (result,) if result else ()
        lift.emit("ret", "", *values)
    elif op in {"jr", "jirl"}:
        if op == "jr" and len(args) == 1:
            target, tail = operand(args[0]), True
        elif op == "jirl" and len(args) == 3 and not integer(args[2]) and register(args[0]) in {"r0", LINK}:
            target, tail = operand(args[1]), register(args[0]) == "r0"
        else:
            raise ValueError("unsupported LoongArch indirect transfer")
        if not target:
            raise ValueError("LoongArch indirect transfer requires a pointer register")
        contract = indirect.pop(line, None)
        if contract is None:
            raise ValueError(f"LoongArch indirect transfer requires --indirect {line}=COUNT")
        lift.call(None, contract, tail, target)
    elif op in {"b", "bl"} and len(args) == 1:
        target = args[0].removesuffix("@PLT")
        if op == "bl" or (target in contracts and target != name):
            if target not in contracts:
                raise ValueError(f"LoongArch call requires a signature for {target}")
            lift.call(target, contracts[target], op == "b")
        else:
            lift.branch(target)
    elif op in BRANCH and len(args) == 3:
        lift.branch(args[-1], lift.value(BRANCH[op], operand(args[0]), operand(args[1])))
    elif op in ZERO_BRANCH and len(args) == 2:
        lift.branch(args[-1], lift.value(ZERO_BRANCH[op], operand(args[0]), 0))
    elif (lift_float(lift, op, args, register, operand, integer) or lift_simd(lift, op, args, register, operand, integer)
          or symbolic(lift, op, args)):
        pass
    elif (op in {"move", "addi.d", "or"} and len(args) == (2 if op == "move" else 3)
          and not tls.TP_NAMES.intersection(args) and stack_move(lift, op, args)):
        pass
    elif (op == "bstrins.d" and len(args) == 4 and register(args[0]) == "sp" and register(args[1]) == "r0"
          and (integer(args[2]), integer(args[3])) == (4, 0)):
        lift.emit(STACK_REALIGN)
    elif op in LOAD | STORE and len(args) == 3:
        reg = register(args[0])
        base = "sp" if register(args[1]) == "sp" else operand(args[1])
        operation = (LOAD | STORE)[op]
        if reg == "sp" or reg == "r0" and op in LOAD:
            raise ValueError("unsupported LoongArch memory destination")
        lift.memory(operation, 0 if reg == "r0" else reg, base, integer(args[2]))
    elif op in INDEXED_MEMORY and len(args) == 3:
        reg = register(args[0])
        operation = INDEXED_MEMORY[op]
        if reg in {"sp", LINK} or reg == "r0" and operation.startswith("load"):
            raise ValueError("unsupported LoongArch indexed memory register")
        base = lift.value("add", operand(args[1]), operand(args[2]))
        lift.memory(operation, 0 if reg == "r0" else reg, base, 0)
    elif op == "nop" and not args:
        pass
    else:
        arithmetic(lift, op, args)
    return lift.instructions


def entry_registers(line, locations):
    lift = Lift(line)
    for loc in locations:
        if loc.floating and loc.type == "f64":
            unpack(lift, loc.name, "f64", loc.name)
    return lift.instructions


def return_jump(op, args):
    if op == "jr" and len(args) == 1:
        return register(args[0]) == LINK
    return (op == "jirl" and len(args) == 3 and register(args[0]) == "r0"
            and register(args[1]) == LINK and not integer(args[2]))


def stack_move(lift, op, args):
    dest, src = register(args[0]), register(args[1])
    if op == "or" and register(args[2]) != "r0":
        return False
    offset = integer(args[2]) if op == "addi.d" else 0
    if dest == "sp" and src == "sp":
        lift.emit(STACK_ADJUST, "", -offset)
    elif src == "sp" and dest not in {"r0", LINK}:
        lift.emit(FRAME_ANCHOR, dest, offset)
    elif dest == "sp" and src == "r22":
        lift.emit(STACK_RESET, "", offset, basis="r22")
    else:
        return False
    return True


def arithmetic(lift, op, args):
    base, _, width = op.partition(".")
    if not args:
        raise ValueError(f"unsupported LoongArch instruction {op}")
    dest = operand(args[0])
    if dest == 0:
        dest = "$loong_discarded"
    if base in MATH and width in {"w", "d"} and len(args) == 3:
        right = integer(args[2]) if base.endswith("i") else operand(args[2])
        operation = MATH[base] + ("32s" if width == "w" else "")
        lift.emit(operation, dest, operand(args[1]), right)
    elif base in {"div", "mod"} and width in {"w", "wu", "d", "du"} and len(args) == 3:
        bits = 32 if width.startswith("w") else 64
        prefix = "u" if width.endswith("u") else "s"
        action = "div" if base == "div" else "rem"
        lift.emit(f"loong_{prefix}{action}{bits}", dest, *map(operand, args[1:]))
    elif op in {"mulh.d", "mulh.du"} and len(args) == 3:
        instruction = "mul_hi_unsigned" if op.endswith("u") else "mul_hi_signed"
        lift.emit(instruction, dest, *map(operand, args[1:]))
    elif op in {"mulh.w", "mulh.wu", "mulw.d.w", "mulw.d.wu"} and len(args) == 3:
        extension = "mov32" if op.endswith("u") else "mov32s"
        left, right = (lift.value(extension, operand(token)) for token in args[1:])
        if base == "mulh":
            product = lift.value("mul", left, right)
            lift.emit("mov32s", dest, lift.value("lshr", product, 32))
        else:
            lift.emit("mul", dest, left, right)
    elif op in BITWISE | COMPARE and len(args) == 3:
        left = operand(args[1])
        right = integer(args[2]) if op.endswith("i") else operand(args[2])
        if op in {"andn", "orn"}:
            right = lift.value("xor", right, -1)
        if op == "nor":
            lift.emit("xor", dest, lift.value("or", left, right), -1)
        else:
            lift.emit((BITWISE | COMPARE)[op], dest, left, right)
    elif op in {"maskeqz", "masknez"} and len(args) == 3:
        condition = lift.value("ne" if op == "maskeqz" else "eq", operand(args[2]), 0)
        lift.emit("select", dest, condition, operand(args[1]), 0)
    elif op in {"move", "not", "neg.d", "neg.w", "sext.w"} and len(args) == 2:
        src = operand(args[1])
        if op == "not":
            lift.emit("xor", dest, src, -1)
        elif op.startswith("neg"):
            lift.emit("sub32s" if op == "neg.w" else "sub", dest, 0, src)
        else:
            lift.emit("mov32s" if op == "sext.w" else "mov", dest, src)
    elif op in {"li.d", "li.w", "lu12i.w", "lu32i.d"} and len(args) == 2:
        value = integer(args[1])
        if op == "lu32i.d":
            low = 0 if dest == "$loong_discarded" else lift.value("mov32", dest)
            lift.emit("or", dest, low, value << 32)
        else:
            lift.emit("mov" if op == "li.d" else "mov32s", dest, value << 12 if op == "lu12i.w" else value)
    elif op == "lu52i.d" and len(args) == 3:
        lift.emit("or", dest, lift.value("and", operand(args[1]), (1 << 52) - 1), integer(args[2]) << 52)
    elif op in {"alsl.d", "alsl.w", "alsl.wu"} and len(args) == 4:
        narrow = "" if width == "d" else "32" if width == "wu" else "32s"
        lift.emit("add" + narrow, dest, lift.value("shl", operand(args[1]), integer(args[3])), operand(args[2]))
    elif op in {"bytepick.d", "bytepick.w"} and len(args) == 4:
        narrow = op.endswith(".w")
        width = 32 if narrow else 64
        shift = 8 * integer(args[3])
        if not 0 <= shift < width:
            raise ValueError("LoongArch bytepick index outside the operand width")
        right = operand(args[2])
        if shift:
            left = operand(args[1])
            left = lift.value("lshr32" if narrow else "lshr", left, width - shift)
            right = lift.value("shl", right, shift)
            lift.emit("or32s" if narrow else "or", dest, left, right)
        else:
            lift.emit("mov32s" if narrow else "mov", dest, right)
    elif op in {"bstrins.d", "bstrins.w", "bstrpick.d", "bstrpick.w"} and len(args) == 4:
        high, low = map(integer, args[2:])
        if not 0 <= low <= high < (64 if width == "d" else 32):
            raise ValueError("invalid LoongArch bit range")
        mask = (1 << (high - low + 1)) - 1
        value = operand(args[1])
        if base == "bstrins":
            selected = lift.value("shl", lift.value("and", value, mask), low)
            preserved = lift.value("and", 0 if dest == "$loong_discarded" else dest, ~(mask << low))
            result = lift.value("or", preserved, selected)
        else:
            result = lift.value("and", lift.value("lshr", value, low), mask)
        lift.emit("mov" if width == "d" else "mov32s", dest, result)
    elif op in {"ext.w.b", "ext.w.h"} and len(args) == 2:
        shift = 56 if op.endswith("b") else 48
        lift.emit("ashr", dest, lift.value("shl", operand(args[1]), shift), shift)
    else:
        raise ValueError(f"unsupported LoongArch instruction {op}")
