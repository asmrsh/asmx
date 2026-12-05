"""Integer Intel386 System V assembly over the shared register and frame IR."""

from dataclasses import replace
import re
import asmx_x87 as x87
import asmx_x86_tls as tls

from asmx_data import I386_THUNK, I386_THUNK_SECTION, Reference, SYMBOL_NAME
from asmx_float import x86_float
from asmx_frame import (
    CALLEE_SAVED, FRAME_ANCHOR, FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE, STACK_ADJUST, STACK_REALIGN, STACK_RESET,
)
from asmx_ir import Function, Instruction, LABEL, LOADS, STORES, abi_header
from asmx_reloc import reference
from asmx_simd import packed_x86
from asmx_types import VECTOR_TYPES, argument_layout, vector_register_halves
from asmx_vector import portable_halves

ABI = "i386"
TRIPLE = "i386-linux-gnu"
PRESERVED = CALLEE_SAVED[ABI]
VOLATILE = ("eax", "ecx", "edx")
REGISTERS = set(VOLATILE) | PRESERVED | {"esp"}
XMM_PARTS = tuple(f"xmm{i}_{part}" for i in range(8) for part in ("lo", "hi", "f32"))
SMALL = {
    **{f"%{reg[1:]}": (reg, 16, 0) for reg in REGISTERS},
    **{f"%{reg[1]}{letter}": (reg, 8, shift) for reg in ("eax", "ebx", "ecx", "edx")
       for letter, shift in (("l", 0), ("h", 8))},
}
INTEGER = r"[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)"
ADDRESS = re.compile(rf"({INTEGER})?\((%[a-z]+)?(?:\s*,\s*(%[a-z]+)(?:\s*,\s*([1248]))?)?\)")
PIC_ADDRESS = re.compile(rf"({SYMBOL_NAME})@(GOT|GOTOFF)([+-]\s*(?:0[xX][0-9a-fA-F]+|[0-9]+))?(\(.*\))")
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


def pic_setup(source):
    """Recognize Clang's call-next and verified GCC get-PC thunks."""
    rows = [(i, row) for i, row in enumerate(source.splitlines(), 1) if row and not row.startswith(".cfi_")]
    starts = {}
    consumed = set()
    thunks = {}
    for i, (_, row) in enumerate(rows):
        section = re.fullmatch(I386_THUNK_SECTION, row)
        if not section:
            continue
        name = section[1]
        register_name = "e" + name.rsplit(".", 1)[1]
        entries = rows[i + 1:i + 5]
        patterns = (rf"\.globl\s+{re.escape(name)}", rf"\.hidden\s+{re.escape(name)}",
                    rf"\.type\s+{re.escape(name)}\s*,\s*@function", re.escape(name) + ":")
        if len(entries) != len(patterns) or any(not re.fullmatch(pattern, line)
                                               for (_, line), pattern in zip(entries, patterns)):
            raise ValueError(f"line {rows[i][0]}: unsupported i386 get-PC thunk declaration")
        body = i + 5
        if body < len(rows) and re.fullmatch(r"\.LFB\d+:", rows[body][1]):
            body += 1
        end = body + 2
        if (end > len(rows) or not re.fullmatch(rf"movl\s+\(%esp\)\s*,\s*%{register_name}", rows[body][1])
                or not re.fullmatch(r"retl?", rows[body + 1][1])):
            raise ValueError(f"line {rows[i][0]}: unsupported i386 get-PC thunk body")
        if end < len(rows) and re.fullmatch(r"\.LFE\d+:", rows[end][1]):
            end += 1
        if end < len(rows) and re.fullmatch(rf"\.size\s+{re.escape(name)}\s*,\s*\.\s*-\s*{re.escape(name)}", rows[end][1]):
            end += 1
        consumed.update(number for number, _ in rows[i:end])
        thunks[name] = register_name
    for call, add in zip(rows, rows[1:]):
        target = re.fullmatch(rf"calll?\s+({I386_THUNK})", call[1])
        if target and (reg := thunks.get(target[1])) and re.fullmatch(
                rf"addl\s+\$_GLOBAL_OFFSET_TABLE_\s*,\s*%{reg}", add[1]):
            starts[add[0]] = reg
            consumed.add(call[0])
    for start, label, pop, anchor, add in zip(rows, rows[1:], rows[2:], rows[3:], rows[4:]):
        call = re.fullmatch(r"calll?\s+(\.L[\w.$]+)", start[1])
        if not call or label[1] != call[1] + ":":
            continue
        popped = re.fullmatch(r"popl?\s+(%[a-z]+)", pop[1])
        mark = re.fullmatch(r"(\.L[\w.$]+):", anchor[1])
        if not popped or not mark:
            continue
        adjusted = re.fullmatch(rf"addl\s+\$_GLOBAL_OFFSET_TABLE_\s*\+\s*\(\s*{re.escape(mark[1])}\s*-\s*"
                                rf"{re.escape(call[1])}\s*\)\s*,\s*{re.escape(popped[1])}", add[1])
        if adjusted:
            reg, width, _ = register(popped[1])
            if width != 32 or reg == "esp":
                raise ValueError(f"line {add[0]}: GOT setup requires a non-stack 32-bit register")
            starts[add[0]] = reg
            consumed.update((start[0], label[0], pop[0], anchor[0]))
    return starts, consumed


