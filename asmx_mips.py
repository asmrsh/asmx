"""Lift MIPS64 Release 2 N64 assembly with explicit delay slots."""

from dataclasses import replace
import re

import asmx_mips_tls as tls
from asmx_frame import (CALLEE_SAVED, FRAME_ANCHOR, FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE, LINK,
                        MIPS_O32_FP64_SAVED_FPR, MIPS_O32_SAVED_FPR, MIPS_SAVED_FPR, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST, STACK_RESET)
from asmx_ir import LABEL, Instruction, register_effects
from asmx_mips_atomic import pairs as atomic_pairs
from asmx_mips_float import condition as fp_condition, double_high, fpr, lift_float, pack, unpack
from asmx_mips_msa import lift_msa, scalar_write_aliases
from asmx_reloc import reference
from asmx_types import MIPS_O32, VECTOR_TYPES, argument_layout, result_register

TARGETS = {name: f"{name}-linux-gnuabi64" for name in ("mips64", "mips64el")}
TARGETS.update({name: f"{name}-linux-gnu" for name in sorted(MIPS_O32)})
METADATA = (
    r'\.section\s+\.mdebug\.(?:abi64|abi32)\s*,\s*""\s*,\s*@progbits',
    r"\.nan\s+(?:legacy|2008)",
    r"\.abicalls",
    r"\.insn",
    r"\.option\s+pic[02]",
    r"\.set\s+(?:noreorder|reorder|nomacro|macro|noat|at|nomips16|nomicromips|mips32r2|mips64r2|push|pop)",
    r"\.set\s+(?:msa|nomsa|mips32r5|mips64r5)",
    r"\.module\s+(?:msa|fp=(?:32|64|xx)|(?:no)?oddspreg|softfloat|hardfloat)",
    r"\.(?:ent|end)\s+[A-Za-z_][A-Za-z_0-9]*",
    r"\.local\s+[A-Za-z_][A-Za-z_0-9]*",
    r"\.frame\s+\$\w+\s*,\s*[0-9]+\s*,\s*\$(?:ra|31)",
    r"\.(?:mask|fmask)\s+0[xX][a-fA-F0-9]+\s*,\s*-?[0-9]+",
)
INTEGER = r"[+-]?(?:0[xX][0-9a-fA-F]+|[0-9]+)"
GPRS = {"zero": 0, "at": 1, "v0": 2, "v1": 3, **{f"a{i}": i+4 for i in range(8)},
        **{f"t{i}": i+12 for i in range(4)}, **{f"s{i}": i+16 for i in range(8)},
        "t8": 24, "t9": 25, "gp": 28, "sp": 29, "s8": 30, "fp": 30, "ra": 31}
COMMON_VOLATILE = (tuple(f"r{i}" for i in (*range(1, 16), 24, 25)) + ("hi", "lo")
                   + tuple(f"fcc{i}" for i in range(8)))
VOLATILE = (COMMON_VOLATILE + tuple(f"freg{i}_{part}" for i in range(24) for part in ("lo", "hi"))
            + tuple(f"$msa{i}_{part}" for i in range(32) for part in ("lo", "hi")))
O32_VOLATILE = (*COMMON_VOLATILE, "r28", *(f"freg{i}_lo" for i in range(20)))
O32_FP64_VOLATILE = (*COMMON_VOLATILE, "r28", *(f"freg{i}_{part}" for i in range(32) for part in ("lo", "hi")
                                              if f"freg{i}_{part}" not in MIPS_O32_FP64_SAVED_FPR))
COMPARISON = {"beq": "eq", "bne": "ne", "beqz": "eq", "bnez": "ne",
              "bltz": "slt", "blez": "sle", "bgtz": "sgt", "bgez": "sge"}
TRAP_COMPARE = {"teq": "eq", "teqi": "eq", "tne": "ne", "tnei": "ne",
                "tge": "sge", "tgei": "sge", "tgeu": "uge", "tgeiu": "uge",
                "tlt": "slt", "tlti": "slt", "tltu": "ult", "tltiu": "ult"}
TRAP_ARITHMETIC = {"add", "addi", "sub", "neg", "dadd", "daddi", "dsub", "dsubi", "dneg"}
FP_BRANCH = {"bc1f", "bc1t"}
LIKELY = {mnemonic + "l": mnemonic for mnemonic in COMPARISON.keys() | FP_BRANCH}
CONTROL = COMPARISON.keys() | FP_BRANCH | LIKELY.keys() | {"b", "j", "jr", "jal", "jalr", "bal"}
RELOC = re.compile(r"%(highest|higher|hi|lo)\(([^()]+)\)")
GOT_RELOC = re.compile(r"%(got|got_disp|got_page|got_ofst|call16|got_lo|call_lo)\(([^()]+)\)")
LARGE_GOT_HIGH = re.compile(r"%(got_hi|call_hi)\(([^()]+)\)")
GP_RELOC = re.compile(r"%(hi|lo)\(%neg\(%gp_rel\(([^()]+)\)\)\)")
MEMORY = re.compile(rf"({INTEGER}|%(?:lo|got|got_disp|got_page|got_ofst|call16|got_lo|call_lo|{tls.EXPRESSIONS})\([^()]+\))?\s*\((\$\w+)\)")
JALR_HINT = re.compile(rf"\.reloc\s+({LABEL})\s*,\s*R_MIPS_JALR\s*,\s*([A-Za-z_][A-Za-z_0-9]*)")
LOAD = {"lb": "load8s", "lbu": "load8", "lh": "load16s", "lhu": "load16", "lw": "load32s",
        "lwu": "load32", "ld": "load64"}
STORE = {"sb": "store8", "sh": "store16", "sw": "store32", "sd": "store64"}
PARTIAL_LOADS = {"lwl", "lwr", "ldl", "ldr"}
PARTIAL_STORES = {"swl", "swr", "sdl", "sdr"}
PARTIAL_ADDRESS = re.compile(rf"({INTEGER})?\s*\((\$\w+)\)")
FP_MEMORY = {"lwc1": "lwu", "ldc1": "ld", "swc1": "sw", "sdc1": "sd"}
FP_INDEXED = {"lwxc1": "lwc1", "ldxc1": "ldc1", "swxc1": "swc1", "sdxc1": "sdc1"}
INDEXED_MEMORY = re.compile(r"(\$\w+)\s*\((\$\w+)\)")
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


