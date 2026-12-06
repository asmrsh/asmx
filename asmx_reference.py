#!/usr/bin/env python3
"""Lift native assembly or compile portable integer assembly."""

import argparse
from dataclasses import replace
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

from asmx_a64_atomic import instruction as a64_atomic_instruction
from asmx_a64_tls import instruction as a64_tls_instruction, mark_calls as mark_a64_tls_calls
from asmx_data import STT_TLS, SYMBOL_NAME, Elf, clean_line, portable_data, render_data, text_source
from asmx_frame import (
    FRAME_PRESERVED_LOAD, FRAME_PRESERVED_STORE,
    CALLEE_SAVED, FRAME_ANCHOR, FRAME_POINTER, LINK, RESTORE_REGISTER,
    S390_SWITCH_SLOT, SAVE_REGISTER, STACK_ADJUST, STACK_REALIGN, STACK_RESET, entry_stack_offset,
)
from asmx_float import FP_BINARY, FP_UNARY, arm_float, rv_float, x86_aliases, x86_float
from asmx_ir import (
    BINARY, IDENT, LABEL, LOADS, MASK, NARROW, STORES,
    Function, Instruction, clobber_flags, llvm_module, pack_word_pair, register_effects,
)
from asmx_jump import lift_jump_tables, table_candidates, verifier_aliases
from asmx_i386 import (
    ABI as I386, TRIPLE as I386_TRIPLE, bind_x87, instruction as i386_instruction, pic_setup as i386_pic_setup,
    register as i386_register, switch_instruction as i386_switch_instruction,
)
from asmx_loong import (
    ABI as LOONG, TRIPLE as LOONG_TRIPLE, assembler_source as loong_assembler,
    entry_registers as loong_entry_registers, instruction as loong_instruction, long_calls,
)
from asmx_loong_wide import bind_wide_functions, physical_signature
from asmx_mips import (
    METADATA as MIPS_METADATA, TARGETS as MIPS_TARGETS, address_prefixes as mips_prefixes, delay_slots as mips_delay_slots,
    o32_bind_got as mips_o32_bind_got, o32_verify_gp as mips_o32_verify_gp,
    atomic_loops as mips_atomic_loops,
    bind_partial_frame as mips_bind_partial_frame, cp_directive as mips_cp_directive,
    entry_registers as mips_entry_registers, instruction as mips_instruction,
    jalr_hints as mips_jalr_hints, normalize_o32_source as normalize_mips_o32, paired_loads as mips_paired_loads,
    switch_instruction as mips_switch_instruction,
)
from asmx_mips_jump import lift_mips_jump_tables
from asmx_mips_tls import source_symbols as mips_tls_symbols
from asmx_os import LITERALS as OS_LITERALS, PARAMETERS as OS_PARAMETERS, bind_os, ir_declarations
from asmx_os import SDK_OPERATIONS
from asmx_os import symbol as os_symbol
from asmx_power import POWER_TARGETS, power_module
from asmx_sparc import SPARC, TRIPLE as SPARC_TRIPLE, module as sparc_module
from asmx_sparc_jump import prepare as prepare_sparc_jumps
from asmx_reloc import RV_LOADS, RV_STORES, arm_relocation, reference, rv_relocation, x86_relocation
from asmx_rv_tls import instruction as rv_tls_instruction
from asmx_rv32 import integer as rv32_integer
from asmx_rv_atomic import instruction as rv_atomic_instruction, reservations as rv_reservations
from asmx_simd import (RVV_HALVES, RVV_TAGS, masked_x86, packed_arm, packed_rv, packed_x86,
                       portable_vector, setup_rvv, vector_frame_access)
from asmx_s390 import (
    ABI as S390, TRIPLE as S390_TRIPLE, entry_registers as s390_entry_registers,
    gpr as s390_gpr, instruction as s390_instruction,
)
from asmx_s390_tls import pools as s390_tls_pools
from asmx_sleigh import ARMV7_TRIPLE, THUMBV7_TRIPLE, arm_module
from asmx_types import (
    ARGUMENT_REGISTERS, NATIVE_VECTOR_ABIS, RISCV_ABIS, TYPES, VECTOR_TYPES, Signature,
    MIPS_O32, argument_layout, parse_signature, register_words, result_register, rv32_pair, vector_register_halves,
)
from asmx_vector import portable_halves
from asmx_x64_bits import instruction as x64_bit_instruction
from asmx_x64_muldiv import instruction as x64_muldiv
from asmx_x64_atomic import BITS as X86_BITS, arithmetic_flags as x64_arithmetic_flags, instruction as x64_atomic
from asmx_x86_syntax import (needs_normalization as x86_needs_normalization, normalize as normalize_x86_syntax,
                            reassemblable_i386_intel)
from asmx_x64_tls import link_operation as x64_tls_link, memory_operation as x64_tls_memory, normalize_prefixes

TRIPLES = {
    "x86_64": "x86_64-linux-gnu",
    "aarch64": "aarch64-linux-gnu",
    "riscv64": "riscv64-linux-gnu",
    "riscv32": "riscv32-linux-gnu",
}
ARM_SOFTFP = {"armv7-softfp": "armv7-linux-gnueabi", "thumbv7-softfp": "thumbv7-linux-gnueabi"}
ARM_SOFT = {"armv7-soft": "armv7-linux-gnueabi", "thumbv7-soft": "thumbv7-linux-gnueabi"}
ARMV7_TARGETS = {"armv7": ARMV7_TRIPLE, "thumbv7": THUMBV7_TRIPLE, **ARM_SOFTFP, **ARM_SOFT}
SPARC32 = "sparc"
TARGETS = {SPARC32: "sparc-linux-gnu", **TRIPLES, **ARMV7_TARGETS, **POWER_TARGETS, **MIPS_TARGETS,
           S390: S390_TRIPLE, LOONG: LOONG_TRIPLE, I386: I386_TRIPLE, SPARC: SPARC_TRIPLE}
X86_ARGS = ARGUMENT_REGISTERS["x86_64"]
X86_XMM = {f"%xmm{i}": (f"xmm{i}_lo", f"xmm{i}_hi") for i in range(16)}
X86_YMM_UPPER = tuple(half for i in range(16) for half in vector_register_halves("x86_64", i, 4)[2:])
X86_FP_VOLATILE = (*(half for pair in X86_XMM.values() for half in pair), *(f"xmm{i}_f32" for i in range(16)), *X86_YMM_UPPER)
ARM_FP_VOLATILE = (*(f"v{i}" for i in (*range(8), *range(16, 32))), *(f"v{i}_hi" for i in range(32)))
RV_FP_VOLATILE = tuple(f"freg{i}" for i in range(32) if f"freg{i}" not in CALLEE_SAVED["riscv64"])
RV_VECTOR_VOLATILE = (*RVV_TAGS, *(half for names in RVV_HALVES.values() for half in names))
RISCV_REGS = {
    **{f"x{i}": f"reg{i}" for i in (0, *range(5, 32))},
    "zero": "reg0", "fp": "reg8",
    **{f"s{i}": f"reg{reg}" for i, reg in enumerate((8, 9, *range(18, 28)))},
    **{f"a{i}": f"reg{i + 10}" for i in range(8)},
    **{f"t{i}": f"reg{reg}" for i, reg in enumerate((5, 6, 7, 28, 29, 30, 31))},
}
NATIVE_ABI = {
    LOONG: (ARGUMENT_REGISTERS[LOONG], "r4", "r0", tuple(f"r{i}" for i in range(4, 21))),
    "x86_64": (X86_ARGS, "rax", None, (*X86_ARGS, "rax", "r10", "r11")),
    "aarch64": (ARGUMENT_REGISTERS["aarch64"], "x0", "xzr", tuple(f"x{i}" for i in range(18))),
    **dict.fromkeys(RISCV_ABIS, (ARGUMENT_REGISTERS["riscv64"], "reg10", "reg0",
                                tuple(sorted(set(RISCV_REGS.values()) - {"reg0"} - CALLEE_SAVED["riscv64"])))),
}
INTEGER = r"[+-]?(?:0[xX][0-9A-Fa-f]+|[0-9]+)"


def number(token):
    if not re.fullmatch(INTEGER, token):
        raise ValueError(f"expected integer, got {token!r}")
    unsigned = token.lstrip("+-")
    value = int(token, 16 if unsigned.lower().startswith("0x") else 10)
    if not -(1 << 63) <= value <= MASK:
        raise ValueError(f"integer outside 64-bit range: {token}")
    return value


def split_instruction(line):
    op, *tail = line.split(None, 1)
    return op, [operand.strip() for operand in re.split(r",(?![^()]*\))(?![^\[\]]*\])", tail[0])] if tail else []


def portable_signature(index, line, directive):
    types_pattern = "|".join(kind for kind in TYPES if kind != "void")
    match = re.fullmatch(rf"\.{directive}\s+({IDENT})\s*\(([^()]*)\)(?:\s*->\s*({types_pattern}|void))?", line)
    if not match:
        raise ValueError(f"line {index}: expected .{directive} name(arguments)[ -> type]")
    name, parameters, result = match.groups()
    fields = parameters.split(",") if parameters.strip() else []
    names = []
    types = []
    for param in fields:
        arg = re.fullmatch(rf"\s*({IDENT})(?:\s*:\s*({types_pattern}))?\s*", param)
        if not arg or arg[1] in names:
            raise ValueError(f"line {index}: invalid or duplicate parameter")
        names.append(arg[1])
        types.append(arg[2] or "u64")
    return name, tuple(names), Signature(tuple(types), result or "u64")


def portable_function(header, lines, contracts):
    name, params, signature = header
    instructions = []
    for index, line in lines:
        op, args = split_instruction(line)
        callee = None
        try:
            if re.fullmatch(rf"{LABEL}:", line):
                instructions.append(Instruction(index, "label", line[:-1]))
                continue
            if op == "jmp" and len(args) == 1 and re.fullmatch(LABEL, args[0]):
                instructions.append(Instruction(index, "jmp", args[0]))
                continue
            if op.startswith("v"):
                vector = portable_vector(op, args, index, IDENT, number)
                if vector:
                    instructions.extend(vector)
                    continue
            if op == "switch":
                if len(args) < 2 or len(args) % 2 or not all(re.fullmatch(LABEL, label) for label in args[1::2]):
                    raise ValueError("expected switch value, default[, case, label ...]")
                selector = args[0] if re.fullmatch(IDENT, args[0]) else number(args[0])
                cases = tuple((number(value) & MASK, label) for value, label in zip(args[2::2], args[3::2]))
                if len({value for value, _ in cases}) != len(cases):
                    raise ValueError("duplicate switch case")
                instructions.append(Instruction(index, "switch", args[1], (selector,), cases=cases))
                continue
            if op == "addr" and len(args) == 2 and re.fullmatch(IDENT, args[0]):
                ref = reference(args[1])
                if not re.fullmatch(IDENT, ref.symbol):
                    raise ValueError("addr requires a declared module symbol")
                instructions.append(Instruction(index, "data_addr", args[0], reference=ref))
                continue
            precision = None
            input_type = None
            if "." in op:
                operation, scalar = op.rsplit(".", 1)
                float_ops = FP_BINARY | FP_UNARY | {"fma", "fpext", "fptrunc", "sitofp", "uitofp",
                                                   "fcmpeq", "fcmplt", "fcmple", "fptosi", "fptoui"}
                if scalar in {"f32", "f64"} and operation in float_ops:
                    precision, op = scalar, operation
                    input_type = {"fpext": "f32", "fptrunc": "f64", "sitofp": "u64", "uitofp": "u64"}.get(op)
                    if (op == "fpext" and scalar != "f64") or (op == "fptrunc" and scalar != "f32"):
                        raise ValueError("invalid floating conversion precision")
            if precision:
                length = 4 if op == "fma" else 3 if op in FP_BINARY or op.startswith("fcmp") else 2
                if len(args) != length or not re.fullmatch(IDENT, args[0]):
                    raise ValueError(f"invalid operands for {op}.{precision}")
                destination, *inputs = args
            elif op == "call" and len(args) >= 2 and all(re.fullmatch(IDENT, arg) for arg in args[:2]):
                destination, callee, *inputs = args
            elif op == "call_void" and args and re.fullmatch(IDENT, args[0]):
                op, destination = "call", ""
                callee, *inputs = args
            elif op == "select" and len(args) == 4 and re.fullmatch(IDENT, args[0]):
                destination, *inputs = args
            elif op in {"br", "brz"} and len(args) == 2 and re.fullmatch(LABEL, args[1]):
                inputs, destination = args[:1], args[1]
            elif op == "os_exit" and len(args) == len(OS_PARAMETERS[op]):
                destination, inputs = "", args
            elif (op in OS_PARAMETERS and op != "os_exit"
                  and len(args) == 1 + len(OS_PARAMETERS[op]) and re.fullmatch(IDENT, args[0])):
                destination, *inputs = args
            elif op in STORES and len(args) == 3:
                destination, inputs = "", args
            elif op == "ret" and len(args) == (signature.result != "void"):
                destination, inputs = "", args
            elif ((op in {"mov", "mov32", "mov32s"} and len(args) == 2) or
                  (op in (BINARY | NARROW | LOADS) and len(args) == 3
                   and op not in {"mov32", "mov32s"})) and re.fullmatch(IDENT, args[0]):
                destination, *inputs = args
            else:
                raise ValueError(f"invalid instruction: {line}")
            if op in OS_PARAMETERS:
                inputs = [OS_LITERALS.get(parameter, {}).get(arg, arg)
                          for parameter, arg in zip(OS_PARAMETERS[op], inputs)]
            operands = tuple(arg if re.fullmatch(IDENT, arg) else number(arg) for arg in inputs)
            upper = None
            extra_outputs = ()
            if op == "call" and callee in contracts:
                contract = contracts[callee]
                if len(operands) != len(contract.parameters):
                    raise ValueError(f"invalid call to {callee} with {len(operands)} arguments")
                flattened = []
                for value, kind in zip(operands, contract.parameters, strict=True):
                    if kind in VECTOR_TYPES:
                        if not isinstance(value, str):
                            raise ValueError("vector call arguments must name vector registers")
                        flattened.extend(portable_halves(value, register_words(kind)))
                    else:
                        flattened.append(value)
                operands = tuple(flattened)
                if destination and contract.result in VECTOR_TYPES:
                    destination, upper, *extra = portable_halves(destination, register_words(contract.result))
                    extra_outputs = tuple(extra)
            elif op == "ret" and signature.result in VECTOR_TYPES:
                if not isinstance(operands[0], str):
                    raise ValueError("vector return values must name a vector register")
                operands = portable_halves(operands[0], register_words(signature.result))
            instructions.append(Instruction(index, op, destination, operands, callee,
                                            precision=precision, input_type=input_type, upper=upper,
                                            extra_outputs=extra_outputs))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    return Function(name, params, instructions, signature=signature)


def portable(source):
    groups = []
    externals = {}
    data = {}
    for index, raw in enumerate(source.splitlines(), 1):
        line = clean_line(raw, "x86_64")
        if not line:
            continue
        if re.match(r"\.extern(?:\s|$)", line):
            if groups:
                raise ValueError(f"line {index}: .extern declarations must precede functions")
            name, _, signature = portable_signature(index, line, "extern")
            if name in externals:
                raise ValueError(f"line {index}: duplicate external {name}")
            externals[name] = signature
            continue
        if re.match(r"\.(?:data|const|zero)(?:\s|$)", line):
            if groups:
                raise ValueError(f"line {index}: data declarations must precede functions")
            try:
                name, declaration = portable_data(line, number)
                if name in data:
                    raise ValueError(f"duplicate data symbol {name}")
                data[name] = declaration
            except ValueError as error:
                raise ValueError(f"line {index}: {error}") from error
            continue
        if line == ".func" or re.match(r"\.func\s", line):
            groups.append([])
        if not groups:
            raise ValueError(f"line {index}: expected a .func declaration")
        groups[-1].append((index, line))
    if not groups:
        raise ValueError("expected a .func declaration")
    headers = [portable_signature(*group[0], "func") for group in groups]
    contracts = externals | {name: signature for name, _, signature in headers}
    functions = [portable_function(header, group[1:], contracts) for header, group in zip(headers, groups, strict=True)]
    return functions, externals, data



def x86_register(token):
    if token.startswith("%") and token[1:] in (*NATIVE_ABI["x86_64"][3], *CALLEE_SAVED["x86_64"]):
        return token[1:]
    raise ValueError(f"unsupported x86-64 register: {token!r}")


