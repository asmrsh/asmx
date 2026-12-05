"""ARMv7 instruction lifting with Ghidra's SLEIGH via pypcode."""

from dataclasses import dataclass, replace
import re
import subprocess

import asmx_arm_jump as jump
import asmx_arm_tls as tls
from asmx_arm_aeabi import floating_helpers
from asmx_arm_frame import CONDITION, PRESERVED, core, frame_pointers, lower_frame
from asmx_data import Elf, Reference, STT_TLS, SYMBOL_NAME, clean_line, render_data, text_source
from asmx_tls import MODULE_OFFSET, TP, TLS_BOUNDARY, TLS_BOUNDARY_ARM_DESC
from asmx_frame import LINK
from asmx_neon import Neon, override as neon_override
from asmx_neon_memory import decode as neon_transfer, lower_transfer
from asmx_ir import (Function, IDENT, LABEL, TERMINATORS, Instruction, blocks_for, control_flow,
                     pack_word_pair, register_effects)
from asmx_types import (ARGUMENT_REGISTERS, VECTOR_TYPES, Signature, argument_layout, arm_pair_result,
                        result_register, vector_register_halves, vfp_lanes)
from asmx_vfp import (
    FLOAT_OPS, FPSCR_FLAGS, VFP_REGISTERS, VFP_VOLATILE, lower_vfp_override, pack_vfp, split_vfp, vfp_override,
)

ARMV7_TRIPLE = "armv7-linux-gnueabihf"
THUMBV7_TRIPLE = "thumbv7-linux-gnueabihf"
ARGUMENTS = ARGUMENT_REGISTERS["armv7"]
REGISTERS = set(ARGUMENTS) | PRESERVED | {"r12"}
CORE_REGISTERS = REGISTERS | {LINK}
FLAGS = {"CY", "NG", "OV", "ZR"}
SCRATCH = {"tmpCY", "tmpNG", "tmpOV", "tmpZR", "shift_carry"}
BX_LR = 0x012FFF1E
MEMORY = "$arm_memory"
# Preserve only metadata that does not change the assembled function's bytes.
METADATA = re.compile(r"\.(?:file|ident|eabi_attribute|cpu|arch|p2align|align|fnstart|fnend|cantunwind|addrsig(?:_sym)?|save|vsave|pad|setfp)(?:\s.*)?")
MEMORY_MNEMONICS = re.compile(
    r"(?:ldr(?:sb|sh|b|h|d)?|str[bhd]?|(?:ldm|stm)(?:ia|ib|da|db|fd|fa|ed|ea)?|vldr|vstr)"
    r"(?:eq|ne|hs|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al|cs|cc)?(?:\.(?:[nw]|8|16|32|64))?"
)
DIRECT = re.compile(rf"(blx|bl|b)({CONDITION})?(\.[nw])?\s+({IDENT})(?:\(PLT\))?", re.IGNORECASE)
PROBE_DISPLACEMENT = 8
TLS_DIRECTIVE = re.compile(
    rf"(?:\.tlsdescseq\s+{SYMBOL_NAME}|\.reloc\s+(?:{SYMBOL_NAME}|[0-9]+[bf])\s*,\s*"
    rf"R_ARM_TLS_(?:LE12|LDO12|IE12GP)\s*,\s*{SYMBOL_NAME})", re.I)
TLS_CALL = re.compile(rf"blx?(?:{CONDITION})?\s+{SYMBOL_NAME}\(tlscall\)", re.I)
HARDWARE_TP = re.compile(
    rf"mrc(?:{CONDITION})?\s+p15\s*,\s*#?0\s*,\s*(\w+)\s*,\s*c13\s*,\s*c0\s*,\s*#?3", re.I)
TLS_PC_ALU = re.compile(
    rf"(add|ldr)(?:{CONDITION})?(?:\.[nw])?\s+(\w+)\s*,\s*(?:\[\s*)?(\w+)"
    r"(?:\s*,\s*(\w+))?\s*\]?", re.I)


@dataclass
class AssemblyFunction:
    name: str
    thumb: bool
    fpu: str
    instructions: list
    body: list
    pools: set
    jump_data: dict


def read_functions(source, thumb, signatures, argc, tls_input=False):
    functions = {}
    current = None
    declared = set(signatures)
    fpu = ""
    lines = [clean_line(raw, "armv7") for raw in source.splitlines()]
    jump_input = jump.candidate_source(lines)
    for index, line in enumerate(lines, 1):
        if not line:
            continue
        tokens = line.split()
        if re.fullmatch(r"\.fpu\s+[a-zA-Z0-9_.+-]+", line):
            if current:
                raise ValueError(f"line {index}: FPU changes inside an ARMv7 function are unsupported")
            fpu = line + "\n"
            continue
        if tokens[0] in {".arm", ".thumb", ".code", ".thumb_func"}:
            if tokens in ([".arm"], [".code", "32"]):
                new_state = False
            elif tokens in ([".thumb"], [".code", "16"]) or re.fullmatch(rf"\.thumb_func(?:\s+{IDENT})?", line):
                new_state = True
            else:
                raise ValueError(f"line {index}: invalid ARMv7 instruction-state directive")
            if current and new_state != current.thumb:
                raise ValueError(f"line {index}: switching between ARM and Thumb within a function is unsupported")
            thumb = new_state
            continue
        if tokens in ([".text"], [".syntax", "unified"]) or METADATA.fullmatch(line):
            if current and line.startswith((".p2align", ".align")):
                if not (tls_input or jump_input):
                    raise ValueError(f"line {index}: alignment padding inside an ARMv7 function is unsupported")
                current.body.append((index, line))
            continue
        declaration = re.fullmatch(rf"\.(?:globl|global)\s+({IDENT})|\.type\s+({IDENT})\s*,\s*%function", line)
        if declaration:
            declared.add(declaration[1] or declaration[2])
            continue
        if re.fullmatch(rf"\.extern\s+{IDENT}", line) or (tls_input and re.fullmatch(
                rf"\.(?:weak|hidden|local)\s+{IDENT}", line)):
            continue
        entry = re.fullmatch(rf"({IDENT}):", line)
        if entry and (not current or entry[1] in declared):
            name = entry[1]
            if name in functions:
                raise ValueError(f"line {index}: duplicate function {name}")
            if name not in signatures and (argc is None or functions):
                raise ValueError(f"line {index}: function {name} requires --signature")
            current = AssemblyFunction(name, thumb, fpu, [], [], set(), {})
            functions[name] = current
        elif current and re.fullmatch(rf"(?:{LABEL}|[0-9]+):", line):
            current.body.append((index, line))
        elif current and jump_input and (entry := jump.data_line(line)):
            current.jump_data[index] = entry
            current.body.append((index, line))
        elif current and tls_input and tls.POOL_WORD.fullmatch(line):
            current.pools.add(index)
            current.body.append((index, line))
        elif current and tls_input and TLS_DIRECTIVE.fullmatch(line):
            current.body.append((index, line))
        elif current and re.fullmatch(r"[A-Za-z](?:[^;:\[\]]|\[[^;\[\]]*\])*", line):
            current.instructions.append((index, line))
            current.body.append((index, line))
        elif current and re.fullmatch(rf"\.size\s+{current.name}\s*,.*", line):
            current = None
        elif re.fullmatch(r'\.section\s+"?\.note\.GNU-stack"?(?:,.*)?', line):
            current = None
        else:
            raise ValueError(f"line {index}: expected an ARMv7 function or local label")
    missing = signatures.keys() - functions.keys()
    if missing:
        raise ValueError(f"signatures without function definitions: {', '.join(sorted(missing))}")
    if not functions or any(not fn.instructions for fn in functions.values()):
        raise ValueError("expected instructions in each ARMv7 function")
    return functions