def volatile_registers(lift):
    if lift.abi in MIPS_O32:
        return O32_FP64_VOLATILE if lift.fp64 else O32_VOLATILE
    return VOLATILE


def normalize_o32_source(source):
    """Give Clang's dollar-prefixed labels stable local names without touching data strings."""
    prefix = ".Lasmx_o32_"
    while prefix in source:
        prefix += "_"
    tokens = re.compile(
        r'"(?:[^"\\]|\\.)*"|#[^\n]*|\$(?:(t[0-7])|((?:func_end|BB|tmp|JTI)[0-9]+(?:_[0-9]+)?))\b', re.DOTALL
    )
    return tokens.sub(lambda match: f"${8 + int(match[1][1])}" if match[1] else
                      prefix + match[2] if match[2] else match[0], source)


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


def partial_address(text):
    match = PARTIAL_ADDRESS.fullmatch(text)
    if not match:
        raise ValueError("MIPS partial access requires an immediate displacement and base register")
    offset = literal(match[1] or "0")
    if not -32768 <= offset <= 32767:
        raise ValueError("MIPS memory displacement requires a signed 16-bit offset")
    return register(match[2]), offset


def atomic_loops(code, split, slots):
    return atomic_pairs(code, split, register, partial_address, slots)


def o32_cprestore_offset(line, args):
    if len(args) != 1 or not re.fullmatch(INTEGER, args[0]):
        raise ValueError(f"line {line}: MIPS O32 .cprestore requires a constant stack offset")
    offset = literal(args[0])
    if not 0 <= offset < 1 << 31 or offset % 4:
        raise ValueError(f"line {line}: MIPS O32 .cprestore requires a nonnegative aligned stack offset")
    return offset


def delay_slots(code, split, o32_pic=False):
    """Bind explicit delays and record the implicit delays and restores of O32 PIC jal."""
    slots, gp_restores = {}, {}
    gp_offset = None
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
        elif o32_pic and op == "jal":
            if gp_offset is None:
                raise ValueError(f"line {index}: MIPS O32 PIC jal requires .cprestore")
            # The integrated assembler puts a NOP and a GP reload after the
            # expanded JALR. The next source instruction runs after the call.
            gp_restores[index] = gp_offset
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
        elif o32_pic and op == ".cprestore":
            gp_offset = o32_cprestore_offset(index, args)
        elif o32_pic and op in {".ent", ".end", ".frame"}:
            gp_offset = None
    if pending is not None:
        raise ValueError(f"line {pending}: missing MIPS delay slot")
    if modes:
        raise ValueError("unclosed MIPS .set push")
    return slots, gp_restores


def paired_loads(code, split, slots, abi):
    """Identify loads whose initially preserved bytes are all replaced by the next load."""
    rows = [(line, *split(row)) for line, row in enumerate(code.splitlines(), 1) if row]
    delayed = {slot[0] for slot in slots.values()}
    starts = set()
    for index, (line, op, args) in enumerate(rows[:-1]):
        if op not in PARTIAL_LOADS or len(args) != 2 or line in delayed:
            continue
        next_line, other, inputs = rows[index + 1]
        if other in {"b", "j", "jal", "bal"} or other == "jr" and inputs in (["$ra"], ["$31"]):
            _, other, inputs = slots[next_line]
        if other not in PARTIAL_LOADS or other[:2] != op[:2] or other == op or len(inputs) != 2:
            continue
        dest = register(args[0])
        if dest != register(inputs[0]):
            continue
        base, offset = partial_address(args[1])
        other_base, other_offset = partial_address(inputs[1])
        count = 8 if op[1] == "d" else 4
        ascending = (abi in {"mips", "mips64"}) == op.endswith("l")
        if base == other_base and dest != base and other_offset - offset == (count - 1) * (1 if ascending else -1):
            starts.add(line)
    return starts


def jalr_hints(code, split):
    """Bind linker hints to the labeled register jumps they describe."""
    labels, hints, instructions = {}, {}, {}
    pending = []
    for i, line in enumerate(code.splitlines(), 1):
        if not line:
            continue
        if match := JALR_HINT.fullmatch(line):
            label, callee = match.groups()
            if label in hints:
                raise ValueError(f"line {i}: duplicate MIPS JALR relocation for {label}")
            hints[label] = i, callee
        elif line.endswith(":"):
            pending.append(line[:-1])
        elif not line.startswith("."):
            op, args = split(line)
            is_register_jal = op == "jal" and args and args[0].startswith("$")
            instructions[i] = "jalr" if is_register_jal else op
            labels.update((label, i) for label in pending)
            pending.clear()
        else:
            pending.clear()
    result = {}
    for label, (line, callee) in hints.items():
        target = labels.get(label)
        if instructions.get(target) not in {"jalr", "jr"} or target in result:
            raise ValueError(f"line {line}: MIPS JALR relocation must select one labeled register jump")
        result[target] = callee
    return result, {line for line, _ in hints.values()}


def address_prefixes(code, split, delayed, abi):
    """Recognize N64 relocation prefixes with opaque intermediate values."""
    lines = [(i, *split(line)) for i, raw in enumerate(code.splitlines(), 1) if (line := raw.strip())]
    starts, consumed = {}, set()
    slots = {value[0] for value in delayed.values()}
    for index, (line, op, args) in enumerate(lines):
        if op != "lui" or len(args) != 2:
            continue
        gp_reloc = GP_RELOC.fullmatch(args[1])
        absolute = RELOC.fullmatch(args[1])
        if gp_reloc and gp_reloc[1] == "hi" and abi not in MIPS_O32:
            add_line, prefix, completion = gp_prefix(line, args[0], gp_reloc[2], lines, index + 1)
            if line in slots or add_line in slots:
                raise ValueError(f"line {line}: MIPS address prefix cannot overlap a delay slot")
            starts[line], starts[add_line] = prefix, completion
            continue
        elif large := LARGE_GOT_HIGH.fullmatch(args[1]):
            following = lines[index + 1:index + 2]
            starts[line] = large_got_prefix(line, args[0], large[1], large[2], following, abi)
        elif absolute and absolute[1] == "highest" and abi not in MIPS_O32:
            reg, symbol = args[0], absolute[2]
            expected = (
                ("daddiu", [reg, reg, f"%higher({symbol})"]), ("dsll", [reg, reg, "16"]),
                ("daddiu", [reg, reg, f"%hi({symbol})"]), ("dsll", [reg, reg, "16"]),
            )
            following = lines[index + 1:index + 5]
            if tuple((name, operands) for _, name, operands in following) != expected:
                raise ValueError(f"line {line}: unsupported MIPS absolute-address prefix")
            dest = operand(reg)
            if not dest:
                raise ValueError(f"line {line}: MIPS address prefix requires a writable register")
            starts[line] = (Instruction(line, "reloc_high", dest, reference=reference(symbol, "mips_abs")),)
        else:
            continue
        if line in slots or any(i in slots for i, _, _ in following):
            raise ValueError(f"line {line}: MIPS address prefix cannot overlap a delay slot")
        consumed.update(i for i, _, _ in following)
    return starts, consumed