X86_32 = {
    **{f"%e{name[1:]}": name for name in ("rax", "rdi", "rsi", "rdx", "rcx", "rbx", "rbp")},
    **{f"%{name}d": name for name in tuple(f"r{i}" for i in range(8, 16))},
}
X86_LOW = {
    "b": dict(zip(("%al", "%bl", "%dil", "%sil", "%dl", "%cl", "%bpl", *(f"%r{i}b" for i in range(8, 16))),
                  ("rax", "rbx", "rdi", "rsi", "rdx", "rcx", "rbp", *(f"r{i}" for i in range(8, 16))))),
    "w": dict(zip(("%ax", "%bx", "%di", "%si", "%dx", "%cx", "%bp", *(f"%r{i}w" for i in range(8, 16))),
                  ("rax", "rbx", "rdi", "rsi", "rdx", "rcx", "rbp", *(f"r{i}" for i in range(8, 16))))),
}
X86_HIGH = {"%ah": "rax", "%bh": "rbx", "%ch": "rcx", "%dh": "rdx"}
X86_CC = {
    "e": "eq", "z": "eq", "ne": "ne", "nz": "ne", "l": "slt", "le": "sle",
    "g": "sgt", "ge": "sge", "b": "ult", "be": "ule", "a": "ugt", "nbe": "ugt", "ae": "uge",
    "p": "uno", "pe": "uno", "np": "ord", "po": "ord",
    "c": "ult", "nae": "ult", "nc": "uge", "nb": "uge", "na": "ule",
    "nge": "slt", "ng": "sle", "nle": "sgt", "nl": "sge",
    "s": "mi", "ns": "pl", "o": "vs", "no": "vc",
}
ARM_CC = {
    "eq": "eq", "ne": "ne", "lt": "slt", "le": "sle", "gt": "sgt", "ge": "sge",
    "lo": "ult", "cc": "ult", "ls": "ule", "hi": "ugt", "hs": "uge", "cs": "uge",
    "mi": "mi", "pl": "pl", "vs": "vs", "vc": "vc",
}


def immediate(token, prefix):
    if not token.startswith(prefix):
        raise ValueError(f"expected {prefix} immediate, got {token!r}")
    return number(token[len(prefix):])


def x86_reg32(token):
    if token not in X86_32:
        raise ValueError(f"unsupported 32-bit x86 register: {token!r}")
    return X86_32[token]


def base_displacement(token, register):
    match = re.fullmatch(rf"({INTEGER})?\(([^(),]+)\)", token)
    if not match:
        raise ValueError(f"unsupported address: {token!r}")
    offset, base = match.groups()
    return register(base), number(offset) if offset else 0


def x86_address(token):
    return base_displacement(token, lambda reg: "sp" if reg == "%rsp" else x86_register(reg))


def x86_register_slice(token, suffix):
    if suffix == "q":
        return x86_register(token), 0
    if suffix == "l":
        return x86_reg32(token), 0
    if token in X86_LOW[suffix]:
        return X86_LOW[suffix][token], 0
    if suffix == "b" and token in X86_HIGH:
        return X86_HIGH[token], 8
    raise ValueError(f"unsupported x86 {X86_BITS[suffix]}-bit register: {token!r}")


def x86_read_slice(line, token, suffix, dest):
    reg, shift = x86_register_slice(token, suffix)
    width = X86_BITS[suffix]
    if width == 64:
        return [Instruction(line, "mov", dest, (reg,))]
    return [Instruction(line, "read_part", dest, (reg,), register_slice=(shift, width))]


def x86_write_slice(line, token, suffix, source):
    reg, shift = x86_register_slice(token, suffix)
    width = X86_BITS[suffix]
    if width >= 32:
        return [Instruction(line, "mov32" if width == 32 else "mov", reg, (source,))]
    return [Instruction(line, "write_part", reg, (source,), register_slice=(shift, width))]


def x86_computed_address(token, line):
    dest = "$x64_memory_address"
    if token.endswith("(%rip)"):
        return [Instruction(line, "data_addr", dest, reference=reference(token.removesuffix("(%rip)")))], dest
    if "," in token:
        *prep, result = x86_lea("leaq", [token, "%rax"], line)
        return [*prep, replace(result, destination=dest)], dest
    base, offset = x86_address(token)
    if base == "sp":
        raise ValueError("x86 atomic memory operand requires a general-purpose address register")
    return ([Instruction(line, "add", dest, (base, offset))], dest) if offset else ([], base)


def x86_vector_address(token, line):
    match = re.fullmatch(r"([^()]*)\((%[a-z0-9]+)\)", token)
    name = match[1] if match else token
    if "(" not in name and not re.fullmatch(INTEGER, name) and name:
        if not match:
            base = 0
        elif match[2] == "%rip":
            base = 0
        else:
            base = x86_register(match[2])
        symbol = "$x86_vec_symbol"
        addr = Instruction(line, "data_addr", symbol, reference=reference(name))
        if not base:
            return [addr], symbol
        result = "$x86_vec_address"
        return [addr, Instruction(line, "add", result, (base, symbol))], result
    if re.fullmatch(INTEGER, token):
        return [], number(token)
    return x86_computed_address(token, line)


def x86_scalar_memory(line, token, operation, value):
    store = operation.startswith("store")
    if "," not in token and not token.endswith("(%rip)"):
        base, offset = x86_address(token)
        if base == "sp":
            return [frame_access("x86_64", line, operation, value, offset)]
        prep = []
    else:
        prep, base = x86_computed_address(token, line)
        offset = 0
    return [*prep, Instruction(line, operation, "" if store else value,
                               (base, offset, value) if store else (base, offset))]


def x86_scalar_operand(line, token, suffix, dest):
    if token.startswith("$"):
        return [Instruction(line, "mov", dest, (immediate(token, "$"),))]
    if "(" not in token:
        return x86_read_slice(line, token, suffix, dest)
    return x86_scalar_memory(line, token, f"load{X86_BITS[suffix]}", dest)


def x86_bits(op, args, line):
    return x64_bit_instruction(op, args, line, x86_scalar_operand, x86_write_slice, x86_register_slice, immediate)


def x86_muldiv(op, args, line):
    return x64_muldiv(op, args, line, x86_scalar_operand, x86_write_slice, immediate)


def x86_condition(line, condition):
    if condition not in {"ule", "ugt", "sle", "sgt"}:
        return [], "flags_" + condition
    dest = "$x64_order_condition"
    less = "flags_ult" if condition in {"ule", "ugt"} else "flags_slt"
    ops = [Instruction(line, "or", dest, (less, "flags_eq"))]
    if condition in {"ugt", "sgt"}:
        ops.append(Instruction(line, "xor", dest, (dest, 1)))
    return ops, dest


X86_ARITHMETIC = {"cmp", "test", "add", "sub", "and", "or", "xor", "adc", "sbb", "adcx", "adox", "inc", "dec", "neg"}
X86_ARITHMETIC_ROOTS = {"cmp": "sub", "test": "and", "adc": "add", "sbb": "sub", "inc": "add", "dec": "sub",
                        "neg": "sub", "adcx": "add", "adox": "add"}


def x86_scalar_arithmetic(action, suffix, operands, line):
    unary = action in {"inc", "dec", "neg"}
    if action not in X86_ARITHMETIC or len(operands) != (1 if unary else 2):
        return []
    dest = operands[-1]
    if dest in {"%rsp", "%esp", "%sp", "%spl"} and action not in {"cmp", "test"}:
        return []
    width = X86_BITS[suffix]
    if action in {"adcx", "adox"} and (width not in {32, 64} or "(" in dest or operands[0].startswith("$")):
        raise ValueError("ADX requires a 32- or 64-bit register destination and a register or memory source")
    if not unary and all("(" in token for token in operands):
        raise ValueError("x86 arithmetic permits at most one memory operand")
    left, right = "$x64_scalar_left", "$x64_scalar_right"
    carry = {"adc": "flags_ult", "sbb": "flags_ult", "adcx": "flags_ult", "adox": "flags_vs"}.get(action)
    carry_flag = {"adcx": "ult", "adox": "vs"}.get(action)
    operation = X86_ARITHMETIC_ROOTS.get(action, action)
    prep = []
    destination_load = None

    if action == "xor" and operands[0] == dest:
        x86_register_slice(dest, suffix)
        left = right = 0
    elif action == "add" and width == 64 and all(token.startswith("%") and "(" not in token for token in operands):
        # Retain the architectural operands for symbolic TLS address materialization.
        right, left = (x86_register(token) for token in operands)
        flags, _ = x64_arithmetic_flags(line, operation, width, left, right)
        return [*(replace(inst, propagate_undefined=True) for inst in flags),
                Instruction(line, "add", left, (left, right))]
    else:
        prep = x86_scalar_operand(line, dest, suffix, left)
        if "(" in dest:
            destination_load = prep[-1]
        if action == "neg":
            left, right = 0, left
        elif unary:
            right = 1
        elif width == 64 and operands[0].startswith("$"):
            right = immediate(operands[0], "$")
            if right >= (1 << 64) - (1 << 31):
                right -= 1 << 64
            if not -(1 << 31) <= right < (1 << 31):
                raise ValueError("x86-64 arithmetic requires a signed 32-bit immediate")
        else:
            prep.extend(x86_scalar_operand(line, operands[0], suffix, right))

    flags, value = x64_arithmetic_flags(line, operation, width, left, right, carry,
                                        preserve_cf=action in {"inc", "dec"}, carry_flag=carry_flag)
    if action in {"cmp", "test"}:
        writes = []
    elif destination_load:
        # Retain the effective address computed for the load.
        write_op = destination_load.op.replace("load", "store")
        writes = [replace(destination_load, op=write_op, destination="", operands=(*destination_load.operands, value))]
    else:
        writes = x86_write_slice(line, dest, suffix, value)
    return [*prep, *flags, *writes]


def x86_immediate_shift(op, operands, line):
    form = re.fullmatch(r"(shl|sal|shr|sar)([bwlq])", op)
    if not form or len(operands) not in {1, 2} or len(operands) == 2 and not operands[0].startswith("$"):
        return []
    action, suffix = form.groups()
    width = X86_BITS[suffix]
    dest = operands[-1]
    count = 1 if len(operands) == 1 else immediate(operands[0], "$")
    if not 0 <= count <= 255:
        raise ValueError("shift requires an 8-bit immediate")
    count &= 63 if width == 64 else 31
    source = "$x64_shift_source"
    code = x86_scalar_operand(line, dest, suffix, source)
    memory = "(" in dest
    load = code[-1] if memory else None

    def emit(operation, name, *inputs):
        reg = "$x64_shift_" + name
        code.append(Instruction(line, operation, reg, inputs))
        return reg

    if not count:
        return code if memory else [*code, *x86_write_slice(line, dest, suffix, source)]
    left = action in {"shl", "sal"}
    source_sign = emit("lshr", "original_sign", source, width - 1)
    if action == "sar" and width < 64:
        shifted = emit("shl", "sign_position", source, 64 - width)
        source_bits = emit("ashr", "signed_source", shifted, 64 - width)
    else:
        source_bits = source
    operation = "shl" if left else "ashr" if action == "sar" else "lshr"
    result = emit(operation, "unmasked_result", source_bits, count)
    if width < 64:
        result = emit("and", "value", result, (1 << width) - 1)
    sign = emit("lshr", "sign", result, width - 1)
    zero = emit("eq", "zero", result, 0)
    parity = emit("popcount8", "parity", result)
    known = {"eq": zero, "mi": sign, "ord": emit("and", "parity_odd", parity, 1)}
    if action == "sar" or count < width:
        bit = width - count if left else min(count, width) - 1
        shifted = emit("lshr", "carry_position", source, bit)
        known["ult"] = emit("and", "carry", shifted, 1)
    if count == 1:
        known["vs"] = emit("xor", "overflow", sign, known["ult"]) if left else source_sign if action == "shr" else 0
        known["slt"] = emit("xor", "signed_less", sign, known["vs"])
    code.extend(clobber_flags(line))
    for flag, inverse in (("eq", "ne"), ("mi", "pl"), ("ord", "uno"), ("ult", "uge"),
                          ("vs", "vc"), ("slt", "sge")):
        if flag in known:
            code.extend((Instruction(line, "mov", "flags_" + flag, (known[flag],)),
                         Instruction(line, "xor", "flags_" + inverse, (known[flag], 1))))
    if memory:
        return [*code, replace(load, op=load.op.replace("load", "store"), destination="",
                               operands=(*load.operands, result))]
    return [*code, *x86_write_slice(line, dest, suffix, result)]


def x86_scalar_flags(op, operands, line):
    if op in {"clc", "stc", "cmc"} and not operands:
        if op == "cmc":
            carry = Instruction(line, "xor", "flags_ult", ("flags_ult", 1))
        else:
            carry = Instruction(line, "mov", "flags_ult", (int(op == "stc"),))
        return [carry, Instruction(line, "xor", "flags_uge", ("flags_ult", 1))]
    if op.startswith("set") and op[3:] in X86_CC and len(operands) == 1:
        prep, condition = x86_condition(line, X86_CC[op[3:]])
        return [*prep, *x86_write_slice(line, operands[0], "b", condition)]
    if len(operands) == 2 and (extension := re.fullmatch(r"mov([zs])([bwl])([wlq])", op)):
        sign, source, dest = extension.groups()
        width = X86_BITS[source]
        if width >= X86_BITS[dest] or sign == "z" and source == "l":
            return []
        value = "$x64_extended_move"
        prep = x86_scalar_operand(line, operands[0], source, value)
        if sign == "s":
            prep.extend((Instruction(line, "shl", value, (value, 64 - width)),
                         Instruction(line, "ashr", value, (value, 64 - width))))
        return [*prep, *x86_write_slice(line, operands[1], dest, value)]
    if op in {"movb", "movw"} and len(operands) == 2:
        source, dest = operands
        suffix = op[-1]
        temp = "$x64_move_value"
        prep = x86_scalar_operand(line, source, suffix, temp)
        if "(" not in dest:
            return [*prep, *x86_write_slice(line, dest, suffix, temp)]
        return [*prep, *x86_scalar_memory(line, dest, f"store{X86_BITS[suffix]}", temp)]
    if not op or op[-1] not in X86_BITS:
        return []
    action, suffix = op[:-1], op[-1]
    width = X86_BITS[suffix]
    if action.startswith("cmov") and action[4:] in X86_CC and len(operands) == 2 and suffix != "b":
        left, right = "$x64_cmov_before", "$x64_cmov_source"
        prep = x86_scalar_operand(line, operands[0], suffix, right)
        prep.extend(x86_scalar_operand(line, operands[1], suffix, left))
        flags, condition = x86_condition(line, X86_CC[action[4:]])
        return [*prep, *flags, Instruction(line, "select", "$x64_cmov", (condition, right, left)),
                *x86_write_slice(line, operands[1], suffix, "$x64_cmov")]
    if action == "not" and len(operands) == 1 and "(" not in operands[0]:
        temp = "$x64_not_value"
        return [*x86_read_slice(line, operands[0], suffix, temp),
                Instruction(line, "xor", temp, (temp, (1 << width) - 1)),
                *x86_write_slice(line, operands[0], suffix, temp)]
    return x86_scalar_arithmetic(action, suffix, operands, line) or x86_immediate_shift(op, operands, line)


def x86_instruction(op, args):
    shifts = {"shl": "shl", "sal": "shl", "shr": "lshr", "sar": "ashr"}
    unary_shifts = {root + suffix for root in shifts for suffix in ("q", "l")}
    if op in unary_shifts and len(args) == 1:
        args = ["$1", *args]
    width = 32 if op.endswith("l") else 64
    narrow = "32" if width == 32 else ""
    register = x86_reg32 if narrow else x86_register
    root = op[:-1]
    if len(args) != 2:
        raise ValueError(f"unsupported x86-64 instruction: {op}")
    source, dest = args
    loads = {"movzbl": "load8", "movzbq": "load8", "movzwl": "load16", "movzwq": "load16",
             "movsbq": "load8s", "movswq": "load16s", "movslq": "load32s",
             "movq": "load64", "movl": "load32"}
    if op in loads and "(" in source:
        return loads[op], register(dest), x86_address(source)
    if op in {"movq", "movl", "movb", "movw"} and "(" in dest:
        suffix = op[-1]
        width = {"b": 8, "w": 16, "l": 32, "q": 64}[suffix]
        if source.startswith("$"):
            value = immediate(source, "$")
        elif suffix in X86_LOW:
            if source not in X86_LOW[suffix]:
                raise ValueError(f"unsupported {width}-bit x86 register: {source!r}")
            value = X86_LOW[suffix][source]
        else:
            value = register(source)
        if width == 64 and isinstance(value, int) and not -(1 << 31) <= value < (1 << 31):
            raise ValueError("movq to memory requires a signed 32-bit immediate")
        return f"store{width}", "", (*x86_address(dest), value)
    destination = register(dest)
    if root in shifts and source == "%cl":
        value = "rcx"
    elif source.startswith("$"):
        value = immediate(source, "$")
        if width == 64 and op not in {"movq", "movabsq", *unary_shifts} and not -(1 << 31) <= value < (1 << 31):
            raise ValueError("instruction requires a signed 32-bit immediate")
        if root in shifts and not 0 <= value <= 255:
            raise ValueError("shift requires an 8-bit immediate")
    else:
        value = register(source)
    if op in {"movq", "movabsq", "movl"}:
        return "mov" + narrow, destination, (value,)
    if root == "xor" and value == destination:
        return "mov" + narrow, destination, (0,)
    if root in shifts:
        return shifts[root] + narrow, destination, (destination, value)
    if root in {"add", "sub", "and", "or", "xor"}:
        return root + narrow, destination, (destination, value)
    raise ValueError(f"unsupported x86-64 instruction: {op}")


