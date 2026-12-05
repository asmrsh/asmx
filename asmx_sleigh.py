"""ARMv7 instruction lifting with Ghidra's SLEIGH via pypcode."""

from pathlib import Path
import re
import subprocess
import tempfile

from asmx_ir import Function, IDENT, Instruction

ARMV7_TRIPLE = "armv7-linux-gnueabihf"
ARGUMENTS = ("r0", "r1", "r2", "r3")
REGISTERS = set(ARGUMENTS) | {"r12"}
SCRATCH = {"CY", "NG", "OV", "ZR", "tmpCY", "tmpNG", "tmpOV", "tmpZR", "shift_carry"}
ALU = {"mov", "movw", "add", "sub", "rsb", "mul", "mla", "and", "orr", "eor"}
RET = bytes.fromhex("1eff2fe1")  # bx lr, little-endian ARM state


def read_function(source):
    name = None
    instructions = []
    ended = False
    for index, raw in enumerate(source.splitlines(), 1):
        line = re.split(r"//|@", raw, maxsplit=1)[0].strip()
        if not line:
            continue
        if ended:
            raise ValueError(f"line {index}: unexpected text after function end")
        if not name and (line in {".text", ".arm", ".syntax unified"} or
                         re.fullmatch(rf"\.(?:globl|global)\s+{IDENT}", line) or
                         re.fullmatch(rf"\.type\s+{IDENT}\s*,\s*%function", line)):
            continue
        if not name and re.fullmatch(rf"{IDENT}:", line):
            name = line[:-1]
        elif name and re.fullmatch(r"[A-Za-z][^;.:]*", line):
            mnemonic = line.split(None, 1)[0].lower()
            if mnemonic not in ALU and not re.fullmatch(r"bx\s+lr", line, re.IGNORECASE):
                raise ValueError(f"line {index}: unsupported ARMv7 instruction {mnemonic}")
            if re.search(r"\b(?:pc|r15)\b", line, re.IGNORECASE):
                raise ValueError(f"line {index}: ARMv7 PC-relative operands are unsupported")
            instructions.append((index, line))
        elif name and instructions and re.fullmatch(rf"\.size\s+{name}\s*,\s*\.\s*-\s*{name}", line):
            ended = True
        else:
            raise ValueError(f"line {index}: expected a single ARM-state function")
    if not instructions or not re.fullmatch(r"bx\s+lr", instructions[-1][1], re.IGNORECASE):
        raise ValueError("ARMv7 function must end in bx lr")
    return name, instructions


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


def lift_instruction(context, opcode, code, index):
    operations = context.translate(code, max_instructions=1).ops
    if not operations or operations[0].opcode != opcode.IMARK or operations[0].inputs[0].size != 4:
        raise ValueError(f"line {index}: SLEIGH did not decode one ARM instruction")
    ordinary = {
        opcode.COPY: "mov32",
        opcode.INT_ADD: "add32", opcode.INT_SUB: "sub32", opcode.INT_MULT: "mul32",
        opcode.INT_AND: "and32", opcode.INT_OR: "or32", opcode.INT_XOR: "xor32",
    }
    auxiliary = {opcode.INT_CARRY, opcode.INT_SCARRY, opcode.INT_SBORROW,
                 opcode.INT_EQUAL, opcode.INT_NOTEQUAL, opcode.INT_SLESS,
                 opcode.INT_LESS, opcode.INT_ZEXT, opcode.INT_SEXT,
                 opcode.INT_LEFT, opcode.INT_RIGHT, opcode.INT_SRIGHT, opcode.SUBPIECE}
    needed = {("register", reg) for reg in REGISTERS}
    result = []

    def key(node):
        space = node.space.name
        if space == "register":
            return space, node.getRegisterName()
        return space, node.offset

    def operand(node):
        space, value = key(node)
        if space == "const":
            return value
        if space == "register" and value in REGISTERS and node.size == 4:
            return value
        if space == "unique" and node.size == 4:
            return f"tmp_{index}_{value}"
        raise ValueError(f"line {index}: SLEIGH operand outside the supported registers")

    for op in reversed(operations[1:]):
        if op.opcode not in ordinary and op.opcode not in auxiliary:
            raise ValueError(f"line {index}: unsupported SLEIGH operation {op.opcode.name}")
        if op.output is None:
            raise ValueError(f"line {index}: SLEIGH operation has no output")
        dest = key(op.output)
        if dest[0] == "register" and dest[1] not in REGISTERS | SCRATCH:
            raise ValueError(f"line {index}: unsupported ARMv7 register {dest[1]}")
        if dest not in needed:
            continue
        if op.opcode not in ordinary or op.output.size != 4 or any(node.size != 4 for node in op.inputs):
            raise ValueError(f"line {index}: unsupported live SLEIGH value from {op.opcode.name}")
        result.append(Instruction(index, ordinary[op.opcode], operand(op.output),
                                  tuple(map(operand, op.inputs))))
        needed.remove(dest)
        needed.update(key(node) for node in op.inputs if node.space.name != "const")
    return list(reversed(result))


def armv7(source, argc, clang):
    if not 0 <= argc <= len(ARGUMENTS):
        raise ValueError("armv7 supports 0–4 register arguments")
    try:
        import pypcode
    except ImportError as error:
        raise ValueError("ARMv7 input requires pypcode (see README)") from error

    name, instructions = read_function(source)
    body = "\n".join(instruction for _, instruction in instructions)
    code = machine_code(f".text\n.syntax unified\n.arm\n{name}:\n{body}\n", clang)
    if len(code) != 4 * len(instructions) or not code.endswith(RET):
        raise ValueError("expected one 4-byte encoding per ARMv7 instruction and a final bx lr")
    context = pypcode.Context("ARM:LE:32:v7")
    lifted = []
    for i, (index, _) in enumerate(instructions[:-1]):
        try:
            lifted.extend(lift_instruction(context, pypcode.OpCode, code[4 * i:4 * i + 4], index))
        except (pypcode.BadDataError, pypcode.UnimplError) as error:
            raise ValueError(f"line {index}: SLEIGH could not lift this instruction") from error
    line, _ = instructions[-1]
    lifted.extend([Instruction(line, "mov32", "r0", ("r0",)), Instruction(line, "ret", "", ("r0",))])
    return Function(name, ARGUMENTS[:argc], lifted)