def gp_prefix(line, temporary, symbol, rows, cursor):
    scratch = operand(temporary)
    while scratch and cursor < len(rows):
        _, op, args = rows[cursor]
        # Keep the scheduled instructions in place. Only advance over plain
        # arithmetic that leaves the high relocation and entry registers intact.
        if (op not in {"daddiu", "sltiu", "move"} or not args or args[0] in {"$ra", "$31"}
                or args[0] not in {"$sp", "$29"} and operand(args[0]) in {scratch, "r25"}):
            break
        cursor += 1
    if cursor == len(rows):
        raise ValueError(f"line {line}: incomplete MIPS GOT base setup")
    last, add, inputs = rows[cursor]
    if (not scratch or scratch == "r25" or add != "daddu" or len(inputs) != 3
            or set(map(operand, inputs[1:])) != {scratch, "r25"}):
        raise ValueError(f"line {line}: unsupported MIPS GOT base setup")
    dest = operand(inputs[0])
    if not dest:
        raise ValueError(f"line {last}: MIPS GOT base setup requires a writable register")
    return last, (Instruction(line, "undef", scratch),), (
        Instruction(last, "reloc_check", "", reference=reference(symbol, "mips_entry"), basis="r25"),
        Instruction(last, "reloc_high", dest, reference=reference(symbol, "mips_gp_partial")),
    )


def large_got_prefix(line, temporary, kind, symbol, following, abi):
    scratch = operand(temporary)
    if not scratch or not following:
        raise ValueError(f"line {line}: incomplete MIPS large GOT setup")
    last, op, args = following[0]
    if op != ("addu" if abi in MIPS_O32 else "daddu") or len(args) != 3:
        raise ValueError(f"line {last}: expected MIPS large GOT register addition")
    dest, left, right = map(operand, args)
    base = right if left == scratch else left if right == scratch else None
    if not dest or not base or base == scratch:
        raise ValueError(f"line {last}: invalid MIPS large GOT base")
    ref = reference(symbol, "mips_" + kind)
    if kind == "call_hi" and ref.symbol == tls.RESOLVER and not ref.offset:
        ref = replace(ref, kind=tls.ENTRY_HIGH)
    return (Instruction(line, "undef", scratch),
            Instruction(last, "reloc_high", dest, reference=ref, basis=base))


def o32_verify_gp(elf, tables, functions):
    """Confirm that _gp_disp is relative to the function address held in $25."""
    starts = {(symbol.section, symbol.offset) for symbol in functions}
    hi, lo = 5, 6
    sites = {hi: set(), lo: set()}
    if any(symbol.name == "_gp_disp" and symbol.section for table in tables.values() for symbol in table):
        raise ValueError("MIPS O32 cannot define the reserved _gp_disp symbol")
    for index, section in enumerate(elf.sections):
        if section.type != 9 or not elf.sections[section.info].flags & 4:
            continue
        for offset, sym, kind, _ in elf.rel32(index):
            if tables[section.link][sym].name != "_gp_disp":
                continue
            start = section.info, offset - (4 if kind == lo else 0)
            if kind not in sites or start not in starts or start in sites[kind]:
                raise ValueError("MIPS O32 _gp_disp requires an adjacent HI16/LO16 pair at function entry")
            sites[kind].add(start)
    if sites[hi] != sites[lo]:
        raise ValueError("MIPS O32 _gp_disp requires a complete HI16/LO16 pair")


def o32_bind_got(inst, local_symbols):
    ref = inst.reference
    if ref is None or ref.kind != "mips_o32_got":
        return inst
    if ref.symbol in local_symbols:
        # Local R_MIPS_GOT16 contains a page address and needs the matching LO16.
        return replace(inst, op="reloc_high", reference=replace(ref, kind="mips_got_page"))
    return replace(inst, reference=replace(ref, kind="mips_got_disp"))


def entry_registers(line, name, locations, pic, abi, fp_mode):
    lift = Lift(line, abi, fp_mode=fp_mode)
    if pic:
        lift.emit("reloc_high", "r25", reference=reference(name, "mips_entry"))
    for loc in locations:
        if loc.floating and loc.type == "f64":
            unpack(lift, loc.name, loc.type, loc.name)
    return lift.code


def cp_directive(line, op, args, pic, saved_offset):
    """Expand the N64 assembler's stack-save GOT directives."""
    if not pic:
        raise ValueError("MIPS GOT setup directives require PIC mode")
    if op == ".cpreturn":
        if args or saved_offset is None:
            raise ValueError("MIPS .cpreturn requires a preceding stack-based .cpsetup")
        return (Instruction(line, RESTORE_REGISTER, "r28", (saved_offset,)),), saved_offset
    if len(args) != 3 or operand(args[0]) != "r25" or not re.fullmatch(INTEGER, args[1]):
        raise ValueError("MIPS .cpsetup requires $25, a stack offset, and the function symbol")
    offset = literal(args[1])
    if not -32768 <= offset <= 32767 or offset % 8:
        raise ValueError("MIPS .cpsetup requires an aligned signed 16-bit stack offset")
    return (
        Instruction(line, "reloc_check", "", reference=reference(args[2], "mips_entry"), basis="r25"),
        Instruction(line, SAVE_REGISTER, "r28", (offset,)),
        Instruction(line, "reloc_high", "r28", reference=reference(args[2], "mips_gp")),
    ), offset


