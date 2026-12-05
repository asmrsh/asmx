"""PowerPC64 ELFv2 leaf-function lifting through the scalar SLEIGH backend."""

import re

from asmx_frame import CALLEE_SAVED, OPAQUE_STORE, RESTORE_REGISTER, SAVE_REGISTER, STACK_ADJUST
from asmx_ir import Function, IDENT, LABEL, TERMINATORS, Instruction
from asmx_sleigh import ScalarPcode, label, machine_code, remove_dead_pcode, skip_predicate
from asmx_types import Signature, argument_layout

POWER_TARGETS = {arch: f"{arch}-linux-gnu" for arch in ("powerpc64le", "powerpc64")}
GPRS = {f"r{i}" for i in (0, *range(3, 13), *range(14, 32))}
CR_FIELDS = {f"cr{i}" for i in range(8)}
METADATA = re.compile(r"\.(?:file|ident|machine|p2align|prefalign|align|cfi_[a-z_]+|addrsig)(?:\s.*)?")
ADDRESS = r"([+-]?(?:0x[0-9a-f]+|\d+))"
STACK = re.compile(rf"(ld|lwz|lwa|lhz|lha|lbz|std|stw|sth|stb|stdu)\s+((?:r)?\d+)\s*,\s*{ADDRESS}\(r?1\)")
STACK_MODES = {
    "ld": "load64", "lwz": "load32", "lwa": "load32s", "lhz": "load16",
    "lha": "load16s", "lbz": "load8", "std": "store64", "stw": "store32", "sth": "store16", "stb": "store8",
}
DATA_ACCESS = re.compile(r"(?:ld|lwz|lwa|lhz|lha|lbz|std|stw|sth|stb)(?:u|x|ux|brx)?")


def read_function(source, require_elfv2):
    name = None
    body, instructions = [], []
    abiv2 = False
    ended = False
    trailer = []
    for index, raw in enumerate(source.splitlines(), 1):
        line = raw.split("#", 1)[0].strip()
        if not line:
            continue
        if line.split() == [".abiversion", "2"]:
            abiv2 = True
            continue
        if line == ".text" or METADATA.fullmatch(line):
            continue
        if re.fullmatch(r'\.section\s+"?\.note\.GNU-stack"?(?:,.*)?', line):
            ended = True
            continue
        if name is None and (re.fullmatch(rf"\.(?:globl|global)\s+{IDENT}", line)
                             or re.fullmatch(rf"\.type\s+{IDENT}\s*,\s*[@%]function", line)):
            continue
        if name is None and re.fullmatch(rf"{IDENT}:", line):
            name = line[:-1]
        elif name and re.fullmatch(rf"\.localentry\s+{name}\s*,\s*0", line):
            continue
        elif name and re.fullmatch(rf"\.size\s+{name}\s*,.*", line):
            ended = True
        elif name and not ended and re.fullmatch(rf"(?:{LABEL}|\d+):", line):
            if not trailer:
                body.append(line)
        elif name and not ended and line.split() in ([".long", "0"], [".quad", "0"]):
            if not instructions or instructions[-1][1] != "blr":
                raise ValueError(f"line {index}: unexpected embedded data in PowerPC64 function")
            trailer.append(line.split()[0])
        elif name and not ended and not trailer and re.fullmatch(r"[A-Za-z][^;:]*", line):
            body.append(line)
            instructions.append((index, line))
        else:
            raise ValueError(f"line {index}: expected one PowerPC64 ELFv2 function or a local label")
    if not instructions:
        raise ValueError("expected instructions in a PowerPC64 ELFv2 function")
    if require_elfv2 and not abiv2:
        raise ValueError("big-endian PowerPC64 input requires .abiversion 2")
    if trailer and trailer != [".long", ".quad"]:
        raise ValueError("unsupported PowerPC64 traceback data")
    return name, instructions, "\n".join(body)


def immediate(text):
    return int(text, 16 if text.lstrip("-+").startswith("0x") else 10)


