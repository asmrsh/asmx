"""Signature types and register/stack placement for supported source ABIs."""

from dataclasses import dataclass, field
import re

from asmx_vector import shape

VECTOR_TYPES = {name: shape(name) for name in ("i8x16", "i16x8", "i32x4", "i64x2", "f32x4", "f64x2")}
WIDE_VECTOR_TYPES = {name: shape(name) for name in ("i8x32", "i16x16", "i32x8", "i64x4", "f32x8", "f64x4")}
VECTOR_TYPES.update(WIDE_VECTOR_TYPES)

TYPES = {"u64": "i64", "u32": "i32", "ptr": "ptr", "f32": "float", "f64": "double", "void": "void",
         **{name: layout.llvm_type for name, layout in VECTOR_TYPES.items()}}
MIPS_O32 = {"mips", "mipsel"}
SPARC_ABIS = {"sparc", "sparcv9"}
SPARC32_WINDOW_BYTES = 64
SPARC32_STACK_ARGUMENTS = 92
SPARC_WINDOW_BYTES = 128
SPARC_STACK_ARGUMENTS = 176
ARGUMENT_REGISTERS = {
    **dict.fromkeys(MIPS_O32, ("r4", "r5", "r6", "r7")),
    **{abi: tuple(f"r{i}" for i in range(4, 12)) for abi in ("mips64", "mips64el")},
    "loongarch64": tuple(f"r{i}" for i in range(4, 12)),
    "s390x": tuple(f"r{i}" for i in range(2, 7)),
    **dict.fromkeys(SPARC_ABIS, tuple(f"o{i}" for i in range(6))),
    "x86_64": ("rdi", "rsi", "rdx", "rcx", "r8", "r9"),
    "aarch64": tuple(f"x{i}" for i in range(8)),
    **dict.fromkeys(("riscv32", "riscv64"), tuple(f"reg{i}" for i in range(10, 18))),
    "armv7": ("r0", "r1", "r2", "r3"),
    **dict.fromkeys(("powerpc", "powerpc64le", "powerpc64"), tuple(f"r{i}" for i in range(3, 11))),
}
STACK_WORDS = {"armv7": 4, "i386": 4, "riscv32": 4, "sparc": 4, "powerpc": 4, **dict.fromkeys(MIPS_O32, 4)}
RISCV_ABIS = {"riscv32", "riscv64"}
MIPS_ABIS = {"mips64", "mips64el"}
NATIVE_VECTOR_ABIS = {"x86_64", "i386", "armv7", "aarch64", "s390x", "loongarch64"} | MIPS_ABIS
S390_VECTOR_REGISTERS = (24, 26, 28, 30, 25, 27, 29, 31)
POWER_ABIS = {"powerpc64", "powerpc64le"}


def stack_word_size(abi):
    return STACK_WORDS.get(abi, 8)


@dataclass(frozen=True)
class Signature:
    parameters: tuple[str, ...]
    result: str = "u64"
    shorthand: bool = field(default=False, compare=False, repr=False)
    arm_aapcs: bool = field(default=False, compare=False, repr=False)
    arm_soft_float: bool = field(default=False, compare=False, repr=False)
    mips_o32_float: str | None = field(default=None, repr=False)

    @property
    def has_vectors(self):
        return self.result in VECTOR_TYPES or any(param in VECTOR_TYPES for param in self.parameters)

    @property
    def has_wide_vectors(self):
        return self.result in WIDE_VECTOR_TYPES or any(param in WIDE_VECTOR_TYPES for param in self.parameters)

    @classmethod
    def integers(cls, count):
        if not 0 <= count <= 65535:
            raise ValueError("native argument count must fit in 16 bits")
        return cls(("u64",) * count)


def parse_signature(text):
    if text.isdecimal():
        return Signature(Signature.integers(int(text)).parameters, shorthand=True)
    match = re.fullmatch(r"\s*([a-z0-9]+)\s*\(([^()]*)\)\s*", text)
    if not match or match[1] not in TYPES:
        raise ValueError("expected COUNT or RESULT(TYPE,...)")
    result, raw = match.groups()
    params = tuple(value.strip() for value in raw.split(",")) if raw.strip() else ()
    if any(value == "void" or value not in TYPES for value in params):
        raise ValueError("signature types are u32, u64, ptr, f32, f64, and supported 128- or 256-bit vector shapes")
    return Signature(params, result)


