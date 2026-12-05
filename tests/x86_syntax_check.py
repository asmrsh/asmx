#!/usr/bin/env python3
"""Execute GNU Intel-syntax x86 input and assembly round trips across ISAs."""

import argparse
from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from i386_check import BASE, DESTINATIONS, HARNESS as I386_HARNESS, SIGNATURES as I386_SIGNATURES, SOURCE as I386_SOURCE
from i386_tls_check import HARNESS as TLS_HARNESS, OPTIONS as TLS_OPTIONS, SOURCE as TLS_SOURCE, target_run
from sparc_check import TARGETS
from x86_avx_float_check import llvm_source

X64_SOURCE = """
typedef __UINT64_TYPE__ U;
extern U external(U,U,U,U,U,U,U,U);
U callback(U (*fn)(U), U n) { return fn(n)+3; }
U invoke(U a,U b,U c,U d,U e,U f,U g,U h) {
    volatile U value = a+b;
    return value+external(a,b,c,d,e,f,g,h);
}
U mix(U a,U b) { return (a*b) ^ (a+b); }
"""
X64_CONTRACTS = {"callback": "u64(ptr,u64)", "invoke": "8", "mix": "2"}
X64_HARNESS = """
u64 callback(u64(*)(u64),u64),invoke(u64,u64,u64,u64,u64,u64,u64,u64),mix(u64,u64);
u64 external(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h) {
    return a*b+c*d+e*f+17*g+11*h;
}
static u64 cube(u64 a) { return a*a*a; }
static int check(void) {
    for(unsigned i=0; i<COUNT; ++i) {
        u64 a=vectors[i], b=vectors[(i+5)%COUNT];
        if(callback(cube,a)!=cube(a)+3) return 1;
        if(invoke(a,b,3,4,a,b,a,b)!=a+b+external(a,b,3,4,a,b,a,b)) return 2;
        if(mix(a,b)!=((a*b)^(a+b))) return 3;
    }
    return 0;
}
"""
MIXED = r"""
.intel_syntax noprefix
.text
.globl invoke_macro
.type invoke_macro,@function
.macro invoke register
    call \register
.endm
invoke_macro: sub rsp, 8
    mov rax,rdi; mov rdi,rsi
    invoke rax
.att_syntax prefix
    addq $8,%rsp
.intel_syntax noprefix
    ret
.size invoke_macro, .-invoke_macro
.globl dispatch
.type dispatch,@function
dispatch:
    cmp rdi,2
    ja .Ldefault
    jmp QWORD PTR [.Lcases+rdi*8]
.Lzero: mov rax,QWORD PTR [rip + blob]; ret
.Lone: mov rax,QWORD PTR [rip + blob + 8]; ret
.Ltwo: mov rax,4; ret
.Ldefault: xor eax,eax; ret
.size dispatch,.-dispatch
.section .rodata,"a",@progbits
.p2align 3
.Lcases:
    .quad .Lzero,.Lone,.Ltwo
.globl blob
.type blob,@object
blob:
    .quad 0x12345678,0x1234567812345678
.size blob,.-blob
"""
MIXED_HARNESS = """
u64 invoke_macro(u64(*fn)(u64),u64),dispatch(u64);
static u64 fn(u64 n) { return n*331+17; }
static int check(void) {
    if(dispatch(0)!=0x12345678 || dispatch(1)!=0x1234567812345678ULL
       || dispatch(2)!=4 || dispatch(3)!=0 || dispatch(~(u64)0)!=0) return 1;
    for(unsigned i=0;i<COUNT;i++) if(invoke_macro(fn,vectors[i])!=fn(vectors[i])) return 2;
    return 0;
}
"""


def options(signatures):
    return [part for name, kind in signatures.items() for part in ("--signature", f"{name}={kind}")]


def translate(work, arch, asm, contracts, harness, targets, extra=(), low_address=False):
    flags = (BASE,) if low_address else ()
    executable(work, arch, asm.stem + "-original", harness, asm, *flags)
    for target in targets:
        artifact = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", arch, *options(contracts), *extra, "--target", target, "--emit", "obj", "-o", artifact)
        runner = ("qemu-arm", "-cpu", "cortex-a15") if target == "armv7" else None
        cpu = ("-mcpu=cortex-a15",) if target == "armv7" else ()
        executable(work, target, artifact.stem, harness, artifact, *flags, *cpu, runner=runner)


def callback_options(asm, width):
    call, = (line for line, text in enumerate(asm.read_text().splitlines(), 1)
             if re.match(rf"\s*call\s+(?:{width}word ptr\b|[re](?:[abcd]x|[sb]p|[sd]i|\d+)\b)", text))
    return "--indirect", f"{call}={'1' if width == 'q' else '2'}"


def compiler(work):
    for arch, source, signatures, harness, targets in (
        ("x86_64", X64_SOURCE, X64_CONTRACTS, X64_HARNESS, TARGETS),
        ("i386", I386_SOURCE, I386_SIGNATURES, I386_HARNESS, DESTINATIONS),
    ):
        i386 = arch == "i386"
        c_file = work / f"{arch}.c"
        c_file.write_text(source)
        externals = ("--extern", "helper=3", "--extern", "wider=u64(u64,u32,u64)") if i386 else ("--extern", "external=8")
        for opt in ("O0", "O2"):
            asm = work / f"{arch}-{opt}.s"
            clang(arch, f"-{opt}", "-masm=intel", "-fno-vectorize", "-fno-unroll-loops", "-S", c_file, "-o", asm)
            extra = (*externals, *callback_options(asm, "d" if i386 else "q"))
            translate(work, arch, asm, signatures, harness, targets, extra, low_address=i386)
        rebuilt = work / f"{arch}-reassembled.s"
        run(TOOL, asm, "--from", arch, *options(signatures), *extra, "--target", arch, "--x86-output-syntax", "intel",
            "-o", rebuilt)
        if ".intel_syntax noprefix" not in rebuilt.read_text():
            raise AssertionError("expected Intel assembly output")
        extra = (*externals, *callback_options(rebuilt, "d" if i386 else "q"))
        translate(work, arch, rebuilt, signatures, harness, ("x86_64", "aarch64"), extra, low_address=i386)