def arm_register(token):
    if token in {"xzr", "wzr"} or re.fullmatch(r"[xw](?:[0-9]|1[0-7]|19|2[0-9])", token):
        return "x" + token[1:]
    raise ValueError(f"unsupported AArch64 register: {token!r}")


def arm_operand(token):
    return number(token.removeprefix("#")) if re.fullmatch(rf"#?{INTEGER}", token) else arm_register(token)


def arm_address(token):
    match = re.fullmatch(rf"\[(x[0-9]+|sp)(?:\s*,\s*#?({INTEGER}))?\]", token)
    if not match:
        raise ValueError(f"unsupported AArch64 address: {token!r}")
    base, offset = match.groups()
    return (base if base == "sp" else arm_register(base)), number(offset) if offset else 0


def arm_instruction(op, args):
    operations = {"add": "add", "sub": "sub", "mul": "mul", "and": "and",
                  "orr": "or", "eor": "xor", "lsl": "shl", "lsr": "lshr", "asr": "ashr"}
    if len(args) == 2:
        dest, source = args
        register = arm_register(dest)
        width = 32 if dest.startswith("w") else 64
        loads = {"ldr": f"load{width}", "ldur": f"load{width}", "ldrb": "load8",
                 "ldurb": "load8", "ldrh": "load16", "ldurh": "load16", "ldrsw": "load32s"}
        stores = {"str": f"store{width}", "stur": f"store{width}", "strb": "store8",
                  "sturb": "store8", "strh": "store16", "sturh": "store16"}
        if op in loads:
            return loads[op], register, arm_address(source)
        if op in stores:
            return stores[op], "", (*arm_address(source), register)
        if op == "mov":
            return ("mov32" if width == 32 else "mov"), register, (arm_operand(source),)
        if op == "neg":
            return ("sub32" if width == 32 else "sub"), register, (0, arm_register(source))
        if op == "mvn":
            return ("xor32" if width == 32 else "xor"), register, (arm_register(source), -1)
        if op in {"uxtb", "uxth"}:
            return "and32", register, (arm_register(source), 255 if op == "uxtb" else 65535)
        if op in {"cset", "csetm"} and source in ARM_CC:
            flag = "flags_" + ARM_CC[source]
            if op == "csetm":
                return ("sub32" if width == 32 else "sub"), register, (0, flag)
            return "mov", register, (flag,)
    if op in operations and len(args) == 3:
        dest, *sources = args
        operation = operations[op] + ("32" if dest.startswith("w") else "")
        return operation, arm_register(dest), tuple(map(arm_operand, sources))
    raise ValueError(f"unsupported AArch64 instruction: {op}")


def riscv_register(token):
    if token not in RISCV_REGS:
        raise ValueError(f"unsupported RISC-V register: {token!r}")
    return RISCV_REGS[token]


def riscv_address(token):
    return base_displacement(token, lambda reg: "sp" if reg in {"sp", "x2"} else riscv_register(reg))


def riscv_instruction(op, args):
    operations = {"add": "add", "sub": "sub", "mul": "mul", "and": "and",
                  "or": "or", "xor": "xor", "sll": "shl", "srl": "lshr",
                  "sra": "ashr", "slt": "slt", "sltu": "ult", "addw": "add32s",
                  "subw": "sub32s", "mulw": "mul32s", "sllw": "shl32s",
                  "srlw": "lshr32s", "sraw": "ashr32s",
                  "mulh": "mul_hi_signed", "mulhu": "mul_hi_unsigned", "mulhsu": "mul_hi_signed_unsigned"}
    operations.update({op: "rv64_" + op for op in ("div", "divu", "rem", "remu", "divw", "divuw", "remw", "remuw")})
    immediates = {"addi": "add", "andi": "and", "ori": "or", "xori": "xor",
                  "slli": "shl", "srli": "lshr", "srai": "ashr", "slti": "slt", "sltiu": "ult",
                  "addiw": "add32s", "slliw": "shl32s", "srliw": "lshr32s", "sraiw": "ashr32s"}
    if len(args) == 2:
        dest, source = args
        register = riscv_register(dest)
        if op in RV_LOADS:
            return RV_LOADS[op], register, riscv_address(source)
        if op in RV_STORES:
            return RV_STORES[op], "", (*riscv_address(source), register)
        if op in {"seqz", "snez", "sltz", "sgtz", "neg", "negw", "not", "zext.b", "zext.h"}:
            value = riscv_register(source)
            operation = {"seqz": "eq", "snez": "ne", "sltz": "slt", "sgtz": "sgt",
                         "neg": "sub", "negw": "sub32s", "not": "xor", "zext.b": "and", "zext.h": "and"}[op]
            operands = (0, value) if op in {"neg", "negw"} else (value, {"not": -1, "zext.b": 255,
                                                                         "zext.h": 65535}.get(op, 0))
            return operation, register, operands
        if op in {"li", "lui"}:
            value = number(source)
            return ("mov32s", register, (value << 12,)) if op == "lui" else ("mov", register, (value,))
        if op in {"mv", "sext.w"}:
            return ("mov32s" if op == "sext.w" else "mov"), register, (riscv_register(source),)
    if len(args) == 3 and op in operations:
        dest, first, second = map(riscv_register, args)
        return operations[op], dest, (first, second)
    if len(args) == 3 and op in immediates:
        dest, source, literal = args
        return immediates[op], riscv_register(dest), (riscv_register(source), number(literal))
    raise ValueError(f"unsupported RV64 instruction: {op}")


def branch(arch, op, args, index):
    unconditional = {"x86_64": "jmp", "aarch64": "b", **dict.fromkeys(RISCV_ABIS, "j")}
    if op == unconditional[arch] and len(args) == 1 and re.fullmatch(LABEL, args[0]):
        return [Instruction(index, "jmp", args[0])]
    if not args or not re.fullmatch(LABEL, args[-1]):
        return []
    target = args[-1]
    compare = None
    if arch == "x86_64" and len(args) == 1 and op.startswith("j"):
        compare = X86_CC.get(op[1:])
        if compare:
            prep, condition = x86_condition(index, compare)
            return [*prep, Instruction(index, "br", target, (condition,))]
        return []
    elif arch == "aarch64" and len(args) == 1 and op.startswith("b."):
        compare = ARM_CC.get(op[2:])
        return [Instruction(index, "br", target, ("flags_" + compare,))] if compare else []
    elif arch == "aarch64" and len(args) == 2 and op in {"cbz", "cbnz"}:
        operand = arm_register(args[0])
        if args[0].startswith("w"):
            temp = Instruction(index, "mov32", "branch_value", (operand,))
            operand = "branch_value"
        else:
            temp = None
        jump = Instruction(index, "brz" if op == "cbz" else "br", target, (operand,))
        return [temp, jump] if temp else [jump]
    elif arch == "aarch64" and len(args) == 3 and op in {"tbz", "tbnz"}:
        register = arm_register(args[0])
        bit = immediate(args[1], "#")
        if not 0 <= bit < (32 if args[0].startswith("w") else 64):
            raise ValueError("AArch64 test bit is outside the register")
        return [Instruction(index, "and", "branch_value", (register, 1 << bit)),
                Instruction(index, "brz" if op == "tbz" else "br", target, ("branch_value",))]
    elif arch in RISCV_ABIS and len(args) == 2 and op in {"beqz", "bnez"}:
        return [Instruction(index, "brz" if op == "beqz" else "br",
                            target, (riscv_register(args[0]),))]
    elif arch == "riscv32" and len(args) == 2 and op in {"bgtz", "blez", "bltz", "bgez"}:
        compare = {"bgtz": "sgt", "blez": "sle", "bltz": "slt", "bgez": "sge"}[op]
        operands = (riscv_register(args[0]), 0)
    elif arch in RISCV_ABIS and len(args) == 3:
        compare = {"beq": "eq", "bne": "ne", "blt": "slt", "bge": "sge",
                   "bltu": "ult", "bgeu": "uge", "bgt": "sgt", "ble": "sle",
                   "bgtu": "ugt", "bleu": "ule"}.get(op)
        if compare:
            operands = tuple(map(riscv_register, args[:2]))
    if compare:
        if arch == "riscv32" and compare not in {"eq", "ne"}:
            compare = "rv32_" + compare
        return [Instruction(index, compare, "branch_value", operands),
                Instruction(index, "br", target, ("branch_value",))]
    return []


ARM_NZCV = ("flags_mi", "flags_eq", "flags_uge", "flags_vs")


def arm_write_nzcv(line, updates):
    """Update primitive flags and derive the conditions that depend on them."""
    code = [Instruction(line, "mov", flag, (value,)) for flag, value in updates.items()]
    n, z, c, v = ARM_NZCV

    def derived(op, flag, *args):
        code.append(Instruction(line, op, "flags_" + flag, args, propagate_undefined=True))

    if n in updates or v in updates:
        derived("xor", "slt", n, v)
        derived("xor", "sge", "flags_slt", 1)
    if n in updates or v in updates or z in updates:
        derived("or", "sle", "flags_slt", z)
        derived("xor", "sgt", "flags_sle", 1)
    if c in updates:
        derived("xor", "ult", c, 1)
    if c in updates or z in updates:
        derived("or", "ule", "flags_ult", z)
        derived("xor", "ugt", "flags_ule", 1)
    for flag, inverse in ((n, "pl"), (z, "ne"), (v, "vc")):
        if flag in updates:
            derived("xor", inverse, flag, 1)
    return code


def arm_flag_access(op, args, line):
    n, z, c, v = ARM_NZCV
    code = []

    def emit(operation, name, *operands):
        temp = "$arm_nzcv_" + name
        code.append(Instruction(line, operation, temp, operands))
        return temp

    def extract(value, bit, name):
        shifted = emit("lshr", name + "_shift", value, bit)
        return emit("and", name, shifted, 1)

    if op == "mrs" and len(args) == 2 and args[1].lower() == "nzcv":
        dest = arm_register(args[0])
        value = 0
        for bit, flag in enumerate(reversed(ARM_NZCV), 28):
            placed = emit("shl", flag + "_placed", flag, bit)
            value = emit("or", flag + "_merged", value, placed)
        return [*code, Instruction(line, "mov", dest if dest != "xzr" else "$arm_nzcv_discard", (value,))]
    if op == "msr" and len(args) == 2 and args[0].lower() == "nzcv":
        source = arm_register(args[1])
        updates = {flag: extract(source, bit, flag) for bit, flag in enumerate(reversed(ARM_NZCV), 28)}
    elif op == "cfinv" and not args:
        updates = {c: emit("xor", "carry", c, 1)}
    elif op == "axflag" and not args:
        ordered = emit("xor", "ordered", v, 1)
        updates = {n: 0, z: emit("or", "external_zero", z, v), c: emit("and", "external_carry", c, ordered), v: 0}
    elif op == "xaflag" and not args:
        carry = emit("or", "arm_carry", c, z)
        lower = emit("xor", "external_lower", c, 1)
        updates = {n: emit("xor", "arm_negative", carry, 1), z: emit("and", "arm_zero", z, c),
                   c: carry, v: emit("and", "arm_overflow", lower, z)}
    elif op == "rmif" and len(args) == 3:
        source = arm_register(args[0])
        shift, mask = (immediate(token, "#") for token in args[1:])
        if not 0 <= shift < 64 or not 0 <= mask < 16:
            raise ValueError("AArch64 RMIF requires a six-bit rotation and a four-bit mask")
        if not mask:
            return [Instruction(line, "mov", "$arm_nzcv_discard", (0,))]
        updates = {flag: extract(source, (shift + bit) % 64, flag)
                   for bit, flag in enumerate(reversed(ARM_NZCV)) if mask & (1 << bit)}
    elif op in {"setf8", "setf16"} and len(args) == 1:
        source = arm_register(args[0])
        width = int(op[4:])
        low = emit("and", "low", source, (1 << width) - 1)
        negative = extract(source, width - 1, "negative")
        next_bit = extract(source, width, "above")
        updates = {n: negative, z: emit("eq", "zero", low, 0), v: emit("xor", "overflow", negative, next_bit)}
    else:
        return []
    return [*code, *arm_write_nzcv(line, updates)]


def arm_arithmetic_flags(op, args, line):
    aliases = {"cmn": "adds", "cmp": "subs", "negs": "subs", "ngc": "sbc", "ngcs": "sbcs", "tst": "ands"}
    if op in {"cmn", "cmp", "tst"} and len(args) in {2, 3}:
        args = [args[0][0] + "zr", *args]
    elif op in {"negs", "ngc", "ngcs"} and len(args) in {2, 3}:
        args = [args[0], args[0][0] + "zr", *args[1:]]
    op = aliases.get(op, op)
    with_carry = op in {"adc", "adcs", "sbc", "sbcs"}
    logical = op in {"ands", "bics"}
    if not (logical or with_carry or op in {"adds", "subs"}) or len(args) not in {3, 4}:
        return []
    dest = arm_register(args[0])
    narrow = args[0].startswith("w")
    width = 32 if narrow else 64
    suffix = "32" if narrow else ""
    subtract = op.startswith(("sub", "sbc"))
    if with_carry:
        if len(args) != 3 or any(arg[0] != args[0][0] for arg in args):
            raise ValueError("AArch64 carry arithmetic requires three registers of the same width")
        left, right = map(arm_register, args[1:])
    else:
        left, right = arm_register(args[1]), arm_operand(args[2])
    code = []

    def emit(operation, name, *operands):
        temp = "$arm_alu_" + name
        code.append(Instruction(line, operation, temp, operands))
        return temp

    if len(args) == 4:
        mode = args[3]
        if not logical and (extension := arm_extension(line, right, mode)):
            code.extend(extension)
            right = "arm_extended"
        else:
            shift = re.fullmatch(r"(lsl|lsr|asr|ror)\s+#?([0-9]+)", mode)
            if not shift or int(shift[2]) >= width or shift[1] == "ror" and not logical:
                raise ValueError("unsupported AArch64 arithmetic operand modifier")
            amount = int(shift[2])
            if shift[1] == "ror":
                low = emit("lshr" + suffix, "rotate_low", right, amount)
                high = emit("shl" + suffix, "rotate_high", right, (width - amount) % width)
                right = emit("or", "rotated", low, high)
            else:
                operation = {"lsl": "shl", "lsr": "lshr", "asr": "ashr"}[shift[1]]
                right = emit(operation + suffix, "right_shifted", right, amount)
    if narrow:
        left = emit("mov32", "left", left)
        right = emit("mov32", "right", right)
    if logical:
        if op == "bics":
            right = emit("xor" + suffix, "inverted", right, -1)
        result = emit("and" + suffix, "value", left, right)
        c, v = 0, 0
    else:
        # A64 subtraction is addition of the complemented second operand and C.
        if subtract:
            right = emit("xor" + suffix, "inverted", right, -1)
        carry_in = "flags_uge" if with_carry else int(subtract)
        partial = emit("add" + suffix, "partial", left, right)
        result = emit("add" + suffix, "value", partial, carry_in)
        if op.endswith("s"):
            carry = emit("ult", "carry", partial, left)
            extra = emit("ult", "extra_carry", result, partial)
            c = emit("or", "c", carry, extra)
            sign_changes = emit("xor", "sign_changes", left, result)
            different_sign = emit("xor", "different_sign", left, right)
            same_sign = emit("xor", "same_sign", different_sign, -1)
            overflow_bits = emit("and", "overflow_bits", sign_changes, same_sign)
            v = emit("lshr", "v", overflow_bits, width - 1)
    if op.endswith("s"):
        n = emit("lshr", "n", result, width - 1)
        z = emit("eq", "z", result, 0)
        code.extend(arm_write_nzcv(line, dict(zip(ARM_NZCV, (n, z, c, v)))))
    if dest != "xzr":
        code.append(Instruction(line, "mov" + suffix, dest, (result,)))
    return code


def compare_flags(arch, op, args, index):
    if arch != "aarch64":
        return []
    if op in {"ccmp", "ccmn", "fccmp", "fccmpe"} and len(args) == 4:
        nzcv = immediate(args[2], "#")
        if not 0 <= nzcv < 16:
            raise ValueError("AArch64 conditional comparison requires a four-bit NZCV immediate")
        if op.startswith("f"):
            comparison = scalar_arm(index, "fcmp" if op == "fccmp" else "fcmpe", args[:2])
        else:
            comparison = arm_arithmetic_flags("cmp" if op == "ccmp" else "cmn", args[:2], index)
        if args[3] in {"al", "nv"}:
            return comparison
        if args[3] in ARM_CC:
            condition = "$arm_compare_condition"
            fallback = []
            updates = {}
            for bit, flag in enumerate(reversed(ARM_NZCV)):
                value = "$arm_compare_" + flag
                fallback.append(Instruction(index, "select", value, (condition, flag, (nzcv >> bit) & 1)))
                updates[flag] = value
            return [Instruction(index, "mov", condition, ("flags_" + ARM_CC[args[3]],)),
                    *comparison, *fallback, *arm_write_nzcv(index, updates)]
    return arm_arithmetic_flags(op, args, index) or arm_flag_access(op, args, index)