def pic_address(token):
    match = PIC_ADDRESS.fullmatch(token)
    if not match:
        return None
    name, kind, addend, operands = match.groups()
    address = ADDRESS.fullmatch(operands)
    if not address or not address[2]:
        raise ValueError("i386 GOT relocation requires a base register")
    base, width, _ = register(address[2])
    if width != 32 or base == "esp":
        raise ValueError("i386 GOT relocation requires a non-stack 32-bit base register")
    if kind == "GOT" and (addend or address[3]):
        raise ValueError("i386 GOT requires an unadjusted symbol and no index")
    flavor = "i386_" + kind.lower() + ("_indexed" if address[3] else "")
    return reference(name + (addend or ""), flavor), base, address[3], int(address[4] or 1)


def switch_instruction(line, dispatch, contracts, name, indirect):
    lift = Lift(line)
    if dispatch.basis:
        lift.emit("reloc_check", "", reference=Reference(name, kind="i386_switch"), basis=dispatch.basis)
    selector = lift.value("mov32", dispatch.index)
    for position, op, args in dispatch.moves:
        lift.code.extend(instruction(position, op, args, contracts, name, indirect))
    for reg in dispatch.clobbers:
        lift.emit("undef", reg)
        lift.emit("undef", reg + "_lo8")
        lift.emit("undef", reg + "_hi8")
    if dispatch.basis:
        lift.invalidate()
    lift.emit("switch", "", selector, cases=tuple(enumerate(dispatch.labels)))
    return lift.code


def x87_arguments(signature):
    arguments = tuple(f"arg{i}" for i in range(len(signature.parameters)))
    operands = tuple(part for name, kind in zip(arguments, signature.parameters, strict=True)
                     for part in (portable_halves(name) if kind in VECTOR_TYPES else (name,)))
    return arguments, operands


def x87_export(function, raw):
    signature = function.signature
    arguments, operands = x87_arguments(signature)
    instructions = [
        Instruction(1, "call", "significand", operands, callee=raw, upper="sign_exp", x87_result=True),
        Instruction(1, "x87_eval", "value", (x87.EVAL["to" + signature.result[1:]], "significand", "sign_exp", 0, 0)),
        Instruction(1, "ret", "", ("value",)),
    ]
    return Function(function.name, arguments, instructions, signature=signature,
                    internal=function.internal, hidden=function.hidden, weak=function.weak)


def x87_interposable(function, raw, local):
    signature = function.signature
    arguments, operands = x87_arguments(signature)
    name = function.name
    binding = "asmx.x87.binding." + name
    dispatch = "asmx.x87.dispatch." + name
    symbol = f"@{binding} = internal constant ptr @{name}"
    # Preserve the dynamic linker's binding through IR optimization.
    instructions = [
        Instruction(1, "data_load_volatile_pointer", "resolved", reference=Reference(binding)),
        Instruction(1, "data_addr", "local", reference=Reference(local)),
        Instruction(1, "eq", "in_module", ("resolved", "local")),
        Instruction(1, "br", "raw", ("in_module",)),
        Instruction(1, "tailcall_indirect", "", ("resolved", *operands), signature=signature, x87_result=True),
        Instruction(1, "label", "raw"),
        Instruction(1, "tailcall", "", operands, callee=raw, x87_result=True),
    ]
    return Function(dispatch, arguments, instructions, signature=signature, internal=True, x87_return=True), binding, symbol


