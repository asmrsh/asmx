"""Run Clang-generated guarded jump tables across the native translation matrix."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import ARCHES, TOOL, UPSTREAM, clang, executable, run


START = 3
CASES = tuple(i for i in range(24) if i not in {7, 17})
Z_TARGETS = (*ARCHES, "s390x", "loongarch64", "powerpc64", "powerpc64le")


def switch_matrix(work):
    source = work / "switch.c"
    provider = work / "cases.c"
    declarations = "\n".join(f"extern U case_{i}(U);" for i in CASES)
    arms = "\n".join(f"case {START + i}: return case_{i}(n);" for i in CASES)
    reverse = "\n".join(f"case {START + 23 - i}: return case_{i}(n);" for i in CASES)
    source.write_text(f"""
typedef unsigned long U;
{declarations}
U dispatch(U i, U n) {{
    switch ((unsigned)i) {{
        {arms}
        default: return n ^ 91;
    }}
}}
U dispatch_reverse(U i, U n) {{
    switch ((unsigned)i) {{
        {reverse}
        default: return n ^ 117;
    }}
}}
""")
    provider.write_text("typedef unsigned long U;\n" + "\n".join(
        f"U case_{i}(U n) {{ return (n ^ {i + 49}UL) + {i * 17}UL; }}" for i in CASES
    ))
    baseline = """
u64 dispatch(u64, u64);
u64 dispatch_reverse(u64, u64);
static int check(void) {
    for (u64 i = 0; i < COUNT + 48; ++i) {
        u64 selector = i < 48 ? i : vectors[i - 48];
        unsigned key = (unsigned)selector - 3;
        for (u64 j = 0; j < COUNT; ++j) {
            u64 n = vectors[j], result = n ^ 91;
            if (key < 24 && key != 7 && key != 17)
                result = (n ^ (key + 49)) + key * 17;
            if (dispatch(selector, n) != result || dispatch(selector ^ (1UL << 55), n) != result)
                return 1;
            unsigned reversed = 23 - key;
            result = n ^ 117;
            if (reversed < 24 && reversed != 7 && reversed != 17)
                result = (n ^ (reversed + 49)) + reversed * 17;
            if (dispatch_reverse(selector, n) != result)
                return 2;
        }
    }
    return 0;
}
"""
    targets = Z_TARGETS
    libraries = {}
    for target in targets:
        libraries[target] = work / f"cases-{target}.o"
        clang(target, "-O2", "-c", provider, "-o", libraries[target])
    cases = (
        ("x86_64", "relative", ("-fPIC",), r"\.long\s+\.LBB"),
        ("x86_64", "absolute", ("-fno-pic", "-fno-pie"), r"\.quad\s+\.LBB"),
        ("aarch64", "compact", ("-fPIC",), r"\.byte\s+\(\.LBB"),
        ("aarch64", "word", ("-fPIC", "-mllvm", "-aarch64-enable-compress-jump-tables=false"), r"\.word\s+\.LBB"),
        ("riscv64", "relative", ("-fPIC",), r"\.word\s+\.LBB"),
        ("s390x", "relative-O0", ("-O0", "-fPIC"), r"\.long\s+\.LBB"),
        ("s390x", "relative-O2", ("-fPIC",), r"\.long\s+\.LBB"),
        ("s390x", "absolute-O0", ("-O0", "-fno-pic", "-fno-pie"), r"\.quad\s+\.LBB"),
        ("s390x", "absolute-O2", ("-fno-pic", "-fno-pie"), r"\.quad\s+\.LBB"),
    )
    externals = [arg for case in CASES for arg in ("--extern", f"case_{case}=1")]
    signatures = ("--signature", "dispatch=2", "--signature", "dispatch_reverse=2")
    for arch, kind, options, encoding in cases:
        assembly = work / f"{arch}-{kind}.s"
        clang(arch, "-S", "-O2", *options, source, "-o", assembly)
        if not re.search(encoding, assembly.read_text()):
            raise RuntimeError(f"{arch}/{kind}: expected the compiler to generate a jump table")
        executable(work, arch, f"original-{arch}-{kind}", baseline, assembly, libraries[arch])
        ir = subprocess.check_output([TOOL, assembly, "--from", arch, *signatures, *externals, "--emit", "ir"], text=True)
        if ir.count("switch i64 ") != 2:
            raise RuntimeError(f"{arch}/{kind}: expected two translated switches")
        for target in targets if arch == "s390x" else targets[:4]:
            artifact = work / f"switch-{arch}-{kind}-{target}.o"
            run(TOOL, assembly, "--from", arch, *signatures, *externals,
                "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", artifact)
            executable(work, target, f"switch-{arch}-{kind}-{target}", baseline, artifact, libraries[target])


def s390_relative64(work):
    assembly = """
.text
.globl branch_word
branch_word:
    clgijh %r2,1,.Ldefault
    sllg %r1,%r2,3
    larl %r3,.Ltable
    ag %r3,0(%r1,%r3)
    br %r3
