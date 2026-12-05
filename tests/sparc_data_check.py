"""Compare SPARC V9 ELF data and relocations with original and translated code."""

import argparse
from pathlib import Path
import resource
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, run
from power_s390_muldiv_check import llvm_source
from sparc_check import SPARC, TARGETS, translate


COMPILER_SOURCE = """
typedef __UINT64_TYPE__ U;
extern U ext;
U count=33;
static const U table[4]={4,13,71,299};
static U total;
U update(U a){count+=a;return count^ext;}
U lookup(U i){total+=ext;return table[i%4]+total;}
const U *address(U i){return table+i;}
double add_const(double x){return x+0.375;}
U *addr_external(void){return &ext;}
"""
HARNESS = """
u64 update(u64),lookup(u64);
const unsigned char *address(u64);
unsigned char *addr_external(void);
double add_const(double);
_Alignas(8) unsigned char ext[8]={0,0,0,0,0,0,0,5};
extern unsigned char count[8];
static int check(void) {
    if (addr_external()!=ext || count[7]!=33) return 1;
    if (update(3)!=(36^5) || count[7]!=36 || lookup(1)!=18) return 2;
    ext[7]=17;
    if (update(10)!=(46^17) || count[7]!=46 || lookup(2)!=93) return 3;
    const unsigned char *first=address(0), *fourth=address(3);
    if (fourth!=first+24 || first[7]!=4 || fourth[6]!=1 || fourth[7]!=43) return 4;
    if (add_const(2.25)!=2.625) return 5;
    return 0;
}
"""
SIGNATURES = {
    "update": "1", "lookup": "1", "address": "ptr(u64)", "add_const": "f64(f64,f64)", "addr_external": "ptr()",
}
BIG_ENDIAN_64 = (SPARC, "mips64", "powerpc64", "s390x")


def compiler(work, mode, optimization):
    source = work / f"sparc-data-{mode}-{optimization}.c"
    source.write_text(COMPILER_SOURCE)
    asm = source.with_suffix(".s")
    original = source.with_suffix(".o")
    pic = mode == "pic"
    flags = ["-fPIC"] if pic else ["-fno-pic", f"-mcmodel={mode}"]
    clang(SPARC, f"-{optimization}", *flags, "-S", source, "-o", asm)
    if mode == "large":
        # The GNU 64-bit sequence can spell the lower-half sethi as %lm.
        asm.write_text(asm.read_text().replace("%hi(", "%lm("))
    clang(SPARC, "-fPIC" if pic else "-fno-pic", "-c", asm, "-o", original)
    translate(work, asm, SIGNATURES, HARNESS, ("--extern-data", "ext"), original=original)
    if pic:
        shared = work / f"{source.stem}.so"
        run("ld.lld", "-shared", work / f"{asm.stem}-{SPARC}.o", "-o", shared)
        dynamic = subprocess.check_output(("llvm-readelf", "-d", shared), text=True)
        if "TEXTREL" in dynamic:
            raise ValueError("translated SPARC shared library uses text relocations")
    if optimization == "O2" and mode in {"pic", "medium"}:
        # Re-import the assembler and alias syntax emitted by the destination backend.
        emitted = asm.with_stem(asm.stem + "-roundtrip")
        options = [part for name, sig in SIGNATURES.items() for part in ("--signature", f"{name}={sig}")]
        run(TOOL, asm, "--from", SPARC, *options, "--extern-data", "ext", "--target", SPARC, "-o", emitted)
        obj = emitted.with_suffix(".o")
        clang(SPARC, "-fPIC" if pic else "-fno-pic", "-c", emitted, "-o", obj)
        translate(work, emitted, SIGNATURES, HARNESS, ("--extern-data", "ext"),
                  targets=("x86_64", "aarch64", SPARC), original=obj)