def x87_callback_dispatch(index, signature, candidates):
    arguments, operands = x87_arguments(signature)
    instructions = []
    for number, (address, _) in enumerate(candidates):
        resolved, match = f"address{number}", f"match{number}"
        instructions.extend((
            Instruction(1, "data_addr", resolved, reference=Reference(address)),
            Instruction(1, "eq", match, ("pointer", resolved)),
            Instruction(1, "br", f"local{number}", (match,)),
        ))
    instructions.append(Instruction(1, "tailcall_indirect", "", ("pointer", *operands),
                                    signature=signature, x87_result=True))
    for number, (_, raw) in enumerate(candidates):
        instructions.extend((
            Instruction(1, "label", f"local{number}"),
            Instruction(1, "tailcall", "", operands, callee=raw, x87_result=True),
        ))
    physical = replace(signature, parameters=("u64", *signature.parameters))
    return Function(f"asmx.x87.callback.{index}", ("pointer", *arguments), instructions,
                    signature=physical, internal=True, x87_return=True)


def bind_x87(functions, target_abi):
    """Preserve the source result inside the module and expose the target C ABI at each symbol."""
    extended = {fn.name: "asmx.x87.impl." + fn.name for fn in functions if fn.signature.result in x87.RESULTS}
    if not extended:
        return functions, {}
    called = {inst.callee for fn in functions for inst in fn.instructions
              if inst.op in {"call", "tailcall"} and inst.x87_result}
    indirect = {inst.signature: [] for fn in functions for inst in fn.instructions
                if inst.op in {"call_indirect", "tailcall_indirect"} and inst.x87_result}
    targets = extended.copy()
    output, aliases = [], {}
    for fn in functions:
        if fn.name not in extended:
            continue
        raw = extended[fn.name]
        address = fn.name
        if not (fn.internal or fn.hidden) and (fn.name in called or fn.signature in indirect):
            address = "asmx.x87.local." + fn.name
            result, params = abi_header(fn.signature, target_abi)
            types = re.sub(r"\s+(?:inreg|signext|zeroext)\b", "", params)
            aliases[address] = f"@{address} = internal alias {result} ({types}), ptr @{fn.name}"
            if fn.name in called:
                dispatch, binding, symbol = x87_interposable(fn, raw, address)
                targets[fn.name] = dispatch.name
                output.append(dispatch)
                aliases[binding] = symbol
        if fn.signature in indirect:
            indirect[fn.signature].append((address, raw))
    callbacks = {kind: x87_callback_dispatch(i, kind, candidates) for i, (kind, candidates) in enumerate(indirect.items())
                 if candidates}
    output.extend(callbacks.values())
    for fn in functions:
        instructions = []
        raw = extended.get(fn.name)
        for inst in fn.instructions:
            if inst.op in {"call", "tailcall"} and inst.x87_result and inst.callee in targets:
                inst = replace(inst, callee=targets[inst.callee])
            elif inst.op in {"call_indirect", "tailcall_indirect"} and inst.x87_result and inst.signature in callbacks:
                bridge = callbacks[inst.signature]
                inst = replace(inst, op=inst.op.removesuffix("_indirect"), callee=bridge.name,
                               signature=bridge.signature, source_call_signature=inst.signature)
            elif raw and inst.op in {"jmp", "br", "brz", "switch"}:
                destination = raw if inst.destination == fn.name else inst.destination
                cases = tuple((value, raw if label == fn.name else label) for value, label in inst.cases)
                inst = replace(inst, destination=destination, cases=cases)
            instructions.append(inst)
        if raw:
            output.append(x87_export(fn, raw))
            fn = replace(fn, name=raw, internal=True, hidden=False, weak=False, x87_return=True)
        output.append(replace(fn, instructions=instructions))
    return output, aliases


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
            scale = int(match[4] or "1")
            scaled = self.value("mul32", index, scale) if scale != 1 else index
            base = self.value("i386_addr", base, scaled) if base else scaled
        return base, offset

    def relocated(self, op, value, rel, displacement=0):
        ref, base, index, scale = rel
        if ref.kind == "i386_got":
            if op != "load32":
                raise ValueError("i386 GOT relocation requires a full 32-bit address load")
            self.emit("data_addr", value, reference=ref, basis=base)
            return
        store = op.startswith("store")
        operands = (value,) if store else ()
        if index:
            reg, width, _ = register(index)
            if width != 32 or reg == "esp":
                raise ValueError("i386 GOTOFF index must be a non-stack 32-bit register")
            delta = self.value("mul32s", reg, scale)
            operands += (delta,)
        self.emit("data_" + op, "" if store else value, *operands, reference=ref, basis=base,
                  reference_delta=displacement)

    def memory(self, op, value, address, displacement=0):
        if tls.memory(self, op, value, address, displacement):
            return
        if rel := pic_address(address):
            self.relocated(op, value, rel, displacement)
            return
        prefix, indexed, suffix = address.partition("(")
        if prefix and not re.fullmatch(INTEGER, prefix):
            ref = reference(prefix, "i386_indexed" if indexed else "direct")
            inputs = () if op in LOADS else (value,)
            if indexed:
                base, _ = self.address(indexed + suffix)
                inputs += (self.value("mov32s", base),)
            self.emit("data_" + op, value if op in LOADS else "", *inputs, reference=ref,
                      reference_delta=displacement)
            return
        base, offset = self.address(address)
        offset += displacement
        if base == "esp":
            self.code.append(frame_memory(self.line, op, value, offset))
        elif op in LOADS:
            self.emit(op, value, base, offset, basis=base if base in REGISTERS else None)
        else:
            self.emit(op, "", base, offset, value, basis=base if base in REGISTERS else None)

    def vector_memory(self, registers, op, address, alignment=1):
        prep = len(self.code)
        for part, reg in enumerate(registers):
            self.memory(op, reg, address, displacement=8 * part)
            if part == 0 and alignment > 1:
                self.code[-1] = replace(self.code[-1], alignment=alignment)
        instructions = self.code[prep:]
        del self.code[prep:]
        return instructions

    def simd(self, op, args):
        regs = [token for token in args if token.startswith("%xmm")]
        if not regs and not op.startswith("cvtt"):
            return False
        if any(not re.fullmatch(r"%xmm[0-7]", token) for token in regs):
            raise ValueError("i386 SSE requires XMM0–XMM7")

        def reg32(token):
            name, width, _ = register(token)
            if width != 32 or name == "esp":
                raise ValueError("i386 SSE requires a non-stack 32-bit integer register")
            return name

        def reg64(token):
            raise ValueError(f"i386 SSE has no 64-bit integer register for {token}")

        def access(operation, reg, address):
            return self.vector_memory((reg,), operation, address)

        def imm(token, prefix):
            if not token.startswith(prefix):
                raise ValueError("expected an SSE immediate")
            return literal(token[len(prefix):])

        lowered = (packed_x86(op, args, self.line, None, None, imm, reg64, reg32,
                              load_store=access, vector_memory=self.vector_memory)
                   or x86_float(op, args, self.line, None, None, reg64, reg32, load_store=access, mode32=True))
        if not lowered:
            return False
        self.code.extend(lowered)
        for dest in dict.fromkeys(inst.destination for inst in lowered if inst.destination in REGISTERS):
            self.aliases(dest, dest)
        if op in {"comiss", "comisd", "ucomiss", "ucomisd", "ptest"}:
            for name, condition in (("carry", "ult"), ("zero", "eq"), ("parity", "uno")):
                self.emit("mov", "i386_" + name, "flags_" + condition)
            for name in ("sign", "overflow"):
                self.emit("mov", "i386_" + name, 0)
        return True

    def extend(self, value, width):
        if width == 32:
            return self.value("mov32s", value)
        shift = 64 - width
        return self.value("ashr", self.value("shl", value, shift), shift)

    def read(self, text, width=32, signed=False, raw=False):
        if text.startswith("$"):
            value = literal(text[1:]) & ((1 << width) - 1)
        elif not text.startswith("%") or text.startswith("%gs:"):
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
        if signed:
            return self.extend(value, width)
        return self.value("mov32", value) if width == 32 and not raw and not isinstance(value, int) else value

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
            self.emit("mov", target, base, basis=base)
        else:
            self.emit("i386_addr", target, base, offset, basis=base)
        self.aliases(target, target)

    def write(self, text, value, width=32, raw=False):
        if not text.startswith("%") or text.startswith("%gs:"):
            self.memory(f"store{width}", value, text)
            return
        reg, actual, shift = register(text)
        if actual != width or reg == "esp":
            raise ValueError(f"i386 destination {text!r} has the wrong width or writes a source stack address")
        if width == 32:
            self.emit("mov" if raw else "mov32", reg, value)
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
            if loc.offset is None:
                inputs.extend((loc.name, loc.upper))
            else:
                offset = loc.offset + (4 if tail else 0)
                width = min(loc.width, 64)
                inputs.extend(self.value(f"frame_load{width}", offset + 8 * part)
                              for part in range(2 if loc.width == 128 else 1))
        op = ("tailcall" if tail else "call") + ("_indirect" if pointer is not None else "")
        destination = f"$i386_call_{self.line}" if not tail and contract.result != "void" else ""
        floating = contract.result in x87.RESULTS
        vector = contract.result in VECTOR_TYPES
        upper = f"{destination}_upper" if (floating or vector) and destination else None
        self.emit(op, destination, *inputs, callee=callee, signature=contract, x87_result=floating, upper=upper)
        if tail:
            return
        self.clobber_call()
        if destination:
            if floating:
                x87.push(self, (destination, upper))
            elif vector:
                low, high = vector_register_halves(ABI, 0)
                self.emit("mov", low, destination)
                self.emit("mov", high, upper)
                self.emit("mov32", "xmm0_f32", low)
            else:
                self.write("%eax", destination)
                if contract.result == "u64":
                    self.write("%edx", self.value("lshr", destination, 32))

    def clobber_call(self, keep=(), preserve_vectors=False):
        for reg in VOLATILE:
            if reg not in keep:
                self.emit("undef", reg)
            self.emit("undef", reg + "_lo8")
            self.emit("undef", reg + "_hi8")
        if not preserve_vectors:
            for reg in XMM_PARTS:
                self.emit("undef", reg)
        self.invalidate()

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


