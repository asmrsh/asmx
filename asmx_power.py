"""PowerPC Linux lifting through the scalar SLEIGH backend."""

from collections import deque
from dataclasses import dataclass, field
import re

from asmx_data import Elf, STT_TLS, render_data, text_source
from asmx_frame import (
    CALLEE_SAVED, FRAME_ANCHOR, FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE, LINK, OPAQUE_STORE, POWER_TOC, READ_LINK, RESTORE_REGISTER, SAVE_REGISTER,
    STACK_ADJUST, STACK_RESET, WRITE_LINK,
    entry_stack_offset,
)
from asmx_ir import Function, IDENT, LABEL, TERMINATORS, Instruction, blocks_for, control_flow, pack_word_pair, register_effects
from asmx_power_atomic import condition_bit, cr_bit_sequence, instruction as atomic_instruction
from asmx_power_data import absolute32_site, relocation_site, section_relocations, toc_slots, verify_site
from asmx_power_float import FPRS, lift_float, single_memory
from asmx_power_tls import TLS_CALL, call_instructions as tls_call_instructions, site as tls_site
from asmx_sleigh import ScalarPcode, label, lower_direct, remove_dead_pcode, skip_predicate
from asmx_types import Signature, argument_layout

POWER_TARGETS = {arch: f"{arch}-linux-gnu" for arch in ("powerpc", "powerpc64le", "powerpc64")}
GPRS = {f"r{i}" for i in (0, *range(3, 13), *range(14, 32))}
CR_FIELDS = {f"cr{i}" for i in range(8)}
METADATA = re.compile(r"\.(?:file|ident|machine|p2align|prefalign|align|cfi_[a-z_]+|addrsig|addrsig_sym)(?:\s.*)?")
ADDRESS = r"([+-]?(?:0x[0-9a-f]+|\d+))"
STACK = re.compile(rf"(ld|lwz|lwa|lhz|lha|lbz|std|stw|sth|stb|stdu|stwu|lfs|lfd|stfs|stfd)\s+([rf]?\d+)\s*,\s*{ADDRESS}\(r?(1|31)\)")
FRAME_SETUP = re.compile(r"mr\s+r?31\s*,\s*r?1")
STACK_MODES = {
    "ld": "load64", "lwz": "load32", "lwa": "load32s", "lhz": "load16",
    "lha": "load16s", "lbz": "load8", "std": "store64", "stw": "store32", "sth": "store16", "stb": "store8",
    "lfs": "load32", "lfd": "load64", "stfs": "store32", "stfd": "store64",
}
DATA_ACCESS = re.compile(r"(?:ld|lwz|lwa|lhz|lha|lbz|std|stw|sth|stb|lfs|lfd|stfs|stfd)(?:u|x|ux|brx)?")
VSX_SCALAR_MEMORY = re.compile(r"(lxsdx|stxsdx|lxsspx|stxsspx)\s+(?:vs|f)?(\d+)\s*,\s*r?(\d+)\s*,\s*r?(\d+)")


@dataclass
class PowerSource:
    name: str
    body: list = field(default_factory=list)
    trailer: list = field(default_factory=list)
    local_entry: str = "0"


