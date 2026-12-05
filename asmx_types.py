"""Scalar types and register/stack placement for supported source ABIs."""

from dataclasses import dataclass
import re

TYPES = {"u64": "i64", "f32": "float", "f64": "double", "void": "void"}
ARGUMENT_REGISTERS = {
    "x86_64": ("rdi", "rsi", "rdx", "rcx", "r8", "r9"),
    "aarch64": tuple(f"x{i}" for i in range(8)),
    "riscv64": tuple(f"reg{i}" for i in range(10, 18)),
    "armv7": ("r0", "r1", "r2", "r3"),
}
STACK_WORDS = {"armv7": 4}


def stack_word_size(abi):
    return STACK_WORDS.get(abi, 8)


@dataclass(frozen=True)
class Signature:
    parameters: tuple[str, ...]
    result: str = "u64"

    @classmethod
    def integers(cls, count):
        if not 0 <= count <= 65535:
            raise ValueError("native argument count must fit in 16 bits")
        return cls(("u64",) * count)


def parse_signature(text):
    if text.isdecimal():
        return Signature.integers(int(text))
    match = re.fullmatch(r"\s*(u64|f32|f64|void)\s*\(([^()]*)\)\s*", text)
    if not match:
        raise ValueError("expected COUNT or RESULT(TYPE,...)")
    result, raw = match.groups()
    params = tuple(value.strip() for value in raw.split(",")) if raw.strip() else ()
    if any(value == "void" or value not in TYPES for value in params):
        raise ValueError("signature types are u64, f32, f64")
    return Signature(params, result)


@dataclass(frozen=True)
class Location:
    name: str
    type: str
    offset: int | None = None
    floating: bool = False
    storage_width: int | None = None

    @property
    def width(self):
        return self.storage_width or (32 if self.type == "f32" else 64)


def float_register(abi, index, precision):
    if abi == "x86_64":
        return f"xmm{index}_{'f32' if precision == 'f32' else 'lo'}"
    return f"v{index}" if abi == "aarch64" else f"freg{index}"


def result_register(abi, signature, integer_result):
    if signature.result == "void":
        return ""
    if signature.result == "u64":
        return integer_result
    return float_register(abi, 10 if abi == "riscv64" else 0, signature.result)


def argument_layout(abi, signature):
    integers = ARGUMENT_REGISTERS[abi]
    word = stack_word_size(abi)
    integer = floating = stack = 0
    for index, scalar in enumerate(signature.parameters):
        if scalar != "u64" and floating < 8:
            register = floating + (10 if abi == "riscv64" else 0)
            yield Location(float_register(abi, register, scalar), scalar, floating=True)
            floating += 1
        elif (scalar == "u64" or abi == "riscv64") and integer < len(integers):
            yield Location(integers[integer], scalar)
            integer += 1
        else:
            yield Location(f"incoming_arg{index}", scalar, stack,
                           storage_width=32 if abi == "armv7" else None)
            stack += word


def stack_locations(abi, signature):
    return tuple(loc for loc in argument_layout(abi, signature) if loc.offset is not None)