def stack_instruction(line, text, abi):
    if adjust := re.fullmatch(rf"addi\s+r?1\s*,\s*r?1\s*,\s*{ADDRESS}", text):
        return [Instruction(line, STACK_ADJUST, "", (-immediate(adjust[1]),))]
    access = STACK.fullmatch(text)
    if not access:
        return None
    operation, register, offset = access.groups()
    register = "r" + register.removeprefix("r")
    offset = immediate(offset)
    if operation == "stdu" and register == "r1" and offset <= -32:
        # Leaf lowering tracks the stack coordinate, so the stored machine SP is opaque.
        return [Instruction(line, STACK_ADJUST, "", (-offset,)),
                Instruction(line, OPAQUE_STORE, "", (0,), alignment=8)]
    if register not in GPRS or operation not in STACK_MODES:
        raise ValueError(f"line {line}: unsupported PowerPC64 stack form")
    operation = STACK_MODES[operation]
    load = operation.startswith("load")
    if register in CALLEE_SAVED[abi] and operation in {"load64", "store64"}:
        return [Instruction(line, RESTORE_REGISTER if load else SAVE_REGISTER, register, (offset,), alignment=8)]
    return [Instruction(line, "frame_" + operation, register if load else "", (offset,) if load else (offset, register))]


class PowerPcode(ScalarPcode):
    architecture = "PowerPC64"

    def operand(self, node):
        if node.space.name != "register":
            return super().operand(node)
        name = node.getRegisterName()
        if name in GPRS and node.size in (1, 2, 4, 8):
            return name
        if name == "CTR" and node.size == 8:
            return name
        if node.size == 1:
            if name == "xer_so":
                # Comparisons propagate SO into bit zero, which this frontend does not expose.
                return 0
            if name in CR_FIELDS | {"xer_ca", "xer_ov"}:
                return name
        raise self.error(f"unsupported PowerPC64 register {name}")

    def read_value(self, node):
        value = self.operand(node)
        if node.space.name == "register" and node.size < 8 and value in GPRS:
            return self.value("and", value, (1 << (node.size * 8)) - 1)
        return value

    def memory_operands(self, op, mnemonic):
        if (not DATA_ACCESS.fullmatch(mnemonic) or op.inputs[1].size != 8
                or op.inputs[0].getSpaceFromConst().name != "ram"):
            raise self.error("unsupported PowerPC64 memory instruction or address space")
        return self.read_value(op.inputs[1]), 0


def validate_condition_register(word, operations, scalar, record):
    primary = word >> 26
    is_lr_branch = primary == 19 and (word >> 1) & 1023 == 16
    is_select = primary == 31 and (word >> 1) & 31 == 15
    if primary == 16 or is_lr_branch:
        reads_field = not ((word >> 25) & 1)
        bit = (word >> 16) & 31
    elif is_select:
        reads_field, bit = True, (word >> 6) & 31
    else:
        reads_field, bit = False, 0
    if reads_field and bit % 4 == 3:
        raise scalar.error("PowerPC64 summary-overflow condition is unsupported")
    compares = primary in {10, 11} or (primary == 31 and ((word >> 1) & 1023) in {0, 32})
    for op in operations[1:]:
        for node in op.inputs:
            if node.space.name != "register":
                continue
            name = node.getRegisterName()
            if name in CR_FIELDS and not reads_field and not (record and name == "cr0"):
                raise scalar.error("unsupported PowerPC64 condition register read")
            if name == "xer_so" and not (compares or record):
                raise scalar.error("unsupported PowerPC64 summary-overflow register read")
        if op.output is not None and op.output.space.name == "register":
            reg = op.output.getRegisterName()
            if reg == "xer_so":
                raise scalar.error("PowerPC64 sticky overflow state is unsupported")
            if reg in GPRS and op.output.size != 8:
                raise scalar.error("unsupported partial PowerPC64 register write")
    return is_lr_branch and not (word & 1)