def read_functions(source, require_elfv2, signatures, argc):
    functions = {}
    declared = set(signatures)
    current = None
    abiv2 = False
    for index, raw in enumerate(source.splitlines(), 1):
        line = raw.split("#", 1)[0].strip()
        if not line:
            continue
        if line.split() == [".abiversion", "2"]:
            abiv2 = True
            continue
        if line == ".text" or METADATA.fullmatch(line):
            continue
        declaration = re.fullmatch(rf"\.(?:globl|global)\s+({IDENT})|\.type\s+({IDENT})\s*,\s*[@%]function", line)
        if declaration:
            declared.add(declaration[1] or declaration[2])
            continue
        if re.fullmatch(rf"\.extern\s+{IDENT}", line):
            continue
        if re.fullmatch(r'\.section\s+"?\.note\.GNU-stack"?(?:,.*)?', line):
            current = None
            continue
        entry = re.fullmatch(rf"({IDENT}):", line)
        if entry and (current is None or entry[1] in declared):
            name = entry[1]
            if name in functions:
                raise ValueError(f"line {index}: duplicate function {name}")
            if name not in signatures and (argc is None or functions):
                raise ValueError(f"line {index}: function {name} requires --signature")
            current = functions[name] = PowerSource(name)
        elif current and (local := re.fullmatch(rf"\.localentry\s+{current.name}\s*,\s*(.+)", line)):
            current.local_entry = local[1]
        elif current and re.fullmatch(rf"\.size\s+{current.name}\s*,.*", line):
            current = None
        elif current and re.fullmatch(rf"(?:{LABEL}|\d+):", line):
            if not current.trailer:
                current.body.append((index, line))
        elif current and line.split() in ([".long", "0"], [".quad", "0"]):
            if not current.body or current.body[-1][1].split()[0].lower() not in {"blr", "b", "bctr"}:
                raise ValueError(f"line {index}: unexpected embedded data in PowerPC64 function")
            current.trailer.append(line.split()[0])
        elif current and not current.trailer and re.fullmatch(r"[A-Za-z][^;:]*", line):
            current.body.append((index, line))
        else:
            raise ValueError(f"line {index}: expected a PowerPC64 ELFv2 function or local label")
    if require_elfv2 and not abiv2:
        raise ValueError("big-endian PowerPC64 input requires .abiversion 2")
    if any(fn.trailer and fn.trailer != [".long", ".quad"] for fn in functions.values()):
        raise ValueError("unsupported PowerPC64 traceback data")
    if not functions:
        raise ValueError("expected a PowerPC64 ELFv2 function")
    if missing := signatures.keys() - functions.keys():
        raise ValueError(f"signatures without function definitions: {', '.join(sorted(missing))}")
    return functions


def without_toc_setup(function):
    if function.local_entry == "0":
        return function.body
    entries = re.fullmatch(rf"({LABEL})\s*-\s*({LABEL})", function.local_entry)
    if entries:
        local_entry, global_entry = entries.groups()
        body = function.body
        start = next((i for i, (_, text) in enumerate(body) if text == global_entry + ":"), None)
        if start is not None and start + 3 < len(body) and all(text.endswith(":") for _, text in body[:start]):
            high = re.fullmatch(rf"addis\s+r?2\s*,\s*r?12\s*,\s*\.TOC\.-{re.escape(global_entry)}@ha", body[start + 1][1])
            low = re.fullmatch(rf"addi\s+r?2\s*,\s*r?2\s*,\s*\.TOC\.-{re.escape(global_entry)}@l", body[start + 2][1])
            if high and low and body[start + 3][1] == local_entry + ":":
                # Both entry points are equivalent here. Ordinary TOC-derived addresses remain unsupported.
                return body[:start + 1] + body[start + 3:]
    raise ValueError(f"unsupported PowerPC64 local entry point for {function.name}")


POWER_DISPLACEMENT = 16


def direct_sites(function, contracts):
    assembly, instructions, sites = [], [], {}
    for line, text in without_toc_setup(function):
        if not text.endswith(":"):
            instructions.append((line, text))
            parts = text.split(None, 1)
            if len(parts) == 2 and parts[0].lower().startswith("b"):
                operands, separator, target = parts[1].rpartition(",")
                callee = re.sub(r"@(?:notoc|plt)$", "", target.strip(), flags=re.IGNORECASE)
                if parts[0].lower() == "bl" and callee not in contracts and not TLS_CALL.fullmatch(text):
                    raise ValueError(f"line {line}: named PowerPC64 call to {callee} requires a signature")
                if callee in contracts and (callee != function.name or parts[0].lower() != "b"):
                    sites[line] = callee
                    text = f"{parts[0]} {operands}{separator}{POWER_DISPLACEMENT}"
        assembly.append(text)
    return "\n".join(assembly), instructions, sites


def immediate(text):
    return int(text, 16 if text.lstrip("-+").startswith("0x") else 10)


