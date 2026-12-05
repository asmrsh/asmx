"""Compare RISC-V M-extension integer results with original RV32 and RV64 execution."""

import argparse
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
from urllib.request import urlopen

from a64_muldiv_check import DESTINATIONS, PAIRS, llvm_function, quotient, signed_bits, vectors
from check import TOOL, clang, executable, run
from x86_packed_convert_check import Cases


LLVM_ROOT = ("https://raw.githubusercontent.com/llvm/llvm-project/"
             "98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/")
SOURCES = ("riscv32", "riscv64")
DIVREM = ("div", "divu", "rem", "remu")


def execute(work, arch, asm, suite):
    body = "typedef __UINT32_TYPE__ u32;\n" + suite.harness()
    executable(work, arch, asm.stem + "-original", body, asm)
    flags = [flag for name, signature in suite.signatures.items()
             for flag in ("--signature", f"{name}={signature}")]
    for target in DESTINATIONS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", arch, *flags, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj)


def divrem(op, width, a, b):
    mask = (1 << width) - 1
    a, b = a & mask, b & mask
    signed = not op.endswith("u")
    remainder = op.startswith("rem")
    if b == 0:
        return a if remainder else mask
    result = quotient(width, signed, a, b)
    if remainder:
        if signed:
            a, b = signed_bits(a, width), signed_bits(b, width)
        result = a - result*b
    return result & mask


def high_product(op, width, a, b):
    mask = (1 << width) - 1
    a, b = a & mask, b & mask
    a = signed_bits(a, width) if op != "mulhu" else a
    b = signed_bits(b, width) if op == "mulh" else b
    return ((a*b) >> width) & mask


def handwritten(work, arch):
    suite, rows = Cases(), [".text"]
    width = 32 if arch == "riscv32" else 64
    kind = f"u{width}"

    def add(name, assembly, reference, code):
        rows.extend((f".globl {name}", f"{name}:", *assembly, "ret"))
        vectors(suite, name, 2, reference, code, arguments=(kind, kind), result=kind)

    for index, op in enumerate(DIVREM):
        add(f"test_{op}", [f"{op} a1,a0,a1", "mv a0,a1"], lambda a,b: divrem(op, width, a,b), 1 + index)
    for index, op in enumerate(("mulh", "mulhu", "mulhsu")):
        add(f"test_{op}", [f"{op} a0,a0,a1"], lambda a,b: high_product(op,width,a,b), 5 + index)
    if width == 64:
        for index, op in enumerate(DIVREM):
            add(f"test_{op}w", [f"{op}w a0,a0,a1"],
                lambda a,b: signed_bits(divrem(op,32,a,b),32), 8 + index)
        add("test_mulw", ["mulw a0,a0,a1"], lambda a,b: signed_bits((a*b)&0xffffffff,32), 12)

    add("test_zero_dest", ["div zero,a1,a0", "mulhsu zero,a1,a0", "rem a0,a0,zero"], lambda a,b: a & ((1<<width)-1), 13)
    asm = work / f"{arch}-m.s"
    asm.write_text("\n".join(rows) + "\n")
    execute(work, arch, asm, suite)