.Lfirst:
    lgr %r2,%r1
    aghi %r2,11
    br %r14
.Lsecond:
    lgr %r2,%r1
    aghi %r2,13
    br %r14
.Ldefault:
    lghi %r2,17
    br %r14
.section .rodata,"a",@progbits
.p2align 3
.Ltable:
    .quad .Lfirst-.Ltable,.Lsecond-.Ltable
"""
    asm = work / "s390-relative64.s"
    asm.write_text(assembly)
    harness = """
u64 branch_word(u64);
static int check(void){
    return branch_word(0)!=11 || branch_word(1)!=21 || branch_word(2)!=17 || branch_word(-1)!=17;
}
"""
    args = ("--from", "s390x", "--signature", "branch_word=1")
    executable(work, "s390x", "original-s390-relative64", harness, asm)
    for target in (*ARCHES, "s390x"):
        obj = work / f"s390-relative64-{target}.o"
        run(TOOL, asm, *args, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, target, obj.stem, harness, obj)

    invalid = work / "invalid-systemz-jump.s"
    for text, diagnostic in (
        (assembly.replace("clgijh %r2,", "clgijh %r1,"), "matching unsigned bounds check"),
        (assembly.replace("clgijh %r2,1", "clgijh %r2,2"), "matching unsigned bounds check"),
        (assembly.replace("    sllg", ".Lbypass:\n    sllg"), "matching unsigned bounds check"),
        (assembly.replace("    sllg", ".Lbypass:\n    llgfr %r2,%r2\n    sllg")
         .replace(".Ldefault:\n    lghi %r2,17", ".Ldefault:\n    j .Lbypass"), "matching unsigned bounds check"),
        (assembly.replace("    clgijh %r2,1,.Ldefault", """
    lgr %r11,%r2
    stg %r2,0(%r11)
    clgfi %r2,1
    jh .Ldefault
    lg %r2,0(%r11)"""), "no matching source frame pointer for r11"),
        (assembly.replace("    clgijh %r2,1,.Ldefault", """
    aghi %r15,-16
    stg %r2,0(%r15)
    clgfi %r2,1
    st %r3,4(%r15)
    jh .Ldefault
    lg %r2,0(%r15)"""), "matching unsigned bounds check"),
        (assembly.replace(".Ltable:\n", ".Lalias:\n.Ltable:\n"), "overlaps a translated jump table"),
        (assembly.replace("    lgr %r2,%r1", "    lgr %r2,%r3"), "undefined register r3"),
        (assembly.replace("larl %r3", "larl %r14").replace("ag %r3,0(%r1,%r3)", "ag %r14,0(%r1,%r14)")
         .replace("br %r3", "br %r14"), "return without restoring the source link register"),
        (assembly + '\n.data\n.globl pointer\npointer:\n.quad .Ltable\n', "exposes the storage of a translated jump table"),
    ):
        invalid.write_text(text)
        result = subprocess.run([TOOL, invalid, *args, "--emit", "ir"], capture_output=True, text=True)
        if result.returncode != 1 or result.stdout or diagnostic not in result.stderr:
            raise AssertionError(result.stderr)


def upstream_systemz(work):
    source = work / "branch-05.ll"
    with urlopen(f"{UPSTREAM.rsplit('/', 2)[0]}/SystemZ/branch-05.ll", timeout=30) as response:
        data = response.read()
    if sha256(data).hexdigest() != "6af743e3d4340a36c924c09bbdf92638c0e3ff962d0dd895560821ded455016a":
        raise AssertionError("unexpected LLVM SystemZ branch-05 fixture")
    source.write_bytes(data)
    harness = """
unsigned f1(unsigned,unsigned,unsigned);
static int check(void){
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<COUNT;j++){
        unsigned a=vectors[i], b=vectors[j];
        const unsigned expected[]={a,a+b,a-b,a&b,a|b,a^b,a*b};
        for(unsigned op=0;op<7;op++) if(f1(a,b,op)!=expected[op]) return 1;
        if(f1(a,b,7)!=a || f1(a,b,0xffffffffU)!=a) return 2;
    }
    return 0;
}
"""
    options = ("--from", "s390x", "--signature", "f1=u32(u32,u32,u32)")
    for opt in ("-O0", "-O2"):
        for mode in ("-fPIC", "-fno-pic"):
            asm = work / f"systemz-llvm{opt}{mode}.s"
            clang("s390x", "-Wno-override-module", opt, mode, "-S", source, "-o", asm)
            ir = subprocess.check_output([TOOL, asm, *options, "--emit", "ir"], text=True)
            if ir.count("switch i64 ") != 1:
                raise AssertionError(f"{asm.name} did not exercise a jump table")
            executable(work, "s390x", asm.stem + "-original", harness, asm)
            for target in Z_TARGETS:
                obj = work / f"{asm.stem}-{target}.o"
                run(TOOL, asm, *options, "--target", target, "--emit", "obj", "-o", obj)
                executable(work, target, obj.stem, harness, obj)


def compact_halfwords(work):
    source = work / "compact-halfwords.s"
    source.write_text("""
