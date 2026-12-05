"""Lift SPARC scalar code with register windows and architectural delay slots."""

import re

import asmx_sparc_float as fp
import asmx_sparc_imm as imm
import asmx_sparc_jump as jump
import asmx_sparc_reloc as reloc
import asmx_sparc_stack as stack
import asmx_sparc_tls as tls
from asmx_data import Elf, SYMBOL_NAME, clean_line
from asmx_frame import FRAME_ANCHOR, STACK_ADJUST
from asmx_ir import Function, Instruction, pack_word_pair, register_effects
from asmx_tls import TLS_BOUNDARY
from asmx_types import (ARGUMENT_REGISTERS, SPARC32_STACK_ARGUMENTS, SPARC32_WINDOW_BYTES,
                        SPARC_STACK_ARGUMENTS, SPARC_WINDOW_BYTES, Signature, argument_layout)


SPARC = "sparcv9"
TRIPLE = "sparcv9-linux-gnu"
OUT = ARGUMENT_REGISTERS[SPARC]
GLOBALS = ("g1", "g2", "g3", "g4", "g5")
VOLATILE = {"%" + name: name for name in (*OUT, *GLOBALS)}
INTEGER = r"[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)"
REG = r"%(?:[goli][0-7]|sp|fp)"
RELOCATION = rf"%(?:lo|l44)\({SYMBOL_NAME}(?:\s*[+-]\s*{INTEGER})?\)"
MEMORY = re.compile(rf"\[\s*({REG})(?:\s*([+-])\s*({REG}|{INTEGER}|{RELOCATION}))?\s*\]")
INDIRECT_TARGET = re.compile(rf"({REG})(?:([+-])({REG}|{INTEGER}))?")
MEMORY_OPS = {
    "ldub": "load8", "ldsb": "load8s", "lduh": "load16", "ldsh": "load16s",
    "ld": "load32", "lduw": "load32", "ldsw": "load32s", "ldx": "load64",
    "stb": "store8", "sth": "store16", "st": "store32", "stw": "store32", "stx": "store64",
}
ALT_MEMORY = {op + "a": kind for op, kind in MEMORY_OPS.items()}
ALU = {"add": "add", "sub": "sub", "mulx": "mul", "and": "and", "or": "or", "xor": "xor",
       "sll": "shl32", "srl": "lshr32", "sra": "ashr32s", "sllx": "shl", "srlx": "lshr", "srax": "ashr"}
REG_CONDITIONS = {"z": "eq", "nz": "ne", "lez": "sle", "lz": "slt", "gez": "sge", "gz": "sgt"}
CONDITIONS = {"e": "z", "z": "z", "ne": "!z", "nz": "!z", "neg": "n", "pos": "!n", "vs": "v", "vc": "!v",
              "cs": "c", "lu": "c", "cc": "!c", "geu": "!c", "leu": "cz", "gu": "!cz",
              "l": "nv", "ge": "!nv", "le": "nvz", "g": "!nvz"}
BRANCHES = {"b", "ba", "bn"} | {"b" + cc for cc in CONDITIONS} | {"br" + cc for cc in REG_CONDITIONS}
BRANCHES |= {"fb" + cc for cc in fp.FCC_MATCHES}
CONTROL = BRANCHES | {"call", "ret", "retl", "jmp", "jmpl", "return"}
Y = "$sparc_y"
FLAGS = tuple(f"{cc}_{flag}" for cc in ("icc", "xcc") for flag in "nzvc")
BARRIER_BITS = {"#LoadLoad": 1, "#StoreLoad": 2, "#LoadStore": 4, "#StoreStore": 8}
ATOMIC = {"cas": ("cas", 4), "casl": ("cas", 4), "casa": ("cas", 4),
          "casx": ("cas", 8), "casxl": ("cas", 8), "casxa": ("cas", 8),
          "swap": ("xchg", 4), "swapa": ("xchg", 4), "ldstub": ("xchg", 1), "ldstuba": ("xchg", 1)}
ALT_ATOMIC = {"casa", "casxa", "swapa", "ldstuba"}
PRIMARY_ASI = {"#ASI_P": 0x80, "#ASI_P_L": 0x88}
MEMORY_WITH_ASI = re.compile(r"(\[[^\]]+\])\s*(.*)")
STACK_POINTERS = stack.STACK_POINTERS
FRAME_POINTERS = {"%fp", "%i6"}
METADATA = re.compile(
    rf'\.(?:text|section\s+"?\.text"?|proc\s+\d+|file\s+.+|ident\s+"[^"]*"|p2align\s+\d+|align\s+\d+|'
    rf'(?:globl|global|weak|hidden|local)\s+{SYMBOL_NAME}|type\s+{SYMBOL_NAME}\s*,\s*[@%#]function|'
    rf'size\s+{SYMBOL_NAME}\s*,\s*(?:\.|{SYMBOL_NAME})\s*-\s*{SYMBOL_NAME}|'
    rf'cfi_(?:startproc|endproc|window_save)|cfi_(?:def_cfa_register|register)\s+[%A-Za-z0-9_, ]+|'
    rf'register\s+(?:%g[23]\s*,\s*#scratch|%g7\s*,\s*#ignore)|addrsig(?:_sym\s+{SYMBOL_NAME})?|section\s+"?\.note\.GNU-stack"?\s*,\s*""\s*,\s*[@%]progbits)'
)


def number(text):
    if not re.fullmatch(INTEGER, text):
        raise ValueError(f"expected SPARC integer, got {text!r}")
    return int(text, 16 if text.lstrip("+-").lower().startswith("0x") else 10)


