#!/usr/bin/env python3
"""Verify the 32-bit big-endian SPARC ABI with QEMU and GNU ld."""

import argparse
from pathlib import Path
from shutil import which
import struct
from tempfile import TemporaryDirectory

from check import ROOT, TOOL, clang, executable, run

PORTABLE = """
.extern combine(a:u32,b:u32,c:u32,d:u32,e:u32,f:u32,g:u32,h:u32) -> u32
.func bridge(a:u32,b:u32,c:u32,d:u32,e:u32,f:u32,g:u32,h:u32) -> u32
    call result, combine, h, g, f, e, d, c, b, a
    add result, result, h
    ret result
.func read_byte(p:ptr) -> u32
    load8 value, p, 3
    ret value
.func float_add(a:f32,b:f64) -> f64
    fpext.f64 x, a
    fadd.f64 result, x, b
    ret result
"""

NATIVE = """
.text
.globl divide
divide:
    retl
    udivx %o0,%o1,%o0
.globl seven
seven:
    ldx [%sp+2223],%o5
    retl
    add %o0,%o5,%o0
"""

HARNESS = """
typedef __UINT32_TYPE__ u32;
u64 mix(u64,u64),divide(u64,u64),seven(u64,u64,u64,u64,u64,u64,u64);
u32 bridge(u32,u32,u32,u32,u32,u32,u32,u32),read_byte(const void*);
double float_add(float,double);
u32 combine(u32 a,u32 b,u32 c,u32 d,u32 e,u32 f,u32 g,u32 h) {
    return a+2*b+3*c+4*d+5*e+6*f+7*g+8*h;
}
static int check(void) {
    const unsigned char memory[4]={1,2,3,187};
    for(unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[(i+3)%COUNT];
        if(mix(a,b)!=((a*b)^a)) return 1;
    }
    if(bridge(1,4,9,16,25,36,49,64)!=604) return 2;
    if(read_byte(memory)!=187 || float_add(-2.25f,8.125)!=5.875) return 3;
    if(divide(0xfedcba9876543210ULL,0x123456787ULL)!=0xe0000002ULL) return 4;
    if(seven(0xfedc000000001234ULL,2,3,4,5,6,0x1c000005698ULL)!=0xfedc01c0000068ccULL) return 5;
    return 0;
}
"""


def verify_elf(path):
    data = path.read_bytes()
    if data[:7] != b"\x7fELF\x01\x02\x01" or struct.unpack_from(">H", data, 18)[0] != 2:
        raise AssertionError(f"expected 32-bit big-endian SPARC ELF: {path}")


def exercise(work, linker):
    portable = work / "typed.pa"
    portable.write_text(PORTABLE)
    native = work / "v9.s"
    native.write_text(NATIVE)
    mix, typed, translated = (work / name for name in ("mix.o", "typed.o", "v9.o"))
    run(TOOL, ROOT / "examples/mix.pa", "--target", "sparc", "--emit", "obj", "-o", mix)
    run(TOOL, portable, "--target", "sparc-linux-gnu", "--march", "v8", "--emit", "obj", "-o", typed)
    run(TOOL, native, "--from", "sparcv9", "--target", "sparc", "--emit", "obj", "-o", translated,
        "--signature", "divide=2", "--signature", "seven=7")
    assembly = work / "mix.s"
    reassembled = work / "mix-assembled.o"
    run(TOOL, ROOT / "examples/mix.pa", "--target", "sparc", "-o", assembly)
    clang("sparc", "-c", assembly, "-o", reassembled)
    for artifact in (mix, typed, translated, reassembled):
        verify_elf(artifact)
    executable(work, "sparc", "sparc32-output", HARNESS, reassembled, typed, translated, linker=linker)
    verify_elf(work / "sparc32-output")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sparc-linker", default=which("sparc64-linux-gnu-ld") or which("sparc-linux-gnu-ld"),
                        help="GNU ld with elf32_sparc emulation")
    options = parser.parse_args()
    if not options.sparc_linker:
        parser.error("SPARC32 execution requires a GNU linker with elf32_sparc emulation")
    with TemporaryDirectory(prefix="asmx-sparc32-") as directory:
        exercise(Path(directory), options.sparc_linker)
    print("Passed SPARC32 ELF output and ABI execution under qemu-sparc.")