def multiply(word, scalar):
    # The low 64 bits of the wide SLEIGH mulld product are a wrapping multiply.
    xo = (word >> 1) & 1023
    if word >> 26 != 31 or xo != 233:
        return None
    dest, left, right = (f"r{(word >> shift) & 31}" for shift in (21, 16, 11))
    if not {dest, left, right} <= GPRS:
        raise scalar.error("unsupported PowerPC64 multiply register")
    scalar.write("mul", dest, left, right)
    if word & 1:
        negative = scalar.value("slt", dest, 0)
        positive = scalar.value("sgt", dest, 0)
        zero = scalar.value("eq", dest, 0)
        less = scalar.value("shl", negative, 3)
        greater = scalar.value("shl", positive, 2)
        equal = scalar.value("shl", zero, 1)
        scalar.write("or", "cr0", scalar.value("or", less, greater), equal)
    return scalar.result


def powerpc(source, argc, clang, abi):
    contract = Signature.integers(argc)
    try:
        import pypcode
    except ImportError as error:
        raise ValueError("PowerPC64 input requires pypcode (see README)") from error
    big = abi == "powerpc64"
    name, instructions, body = read_function(source, big)
    code = machine_code(f".text\n.abiversion 2\n{name}:\n{body}\n", clang, POWER_TARGETS[abi],
                        ("-mabi=elfv2", "-mcpu=pwr8"))
    if len(code) != len(instructions) * 4:
        raise ValueError("expected one 4-byte encoding per PowerPC64 instruction")
    boundaries = range(0, len(code), 4)
    context = pypcode.Context(f"PowerPC:{'BE' if big else 'LE'}:64:A2ALT")
    lifted = []
    for address, (line, text) in zip(boundaries, instructions, strict=True):
        lifted.append(Instruction(line, "label", label(address)))
        frame = stack_instruction(line, text.lower(), abi)
        if frame is not None:
            lifted.extend(frame)
            continue
        encoding = code[address:address + 4]
        word = int.from_bytes(encoding, "big" if big else "little")
        try:
            operations = context.translate(encoding, base_address=address, max_instructions=1).ops
        except (pypcode.BadDataError, pypcode.UnimplError) as error:
            raise ValueError(f"line {line}: SLEIGH could not lift this PowerPC64 instruction") from error
        if not operations or operations[0].opcode.name != "IMARK" or operations[0].inputs[0].size != 4:
            raise ValueError(f"line {line}: SLEIGH did not decode one PowerPC64 instruction")
        scalar = PowerPcode(operations, address, address + 4, line, boundaries, (), True)
        record = text.split(None, 1)[0].endswith(".") and any(
            op.output is not None and op.output.space.name == "register" and op.output.getRegisterName() == "cr0"
            for op in operations[1:]
        )
        returns = validate_condition_register(word, operations, scalar, record)
        if emitted := multiply(word, scalar):
            lifted.extend(emitted)
            continue
        if record:
            # The SLEIGH record form writes all four CR0 bits individually.
            scalar.write("mov", "cr0", 0)
        if returns:
            final = operations[-1]
            if final.opcode.name not in {"RETURN", "BRANCHIND"} or final.inputs[0].getRegisterName() != "LR":
                raise scalar.error("unexpected PowerPC64 return semantics")
            scalar.ops = operations[:-1]
        elif word >> 26 in (16, 18):
            target = re.split(r"[,\s]+", text)[-1]
            if not re.fullmatch(rf"(?:{LABEL}|[0-9]+[bf])", target):
                raise scalar.error("PowerPC64 direct branches require a local label")
        predicate = skip_predicate(scalar.ops, scalar.next_address)
        lifted.extend(scalar.translate(text, predicate))
        if returns:
            lifted.append(Instruction(line, "ret", "", ("r3",)))
    lifted.append(Instruction(instructions[-1][0], "label", label(len(code))))
    lifted = remove_dead_pcode(lifted, CALLEE_SAVED[abi])
    destinations = {inst.destination for inst in lifted if inst.op in {"br", "jmp"}}
    result = []
    for inst in lifted:
        if (inst.op != "label" or inst.destination in destinations
                or result and result[-1].op in TERMINATORS - {"br", "brz"}):
            result.append(inst)
    arguments = tuple(location.name for location in argument_layout(abi, contract))
    return Function(name, arguments, result, native_abi=abi, signature=contract)