def pointer_initializers(work):
    asm = work / "sparc-data-pointers.s"
    asm.write_text("""
.text
.globl call_ptr
call_ptr:
    save %sp,-176,%sp
    sethi %h44(callback),%i1
    stx %i1,[%fp+2039]
    ldx [%fp+2039],%i1
    add %i1,%m44(callback),%i1
    sllx %i1,12,%i1
    ldx [%i1+%l44(callback)],%i1
    call %i1
    mov %i0,%o0
    ret
    restore %o0,1,%o0
.globl dereference
dereference:
    sethi %h44(pointer),%o0
    add %o0,%m44(pointer),%o0
    sllx %o0,12,%o0
    ldx [%o0+%l44(pointer)],%o0
    retl
    ldx [%o0],%o0
.data
.p2align 3
.type callback,@object
callback:
    .xword callback_square
.size callback,8
.type pointer,@object
pointer:
    .xword external_bytes+8
.size pointer,8
""")
    [call] = [i for i, line in enumerate(asm.read_text().splitlines(), 1) if "call %i1" in line]
    signatures = {"dereference": "0", "call_ptr": "1"}
    options = ("--extern", "callback_square=1", "--extern-data", "external_bytes", "--indirect", f"{call}=1")
    translate(work, asm, signatures, """
u64 dereference(void),call_ptr(u64);
u64 callback_square(u64 x){return x*x;}
_Alignas(8) unsigned char external_bytes[16]={0,0,0,0,0,0,0,0, 0x81,0x23,0x45,0x67,0x89,0xab,0xcd,0xef};
static int check(void){return dereference()!=0x8123456789abcdefULL || call_ptr(7)!=50;}
""", options, BIG_ENDIAN_64)
    result = subprocess.run((TOOL, asm, "--from", SPARC, "--signature", "dereference=0", "--signature", "call_ptr=1",
                             *options, "--target", "x86_64", "--emit", "obj", "-o", work / "bad-pointer.o"),
                            capture_output=True, text=True)
    if not result.returncode or "64-bit big-endian target" not in result.stderr:
        raise AssertionError(result.stderr)


def rejects(work):
    asm = work / "sparc-reloc-reject.s"
    data = """
.data
.p2align 3
first:
    .xword 1
second:
    .xword 2
"""
    for body, reason in (
        ("sethi %h44(first),%o1\nadd %o1,%m44(second),%o1\nretl\nnop", "no matching high part"),
        ("sethi %h44(first),%o1\nadd %o1,%m44(first),%o1\nsllx %o1,11,%o1\nretl\nldx [%o1+%l44(first)],%o0",
         "no matching high part"),
        ("sethi %hi(first),%o1\nretl\nmov %o1,%o0", "read of undefined register"),
        ("save %sp,-128,%sp\n.Lpc:\nrd %pc,%o7\n.Lhi:\n"
         "sethi %hi(_GLOBAL_OFFSET_TABLE_+(.Lpc-.Lpc)),%i0\nret\nrestore", "must name its own instruction"),
    ):
        asm.write_text(".text\n.globl bad\nbad:\n" + body + "\n" + data)
        result = subprocess.run((TOOL, asm, "--from", SPARC, "--signature", "bad=0", "--emit", "ir"),
                                capture_output=True, text=True)
        if not result.returncode or reason not in result.stderr:
            raise AssertionError(result.stderr)


def upstream(work):
    source = work / "sparc-llvm-relocs.ll"
    source.write_text(llvm_source("SPARC/obj-relocs.ll", "443071bc3698890c97ec3dfd0eac313b43c27095e9bfc6f024360fe7c8ce52b2"))
    for mode in ("-fno-pic", "-fPIC"):
        asm = work / f"sparc-llvm-relocs-{mode[2:]}.s"
        original = asm.with_suffix(".o")
        clang(SPARC, "-O2", "-S", "-Wno-override-module", mode, source, "-o", asm)
        clang(SPARC, mode, "-c", asm, "-o", original)
        translate(work, asm, {"foo": "1"}, """
u64 foo(u64);
u64 bar(const unsigned char *str,u64 v){return (str[0]=='h' && str[4]=='o' && str[5]==0) ? v+17 : 0;}
static int check(void){return foo(41)!=58 || foo(51)!=68;}
""", ("--extern", "bar=u64(ptr,u64)"), original=original)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="execute the pinned LLVM object-relocation fixture")
    options = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc-data-") as directory:
        work = Path(directory)
        for mode, optimization in (("small", "O2"), ("medium", "O0"), ("medium", "O2"), ("large", "O2"),
                                   ("pic", "O0"), ("pic", "O2")):
            compiler(work, mode, optimization)
        print(f"Passed SPARC V9 Clang static and PIC data on {len(TARGETS)} targets.")
        pointer_initializers(work)
        rejects(work)
        print(f"Passed pointer initializers on {len(BIG_ENDIAN_64)} big-endian targets and relocation rejection.")
        if options.llvm_upstream:
            upstream(work)
            print("Passed the LLVM SPARC object-relocation fixture as static code and PIC.")
