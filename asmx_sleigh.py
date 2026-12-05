"""ARMv7 instruction lifting with Ghidra's SLEIGH via pypcode."""

from pathlib import Path
import re
import subprocess
import tempfile

from asmx_arm_frame import PRESERVED, frame_pointers, lower_frame
from asmx_frame import LINK
from asmx_ir import Function, IDENT, LABEL, Instruction, register_effects
from asmx_types import ARGUMENT_REGISTERS, Signature, argument_layout

ARMV7_TRIPLE = "armv7-linux-gnueabihf"
THUMBV7_TRIPLE = "thumbv7-linux-gnueabihf"
ARGUMENTS = ARGUMENT_REGISTERS["armv7"]
REGISTERS = set(ARGUMENTS) | PRESERVED | {"r12"}
FLAGS = {"CY", "NG", "OV", "ZR"}
SCRATCH = {"tmpCY", "tmpNG", "tmpOV", "tmpZR", "shift_carry"}
BX_LR = 0x012FFF1E
MEMORY = "$arm_memory"
# Preserve only metadata that does not change the assembled function's bytes.
METADATA = re.compile(r"\.(?:file|ident|eabi_attribute|fpu|cpu|arch|p2align|align|fnstart|fnend|cantunwind|addrsig|save|pad|setfp)(?:\s.*)?")
MEMORY_MNEMONICS = re.compile(
    r"(?:ldr(?:sb|sh|b|h|d)?|str[bhd]?|(?:ldm|stm)(?:ia|ib|da|db|fd|fa|ed|ea)?)"
    r"(?:eq|ne|hs|lo|mi|pl|vs|vc|hi|ls|ge|lt|gt|le|al|cs|cc)?(?:\.[nw])?"
)


def read_function(source, thumb):
    name = None
    instructions = []
    assembly = []
    ended = False
    for index, raw in enumerate(source.splitlines(), 1):
        line = re.split(r"//|@", raw, maxsplit=1)[0].strip()
        if not line:
            continue
        tokens = line.split()
        if tokens[0] in {".arm", ".thumb", ".code", ".thumb_func"}:
            if tokens in ([".arm"], [".code", "32"]):
                new_state = False
            elif tokens in ([".thumb"], [".code", "16"]) or re.fullmatch(rf"\.thumb_func(?:\s+{IDENT})?", line):
                new_state = True
            else:
                raise ValueError(f"line {index}: invalid ARMv7 instruction-state directive")
            if name is not None and new_state != thumb:
                raise ValueError(f"line {index}: switching between ARM and Thumb within a function is unsupported")
            thumb = new_state
            continue
        if tokens in ([".text"], [".syntax", "unified"]) or METADATA.fullmatch(line):
            if name and not ended and line.startswith((".p2align", ".align")):
                raise ValueError(f"line {index}: alignment padding inside an ARMv7 function is unsupported")
            continue
        if not name and (re.fullmatch(rf"\.(?:globl|global)\s+{IDENT}", line)
                         or re.fullmatch(rf"\.type\s+{IDENT}\s*,\s*%function", line)):
            continue
        if not name and re.fullmatch(rf"{IDENT}:", line):
            name = line[:-1]
        elif name and not ended and re.fullmatch(rf"(?:{LABEL}|[0-9]+):", line):
            assembly.append(line)
        elif name and not ended and re.fullmatch(r"[A-Za-z][^;:]*", line):
            instructions.append((index, line))
            assembly.append(line)
        elif name and re.fullmatch(rf"\.size\s+{name}\s*,.*", line):
            ended = True
        elif name and re.fullmatch(r'\.section\s+"?\.note\.GNU-stack"?(?:,.*)?', line):
            ended = True
        else:
            raise ValueError(f"line {index}: expected a single ARMv7 function")
    if not instructions:
        raise ValueError("expected instructions in a single ARMv7 function")
    return name, instructions, "\n".join(assembly), thumb


