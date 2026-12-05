"""Run Clang-generated guarded jump tables across the native translation matrix."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run


START = 3
CASES = tuple(i for i in range(24) if i not in {7, 17})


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
    targets = (*ARCHES, "s390x")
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
        for target in targets:
            artifact = work / f"switch-{arch}-{kind}-{target}.o"
            run(TOOL, assembly, "--from", arch, *signatures, *externals,
                "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", artifact)
            executable(work, target, f"switch-{arch}-{kind}-{target}", baseline, artifact, libraries[target])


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
    with tempfile.TemporaryDirectory(prefix="asmx-switch-test-") as temporary:
        work = Path(temporary)
        rejected_switches(work)
        switch_matrix(work)
        compact_halfwords(work)
        portable_switch(work)
    print("Passed 20 compiler jump-table modules, 4 compact halfword targets, and 4 portable switch targets.")
    print("Passed 7 jump table and switch rejection cases.")