def stack_instruction(line, text, uses_frame_pointer=False, word=False):
    if link := re.fullmatch(r"(mflr|mtlr)\s+r?(\d+)", text):
        register = f"r{link[2]}"
        if register not in GPRS:
            raise ValueError(f"line {line}: unsupported PowerPC64 link-register operand")
        if link[1] == "mflr":
            return [Instruction(line, READ_LINK, register)]
        return [Instruction(line, WRITE_LINK, "", (register,))]
    if adjust := re.fullmatch(rf"addi\s+r?1\s*,\s*r?1\s*,\s*{ADDRESS}", text):
        return [Instruction(line, STACK_ADJUST, "", (-immediate(adjust[1]),))]
    if FRAME_SETUP.fullmatch(text):
        return [Instruction(line, FRAME_ANCHOR, "r31", (0,))]
    if uses_frame_pointer and re.fullmatch(r"mr\s+r?1\s*,\s*r?31", text):
        return [Instruction(line, STACK_RESET, "", (0,), basis="r31")]
    access = STACK.fullmatch(text)
    if not access:
        return None
    operation, register, offset, base = access.groups()
    if base != "1" and not uses_frame_pointer:
        return None
    basis = "r31" if base == "31" else None
    floating = operation in {"lfs", "lfd", "stfs", "stfd"}
    prefix = "f" if floating else "r"
    register = prefix + register.removeprefix(prefix)
    offset = immediate(offset)
    update = "stwu" if word else "stdu"
    if operation == update and register == "r1" and offset <= (-16 if word else -32) and basis is None:
        # The back chain contains a source stack pointer, which cannot escape into target code.
        return [Instruction(line, STACK_ADJUST, "", (-offset,)),
                Instruction(line, OPAQUE_STORE, "", (0,), alignment=4 if word else 8)]
    if register == "r2" and offset == 24 and operation in {"std", "ld"} and basis is None:
        return [Instruction(line, SAVE_REGISTER if operation == "std" else RESTORE_REGISTER,
                            POWER_TOC, (offset,), alignment=8)]
    if register not in (FPRS if floating else GPRS) or operation not in STACK_MODES:
        raise ValueError(f"line {line}: unsupported PowerPC64 stack form")
    operation = STACK_MODES[operation]
    load = operation.startswith("load")
    operands = (offset,) if load else (offset, register)
    if word and register in CALLEE_SAVED["powerpc"] and operation.endswith("64" if floating else "32"):
        preserve = FRAME_PRESERVED_LOAD if load else FRAME_PRESERVED_STORE
        return [Instruction(line, preserve, register if load else "", operands, basis=basis,
                            precision="f64" if floating else None)]
    inst = Instruction(line, "frame_" + operation, register if load else "", operands, basis=basis)
    return single_memory(inst) if floating and operation.endswith("32") else [inst]


def vsx_scalar_memory(line, text, uses_frame_pointer):
    match = VSX_SCALAR_MEMORY.fullmatch(text)
    if not match:
        return None
    op, reg, first, second = match.groups()
    value, index = "f" + reg, "r" + second
    base = "r" + first if first != "0" else None
    stack = {"r1", "r31"} if uses_frame_pointer else {"r1"}
    if value not in FPRS or index not in GPRS | stack or (base and base not in GPRS - stack) or (base and index in stack):
        raise ValueError(f"line {line}: unsupported scalar VSX memory operands")
    single, load = op.endswith("spx"), op.startswith("l")
    operation = ("load" if load else "store") + ("32" if single else "64")
    prep = []
    if index in stack:
        basis = index if index == "r31" else None
        inst = Instruction(line, "frame_" + operation, value if load else "", (0,) if load else (0, value), basis=basis)
    else:
        address = index
        if base:
            address = f"$power_vsx_address_{line}"
            prep.append(Instruction(line, "add", address, (base, index)))
        inst = Instruction(line, operation, value if load else "", (address, 0) if load else (address, 0, value))
    return prep + (single_memory(inst) if single else [inst])