def primary_address_space(token):
    asi = PRIMARY_ASI.get(token)
    if asi is None and re.fullmatch(INTEGER, token):
        asi = number(token)
    if asi not in PRIMARY_ASI.values():
        raise ValueError("SPARC access requires a primary user address space")
    return asi == 0x88


def signed_field(value, width):
    sign = 1 << (width - 1)
    return (value & (sign - 1)) - (value & sign)


def signature_check(signature):
    scalar = {"u64", "u32", "ptr"} | fp.FP_TYPES
    if signature.result not in scalar | {"void"} or any(kind not in scalar for kind in signature.parameters):
        raise ValueError("SPARC supports scalar signatures")


class Lift:
    def __init__(self, abi, signature, framed, pic, wide_symbols, dynamic=False):
        self.abi = abi
        self.word = abi == "sparc"
        self.bias = 0 if self.word else stack.BIAS
        self.stack_args = SPARC32_STACK_ARGUMENTS if self.word else SPARC_STACK_ARGUMENTS
        self.signature = signature
        self.framed = framed
        self.pic = pic
        self.wide_symbols = wide_symbols
        self.dynamic = dynamic
        self.runtime_window = False
        self.opening_window = False
        self.label = None
        self.line = 0
        self.code = []

    def emit(self, op, dest="", *operands, **fields):
        self.code.append(Instruction(self.line, op, dest, operands, **fields))

    def temp(self):
        return f"$sparc_{len(self.code)}"

    def value(self, op, *ops, **fields):
        name = self.temp()
        self.emit(op, name, *ops, **fields)
        return name

    def reg(self, text):
        if text == "%g0":
            return 0
        if text == "%g7":
            return tls.TP_REGISTER
        if text == "%o7" and self.framed and self.pic:
            return reloc.PC_REGISTER
        if text in VOLATILE:
            return VOLATILE[text]
        if self.framed and re.fullmatch(r"%(?:i[0-5]|l[0-7])", text):
            return text[1:]
        raise ValueError(f"unsupported SPARC register {text}")

    def operand(self, source, width=13):
        return self.reg(source) if source.startswith("%") else signed_field(number(source), width)

    def write(self, op, dest, *args):
        if dest:
            self.emit(op, dest, *args)

    def memory(self, op, args, value=None):
        load = op.startswith("load")
        address, reg = args if load else args[::-1]
        target = self.reg(reg) if value is None else value
        if not (match := MEMORY.fullmatch(address)):
            raise ValueError("unsupported SPARC memory address")
        reg, sign, offset = match.groups()
        offset = offset or "0"
        if reg in STACK_POINTERS | FRAME_POINTERS:
            frame_pointer = reg in FRAME_POINTERS
            if frame_pointer and not self.framed:
                raise ValueError("leaf SPARC function cannot address the caller's frame pointer")
            if offset.startswith("%"):
                if sign != "+":
                    raise ValueError("SPARC indexed stack address requires addition")
                disp = self.reg(offset)
                if isinstance(disp, int):
                    disp -= self.bias
            else:
                encoded = -number(offset) if sign == "-" else number(offset)
                disp = signed_field(encoded, 13) - self.bias
            alignment = int(re.search(r"\d+", op)[0]) // 8
            fields = {"basis": "fp" if frame_pointer else None, "alignment": alignment}
            if load:
                self.emit("frame_" + op, target or "$sparc_discard", disp, **fields)
            else:
                self.emit("frame_" + op, "", disp, target, **fields)
            return
        base = self.reg(reg)
        if ref := reloc.address(offset):
            if sign != "+" or not base or self.pic:
                raise ValueError("SPARC absolute memory relocation requires its matching static base")
            if load:
                self.emit("data_" + op, target or "$sparc_discard", reference=ref, basis=base)
            else:
                self.emit("data_" + op, "", target, reference=ref, basis=base)
            return
        if offset.startswith("%"):
            disp = self.reg(offset)
            if sign == "-":
                disp = self.value("sub", 0, disp)
        else:
            encoded = -number(offset) if sign == "-" else number(offset)
            disp = signed_field(encoded, 13)
        if load:
            self.emit(op, target or "$sparc_discard", base, disp)
        else:
            self.emit(op, "", base, disp, target)

    def condition(self, suffix, cc):
        if cc.startswith("%fcc"):
            return fp.predicate(self, suffix, cc)
        if cc not in {"%icc", "%xcc"} or suffix not in CONDITIONS:
            raise ValueError("invalid SPARC integer condition or condition-code register")
        expression = CONDITIONS[suffix]
        flags = [f"{cc[1:]}_{bit}" for bit in expression.lstrip("!")]
        combined = flags[0]
        if expression.lstrip("!").startswith("nv"):
            combined = self.value("xor", *flags[:2])
            flags = [combined, *flags[2:]]
        if len(flags) == 2:
            combined = self.value("or", *flags)
        return self.value("eq", combined, 0) if expression.startswith("!") else combined

    def set_flags(self, op, left, right, value, carry_in=None, overflow32=0, extended=True):
        for cc, word in (("icc", True), ("xcc", False)):
            if self.word and not word:
                break
            if not word and not extended:
                for flag in "nzvc":
                    self.emit("undef", f"xcc_{flag}")
                break
            result = self.value("mov32s", value) if word else value
            negative = self.value("slt", result, 0)
            carry, overflow = 0, overflow32 if word else 0
            if op in {"add", "sub"}:
                a, b = (self.value("mov32s", n) if word else n for n in (left, right))
                partial = result
                if carry_in is not None:
                    partial = self.value(op + ("32s" if word else ""), a, b)
                carry = self.value("ult", partial, a) if op == "add" else self.value("ult", a, b)
                if carry_in is not None:
                    extra = (self.value("ult", result, partial) if op == "add"
                             else self.value("ult", partial, carry_in))
                    carry = self.value("or", carry, extra)
                change = self.value("xor", a, result)
                signs = self.value("xor", b, result if op == "add" else a)
                overflow = self.value("slt", self.value("and", change, signs), 0)
            for flag, bit in zip("nzvc", (negative, self.value("eq", result, 0), overflow, carry), strict=True):
                self.emit("mov", f"{cc}_{flag}", bit)

    def multiply_step(self, dest, left, right):
        sign = self.value("shl", self.value("xor", "icc_n", "icc_v"), 31)
        shifted = self.value("or", self.value("lshr32", left, 1), sign)
        addend = self.value("select", self.value("and", Y, 1), right, 0)
        result = self.value("add32", shifted, addend)
        new_bit = self.value("shl", self.value("and", left, 1), 31)
        self.emit("or", Y, self.value("lshr", Y, 1), new_bit)
        self.set_flags("add", shifted, addend, result, extended=False)
        self.write("mov", dest, result)

    def divide_word(self, signed, flags, dest, left, right):
        dividend = self.value("or", self.value("shl", Y, 32), self.value("mov32", left))
        divisor = self.value("mov32s" if signed else "mov32", right)
        self.emit("trap_if", "", self.value("eq", divisor, 0))
        quotient = self.value("sdiv_total64" if signed else "udiv_total64", dividend, divisor)
        if signed:
            # LLVM's total division wraps INT64_MIN / -1. SPARC saturates it.
            wrapped = self.value("and", self.value("eq", dividend, -(1 << 63)), self.value("eq", divisor, -1))
            high = self.value("or", self.value("sgt", quotient, (1 << 31) - 1), wrapped)
            low = self.value("slt", quotient, -(1 << 31))
            limited = self.value("select", low, -(1 << 31), quotient)
            result = self.value("select", high, (1 << 31) - 1, limited)
            overflow = self.value("or", high, low) if flags else 0
        else:
            overflow = self.value("ugt", quotient, (1 << 32) - 1)
            result = self.value("select", overflow, (1 << 32) - 1, quotient)
        if flags:
            self.set_flags("logic", 0, 0, result, overflow32=overflow)
        self.write("mov32" if self.word else "mov", dest, result)
        self.emit("undef", Y)

    def integer_extension(self, op, args):
        if len(args) == 2:
            if op in {"rd", "mov"} and args[0] == "%y":
                self.write("mov", self.reg(args[1]), Y)
                return True
            if op == "mov" and args[1] == "%y":
                self.emit("mov32", Y, self.operand(args[0]))
                return True
        if len(args) != 3:
            return False
        if op == "wr" and args[2] == "%y":
            self.emit("xor32", Y, *map(self.operand, args[:2]))
            return True
        operation = op.removesuffix("cc")
        flags = op != operation
        carry_ops = {"addc": "add", "addx": "add", "subc": "sub", "subx": "sub"}
        if operation not in {*carry_ops, "umul", "smul", "udiv", "sdiv", "muls", "umulxhi"}:
            return False
        if (operation == "muls" and not flags) or (operation == "umulxhi" and (flags or self.word)):
            return False
        left, right = map(self.operand, args[:2])
        dest = self.reg(args[2])
        if operator := carry_ops.get(operation):
            carry = self.value("mov", "icc_c")
            result = self.value(operator, self.value(operator, left, right), carry)
            if flags:
                self.set_flags(operator, left, right, result, carry_in=carry)
            self.write("mov32" if self.word else "mov", dest, result)
        elif operation in {"udiv", "sdiv"}:
            self.divide_word(operation == "sdiv", flags, dest, left, right)
        elif operation == "muls":
            self.multiply_step(dest, left, right)
        elif operation == "umulxhi":
            self.write("mul_hi_unsigned", dest, left, right)
        else:
            extend = "mov32s" if operation == "smul" else "mov32"
            product = self.value("mul", self.value(extend, left), self.value(extend, right))
            self.emit("lshr", Y, product, 32)
            if flags:
                self.set_flags("logic", 0, 0, product)
            self.write("mov32" if self.word else "mov", dest, product)
        return True

    def atomic(self, op, args):
        action, width = ATOMIC[op]
        address = MEMORY_WITH_ASI.fullmatch(args[0]) if len(args) == (3 if action == "cas" else 2) else None
        if not address or not (memory := MEMORY.fullmatch(address[1])):
            raise ValueError("invalid SPARC atomic address or operands")
        if op in ALT_ATOMIC:
            reverse = primary_address_space(address[2])
        else:
            if address[2]:
                raise ValueError("unexpected SPARC atomic address space")
            reverse = op in {"casl", "casxl"}
        reg, sign, offset = memory.groups()
        if action == "cas" and offset is not None:
            raise ValueError("SPARC compare-and-swap requires a single address register")
        if sign == "-" and offset.startswith("%"):
            raise ValueError("SPARC atomic register offset requires addition")
        dest = self.reg(args[-1])
        values = (self.reg(args[1]), dest) if action == "cas" else (255 if width == 1 else dest,)
        # TSO orders the read/modify/write against both neighboring loads and stores.
        fields = {"alignment": width, "ordering": "seq_cst", "atomic_reverse_endian": reverse}
        if reg in STACK_POINTERS | FRAME_POINTERS:
            if reg in FRAME_POINTERS and not self.framed:
                raise ValueError("leaf SPARC function cannot address the caller's frame pointer")
            disp = self.operand(offset or "0")
            base = signed_field(-disp if sign == "-" else disp, 13) - self.bias if isinstance(disp, int) else disp
            fields.update(atomic_stack=True, basis="fp" if reg in FRAME_POINTERS else None)
        else:
            base = self.reg(reg)
            if offset is not None:
                if ref := reloc.address(offset):
                    if sign != "+" or not base or self.pic:
                        raise ValueError("SPARC absolute atomic relocation requires its matching static base")
                    base = self.value("data_addr", reference=ref, basis=base)
                else:
                    disp = self.operand(offset)
                    base = self.value("add", base, -disp if sign == "-" else disp)
        self.emit("atomic_rmw_" + action, dest or self.temp(), base, *values, **fields)

    def alternate_memory(self, op, args):
        load = op.startswith("load")
        addr, reg = args if load else args[::-1]
        if not (address := MEMORY_WITH_ASI.fullmatch(addr)):
            raise ValueError("invalid SPARC alternate memory address")
        reverse = primary_address_space(address[2])
        operands = (address[1], reg) if load else (reg, address[1])
        width = int(re.search(r"\d+", op)[0])
        if not reverse or width == 8:
            self.memory(op, operands)
        elif load:
            value = self.temp()
            self.memory(op.removesuffix("s"), operands, value)
            value = self.value("byte_swap", value, alignment=width // 8)
            if op.endswith("s"):
                value = self.value("ashr", self.value("shl", value, 64 - width), 64 - width)
            self.write("mov", self.reg(reg), value)
        else:
            value = self.value("byte_swap", self.reg(reg), alignment=width // 8)
            self.memory(op, operands, value)

    def barrier(self, mask):
        if re.fullmatch(INTEGER, mask):
            bits = number(mask)
        else:
            bits = 0
            for token in mask.split("|"):
                if token.strip() not in BARRIER_BITS:
                    raise ValueError("unsupported SPARC memory barrier mask")
                bits |= BARRIER_BITS[token.strip()]
        if not 0 <= bits <= 15:
            raise ValueError("unsupported SPARC memory barrier mask")
        if bits:
            if bits & 2 or (bits & 1 and bits & 8):
                order = "seq_cst"
            else:
                order = "release" if bits & 8 else "acquire"
            self.emit("fence", ordering=order)

    def ordinary(self, op, args):
        if op == stack.DIRECT_ALLOCATE:
            self.emit(op, stack.DYNAMIC_SP, self.reg(args[0]), alignment=16)
            return
        if op == stack.ALLOCATE:
            amount, target, bias, align = args
            # A fixed over-aligned object may exceed the 13-bit immediate field.
            size = self.reg(amount) if amount.startswith("%") else number(amount)
            self.emit(stack.ALLOCATE, self.reg(target), size, number(bias), alignment=number(align))
            return
        if self.dynamic and op == "mov" and len(args) == 2:
            if args[0] in STACK_POINTERS and args[1] not in STACK_POINTERS:
                if dest := self.reg(args[1]):
                    self.emit(stack.SAVE, dest)
                return
            if args[1] in STACK_POINTERS and args[0] not in STACK_POINTERS:
                self.emit(stack.RESTORE, "", self.reg(args[0]))
                return
        if op == "asmx_jump_kill":
            self.emit("undef", self.reg(args[0]))
            return
        if op == "asmx_jump_scale":
            index, shift, dest, snapshot = args
            self.ordinary("sll" if self.word else "sllx", [index, shift, dest])
            self.emit("lshr", snapshot, self.reg(dest), int(shift))
            return
        if tls.instruction(self, op, args, MEMORY) or reloc.instruction(self, op, args):
            return
        if op == "nop" and not args:
            return
        if (op in {"add", "sub"} and len(args) == 3 and args[0] in {"%sp", "%o6"}
                and args[2] in {"%sp", "%o6"}):
            if self.framed and not self.dynamic:
                raise ValueError("SPARC stack adjustment inside a fixed saved window is unsupported")
            if args[1].startswith("%"):
                self.emit(imm.ADJUST, "", self.reg(args[1]), -1 if op == "add" else 1)
            else:
                delta = signed_field(number(args[1]), 13)
                self.emit(STACK_ADJUST, "", -delta if op == "add" else delta)
            return
        if op in {"add", "sub"} and len(args) == 3:
            first, second, target = args
            if op == "add" and second in STACK_POINTERS | FRAME_POINTERS:
                first, second = second, first
            if first in STACK_POINTERS | FRAME_POINTERS:
                frame_pointer = first in FRAME_POINTERS
                if frame_pointer and not self.framed:
                    raise ValueError("leaf SPARC function cannot address the caller's frame pointer")
                offset = self.operand(second)
                multiplier = 1 if op == "add" else -1
                if dest := self.reg(target):
                    basis = "fp" if frame_pointer else None
                    if isinstance(offset, str):
                        self.emit(imm.OFFSET, dest, offset, multiplier, basis=basis)
                    else:
                        self.emit(FRAME_ANCHOR, dest, multiplier * offset - self.bias, basis=basis)
                return
        if fp.instruction(self, op, args, REG_CONDITIONS):
            return
        if op in ATOMIC:
            self.atomic(op, args)
            return
        if op == "membar" and len(args) == 1:
            self.barrier(args[0])
            return
        if op == "stbar" and not args:
            self.emit("fence", ordering="release")
            return
        if op == "sethi" and len(args) == 2:
            self.write("mov", self.reg(args[1]), (number(args[0]) & 0x3fffff) << 10)
            return
        if self.word and op in {"ldd", "std"} and len(args) == 2:
            register = args[1] if op == "ldd" else args[0]
            if not re.fullmatch(r"%[goli][0246]", register):
                raise ValueError("SPARC doubleword access requires an even register pair")
            upper = self.reg(register)
            lower = self.reg(register[:-1] + str(int(register[-1]) + 1))
            if op == "ldd":
                value = self.temp()
                self.memory("load64", args, value)
                self.write("lshr", upper, value, 32)
                self.write("mov32", lower, value)
            else:
                self.memory("store64", args, self.pair_value(upper, lower))
            return
        if op in MEMORY_OPS and len(args) == 2:
            self.memory(MEMORY_OPS[op], args)
            return
        if op in ALT_MEMORY and len(args) == 2:
            self.alternate_memory(ALT_MEMORY[op], args)
            return
        if self.integer_extension(op, args):
            return
        if op in {"mov", "clr", "not", "neg"} and len(args) in ({1} if op == "clr" else {1, 2}):
            dest = self.reg(args[-1])
            value = self.operand(args[0]) if op != "clr" else 0
            action, inputs = {"mov": ("mov", (value,)), "clr": ("mov", (0,)),
                              "not": ("xor", (value, -1)), "neg": ("sub", (0, value))}[op]
            self.write(action, dest, *inputs)
            return
        if op.startswith("mov") and len(args) == 3:
            suffix = op[3:]
            dest = self.reg(args[2])
            if suffix in CONDITIONS or suffix in fp.FCC_MATCHES:
                pred = self.condition(suffix, args[0])
                width = 11
            elif suffix.startswith("r") and suffix[1:] in REG_CONDITIONS:
                pred = self.value(REG_CONDITIONS[suffix[1:]], self.reg(args[0]), 0)
                width = 10
            else:
                raise ValueError(f"unsupported SPARC conditional move {op}")
            self.write("select", dest, pred, self.operand(args[1], width), dest)
            return
        if op in {"udivx", "sdivx"} and len(args) == 3:
            left, right = map(self.operand, args[:2])
            self.emit("trap_if", "", self.value("eq", right, 0))
            self.write(op[:-1] + "_total64", self.reg(args[2]), left, right)
            return
        flags = op.endswith("cc") or op in {"cmp", "tst"}
        operation = {"cmp": "sub", "tst": "or"}.get(op, op.removesuffix("cc"))
        if op == "cmp" and len(args) == 2:
            args = [*args, "%g0"]
        elif op == "tst" and len(args) == 1:
            args = [args[0], "%g0", "%g0"]
        complemented = operation in {"andn", "orn", "xnor"}
        if complemented:
            operation = {"andn": "and", "orn": "or", "xnor": "xor"}[operation]
        if operation not in ALU or len(args) != 3 or flags and operation not in {"add", "sub", "and", "or", "xor"}:
            raise ValueError(f"unsupported SPARC instruction {op}")
        dest = self.reg(args[2])
        left, right = map(self.operand, args[:2])
        operator = ALU[operation]
        if complemented:
            right = self.value("xor", right, -1)
        arithmetic = operator
        if self.word and operator in {"add", "sub"} and not self.opening_window:
            arithmetic = "i386_" + operator
            left, right = (n & 0xffffffff if isinstance(n, int) else n for n in (left, right))
        if flags:
            result = self.value(arithmetic, left, right)
            self.set_flags(operator, left, right, result)
            self.write("mov", dest, result)
        else:
            self.write(arithmetic, dest, left, right)

    def branch(self, op, args, slot, annul, labels):
        if not args or args[-1] not in labels:
            raise ValueError("SPARC branch requires a local instruction label")
        floating = op.startswith("fb")
        if op in {"ba", "b", "bn", "fba", "fbn"}:
            allowed = {"%" + cc for cc in fp.FCC} if floating else {"%icc", "%xcc"}
            if len(args) not in {1, 2} or len(args) == 2 and args[0] not in allowed:
                raise ValueError("invalid operands for unconditional SPARC branch")
            if not annul:
                self.ordinary(*slot)
            if op not in {"bn", "fbn"}:
                self.emit("jmp", args[-1])
            return
        if len(args) == 1:
            args = ["%fcc0" if floating else "%icc", *args]
        if len(args) != 2:
            raise ValueError("invalid operands for conditional SPARC branch")
        pred = (self.value(REG_CONDITIONS[op[2:]], self.reg(args[0]), 0)
                if op.startswith("br") else self.condition(op[2 if floating else 1:], args[0]))
        if annul:
            taken, fallthrough = f"$sparc_taken_{self.line}", f"$sparc_fallthrough_{self.line}"
            self.emit("br", taken, pred)
            self.emit("jmp", fallthrough)
            self.emit("label", taken)
            self.ordinary(*slot)
            self.emit("jmp", args[1])
            self.emit("label", fallthrough)
        else:
            sampled = self.value("mov", pred)
            self.ordinary(*slot)
            self.emit("br", args[1], sampled)

    def pair_value(self, high, low):
        destination = self.temp()
        self.code.extend(pack_word_pair(self.line, low, high, destination))
        return destination

    def call(self, args, slot, contracts, indirect, tail=False, frame_size=0):
        if ref := tls.call_reference(args):
            if not self.framed or tail:
                raise ValueError("SPARC TLS resolver requires a saved register window")
            self.emit("undef", reloc.PC_REGISTER)
            self.ordinary(*slot)
            self.emit("reloc_high", "o0", "o0", reference=ref)
            clobbers = (*OUT[1:], *GLOBALS, Y, *FLAGS, *fp.FPRS, *fp.FCC, reloc.PC_REGISTER)
            self.emit(TLS_BOUNDARY, clobbers=clobbers)
            return
        if (not self.framed and not tail) or len(args) != 1:
            raise ValueError("SPARC call needs an owned register window and one target")
        target = args[0]
        pointer = target.startswith("%")
        if pointer:
            contract = indirect.pop(self.line, None)
        else:
            target = target.removesuffix("@PLT")
            contract = contracts.get(target)
        if contract is None:
            raise ValueError(f"SPARC call requires a signature for {target}")
        values = []
        if pointer:
            address = INDIRECT_TARGET.fullmatch(target)
            if not address:
                raise ValueError("SPARC indirect call requires a register address")
            register, sign, offset = address.groups()
            base = self.reg(register)
            if offset is None:
                sampled = self.value("mov", base)
            else:
                sampled = self.value("sub" if sign == "-" else "add", base, self.operand(offset))
            values.append(sampled)
        if self.pic and self.framed:
            # CALL replaces %o7 before its delay instruction.
            self.emit("undef", reloc.PC_REGISTER)
        if tail and self.framed:
            opcode, restore = slot
            if opcode != "restore" or (restore and
                    (len(restore) != 3 or restore[-1] not in {"%g0", *("%" + reg for reg in OUT)})):
                raise ValueError("SPARC window tail call requires a supported restore")
            if restore and restore[-1] != "%g0":
                self.ordinary("add", [*restore[:2], "%i" + restore[-1][2:]])
            self.close_window(frame_size)
        else:
            self.ordinary(*slot)
        for loc in argument_layout(self.abi, contract):
            registers = "i" if tail and self.framed else "o"
            if loc.offset is not None:
                value = self.value(f"frame_load{loc.width}", self.stack_args + loc.offset,
                                   alignment=min(loc.width // 8, 4) if self.word else loc.width // 8)
            elif self.word and (loc.upper or loc.upper_offset is not None):
                high = registers + loc.name[1:]
                low = (registers + loc.upper[1:] if loc.upper else
                       self.value("frame_load32", self.stack_args + loc.upper_offset, alignment=4))
                value = self.pair_value(high, low)
            elif loc.type == "f64":
                value = fp.read(self, int(loc.name[1:]), "f64")
            elif tail and self.framed and not loc.floating:
                value = registers + loc.name[1:]
            else:
                value = loc.name
            values.append(value)
        result = contract.result
        if tail:
            if result != self.signature.result:
                raise ValueError("SPARC tail call requires a matching result type")
            self.emit("tailcall_indirect" if pointer else "tailcall", "", *values,
                      callee=None if pointer else target, signature=contract)
            return
        pair = self.word and result == "u64"
        dest = "" if result == "void" else self.temp() if result == "f64" or pair else "f0" if result == "f32" else "o0"
        clobbers = tuple(reg for reg in (*OUT, *GLOBALS, Y, *FLAGS, *fp.FPRS, *fp.FCC, reloc.PC_REGISTER) if reg != dest)
        self.emit("call_indirect" if pointer else "call", dest, *values, callee=None if pointer else target,
                  signature=contract, clobbers=clobbers)
        if result == "f64":
            fp.write(self, 0, "f64", dest)
        elif pair:
            self.emit("lshr", "o0", dest, 32)
            self.emit("mov32", "o1", dest)

    def close_window(self, frame_size):
        self.emit(stack.WINDOW_END if self.runtime_window else STACK_ADJUST, "", -frame_size)

    def ret(self, op, args, slot, frame_size):
        if op == "return":
            if not self.framed or args != ["%i7+8"]:
                raise ValueError("SPARC return requires the saved return address plus 8")
            opcode, inputs = slot
            converted = [re.sub(r"%o([0-5])\b", r"%i\1", arg) for arg in inputs]
            if any(re.search(r"%(?:[il][0-7]|o[67]|sp|fp)\b", arg) for arg in inputs):
                raise ValueError("SPARC return delay slot uses an unavailable caller-window register")
            self.close_window(frame_size)
            self.ordinary(opcode, converted)
        elif args or (op == "ret") != self.framed:
            raise ValueError("SPARC return does not match the register window")
        elif self.framed:
            restore, inputs = slot
            result_regs = {"%o0", "%o1"} if self.word and self.signature.result == "u64" else {"%o0"}
            if restore != "restore" or inputs and (len(inputs) != 3 or inputs[-1] not in result_regs | {"%g0"}):
                raise ValueError("SPARC ret requires a supported restore in its delay slot")
            if inputs and self.signature.result in {"u64", "u32", "ptr"} and inputs[-1] in result_regs:
                self.ordinary("add", [*inputs[:2], "%i" + inputs[-1][2:]])
            self.close_window(frame_size)
        else:
            self.ordinary(*slot)
        if self.signature.result in fp.FP_TYPES:
            result = (fp.read(self, 0, self.signature.result),)
        elif self.word and self.signature.result == "u64":
            window = "i" if self.framed else "o"
            result = (self.pair_value(window + "0", window + "1"),)
        else:
            result = ("i0" if self.framed else "o0",) if self.signature.result != "void" else ()
        self.emit("ret", "", *result)


def split(line):
    op, *rest = line.split(None, 1)
    return op, [part.strip() for part in rest[0].split(",")] if rest else []


def control_operands(spelling, args):
    if spelling == "call" and len(args) == 2 and args[1] == "0":
        return spelling, args[:1]
    if spelling in {"jmp", "jmpl", "return"} and args:
        args = [re.sub(r"\s+", "", args[0]), *args[1:]]
    if spelling in {"jmp", "jmpl"} and args in (["%o7+8"], ["%o7+8", "%g0"]):
        return "retl", []
    if spelling in {"jmp", "jmpl"} and args in (["%i7+8"], ["%i7+8", "%g0"]):
        return "ret", []
    if spelling == "jmpl" and len(args) == 2 and args[1] == "%o7":
        if INDIRECT_TARGET.fullmatch(args[0]):
            return "call", args[:1]
    return spelling, args


def link_copy(op, args, source, dest):
    return ((op, args) == ("mov", [source, dest])
            or op == "or" and len(args) == 3 and {source, "%g0"} == set(args[:2]) and args[2] == dest)


def opening_save(rows):
    for index, (_, text) in enumerate(rows):
        op, args = split(text)
        if op == "save":
            return index
        if op not in imm.PROLOGUE or any(arg in STACK_POINTERS | FRAME_POINTERS for arg in args):
            break
    return None


def open_window(lift, rows, index, locations):
    constants = {}
    lift.opening_window = True
    for line, text in rows[:index]:
        lift.line = line
        before = len(lift.code)
        lift.ordinary(*split(text))
        for inst in lift.code[before:]:
            folded = imm.fold(inst, constants)
            writes, kills = register_effects(inst)
            for register in (*writes, *kills):
                constants.pop(register, None)
            if folded is not None and inst.destination:
                constants[inst.destination] = folded
    lift.opening_window = False
    lift.line, text = rows[index]
    _, args = split(text)
    if len(args) != 3 or args[0] not in STACK_POINTERS or args[2] not in STACK_POINTERS:
        raise ValueError(f"line {lift.line}: unsupported SPARC register-window save")
    delta = lift.operand(args[1])
    runtime = None
    if isinstance(delta, str):
        value = constants.get(delta)
        if value is None:
            if lift.word:
                raise ValueError(f"line {lift.line}: SPARC V8 save requires a constant frame size")
            runtime = lift.value("sub", 0, delta)
        else:
            delta = imm.signed(value, 32 if lift.word else 64)
    minimum = SPARC32_WINDOW_BYTES if lift.word else SPARC_WINDOW_BYTES
    alignment = 8 if lift.word else 16
    frame_size = minimum if runtime else -delta
    if not minimum <= frame_size < (1 << 31) or frame_size % alignment:
        raise ValueError(f"line {lift.line}: SPARC save requires an aligned register window frame")
    lift.framed = True
    lift.emit(FRAME_ANCHOR, "fp", 0)
    if runtime:
        lift.dynamic = lift.runtime_window = True
        lift.emit(stack.WINDOW_START)
        lift.emit(stack.ENTRY_ALLOCATE, stack.DYNAMIC_SP, runtime, alignment=16)
    else:
        lift.emit(STACK_ADJUST, "", frame_size)
    for location in locations:
        if location.offset is None and not location.floating:
            lift.emit("mov", "i" + location.name[1:], location.name)
            lift.emit("undef", location.name)
            if lift.word and location.upper:
                lift.emit("mov", "i" + location.upper[1:], location.upper)
                lift.emit("undef", location.upper)
    return frame_size


def v8_pic_call(lift, args, rows, index):
    if not lift.word or not lift.pic or not lift.framed or not lift.label or index + 3 >= len(rows):
        return False
    delay_label, (delay_line, slot), resume, (_, combine) = rows[index:index + 4]
    opcode, operands = split(slot)
    opcode2, operands2 = split(combine)
    if opcode != "sethi" or len(operands) != 2 or opcode2 != "or" or len(operands2) != 3:
        return False
    high, low = reloc.PC_PART.fullmatch(operands[0]), reloc.PC_PART.fullmatch(operands2[1])
    if (not high or not low or not delay_label[1].endswith(":") or not resume[1].endswith(":")
            or args != [resume[1][:-1]] or high.groups() != ("hi", delay_label[1][:-1], lift.label)
            or low.groups() != ("lo", resume[1][:-1], lift.label) or operands[1] != operands2[0]):
        return False
    lift.emit("reloc_high", reloc.PC_REGISTER, reference=reloc.Reference(reloc.GOT, kind="sparc_pc", anchor=lift.label))
    lift.line, lift.label = delay_line, delay_label[1][:-1]
    lift.ordinary(opcode, operands)
    return True


def lift_function(name, rows, signature, contracts, indirect, symbol, pic, dispatches, abi):
    save = opening_save(rows)
    framed = save is not None
    rows, dynamic, direct = stack.plan(rows, split, CONTROL) if framed and abi == SPARC else (rows, False, False)
    lift = Lift(abi, signature, False, pic, reloc.wide_symbols(rows), dynamic)
    locs = tuple(argument_layout(abi, signature))
    if rows:
        lift.line = rows[0][0]
    for loc in locs:
        if loc.floating and loc.type == "f64":
            fp.write(lift, int(loc.name[1:]), "f64", loc.name)
    frame_size = open_window(lift, rows, save, locs) if framed else 0
    labels = {text[:-1] for _, text in rows if text.endswith(":")}
    index = save + 1 if framed else 0
    while index < len(rows):
        lift.line, text = rows[index]
        index += 1
        if text.endswith(":"):
            lift.emit("label", text[:-1])
            continue
        previous = rows[index - 2][1] if index >= 2 else ""
        lift.label = previous[:-1] if previous.endswith(":") else None
        spelling, args = control_operands(*split(text))
        op, *options = spelling.split(",")
        try:
            if not framed and link_copy(spelling, args, "%o7", "%g1") and index + 1 < len(rows):
                jump, operands = control_operands(*split(rows[index][1]))
                slot = split(rows[index + 1][1])
                # LLVM tail-calls from a leaf by restoring the original link in the call slot.
                if (jump == "call" and len(operands) == 1 and not operands[0].startswith("%")
                        and link_copy(*slot, "%g1", "%o7")):
                    lift.call(operands, ("nop", []), contracts, indirect, tail=True)
                    index += 2
                    continue
            if spelling == "call" and v8_pic_call(lift, args, rows, index):
                index += 2
                continue
            if spelling == "ta" and args == ["5"]:
                # LLVM's SPARC backend lowers llvm.trap to the Linux trap 5 instruction.
                lift.emit("trap")
                continue
            if op not in CONTROL:
                lift.ordinary(spelling, args)
                continue
            if options and (op not in BRANCHES or len(options) != len(set(options))
                            or not set(options) <= {"a", "pt", "pn"} or {"pt", "pn"} <= set(options)):
                raise ValueError("invalid SPARC branch options")
            if index >= len(rows) or rows[index][1].endswith(":"):
                raise ValueError("SPARC control transfer requires an explicit delay instruction")
            slot = split(rows[index][1])
            lift.label = None
            index += 1
            if op in BRANCHES:
                lift.branch(op, args, slot, "a" in options, labels)
            elif op == "call":
                lift.call(args, slot, contracts, indirect, tail=slot[0] == "restore", frame_size=frame_size)
            elif lift.line in dispatches:
                lift.ordinary(*slot)
                cases = tuple(enumerate(dispatches[lift.line]))
                lift.emit("switch", "", f"$sparc_jump_{lift.line}", cases=cases)
            elif op in {"ret", "retl", "return"}:
                lift.ret(op, args, slot, frame_size)
            elif (lift.line in indirect and (op == "jmp" and len(args) == 1 or op == "jmpl" and args[1:] == ["%g0"])
                    and args[0].startswith("%")):
                lift.call(args[:1], slot, contracts, indirect, tail=True, frame_size=frame_size)
            else:
                raise ValueError("SPARC indirect jump requires a verified jump table or call contract")
        except ValueError as error:
            raise ValueError(f"line {lift.line}: {error}") from error
    if any(inst.destination == tls.TP_REGISTER for inst in lift.code):
        raise ValueError("SPARC architectural thread pointer cannot be overwritten")
    if lift.runtime_window and (dynamic or direct):
        raise ValueError("SPARC runtime window cannot combine with separate stack allocations")
    code = stack.direct_slots(lift.code, lift.runtime_window) if direct or lift.runtime_window else lift.code
    return Function(name, tuple(loc.name for loc in locs), code, abi, signature,
                    internal=symbol.binding == 0, hidden=symbol.visibility == 2, weak=symbol.binding == 2)


def module(source, obj, args, signatures, externals, indirect, pic, tables, embedded, thunks, sites, abi=SPARC):
    elf = Elf(obj, abi)
    symbols = {symbol.name: symbol for i, section in enumerate(elf.sections) if section.type == 2
               for symbol in elf.symbols(i) if 0 < symbol.section < len(elf.sections) and elf.sections[symbol.section].flags & 4}
    definitions, name = {}, None
    for line, raw in enumerate(source.splitlines(), 1):
        code = clean_line(raw, abi)
        if not code:
            continue
        if METADATA.fullmatch(code):
            if (name and definitions[name] and code.split()[0] in {".align", ".p2align", ".section", ".text", ".size"}
                    and definitions[name][-1][1].split()[0].partition(",")[0] in CONTROL):
                raise ValueError(f"line {line}: SPARC control transfer requires an explicit delay instruction before {code}")
            continue
        if not re.fullmatch(rf"(?:{SYMBOL_NAME}:|[^.].*)", code):
            raise ValueError(f"line {line}: unsupported SPARC directive {code}")
        if code.endswith(":") and not code.startswith("."):
            name = code[:-1]
            if name in definitions or name not in symbols:
                raise ValueError(f"line {line}: invalid SPARC function {name}")
            definitions[name] = []
        elif name is None:
            raise ValueError(f"line {line}: expected a SPARC function label")
        else:
            definitions[name].append((line, code))
    if args is not None:
        if len(definitions) != 1:
            raise ValueError("SPARC --args requires one function")
        count = Signature.integers(args)
        signatures = {next(iter(definitions)): count if abi == SPARC else Signature(("u32",) * args, "u32")}
    if not definitions or definitions.keys() != signatures.keys() or definitions.keys() & externals.keys():
        raise ValueError("SPARC definitions must match supplied signatures")
    contracts = externals | signatures
    if tls.RESOLVER in contracts:
        raise ValueError("SPARC TLS resolver is reserved by the source ABI")
    for signature in (*contracts.values(), *indirect.values()):
        signature_check(signature)
    functions, used, pcrel = [], {}, {}
    for name, rows in definitions.items():
        rewritten, dispatches, chosen, expected = jump.recover(rows, tables, thunks, split, CONTROL, abi)
        used.update(chosen)
        rewritten, thunk_relocations = reloc.lower_gcc_thunks(rewritten, thunks, split, CONTROL)
        pcrel.update(expected | thunk_relocations)
        functions.append(lift_function(name, rewritten, signatures[name], contracts, indirect, symbols[name], pic, dispatches, abi))
    if not embedded.keys() <= used.keys():
        raise ValueError("SPARC executable subsection contains an unrecognized jump table")
    reloc.verify_text_relocations(elf, source, pic, embedded, thunks, sites, pcrel, abi)
    if indirect:
        raise ValueError(f"unused SPARC indirect-call signature on line {min(indirect)}")
    return functions, {name: table for name, table in used.items() if name not in embedded}
