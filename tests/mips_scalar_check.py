"""Compare translated MIPS HI/LO arithmetic and doubleword bit operations."""

import argparse
import re
from pathlib import Path
from tempfile import TemporaryDirectory

from a64_muldiv_check import PAIRS, U64, signed_bits, vectors
from check import clang
from loong_mips_muldiv_check import TARGETS as N64_TARGETS, emit, execute as execute_n64
from mips_o32_check import ARCHES, DESTINATIONS, execute
from power_s390_muldiv_check import llvm_source
from x86_packed_convert_check import Cases


WORD = 0xffffffff
OPERATIONS = ("madd", "maddu", "msub", "msubu")


def product(a, b, signed):
    a, b = a & WORD, b & WORD
    return signed_bits(a, 32) * signed_bits(b, 32) if signed else a * b


def compare(work, arch, asm, suite):
    if arch not in ARCHES:
        execute_n64(work, arch, asm, suite)
        return
    options = [arg for name, signature in suite.signatures.items()
               for arg in ("--signature", f"{name}={signature}")]
    execute(work, arch, asm, options, "typedef __UINT32_TYPE__ u32;\n" + suite.harness())


def assembly_cases(work, arch):
    rows, suite = [".text", ".set noreorder"], Cases()
    o32 = arch in ARCHES
    hi, lo = ("$6", "$7") if arch == "mips" else ("$7", "$6")
    seed = [f"mthi {hi}", f"mtlo {lo}"] if o32 else ["dsrl $8,$6,32", "mthi $8", "mtlo $6"]
    inputs = [] if o32 else ["sll $4,$4,0", "sll $5,$5,0"]
    arguments = ("u32", "u32", "u64") if o32 else ("u64",) * 3
    for operation in OPERATIONS:
        if o32:
            out_hi, out_lo = ("$2", "$3") if arch == "mips" else ("$3", "$2")
            finish = [f"mfhi {out_hi}", "jr $ra", f"mflo {out_lo}"]
        else:
            finish = ["mfhi $2", "dsll $2,$2,32", "mflo $8", "dsll $8,$8,32",
                      "dsrl $8,$8,32", "jr $ra", "or $2,$2,$8"]
        body = [*inputs, *seed, "b .Ldone_" + operation, operation + " $4,$5", ".Ldone_" + operation + ":"]
        emit(rows, "case_" + operation, [*body, *finish])

        def ref(a, b, c):
            term = product(a, b, not operation.endswith("u"))
            return c + term if operation.startswith("madd") else c - term

        vectors(suite, "case_" + operation, 3, ref, 1, arguments=arguments)
        if not o32:
            emit(rows, "hi_" + operation, [*inputs, *seed, f"{operation} $4,$5", "jr $ra", "mfhi $2"])
            vectors(suite, "hi_" + operation, 3, lambda a,b,c: signed_bits((ref(a, b, c) >> 32) & WORD, 32),
                    2, arguments=arguments)
    asm = work / f"{arch}-accumulate.s"
    asm.write_text("\n".join(rows) + "\n")
    compare(work, arch, asm, suite)


def compiler_bits(work, arch):
    source = work / f"{arch}-bits.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
typedef __UINT32_TYPE__ W;
U count_zeros(U n) { return n ? __builtin_clzll(n) : 64; }
U count_ones(U n) { return n == (U)-1 ? 64 : __builtin_clzll(~n); }
U reverse_bytes(U n) { return __builtin_bswap64(n); }
U reverse_word(U n) { return (U)(__INT32_TYPE__)__builtin_bswap32((W)n); }
""")
    asm = source.with_suffix(".s")
    clang(arch, "-O2", "-S", source, "-o", asm)
    suite = Cases()
    vectors(suite, "count_zeros", 1, lambda a: 64 - a.bit_length(), 3)
    vectors(suite, "count_ones", 1, lambda a: 64 - (a ^ U64).bit_length(), 4)
    vectors(suite, "reverse_bytes", 1, lambda a: int.from_bytes(a.to_bytes(8, "little"), "big"), 5)
    vectors(suite, "reverse_word", 1,
            lambda a: signed_bits(int.from_bytes((a & WORD).to_bytes(4, "little"), "big"), 32), 6)
    compare(work, arch, asm, suite)

    rows, suite = [".text", ".set noreorder"], Cases()
    for op, order in (("dsbh", (1, 0, 3, 2, 5, 4, 7, 6)), ("dshd", (6, 7, 4, 5, 2, 3, 0, 1))):
        emit(rows, "case_" + op, ["jr $ra", f"{op} $2,$4"])

        def permute(value):
            data = value.to_bytes(8, "little")
            return int.from_bytes(bytes(data[i] for i in order), "little")

        vectors(suite, "case_" + op, 1, permute, 7)
    asm = work / f"{arch}-byte-permutations.s"
    asm.write_text("\n".join(rows) + "\n")
    compare(work, arch, asm, suite)


def upstream(work):
    ir = llvm_source("Mips/madd-msub.ll", "4d66f0d3f70d0e3f34a567bc9da684e523e5b284e97ffe7bf903dcfb32fb663d")
    # The fixture uses nsw. Keep its original functions and avoid pairs with overflowing signed products.
    fixture = work / "upstream-madd-msub.ll"
    fixture.write_text(ir)
    suite = Cases()
    for operation in ("madd", "msub"):
        for variant in (1, 2, 3, 4, 5) if operation == "msub" else (1, 2, 3, 4):
            name = operation + str(variant)
            wide = variant != 4
            arguments = ("u32", "u32", "u64" if variant == 3 else "u32")

            def results(a, b, c):
                term = product(a, b, variant != 2)
                if variant == 3:
                    c = signed_bits(c, 64)
                elif variant == 2:
                    c &= WORD
                else:
                    c = signed_bits(c & WORD, 32)
                value = c + term if operation == "madd" else term - c if variant == 5 else c - term
                return term, value

            limit = 1 << (63 if wide else 31)
            pairs = [(a, b) for a, b in PAIRS
                     if all(-limit <= value < limit for value in results(a, b, (a ^ (b << 1)) & U64))]
            result_mask = U64 if wide else WORD
            vectors(suite, name, 3, lambda a, b, c: results(a, b, c)[1] & result_mask, 10 + variant,
                    pairs=pairs, arguments=arguments, result="u64" if wide else "u32")
    for arch in ARCHES:
        asm = work / f"{arch}-llvm-madd-msub.s"
        clang(arch, "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
        emitted = asm.read_text()
        if not all(re.search(rf"^\s*{op}\s", emitted, re.MULTILINE) for op in OPERATIONS):
            raise ValueError("LLVM fixture did not produce all four MIPS accumulator instructions")
        compare(work, arch, asm, suite)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="execute LLVM's pinned MIPS madd-msub fixture")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-mips-accumulate-") as directory:
        work = Path(directory)
        for arch in (*ARCHES, "mips64", "mips64el"):
            assembly_cases(work, arch)
        print(f"Passed HI/LO accumulation for both O32 byte orders on {len(DESTINATIONS)} targets and N64 on {len(N64_TARGETS)}.")
        for arch in ("mips64", "mips64el"):
            compiler_bits(work, arch)
        print(f"Passed Clang N64 bit operations in both byte orders on {len(N64_TARGETS)} targets.")
        if options.llvm_upstream:
            upstream(work)
            print("Passed all nine functions from LLVM's pinned madd-msub.ll fixture.")