class PowerPcode(ScalarPcode):
    architecture = "PowerPC64"
    word_size = 8
    unordered_field = None
    condition_slice = None

    def operand(self, node):
        if node.space.name != "register":
            return super().operand(node)
        name = node.getRegisterName()
        if name in GPRS and node.size in (1, 2, 4, 8):
            return name
        if node.size == 8:
            fpr = "f" + name[2:] if name.lower().startswith("vs") else name.lower()
            if fpr in FPRS:
                return fpr
        if name == "CTR" and node.size == self.word_size:
            return name
        if node.size == 1:
            if name == "xer_so":
                # Comparisons propagate SO into bit zero, which this frontend does not expose.
                return 0
            if name == self.unordered_field:
                return "$power_fp_" + name
            if name in CR_FIELDS | {"xer_ca", "xer_ov"}:
                return name
        raise self.error(f"unsupported PowerPC64 register {name}")

    def read_value(self, node):
        value = self.operand(node)
        if (self.condition_slice and node.space.name == "register"
                and node.getRegisterName() == self.condition_slice[0]):
            bit = self.condition_slice[1]
            temp = self.temporary()
            self.result.append(Instruction(self.line, "read_part", temp, (value,), register_slice=(bit, 1)))
            return self.value("shl", temp, bit) if bit else temp
        if node.space.name == "register" and node.size < 8 and value in GPRS:
            return self.value("and", value, (1 << (node.size * 8)) - 1)
        return value

    def lower_value(self, kind, dest, bits, inputs, args):
        # PowerPC's mr alias is encoded as OR of a register with itself.
        if kind == "INT_OR" and args[0] == args[1]:
            self.masked(dest, args[0], bits)
        else:
            super().lower_value(kind, dest, bits, inputs, args)

    def memory_operands(self, op, mnemonic):
        if (not DATA_ACCESS.fullmatch(mnemonic) or op.inputs[1].size != self.word_size
                or op.inputs[0].getSpaceFromConst().name != "ram"):
            raise self.error("unsupported PowerPC64 memory instruction or address space")
        return self.read_value(op.inputs[1]), 0


class Power32Pcode(PowerPcode):
    architecture = "PowerPC32"
    word_size = 4

    def read_value(self, node):
        if node.space.name == "register" and node.size == 4:
            return self.operand(node)
        return super().read_value(node)

    def lower_value(self, kind, dest, bits, inputs, args):
        if bits == 32 and kind == "COPY":
            self.write("mov", dest, args[0])
            return
        if bits == 32 and kind == "INT_OR" and args[0] == args[1]:
            self.write("mov", dest, args[0])
            return
        if bits == 32 and kind in {"INT_ADD", "INT_SUB"}:
            self.write("i386_add" if kind == "INT_ADD" else "i386_sub", dest, *args)
            return
        if kind not in {"INT_EQUAL", "INT_NOTEQUAL"}:
            args = tuple(self.value("mov32", value)
                         if node.size == 4 and node.space.name == "register" and value in GPRS else value
                         for node, value in zip(inputs, args))
        super().lower_value(kind, dest, bits, inputs, args)


def validate_condition_register(word, operations, scalar, record):
    primary = word >> 26
    is_lr_branch = primary == 19 and (word >> 1) & 1023 == 16
    is_select = primary == 31 and (word >> 1) & 31 == 15
    if primary == 16 or is_lr_branch or is_ctr_branch(word):
        reads_field = not ((word >> 25) & 1)
        bit = (word >> 16) & 31
    elif is_select:
        reads_field, bit = True, (word >> 6) & 31
    else:
        reads_field, bit = False, 0
    if reads_field and bit % 4 == 3:
        scalar.unordered_field = f"cr{bit // 4}"
    if reads_field:
        scalar.condition_slice = condition_bit(bit)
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
            if reg in GPRS and op.output.size != scalar.word_size:
                raise scalar.error("unsupported partial PowerPC64 register write")
    return is_lr_branch and not (word & 1)


def is_ctr_branch(word):
    return word >> 26 == 19 and (word >> 1) & 1023 == 528


MULTIPLY_DIVIDE = {
    233: "mulld", 75: "mulhw", 11: "mulhwu", 73: "mulhd", 9: "mulhdu",
    489: "power_sdiv64", 457: "power_udiv64", 491: "power_sdiv32", 459: "power_udiv32",
    777: "power_srem64", 265: "power_urem64", 779: "power_srem32", 267: "power_urem32",
}