class Lift:
    def __init__(self, line, abi, code=None, nan2008=False, fp_mode=None):
        self.line = line
        self.abi = abi
        self.fp_mode = fp_mode
        self.fp64 = abi not in MIPS_O32 or fp_mode == "fp64"
        self.code = [] if code is None else code
        self.nan2008 = nan2008

    def emit(self, op, dest="", *args, **fields):
        self.code.append(Instruction(self.line, op, dest, args, **fields))

    def value(self, op, *args):
        result = f"$mips_{self.line}_{len(self.code)}"
        self.emit(op, result, *args)
        return result

    def memory(self, name, args, fp_value=None):
        operation = (LOAD | STORE)[name]
        if self.abi in MIPS_O32 and name == "lw":
            operation = "load32"
        match = MEMORY.fullmatch(args[1])
        if not match:
            raise ValueError("MIPS memory requires an immediate displacement and base register")
        base = register(match[2])
        reg = register(args[0]) if fp_value is None else fp_value
        load = name in LOAD
        displacement = match[1] or "0"
        if displacement.startswith(("%tp", "%dtp", "%gottprel")):
            value = operand(args[0]) if fp_value is None else fp_value
            if tls.memory(self, displacement, operation, value, operand(match[2]), reference):
                return
        got = GOT_RELOC.fullmatch(displacement)
        if got and got[1] != "got_ofst":
            if fp_value is not None:
                raise ValueError("MIPS floating memory cannot load a GOT address")
            basis, dest = operand(match[2]), operand(args[0])
            o32 = self.abi in MIPS_O32
            if not basis or not dest or name != ("lw" if o32 else "ld"):
                raise ValueError("MIPS GOT entry requires a native pointer load and writable register")
            if got[1] == "got" and not o32:
                raise ValueError("MIPS %got is only supported for O32")
            kind = {"got": "o32_got", "got_lo": "got_hi", "call_lo": "call_hi"}.get(got[1], got[1])
            ref = reference(got[2], f"mips_{kind}")
            if got[1] in ({"got", "call16", "call_lo"} if o32 else {"call16", "call_lo"}) and ref.symbol == tls.RESOLVER:
                if ref.offset:
                    raise ValueError("MIPS TLS resolver GOT entry cannot have an addend")
                kind = tls.ENTRY_LOW if got[1] == "call_lo" else tls.ENTRY
                self.emit("reloc_high", dest, reference=replace(ref, kind=kind), basis=basis)
            else:
                self.emit("reloc_high" if got[1] == "got_page" else "data_addr", dest, reference=ref, basis=basis)
            return
        if reloc := got or RELOC.fullmatch(match[1] or ""):
            basis = operand(match[2])
            value = operand(args[0]) if fp_value is None else fp_value
            if not basis:
                raise ValueError("MIPS low relocation requires a base register")
            ref = reference(reloc[2], "mips_got_page" if got else "mips_abs")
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
        o32 = self.abi in MIPS_O32
        word_transfer = {"load32", "store32"} if o32 else {"load64", "store64"}
        if o32 and operation in word_transfer and base == "sp" and reg in CALLEE_SAVED[self.abi]:
            if load:
                self.emit(FRAME_PRESERVED_LOAD, reg, disp)
            else:
                self.emit(FRAME_PRESERVED_STORE, "", disp, reg)
            return
        if operation in word_transfer and (reg == LINK or base == "sp" and reg in CALLEE_SAVED[self.abi]):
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

    def floating_memory(self, op, args):
        o32 = self.abi in MIPS_O32
        reg = fpr(args[0])
        integer_op = FP_MEMORY[FP_INDEXED.get(op, op)]
        load = integer_op in LOAD
        precision = "f32" if integer_op in {"lwu", "sw"} else "f64"
        if op in FP_INDEXED:
            match = INDEXED_MEMORY.fullmatch(args[1])
            if not match:
                raise ValueError("MIPS indexed floating memory requires two address registers")
            address = self.value("i386_add" if o32 else "add", *map(operand, match.groups()))
            if load:
                unpack(self, reg, precision, self.value(LOAD[integer_op], address, 0))
            else:
                self.emit(STORE[integer_op], "", address, 0, pack(self, reg, precision))
            return
        match = MEMORY.fullmatch(args[1])
        saved = MIPS_O32_FP64_SAVED_FPR if self.fp64 else MIPS_O32_SAVED_FPR
        if (o32 and reg + "_lo" in saved and match and register(match[2]) in {"sp", "r30"}
                and re.fullmatch(INTEGER, match[1] or "0")):
            offset = literal(match[1] or "0")
            basis = "r30" if register(match[2]) == "r30" else None
            if not -32768 <= offset <= 32767:
                raise ValueError("MIPS memory displacement requires a signed 16-bit offset")
            words = (reg + "_lo", double_high(self, reg)) if precision == "f64" else (reg + "_lo",)
            if len(words) == 2 and self.abi == "mips":
                words = words[::-1]
            for i, word in enumerate(words):
                location = offset + 4 * i
                alignment = 8 if len(words) == 2 and i == 0 else 4
                if load:
                    self.emit(FRAME_PRESERVED_LOAD, word, location, basis=basis, alignment=alignment)
                else:
                    self.emit(FRAME_PRESERVED_STORE, "", location, word, basis=basis, alignment=alignment)
            return
        if (not o32 and precision == "f64" and reg + "_lo" in MIPS_SAVED_FPR and match
                and register(match[2]) == "sp" and re.fullmatch(INTEGER, match[1] or "0")):
            offset = literal(match[1] or "0")
            if not -32768 <= offset <= 32767:
                raise ValueError("MIPS memory displacement requires a signed 16-bit offset")
            self.emit(RESTORE_REGISTER if load else SAVE_REGISTER, reg + "_lo", offset)
            if load:
                self.emit("undef", reg + "_hi")
            return
        if load:
            bits = f"$mips_fp_load_{self.line}"
            self.memory(integer_op, args, bits)
            unpack(self, reg, precision, bits)
        else:
            self.memory(integer_op, args, pack(self, reg, precision))

    def msa_memory(self, op, value, base, offset):
        if base == LINK:
            raise ValueError("MIPS MSA memory cannot address through the opaque link register")
        load = op.startswith("load")
        if base == "sp":
            self.emit("frame_" + op, value if load else "", *((offset,) if load else (offset, value)))
        else:
            address = (0 if base == "zero" else base, offset)
            self.emit(op, value if load else "", *(address if load else (*address, value)), bytewise=True)

    def partial_memory(self, op, args, paired, frame_residue=None, defer=True):
        base, displacement = partial_address(args[1])
        reg = operand(args[0])
        if base == LINK:
            raise ValueError("MIPS partial access cannot address memory through the opaque link register")
        load = op in PARTIAL_LOADS
        if base == "r30" and defer:
            self.emit("mips_" + op, reg if load and reg else "", *args, int(paired))
            return
        frame = base == "sp" or frame_residue is not None
        basis = "r30" if frame_residue is not None else None
        size = 8 if op[1] == "d" else 4
        left = op.endswith("l")
        ascending = (self.abi in {"mips", "mips64"}) == left
        step = 1 if ascending else -1
        if frame:
            lane = (displacement + (frame_residue or 0)) % size
            maximum = size - lane if ascending else lane + 1
        else:
            address = self.value("add", 0 if base == "zero" else base, displacement)
            lane = self.value("and", address, size - 1)
            limit = self.value("sub" if ascending else "add", size if ascending else 1, lane)
            maximum = size
        result = None
        if load and reg:
            start = 0 if paired or frame and maximum == size else reg
            result = self.value("mov", start)
        done = f"$mips_partial_done_{self.line}"
        for index in range(maximum):
            if index and not frame:
                self.emit("brz", done, self.value("ult", index, limit))
            shift = 8 * (size - 1 - index if left else index)
            offset = index * step
            location = (displacement + offset,) if frame else (address, offset)
            if load:
                if frame:
                    byte = f"$mips_partial_byte_{self.line}_{index}"
                    self.emit("frame_load8", byte, *location, basis=basis)
                else:
                    byte = self.value("load8", *location)
                if result is not None:
                    inserted = self.value("shl", byte, shift) if shift else byte
                    retained = self.value("and", result, ~(0xff << shift))
                    self.emit("or", result, retained, inserted)
            else:
                byte = self.value("lshr", reg, shift) if shift else reg
                self.emit("frame_store8" if frame else "store8", "", *location, byte, basis=basis)
        if not frame:
            self.emit("label", done)
        if result is not None:
            self.emit("mov" if size == 8 else "mov32" if self.abi in MIPS_O32 else "mov32s", reg, result)

    def branch(self, label, predicate=None):
        if not re.fullmatch(LABEL, label):
            raise ValueError("MIPS control transfer requires a local label")
        if predicate is None:
            self.emit("jmp", label)
        else:
            self.emit("br", label, predicate)

    def pack_o32(self, first, second):
        low, high = (second, first) if self.abi == "mips" else (first, second)
        return self.value("or", self.value("and", low, 0xffffffff), self.value("shl", high, 32))

    def call(self, callee, contract, tail, pointer):
        o32 = self.abi in MIPS_O32
        inputs = [pointer] if pointer is not None else []
        for loc in argument_layout(self.abi, contract):
            if loc.offset is None:
                if o32 and loc.upper:
                    inputs.append(self.pack_o32(loc.name, loc.upper))
                else:
                    inputs.append(pack(self, loc.name, loc.type) if loc.floating and loc.type == "f64" else loc.name)
                    if loc.upper:
                        inputs.append(loc.upper)
            else:
                for offset in range(loc.offset, loc.offset + loc.width // 8, 8):
                    value = f"$mips_arg_{self.line}_{offset}"
                    self.emit(f"frame_load{min(loc.width, 64)}", value, offset)
                    inputs.append(value)
        op = "tailcall" if tail else "call"
        if pointer is not None:
            op += "_indirect"
        vector = contract.result in VECTOR_TYPES
        dest = ("r2" if vector else result_register(self.abi, contract, "r2")) if not tail else ""
        upper = "r3" if not tail and vector else None
        wide = o32 and not tail and o32_pair_result(contract)
        result = f"$mips_call_result_{self.line}" if wide else dest
        self.emit(op, result, *inputs, callee=callee, signature=contract, upper=upper)
        if not tail:
            if wide:
                low, high = ("r3", "r2") if self.abi == "mips" else ("r2", "r3")
                self.emit("mov32", low, result)
                self.emit("lshr", high, result, 32)
            preserved_result = {dest}
            if contract.result == "f64" and not wide:
                unpack(self, dest, contract.result, dest)
                preserved_result.update((dest + "_lo", double_high(self, dest)))
            if upper or wide:
                preserved_result.add("r3")
            for reg in volatile_registers(self):
                if reg not in preserved_result:
                    self.emit("undef", reg)


def bind_partial_frame(function):
    """Use the source frame's alignment even when the target stack is laid out differently."""
    frame_offsets = [inst.operands[0] for inst in function.instructions
                     if inst.op == FRAME_ANCHOR and inst.destination == "r30"]
    code = []
    for inst in function.instructions:
        op = inst.op.removeprefix("mips_")
        if op not in PARTIAL_LOADS | PARTIAL_STORES:
            code.append(inst)
            continue
        residues = {offset % (8 if op[1] == "d" else 4) for offset in frame_offsets}
        if len(residues) > 1:
            raise ValueError(f"line {inst.line}: MIPS partial access needs a fixed frame pointer alignment")
        *args, paired = inst.operands
        lift = Lift(inst.line, function.native_abi, code)
        lift.partial_memory(op, args, paired, frame_residue=next(iter(residues), None), defer=False)
    return replace(function, instructions=code)


def ordinary(lift, op, args, in_slot=False, paired=False):
    start = len(lift.code)
    o32 = lift.abi in MIPS_O32
    if tls.immediate(lift, op, args, operand, reference):
        return
    if o32:
        if op in {"addu", "or"} and len(args) == 3 and args[2] in {"$0", "$zero"}:
            op, args = "move", args[:2]
        elif op in {"addu", "or"} and len(args) == 3 and args[1] in {"$0", "$zero"}:
            op, args = "move", (args[0], args[2])
        if op == "lui" and len(args) == 2 and (reloc := RELOC.fullmatch(args[1])) and reloc[1] == "hi":
            if not (dest := operand(args[0])):
                raise ValueError("MIPS address prefix requires a writable register")
            kind = "mips_o32_gp_disp_hi" if reloc[2] == "_gp_disp" else "mips_abs"
            lift.emit("reloc_high", dest, reference=reference(reloc[2], kind))
            return
        got_load = (op == "lw" and len(args) == 2
                    and re.match(r"%(?:got|call16|got_lo|call_lo|gottprel)\([^()]+\)\s*\(", args[1]))
        absolute_low = (len(args) == 2 and op in LOAD | STORE
                        and re.match(r"%(?:lo|tprel_lo|dtprel_lo)\([^()]+\)\s*\(", args[1])
                        or len(args) == 3 and op == "addiu" and re.fullmatch(r"%lo\([^()]+\)", args[2]))
        fp_relocated = (op in FP_MEMORY and len(args) == 2
                        and re.match(r"%(?:lo|tprel_lo|dtprel_lo)\([^()]+\)\s*\(", args[1]))
        unsupported = (op.startswith("d") and op not in {"div", "divu", "div.s", "div.d"}
                       or op in {"ld", "sd", "lwu"}
                       or not (got_load or absolute_low or fp_relocated) and any("%" in arg for arg in args))
        if unsupported:
            raise ValueError(f"unsupported MIPS O32 instruction or relocation: {op}")
    ordinary_instruction(lift, op, args, in_slot, paired)
    if o32 and op not in {"move", "lw", "addu", "addiu", "subu", *PARTIAL_LOADS, "movn", "movz", "movt", "movf"}:
        destinations = {dest for inst in lift.code[start:] for dest in register_effects(inst)[0]
                        if re.fullmatch(r"r[0-9]+", dest)}
        for dest in sorted(destinations):
            lift.emit("mov32", dest, dest)


def trap_compare(lift, op, args):
    immediate = "i" in op
    if len(args) != 2 and (immediate or len(args) != 3):
        raise ValueError(f"invalid operands for MIPS {op}")
    left = operand(args[0])
    right = literal(args[1]) if immediate else operand(args[1])
    comparison = TRAP_COMPARE[op]
    if lift.abi in MIPS_O32:
        if comparison.startswith("s"):
            left, right = (lift.value("mov32s", value) for value in (left, right))
        elif immediate:
            right &= 0xffffffff
    lift.emit("trap_if", "", lift.value(comparison, left, right))


def arithmetic_immediate(text):
    return ~literal(text[1:].strip()) if text.startswith("~") else literal(text)


def trap_arithmetic(lift, op, args, dest):
    wide = op.startswith("d")
    action = op.removeprefix("d")
    subtract = action in {"sub", "subi", "neg"}
    if action == "neg" and len(args) == 2:
        left, right = 0, operand(args[1])
    elif action != "neg" and len(args) in {2, 3}:
        left = operand(args[-2])
        if not action.endswith("i") and args[-1].startswith("$"):
            right = operand(args[-1])
        else:
            right = arithmetic_immediate(args[-1])
            if action == "addi" and -32768 <= right <= 65535:
                right = (right & 0x7fff) - (right & 0x8000)
            elif not -32768 <= (-right if subtract else right) <= 32767:
                raise ValueError(f"MIPS {op} immediate requires a single signed 16-bit instruction")
    else:
        raise ValueError(f"invalid operands for MIPS {op}")

    if not wide:
        left, right = (lift.value("mov32s", value) for value in (left, right))
    result = lift.value("sub" if subtract else "add", left, right)
    if wide:
        # Overflow changes the sign of the left operand only for the relevant operand signs.
        changed = lift.value("xor", left, result)
        other = lift.value("xor", left if subtract else result, right)
        overflow = lift.value("slt", lift.value("and", changed, other), 0)
    else:
        word = lift.value("mov32s", result)
        overflow = lift.value("ne", result, word)
        result = word
    lift.emit("trap_if", "", overflow)
    lift.emit("mov", dest, result)


def ordinary_instruction(lift, op, args, in_slot=False, paired=False):
    if op == "nop" and not args:
        return
    if op == "sync":
        if args and (len(args) != 1 or literal(args[0]) != 0):
            raise ValueError("unsupported MIPS instruction sync with nonzero subtype")
        lift.emit("fence")
        return
    if op in LOAD | STORE and len(args) == 2:
        lift.memory(op, args)
        return
    if op in PARTIAL_LOADS | PARTIAL_STORES and len(args) == 2:
        lift.partial_memory(op, args, paired)
        return
    start = len(lift.code)
    if op in FP_MEMORY.keys() | FP_INDEXED.keys() and len(args) == 2:
        lift.floating_memory(op, args)
        scalar_write_aliases(lift, start)
        return
    if lift_float(lift, op, args, operand):
        scalar_write_aliases(lift, start)
        return
    if lift_msa(lift, op, args, operand, literal, partial_address):
        return
    if op == "daddiu" and len(args) == 3 and (gp := GP_RELOC.fullmatch(args[2])) and gp[1] == "lo":
        dest, basis = map(operand, args[:2])
        if not dest or not basis:
            raise ValueError("MIPS GOT base completion requires writable registers")
        lift.emit("reloc_check", "", reference=reference(gp[2], "mips_gp_partial"), basis=basis)
        lift.emit("reloc_high", dest, reference=reference(gp[2], "mips_gp"))
        return
    if op in TRAP_COMPARE:
        trap_compare(lift, op, args)
        return
    if not args:
        raise ValueError(f"unsupported MIPS instruction {op}")
    dest = register(args[0])
    frame_add = "addiu" if lift.abi in MIPS_O32 else "daddiu"
    if (op == frame_add and len(args) == 3 and (reloc := RELOC.fullmatch(args[2]) or GOT_RELOC.fullmatch(args[2]))
            and reloc[1] in {"lo", "got_ofst"}):
        basis = operand(args[1])
        if not basis:
            raise ValueError("MIPS low relocation requires a base register")
        if lift.abi in MIPS_O32 and reloc[2] == "_gp_disp":
            dest = operand(args[0])
            if not dest:
                raise ValueError("MIPS O32 GOT setup requires a writable register")
            lift.emit("reloc_high", dest, basis=basis, reference=reference("_gp_disp", "mips_o32_gp_disp"))
            return
        kind = "mips_abs" if reloc[1] == "lo" else "mips_got_page"
        lift.emit("data_addr", operand(args[0]) or "$mips_discard", reference=reference(reloc[2], kind), basis=basis)
        return
    if op in {frame_add, "move"} and len(args) == (3 if op == frame_add else 2):
        src = register(args[1])
        offset = literal(args[2]) if op == frame_add else 0
        if dest == "sp" and src == "sp":
            lift.emit(STACK_ADJUST, "", -offset)
            return
        if src == "sp" and (dest == "r30" or (lift.abi in MIPS_O32 and dest not in {"zero", LINK})):
            lift.emit(FRAME_ANCHOR, dest, offset)
            return
        if dest == "sp" and src == "r30":
            lift.emit(STACK_RESET, "", offset, basis="r30")
            return
    dest = operand(args[0]) or "$mips_discard"
    if op in TRAP_ARITHMETIC:
        trap_arithmetic(lift, op, args, dest)
    elif op in ALU and len(args) == 3:
        right = literal(args[2]) if op in IMMEDIATE_ALU else operand(args[2])
        left = operand(args[1])
        if lift.abi in MIPS_O32 and op.startswith("slt"):
            extend = "mov32" if op.endswith("u") else "mov32s"
            left, right = (lift.value(extend, value) for value in (left, right))
        operation = ALU[op]
        if lift.abi in MIPS_O32 and op in {"addu", "addiu", "subu"}:
            operation = "i386_sub" if op == "subu" else "i386_add"
        lift.emit(operation, dest, left, right)
        if op == "mul":
            for reg in ("hi", "lo"):
                lift.emit("undef", reg)
    elif op in SHIFT and len(args) == 3:
        action, variable, high = SHIFT[op]
        amount = operand(args[2]) if variable else literal(args[2]) + 32 * high
        lift.emit(action, dest, operand(args[1]), amount)
    elif op in {"rotr", "rotrv", "drotr", "drotr32", "drotrv"} and len(args) == 3:
        narrow = "" if op.startswith("d") else "32"
        value = operand(args[1])
        amount = operand(args[2]) if op.endswith("v") else literal(args[2]) + 32 * (op == "drotr32")
        reverse = lift.value("sub", 0, amount)
        right = lift.value(f"lshr{narrow}", value, amount)
        left = lift.value(f"shl{narrow}", value, reverse)
        lift.emit("or32s" if narrow else "or", dest, left, right)
    elif op in {"wsbh", "dsbh", "dshd"} and len(args) == 2:
        source = operand(args[1])
        shift = 16 if op == "dshd" else 8
        mask = {"wsbh": 0x00ff00ff, "dsbh": 0x00ff00ff00ff00ff, "dshd": 0x0000ffff0000ffff}[op]
        even = lift.value("and", source, mask)
        odd = lift.value("and", lift.value("lshr", source, shift), mask)
        pairs = lift.value("or", lift.value("shl", even, shift), odd)
        if op == "dshd":
            lift.emit("or", dest, lift.value("shl", pairs, 32), lift.value("lshr", pairs, 32))
        else:
            lift.emit("mov32s" if op == "wsbh" else "mov", dest, pairs)
    elif op in {"clz", "clo", "dclz", "dclo"} and len(args) == 2:
        value = operand(args[1])
        count = "clz64" if op.startswith("d") else "clz32"
        lift.emit(count, dest, lift.value("xor", value, -1) if op.endswith("o") else value)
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
    elif op in {"movn", "movz", "movt", "movf"} and len(args) == 3:
        value = operand(args[1])
        condition = fp_condition(args[2]) if op in {"movt", "movf"} else operand(args[2])
        if dest != "$mips_discard":
            pred = lift.value("ne" if op in {"movn", "movt"} else "eq", condition, 0)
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
    elif op in {"dmult", "dmultu"} and len(args) == 2:
        a, b = map(operand, args)
        lift.emit("mul", "lo", a, b)
        lift.emit("mul_hi_unsigned" if op == "dmultu" else "mul_hi_signed", "hi", a, b)
    elif op in {"mult", "multu", "madd", "maddu", "msub", "msubu"} and len(args) == 2:
        extend = "mov32" if op.endswith("u") else "mov32s"
        a, b = (lift.value(extend, operand(arg)) for arg in args)
        product = lift.value("mul", a, b)
        if not op.startswith("mult"):
            high = lift.value("shl", "hi", 32)
            accumulator = lift.value("or", high, lift.value("mov32", "lo"))
            product = lift.value("add" if op.startswith("madd") else "sub", accumulator, product)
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
    width = 64 if op in {"ddiv", "ddivu"} else 32
    prefix = "u" if op.endswith("u") else "s"
    lift.emit(f"mips_{prefix}divmod{width}", "lo", a, b, extra_outputs=("hi",))


def o32_pair_result(contract):
    return contract.result == "u64" or (contract.result == "f64" and contract.mips_o32_float == "soft")


def delay_instruction(lift, slot, allow_link_save=False):
    line, op, args = slot
    link_save = allow_link_save and op == ("sw" if lift.abi in MIPS_O32 else "sd") and len(args) == 2 and args[0] in {"$ra", "$31"}
    if not link_save and any(re.search(r"\$(?:ra|31)\b", arg) for arg in args):
        raise ValueError(f"line {line}: a MIPS delay slot cannot access the opaque link register")
    ordinary(Lift(line, lift.abi, lift.code, lift.nan2008, lift.fp_mode), op, args, in_slot=True)


def switch_instruction(line, dispatch, abi, name, nan2008, fp_mode=None):
    lift = Lift(line, abi, nan2008=nan2008, fp_mode=fp_mode)
    if dispatch.gp:
        lift.emit("reloc_check", "", reference=reference(name, "mips_gp"), basis=dispatch.gp)
    index = lift.value("mov32" if abi in MIPS_O32 else "mov", dispatch.index)
    lift.emit("shl", dispatch.scaled, index, 2 if abi in MIPS_O32 else 3)
    for register in dict.fromkeys(dispatch.clobbers):
        lift.emit("undef", register)
    delay_instruction(lift, dispatch.delay, allow_link_save=True)
    lift.emit("switch", "", index, cases=tuple(enumerate(dispatch.labels)))
    return lift.code


def instruction(line, op, args, contracts, name, indirect, delayed, abi, hinted=None, nan2008=False, paired=False,
                atomic=None, gp_restore=None, pic=False):
    lift = Lift(line, abi, nan2008=nan2008, fp_mode=contracts[name].mips_o32_float)
    abi_name = "O32" if abi in MIPS_O32 else "N64"
    if atomic:
        linked, width = atomic
        base, offset = partial_address(args[1])
        base = 0 if base == "zero" else base
        dest = register(args[0])
        observed = f"$mips_ll_{linked}"
        if line == linked:
            load = "load32" if abi in MIPS_O32 else "load32s" if width == 4 else "load64"
            lift.emit(load, observed, base, offset)
            lift.emit("mov", dest, observed)
        else:
            lift.emit(f"mips_sc{width * 8}", dest, base, offset, observed, dest)
        return lift.code
    if op == ".cprestore" and abi in MIPS_O32:
        if pic:
            offset = o32_cprestore_offset(line, args)
            if offset > 32767:
                # The assembler uses $at to form the address for a large store.
                lift.emit("undef", "r1")
            lift.emit("frame_store32", "", offset, "r28", alignment=4)
        return lift.code
    if op == ".cpload" and abi in MIPS_O32:
        if not pic:
            return lift.code
        if len(args) != 1 or operand(args[0]) != "r25":
            raise ValueError("MIPS O32 .cpload requires the entry register $25")
        lift.emit("reloc_check", basis="r25", reference=reference(name, "mips_entry"))
        lift.emit("reloc_high", "r28", reference=reference(name, "mips_gp"))
        return lift.code
    if op not in CONTROL:
        ordinary(lift, op, args, paired=paired)
        return lift.code
    condition_op = LIKELY.get(op, op)
    if condition_op in COMPARISON.keys() | FP_BRANCH:
        if condition_op in FP_BRANCH:
            if len(args) not in {1, 2}:
                raise ValueError(f"invalid operands for MIPS {op}")
            cc = fp_condition(args[0]) if len(args) == 2 else "fcc0"
            predicate = lift.value("ne" if condition_op == "bc1t" else "eq", cc, 0)
        else:
            count = 2 if condition_op in {"beq", "bne"} else 1
            if len(args) != count + 1:
                raise ValueError(f"invalid operands for MIPS {op}")
            left, right = operand(args[0]), operand(args[1]) if count == 2 else 0
            comparison = COMPARISON[condition_op]
            if abi in MIPS_O32 and comparison.startswith("s"):
                left = lift.value("mov32s", left)
            predicate = lift.value(comparison, left, right)
        if op in LIKELY:
            taken, done = f"$mips_taken_{line}", f"$mips_done_{line}"
            lift.emit("br", taken, predicate)
            lift.emit("jmp", done)
            lift.emit("label", taken)
        delay_instruction(lift, delayed[line])
        if op in LIKELY:
            lift.branch(args[-1])
            lift.emit("label", done)
        else:
            lift.branch(args[-1], predicate)
        return lift.code

    if gp_restore is not None:
        if len(args) == 1 and re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*", args[0]):
            hinted = args[0]
            if hinted == tls.RESOLVER:
                lift.emit("reloc_high", "r25", reference=reference(hinted, tls.ENTRY), basis="r28")
            else:
                lift.emit("data_addr", "r25", reference=reference(hinted, "mips_call16"), basis="r28")
            args = ["$25"]
        op = "jalr"
    elif op == "jal" and args and args[0].startswith("$"):
        op = "jalr"

    pointer, returning = None, False
    if op in {"jr", "jalr"}:
        if len(args) == 2 and op == "jalr" and register(args[0]) == LINK:
            args = args[1:]
        if len(args) != 1:
            raise ValueError(f"invalid operands for MIPS {op}")
        returning = op == "jr" and register(args[0]) == LINK
        if not returning:
            source = operand(args[0])
            if hinted:
                if source != "r25":
                    raise ValueError(f"MIPS JALR relocation requires the {abi_name} entry register $25")
                if hinted == tls.RESOLVER and op != "jalr":
                    raise ValueError("MIPS TLS resolver requires a linked call")
                kind = tls.ENTRY_CHECK if hinted == tls.RESOLVER else "mips_code_address"
                lift.emit("reloc_check", "", reference=reference(hinted, kind), basis=source)
            else:
                pointer = lift.value("mov", source)
        elif hinted:
            raise ValueError("MIPS JALR relocation cannot target a return")
    elif len(args) != 1:
        raise ValueError(f"invalid operands for MIPS {op}")

    before_slot = len(lift.code)
    if gp_restore is None:
        delay_instruction(lift, delayed[line])
    if hinted and any("r25" in writes or "r25" in kills
                      for writes, kills in map(register_effects, lift.code[before_slot:])):
        raise ValueError(f"MIPS JALR delay slot overwrites the {abi_name} entry register $25")
    if returning:
        contract = contracts[name]
        if contract.result in VECTOR_TYPES:
            lift.emit("ret", "", "r2", "r3")
        else:
            result = result_register(abi, contract, "r2")
            if abi in MIPS_O32 and o32_pair_result(contract):
                result = lift.pack_o32("r2", "r3")
            elif contract.result == "f64":
                result = pack(lift, result, contract.result)
            lift.emit("ret", "", *((result,) if result else ()))
    elif hinted == tls.RESOLVER:
        tls.resolver_call(lift, volatile_registers(lift))
    elif hinted:
        if hinted not in contracts:
            raise ValueError(f"MIPS call requires a signature for {hinted}")
        lift.call(hinted, contracts[hinted], op == "jr", None)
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
    if gp_restore is not None:
        lift.emit("frame_load32", "r28", gp_restore, alignment=4)
    return lift.code