@dataclass(frozen=True)
class Location:
    name: str
    type: str
    offset: int | None = None
    floating: bool = False
    storage_width: int | None = None
    upper: str | None = None
    upper_offset: int | None = None
    extra: tuple[str, ...] = ()

    @property
    def width(self):
        return self.storage_width or (32 if self.type in {"f32", "u32"} else 64)


def float_register(abi, index, precision):
    if abi == "x86_64":
        return f"xmm{index}_{'f32' if precision == 'f32' else 'lo'}"
    if abi == "armv7":
        return f"{'s' if precision == 'f32' else 'd'}{index}"
    if abi in POWER_ABIS:
        return f"f{index + 1}"
    if abi == "s390x":
        return f"f{index * 2}" + ("_hi" if precision == "f32" else "")
    if abi in MIPS_ABIS | MIPS_O32 | {"loongarch64"} and precision == "f32":
        return f"freg{index}_lo"
    return f"v{index}" if abi == "aarch64" else f"freg{index}"


def register_words(kind):
    return 0 if kind == "void" else 4 if kind in WIDE_VECTOR_TYPES else 2 if kind in VECTOR_TYPES else 1


def s390_vector_halves(number):
    return f"v{number}_head", f"v{number}_tail"


def vector_register_halves(abi, index, words=2):
    if abi in {"x86_64", "i386"}:
        parts = (f"xmm{index}_lo", f"xmm{index}_hi", f"ymm{index}_2", f"ymm{index}_3")
        return parts[:words]
    if abi == "armv7":
        return f"d{2 * index}", f"d{2 * index + 1}"
    if abi == "aarch64":
        return f"v{index}", f"v{index}_hi"
    if abi == "s390x":
        return s390_vector_halves(S390_VECTOR_REGISTERS[index])
    if abi == "loongarch64":
        return f"r{4 + index}", f"r{5 + index}"
    raise ValueError(f"unsupported vector ABI {abi}")


def result_register(abi, signature, integer_result):
    if signature.result == "void":
        return ""
    if (signature.result in {"u64", "u32", "ptr"} or abi == "armv7" and signature.arm_soft_float
            or abi in MIPS_O32 and signature.mips_o32_float == "soft"):
        return integer_result
    if signature.result in VECTOR_TYPES:
        return vector_register_halves(abi, 0)[0]
    return float_register(abi, 10 if abi in RISCV_ABIS else 0, signature.result)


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


def arm_pair_result(signature):
    return (signature.arm_aapcs and signature.result == "u64"
            or signature.arm_soft_float and signature.result == "f64")