def assemble(source, clang, triple=ARMV7_TRIPLE, flags=()):
    process = subprocess.run([clang, "--no-default-config", "--target=" + triple, *flags, "-x", "assembler",
                              "-Wa,--fatal-warnings", "-c", "-o", "-", "-"], input=source.encode(),
                             capture_output=True)
    if process.returncode:
        raise ValueError(process.stderr.decode(errors="replace").strip() or f"assembling {triple} failed")
    return process.stdout


def text_section(elf):
    return next(index for index, section in enumerate(elf.sections) if section.name == ".text")


def machine_code(source, clang, triple=ARMV7_TRIPLE, flags=()):
    elf = Elf(assemble(source, clang, triple, flags), "armv7")
    if any(section.type in {4, 9} and section.size for section in elf.sections):
        raise ValueError("ARMv7 input contains relocations")
    return elf.section_data(text_section(elf))


BINARY = {
    "INT_ADD": "add", "INT_SUB": "sub", "INT_MULT": "mul",
    "INT_AND": "and", "INT_OR": "or", "INT_XOR": "xor",
    "BOOL_AND": "and", "BOOL_OR": "or", "BOOL_XOR": "xor",
}
DIVISION = {"INT_DIV": "udiv", "INT_SDIV": "sdiv"}
UNARY = {"BOOL_NEGATE": ("xor", 1), "INT_NEGATE": ("xor", -1), "INT_2COMP": ("sub", 0)}
COMPARE = {
    "INT_EQUAL": "eq", "INT_NOTEQUAL": "ne", "INT_LESS": "ult", "INT_LESSEQUAL": "ule",
    "INT_SLESS": "slt", "INT_SLESSEQUAL": "sle",
}
SHIFTS = {"INT_LEFT": "shl", "INT_RIGHT": "lshr", "INT_SRIGHT": "ashr"}
CONVERSIONS = {"COPY", "INT_SEXT", "INT_ZEXT", "SUBPIECE", "PIECE"}
CARRIES = {"INT_CARRY", "INT_SCARRY", "INT_SBORROW"}
CONTROL = {"BRANCH", "CBRANCH"}
ACCESS = {"LOAD", "STORE"}
VALUE_OPERATIONS = (set(BINARY) | COMPARE.keys() | SHIFTS.keys() | UNARY.keys() | CONVERSIONS | CARRIES
                    | DIVISION.keys() | FLOAT_OPS.keys() | {"FLOAT_FLOAT2FLOAT", "LZCOUNT"})


def label(address):
    return f".arm_{address:x}"