# Only metadata that cannot alter a supported instruction or redirect a symbol.
BEFORE = (
    r"\.text",
    rf"\.p2align\s+[0-9]+",
    r'\.file\s+"[^"\\]*"',
    rf"\.(?:globl|global)\s+{IDENT}",
    rf"\.type\s+{IDENT}\s*,\s*[@%]function",
)
UNWIND = (
    r"\.cfi_(?:startproc|endproc|remember_state|restore_state)",
    r"\.cfi_(?:def_cfa|def_cfa_offset|def_cfa_register|adjust_cfa_offset|offset|restore)\s+[%A-Za-z0-9_, +\-]+",
)
TRAILER = (r"\.addrsig", rf"\.addrsig_sym\s+{SYMBOL_NAME}", r'\.ident\s+"[^"\\]*"')
AFTER = r'\.section\s+"?\.note\.GNU-stack"?\s*,\s*""\s*,\s*[@%]progbits'
X86_METADATA = (r"\.att_syntax", r"\.p2align\s+\d+\s*,\s*(?:0x90|144)(?:\s*,\s*\d+)?",
                r"\.prefalign\s+[0-9]+\s*,\s*\.Lfunc_end[0-9]+\s*,\s*nop")
RISCV_ATTRIBUTES = (r'\.attribute\s+(?:4|stack_align)\s*,\s*16',
                    r'\.attribute\s+(?:5|arch)\s*,\s*"rv(?:32|64)[a-z0-9_]+"',
                    r'\.attribute\s+(?:6|unaligned_access)\s*,\s*[01]')


def frame_access(arch, index, operation, register, offset, basis=None):
    narrow = arch == "riscv32" and not register.startswith("freg")
    preserved_ops = {"load32", "store32"} if narrow else {"load64", "store64"}
    if register in CALLEE_SAVED[arch] | {LINK} and operation in preserved_ops:
        preserve = SAVE_REGISTER if operation.startswith("store") else RESTORE_REGISTER
        if arch in {"x86_64", "riscv32"} and register != LINK:
            precision = "f64" if arch == "riscv32" and not narrow else None
            if preserve == SAVE_REGISTER:
                return Instruction(index, FRAME_PRESERVED_STORE, "", (offset, register), basis=basis, precision=precision)
            return Instruction(index, FRAME_PRESERVED_LOAD, register, (offset,), basis=basis, precision=precision)
        return Instruction(index, preserve, register, (offset,), basis=basis)
    if operation in STORES:
        return Instruction(index, f"frame_{operation}", "", (offset, register), basis=basis)
    if arch in NATIVE_ABI and register == NATIVE_ABI[arch][2]:
        raise ValueError("load into the zero register is unsupported")
    return Instruction(index, f"frame_{operation}", register, (offset,), basis=basis)


def arm_stack_pair(op, args, index):
    if op not in {"stp", "ldp"} or len(args) not in {3, 4}:
        return []
    first, second, address, *tail = args
    if not all(reg.startswith("x") or reg == "lr" for reg in (first, second)):
        raise ValueError("only 64-bit AArch64 stack register pairs are supported")
    first, second = tuple(LINK if reg in {"x30", "lr"} else arm_register(reg) for reg in (first, second))
    if op == "ldp" and first == second:
        raise ValueError("AArch64 pair load requires distinct registers")
    preindex = address.endswith("!")
    base, displacement = arm_address(address.removesuffix("!"))
    basis = "x29" if base == "x29" and not (preindex or tail) else None
    if (base != "sp" and not basis) or (preindex and tail):
        raise ValueError("AArch64 pair access requires a stack or frame pointer address")
    instructions = []
    if preindex:
        instructions.append(Instruction(index, STACK_ADJUST, "", (-displacement,)))
        displacement = 0
    operation = "load64" if op == "ldp" else "store64"
    instructions.extend((frame_access("aarch64", index, operation, first, displacement, basis),
                         frame_access("aarch64", index, operation, second, displacement + 8, basis)))
    if tail:
        instructions.append(Instruction(index, STACK_ADJUST, "", (-number(tail[0].removeprefix("#")),)))
    return instructions


def x86_memory_arithmetic(op, args, line):
    if len(args) != 2 or op[:-1] not in {"add", "sub", "and", "or", "xor", "imul"}:
        return []
    if op[-1] not in "ql" or "(" not in args[0]:
        return []
    base, displacement = x86_address(args[0])
    width = 32 if op.endswith("l") else 64
    dest = (x86_reg32 if width == 32 else x86_register)(args[1])
    root = "mul" if op[:-1] == "imul" else op[:-1]
    operation = root + ("32" if width == 32 else "")
    register = "memory_value"
    load = (frame_access("x86_64", line, f"load{width}", register, displacement) if base == "sp"
            else Instruction(line, f"load{width}", register, (base, displacement)))
    return [load, Instruction(line, operation, dest, (dest, register)), *clobber_flags(line)]


def x86_scalar_or_packed_access(op, operands, line):
    if lifted := (x86_scalar_flags(op, operands, line)
                  or x86_bits(op, operands, line)
                  or x86_muldiv(op, operands, line)
                  or packed_x86(op, operands, line, x86_address, frame_access, immediate, x86_register, x86_reg32)
                  or x86_float(op, operands, line, x86_address, frame_access, x86_register, x86_reg32)
                  or x86_memory_arithmetic(op, operands, line)):
        return lifted
    operation, dest, values = x86_instruction(op, operands)
    return [Instruction(line, operation, dest, values)]


def x86_indexed_access(op, operands, line):
    if op in {"lea", "leaq", "leal"}:
        return []
    for position, token in enumerate(operands):
        if not re.fullmatch(rf"(?:{INTEGER})?\(%?[a-z0-9]*\s*,[^()]+\)", token):
            continue
        *address, value = x86_lea("leaq", [token, "%rax"], line)
        synthetic = list(operands)
        synthetic[position] = "(%rax)"
        loads = x86_scalar_or_packed_access(op, synthetic, line)
        lifted = [replace(inst, operands=("memory_address", *inst.operands[1:]))
                  if inst.op in LOADS | STORES and inst.operands[0] == "rax" else inst for inst in loads]
        if lifted == loads:
            raise ValueError("unsupported indexed x86-64 memory operation")
        return [*address, replace(value, destination="memory_address"), *lifted]
    return []


def scalar_arm(line, op, operands):
    result = []
    scalar = arm_float(op, operands, line, arm_address, frame_access, arm_register, immediate, ARM_CC)
    for inst in scalar:
        result.append(inst)
        writes, _ = register_effects(inst)
        updated = (*writes, inst.destination) if inst.op == RESTORE_REGISTER else writes
        for dest in updated:
            if re.fullmatch(r"v[0-9]+", dest):
                result.append(Instruction(line, "mov", f"{dest}_hi", (0,)))
    return result


def arm_indexed_access(op, operands, line):
    if len(operands) != 2:
        return []
    match = re.fullmatch(r"\[(x[0-9]+),\s*([xw][0-9]+)(?:,\s*(lsl|uxtw|sxtw|sxtx)(?:\s+#?([0-4]))?)?\]", operands[1])
    if not match:
        return []
    base, offset, extend, shift = match.groups()
    base, index = arm_register(base), arm_register(offset)
    prep = []
    if offset.startswith("w"):
        if extend not in {"uxtw", "sxtw"}:
            raise ValueError("AArch64 word offset requires extension")
        prep.append(Instruction(line, "mov32s" if extend == "sxtw" else "mov32", "arm_index", (index,)))
        index = "arm_index"
    if shift and int(shift):
        prep.append(Instruction(line, "shl", "arm_scaled_index", (index, int(shift))))
        index = "arm_scaled_index"
    prep.append(Instruction(line, "add", "arm_register_address", (base, index)))
    synthetic = [operands[0], "[x0]"]
    access = (packed_arm(op, synthetic, line, arm_address, frame_access, arm_register, immediate)
              or scalar_arm(line, op, synthetic))
    if not access:
        operation, dest, values = arm_instruction(op, synthetic)
        access = [Instruction(line, operation, dest, values)]
    return prep + [replace(inst, operands=("arm_register_address", *inst.operands[1:]))
                   if inst.op in LOADS | STORES and inst.operands[0] == "x0" else inst for inst in access]


def x86_lea(op, args, line):
    if op not in {"leaq", "leal"} or len(args) != 2:
        return []
    match = re.fullmatch(rf"({INTEGER})?\(([^()]*)\)", args[0])
    if not match:
        raise ValueError("unsupported LEA address")
    disp, address = match.groups()
    parts = [part.strip() for part in address.split(",")]
    if len(parts) > 3:
        raise ValueError("invalid LEA address")
    base, index, scale = (parts + ["", ""])[:3]
    dest = (x86_reg32 if op == "leal" else x86_register)(args[1])
    displacement = number(disp) if disp else 0
    if not -(1 << 31) <= displacement < (1 << 31):
        raise ValueError("LEA requires a signed 32-bit displacement")
    if op == "leaq" and base == "%rsp" and not index and dest == "rbp":
        return [Instruction(line, FRAME_ANCHOR, dest, (displacement,))]
    narrow = op == "leal" or base in X86_32 or index in X86_32
    value = (x86_reg32(base) if base in X86_32 else x86_register(base)) if base else 0
    result = []
    if index:
        operand = x86_reg32(index) if index in X86_32 else x86_register(index)
        factor = number(scale) if scale else 1
        if factor not in {1, 2, 4, 8}:
            raise ValueError("invalid LEA index scale")
        result.extend([Instruction(line, "mul", "lea_index", (operand, factor)),
                       Instruction(line, "add", "lea_value", (value, "lea_index"))])
        value = "lea_value"
    if displacement:
        result.append(Instruction(line, "add", "lea_disp", (value, displacement)))
        value = "lea_disp"
    result.append(Instruction(line, "mov32" if narrow else "mov", dest, (value,)))
    return result


def arm_extension(line, source, mode):
    match = re.fullmatch(r"([su])xt([bhwx])(?:\s+#([0-4]))?", mode)
    if not match:
        return []
    signed, size, shift = match.groups()
    width = {"b": 8, "h": 16, "w": 32, "x": 64}[size]
    dest = "arm_extended"
    if width == 64:
        result = [Instruction(line, "mov", dest, (source,))]
    elif signed == "s":
        result = [Instruction(line, "shl", dest, (source, 64 - width)),
                  Instruction(line, "ashr", dest, (dest, 64 - width))]
    else:
        result = [Instruction(line, "and", dest, (source, (1 << width) - 1))]
    if shift:
        result.append(Instruction(line, "shl", dest, (dest, int(shift))))
    return result


def arm_muldiv(op, args, line):
    high = {"smulh": "mul_hi_signed", "umulh": "mul_hi_unsigned"}
    widening = re.fullmatch(r"([su])(mull|maddl|msubl|mnegl)", op)
    if op not in {"madd", "msub", "mneg", "sdiv", "udiv", *high} and not widening:
        return []
    accumulate = op in {"madd", "msub"} or widening and widening[2] in {"maddl", "msubl"}
    if len(args) != (4 if accumulate else 3):
        raise ValueError(f"invalid AArch64 {op} operands")
    width = args[0][0]
    input_size = "w" if widening else "x" if op in high else width
    output_size = "x" if widening else input_size
    expected = (output_size, input_size, input_size) + ((output_size,) if accumulate else ())
    if any(token[0] != size for token, size in zip(args, expected)):
        raise ValueError(f"invalid AArch64 {op} register widths")
    dest, left, right, *accumulators = map(arm_register, args)
    if dest == "xzr":
        return [Instruction(line, "mov", "$arm_muldiv_discard", (0,))]
    suffix = "32" if width == "w" else ""
    if op in {"sdiv", "udiv"}:
        return [Instruction(line, op + "_total" + (suffix or "64"), dest, (left, right))]
    if op in high:
        return [Instruction(line, high[op], dest, (left, right))]
    code = []
    if widening:
        extend = "mov32s" if widening[1] == "s" else "mov32"
        code.extend((Instruction(line, extend, "$arm_mul_left", (left,)),
                     Instruction(line, extend, "$arm_mul_right", (right,))))
        left, right = "$arm_mul_left", "$arm_mul_right"
        if widening[2] == "mull":
            return [*code, Instruction(line, "mul", dest, (left, right))]
    product = "$arm_product"
    code.append(Instruction(line, "mul" + suffix, product, (left, right)))
    accumulator = accumulators[0] if accumulate else 0
    operator = "add" if op in {"madd", "smaddl", "umaddl"} else "sub"
    return [*code, Instruction(line, operator + suffix, dest, (accumulator, product))]


def arm_move_wide(op, args, line):
    if op not in {"movz", "movn", "movk"} or len(args) not in {2, 3}:
        return []
    dest = arm_register(args[0])
    width = 32 if args[0].startswith("w") else 64
    kind = "mov32" if width == 32 else "mov"
    literal = immediate(args[1], "#")
    modifier = re.fullmatch(r"lsl\s+#(0|16|32|48)", args[2]) if len(args) == 3 else None
    shift = int(modifier[1]) if modifier else 0
    if not 0 <= literal < 65536 or shift >= width or len(args) == 3 and not modifier:
        raise ValueError("invalid AArch64 move-wide immediate or shift")
    if dest == "xzr":
        return [Instruction(line, "mov", "$arm_move_discard", (0,))]
    value = literal << shift
    if op == "movk":
        keep = ((1 << width) - 1) ^ (0xffff << shift)
        return [Instruction(line, "and", "$arm_move_keep", (dest, keep)),
                Instruction(line, "or", dest, ("$arm_move_keep", value))]
    return [Instruction(line, kind, dest, (~value if op == "movn" else value,))]


def arm_extended_arithmetic(op, args, line):
    operations = {"add": "add", "sub": "sub", "and": "and", "orr": "or", "eor": "xor"}
    select_aliases = {"cinc": "csinc", "cinv": "csinv", "cneg": "csneg"}
    alias = op in select_aliases and len(args) == 3
    if alias:
        op = select_aliases[op]
        args = [args[0], args[1], args[1], args[2]]
    if len(args) == 4 and op in {"csel", "csinc", "csinv", "csneg"} and args[3] in ARM_CC:
        dest, left, right = map(arm_register, args[:3])
        suffix = "32" if args[0].startswith("w") else ""
        code = []
        if op != "csel":
            operation, operands = {
                "csinc": ("add", (right, 1)),
                "csinv": ("xor", (right, -1)),
                "csneg": ("sub", (0, right)),
            }[op]
            code.append(Instruction(line, operation + suffix, "$arm_select_operand", operands))
            right = "$arm_select_operand"
        if alias:
            left, right = right, left
        if dest == "xzr":
            dest = "$arm_select_discard"
        return [*code, Instruction(line, "select" + suffix, dest, ("flags_" + ARM_CC[args[3]], left, right))]
    if op in {"sxtb", "sxth", "sxtw"} and len(args) == 2:
        dest, source = args
        return [*arm_extension(line, arm_register(source), op),
                Instruction(line, "mov32" if dest.startswith("w") else "mov", arm_register(dest), ("arm_extended",))]
    if op == "bic" and len(args) == 3:
        dest, left, right = args
        suffix = "32" if dest.startswith("w") else ""
        return [Instruction(line, "xor" + suffix, "arm_inverted", (arm_register(right), -1)),
                Instruction(line, "and" + suffix, arm_register(dest), (arm_register(left), "arm_inverted"))]
    if len(args) != 4 or op not in operations:
        return []
    dest = arm_register(args[0])
    suffix = "32" if args[0].startswith("w") else ""
    if op in operations:
        left, right = map(arm_register, args[1:3])
        if op in {"add", "sub"} and (extended := arm_extension(line, right, args[3])):
            return [*extended, Instruction(line, operations[op] + suffix, dest, (left, "arm_extended"))]
        match = re.fullmatch(r"(lsl|lsr|asr)\s+#?([0-9]+)", args[3])
        if not match:
            return []
        operator = {"lsl": "shl", "lsr": "lshr", "asr": "ashr"}[match[1]]
        left, right = map(arm_register, args[1:3])
        return [Instruction(line, operator + suffix, "arm_shift", (right, int(match[2]))),
                Instruction(line, operations[op] + suffix, dest, (left, "arm_shift"))]
    return []