def multiply_divide(word, op, scalar):
    # This uses verified object bytes for operations with wide P-code temporaries.
    dest, left, right = (f"r{(word >> shift) & 31}" for shift in (21, 16, 11))
    if not {dest, left, right} <= GPRS:
        raise scalar.error("unsupported PowerPC64 multiply or divide register")
    if op in {"mulhd", "mulhdu"}:
        scalar.write("mul_hi_signed" if op == "mulhd" else "mul_hi_unsigned", dest, left, right)
    elif op in {"mulhw", "mulhwu"}:
        cast = "mov32s" if op == "mulhw" else "mov32"
        full = scalar.value("mul", scalar.value(cast, left), scalar.value(cast, right))
        scalar.write(cast, dest, scalar.value("lshr", full, 32))
    elif op == "mulld":
        scalar.write("mul", dest, left, right)
    else:
        scalar.write(op, dest, left, right)
    if word & 1:
        result = scalar.value("mov32s", dest) if scalar.word_size == 4 else dest
        negative = scalar.value("slt", result, 0)
        positive = scalar.value("sgt", result, 0)
        zero = scalar.value("eq", result, 0)
        less = scalar.value("shl", negative, 3)
        greater = scalar.value("shl", positive, 2)
        equal = scalar.value("shl", zero, 1)
        scalar.write("or", "cr0", scalar.value("or", less, greater), equal)
    return scalar.result