class ScalarPcode:
    architecture = "ARMv7"
    def __init__(self, operations, address, next_address, line, boundaries, it_slots, memory, tls_input=False):
        self.ops = operations
        self.address = address
        self.line = line
        self.next_address = next_address
        self.boundaries = boundaries
        self.it_slots = it_slots
        self.memory = memory
        self.tls_input = tls_input
        self.result = []
        self.temp_count = 0
        self.unique_outputs = {(op.output.offset, op.output.size): op.output for op in operations
                               if op.output is not None and op.output.space.name == "unique"}

    def error(self, message):
        return ValueError(f"line {self.line}: {message}")

    def operand(self, node):
        space = node.space.name
        if node.size not in (1, 2, 4, 8):
            raise self.error(f"unsupported SLEIGH value width {node.size}")
        if space == "const":
            return node.offset & ((1 << (8 * node.size)) - 1)
        if space == "register":
            name = node.getRegisterName()
            if node.size == 4 and name == "lr":
                return LINK
            if (node.size == 4 and name in REGISTERS) or (node.size == 1 and name in FLAGS):
                return name
            if name in VFP_REGISTERS and node.size == (4 if name.startswith("s") else 8):
                return name
            if node.size == 1 and name in SCRATCH:
                return f"$arm_{self.address:x}_{name}"
            if node.size == 4 and name == "mult_addr":
                return f"$arm_{self.address:x}_{name}"
            raise self.error(f"unsupported ARMv7 register {name}")
        if space == "unique":
            return f"$arm_{self.address:x}_{node.offset:x}_{node.size}"
        raise self.error(f"unsupported SLEIGH variable space {space}")

    def write(self, op, destination, *operands):
        self.result.append(Instruction(self.line, op, destination, operands))

    def temporary(self):
        self.temp_count += 1
        return f"$arm_tmp_{self.address:x}_{self.temp_count}"

    def value(self, op, *operands):
        dest = self.temporary()
        self.write(op, dest, *operands)
        return dest

    def read_bits(self, value):
        if isinstance(value, str) and vfp_lanes(value):
            destination = self.temporary()
            self.result.extend(pack_vfp(self.line, value, destination))
            return destination
        return value

    def read_value(self, node):
        key = node.offset, node.size
        if node.space.name == "unique" and key not in self.unique_outputs:
            # Some SLEIGH constructors read a temporary through a narrower alias.
            end = node.offset + node.size
            overlapping = [output for (offset, size), output in self.unique_outputs.items()
                           if offset < end and node.offset < offset + size]
            if len(overlapping) == 1:
                output = overlapping[0]
                if output.offset <= node.offset and end <= output.offset + output.size:
                    value = self.operand(output)
                    if node.offset != output.offset:
                        value = self.value("lshr", value, 8 * (node.offset - output.offset))
                    return self.value("and", value, (1 << (node.size * 8)) - 1)
        return self.read_bits(self.operand(node))

    def set_bits(self, register, value):
        if vfp_lanes(register):
            self.result.extend(split_vfp(self.line, value, register))
        else:
            self.write("mov", register, value)

    def floating(self, op, destination, operands, precision, source=None):
        self.result.append(Instruction(self.line, op, destination, operands, precision=precision, input_type=source))

    def float_value(self, op, operands, precision):
        dest = self.temporary()
        self.floating(op, dest, operands, precision)
        return dest

    def signed(self, value, bits):
        shift = 64 - bits
        if not shift:
            return value
        return self.value("ashr", self.value("shl", value, shift), shift)

    def masked(self, dest, value, bits):
        if bits == 64:
            self.write("mov", dest, value)
        else:
            self.write("and", dest, value, (1 << bits) - 1)

    def branch(self, op, offset, predicate):
        node = op.inputs[0]
        if node.space.name == "ram":
            if node.offset in self.it_slots and not (predicate and node.offset == self.next_address):
                raise self.error("direct branch into a Thumb IT block")
            if node.offset in self.boundaries or (predicate and node.offset == self.next_address):
                return label(node.offset)
        if node.space.name == "const":
            bits = node.size * 8
            value = node.offset & ((1 << bits) - 1)
            delta = (value ^ (1 << (bits - 1))) - (1 << (bits - 1))
            target = offset + delta
            if target == len(self.ops):
                return label(self.next_address)
            if 1 <= target < len(self.ops):
                return f"{label(self.address)}_p{target}"
        raise self.error(f"SLEIGH branch target is outside the assembled {self.architecture} function")

    def lower_value(self, kind, dest, bits, inputs, args):
        if self.tls_input and bits == 32:
            if kind in {"INT_ADD", "INT_SUB"}:
                self.write("arm_tls_add" if kind == "INT_ADD" else "arm_tls_sub", dest, *args)
                return
            if kind == "COPY":
                self.write("mov", dest, args[0])
                return
        if kind in BINARY:
            value = self.value(BINARY[kind], *args)
        elif kind in DIVISION:
            if self.architecture != "ARMv7" or bits not in {32, 64}:
                raise self.error(f"unsupported SLEIGH division operation {kind} with width {bits}")
            self.write(f"{DIVISION[kind]}_total{bits}", dest, *args)
            return
        elif kind in COMPARE:
            comparison = COMPARE[kind]
            if comparison.startswith("s"):
                args = tuple(self.signed(value, node.size * 8) for value, node in zip(args, inputs))
            self.write(comparison, dest, *args)
            return
        elif kind in UNARY:
            operation, constant = UNARY[kind]
            operands = (0, args[0]) if kind == "INT_2COMP" else (args[0], constant)
            value = self.value(operation, *operands)
        elif kind in {"COPY", "INT_ZEXT"}:
            value = args[0]
        elif kind == "INT_SEXT":
            value = self.signed(args[0], inputs[0].size * 8)
        elif kind == "SUBPIECE":
            value = self.value("lshr", args[0], 8 * args[1])
        elif kind == "PIECE":
            value = self.value("or", self.value("shl", args[0], inputs[1].size * 8), args[1])
        elif kind == "LZCOUNT":
            value = self.value("clz" + str(inputs[0].size * 8), args[0])
        elif kind in SHIFTS:
            source, count = args
            if kind == "INT_SRIGHT":
                source = self.signed(source, bits)
                fill = self.value("ashr", source, 63)
            else:
                fill = 0
            shifted = self.value(SHIFTS[kind], source, count)
            in_range = self.value("ult", count, bits)
            value = self.value("select", in_range, shifted, fill)
        elif kind in CARRIES:
            width = inputs[0].size * 8
            if kind == "INT_CARRY":
                maximum = (1 << width) - 1
                remaining = self.value("xor", args[0], maximum)
                self.write("ugt", dest, args[1], remaining)
                return
            operation = "add" if kind == "INT_SCARRY" else "sub"
            a, b = args
            summed = self.value(operation, a, b)
            a_diff = self.value("xor", a, summed)
            b_diff = self.value("xor", b, summed if operation == "add" else a)
            combined = self.value("and", a_diff, b_diff)
            sign = self.value("and", combined, 1 << (width - 1))
            self.write("ne", dest, sign, 0)
            return
        self.masked(dest, value, bits)

    def lower_operation(self, kind, op, compare=False):
        register = self.operand(op.output)
        lanes = vfp_lanes(register)
        dest = self.temporary() if lanes else register
        inputs = op.inputs
        bits = op.output.size * 8
        if kind == "COPY" and register in CORE_REGISTERS and inputs[0].space.name == "register":
            if inputs[0].size == 4 and (source_lanes := vfp_lanes(inputs[0].getRegisterName())):
                # SLEIGH names the low word of D16-D31 after its containing D register.
                self.write("mov32", register, source_lanes[0])
                return
            source = self.operand(inputs[0])
            if source in CORE_REGISTERS:
                self.write("mov", register, source)
                return
        if compare and kind == "INT_SUB" and bits == 32 and inputs[1].space.name == "const" and inputs[1].offset == 0:
            # Preserve full-width target pointers for null checks. The N flag
            # still reads the low word.
            self.write("mov", dest, self.read_value(inputs[0]))
            return
        if kind == "SUBPIECE" and op.output.size == 4 and inputs[1].offset in (0, 4):
            source = self.operand(inputs[0])
            if isinstance(source, str) and (source_lanes := vfp_lanes(source)):
                self.write("mov32", dest, source_lanes[inputs[1].offset // 4])
                return
        args = tuple(map(self.read_value, inputs))
        if kind in FLOAT_OPS or kind == "FLOAT_FLOAT2FLOAT":
            if bits not in (32, 64) or inputs[0].size not in (4, 8):
                raise self.error("unsupported SLEIGH floating-point width")
            source = f"f{8 * inputs[0].size}"
            precision = f"f{bits}"
            if kind == "FLOAT_FLOAT2FLOAT":
                mnemonic = "fpext" if precision == "f64" else "fptrunc"
                if precision == source:
                    mnemonic = "fcopy"
            else:
                mnemonic = FLOAT_OPS[kind]
            self.floating(mnemonic, dest, args, precision, source)
        else:
            self.lower_value(kind, dest, bits, inputs, args)
        if lanes:
            self.set_bits(register, dest)

    def memory_operands(self, op, mnemonic):
        if not (self.memory or self.tls_input):
            raise self.error("unsupported ARMv7 instruction without --arm-memory")
        if (not MEMORY_MNEMONICS.fullmatch(mnemonic) or op.inputs[1].size != 4
                or op.inputs[0].getSpaceFromConst().name != "ram"):
            raise self.error("unsupported ARMv7 memory instruction or address space")
        address = self.read_value(op.inputs[1])
        if self.tls_input:
            return (address, MEMORY) if self.memory else (address,)
        return MEMORY, address

    def translate(self, instruction, predicate=None):
        mnemonic = instruction.split(None, 1)[0].lower() if instruction else ""
        compare = bool(re.fullmatch(rf"cmp(?:{CONDITION})?(?:\.[nw])?", mnemonic))
        branches = {}
        for offset, op in enumerate(self.ops[1:], 1):
            kind = op.opcode.name
            if kind in CONTROL:
                branches[offset] = self.branch(op, offset, offset == predicate)
            elif kind not in ACCESS and kind not in VALUE_OPERATIONS:
                raise self.error(f"unsupported SLEIGH operation {kind}")
            if op.output is not None:
                self.operand(op.output)
        entries = set(branches.values())
        for offset, op in enumerate(self.ops[1:], 1):
            internal = f"{label(self.address)}_p{offset}"
            if internal in entries or (offset > 1 and self.ops[offset - 1].opcode.name == "BRANCH"):
                self.write("label", internal)
            kind = op.opcode.name
            if kind == "BRANCH":
                self.write("jmp", branches[offset])
            elif kind == "CBRANCH":
                self.write("br", branches[offset], self.operand(op.inputs[1]))
            elif kind in ACCESS:
                address = self.memory_operands(op, mnemonic)
                prefix = "arm_tls_" if self.tls_input else ""
                if kind == "LOAD":
                    register = self.operand(op.output)
                    if vfp_lanes(register):
                        self.set_bits(register, self.value(prefix + "load64", *address))
                    else:
                        self.write(f"{prefix}load{op.output.size * 8}", register, *address)
                else:
                    self.write(f"{prefix}store{op.inputs[2].size * 8}", "", *address, self.read_value(op.inputs[2]))
            else:
                self.lower_operation(kind, op, compare)
        return self.result


def remove_dead_pcode(instructions, preserved=PRESERVED | {LINK}):
    """Drop intermediate p-code writes unused across all paths, including dead flag calculations."""
    labels = {inst.destination: i for i, inst in enumerate(instructions) if inst.op == "label"}
    live = [set() for _ in range(len(instructions) + 1)]
    emitted = [False] * len(instructions)
    effects = [register_effects(inst) for inst in instructions]
    changed = True
    while changed:
        changed = False
        for i in range(len(instructions) - 1, -1, -1):
            inst = instructions[i]
            if inst.op in {"jmp", "br"}:
                outgoing = live[labels[inst.destination]]
                if inst.op == "br":
                    outgoing = outgoing | live[i + 1]
            elif inst.op == "switch":
                targets = (name for _, name in inst.cases)
                outgoing = set().union(*(live[labels[name]] for name in targets))
                if inst.destination:
                    outgoing.update(live[labels[inst.destination]])
            else:
                outgoing = set() if inst.op in TERMINATORS else live[i + 1]
            writes, kills = effects[i]
            pure = (writes and not preserved.intersection(writes) and inst.op != "label"
                    and inst.op not in {"call", "call_indirect"} and not inst.op.startswith(("load", "frame_", "data_", "arm_tls_load",
                                                                      "exclusive_", "atomic_")))
            emitted[i] = not pure or bool(set(writes).intersection(outgoing))
            incoming = outgoing
            if emitted[i]:
                incoming = outgoing.difference(writes, kills)
                incoming = incoming | {arg for arg in inst.operands if isinstance(arg, str)}
                if inst.op == "write_part":
                    incoming = incoming | {inst.destination}
                if inst.basis:
                    incoming.add(inst.basis)
            if incoming != live[i]:
                live[i] = incoming
                changed = True
    return [inst for inst, keep in zip(instructions, emitted) if keep]


def instruction_width(code, address, thumb):
    prefix = int.from_bytes(code[address:address + 2], "little")
    return 2 if thumb and prefix >> 11 < 0b11101 else 4


def instruction_encodings(code, thumb, sites=None):
    """Index decoded instructions and preserve the adjacency of Thumb IT blocks."""
    address = 0
    it_state = 0
    encodings = {}
    it_slots = {}
    remaining = iter(sites) if sites is not None else None
    while address < len(code):
        if remaining is not None:
            site = next(remaining, len(code))
            if site < address or site != address and (it_state or not encodings):
                raise ValueError("invalid ARMv7 instruction boundary around a TLS literal pool")
            if site == len(code):
                break
            address = site
        width = instruction_width(code, address, thumb)
        if address + width > len(code):
            raise ValueError("truncated ARMv7 instruction")
        if it_state:
            it_slots[address] = it_state >> 4
            it_state = ((it_state & 0xe0) | ((it_state << 1) & 0x1f)) if it_state & 7 else 0
        prefix = int.from_bytes(code[address:address + 2], "little")
        mask = prefix & 15
        if thumb and prefix >> 8 == 0xBF and mask:
            if address in it_slots:
                raise ValueError("nested Thumb IT blocks are unsupported")
            # ITSTATE<7:4> is the current condition. ARM shifts the low bits
            # after each instruction, including a 32-bit Thumb encoding.
            it_state = prefix & 0xff
        encodings[address] = code[address:address + width]
        address += width
    if it_state:
        raise ValueError("incomplete Thumb IT block")
    return encodings, it_slots


def arm_module(source, argc, signatures, externals, clang, memory=False, thumb=False, external_data=(),
               source_march=None, arm_aapcs=False, indirect=None, soft_float=False):
    indirect = dict(indirect or {})
    for contract in (*signatures.values(), *externals.values(), *indirect.values()):
        if len(contract.parameters) > 65535:
            raise ValueError("native argument count must fit in 16 bits")
    arch = "thumbv7" if thumb else "armv7"
    tls_input = bool(tls.TLS_SYNTAX.search("\n".join(clean_line(line, arch) for line in source.splitlines())))
    code, sections = source, set()
    if tls_input:
        if tls.HELPERS & externals.keys():
            raise ValueError("ARMv7 TLS helpers are resolved by the translator")
        code, sections, _ = text_source(source, arch)
    source_functions = read_functions(code, thumb, signatures, argc, tls_input)
    if source_functions.keys() & externals.keys():
        raise ValueError("a native function cannot have both --signature and --extern")
    if argc is not None:
        signatures = {next(iter(source_functions)): replace(Signature.integers(argc), shorthand=True)}
    if arm_aapcs or soft_float:
        def aapcs_contract(contract):
            if contract.shorthand:
                contract = Signature(("u32",) * len(contract.parameters), "u32")
            return replace(contract, arm_aapcs=True, arm_soft_float=soft_float)

        signatures = {name: aapcs_contract(contract) for name, contract in signatures.items()}
        externals = {name: aapcs_contract(contract) for name, contract in externals.items()}
        indirect = {line: aapcs_contract(contract) for line, contract in indirect.items()}
    contracts = signatures | externals
    helpers = {}
    if soft_float:
        helpers = {symbol: helper for symbol, helper in floating_helpers().items() if symbol not in contracts}
        contracts.update({symbol: helper.signature for symbol, helper in helpers.items()})
    try:
        import pypcode
    except ImportError as error:
        raise ValueError("ARMv7 input requires pypcode (see README)") from error
    flags = (f"-march={source_march}",) if source_march else ()
    if soft_float:
        flags += ("-mfloat-abi=softfp",)
    data, data_names, pointers, tls_names = [], set(), False, set()
    defined = {}
    tls_declarations = ""
    if tls_input:
        triple = THUMBV7_TRIPLE if thumb else ARMV7_TRIPLE
        obj = assemble(source, clang, triple, flags)
        elf = Elf(obj, arch)
        symbols = [symbol for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i)]
        if any(symbol.name in tls.HELPERS and symbol.section for symbol in symbols):
            raise ValueError("ARMv7 TLS input cannot replace a system helper")
        tls_names = {symbol.name for symbol in symbols
                     if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
        defined = {symbol.name: symbol for symbol in symbols if symbol.section}
        declarations = {symbol.name for symbol in symbols if symbol.type == STT_TLS
                        and re.fullmatch(SYMBOL_NAME, symbol.name)}
        local_tls = sorted(declarations & defined.keys())
        external_tls = sorted(declarations - defined.keys())
        # The per-function verifier needs symbol identity but does not need the data bytes.
        tls_declarations = '.section .tbss,"awT",%nobits\n'
        tls_declarations += "".join(f"{symbol}:\n.zero 1\n" for symbol in local_tls)
        tls_declarations += "".join(f".type {symbol}, %tls_object\n" for symbol in external_tls)
    elif external_data:
        raise ValueError("ARMv7 external data requires ELF TLS input")
    functions = [armv7(fn, contracts, clang, memory, pypcode, indirect, tls_input, tls_declarations, flags)
                 for fn in source_functions.values()]
    if indirect:
        lines = ", ".join(map(str, sorted(indirect)))
        raise ValueError(f"--indirect does not match an indirect call at line(s) {lines}")
    if tls_input:
        for function in functions:
            for inst in function.instructions:
                if (inst.reference and inst.reference.kind in {tls.LD_POOL, MODULE_OFFSET, tls.LDO12}
                        and inst.reference.symbol not in defined):
                    raise ValueError(f"line {inst.line}: ARMv7 local-dynamic TLS requires a definition in this module")
        functions = [replace(function, internal=defined[function.name].binding == 0,
                             weak=defined[function.name].binding == 2, hidden=defined[function.name].visibility == 2)
                     for function in functions]
        data, data_names, pointers = render_data(obj, arch, sections, set(external_data), set(contracts),
                                                 tls_names=tls_names)
    if helpers:
        used = {inst.callee for function in functions for inst in function.instructions if inst.callee in helpers}
        for function in functions:
            for index, inst in enumerate(function.instructions):
                if inst.callee in used:
                    function.instructions[index] = replace(inst, callee=helpers[inst.callee].name)
        for symbol in sorted(used):
            helper = helpers[symbol]
            if memory:
                helper = replace(helper, arguments=(*helper.arguments, MEMORY),
                                 signature=target_contract(helper.signature, memory))
            functions.append(helper)
    external_contracts = {name: target_contract(contract, memory) for name, contract in externals.items()}
    return functions, external_contracts, data, data_names, pointers, tls_names


def target_contract(contract, memory):
    return replace(contract, parameters=(*contract.parameters, "u64")) if memory else contract


def direct_sites(function, contracts, tls_input=False):
    assembly = []
    sites = {}
    marked = {line for line, _ in function.instructions} | function.pools | function.jump_data.keys()
    for line, text in function.body:
        if (tls_input or function.jump_data) and line in marked:
            assembly.append(f"asmx_arm_site_{line}:")
        if function.thumb and text.lower().startswith(".tlsdescseq"):
            # Clang encodes the directive as R_ARM_TLS_DESCSEQ even in Thumb state.
            symbol = text.split()[1]
            text = f".reloc ., R_ARM_THM_TLS_DESCSEQ16, {symbol}"
        matched = DIRECT.fullmatch(text)
        if matched:
            opcode, condition, width, callee = matched.groups()
            tail = opcode.lower() == "b"
            named = callee in contracts or tls_input and callee in tls.HELPERS
            if not tail and not named:
                # BLX also accepts a register. That form keeps its normal decoder diagnostic.
                if opcode.lower() != "blx" or core(callee.lower()) not in REGISTERS | {"lr", "sp", "pc"}:
                    raise ValueError(f"line {line}: direct call to {callee} requires a signature")
            if named and (not tail or callee != function.name):
                sites[line] = callee, tail, function.thumb and opcode.lower() == "blx"
                # Assemble a numeric displacement so the decoder sees the actual instruction
                # and condition without requiring relocations to the other translation units.
                suffix = width or (".w" if tail and function.thumb else "")
                text = f"{opcode}{condition or ''}{suffix} {PROBE_DISPLACEMENT}"
        assembly.append(text)
    return "\n".join(assembly), sites


def call_instructions(line, callee, contract, tail, memory, pointer=None):
    arguments = [pointer] if pointer else []
    result = []
    for loc in argument_layout("armv7", contract):
        if loc.offset is None:
            value = loc.name
            if vfp_lanes(loc.name):
                for register in (loc.name, loc.upper) if loc.upper else (loc.name,):
                    value = f"$arm_call_arg_{line}_{register}"
                    result.extend(pack_vfp(line, register, value))
                    arguments.append(value)
                continue
            if loc.upper:
                value = f"$arm_call_arg_{line}_{loc.name}"
                result.extend(pack_word_pair(line, loc.name, loc.upper, value))
            arguments.append(value)
        else:
            width = min(64, loc.width)
            for offset in range(loc.offset, loc.offset + loc.width // 8, width // 8):
                register = f"$arm_call_arg_{line}_{offset}"
                arguments.append(register)
                result.append(Instruction(line, f"frame_load{width}", register, (offset,), alignment=width // 8))
    if memory:
        arguments.append(MEMORY)
    dest = "" if tail else result_register("armv7", contract, "r0")
    wide = not tail and arm_pair_result(contract)
    result_value = f"$arm_call_result_{line}" if wide else dest
    upper = vector_register_halves("armv7", 0)[1] if not tail and contract.result in VECTOR_TYPES else None
    operation = "tailcall" if tail else "call"
    if pointer:
        operation += "_indirect"
    result.append(Instruction(line, operation, result_value, tuple(arguments), callee,
                              signature=target_contract(contract, memory), source_argument_count=len(contract.parameters),
                              upper=upper))
    if not tail:
        if wide or contract.result == "u64":
            result.append(Instruction(line, "mov32", dest, (result_value,)))
        if wide:
            result.append(Instruction(line, "lshr", "r1", (result_value, 32)))
        returned_lanes = set()
        for register in (dest, upper) if upper else (dest,):
            if lanes := vfp_lanes(register):
                result.extend(split_vfp(line, register, register))
                returned_lanes.update(lanes)
        clobbers = (set(ARGUMENTS) | FLAGS | FPSCR_FLAGS | VFP_VOLATILE | {LINK, "r12"}) - returned_lanes - {dest}
        if wide:
            clobbers.remove("r1")
        result.extend(Instruction(line, "undef", register) for register in sorted(clobbers))
    return result


def lower_direct(scalar, tail, probe, predicated, invoke):
    operations = scalar.ops
    expected = CONTROL if tail else {"CALL"}
    transfers = [i for i, op in enumerate(operations) if op.opcode.name in expected
                 and op.inputs[0].space.name == "ram" and op.inputs[0].offset == probe]
    if len(transfers) != 1 or transfers[0] != len(operations) - 1:
        raise scalar.error(f"SLEIGH did not decode the named {scalar.architecture} control transfer")
    offset = transfers[0]
    predicate = skip_predicate(operations[:offset], scalar.next_address)
    conditional = operations[offset].opcode.name == "CBRANCH"
    if predicated and predicate is None and not conditional:
        raise scalar.error(f"SLEIGH did not decode the named {scalar.architecture} control transfer's condition")
    # Calls write the machine link register in p-code. Source call/return validation
    # tracks that through the shared ABI instead of keeping a physical address.
    prefix_end = offset if conditional else (1 if predicate is None else predicate + 1)
    scalar.ops = operations[:prefix_end]
    result = scalar.translate("", predicate)
    if conditional:
        condition = scalar.operand(operations[offset].inputs[1])
        gated = f"{label(scalar.address)}_tail"
        result.extend((Instruction(scalar.line, "br", gated, (condition,)),
                       Instruction(scalar.line, "jmp", label(scalar.next_address)),
                       Instruction(scalar.line, "label", gated)))
    result.extend(invoke)
    return result


def indirect_register(encoding, thumb):
    word = int.from_bytes(encoding, "little")
    if thumb:
        if len(encoding) != 2 or word & 0xff07 != 0x4700:
            return None
        register, linked = (word >> 3) & 15, bool(word & 0x80)
    else:
        opcode = word & 0x0ffffff0
        if word >> 28 == 15 or opcode not in {0x012fff10, 0x012fff30}:
            return None
        register, linked = word & 15, opcode == 0x012fff30
    if register in {13, 15}:
        raise ValueError("ARMv7 indirect calls require a core function pointer register")
    return LINK if register == 14 else f"r{register}", not linked


def lower_indirect(scalar, pointer, tail, predicated, contract):
    operations = scalar.ops
    terminal = operations[-1]
    if (terminal.opcode.name != ("BRANCHIND" if tail else "CALLIND")
            or terminal.inputs[0].getRegisterName() != "pc"):
        raise scalar.error(f"SLEIGH did not decode the indirect {scalar.architecture} control transfer")
    predicate = skip_predicate(operations[:-1], scalar.next_address)
    if predicated and predicate is None:
        raise scalar.error(f"SLEIGH did not decode the indirect {scalar.architecture} control transfer's condition")
    # The input pointer uses the output ABI. LLVM handles its instruction-state bit on Arm targets.
    scalar.ops = operations[:1 if predicate is None else predicate + 1]
    return scalar.translate("", predicate) + call_instructions(
        scalar.line, None, contract, tail, scalar.memory, pointer=pointer)


def skip_predicate(operations, address):
    return next((i for i, op in enumerate(operations) if op.opcode.name == "CBRANCH"
                 and op.inputs[0].space.name == "ram" and op.inputs[0].offset == address), None)


def guard_thumb_neon(scalar, condition, target):
    before = len(scalar.result)
    # SLEIGH leaves the IT guard out of some Thumb Advanced SIMD constructors.
    if condition == 14:
        return []
    if condition == 15:
        raise scalar.error("invalid Thumb IT condition")
    inversion = condition & 1
    compare = condition >> 1
    if compare < 4:
        match = ("ZR", "CY", "NG", "OV")[compare]
    elif compare == 4:
        match = scalar.value("and", "CY", scalar.value("xor", "ZR", 1))
    else:
        different = scalar.value("xor", "NG", "OV")
        blocked = different if compare == 5 else scalar.value("or", "ZR", different)
        match = scalar.value("xor", blocked, 1)
    skip = match if inversion else scalar.value("xor", match, 1)
    scalar.write("br", target, skip)
    return scalar.result[before:]


@dataclass(frozen=True)
class ThumbNeonSlot:
    scalar: ScalarPcode
    condition: int
    start: int
    end: int


def lower_thumb_neon_groups(lifted, sites):
    groups = []
    for site in sites:
        if groups and site.scalar.address == groups[-1][-1].scalar.next_address:
            groups[-1].append(site)
        else:
            groups.append([site])
    for group in reversed(groups):
        first, last = group[0], group[-1]
        after = label(last.scalar.next_address)
        alternate = f"{label(first.scalar.address)}_it_else"
        then_body, else_body = [], []
        for site in group:
            body = then_body if site.condition == first.condition else else_body
            body.extend(lifted[site.start + 1:site.end])
        branch = guard_thumb_neon(first.scalar, first.condition, alternate if else_body else after)
        replacement = [lifted[first.start], *branch, *then_body]
        if else_body:
            line = first.scalar.line
            replacement.extend((Instruction(line, "jmp", after), Instruction(line, "label", alternate), *else_body))
        lifted[first.start:last.end] = replacement


def tls_register(token, line):
    register = core(token.lower())
    if register == "lr":
        return LINK
    if register not in REGISTERS:
        raise ValueError(f"line {line}: unsupported ARMv7 TLS register {token}")
    return register


def tls_annotated(line, text, encoding, thumb, reference):
    word = int.from_bytes(encoding, "little")
    if reference.kind in {tls.LE12, tls.LDO12, tls.IE12GP}:
        operation, number, base_number, displacement = tls.short_access(encoding, line)
        register = tls_register(f"r{number}", line)
        base = tls_register(f"r{base_number}", line)
        ref = replace(reference, offset=displacement)
        if ref.kind == tls.IE12GP:
            if operation != "load32":
                raise ValueError(f"line {line}: ARMv7 IE12GP requires LDR")
            return [Instruction(line, "reloc_high", register, reference=ref, basis=base)]
        if operation.startswith("load"):
            return [Instruction(line, "data_" + operation, register, reference=ref, basis=base)]
        return [Instruction(line, "data_" + operation, "", (register,), reference=ref, basis=base)]
    if reference.kind == tls.DESC_CALL and TLS_CALL.fullmatch(text):
        if not thumb and text.lower().startswith("blx"):
            raise ValueError(f"line {line}: ARM-state TLSDESC requires BL to the ARM trampoline")
        return descriptor_call(line, reference, "r0")
    if reference.kind == tls.DESC_INVOKE:
        if thumb and word & 0xff78 == 0x4478 and len(encoding) == 2:
            reg = tls_register(f"r{(word & 7) | ((word >> 4) & 8)}", line)
            return [Instruction(line, "reloc_high", reg, reference=replace(reference, kind=tls.DESC_ADD), basis=reg)]
        if not thumb and word & 0xffff0ff0 == 0xe08f0000:
            reg = tls_register(f"r{(word >> 12) & 15}", line)
            base = tls_register(f"r{word & 15}", line)
            return [Instruction(line, "reloc_high", reg, reference=replace(reference, kind=tls.DESC_ADD), basis=base)]
        if thumb and word & 0xffc0 == 0x6840 and len(encoding) == 2:
            return [Instruction(line, "reloc_high", f"r{word & 7}", reference=replace(reference, kind=tls.DESC_LOAD),
                                basis=f"r{(word >> 3) & 7}")]
        if not thumb and word & 0xfff00fff == 0xe5900004:
            reg = tls_register(f"r{(word >> 12) & 15}", line)
            base = tls_register(f"r{(word >> 16) & 15}", line)
            return [Instruction(line, "reloc_high", reg, reference=replace(reference, kind=tls.DESC_LOAD), basis=base)]
        if thumb and word & 0xff87 == 0x4780 and len(encoding) == 2:
            return descriptor_call(line, reference, tls_register(f"r{(word >> 3) & 15}", line))
        if not thumb and word & 0xfffffff0 == 0xe12fff30:
            return descriptor_call(line, reference, tls_register(f"r{word & 15}", line))
    raise ValueError(f"line {line}: unsupported instruction for ARMv7 TLS relocation")


def descriptor_call(line, reference, basis):
    return [
        Instruction(line, TLS_BOUNDARY_ARM_DESC, ""),
        Instruction(line, "reloc_high", "r0", reference=reference, basis=basis),
        *(Instruction(line, "undef", register) for register in sorted(FLAGS | {LINK, "r1"})),
    ]


def tls_instruction(line, text, encoding, address, thumb, pools):
    if match := HARDWARE_TP.fullmatch(text):
        register = tls_register(match[1], line)
        return [Instruction(line, "reloc_high", register, reference=Reference("", kind=TP))]
    if literal := tls.literal_operand(encoding, address, thumb):
        register, slot = literal
        if slot in pools:
            name = tls_register(f"r{register}", line)
            return [Instruction(line, "reloc_high", name, reference=pools[slot])]
    if match := TLS_PC_ALU.fullmatch(text):
        op, destination, left, right = match.groups()
        pc = {"pc", "r15"}
        if left.lower() in pc and right or op.lower() == "add" and (right or left).lower() in pc:
            token = right if left.lower() in pc and right else left if right else destination
            kind = tls.PC_ADD if op.lower() == "add" else tls.PC_LOAD
            basis = tls_register(token, line)
            ref = Reference("", kind=kind, anchor=(address + (4 if thumb else 8),))
            return [Instruction(line, "reloc_high", tls_register(destination, line), reference=ref, basis=basis)]
    return []


def tls_call(line, name):
    if name == "__aeabi_read_tp":
        result = Instruction(line, "reloc_high", "r0", reference=Reference("", kind=TP))
        volatile = FLAGS | {LINK, "r12"}
    else:
        result = Instruction(line, "data_addr", "r0", reference=Reference("", kind=tls.RESOLVE), basis="r0")
        volatile = (set(ARGUMENTS) | FLAGS | FPSCR_FLAGS | VFP_VOLATILE | {LINK, "r12"}) - {"r0"}
    return [Instruction(line, TLS_BOUNDARY, ""), result,
            *(Instruction(line, "undef", register) for register in sorted(volatile))]


def armv7(function, contracts, clang, memory, pypcode, indirect, tls_input=False, tls_declarations="", assemble_flags=()):
    name, instructions, thumb = function.name, function.instructions, function.thumb
    contract = contracts[name]
    argc = len(contract.parameters)
    body, sites = direct_sites(function, contracts, tls_input)

    anchors = frame_pointers(instructions)
    state = ".thumb" if thumb else ".arm"
    source = f".text\n.syntax unified\n{state}\n{function.fpu}{name}:\n{body}\n"
    setups, dispatches, protected = set(), {}, {}
    pools, tls_sites = {}, {}
    if tls_input or function.jump_data:
        elf = Elf(assemble(source + tls_declarations, clang, flags=assemble_flags), "armv7")
        text = text_section(elf)
        code = elf.section_data(text)
        addresses = {int(symbol.name.removeprefix("asmx_arm_site_")): symbol.offset
                     for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i)
                     if symbol.section == text and symbol.name.startswith("asmx_arm_site_")}
        sites_in_text = [addresses[line] for line, _ in instructions]
        last_site = sites_in_text[-1]
        code_end = last_site + instruction_width(code, last_site, thumb)
        encodings, it_slots = instruction_encodings(code[:code_end], thumb, sites_in_text)
        consumed = ()
        if function.jump_data:
            setups, dispatches, protected, consumed = jump.recover(function, elf, text, code, addresses,
                                                                    encodings, it_slots, tls_input)
        if tls_input:
            pools, tls_sites = tls.read_relocations(elf, text, {addresses[line] for line in function.pools},
                                                    encodings, thumb, ignored=consumed)
    else:
        code = machine_code(source, clang, flags=assemble_flags)
        code_end = len(code)
        encodings, it_slots = instruction_encodings(code, thumb)
    if len(encodings) != len(instructions):
        raise ValueError("expected one machine encoding per ARMv7 instruction")
    addresses = {line: address for (line, _), address in zip(instructions, encodings, strict=True)}
    branches, guard_targets = jump.branch_slots(function, addresses, encodings)
    dispatches.update(branches)
    protected.update(guard_targets)
    context = pypcode.Context("ARM:LE:32:v7")
    if thumb:
        context.setVariableDefault("TMode", 1)
    locations = tuple(argument_layout("armv7", contract))
    initial = []
    for loc in locations:
        if loc.offset is None and loc.type == "u64":
            initial.append(Instruction(0, "mov32", loc.name, (loc.name,)))
        elif loc.floating and vfp_lanes(loc.name):
            initial.extend(split_vfp(0, loc.name, loc.name))
            if loc.upper:
                initial.extend(split_vfp(0, loc.upper, loc.upper))
    lifted = []
    thumb_neon_sites = []
    gap_labels = set()
    previous_end = 0
    for (address, encoding), (line, text) in zip(encodings.items(), instructions):
        if address > previous_end:
            gap = label(previous_end)
            gap_labels.add(gap)
            lifted.extend((Instruction(line, "label", gap), Instruction(line, "ret", "")))
        previous_end = address + len(encoding)
        instruction_start = len(lifted)
        lifted.append(Instruction(line, "label", label(address)))
        next_address = address + len(encoding)
        word = int.from_bytes(encoding, "little")
        is_return = word == 0x4770 if thumb else word & 0x0FFFFFFF == BX_LR and word >> 28 != 15
        predicated = address in it_slots if thumb else word >> 28 < 14
        if line in setups:
            continue
        if line in dispatches:
            branch = dispatches[line]
            selector = f"$arm_jump_index_{line}"
            lifted.append(Instruction(line, "mov32", selector, (branch.selector,)))
            lifted.extend(Instruction(line, "undef", register) for register in branch.clobbers)
            cases = tuple((index, label(target)) for index, target in enumerate(branch.targets))
            default = label(branch.default) if branch.default is not None else ""
            lifted.append(Instruction(line, "switch", default, (selector,), cases=cases))
            continue
        if address in tls_sites:
            replacement = tls_annotated(line, text, encoding, thumb, tls_sites[address])
        else:
            if is_return and not predicated:
                lifted.append(Instruction(line, "ret", "", ("r0",)))
                continue
            replacement = tls_instruction(line, text, encoding, address, thumb, pools) if tls_input else ()
        if replacement and not predicated:
            lifted.extend(replacement)
            continue
        try:
            frame = lower_frame(line, text, anchors)
        except ValueError as error:
            raise ValueError(f"line {line}: {error}") from error
        if not replacement and frame is None and re.search(r"\b(?:pc|r15)\b", text, re.IGNORECASE):
            raise ValueError(f"line {line}: ARMv7 PC-relative operands are unsupported")
        try:
            transfer = neon_transfer(encoding, thumb)
        except ValueError as error:
            raise ValueError(f"line {line}: {error}") from error
        try:
            operations = context.translate(encoding, base_address=address, max_instructions=1).ops
        except (pypcode.BadDataError, pypcode.UnimplError) as error:
            if transfer is None:
                raise ValueError(f"line {line}: SLEIGH could not lift this instruction") from error
            # The assembler and the structure decoder have checked this encoding.
            operations = ()
        if transfer is None and (not operations or operations[0].opcode.name != "IMARK"
                                 or operations[0].inputs[0].size != len(encoding)):
            raise ValueError(f"line {line}: SLEIGH did not decode one ARM instruction")
        scalar = ScalarPcode(operations, address, next_address, line, encodings, it_slots, memory, tls_input)
        if replacement:
            predicate = skip_predicate(operations, next_address)
            if predicate is None:
                raise ValueError(f"line {line}: SLEIGH did not decode the ARMv7 TLS instruction's condition")
            scalar.ops = operations[:predicate + 1]
            lifted.extend(scalar.translate("", predicate))
            lifted.extend(replacement)
            continue
        if line in sites:
            callee, tail, to_arm = sites[line]
            pc = address + (4 if thumb else 8)
            if to_arm:
                pc &= ~3
            if tls_input and callee in tls.HELPERS:
                if tail:
                    raise ValueError(f"line {line}: ARMv7 TLS helper requires a linked call")
                invoke = tls_call(line, callee)
            else:
                invoke = call_instructions(line, callee, contracts[callee], tail, memory)
            lifted.extend(lower_direct(scalar, tail, pc + PROBE_DISPLACEMENT, predicated, invoke))
            continue
        if not is_return:
            try:
                callback = indirect_register(encoding, thumb)
            except ValueError as error:
                raise scalar.error(str(error)) from error
            if callback is not None:
                if line not in indirect:
                    raise scalar.error(f"indirect call requires --indirect {line}=SIGNATURE")
                pointer, tail = callback
                lifted.extend(lower_indirect(scalar, pointer, tail, predicated, indirect.pop(line)))
                continue
        vfp = vfp_override(text)
        neon = neon_override(text)
        predicate = None
        manual_neon = thumb and predicated and (transfer is not None or neon is not None)
        if predicated and not manual_neon:
            predicate = skip_predicate(operations, next_address)
            if predicate is None and (thumb or is_return or frame is not None or vfp is not None):
                raise ValueError(f"line {line}: unexpected SLEIGH predicate")
        overridden = frame is not None or vfp is not None or neon is not None or transfer is not None
        if is_return or overridden:
            scalar.ops = operations[:1 if predicate is None else predicate + 1]
        if not overridden or predicate is not None:
            lifted.extend(scalar.translate(text, predicate))
        if frame is not None:
            lifted.extend(frame)
        if vfp is not None:
            before = len(scalar.result)
            lower_vfp_override(scalar, vfp, operations)
            lifted.extend(scalar.result[before:])
        if neon is not None:
            before = len(scalar.result)
            Neon(scalar).lower(*neon)
            lifted.extend(scalar.result[before:])
        if transfer is not None:
            before = len(scalar.result)
            lower_transfer(scalar, transfer, text, anchors, MEMORY)
            lifted.extend(scalar.result[before:])
        if manual_neon:
            thumb_neon_sites.append(ThumbNeonSlot(scalar, it_slots[address], instruction_start, len(lifted)))
        if is_return:
            lifted.append(Instruction(line, "ret", "", ("r0",)))
    # Consecutive Advanced SIMD instructions in IT do not change NZCV.
    lower_thumb_neon_groups(lifted, thumb_neon_sites)
    # A predicate can skip the final machine instruction, just like an ordinary fallthrough.
    lifted.append(Instruction(instructions[-1][0], "label", label(code_end)))
    if protected:
        interior = {label(address): guard for address, guard in protected.items()}
        for inst in lifted:
            direct = inst.op in {"jmp", "br"} and inst.destination in interior
            return_skip = direct and inst.op == "br" and inst.line == interior[inst.destination]
            if (direct and not return_skip
                    or inst.op == "switch" and (inst.destination in interior
                                               or any(target in interior for _, target in inst.cases))):
                raise ValueError(f"line {inst.line}: branch bypasses the ARM jump table bounds check")
    if gap_labels:
        blocks, labels = blocks_for(Function(name, (), lifted))
        _, reachable = control_flow(blocks, labels)
        if any(labels[gap] in reachable for gap in gap_labels):
            data = "inline data" if function.jump_data else "a TLS literal pool"
            raise ValueError(f"reachable ARMv7 control flow falls through into {data} or padding")
    returns = []
    destination = result_register("armv7", contract, "r0")
    for inst in lifted:
        if inst.op == "ret":
            if contract.result in VECTOR_TYPES:
                parts = vector_register_halves("armv7", 0)
                values = tuple(f"$arm_return_{register}" for register in parts)
                for register, value in zip(parts, values, strict=True):
                    returns.extend(pack_vfp(inst.line, register, value))
                inst = replace(inst, operands=values)
            elif vfp_lanes(destination):
                returns.extend(pack_vfp(inst.line, destination, "$arm_return"))
                inst = replace(inst, operands=("$arm_return",))
            elif arm_pair_result(contract):
                returns.extend(pack_word_pair(inst.line, "r0", "r1", "$arm_return"))
                inst = replace(inst, operands=("$arm_return",))
            else:
                inst = replace(inst, operands=(destination,) if destination else ())
        returns.append(inst)
    lifted = remove_dead_pcode(returns)
    destinations = {inst.destination for inst in lifted if inst.op in {"jmp", "br", "switch"}}
    destinations.update(target for inst in lifted if inst.op == "switch" for _, target in inst.cases)
    result = initial.copy()
    for inst in lifted:
        if (inst.op != "label" or inst.destination in destinations
                or (result and result[-1].op in TERMINATORS - {"br", "brz"})):
            result.append(inst)
    arguments = tuple(location.name for location in locations)
    if memory:
        arguments += (MEMORY,)
    return Function(name, arguments, result, native_abi="armv7", signature=target_contract(contract, memory),
                    source_argument_count=argc)