.text
.globl compact
.type compact,%function
compact:
    cmp x0, #1
    b.hi .Ldefault
    adrp x8, .Ltable
    add x8, x8, :lo12:.Ltable
    adr x9, .Lnear
    ldrh w10, [x8, x0, lsl #1]
    add x9, x9, x10, lsl #2
    br x9
.Lnear:
    mov x0, #11
    ret
.p2align 11
.Lfar:
    mov x0, #13
    ret
.Ldefault:
    mov x0, #17
    ret
.size compact, .-compact
.section .rodata,"a",@progbits
.Ltable:
    .hword (.Lnear-.Lnear)>>2
    .hword (.Lfar-.Lnear)>>2
""")
    check = """
extern u64 compact(u64);
static int check(void) {
    return compact(0) != 11 || compact(1) != 13 || compact(2) != 17 || compact(-1) != 17;
}
"""
    executable(work, "aarch64", "original-halfwords", check, source)
    for target in (*ARCHES, "s390x"):
        obj = work / f"halfwords-{target}.o"
        run(TOOL, source, "--from", "aarch64", "--args", "1", "--target", f"{target}-linux-gnu",
            "--emit", "obj", "-o", obj)
        executable(work, target, f"halfwords-{target}", check, obj)


def portable_switch(work):
    source = work / "switch.pa"
    source.write_text("""
.func dispatch(n,v)
    switch n, fallback, -1, negate, 2, two, 5, two
negate:
    sub value, 0, v
    ret value
two:
    mul value, v, 2
    ret value
fallback:
    xor value, v, 99
    ret value
""")
    check = """
u64 dispatch(u64,u64);
static int check(void) {
    for (u64 i = 0; i < COUNT; ++i) {
        u64 n = vectors[i];
        if (dispatch(-1,n) != -n || dispatch(2,n) != 2*n ||
            dispatch(5,n) != 2*n || dispatch(42,n) != (n ^ 99))
            return 1;
    }
    return 0;
}
"""
    for target in (*ARCHES, "s390x"):
        artifact = work / f"portable-switch-{target}.o"
        run(TOOL, source, "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", artifact)
        executable(work, target, f"portable-switch-{target}", check, artifact)


def rejected_switches(work):
    source = work / "invalid.s"
    assembly = """
switcher:
    cmpq $1, %rdi
    ja .Lfallback
    leaq .Ltable(%rip), %rax
    movslq (%rax,%rdi,4), %rcx
    addq %rax, %rcx
    jmpq *%rcx
.Lfirst:
    movq $11, %rax
    ret
.Lsecond:
    movq $13, %rax
    ret
.Lfallback:
    movq $17, %rax
    ret
.section .rodata
.p2align 2
.Ltable:
    .long .Lfirst-.Ltable
    .long .Lsecond-.Ltable
"""
    cases = (
        (assembly.replace("cmpq $1", "cmpq $2"), "matching unsigned bounds check"),
        (assembly.replace("cmpq $1, %rdi", "cmpq $1, %rsi"), "matching unsigned bounds check"),
        (assembly.replace("    leaq", ".Lbypass:\n    leaq"), "matching unsigned bounds check"),
        (assembly.replace(".Ltable:\n", ".Lalias:\n.Ltable:\n"), "overlaps a translated jump table"),
        (assembly.replace("movq $11, %rax", "movq %rax, %rax"), "undefined register rax"),
        (assembly + "\n.data\nanything:\n.quad .Ltable\n", "exposes the storage of a translated jump table"),
    )
    for text, expected in cases:
        source.write_text(text)
        failed = subprocess.run([TOOL, source, "--from", "x86_64", "--args", "2", "--emit", "ir"],
                                capture_output=True, text=True)
        if failed.returncode != 1 or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"unexpected jump table diagnostic: {failed.stderr}")
    portable = work / "duplicate.pa"
    portable.write_text(".func f(x)\n switch x, end, -1, end, 0xffffffffffffffff, end\nend:\n ret x\n")
    failed = subprocess.run([TOOL, portable, "--emit", "ir"], capture_output=True, text=True)
    if failed.returncode != 1 or failed.stdout or "duplicate switch case" not in failed.stderr:
        raise RuntimeError(f"unexpected portable switch diagnostic: {failed.stderr}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="also execute the pinned LLVM SystemZ branch fixture")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-switch-test-") as temporary:
        work = Path(temporary)
        rejected_switches(work)
        switch_matrix(work)
        s390_relative64(work)
        compact_halfwords(work)
        portable_switch(work)
        if options.llvm_upstream:
            upstream_systemz(work)
            print("Passed 28 pinned LLVM SystemZ branch-05 translations.", flush=True)
    print("Passed 20 compiler jump-table modules, 4 compact halfword targets, and 4 portable switch targets.")
    print("Passed 28 Clang s390x jump-table translations and 4 targets for a 64-bit relative table.")
    print("Passed 17 jump table and switch rejection cases.")