def call_instructions(line, callee, contract, tail, abi):
    prep, arguments = [], ["CTR"] if callee is None else []
    for location in argument_layout(abi, contract):
        register = location.name
        if location.offset is not None:
            register = f"$power_call_arg_{line}_{location.offset}"
            prep.append(Instruction(line, f"frame_load{location.width}", register,
                                    (entry_stack_offset(abi) + location.offset,), alignment=location.width // 8))
        elif location.upper:
            register = f"$power_call_arg_{line}_{location.name}"
            prep.extend(pack_word_pair(line, location.upper, location.name, register))
        elif location.type == "f32":
            register = f"$power_call_arg_{line}_{location.name}"
            prep.append(Instruction(line, "fptrunc", register, (location.name,), precision="f32", input_type="f64"))
        arguments.append(register)
    result = "" if tail or contract.result == "void" else "r3" if contract.result in {"u32", "u64", "ptr"} else "f1"
    narrow = result and contract.result == "f32"
    pair = result and abi == "powerpc" and contract.result == "u64"
    call_result = f"$power_call_result_{line}" if narrow or pair else result
    operation = "tailcall" if tail else "call"
    if callee is None:
        operation += "_indirect"
    prep.append(Instruction(line, operation, call_result, tuple(arguments), callee, signature=contract))
    if narrow:
        prep.append(Instruction(line, "fpext", result, (call_result,), precision="f64", input_type="f32"))
    if pair:
        prep.append(Instruction(line, "lshr", "r3", (call_result, 32)))
        prep.append(Instruction(line, "mov32", "r4", (call_result,)))
    if not tail:
        volatile = ({f"r{i}" for i in (0, *range(3, 13))} | {f"f{i}" for i in range(14)}
                    | CR_FIELDS | {"CTR", "xer_ca", "xer_ov", LINK})
        prep.extend(Instruction(line, "undef", register) for register in sorted(volatile - CALLEE_SAVED[abi] - ({result, "r4"} if pair else {result})))
    return prep


def lower_ctr_transfer(word, scalar, contract, abi):
    if not ((word >> 21) & 4):
        raise scalar.error("unsupported CTR branch that also modifies CTR")
    tail = not bool(word & 1)
    operation = scalar.ops[-1]
    expected = "BRANCHIND" if tail else "CALLIND"
    if operation.opcode.name != expected or operation.inputs[0].getRegisterName() != "CTR":
        raise scalar.error("SLEIGH did not decode the indirect PowerPC64 control transfer")
    prefix = [op for op in scalar.ops[:-1]
              if op.output is None or op.output.space.name != "register" or op.output.getRegisterName() != "LR"]
    predicate = skip_predicate(prefix, scalar.next_address)
    if not ((word >> 25) & 1) and predicate is None:
        raise scalar.error("SLEIGH did not decode the CTR branch condition")
    scalar.ops = prefix
    result = [Instruction(scalar.line, "undef", LINK)] if not tail and predicate is not None else []
    result.extend(scalar.translate("", predicate))
    result.extend(call_instructions(scalar.line, None, contract, tail, abi))
    return result


def validate_ctr_entry(function):
    """ELFv2 callbacks require CTR and r12 to contain the same entry address."""
    blocks, labels = blocks_for(function)
    edges, reachable = control_flow(blocks, labels)
    registers = GPRS | {"CTR"}

    def step(equivalent, inst):
        writes, kills = register_effects(inst)
        changed = set(writes) | set(kills)
        remaining = {pair for pair in equivalent if changed.isdisjoint(pair)}
        if inst.op == "mov" and inst.destination in registers and inst.operands[0] in registers:
            target, source = inst.destination, inst.operands[0]
            if target == source:
                return equivalent
            remaining.add(tuple(sorted((target, source))))
            for pair in equivalent:
                if source in pair and target not in pair:
                    other = pair[0] if pair[1] == source else pair[1]
                    remaining.add(tuple(sorted((target, other))))
        return remaining

    entries = {0: set()}
    pending = deque([0])
    while pending:
        block = pending.popleft()
        equivalent = entries[block]
        for inst in blocks[block]:
            equivalent = step(equivalent, inst)
        for following in edges[block]:
            old = entries.get(following)
            joined = equivalent if old is None else old & equivalent
            if old != joined:
                entries[following] = joined
                pending.append(following)

    for block in reachable:
        equivalent = entries[block]
        for inst in blocks[block]:
            if inst.op in {"call_indirect", "tailcall_indirect"} and ("CTR", "r12") not in equivalent:
                raise ValueError(f"line {inst.line}: PowerPC64 callback requires CTR and r12 to hold the same address")
            equivalent = step(equivalent, inst)


def power_module(source, argc, signatures, externals, external_data, indirect, assemble, abi):
    for contract in (*signatures.values(), *externals.values(), *indirect.values()):
        if len(contract.parameters) > 65535:
            raise ValueError("native argument count must fit in 16 bits")
    code, sections, data_lines = text_source(source, abi)
    functions = read_functions(code, abi == "powerpc64", signatures, argc)
    if functions.keys() & externals.keys():
        raise ValueError("a native function cannot have both --signature and --extern")
    names = functions.keys() | externals.keys()
    if names & external_data:
        raise ValueError("a symbol cannot be both a function and external data")
    if argc is not None:
        signature = Signature.integers(argc)
        if abi == "powerpc":
            signature = Signature(("u32",) * argc, "u32")
        signatures = {next(iter(functions)): signature}
    contracts = signatures | externals
    try:
        import pypcode
    except ImportError as error:
        raise ValueError("PowerPC64 input requires pypcode (see README)") from error
    slots = {}
    tls_names = set()
    if sections or data_lines or external_data:
        # Assemble the complete input for its real data layouts and TOC section relocations.
        image = assemble(source if abi == "powerpc" else ".abiversion 2\n" + source)
        elf = Elf(image, abi)
        slots = toc_slots(elf, sections, names) if abi != "powerpc" else {}
        tls_names = {symbol.name for i, section in enumerate(elf.sections) if section.type == 2
                     for symbol in elf.symbols(i) if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
        data, data_names, pointers = render_data(image, abi, sections, external_data, names, tls_names=tls_names)
    else:
        data, data_names, pointers = (), set(), False
    indirect = indirect.copy()
    translated = [powerpc(fn, contracts, indirect, assemble, abi, pypcode, slots) for fn in functions.values()]
    if indirect:
        lines = ", ".join(map(str, sorted(indirect)))
        raise ValueError(f"--indirect does not match a PowerPC64 CTR call at line(s) {lines}")
    return translated, data, data_names, pointers, tls_names


def powerpc(function, contracts, indirect, assemble, abi, pypcode, slots):
    word_abi = abi == "powerpc"
    big = abi != "powerpc64le"
    name = function.name
    contract = contracts[name]
    body, instructions, sites = direct_sites(function, contracts)
    if not instructions:
        raise ValueError(f"expected instructions in PowerPC64 function {name}")
    version = "" if word_abi else ".abiversion 2\n"
    elf = Elf(assemble(f".text\n{version}{name}:\n{body}\n"), abi)
    text_index = next((i for i, section in enumerate(elf.sections) if section.name == ".text"), None)
    if text_index is None:
        raise ValueError("PowerPC64 object has no assembled text")
    code = elf.section_data(text_index)
    relocations = section_relocations(elf, text_index, grouped=True)
    symbols = tuple(symbol for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i))
    if len(code) != len(instructions) * 4:
        raise ValueError("expected one 4-byte encoding per PowerPC64 instruction")
    boundaries = range(0, len(code), 4)
    context = pypcode.Context("PowerPC:BE:32:default" if word_abi else f"PowerPC:{'BE' if big else 'LE'}:64:A2ALT")
    scalar_lifter = Power32Pcode if word_abi else PowerPcode
    lifted = []
    has_ctr_call = False
    uses_frame_pointer = any(FRAME_SETUP.fullmatch(text) for _, text in instructions)
    targets = {line for (_, text), (line, _) in zip(function.body, function.body[1:]) if text.endswith(":")}
    words = [int.from_bytes(code[i:i + 4], "big" if big else "little") for i in boundaries]
    skip_until = 0
    for address, (line, text) in zip(boundaries, instructions, strict=True):
        lifted.append(Instruction(line, "label", label(address)))
        word_relocs = relocations.pop(address, ())
        half_relocs = relocations.pop(address + 2, ()) if big else word_relocs
        if not word_abi and (tls := tls_site(text, line, GPRS)):
            inst, expected, whole_word = tls
            actual = word_relocs if whole_word else half_relocs
            if len(actual) != len(expected) or big and (half_relocs if whole_word else word_relocs):
                raise ValueError(f"line {line}: invalid PowerPC64 TLS relocation count or offset")
            for item in expected:
                selected = [reloc for reloc in actual if reloc[0] == item.kind]
                verify_site(item, selected[0] if len(selected) == 1 else None, symbols, line)
            op = text.split(None, 1)[0]
            if op == "bl":
                lifted.extend(tls_call_instructions(inst))
            elif op in {"lfs", "stfs", "lfsx", "stfsx", "lxsspx", "stxsspx"}:
                lifted.extend(single_memory(inst))
            else:
                lifted.append(inst)
            continue
        if len(half_relocs) > 1 or big and word_relocs:
            raise ValueError(f"line {line}: unsupported PowerPC64 text relocations")
        reloc = half_relocs[0] if half_relocs else None
        site = absolute32_site(text, line, GPRS) if word_abi else relocation_site(text, line, slots, GPRS)
        if site:
            verify_site(site, reloc, symbols, line)
            inst = site.instruction
            floating_single = text.split(None, 1)[0].lower() in {"lfs", "stfs"}
            lifted.extend(single_memory(inst) if floating_single else [inst])
            continue
        if reloc is not None:
            raise ValueError(f"line {line}: unsupported PowerPC64 text relocation")
        if address < skip_until:
            continue
        frame = stack_instruction(line, text.lower(), uses_frame_pointer, word_abi)
        if frame is not None:
            lifted.extend(frame)
            continue
        if memory := vsx_scalar_memory(line, text.lower(), uses_frame_pointer):
            lifted.extend(memory)
            continue
        encoding = code[address:address + 4]
        word_index = address // 4
        word = words[word_index]
        if word == 0x7fe00008:  # trap (tw 31,0,0)
            lifted.append(Instruction(line, "trap", ""))
            continue
        window = [word]
        for index in range(word_index + 1, min(len(words), word_index + 3)):
            if instructions[index][0] in targets or 4 * index in relocations or 4 * index + 2 in relocations:
                break
            window.append(words[index])
        if transfer := cr_bit_sequence(line, window, GPRS):
            count, operations = transfer
            lifted.extend(operations)
            skip_until = address + count * 4
            continue
        if atomic := atomic_instruction(word, line, GPRS):
            lifted.extend(atomic)
            continue
        if word >> 26 == 31 and (op := MULTIPLY_DIVIDE.get((word >> 1) & 1023)):
            scalar = scalar_lifter([], address, address + 4, line, boundaries, (), True)
            lifted.extend(multiply_divide(word, op, scalar))
            continue
        try:
            operations = context.translate(encoding, base_address=address, max_instructions=1).ops
        except (pypcode.BadDataError, pypcode.UnimplError) as error:
            raise ValueError(f"line {line}: SLEIGH could not lift this PowerPC64 instruction") from error
        if not operations or operations[0].opcode.name != "IMARK" or operations[0].inputs[0].size != 4:
            raise ValueError(f"line {line}: SLEIGH did not decode one PowerPC64 instruction")
        scalar = scalar_lifter(operations, address, address + 4, line, boundaries, (), True)
        floating = lift_float(text, scalar, GPRS)
        if floating is not None:
            lifted.extend(floating)
            continue
        record = text.split(None, 1)[0].endswith(".") and any(
            op.output is not None and op.output.space.name == "register" and op.output.getRegisterName() == "cr0"
            for op in operations[1:]
        )
        returns = validate_condition_register(word, operations, scalar, record)
        if is_ctr_branch(word):
            if line not in indirect:
                raise scalar.error(f"PowerPC64 CTR call requires --indirect {line}=COUNT")
            has_ctr_call = True
            lifted.extend(lower_ctr_transfer(word, scalar, indirect.pop(line), abi))
            continue
        if line in sites:
            callee = sites[line]
            primary = word >> 26
            if primary not in (16, 18) or word & 2 or (primary == 16 and word & 1):
                raise scalar.error("unsupported PowerPC64 named branch form")
            tail = not (word & 1)
            invoke = call_instructions(line, callee, contracts[callee], tail, abi)
            lifted.extend(lower_direct(scalar, tail, address + POWER_DISPLACEMENT, False, invoke))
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
            if not re.fullmatch(rf"(?:{LABEL}|[0-9]+[bf]|\.\+4)", target):
                raise scalar.error("PowerPC64 direct branches require a local label")
        predicate = skip_predicate(scalar.ops, scalar.next_address)
        lifted.extend(scalar.translate(text, predicate))
        if returns:
            result = "r3" if contract.result in {"u32", "u64", "ptr"} else "f1"
            if word_abi and contract.result == "u64":
                result = f"$power_return_{line}"
                lifted.extend(pack_word_pair(line, "r4", "r3", result))
            if contract.result == "f32":
                result = f"$power_return_{line}"
                lifted.append(Instruction(line, "fptrunc", result, ("f1",), precision="f32", input_type="f64"))
            lifted.append(Instruction(line, "ret", "", (result,) if contract.result != "void" else ()))
    if relocations:
        raise ValueError("PowerPC64 text contains relocations outside instruction operands")
    lifted.append(Instruction(instructions[-1][0], "label", label(len(code))))
    if has_ctr_call and not word_abi:
        validate_ctr_entry(Function(name, (), lifted))
    tracked = []
    for inst in lifted:
        tracked.append(inst)
        if inst.destination in CR_FIELDS:
            tracked.append(Instruction(inst.line, "undef", "$power_fp_" + inst.destination))
    lifted = remove_dead_pcode(tracked, CALLEE_SAVED[abi])
    destinations = {inst.destination for inst in lifted if inst.op in {"br", "jmp"}}
    result = []
    for inst in lifted:
        if (inst.op != "label" or inst.destination in destinations
                or result and result[-1].op in TERMINATORS - {"br", "brz"}):
            result.append(inst)
    locations = tuple(argument_layout(abi, contract))
    arguments = tuple(location.name for location in locations)
    entry = [Instruction(instructions[0][0], "fpext", loc.name, (loc.name,), precision="f64", input_type="f32")
             for loc in locations if loc.floating and loc.type == "f32"]
    return Function(name, arguments, entry + result, native_abi=abi, signature=contract)