def stack_instruction(arch, op, args, index):
    if arch == "x86_64":
        if op == "andq" and len(args) == 2 and args[1] == "%rsp" and args[0].startswith("$"):
            alignment = -immediate(args[0], "$")
            if alignment in {16, 32}:
                return [Instruction(index, STACK_REALIGN, "", (alignment,)), *clobber_flags(index)]
        if len(args) == 2 and op in {"addq", "subq"} and args[1] == "%rsp":
            value = immediate(args[0], "$")
            if not -(1 << 31) <= value < (1 << 31):
                raise ValueError("stack adjustment requires a signed 32-bit immediate")
            depth = value if op == "subq" else -value
            return [Instruction(index, STACK_ADJUST, "", (depth,)), *clobber_flags(index)]
        if len(args) == 1 and op in {"push", "pushq"}:
            source = args[0]
            preparation = []
            if source.startswith("$"):
                value = immediate(source, "$")
                if not -(1 << 31) <= value < (1 << 31):
                    raise ValueError("push requires a signed 32-bit immediate")
            elif "(" in source:
                base, displacement = x86_address(source)
                value = "push_value"
                load = (frame_access(arch, index, "load64", value, displacement) if base == "sp"
                        else Instruction(index, "load64", value, (base, displacement)))
                preparation.append(load)
            else:
                value = x86_register(source)
            return [*preparation, Instruction(index, STACK_ADJUST, "", (8,)),
                    frame_access(arch, index, "store64", value, 0)]
        if len(args) == 1 and op in {"pop", "popq"}:
            restore = frame_access(arch, index, "load64", x86_register(args[0]), 0)
            if restore.op == "frame_load64":
                restore = replace(restore, propagate_undefined=True)
            return [restore, Instruction(index, STACK_ADJUST, "", (-8,))]
        if op == "movq" and args == ["%rsp", "%rbp"]:
            return [Instruction(index, FRAME_ANCHOR, "rbp", (0,))]
        if op == "movq" and args == ["%rbp", "%rsp"]:
            return [Instruction(index, STACK_RESET, "", (0,), basis="rbp")]
        if op in {"leave", "leaveq"} and not args:
            return [Instruction(index, STACK_RESET, "", (0,), basis="rbp"),
                    frame_access(arch, index, "load64", "rbp", 0),
                    Instruction(index, STACK_ADJUST, "", (-8,))]
    elif arch == "aarch64":
        if len(args) == 3 and op in {"add", "sub"} and args[:2] == ["sp", "sp"]:
            value = number(args[2].removeprefix("#"))
            return [Instruction(index, STACK_ADJUST, "", (value if op == "sub" else -value,))]
        if len(args) == 2 and op in {"str", "ldr", "stur", "ldur"} and args[0] in {"x30", "lr"}:
            base, offset = arm_address(args[1])
            if base != "sp":
                raise ValueError("AArch64 link register requires a private stack slot")
            operation = "store64" if op.startswith("st") else "load64"
            return [frame_access(arch, index, operation, LINK, offset)]
        if op == "mov" and args == ["x29", "sp"]:
            return [Instruction(index, FRAME_ANCHOR, "x29", (0,))]
        if op == "mov" and args == ["sp", "x29"]:
            return [Instruction(index, STACK_RESET, "", (0,), basis="x29")]
        if op == "add" and len(args) == 3 and args[:2] == ["x29", "sp"]:
            return [Instruction(index, FRAME_ANCHOR, "x29", (number(args[2].removeprefix("#")),))]
        if op == "add" and len(args) == 3 and args[:2] == ["sp", "x29"]:
            return [Instruction(index, STACK_RESET, "", (number(args[2].removeprefix("#")),), basis="x29")]
        return arm_stack_pair(op, args, index)
    elif arch in RISCV_ABIS:
        if op in {"mv", "addi"} and len(args) == (2 if op == "mv" else 3):
            dest, source, *offset = args
            frames = RISCV_REGS.keys() - {"zero", "x0"} if arch == "riscv32" else {"s0", "fp", "x8"}
            if dest in frames and source in {"sp", "x2"}:
                return [Instruction(index, FRAME_ANCHOR, riscv_register(dest), (number(offset[0]) if offset else 0,))]
            if dest in {"sp", "x2"} and source in frames:
                return [Instruction(index, STACK_RESET, "", (number(offset[0]) if offset else 0,), basis=riscv_register(source))]
        if len(args) == 3 and op == "addi" and all(arg in {"sp", "x2"} for arg in args[:2]):
            return [Instruction(index, STACK_ADJUST, "", (-number(args[2]),))]
        link_memory = {"sw": "store32", "lw": "load32"} if arch == "riscv32" else {"sd": "store64", "ld": "load64"}
        if len(args) == 2 and op in link_memory and args[0] in {"ra", "x1"}:
            base, offset = riscv_address(args[1])
            if base != "sp":
                raise ValueError("RISC-V link register requires a private stack slot")
            return [frame_access(arch, index, link_memory[op], LINK, offset)]
    return []


def indirect_target(arch, op, operands, index):
    if arch == "x86_64" and op in {"call", "callq", "jmp", "jmpq"}:
        if len(operands) == 1 and operands[0].startswith("*"):
            operand = operands[0][1:]
            tail = op.startswith("jmp")
            if "(" in operand:
                base, displacement = x86_address(operand)
                target = "indirect_target"
                load = (frame_access(arch, index, "load64", target, displacement) if base == "sp"
                        else Instruction(index, "load64", target, (base, displacement)))
                return target, tail, [load]
            return x86_register(operand), tail, []
    elif arch == "aarch64" and op in {"blr", "br"} and len(operands) == 1:
        register = arm_register(operands[0])
        if not operands[0].startswith("x") or register == "xzr":
            raise ValueError("AArch64 indirect calls require a 64-bit function pointer register")
        return register, op == "br", []
    elif arch in RISCV_ABIS:
        if op in {"jalr", "jr"} and len(operands) == 1:
            return riscv_register(operands[0]), op == "jr", []
        if op == "jalr" and len(operands) in {2, 3}:
            link, target, *tail = operands
            if link not in {"ra", "x1", "zero", "x0"}:
                raise ValueError("RISC-V indirect calls support only the ABI link register or zero")
            if tail:
                register, offset = riscv_register(target), number(tail[0])
            elif "(" in target:
                register, offset = base_displacement(target, riscv_register)
            else:
                register, offset = riscv_register(target), 0
            if offset:
                raise ValueError("RISC-V indirect calls require an unadjusted function pointer")
            return register, link in {"zero", "x0"}, []
    return None