def machine_code(source, clang):
    with tempfile.TemporaryDirectory(prefix="asmx-sleigh-") as directory:
        obj = Path(directory) / "input.o"
        raw = Path(directory) / "input.text"
        commands = [
            [clang, "--no-default-config", "--target=" + ARMV7_TRIPLE, "-x", "assembler",
             "-Wa,--fatal-warnings", "-c", "-o", str(obj), "-"],
            ["llvm-readelf", "-rW", str(obj)],
            ["llvm-objcopy", "--dump-section", f".text={raw}", str(obj)],
        ]
        for index, command in enumerate(commands):
            process = subprocess.run(command, input=source.encode() if index == 0 else None,
                                     capture_output=True)
            if process.returncode:
                raise ValueError(process.stderr.decode(errors="replace").strip() or "assembling ARMv7 failed")
            if index == 1 and process.stdout.strip() != b"There are no relocations in this file.":
                raise ValueError("ARMv7 input contains relocations")
        return raw.read_bytes()


BINARY = {
    "INT_ADD": "add", "INT_SUB": "sub", "INT_MULT": "mul",
    "INT_AND": "and", "INT_OR": "or", "INT_XOR": "xor",
    "BOOL_AND": "and", "BOOL_OR": "or", "BOOL_XOR": "xor",
}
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
VALUE_OPERATIONS = set(BINARY) | COMPARE.keys() | SHIFTS.keys() | UNARY.keys() | CONVERSIONS | CARRIES


def label(address):
    return f".arm_{address:x}"


class ScalarPcode:
    def __init__(self, operations, address, next_address, line, boundaries, it_slots, memory):
        self.ops = operations
        self.address = address
        self.line = line
        self.next_address = next_address
        self.boundaries = boundaries
        self.it_slots = it_slots
        self.memory = memory
        self.result = []
        self.temp_count = 0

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

    def value(self, op, *operands):
        self.temp_count += 1
        dest = f"$arm_tmp_{self.address:x}_{self.temp_count}"
        self.write(op, dest, *operands)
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
        raise self.error("SLEIGH branch target is outside the assembled ARMv7 function")

    def lower_value(self, kind, dest, bits, inputs, args):
        if kind in BINARY:
            value = self.value(BINARY[kind], *args)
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

    def translate(self, instruction, predicate=None):
        mnemonic = instruction.split()[0].lower()
        branches = {}
        for offset, op in enumerate(self.ops[1:], 1):
            kind = op.opcode.name
            if kind in CONTROL:
                branches[offset] = self.branch(op, offset, offset == predicate)
            elif kind in ACCESS:
                if not self.memory:
                    raise self.error("unsupported ARMv7 instruction without --arm-memory")
                if (not MEMORY_MNEMONICS.fullmatch(mnemonic) or op.inputs[1].size != 4
                        or op.inputs[0].getSpaceFromConst().name != "ram"):
                    raise self.error("unsupported ARMv7 memory instruction or address space")
            elif kind not in VALUE_OPERATIONS:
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
                address = self.operand(op.inputs[1])
                if kind == "LOAD":
                    self.write(f"load{op.output.size * 8}", self.operand(op.output), MEMORY, address)
                else:
                    self.write(f"store{op.inputs[2].size * 8}", "", MEMORY, address, self.operand(op.inputs[2]))
            else:
                args = tuple(map(self.operand, op.inputs))
                self.lower_value(kind, self.operand(op.output), op.output.size * 8, op.inputs, args)
        return self.result


def remove_dead_pcode(instructions):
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
            else:
                outgoing = set() if inst.op == "ret" else live[i + 1]
            writes, kills = effects[i]
            pure = (writes and not (PRESERVED | {LINK}).intersection(writes) and inst.op != "label"
                    and not inst.op.startswith(("load", "frame_")))
            emitted[i] = not pure or inst.destination in outgoing
            incoming = outgoing
            if emitted[i]:
                incoming = outgoing.difference(writes, kills)
                incoming = incoming | {arg for arg in inst.operands if isinstance(arg, str)}
            if incoming != live[i]:
                live[i] = incoming
                changed = True
    return [inst for inst, keep in zip(instructions, emitted) if keep]


