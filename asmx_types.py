"""Scalar types and register/stack placement for supported source ABIs."""

from dataclasses import dataclass
import re

TYPES = {"u64": "i64", "f32": "float", "f64": "double", "void": "void"}
ARGUMENT_REGISTERS = {
    "s390x": tuple(f"r{i}" for i in range(2, 7)),
    "x86_64": ("rdi", "rsi", "rdx", "rcx", "r8", "r9"),
    "aarch64": tuple(f"x{i}" for i in range(8)),
    "riscv64": tuple(f"reg{i}" for i in range(10, 18)),
    "armv7": ("r0", "r1", "r2", "r3"),
    "powerpc64le": tuple(f"r{i}" for i in range(3, 11)),
    "powerpc64": tuple(f"r{i}" for i in range(3, 11)),
}
STACK_WORDS = {"armv7": 4}
POWER_ABIS = {"powerpc64", "powerpc64le"}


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
    if abi == "armv7":
        return f"{'s' if precision == 'f32' else 'd'}{index}"
    if abi in POWER_ABIS:
        return f"f{index + 1}"
    if abi == "s390x":
        return f"f{index * 2}" + ("_hi" if precision == "f32" else "")
    return f"v{index}" if abi == "aarch64" else f"freg{index}"


def result_register(abi, signature, integer_result):
    if signature.result == "void":
        return ""
    if signature.result == "u64":
        return integer_result
    return float_register(abi, 10 if abi == "riscv64" else 0, signature.result)


def vfp_lanes(register):
    """Use S aliases for D0–D15 and private lanes for D16–D31."""
    match = re.fullmatch(r"d([0-9]|[12][0-9]|3[01])", register)
    if not match:
        return ()
    index = int(match[1])
    if index >= 16:
        return f"${register}_low", f"${register}_high"
    low = 2 * index
    return f"s{low}", f"s{low + 1}"


def aapcs32_layout(signature):
    occupied = set()
    integer = stack = 0
    for index, scalar in enumerate(signature.parameters):
        words = 2 if scalar == "f64" else 1
        if scalar == "u64" and integer < 4:
            yield Location(ARGUMENT_REGISTERS["armv7"][integer], scalar, storage_width=32)
            integer += 1
            continue
        if scalar != "u64":
            start = next((slot for slot in range(0, 16, words)
                          if occupied.isdisjoint(range(slot, slot + words))), None)
            if start is not None:
                occupied.update(range(start, start + words))
                yield Location(float_register("armv7", start // words, scalar), scalar, floating=True)
                continue
            occupied.update(range(16))
        width = 4 * words
        stack = (stack + width - 1) // width * width
        yield Location(f"incoming_arg{index}", scalar, stack, storage_width=width * 8)
        stack += width


def argument_layout(abi, signature):
    if abi == "armv7":
        yield from aapcs32_layout(signature)
        return
    if abi in POWER_ABIS:
        floating = 0
        for index, scalar in enumerate(signature.parameters):
            if scalar != "u64" and floating < 13:
                yield Location(float_register(abi, floating, scalar), scalar, floating=True)
                floating += 1
            elif index < 8:
                yield Location(ARGUMENT_REGISTERS[abi][index], scalar)
            else:
                padding = 4 if scalar == "f32" and abi == "powerpc64" else 0
                yield Location(f"incoming_arg{index}", scalar, (index - 8) * 8 + padding)
        return
    integers = ARGUMENT_REGISTERS[abi]
    integer = floating = stack = 0
    limit = 4 if abi == "s390x" else 8
    for index, scalar in enumerate(signature.parameters):
        if scalar != "u64" and floating < limit:
            register = floating + (10 if abi == "riscv64" else 0)
            yield Location(float_register(abi, register, scalar), scalar, floating=True)
            floating += 1
        elif (scalar == "u64" or abi == "riscv64") and integer < len(integers):
            yield Location(integers[integer], scalar)
            integer += 1
        else:
            padding = 4 if abi == "s390x" and scalar == "f32" else 0
            yield Location(f"incoming_arg{index}", scalar, stack + padding)
            stack += 8


def stack_locations(abi, signature):
    return tuple(loc for loc in argument_layout(abi, signature) if loc.offset is not None)


def stack_extent(abi, signature):
    word = stack_word_size(abi)
    if abi in POWER_ABIS or abi == "s390x":
        return max(((loc.offset // word + 1) * word for loc in stack_locations(abi, signature)), default=0)
    return max((loc.offset + max(word, loc.width // 8) for loc in stack_locations(abi, signature)), default=0)