def call_arguments(arch, signature, tail, index):
    sources = []
    loads = []
    start = entry_stack_offset(arch) if tail else 0
    for i, loc in enumerate(argument_layout(arch, signature)):
        if arch == "riscv32" and rv32_pair(loc):
            high = loc.upper
            if loc.upper_offset is not None:
                high = f"$rv32_arg_{i}_high"
                loads.append(frame_access(arch, index, "load32", high, start + loc.upper_offset))
            packed = f"$rv32_arg_{i}"
            loads.extend(pack_word_pair(index, loc.name, high, packed))
            sources.append(packed)
        elif loc.offset is None:
            sources.append(loc.name)
            if loc.upper:
                sources.append(loc.upper)
                sources.extend(loc.extra)
        else:
            for half in range(max(1, loc.width // 64)):
                offset = loc.offset + 8 * half
                name = f"outgoing_arg{offset // (4 if arch == 'riscv32' else 8)}"
                loads.append(frame_access(arch, index, f"load{min(loc.width, 64)}", name, start + offset))
                sources.append(name)
    return tuple(sources), loads


def native_call(arch, op, operands, index, signatures, caller, indirect):
    _, result, _, volatile = NATIVE_ABI[arch]
    pointer = indirect_target(arch, op, operands, index)
    preparation = []
    if pointer is not None:
        if index not in indirect:
            raise ValueError(f"indirect call requires --indirect {index}=COUNT")
        register, tail, preparation = pointer
        if register == NATIVE_ABI[arch][2]:
            raise ValueError("indirect calls require a function pointer register")
        contract = indirect.pop(index)
        inputs, loads = call_arguments(arch, contract, tail, index)
        inputs = (register, *inputs)
        preparation.extend(loads)
        if tail:
            return [*preparation, Instruction(index, "tailcall_indirect", "", inputs, signature=contract)]
        result = result_register(arch, contract, result)
        invoke = Instruction(index, "call_indirect", result, inputs, signature=contract, nanbox=arch in RISCV_ABIS)
    else:
        call = (arch == "x86_64" and op in {"call", "callq"} or
                arch == "aarch64" and op == "bl" or
                arch in RISCV_ABIS and op in {"call", "jal"})
        jump = (arch == "x86_64" and op in {"jmp", "jmpq"} or
                arch == "aarch64" and op == "b" or
                arch in RISCV_ABIS and op == "j")
        if arch in RISCV_ABIS and op == "jal" and len(operands) == 2 and operands[0] in {"ra", "x1"}:
            operands = operands[1:]
        callee = re.sub(r"@(?:PLT|plt)$", "", operands[0]) if len(operands) == 1 else None
        tail = (arch in RISCV_ABIS and op == "tail" or
                jump and callee in signatures and callee != caller)
        if not call and not tail:
            return []
        if callee not in signatures:
            raise ValueError("direct call requires a named function with an input signature")
        contract = signatures[callee]
        inputs, preparation = call_arguments(arch, contract, tail, index)
        if tail:
            return [*preparation, Instruction(index, "tailcall", "", inputs, callee, signature=contract)]
        result = result_register(arch, contract, result)
        invoke = Instruction(index, "call", result, inputs, callee, signature=contract, nanbox=arch in RISCV_ABIS)
    updates = []
    if arch == "riscv32" and contract.result == "u64":
        invoke = replace(invoke, upper="reg11")
    if contract.result in VECTOR_TYPES:
        _, upper, *extra = vector_register_halves(arch, 0, register_words(contract.result))
        invoke = replace(invoke, upper=upper, extra_outputs=tuple(extra))
    if arch == "x86_64":
        volatile = (*volatile, *X86_FP_VOLATILE)
        if contract.result in {"f32", "f64"} or invoke.upper:
            updates.extend(x86_aliases(index, result, "f64" if invoke.upper else contract.result))
    elif arch == "aarch64":
        volatile = (*volatile, *ARM_FP_VOLATILE)
    else:
        volatile = (*volatile, *RV_FP_VOLATILE, *RV_VECTOR_VOLATILE)
    return [*preparation, invoke, *(Instruction(index, "undef", name) for name in volatile
                                     if name not in invoke.outputs), *updates, *clobber_flags(index)]


def x86_vex_upper(line, instructions):
    writes = {register for inst in instructions for register in inst.outputs}
    for i in range(16):
        low, high, *upper = vector_register_halves("x86_64", i, 4)
        if writes.intersection({low, high, f"xmm{i}_f32"}) and writes.isdisjoint(upper):
            yield from (Instruction(line, "mov", reg, (0,)) for reg in upper)


def conditional_tail(arch, op, operands, line, signatures, caller):
    if len(operands) != 1:
        return []
    callee = re.sub(r"@(?:PLT|plt)$", "", operands[0])
    if callee not in signatures or callee == caller:
        return []
    condition = None
    if arch == "x86_64" and op.startswith("j"):
        condition = X86_CC.get(op[1:])
    elif arch == "aarch64" and op.startswith("b."):
        condition = ARM_CC.get(op[2:])
    if not condition:
        return []
    contract = signatures[callee]
    inputs, loads = call_arguments(arch, contract, True, line)
    tail = f"$tail.{line}"
    following = f"$continue.{line}"
    prep, condition = x86_condition(line, condition) if arch == "x86_64" else ([], "flags_" + condition)
    return [*prep, Instruction(line, "br", tail, (condition,)),
            Instruction(line, "jmp", following),
            Instruction(line, "label", tail), *loads,
            Instruction(line, "tailcall", "", inputs, callee, signature=contract),
            Instruction(line, "label", following)]


def native(source, arch, argc, signatures, externals, indirect, dispatches, loong_logical=None, s390_tls_labels=None, mips_o32_float=None, mips_o32_pic=False):
    lift = {"x86_64": x86_instruction, "aarch64": arm_instruction, "riscv64": riscv_instruction}.get(arch)
    if arch == "riscv32":
        lift = lambda op, args: rv32_integer(op, args, riscv_register, riscv_address, number, RV_LOADS, RV_STORES)
    if arch not in {S390, LOONG, I386, *MIPS_TARGETS}:
        _, integer_result, zero, _ = NATIVE_ABI[arch]
    i386_got, i386_pic_parts = i386_pic_setup(source) if arch == I386 else ({}, set())
    loong_calls = long_calls(source) if arch == LOONG else {}
    mips_delayed, mips_gp_restores = (mips_delay_slots(source, split_instruction, mips_o32_pic)
                                    if arch in MIPS_TARGETS else ({}, {}))
    mips_atomics = mips_atomic_loops(source, split_instruction, mips_delayed) if arch in MIPS_TARGETS else {}
    rv_width = 32 if arch == "riscv32" else 64
    rv_atomics = rv_reservations(source, split_instruction, riscv_register, RISCV_REGS, rv_width) if arch in RISCV_ABIS else {}
    mips_pairs = mips_paired_loads(source, split_instruction, mips_delayed, arch) if arch in MIPS_TARGETS else set()
    mips_slots = {slot[0] for slot in mips_delayed.values()}
    mips_addresses, mips_address_parts = mips_prefixes(source, split_instruction, mips_delayed, arch) if arch in MIPS_TARGETS else ({}, set())
    mips_hint_targets, mips_hint_lines = mips_jalr_hints(source, split_instruction) if arch in MIPS_TARGETS else ({}, set())
    mips_pic, mips_gp_offset = False, None
    nan2008 = arch in MIPS_TARGETS and bool(re.search(r"(?m)^\.nan[ \t]+2008$", source))
    signatures = signatures.copy()
    indirect = indirect.copy()
    if signatures.keys() & externals.keys():
        raise ValueError("a native function cannot have both --signature and --extern")
    default = Signature.integers(argc) if argc is not None else None
    if default is not None and arch in {I386, "riscv32", SPARC32, "powerpc"} | MIPS_O32:
        default = Signature(("u32",) * argc, "u32", mips_o32_float=mips_o32_float)
    if any(len(contract.parameters) > 65535 for contract in
           (*signatures.values(), *externals.values(), *indirect.values())):
        raise ValueError("native argument count must fit in 16 bits")

    functions = {}
    name = end_label = None
    instructions = None
    after_size = after_note = False
    labels = []
    rvv_width = None
    metadata = BEFORE + (rf"\.extern\s+{IDENT}",) + {
        "x86_64": X86_METADATA, I386: X86_METADATA + (rf"\.(?:local|weak|hidden)\s+{SYMBOL_NAME}",
                                                     r"\.p2align\s+\d+\s*,\s*,\s*\d+"),
        "aarch64": (r"\.align\s+\d+", r"\.p2align\s+\d+\s*,\s*,\s*\d+", r"\.arch\s+[A-Za-z0-9+_.-]+",
                    rf"\.type\s+\.L{IDENT}\$local\s*,\s*[@%]function"),
        **dict.fromkeys(RISCV_ABIS, RISCV_ATTRIBUTES + (r"\.option\s+(?:push|pop|pic|nopic|relax|norelax|rvc|norvc)",)),
        "riscv32": RISCV_ATTRIBUTES + (r"\.option\s+(?:push|pop|pic|nopic|relax|norelax|rvc|norvc)",
                                     rf"\.(?:local|weak|hidden)\s+{SYMBOL_NAME}"),
        S390: (r"\.prefalign\s+[0-9]+\s*,\s*\.Lfunc_end[0-9]+\s*,\s*nop",),
        LOONG: (r"\.prefalign\s+[0-9]+\s*,\s*\.Lfunc_end[0-9]+\s*,\s*nop",
                r"\.p2align\s+\d+\s*,\s*,\s*\d+"),
        **dict.fromkeys(MIPS_TARGETS, MIPS_METADATA),
    }.get(arch, ())
    for index, raw in enumerate(source.splitlines(), 1):
        line = raw.strip()
        if not line or index in i386_pic_parts or index in mips_slots or index in mips_address_parts or index in mips_hint_lines:
            continue
        try:
            if arch in MIPS_TARGETS:
                if line == ".abicalls" or re.fullmatch(r"\.option\s+pic2", line):
                    mips_pic = True
                elif re.fullmatch(r"\.option\s+pic0", line):
                    mips_pic = False
            if any(re.fullmatch(pattern, line) for pattern in TRAILER):
                continue
            if arch == "aarch64" and (line == ".aeabi_subsection aeabi_feature_and_bits, optional, ULEB128" or
                                      re.fullmatch(r"\.aeabi_attribute\s+Tag_Feature_(?:BTI|PAC|GCS),\s*0", line)):
                continue
            if arch == S390 and re.fullmatch(r"\.gnu_attribute\s+8\s*,\s*[012]", line):
                continue
            if arch in MIPS_TARGETS and after_note and line == ".text":
                continue
            if after_note:
                raise ValueError("unexpected text after assembly metadata")
            if re.fullmatch(AFTER, line) and name:
                after_note = True
                continue
            if any(re.fullmatch(pattern, line) for pattern in metadata + UNWIND):
                if line.startswith((".align", ".p2align", ".prefalign", ".text")):
                    labels.clear()
                continue
            label = re.fullmatch(rf"({LABEL}):", line)
            if label:
                symbol = label[1]
                if name is None and argc is not None and re.fullmatch(IDENT, symbol):
                    signatures[symbol] = default
                if symbol in externals:
                    raise ValueError(f"external function {symbol} also has a definition")
                if symbol in signatures:
                    if symbol in functions:
                        raise ValueError(f"duplicate function {symbol}")
                    name, end_label, after_size = symbol, None, False
                    labels = [symbol]
                    rvv_width = None
                    instructions = []
                    contract = signatures[symbol]
                    locations = tuple(argument_layout(arch, contract))
                    if arch == S390:
                        instructions.extend(s390_entry_registers(index, locations))
                    elif arch == LOONG:
                        instructions.extend(loong_entry_registers(index, locations))
                    elif arch in MIPS_TARGETS:
                        mips_gp_offset = None
                        instructions.extend(mips_entry_registers(index, symbol, locations, mips_pic, arch, contract.mips_o32_float))
                    arguments = tuple(loc.name for loc in locations)
                    functions[symbol] = Function(symbol, arguments, instructions, arch, contract)
                    continue
                if name and not after_size:
                    mips_end = arch in MIPS_O32 and re.fullmatch(r"\.L(?:asmx_o32_+)?(?:tmp|func_end)[0-9]+", symbol)
                    x86_end = arch in {"x86_64", I386} and re.fullmatch(r"\.Ltmp[0-9]+", symbol)
                    if mips_end or x86_end or re.fullmatch(r"\.Lfunc_end[0-9]+", symbol):
                        end_label = symbol
                    instructions.append(Instruction(index, "label", symbol))
                    labels.append(symbol)
                    continue
                raise ValueError(f"no input signature for function {symbol}")
            if not name:
                raise ValueError("expected a function label or supported metadata")
            end = rf"(?:{re.escape(end_label)}|\.)" if end_label else r"\."
            if re.fullmatch(rf"\.size\s+{name}\s*,\s*{end}\s*-\s*{name}", line):
                after_size = True
                continue
            if arch == "aarch64" and after_size and re.fullmatch(rf"\.size\s+\.L{name}\$local\s*,\s*{end}\s*-\s*{name}", line):
                continue
            if after_size:
                raise ValueError("unexpected text after function end")
            if index in dispatches:
                dispatch = dispatches[index]
                if arch == I386:
                    instructions.extend(i386_switch_instruction(index, dispatch, signatures | externals, name, indirect))
                    labels.clear()
                    continue
                elif arch in MIPS_TARGETS:
                    instructions.extend(mips_switch_instruction(index, dispatch, arch, name, nan2008,
                                                                  signatures[name].mips_o32_float))
                    labels.clear()
                    continue
                if dispatch.guard_slot:
                    basis, offset = dispatch.guard_slot
                    instructions.append(Instruction(index, S390_SWITCH_SLOT, "", (offset,), basis=basis))
                selector = dispatch.index
                if selector in dispatch.clobbers or selector == dispatch.scaled:
                    instructions.append(Instruction(index, "mov", "switch_index", (selector,)))
                    selector = "switch_index"
                if dispatch.scaled:
                    clobbers = (LINK,) if arch == S390 and dispatch.scaled == "r14" else ()
                    instructions.append(Instruction(index, "shl", dispatch.scaled, (selector, dispatch.shift), clobbers=clobbers))
                for register in dict.fromkeys(dispatch.clobbers):
                    clobbers = (LINK,) if arch == S390 and register == "r14" else ()
                    instructions.append(Instruction(index, "undef", register, clobbers=clobbers))
                if arch == "x86_64" and dispatch.clobbers:
                    instructions.extend(clobber_flags(index))
                instructions.append(Instruction(index, "switch", "", (selector,), cases=tuple(enumerate(dispatch.labels))))
                labels.clear()
                continue

            op, operands = split_instruction(line)
            if arch in {"x86_64", I386} and op == "ud2" and not operands:
                instructions.append(Instruction(index, "trap", ""))
                labels.clear()
                continue
            if arch == I386:
                instructions.extend(i386_instruction(index, op, operands, signatures | externals, name, indirect,
                                                     got_base=i386_got.get(index)))
                continue
            if arch == S390:
                instructions.extend(s390_instruction(index, op, operands, signatures | externals, name, indirect,
                                                     s390_tls_labels or {}))
                continue
            if arch == LOONG:
                contracts = signatures | externals | (loong_logical or {})
                instructions.extend(loong_instruction(index, op, operands, contracts, name, indirect,
                                                      loong_calls))
                continue
            if arch in MIPS_TARGETS:
                if index in mips_addresses:
                    instructions.extend(mips_addresses[index])
                elif op in {".cpsetup", ".cpreturn"}:
                    expanded, mips_gp_offset = mips_cp_directive(index, op, operands, mips_pic, mips_gp_offset)
                    instructions.extend(expanded)
                else:
                    instructions.extend(mips_instruction(index, op, operands, signatures | externals, name, indirect,
                                                         mips_delayed, arch, mips_hint_targets.get(index), nan2008,
                                                         paired=index in mips_pairs, atomic=mips_atomics.get(index),
                                                         gp_restore=mips_gp_restores.get(index), pic=mips_o32_pic))
                continue
            is_return = op in ({"ret", "retq"} if arch == "x86_64" else {"ret"}) and not operands
            is_return |= arch == "riscv32" and op == "jr" and operands in (["ra"], ["x1"])
            if is_return:
                signature = signatures[name]
                result = result_register(arch, signature, integer_result)
                outputs = (vector_register_halves(arch, 0, register_words(signature.result)) if signature.result in VECTOR_TYPES
                           else (result,) if result else ())
                if arch == "riscv32" and signature.result == "u64":
                    instructions.extend(pack_word_pair(index, "reg10", "reg11", "$rv32_return"))
                    outputs = ("$rv32_return",)
                instructions.append(Instruction(index, "ret", "", outputs))
                labels.clear()
                continue
            if arch == "x86_64":
                if op in {"vzeroupper", "vzeroall"} and not operands:
                    registers = X86_YMM_UPPER if op == "vzeroupper" else X86_FP_VOLATILE
                    instructions.extend(Instruction(index, "mov", register, (0,)) for register in registers)
                    labels.clear()
                    continue
                relocated = (x64_atomic(index, op, operands, x86_computed_address, x86_read_slice, x86_write_slice,
                                       immediate, split_instruction)
                             or x64_tls_link(op, operands, index, x86_register, number, (*NATIVE_ABI[arch][3], *X86_FP_VOLATILE))
                             or x64_tls_memory(op, operands, index, x86_register, number, x86_scalar_or_packed_access)
                             or x86_scalar_flags(op, operands, index)
                             or x86_bits(op, operands, index)
                             or x86_muldiv(op, operands, index)
                             or masked_x86(op, operands, index, x86_vector_address, x86_address)
                             or x86_indexed_access(op, operands, index)
                             or packed_x86(op, operands, index, x86_address, frame_access, immediate, x86_register, x86_reg32)
                             or x86_float(op, operands, index, x86_address, frame_access, x86_register, x86_reg32)
                             or x86_relocation(op, operands, index, x86_register, x86_reg32, immediate)
                             or x86_memory_arithmetic(op, operands, index)
                             or x86_lea(op, operands, index))
            elif arch == "riscv32":
                if op == "nop" and not operands:
                    continue
                relocated = (rv_atomic_instruction(index, op, operands, riscv_register, rv_width, rv_atomics.get(index))
                             or rv_tls_instruction(op, operands, index, riscv_register, labels,
                                                   (*NATIVE_ABI[arch][3], *RV_FP_VOLATILE), (), 32)
                             or rv_relocation(op, operands, index, riscv_register, labels, 32)
                             or rv_float(op, operands, index, riscv_address, frame_access, riscv_register, arch))
            elif arch == "aarch64":
                if op == "nop" and not operands:
                    continue
                relocated = (a64_tls_instruction(op, operands, index, arm_register, number,
                                                (*NATIVE_ABI[arch][3], *ARM_FP_VOLATILE))
                             or a64_atomic_instruction(index, op, operands, arm_register, arm_address)
                             or arm_indexed_access(op, operands, index)
                             or packed_arm(op, operands, index, arm_address, frame_access, arm_register, immediate)
                             or scalar_arm(index, op, operands)
                             or arm_relocation(op, operands, index, arm_register)
                             or arm_muldiv(op, operands, index)
                             or arm_move_wide(op, operands, index)
                             or arm_extended_arithmetic(op, operands, index))
            else:
                if op == "nop" and not operands:
                    continue
                if op == "vsetivli":
                    rvv_width, configuration = setup_rvv(operands, index, riscv_register, number)
                    instructions.extend(configuration)
                    labels.clear()
                    continue
                relocated = (rv_atomic_instruction(index, op, operands, riscv_register, rv_width, rv_atomics.get(index))
                             or rv_tls_instruction(op, operands, index, riscv_register, labels,
                                                (*NATIVE_ABI[arch][3], *RV_FP_VOLATILE, *RV_VECTOR_VOLATILE),
                                                RV_VECTOR_VOLATILE)
                             or packed_rv(op, operands, index, rvv_width, riscv_address,
                                       frame_access, riscv_register, number)
                             or rv_float(op, operands, index, riscv_address, frame_access, riscv_register)
                             or rv_relocation(op, operands, index, riscv_register, labels))
            labels.clear()
            lifted = (relocated or native_call(arch, op, operands, index, signatures | externals, name, indirect)
                      or stack_instruction(arch, op, operands, index)
                      or conditional_tail(arch, op, operands, index, signatures | externals, name)
                      or branch(arch, op, operands, index)
                      or compare_flags(arch, op, operands, index))
            if not lifted:
                operation, dest, values = lift(op, operands)
                if dest == zero:
                    if operation in LOADS:
                        raise ValueError("load into the zero register is unsupported")
                    continue
                if operation in LOADS | STORES and values[0] == "sp":
                    register = dest if operation in LOADS else values[2]
                    lifted = [frame_access(arch, index, operation, register, values[1])]
                else:
                    lifted = [Instruction(index, operation, dest, values)]
                if arch == "x86_64" and not op.startswith("mov"):
                    lifted.extend(clobber_flags(index))
            for inst in lifted:
                if arch == "riscv32" and inst.destination == zero and inst.op != "label":
                    if inst.op in LOADS:
                        raise ValueError("load into the zero register is unsupported")
                    continue
                values = tuple(0 if value == zero else value for value in inst.operands)
                instructions.append(replace(inst, operands=values))
                if arch == "riscv32" and inst.op in {"load8s", "load16s", "frame_load8s", "frame_load16s",
                                                     "data_load8s", "data_load16s"}:
                    instructions.append(Instruction(index, "mov32", inst.destination, (inst.destination,)))
            if arch == "x86_64" and op.startswith("v"):
                instructions.extend(x86_vex_upper(index, lifted))
        except ValueError as error:
            raise ValueError(f"line {index}: {error}") from error
    if not functions:
        raise ValueError("missing function label")
    missing = signatures.keys() - functions.keys()
    if missing:
        raise ValueError(f"signatures without function definitions: {', '.join(sorted(missing))}")
    if indirect:
        locations = ", ".join(map(str, sorted(indirect)))
        raise ValueError(f"--indirect does not match an indirect call at line(s) {locations}")
    return list(functions.values()) if arch == I386 else [bind_frame_pointer(function) for function in functions.values()]


def bind_frame_pointer(function):
    arch = function.native_abi
    if arch in MIPS_TARGETS:
        function = mips_bind_partial_frame(function)
    if arch in {"riscv32", S390}:
        return function
    register = FRAME_POINTER[arch]
    if not any(inst.op == FRAME_ANCHOR for inst in function.instructions):
        return function
    instructions = []
    for inst in function.instructions:
        if inst.op in LOADS | STORES and inst.operands[0] == register:
            value = inst.destination if inst.op in LOADS else inst.operands[2]
            framed = frame_access(arch, inst.line, inst.op, value, inst.operands[1], basis=register)
            inst = replace(framed, alignment=inst.alignment)
        elif (arch == "x86_64" and inst.vector and inst.vector.op in {"mask_load", "mask_store"}
              and inst.operands[0] == register):
            inst = vector_frame_access(inst, register)
        instructions.append(inst)
    return replace(function, instructions=instructions)


def signature_option(value, pattern):
    left, separator, right = value.partition("=")
    if not separator or not re.fullmatch(pattern, left):
        raise argparse.ArgumentTypeError("expected NAME=COUNT or NAME=RESULT(TYPE,...)")
    try:
        return left, parse_signature(right)
    except ValueError as error:
        raise argparse.ArgumentTypeError(str(error)) from error


def indirect_signature(value):
    line, contract = signature_option(value, r"[1-9][0-9]*")
    return int(line), contract


def native_signature(value):
    return signature_option(value, IDENT)


def clang(tool, target, flags, source):
    mode = ["-mthumb"] if target.startswith("thumb") else []
    command = [tool, "--no-default-config", f"--target={target}", *mode, *flags, "-o", "-", "-"]
    process = subprocess.run(command, input=source.encode(), capture_output=True)
    if process.returncode:
        raise ValueError(process.stderr.decode(errors="replace").strip() or "Clang failed")
    if process.stderr:
        sys.stderr.buffer.write(process.stderr)
    return process.stdout


def assemble_elf_with_gas(source, march, arch):
    tool = f"{arch}-linux-gnu-as"
    assembler = shutil.which(tool)
    if not assembler:
        raise ValueError(f"these {arch} TLS relocations require {tool}")
    with TemporaryDirectory(prefix=f"asmx-{arch}-elf-") as directory:
        path = Path(directory) / "input.o"
        cpu = [f"-march={march}"] if march else []
        assembly = subprocess.run([assembler, "--fatal-warnings", "-L", *cpu, "-o", path, "-"],
                                  input=source.encode(), capture_output=True)
        if assembly.returncode:
            raise ValueError(assembly.stderr.decode(errors="replace").strip() or f"{arch} assembly failed")
        return path.read_bytes()


def verify_pointer_target(tool, target, source):
    macros = clang(tool, target, ["-dM", "-E", "-x", "c"], "").decode()
    order = "BIG" if source in {"powerpc", "powerpc64", "mips", "mips64", S390, SPARC, SPARC32} else "LITTLE"
    width = 4 if source in {I386, "riscv32", SPARC32, "powerpc"} | MIPS_O32 or source in ARMV7_TARGETS else 8
    if (not re.search(rf"(?m)^#define __SIZEOF_POINTER__ {width}$", macros)
            or not re.search(rf"(?m)^#define __BYTE_ORDER__ __ORDER_{order}_ENDIAN__$", macros)):
        raise ValueError(f"source data pointer relocations require a {width * 8}-bit {order.lower()}-endian target")


def runtime_linker(tool, feature):
    compiler = shutil.which(tool)
    sibling = Path(compiler).with_name("llvm-link") if compiler else None
    linker = str(sibling) if sibling and sibling.is_file() else shutil.which("llvm-link")
    if not linker:
        raise ValueError(f"{feature} requires llvm-link alongside Clang")
    return linker


def link_runtime(ir, runtime, linker):
    with TemporaryDirectory(prefix="asmx-runtime-") as directory:
        module = Path(directory) / "runtime.ll"
        module.write_bytes(runtime)
        linked = subprocess.run([linker, "-S", "--internalize", "-", str(module), "-o", "-"],
                                input=ir.encode(), capture_output=True)
        if linked.returncode:
            raise ValueError(linked.stderr.decode(errors="replace").strip())
    return linked.stdout.decode()


def link_x87(ir, tool, target, march, pic):
    if not target:
        raise ValueError("i386 x87 requires --target to build its extended-precision runtime")
    linker = runtime_linker(tool, "i386 x87 translation")
    source = Path(__file__).resolve().parent / "runtime" / "x87.c"
    cpu_flag = "-mcpu" if target.startswith(("powerpc64", "ppc64")) else "-march"
    flags = [f"{cpu_flag}={march}"] if march else []
    if pic and not any(os in target.split("-") for os in ("windows", "win32", "mingw32")):
        flags.append("-fPIC")
    runtime = clang(tool, target,
                    ["-x", "c", "-S", "-emit-llvm", "-O2", "-ffreestanding", "-fno-stack-protector",
                     "-fno-ident", "-iquote", str(source.parent), *flags], source.read_text())
    return link_runtime(ir, runtime, linker)


def link_os_sdk(ir, tool, target, sysroot, operations, names):
    linker = runtime_linker(tool, "this portable OS instruction")
    source = Path(__file__).resolve().parent / "runtime" / "os_sdk.c"
    headers = [f"--sysroot={sysroot}"] if sysroot else []
    backend = [f"-DASMX_{operation.upper()}=1" for operation in sorted(operations)]
    abi = []
    architecture = target.split("-", 1)[0]
    if architecture in POWER_TARGETS:
        abi.append("-mabi=elfv2")
    if architecture in MIPS_TARGETS:
        abi.append("-mabi=64")
    try:
        runtime = clang(tool, target, [
            "-x", "c", "-std=c11", "-S", "-emit-llvm", "-O2", "-ffreestanding",
            "-fno-stack-protector", "-fno-ident", "-iquote", str(source.parent),
            *headers, *abi, *backend,
        ], source.read_text())
    except ValueError as error:
        raise ValueError(f"could not compile the OS runtime for {target}\n{error}") from error
    imported = set(re.findall(r"(?m)^declare [^\n]*?@([\w.$]+)\(", runtime.decode()))
    imported.update(re.findall(r"(?m)^@([\w.$]+) = [^\n]*?\bexternal\b", runtime.decode()))
    if conflicts := names & imported:
        raise ValueError(f"symbol {min(conflicts)} conflicts with an OS SDK import on {target}")
    return link_runtime(ir, runtime, linker)


def portable_ir(module, target, tool, os_runtime, vector_abi, os_sysroot):
    functions, externals, data = module
    ir = llvm_module(functions, externals, data.values(), data.keys(), vector_abi=vector_abi)
    operations = {}
    for function in functions:
        for instruction in function.instructions:
            if instruction.op in OS_PARAMETERS:
                operations.setdefault(instruction.op, instruction.line)
    if not operations:
        return ir

    names = externals.keys() | data.keys() | {function.name for function in functions}
    if conflicts := names & {os_symbol(operation) for operation in operations}:
        raise ValueError(f"function {min(conflicts)} conflicts with the portable OS ABI")
    if target is None or os_runtime == "external":
        runtime = ir_declarations(operations)
    else:
        macros = clang(tool, target, ["-dM", "-E", "-x", "c"], "").decode()
        runtime = bind_os(operations, names, target, macros)
    ir += "\n" + runtime + "\n"
    if target and os_runtime == "system" and (sdk_operations := operations.keys() & SDK_OPERATIONS):
        ir = link_os_sdk(ir, tool, target, os_sysroot, sdk_operations, names)
    return ir


def require_s390_vector_cpu(tool, triple, march):
    macros = clang(tool, triple, [f"-march={march}", "-dM", "-E", "-x", "c"], "").decode()
    architecture = re.search(r"(?m)^#define __ARCH__ ([0-9]+)$", macros)
    if not architecture or int(architecture[1]) < 11:
        raise ValueError("s390x vector signatures require a z13 or newer CPU")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("--from", dest="source", choices=("portable", *TARGETS), default="portable")
    signature = parser.add_mutually_exclusive_group()
    signature.add_argument("--args", type=int, help="number of integer ABI arguments for a single native function")
    signature.add_argument("--signature", action="append", type=native_signature, metavar="NAME=SIGNATURE",
                           help="repeat for each native definition; signature is COUNT or RESULT(TYPE,...)")
    parser.add_argument("--arm-aapcs", action="store_true",
                        help="use AAPCS32 integer widths for ARM/Thumb signatures")
    parser.add_argument("--arm-memory", action="store_true",
                        help="append a backing-memory base argument to ARMv7 functions; ARM addresses are byte offsets")
    parser.add_argument("--extern", action="append", type=native_signature, metavar="NAME=SIGNATURE",
                        help="declare a native call to a function supplied by the linker")
    parser.add_argument("--extern-data", action="append", metavar="NAME",
                        help="declare a data symbol supplied by the target linker")
    parser.add_argument("--indirect", action="append", type=indirect_signature, metavar="LINE=SIGNATURE",
                        help="declare the signature of an indirect call or tail call")
    parser.add_argument("--target", help="target alias or target triple understood by Clang")
    parser.add_argument("--march", help="target ISA and extensions passed to Clang")
    parser.add_argument("--source-march", help="source ISA and extensions for native assembly validation")
    parser.add_argument("--x86-syntax", choices=("att", "intel"), default="att",
                        help="initial GNU x86 source syntax; explicit directives may switch dialects")
    parser.add_argument("--x86-output-syntax", choices=("att", "intel"),
                        help="assembly syntax for an x86 output target")
    parser.add_argument("--emit", choices=("asm", "obj", "ir"), default="asm")
    parser.add_argument("--os-runtime", choices=("system", "external"), default="system",
                        help="bind OS instructions to the system ABI or to caller-supplied asmx_os_* symbols")
    parser.add_argument("--os-sysroot", type=Path,
                        help="target SDK sysroot for process and filesystem instructions")
    parser.add_argument("--clang", default="clang", help="Clang executable")
    parser.add_argument("-o", type=Path, help="output file (default: stdout)")
    options = parser.parse_args()
    has_signature = options.args is not None or options.signature is not None
    if (options.source != "portable") != has_signature:
        parser.error("use --args or --signature for native input")
    signatures = dict(options.signature or [])
    if options.signature and len(signatures) != len(options.signature):
        parser.error("duplicate --signature")
    externals = dict(options.extern or [])
    external_data = set(options.extern_data or [])
    indirect = dict(options.indirect or [])
    if any(not re.fullmatch(IDENT, name) for name in external_data):
        parser.error("--extern-data requires an identifier")
    if len(external_data) != len(options.extern_data or []) or external_data & externals.keys():
        parser.error("duplicate --extern-data or conflicting --extern")
    if len(externals) != len(options.extern or []) or len(indirect) != len(options.indirect or []):
        parser.error("duplicate --extern or --indirect")
    if indirect and options.source not in TRIPLES.keys() | ARMV7_TARGETS.keys() | POWER_TARGETS.keys() | MIPS_TARGETS.keys() | {S390, LOONG, I386, SPARC, SPARC32}:
        parser.error("--indirect requires a source with native callback support")
    data_sources = TRIPLES.keys() | ARMV7_TARGETS.keys() | POWER_TARGETS.keys() | MIPS_TARGETS.keys()
    if external_data and options.source not in data_sources | {S390, LOONG, I386, SPARC, SPARC32}:
        parser.error("--extern-data requires a source with symbolic data support")
    vector_signatures = any(contract.has_vectors for contract in
                            (*signatures.values(), *externals.values(), *indirect.values()))
    native_wide = any(contract.has_wide_vectors for contract in
                      (*signatures.values(), *externals.values(), *indirect.values()))
    if native_wide and options.source not in {"x86_64", LOONG}:
        parser.error("native 256-bit vector signatures require x86_64 or loongarch64 input")
    if vector_signatures and options.source not in NATIVE_VECTOR_ABIS | ARMV7_TARGETS.keys():
        parser.error("native vector signatures require i386, x86_64, Arm, s390x, loongarch64 or MIPS64 input")
    if externals and options.source == "portable":
        parser.error("--extern requires native input")
    if options.arm_aapcs and options.source not in ARMV7_TARGETS:
        parser.error("--arm-aapcs requires ARMv7 or Thumb input")
    if options.arm_memory and options.source not in ARMV7_TARGETS:
        parser.error("--arm-memory requires ARMv7 input")
    configurable_sources = TRIPLES.keys() | ARMV7_TARGETS.keys() | MIPS_TARGETS.keys() | POWER_TARGETS.keys()
    if options.source_march and options.source not in configurable_sources | {S390, LOONG, I386, SPARC, SPARC32}:
        parser.error("--source-march requires an input with configurable ISA validation")
    if options.march and not options.target:
        parser.error("--march requires --target")
    if options.emit != "ir" and not options.target:
        parser.error("--target is required for assembly and object output")
    if options.o and options.o.resolve() == options.input.resolve():
        parser.error("input and output refer to the same path")
    if options.source in {I386, "riscv32", SPARC32, "powerpc"} | MIPS_O32:
        for contracts in (signatures, externals, indirect):
            for name, contract in contracts.items():
                if contract.shorthand:
                    contracts[name] = Signature(("u32",) * len(contract.parameters), "u32")
    elif options.source not in {"riscv64", "aarch64", "x86_64", LOONG, S390, SPARC, SPARC32} | POWER_TARGETS.keys() | ARMV7_TARGETS.keys() and any(
             "u32" in (*contract.parameters, contract.result)
             for contract in (*signatures.values(), *externals.values(), *indirect.values())):
        parser.error("u32 native signatures currently require x86, Arm, RISC-V, LoongArch64, s390x, SPARC or PowerPC64 input")
    if options.source not in {"portable", "aarch64", "x86_64", LOONG, S390, SPARC, SPARC32} | RISCV_ABIS | POWER_TARGETS.keys() | ARMV7_TARGETS.keys() | MIPS_O32 and any(
            "ptr" in (*contract.parameters, contract.result)
            for contract in (*signatures.values(), *externals.values(), *indirect.values())):
        parser.error("ptr native signatures currently require x86-64, Arm, RISC-V, MIPS O32, LoongArch64, s390x, SPARC or PowerPC64 input")
    if options.x86_syntax == "intel" and options.source not in {"x86_64", I386}:
        parser.error("--x86-syntax intel requires x86-64 or i386 input")
    normalized_x86 = None
    try:
        source = options.input.read_text()
        if options.source in {"x86_64", I386} and x86_needs_normalization(source, options.x86_syntax):
            normalized_x86 = normalize_x86_syntax(
                source, options.clang, TARGETS[options.source], options.x86_syntax, indirect)
            source, indirect = normalized_x86.source, normalized_x86.indirect
        source_pic = False
        source_large_got = False
        source_atomics = False
        mips_o32_target_flags = {"soft": ("-msoft-float",), "fp64": ("-mfp64",), "fp64a": ("-mfp64", "-mno-odd-spreg")}
        root, _, mode = (options.target or "").rpartition("-")
        mips_target_flags = mips_o32_target_flags.get(mode, ()) if root in MIPS_O32 else ()
        target = MIPS_TARGETS[root] if mips_target_flags else TARGETS.get(options.target, options.target)
        if options.x86_output_syntax and (not target or options.emit != "asm"
                or not re.match(r"(?:x86_64|amd64|i[3-6]86|x86)(?:-|$)", target)):
            raise ValueError("--x86-output-syntax requires x86 assembly output")
        module = portable(source) if options.source == "portable" else None
        wide_signatures = native_wide
        contracts = (*signatures.values(), *externals.values(), *indirect.values())
        if module:
            functions, external_contracts, _ = module
            contracts = tuple(function.signature for function in functions) + tuple(external_contracts.values())
            vector_signatures = any(contract.has_vectors for contract in contracts)
            wide_signatures = any(contract.has_wide_vectors for contract in contracts)
        vector_abi = None
        march = options.march or ("v8" if target and target.split("-", 1)[0] == SPARC32 else None)
        soft_float = options.source in ARM_SOFTFP.keys() | ARM_SOFT.keys()
        word_abi_sources = {"aarch64", "x86_64", LOONG, S390, SPARC, SPARC32} | POWER_TARGETS.keys() | ARMV7_TARGETS.keys()
        if target and (target.split("-", 1)[0] in {I386, "armv7", "thumbv7", "riscv32", SPARC, SPARC32, "powerpc"} | MIPS_O32
                       or options.source in {I386} | RISCV_ABIS | MIPS_O32 or options.arm_aapcs or soft_float
                       or (module or options.source in word_abi_sources) and
                       any("u32" in (*contract.parameters, contract.result) for contract in contracts)):
            vector_abi = target.split("-", 1)[0]
        if vector_signatures and soft_float:
            raise ValueError("ARM32 native vector signatures require the hard-float source ABI")
        if vector_signatures and target:
            hosts = "x86_64|aarch64|riscv64|s390x|powerpc64le|powerpc64|loongarch64|mips64el|mips64"
            if options.source in ARMV7_TARGETS.keys() | {I386}:
                hosts += "|i386|armv7|thumbv7"
            match = re.fullmatch(rf"({hosts})(?:-[^-]+)?-linux-.+", target)
            if not match:
                raise ValueError("vector signatures require a supported Linux target ABI")
            vector_abi = match[1]
            if vector_abi in MIPS_TARGETS and (wide_signatures or not target.endswith("-gnuabi64")):
                raise ValueError("MIPS64 vector output requires 128-bit signatures and the N64 Linux ABI")
            if vector_abi == S390:
                march = march or "z13"
                require_s390_vector_cpu(options.clang, target, march)
            elif vector_abi in POWER_TARGETS:
                march = march or "pwr8"
            elif vector_abi == I386:
                flags = [f"-march={march}"] if march else []
                macros = clang(options.clang, target, [*flags, "-dM", "-E", "-x", "c"], "").decode()
                if not re.search(r"(?m)^#define __SSE2__ 1$", macros):
                    raise ValueError("i386 vector output requires an SSE2 target CPU")
            elif wide_signatures and vector_abi == "x86_64":
                march = march or "haswell"
                macros = clang(options.clang, target, [f"-march={march}", "-dM", "-E", "-x", "c"], "").decode()
                if not re.search(r"(?m)^#define __AVX__ 1$", macros):
                    raise ValueError("256-bit x86-64 vector signatures require an AVX-capable CPU")
        if options.source == "portable":
            ir = portable_ir(module, target, options.clang, options.os_runtime, vector_abi, options.os_sysroot)
        elif options.source in ARMV7_TARGETS:
            thumb = options.source.startswith("thumbv7")
            functions, external_contracts, data, data_names, pointers, tls_names = arm_module(
                source, options.args, signatures, externals, options.clang, options.arm_memory,
                thumb=thumb, external_data=external_data, source_march=options.source_march, arm_aapcs=options.arm_aapcs,
                indirect=indirect, soft_float=soft_float)
            if pointers and target:
                verify_pointer_target(options.clang, target, options.source)
            source_pic = bool(tls_names)
            ir = llvm_module(functions, external_contracts, data, data_names, tls_names=tls_names, vector_abi=vector_abi)
        elif options.source in POWER_TARGETS:
            source_cpu = options.source_march or ("generic" if options.source == "powerpc" else "pwr8")
            source_abi = [] if options.source == "powerpc" else ["-mabi=elfv2"]

            def assemble(text):
                return clang(options.clang, POWER_TARGETS[options.source],
                             ["-c", "-x", "assembler", "-Wa,--fatal-warnings,-L", *source_abi, f"-mcpu={source_cpu}"], text)

            functions, data, data_names, pointers, tls_names = power_module(
                source, options.args, signatures, externals, external_data, indirect, assemble, options.source)
            if pointers and target:
                verify_pointer_target(options.clang, target, options.source)
            source_pic = bool(re.search(r"@got@(?:tprel|dtprel|tlsgd|tlsld)\b", source))
            source_atomics = any(inst.op.startswith("exclusive_") for function in functions for inst in function.instructions)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        elif options.source == I386:
            code, sections, data_lines = text_source(source, I386)
            source_pic = bool(re.search(r"_GLOBAL_OFFSET_TABLE_|@(?:GOT|GOTOFF|PLT)\b", code))
            code, dispatches, jump_tables = lift_jump_tables(
                code, data_lines, I386, split_instruction, lambda token: i386_register(token)[0])
            functions = native(code, I386, options.args, signatures, externals, indirect, dispatches)
            flags = ["-c", "-x", "assembler", "-Wa,--fatal-warnings,-L"]
            flags.extend(["-fPIC"] if source_pic else ["-fno-pic", "-fno-pie"])
            if options.source_march:
                flags.append(f"-march={options.source_march}")
            verified_source, aliases = verifier_aliases(source, jump_tables)
            obj = clang(options.clang, I386_TRIPLE, flags, verified_source)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            elf = Elf(obj, I386)
            symbols = [symbol for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i)]
            tls_names = {symbol.name for symbol in symbols
                         if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
            data, data_names, pointers = render_data(obj, I386, sections, external_data, names, jump_tables, aliases,
                                                     tls_names=tls_names)
            if pointers and target:
                verify_pointer_target(options.clang, target, I386)
            defined = {symbol.name: symbol for symbol in symbols if symbol.section}
            for function in functions:
                if function.name not in defined:
                    raise ValueError(f"assembled i386 object has no definition for {function.name}")
            functions = [replace(function, internal=defined[function.name].binding == 0,
                                 weak=defined[function.name].binding == 2, hidden=defined[function.name].visibility == 2)
                         for function in functions]
            functions, x87_aliases = bind_x87(functions, vector_abi)
            if conflicts := data_names & x87_aliases.keys():
                raise ValueError(f"source data symbol {min(conflicts)} conflicts with an x87 function alias")
            data.extend(x87_aliases.values())
            data_names.update(x87_aliases)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        elif options.source in MIPS_O32:
            float_signatures = any(kind in {"f32", "f64"} for contract in contracts
                                   for kind in (*contract.parameters, contract.result))
            source = normalize_mips_o32(source)
            code, sections, data_lines = text_source(source, options.source)
            pic_modes = re.findall(r"(?m)^\s*\.(abicalls|option[ \t]+pic[02])[ \t]*$", code)
            pic_modes = [" ".join(mode.split()) for mode in pic_modes]
            static_abicalls = pic_modes == ["abicalls", "option pic0"]
            source_pic = bool({"abicalls", "option pic2"}.intersection(pic_modes)) and not static_abicalls
            if source_pic and "option pic0" in pic_modes:
                raise ValueError("MIPS O32 cannot mix PIC and non-PIC modes")
            if re.search(r"(?m)^\.(?:cpsetup|cpreturn)\b", code):
                raise ValueError("unsupported MIPS O32 GOT setup directive")
            source_large_got = bool(re.search(r"%(?:got|call)_hi\(", code))
            march_source = options.source_march or "mips32r2"
            if march_source not in {"mips32r2", "mips32r5"}:
                raise ValueError("MIPS O32 source instructions require mips32r2 or mips32r5")
            code, dispatches, jump_tables = lift_mips_jump_tables(code, data_lines, options.source, split_instruction, source_pic)
            verified_source, aliases = verifier_aliases(source, jump_tables)
            fp_directive = re.search(r"(?m)^\.module\s+fp=(32|64|xx)$", code)
            fp_flag = "-mfp" + (fp_directive[1] if fp_directive else "32")
            obj = clang(options.clang, MIPS_TARGETS[options.source],
                        ["-c", "-x", "assembler", f"-march={march_source}", "-mabi=32", fp_flag,
                         *(["-fPIC"] if source_pic else ["-mno-abicalls", "-fno-pic"]),
                         *(["-mxgot"] if source_large_got else []),
                         "-Wa,--fatal-warnings,-L"], verified_source)
            elf = Elf(obj, options.source)
            fp_mode = "fp32"
            for i, section in enumerate(elf.sections):
                if section.name == ".MIPS.abiflags":
                    flags = elf.section_data(i)
                    if len(flags) != 24 or flags[:2] != b"\0\0":
                        raise ValueError("invalid MIPS O32 ABI flags")
                    fp_mode = {1: "fp32", 3: "soft", 5: "fp32", 6: "fp64", 7: "fp64"}.get(flags[7])
                    if fp_mode is None and (float_signatures or re.search(r"\$f[0-9]+\b", code)):
                        raise ValueError("unsupported MIPS O32 floating-point ABI")
            for mapping in (signatures, externals, indirect):
                for name, contract in mapping.items():
                    mapping[name] = replace(contract, mips_o32_float=fp_mode)
            functions = native(code, options.source, options.args, signatures, externals, indirect, dispatches, mips_o32_float=fp_mode,
                               mips_o32_pic=source_pic)
            source_atomics = any(inst.op == "mips_sc32" for function in functions for inst in function.instructions)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            symbols = {i: list(elf.symbols(i)) for i, sec in enumerate(elf.sections) if sec.type == 2}
            defined = {symbol.name: symbol for table in symbols.values() for symbol in table if symbol.section}
            entries = {name for name, sym in defined.items() if sym.type in {0, 2}
                       and sym.section < len(elf.sections) and elf.sections[sym.section].flags & 4}
            if missing := {function.name for function in functions} - entries:
                raise ValueError(f"assembled MIPS object has no definition for {min(missing)}")
            if source_pic:
                mips_o32_verify_gp(elf, symbols, (defined[fn.name] for fn in functions))
            locals_ = {name for name, symbol in defined.items() if symbol.binding == 0}
            functions = [replace(function, internal=defined[function.name].binding == 0,
                                 weak=defined[function.name].binding == 2, hidden=defined[function.name].visibility == 2,
                                 instructions=[mips_o32_bind_got(inst, locals_) for inst in function.instructions])
                         for function in functions]
            tls_names = mips_tls_symbols([sym for table in symbols.values() for sym in table], external_data, functions)
            data, data_names, pointers = render_data(obj, options.source, sections, external_data, names, jump_tables,
                                                     aliases, tls_names=tls_names)
            if pointers and target:
                verify_pointer_target(options.clang, target, options.source)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        elif options.source in MIPS_TARGETS:
            code, sections, data_lines = text_source(source, options.source)
            msa = bool(re.search(r"\$w[0-9]+\b|(?m:^\.(?:set|module)[ \t]+msa$)", code))
            source_march = options.source_march or ("mips64r5" if msa else "mips64r2")
            if source_march not in {"mips64r2", "mips64r5"} or msa and source_march != "mips64r5":
                raise ValueError("MIPS64 source instructions require mips64r2 or mips64r5, with Release 5 for MSA")
            source_pic = bool(re.search(r"(?m)^\.(?:abicalls|option[ \t]+pic2)$", code))
            source_large_got = bool(re.search(r"%(?:got|call)_hi\(", code))
            code, dispatches, jump_tables = lift_mips_jump_tables(code, data_lines, options.source, split_instruction)
            functions = native(code, options.source, options.args, signatures, externals, indirect, dispatches)
            source_atomics = any(inst.op in {"mips_sc32", "mips_sc64"}
                                 for function in functions for inst in function.instructions)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            verified_source, aliases = verifier_aliases(source, jump_tables)
            obj = clang(options.clang, MIPS_TARGETS[options.source],
                        ["-c", "-x", "assembler", f"-march={source_march}", "-mabi=64",
                         *(["-mmsa"] if msa else []),
                         *(["-fPIC"] if source_pic else ["-mno-abicalls", "-fno-pic"]),
                         "-Wa,--fatal-warnings,-L"], verified_source)
            elf = Elf(obj, options.source)
            symbols = [symbol for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i)]
            tls_names = mips_tls_symbols(symbols, external_data, functions)
            data, data_names, pointers = render_data(obj, options.source, sections, external_data, names, jump_tables,
                                                     aliases, tls_names=tls_names)
            if source_pic:
                defined = {symbol.name: symbol for symbol in symbols if symbol.section}
                if missing := {function.name for function in functions} - defined.keys():
                    raise ValueError(f"assembled MIPS object has no definition for {min(missing)}")
                functions = [replace(function, internal=defined[function.name].binding == 0) for function in functions]
            if pointers and target:
                verify_pointer_target(options.clang, target, options.source)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        elif options.source == LOONG:
            code, sections, _ = text_source(source, LOONG)
            source_pic = bool(re.search(r"%(?:(?:ie|gd|ld|desc)_pc_hi20|(?:gd|ld|desc)_pcrel_20)\(|\bla\.tls\.(?:ie|gd|ld|desc)\b", code))
            source_signatures = {name: physical_signature(contract) for name, contract in signatures.items()}
            source_externals = {name: physical_signature(contract) for name, contract in externals.items()}
            functions = native(code, LOONG, options.args, source_signatures, source_externals, indirect, {},
                               loong_logical=signatures | externals)
            source_atomics = any(inst.op.startswith(("atomic_", "exclusive_"))
                                 for function in functions for inst in function.instructions)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            flags = [f"-march={options.source_march}"] if options.source_march else []
            obj = clang(options.clang, LOONG_TRIPLE, ["-c", "-x", "assembler", "-mabi=lp64d",
                                                    "-Wa,--fatal-warnings,-L", *flags], loong_assembler(source))
            elf = Elf(obj, LOONG)
            tls_names = {symbol.name for i, section in enumerate(elf.sections) if section.type == 2
                         for symbol in elf.symbols(i)
                         if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
            data, data_names, pointers = render_data(obj, LOONG, sections, external_data, names, tls_names=tls_names)
            if pointers and target:
                verify_pointer_target(options.clang, target, LOONG)
            if native_wide:
                functions = bind_wide_functions(functions, signatures, externals)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        elif options.source in {SPARC, SPARC32}:
            sparc_abi = options.source
            text, verified, embedded_lines, thunks, sites = prepare_sparc_jumps(source, sparc_abi)
            code, sections, data_lines = text_source(text, sparc_abi)
            embedded = table_candidates(embedded_lines, sparc_abi)
            tables = table_candidates(data_lines, sparc_abi)
            if tables.keys() & embedded.keys():
                raise ValueError("duplicate SPARC jump table")
            tables.update(embedded)
            source_pic = bool(thunks or re.search(r"%hi\(_GLOBAL_OFFSET_TABLE_\s*\+", code))
            source_cpu = options.source_march or ("v8" if sparc_abi == SPARC32 else None)
            cpu = [f"-mcpu={source_cpu}"] if source_cpu else []
            pic = "-fPIC" if source_pic else "-fno-pic"
            # The assembler's CFI labels can rename an explicitly named .Ltmp GOT anchor.
            verified = re.sub(r"(?m)^[ \t]*\.cfi_\w+[^\n]*$", "", verified)
            obj = clang(options.clang, TARGETS[sparc_abi],
                        ["-c", "-x", "assembler", "-Wa,--fatal-warnings,-L", pic, *cpu], verified)
            functions, jump_tables = sparc_module(code, obj, options.args, signatures, externals, indirect,
                                                  source_pic, tables, embedded, thunks, sites, sparc_abi)
            if (jump_tables.keys() | embedded.keys()) & external_data:
                raise ValueError("SPARC jump tables cannot be exposed as external data")
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            elf = Elf(obj, sparc_abi)
            tls_names = {symbol.name for index, section in enumerate(elf.sections) if section.type == 2
                         for symbol in elf.symbols(index)
                         if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
            data, data_names, pointers = render_data(obj, sparc_abi, sections, external_data, names,
                                                     jump_tables, tls_names=tls_names)
            if pointers and target:
                verify_pointer_target(options.clang, target, sparc_abi)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        elif options.source == S390:
            code, sections, data_lines = text_source(source, S390)
            code, dispatches, jump_tables = lift_jump_tables(code, data_lines, S390, split_instruction, s390_gpr)
            verified_source, aliases = verifier_aliases(source, jump_tables)
            source_march = options.source_march
            if vector_signatures:
                if re.search(r"(?m)^\.gnu_attribute[ \t]+8[ \t]*,[ \t]*1$", code):
                    raise ValueError("s390x vector signatures require the hardware vector ABI")
                source_march = source_march or "z13"
                require_s390_vector_cpu(options.clang, S390_TRIPLE, source_march)
            flags = [f"-march={source_march}"] if source_march else []
            if re.search(r"@GOTNTPOFF\b|:tls_load:", code, re.I):
                obj = assemble_elf_with_gas(verified_source, source_march, S390)
            else:
                obj = clang(options.clang, S390_TRIPLE, ["-c", "-x", "assembler", "-Wa,--fatal-warnings,-L", *flags],
                            verified_source)
            elf = Elf(obj, S390)
            labels, tls_slots = s390_tls_pools(elf, sections)
            tls_names = {symbol.name for i, section in enumerate(elf.sections) if section.type == 2
                         for symbol in elf.symbols(i)
                         if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
            functions = native(code, S390, options.args, signatures, externals, indirect, dispatches, s390_tls_labels=labels)
            source_atomics = any(inst.op.startswith("atomic_")
                                 for function in functions for inst in function.instructions)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            source_pic = bool(re.search(r"@(?:TLSGD|TLSLDM|INDNTPOFF|GOTNTPOFF)\b", source, re.I))
            data, data_names, pointers = render_data(obj, S390, sections, external_data, names, jump_tables, aliases,
                                                     tls_names=tls_names, tls_slots=tls_slots)
            if pointers and target:
                verify_pointer_target(options.clang, target, S390)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        else:
            code, sections, data_lines = text_source(source, options.source)
            aarch64_tls_gas = False
            if options.source == "x86_64":
                source_pic = bool(re.search(r"@(?:TLSGD|TLSLD|TLSDESC|GOTTPOFF)\b", code, re.I))
                code = normalize_prefixes(code)
                code = re.sub(r"(?m)^lock[ \t]*;?[ \t]*\n([^\n]+)", r"\nlock \1", code)
            elif options.source == "aarch64":
                source_pic = bool(re.search(r":(?:tlsdesc|gottprel|tlsgd|tlsldm):", code))
                aarch64_tls_gas = bool(re.search(r":(?:tlsgd|tlsld|dtprel)\w*:", code) or
                                       re.search(r"(?m)^(?:adr\s+x\d+,\s*#?:tlsdesc:|ldr\s+x\d+,\s*#?:gottprel:)", code))
                code = mark_a64_tls_calls(code)
            elif options.source in RISCV_ABIS:
                source_pic = bool(re.search(
                    r"%(?:got_pcrel_hi|tls_(?:ie|gd)_pcrel_hi|tlsdesc_hi)\(|\bla\.tls\.(?:gd|ie)\b|"
                    r"(?m:^\.option[ \t]+pic$)", code))
            register = {"x86_64": x86_register, "aarch64": arm_register, **dict.fromkeys(RISCV_ABIS, riscv_register)}[options.source]
            code, dispatches, jump_tables = lift_jump_tables(
                code, data_lines, options.source, split_instruction, register, x86_reg32,
            )
            functions = native(code, options.source, options.args, signatures, externals, indirect, dispatches)
            names = externals.keys() | {function.name for function in functions}
            if names & external_data:
                raise ValueError("a symbol cannot be both a function and external data")
            verified_source, aliases = verifier_aliases(source, jump_tables)
            source_march = options.source_march
            if not source_march and options.source == "riscv64" and any(
                    inst.destination in RVV_TAGS for function in functions for inst in function.instructions):
                source_march = "rv64gcv"
            asm_flags = ["-c", "-x", "assembler", "-Wa,--fatal-warnings,-L"]
            if source_march:
                asm_flags.append(f"-march={source_march}")
            obj = (assemble_elf_with_gas(verified_source, source_march, "aarch64") if aarch64_tls_gas
                   else clang(options.clang, TRIPLES[options.source], asm_flags, verified_source))
            tls_names = set()
            if options.source in {"aarch64", "x86_64"} | RISCV_ABIS:
                source_atomics = any(
                    inst.op in {"rv_lr", "rv_sc"} or inst.op.startswith(("atomic_", "exclusive_"))
                    for function in functions for inst in function.instructions)
            if options.source in {"x86_64", "aarch64"} | RISCV_ABIS:
                elf = Elf(obj, options.source)
                symbols = [symbol for i, section in enumerate(elf.sections) if section.type == 2 for symbol in elf.symbols(i)]
                tls_names = {symbol.name for symbol in symbols
                             if symbol.type == STT_TLS and (symbol.section or symbol.name in external_data)}
                if options.source == "riscv32":
                    defined = {symbol.name: symbol for symbol in symbols if symbol.section}
                    functions = [replace(function, internal=defined[function.name].binding == 0,
                                         weak=defined[function.name].binding == 2, hidden=defined[function.name].visibility == 2)
                                 for function in functions]
            data, data_names, pointers = render_data(
                obj, options.source, sections, external_data, names, jump_tables, aliases, tls_names=tls_names,
            )
            if pointers and target:
                verify_pointer_target(options.clang, target, options.source)
            ir = llvm_module(functions, externals, data, data_names, vector_abi=vector_abi, tls_names=tls_names)
        if "declare i64 @asmx.x87.eval(" in ir:
            ir = link_x87(ir, options.clang, target, march, source_pic)
        if target is None:
            output = ir.encode()
        else:
            modes = {"asm": ["-S"], "obj": ["-c"], "ir": ["-S", "-emit-llvm"]}
            target_cpu = target.split("-", 1)[0]
            cpu_flag = "-mcpu" if target_cpu in POWER_TARGETS or target_cpu in {SPARC, SPARC32} else "-march"
            mips_flags = []
            windows_target = {"windows", "win32", "mingw32"}.intersection(target.split("-"))
            pic_flags = ["-fPIC"] if source_pic and not windows_target else []
            if target_cpu in {SPARC, SPARC32, "powerpc"} and not source_pic:
                pic_flags = ["-fno-pic"]
            arm_float_mode = ("softfp" if options.target in ARM_SOFTFP else
                              "soft" if options.target in ARM_SOFT else None)
            atomic_flags = ["-mno-outline-atomics"] if source_atomics and target_cpu in {"aarch64", "arm64"} else []
            if target_cpu in MIPS_TARGETS:
                mips_flags = ["-mabi=32" if target_cpu in MIPS_O32 else "-mabi=64"]
                mips_flags.extend(mips_target_flags)
                if not source_pic:
                    mips_flags += ["-mno-abicalls", "-fno-pic", "-G0"]
                elif source_large_got:
                    mips_flags.append("-mxgot")
            output = clang(options.clang, target, [
                *modes[options.emit], "-x", "ir", "-O2", "-Wno-override-module", "-fno-addrsig", "-fno-ident",
                *mips_flags,
                *pic_flags,
                *atomic_flags,
                *([f"-masm={options.x86_output_syntax}"] if options.x86_output_syntax else []),
                *([f"-mfloat-abi={arm_float_mode}"] if arm_float_mode else []),
                *(["-mabi=elfv2"] if target_cpu in POWER_TARGETS.keys() - {"powerpc"} else []),
                *([f"{cpu_flag}={march}"] if march else []),
            ], ir)
            if options.x86_output_syntax == "intel" and re.fullmatch(r"i[3-6]86", target_cpu):
                output = reassemblable_i386_intel(output.decode()).encode()
        if options.o:
            options.o.write_bytes(output)
        else:
            sys.stdout.buffer.write(output)
    except (OSError, ValueError) as error:
        message = normalized_x86.diagnostic(str(error)) if normalized_x86 else str(error)
        parser.exit(1, f"asmx: {options.input}: {message}\n")


if __name__ == "__main__":
    main()