def instruction_encodings(code, thumb):
    """Index exact instruction boundaries and Thumb addresses requiring IT context."""
    address = 0
    it_remaining = 0
    encodings = {}
    it_slots = set()
    while address < len(code):
        prefix = int.from_bytes(code[address:address + 2], "little")
        width = 2 if thumb and prefix >> 11 < 0b11101 else 4
        if address + width > len(code):
            raise ValueError("truncated ARMv7 instruction")
        if it_remaining:
            it_slots.add(address)
            it_remaining -= 1
        mask = prefix & 15
        if thumb and prefix >> 8 == 0xBF and mask:
            if address in it_slots:
                raise ValueError("nested Thumb IT blocks are unsupported")
            # The lowest set bit in the IT mask identifies the last slot.
            it_remaining = 5 - (mask & -mask).bit_length()
        encodings[address] = code[address:address + width]
        address += width
    if it_remaining:
        raise ValueError("incomplete Thumb IT block")
    return encodings, it_slots


def armv7(source, argc, clang, memory=False, thumb=False):
    contract = Signature.integers(argc)
    try:
        import pypcode
    except ImportError as error:
        raise ValueError("ARMv7 input requires pypcode (see README)") from error

    name, instructions, body, thumb = read_function(source, thumb)
    anchors = frame_pointers(instructions)
    state = ".thumb" if thumb else ".arm"
    code = machine_code(f".text\n.syntax unified\n{state}\n{name}:\n{body}\n", clang)
    encodings, it_slots = instruction_encodings(code, thumb)
    if len(encodings) != len(instructions):
        raise ValueError("expected one machine encoding per ARMv7 instruction")
    context = pypcode.Context("ARM:LE:32:v7")
    if thumb:
        context.setVariableDefault("TMode", 1)
    initial = [Instruction(0, "mov32", reg, (reg,)) for reg in ARGUMENTS[:argc]]
    lifted = []
    for (address, encoding), (line, text) in zip(encodings.items(), instructions):
        lifted.append(Instruction(line, "label", label(address)))
        next_address = address + len(encoding)
        word = int.from_bytes(encoding, "little")
        is_return = word == 0x4770 if thumb else word & 0x0FFFFFFF == BX_LR and word >> 28 != 15
        predicated = address in it_slots if thumb else word >> 28 < 14
        if is_return and not predicated:
            lifted.append(Instruction(line, "ret", "", ("r0",)))
            continue
        try:
            frame = lower_frame(line, text, anchors)
        except ValueError as error:
            raise ValueError(f"line {line}: {error}") from error
        if frame is None and re.search(r"\b(?:pc|r15)\b", text, re.IGNORECASE):
            raise ValueError(f"line {line}: ARMv7 PC-relative operands are unsupported")
        try:
            operations = context.translate(encoding, base_address=address, max_instructions=1).ops
        except (pypcode.BadDataError, pypcode.UnimplError) as error:
            raise ValueError(f"line {line}: SLEIGH could not lift this instruction") from error
        if not operations or operations[0].opcode.name != "IMARK" or operations[0].inputs[0].size != len(encoding):
            raise ValueError(f"line {line}: SLEIGH did not decode one ARM instruction")
        predicate = None
        if predicated:
            predicate = next((i for i, op in enumerate(operations) if op.opcode.name == "CBRANCH"
                              and op.inputs[0].space.name == "ram" and op.inputs[0].offset == next_address), None)
            if predicate is None and (thumb or is_return or frame is not None):
                raise ValueError(f"line {line}: unexpected SLEIGH predicate")
        if is_return or (frame is not None and predicate is not None):
            operations = operations[:predicate + 1]
        if frame is None or predicate is not None:
            lifted.extend(ScalarPcode(operations, address, next_address, line, encodings, it_slots, memory)
                          .translate(text, predicate))
        if frame is not None:
            lifted.extend(frame)
        if is_return:
            lifted.append(Instruction(line, "ret", "", ("r0",)))
    # A predicate can skip the final machine instruction, just like an ordinary fallthrough.
    lifted.append(Instruction(instructions[-1][0], "label", label(len(code))))
    lifted = remove_dead_pcode(lifted)
    destinations = {inst.destination for inst in lifted if inst.op in {"jmp", "br"}}
    result = initial.copy()
    for inst in lifted:
        if inst.op != "label" or inst.destination in destinations or (result and result[-1].op in {"ret", "jmp"}):
            result.append(inst)
    arguments = tuple(location.name for location in argument_layout("armv7", contract))
    if memory:
        arguments += (MEMORY,)
    return Function(name, arguments, result, native_abi="armv7", source_argument_count=argc)