def compiler(work, arch):
    fixture = work / f"{arch}-clang.c"
    high = """
typedef unsigned __int128 Wide;
typedef __int128 SignedWide;
""" if arch == "riscv64" else """
typedef unsigned long long Wide;
typedef long long SignedWide;
"""
    fixture.write_text("""
typedef unsigned long U;
typedef long S;
""" + high + """
U calc_u(U a,U b){ return a/b+a%b; }
U calc_s(S a,S b){ return (U)(a/b)-(U)(a%b); }
U high_u(U a,U b){ return ((Wide)a*b)>>(8*sizeof(U)); }
U high_s(S a,S b){ return ((SignedWide)a*b)>>(8*sizeof(U)); }
U high_mixed(S a,U b){ return ((SignedWide)a*b)>>(8*sizeof(U)); }
""")
    suite = Cases()
    width = 32 if arch == "riscv32" else 64
    mask = (1 << width) - 1
    kind = f"u{width}"
    cases = {
        "calc_u": (lambda a,b: (divrem("divu",width,a,b)+divrem("remu",width,a,b)) & mask,
                   [(a,b) for a,b in PAIRS if b&mask]),
        "calc_s": (lambda a,b: (divrem("div",width,a,b)-divrem("rem",width,a,b)) & mask,
                   [(a,b) for a,b in PAIRS if b&mask and not (a&mask==1<<(width-1) and b&mask==mask)]),
        "high_u": (lambda a,b: high_product("mulhu",width,a,b), PAIRS),
        "high_s": (lambda a,b: high_product("mulh",width,a,b), PAIRS),
        "high_mixed": (lambda a,b: high_product("mulhsu",width,a,b), PAIRS),
    }
    for name, (reference, pairs) in cases.items():
        vectors(suite, name, 2, reference, 15, pairs=pairs, arguments=(kind, kind), result=kind)
    for opt in ("-O0", "-O2"):
        asm = work / f"{arch}-clang{opt}.s"
        clang(arch, opt, "-ffreestanding", "-S", fixture, "-o", asm)
        execute(work, arch, asm, suite)


def llvm_source(filename, digest):
    with urlopen(LLVM_ROOT + filename, timeout=30) as response:
        data = response.read()
    if sha256(data).hexdigest() != digest:
        raise ValueError(f"unexpected digest for LLVM's {filename}")
    return data.decode()


def upstream(work):
    mul = llvm_source("mul.ll", "7154c9eb6f9da7bb0405e4f4c0d7a77ef98a952dc2401562a5f1d1a64b5a97e2")
    div = llvm_source("div.ll", "132d59628847630bb358231645308ff0402d4b42b9bcadeea09125f585031726")
    rem = llvm_source("rem.ll", "58574795b72a91a4b6c29e1a68984f3debfe97b3ccc250635a4efb48e39f90ea")
    for arch in SOURCES:
        suite, ir = Cases(), []
        for width in ((32,) if arch == "riscv32" else (32, 64)):
            mask = (1 << width) - 1
            kind = f"u{width}"
            suffix = "64" if width == 64 else ""
            for op in DIVREM:
                name = ("u" if op.endswith("u") else "s") + op[:3] + suffix
                ir.append(llvm_function(rem if op.startswith("rem") else div, name))
                pairs = [(a,b) for a,b in PAIRS if b&mask and
                         (op.endswith("u") or not (a&mask==1<<(width-1) and b&mask==mask))]
                vectors(suite, name, 2, lambda a,b: divrem(op,width,a,b), 25,
                        pairs=pairs, arguments=(kind,kind), result=kind)
            products = (("mulh", "mulhs"), ("mulhu", "mulhu"), ("mulhsu", "mulhsu"))
            if width == 64:
                products = (("mulhsu", "mulhsu_i64"),)
            for op, filename in products:
                # Use the platform C ABI for the harness's 32-bit arguments.
                ir.append(llvm_function(mul, filename).replace("zeroext ", ""))
                # LLVM's mixed fixtures put the unsigned input first.
                def reference(a, b):
                    if op == "mulhsu":
                        a, b = b, a
                    return high_product(op, width, a, b)

                vectors(suite, filename, 2, reference, 26, arguments=(kind, kind), result=kind)

        fixture = work / f"{arch}-llvm-m.ll"
        fixture.write_text("\n".join(ir) + "\n")
        asm = fixture.with_suffix(".s")
        clang(arch, "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
        execute(work, arch, asm, suite)
        print(f"Passed {len(suite.signatures)} pinned LLVM {arch} mul/div/rem fixtures across {len(DESTINATIONS)} targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM RISC-V M-extension fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-rv-muldiv-") as temp:
        work = Path(temp)
        for arch in SOURCES:
            handwritten(work, arch)
            compiler(work, arch)
        print(f"Passed RV32 and RV64 M-extension results across {len(DESTINATIONS)} targets.")
        if options.llvm_upstream:
            upstream(work)