def handwritten(work):
    asm = work / "mixed.s"
    asm.write_text(MIXED)
    call = next(line for line, code in enumerate(MIXED.splitlines(), 1) if code.strip() == "invoke rax")
    translate(work, "x86_64", asm, {"invoke_macro": "u64(ptr,u64)", "dispatch": "1"},
              MIXED_HARNESS, TARGETS, ("--indirect", f"{call}=1"))

    bare = work / "directive-free.s"
    bare.write_text(".text\n.globl mix\nmix: mov rax,rdi; imul rax,rsi\nadd rdi,rsi\nxor rax,rdi\nret\n")
    run(TOOL, bare, "--from", "x86_64", "--x86-syntax", "intel", "--signature", "mix=2",
        "--target", "aarch64", "--emit", "obj", "-o", work / "directive-free.o")
    executable(work, "aarch64", "directive-free", """
u64 mix(u64,u64);
static int check(void) {return mix(7,13)!=((7*13)^(7+13));}
""", work / "directive-free.o")


def diagnostics(work):
    asm = work / "diagnostic.s"
    for code, expected, contracts in (
        ("cpuid\n    ret", "line 5: unsupported", ()),
        ("bogus_opcode\n    ret", "line 5:", ()),
        ("call rdi; call rsi\n    ret", "--indirect on line 5 matches multiple", ("--indirect", "5=1")),
    ):
        asm.write_text(f".intel_syntax noprefix\n.text\n.globl bad\nbad:\n    {code}\n")
        result = subprocess.run([TOOL, asm, "--from", "x86_64", "--args", "2", "--emit", "ir", *contracts],
                                capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)

    asm.write_text(MIXED)
    call = next(line for line, code in enumerate(MIXED.splitlines(), 1) if code.strip() == "invoke rax")
    jump = next(line for line, code in enumerate(MIXED.splitlines(), 1) if "jmp QWORD PTR" in code)
    result = subprocess.run([TOOL, asm, "--from", "x86_64", "--signature", "invoke_macro=u64(ptr,u64)",
                             "--signature", "dispatch=1", "--indirect", f"{call}=1", "--indirect", f"{jump}=1",
                             "--emit", "ir"], capture_output=True, text=True)
    if result.returncode == 0 or f"line(s) {jump}" not in result.stderr:
        raise AssertionError(result.stderr)


def tls(work):
    source, harness = work / "tls.c", work / "tls-harness.c"
    source.write_text(TLS_SOURCE)
    harness.write_text(TLS_HARNESS)
    for model in ("local-exec", "initial-exec", "local-dynamic", "global-dynamic"):
        asm, original = work / f"{model}.s", work / f"{model}-original.o"
        clang("x86_64", "-O2", "-fPIC", "-masm=intel", f"-ftls-model={model}", "-S", source, "-o", asm)
        clang("x86_64", "-c", asm, "-o", original)
        target_run(work, model + "-original", "x86_64", harness, original)
        for target in ("x86_64", "aarch64", "sparcv9"):
            obj = work / f"{model}-{target}.o"
            run(TOOL, asm, "--from", "x86_64", *TLS_OPTIONS, "--target", target, "--emit", "obj", "-o", obj)
            if target == "x86_64":
                target_run(work, model, target, harness, obj)


def upstream(work):
    source = llvm_source("divrem", "b2422a21f46f13cfe48ebd3ed9409ed09c5bd7bc7165a42f80bed541c0c52ee7",
                         filename="divrem.ll")
    snippet, = re.findall(r"^define void @ui64\([^\n]+\{\n.*?^}", source, re.M | re.S)
    path = work / "divrem.ll"
    path.write_text(snippet + "\n")
    asm = path.with_suffix(".s")
    clang("x86_64", "-O2", "-masm=intel", "-Wno-override-module", "-S", path, "-o", asm)
    translate(work, "x86_64", asm, {"ui64": "void(u64,u64,ptr,ptr)"}, """
void ui64(u64,u64,void*,void*);
static u64 decode(const unsigned char *p) {
    u64 n=0;
    for(int i=7;i>=0;i--) n=(n<<8)|p[i];
    return n;
}
static int check(void) {
    unsigned char q[8],r[8];
    ui64(0xfedcba9876543210ULL,0x123456787ULL,q,r);
    return decode(q)!=0xe0000002ULL || decode(r)!=0xfc96302ULL;
}
""", TARGETS)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="run the pinned LLVM division and remainder fixture")
    config = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-x86-syntax-") as directory:
        work = Path(directory)
        compiler(work)
        handwritten(work)
        diagnostics(work)
        tls(work)
        if config.llvm_upstream:
            upstream(work)
    print("Passed Intel syntax execution for x86-64 and i386, including compiler output and assembly round trips.")