def instruction(line, op, args, contracts, name, indirect, got_base=None):
    lift = Lift(line)
    if got_base:
        lift.emit("reloc_high", got_base, reference=Reference(name, kind="i386_gp"))
        lift.emit("undef", got_base + "_lo8")
        lift.emit("undef", got_base + "_hi8")
        lift.invalidate()
    elif tls.instruction(lift, op, args, lambda: lift.clobber_call(keep=("eax",), preserve_vectors=True)):
        pass
    elif op in {"ret", "retl"} and not args:
        signature = contracts[name]
        if signature.result == "void":
            lift.emit("ret")
        elif signature.result in x87.RESULTS:
            lift.emit("ret", "", *x87.use(lift, 0))
        elif signature.result in VECTOR_TYPES:
            lift.emit("ret", "", *vector_register_halves(ABI, 0))
        else:
            value = "eax" if signature.result == "u32" else lift.value(
                "or", lift.value("mov32", "eax"), lift.value("shl", "edx", 32))
            lift.emit("ret", "", value)
    elif op in {"call", "calll", "jmp", "jmpl"} and len(args) == 1:
        target = args[0]
        tail = op.startswith("jmp")
        rel = pic_address(target[1:]) if target.startswith("*") else None
        plt = target.endswith("@PLT")
        if plt or rel and rel[0].kind == "i386_got":
            ref, base = (Reference(target.removesuffix("@PLT"), kind="i386_plt"), "ebx") if plt else rel[:2]
            if ref.symbol not in contracts:
                raise ValueError(f"i386 call requires a signature for {ref.symbol}")
            lift.emit("reloc_check", "", reference=ref, basis=base)
            lift.call(ref.symbol, contracts[ref.symbol], tail=tail)
        elif target.startswith("*"):
            contract = indirect.pop(line, None)
            if contract is None:
                raise ValueError(f"i386 callback requires --indirect {line}=SIGNATURE")
            lift.call(None, contract, lift.read(target[1:], raw=True), tail)
        elif tail and (target == name or target not in contracts) and re.fullmatch(LABEL, target):
            lift.emit("jmp", target)
        else:
            if target not in contracts:
                raise ValueError(f"i386 call requires a signature for {target}")
            lift.call(target, contracts[target], tail=tail)
    elif op in {"push", "pushl"} and len(args) == 1:
        direct = args[0].removeprefix("%")
        value = direct if args[0].startswith("%") and direct in PRESERVED else lift.read(args[0], raw=True)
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
    elif op == "addl" and len(args) == 2 and all(re.fullmatch(tls.REGISTER, token) for token in args):
        source, destination = (token[1:] for token in args)
        lift.invalidate()
        lift.emit("i386_register_add", destination, destination, source, extra_outputs=FLAGS)
        lift.aliases(destination, destination)
    elif op == "leal" and len(args) == 2:
        if rel := pic_address(args[0]):
            dest, width, _ = register(args[1])
            if width != 32 or dest == "esp":
                raise ValueError("i386 GOTOFF address requires a non-stack 32-bit destination")
            lift.relocated("addr", dest, rel)
            lift.aliases(dest, dest)
        else:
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
        choice = lift.value("select", lift.condition(op[4:-1]), lift.read(args[0], raw=True), lift.read(args[1], raw=True))
        lift.write(args[1], choice, raw=True)
    elif op == "movl" and len(args) == 2 and all(arg.startswith("%") and not arg.startswith("%gs:") for arg in args):
        base, width, _ = register(args[0])
        if width != 32:
            raise ValueError("i386 movl requires a 32-bit source")
        lift.address_move(args[1], base)
    elif (op == "movl" and len(args) == 2 and (not args[0].startswith(("%", "$")) or args[0].startswith("%gs:"))
          and args[1].startswith("%") and not args[1].startswith("%gs:")):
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
            value = lift.read(args[0], source, signed, raw=op == "movl")
        lift.write(args[1], value, dest, raw=op == "movl")
    elif op in {"cltd", "cdq"} and not args:
        lift.write("%edx", lift.value("ashr32", lift.read("%eax"), 31))
    elif op in {"mull", "imull"}:
        lift.product(op, args)
    elif op in {"divl", "idivl"} and len(args) == 1:
        lift.divide(lift.read(args[0], signed=op == "idivl"), op == "idivl")
    elif op in {"nop", "nopl", "nopw", "endbr32"} or op == "vzeroupper" and not args:
        pass
    elif lift.simd(op, args):
        pass
    elif op.startswith("f") and x87.instruction(lift, op, args):
        pass
    else:
        width = {"b": 8, "w": 16, "l": 32}.get(op[-1:])
        root = op[:-1]
        if width and root in {"cmp", "test", "add", "sub", "and", "or", "xor", "adc", "sbb"} and len(args) == 2:
            zero_idiom = root in {"sub", "xor"} and args[0] == args[1] and args[0].startswith("%")
            pointer_arithmetic = width == 32 and root in {"add", "sub"} and not zero_idiom
            left = 0 if zero_idiom else lift.read(args[1], width, raw=pointer_arithmetic)
            right = 0 if zero_idiom else lift.read(args[0], width, raw=pointer_arithmetic)
            low_left, low_right = ((lift.value("mov32", left), lift.value("mov32", right))
                                   if pointer_arithmetic else (left, right))
            result = lift.alu(root, low_left, low_right, width)
            if root not in {"cmp", "test"}:
                if pointer_arithmetic:
                    result = lift.value("i386_" + root, left, right)
                lift.write(args[1], result, width, raw=pointer_arithmetic)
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