def aapcs32_layout(signature):
    occupied = set()
    integer = stack = 0
    registers = ARGUMENT_REGISTERS["armv7"]
    for index, scalar in enumerate(signature.parameters):
        vector = scalar in VECTOR_TYPES
        words = 4 if vector else 2 if scalar == "f64" or signature.arm_aapcs and scalar == "u64" else 1
        if signature.arm_soft_float or scalar in {"u32", "u64", "ptr"}:
            if words == 2:
                integer = (integer + 1) & ~1
            if integer + words <= len(registers):
                upper = registers[integer + 1] if words == 2 else None
                yield Location(registers[integer], scalar, storage_width=32, upper=upper)
                integer += words
                continue
            integer = len(registers)
        else:
            start = next((slot for slot in range(0, 16, words)
                          if occupied.isdisjoint(range(slot, slot + words))), None)
            if start is not None:
                occupied.update(range(start, start + words))
                if vector:
                    low, high = vector_register_halves("armv7", start // words)
                    yield Location(low, scalar, floating=True, storage_width=128, upper=high)
                else:
                    yield Location(float_register("armv7", start // words, scalar), scalar, floating=True)
                continue
            occupied.update(range(16))
        width = 4 * words
        alignment = min(width, 8)
        stack = (stack + alignment - 1) & -alignment
        yield Location(f"incoming_arg{index}", scalar, stack, storage_width=width * 8)
        stack += width


def mips_argument_slots(signature):
    slot = 0
    for kind in signature.parameters:
        if kind in VECTOR_TYPES:
            slot = (slot + 1) & ~1
        yield slot
        slot += register_words(kind)


def rv32_argument_layout(signature):
    integer, floating, stack = 0, 0, 0
    registers = ARGUMENT_REGISTERS["riscv32"]
    for index, kind in enumerate(signature.parameters):
        if kind in {"f32", "f64"} and floating < 8:
            yield Location(float_register("riscv32", 10 + floating, kind), kind, floating=True)
            floating += 1
            continue
        width = 64 if kind in {"u64", "f64"} else 32
        if integer < len(registers):
            first = registers[integer]
            if width == 32:
                yield Location(first, kind, storage_width=32)
            elif integer + 1 < len(registers):
                yield Location(first, kind, upper=registers[integer + 1])
            else:
                yield Location(first, kind, upper_offset=stack)
                stack += 4
            integer += width // 32
        else:
            size = width // 8
            stack = (stack + size - 1) & -size
            yield Location(f"incoming_arg{index}", kind, stack, storage_width=width)
            stack += size


def rv32_pair(loc):
    return loc.upper is not None or loc.upper_offset is not None


def mips_o32_layout(abi, signature):
    slot = 0
    registers = ARGUMENT_REGISTERS[abi]
    leading_floats = signature.mips_o32_float != "soft"
    for index, kind in enumerate(signature.parameters):
        words = 2 if kind in {"u64", "f64"} else 1
        if words == 2:
            slot = (slot + 1) & ~1
        leading_floats &= kind in {"f32", "f64"}
        if leading_floats and index < 2:
            yield Location(float_register(abi, 12 + 2 * index, kind), kind, floating=True)
        elif slot < len(registers):
            upper = registers[slot + 1] if words == 2 else None
            yield Location(registers[slot], kind, storage_width=32, upper=upper)
        else:
            yield Location(f"incoming_arg{index}", kind, slot * 4, storage_width=words * 32)
        slot += words


def argument_layout(abi, signature):
    if abi in MIPS_O32:
        yield from mips_o32_layout(abi, signature)
        return
    if abi == "sparc":
        registers = ARGUMENT_REGISTERS[abi]
        slot = 0
        for index, kind in enumerate(signature.parameters):
            words = 2 if kind in {"u64", "f64"} else 1
            if slot >= len(registers):
                yield Location(f"incoming_arg{index}", kind, (slot - len(registers)) * 4, storage_width=32 * words)
            elif words == 1:
                yield Location(registers[slot], kind, storage_width=32)
            elif slot + 1 < len(registers):
                yield Location(registers[slot], kind, upper=registers[slot + 1])
            else:
                yield Location(registers[slot], kind, upper_offset=0)
            slot += words
        return
    if abi == "sparcv9":
        registers = ARGUMENT_REGISTERS[abi]
        for index, kind in enumerate(signature.parameters):
            if kind in {"f32", "f64"} and index < 16:
                register = f"f{2 * index + 1}" if kind == "f32" else f"d{2 * index}"
                yield Location(register, kind, floating=True)
            elif index < len(registers):
                yield Location(registers[index], kind)
            else:
                padding = 4 if kind == "f32" else 0
                width = 32 if kind == "f32" else 64
                yield Location(f"incoming_arg{index}", kind, (index - len(registers)) * 8 + padding,
                               storage_width=width)
        return
    if abi == "i386":
        offset = vectors = 0
        for index, kind in enumerate(signature.parameters):
            if kind in VECTOR_TYPES and vectors < 3:
                low, high = vector_register_halves(abi, vectors)
                yield Location(low, kind, storage_width=128, upper=high)
                vectors += 1
                continue
            if kind in VECTOR_TYPES:
                offset = (offset + 15) & ~15
            location = Location(f"incoming_arg{index}", kind, offset,
                                storage_width=128 if kind in VECTOR_TYPES else None)
            yield location
            offset += location.width // 8
        return
    if abi == "riscv32":
        yield from rv32_argument_layout(signature)
        return
    if abi == "armv7":
        yield from aapcs32_layout(signature)
        return
    if abi == "powerpc":
        integers, floating, stack = 0, 0, 0
        registers = ARGUMENT_REGISTERS[abi]
        for index, kind in enumerate(signature.parameters):
            if kind in {"f32", "f64"}:
                if floating < 8:
                    yield Location(f"f{floating + 1}", kind, floating=True)
                    floating += 1
                    continue
            else:
                words = 2 if kind == "u64" else 1
                if words == 2:
                    integers = (integers + 1) & ~1
                if integers + words <= len(registers):
                    upper = registers[integers + 1] if words == 2 else None
                    yield Location(registers[integers], kind, storage_width=32, upper=upper)
                    integers += words
                    continue
                integers = len(registers)
            width = 8 if kind in {"u64", "f64"} else 4
            stack = (stack + width - 1) & -width
            yield Location(f"incoming_arg{index}", kind, stack, storage_width=8 * width)
            stack += width
        return
    if abi in POWER_ABIS:
        floating = 0
        for index, scalar in enumerate(signature.parameters):
            if scalar in {"f32", "f64"} and floating < 13:
                yield Location(float_register(abi, floating, scalar), scalar, floating=True)
                floating += 1
            elif index < 8:
                yield Location(ARGUMENT_REGISTERS[abi][index], scalar)
            else:
                padding = 4 if scalar == "f32" and abi == "powerpc64" else 0
                yield Location(f"incoming_arg{index}", scalar, (index - 8) * 8 + padding,
                               storage_width=64 if scalar == "u32" else None)
        return
    if abi in MIPS_ABIS:
        for index, (slot, scalar) in enumerate(zip(mips_argument_slots(signature), signature.parameters)):
            if slot >= 8:
                yield Location(f"incoming_arg{index}", scalar, (slot - 8) * 8,
                               storage_width=128 if scalar in VECTOR_TYPES else None)
            elif scalar in VECTOR_TYPES:
                low, high = ARGUMENT_REGISTERS[abi][slot:slot + 2]
                yield Location(low, scalar, storage_width=128, upper=high)
            elif scalar == "u64":
                yield Location(ARGUMENT_REGISTERS[abi][slot], scalar)
            else:
                yield Location(float_register(abi, slot + 12, scalar), scalar, floating=True)
        return
    integers = ARGUMENT_REGISTERS[abi]
    integer = floating = vectors = stack = 0
    limit = 4 if abi == "s390x" else 8
    for index, scalar in enumerate(signature.parameters):
        if scalar in VECTOR_TYPES:
            if abi not in NATIVE_VECTOR_ABIS:
                raise ValueError(f"unsupported vector ABI {abi}")
            if abi == "loongarch64":
                if integer + 1 < len(integers):
                    yield Location(integers[integer], scalar, storage_width=128, upper=integers[integer + 1])
                    integer += 2
                elif integer < len(integers):
                    yield Location(integers[integer], scalar, storage_width=128, upper_offset=stack)
                    integer += 1
                    stack += 8
                else:
                    stack = (stack + 15) & ~15
                    yield Location(f"incoming_arg{index}", scalar, stack, storage_width=128)
                    stack += 16
                continue
            slot = vectors if abi == "s390x" else floating
            width = 256 if abi == "x86_64" and scalar in WIDE_VECTOR_TYPES else 128
            if slot < 8:
                low, high, *extra = vector_register_halves(abi, slot, width // 64)
                yield Location(low, scalar, storage_width=width, upper=high, extra=tuple(extra))
                if abi == "s390x":
                    vectors += 1
                else:
                    floating += 1
            else:
                size = width // 8
                if abi != "s390x":
                    stack = (stack + size - 1) & -size
                yield Location(f"incoming_arg{index}", scalar, stack, storage_width=width)
                stack += size
        elif scalar in {"f32", "f64"} and floating < limit:
            register = floating + (10 if abi in RISCV_ABIS else 0)
            yield Location(float_register(abi, register, scalar), scalar, floating=True)
            floating += 1
        elif (scalar in {"u64", "u32", "ptr"} or abi in {"riscv64", "loongarch64"}) and integer < len(integers):
            yield Location(integers[integer], scalar)
            integer += 1
        else:
            padding = 4 if abi == "s390x" and scalar == "f32" else 0
            yield Location(f"incoming_arg{index}", scalar, stack + padding,
                           storage_width=64 if abi in {"riscv64", "loongarch64", "s390x"} and scalar == "u32" else None)
            stack += 8


def stack_ranges(abi, signature):
    for loc in argument_layout(abi, signature):
        if loc.offset is not None:
            yield loc.offset, loc.width // 8
        if loc.upper_offset is not None:
            yield loc.upper_offset, stack_word_size(abi)


def x86_stack_alignment(signature):
    return 32 if any(loc.offset is not None and loc.width == 256 for loc in argument_layout("x86_64", signature)) else 16


def stack_extent(abi, signature):
    word = stack_word_size(abi)
    if abi in POWER_ABIS | SPARC_ABIS | {"s390x"}:
        return max(((start + size + word - 1) // word * word for start, size in stack_ranges(abi, signature)), default=0)
    extent = max((start + max(word, size) for start, size in stack_ranges(abi, signature)), default=0)
    return max(16, extent) if abi in MIPS_O32 else extent
