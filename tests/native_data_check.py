"""Check data images, symbol relocations and compiler-generated loads and stores."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run


SOURCE = """
typedef unsigned long u64;
extern u64 external_value;
u64 counter = 41;
u64 zeroed;
static const u64 consts[] = {3, 7, 11, 19};
u64 vec[] = {101, 102, 103};
u64 load_globals(void);
#ifndef NO_POINTERS
u64 *linkptr = &counter;
u64 *extptr = &external_value;
u64 *middle = &vec[1];
const u64 *offset_const = consts + 2;
u64 (*entry)(void) = load_globals;
#endif

u64 load_globals(void) { return counter + external_value + zeroed; }
u64 set_globals(u64 x) { counter = x; zeroed = x ^ 63; return x; }
const u64 *table(void) { return consts; }
"""

CHECK = """
extern u64 load_globals(void), set_globals(u64);
extern const unsigned char *table(void);
extern unsigned char counter[], zeroed[], vec[];
unsigned char external_value[8] = {9};

static u64 little64(const unsigned char *bytes) {
    u64 value = 0;
    for (unsigned k = 0; k < 8; ++k)
        value |= (u64)bytes[k] << (8 * k);
    return value;
}

#ifndef NO_POINTERS
extern unsigned char *linkptr, *extptr, *middle;
extern const unsigned char *offset_const;
extern u64 (*entry)(void);
#endif

static int check(void) {
    if (load_globals() != 50 || little64(counter) != 41 || little64(zeroed) != 0)
        return 1;
    const unsigned char *consts = table();
    if (little64(consts) != 3 || little64(consts + 8) != 7 ||
        little64(consts + 16) != 11 || little64(consts + 24) != 19)
        return 2;
    if (little64(vec) != 101 || little64(vec + 16) != 103)
        return 3;
#ifndef NO_POINTERS
    if (linkptr != counter || extptr != external_value || middle != vec + 8)
        return 4;
    if (little64(middle) != 102 || offset_const != consts + 16 || entry != load_globals || entry() != 50)
        return 5;
#endif
    for (u64 i = 0; i < COUNT; ++i) {
        u64 value = vectors[i];
        if (set_globals(value) != value || load_globals() != value + (value ^ 63) + 9)
            return 6;
        if (little64(counter) != value || little64(zeroed) != (value ^ 63))
            return 7;
    }
    return 0;
}
"""

FLAGS = ("--signature", "load_globals=0", "--signature", "set_globals=1",
         "--signature", "table=0", "--extern-data", "external_value")


def data_matrix(work):
    source = work / "globals.c"
    source.write_text(SOURCE)
    for source_arch in ARCHES:
        assembly = work / f"globals-{source_arch}.s"
        clang(source_arch, "-S", "-O2", "-fPIC", source, "-o", assembly)
        executable(work, source_arch, f"original-global-{source_arch}", CHECK, assembly)
        for target in ARCHES:
            obj = work / f"data-{source_arch}-{target}.o"
            run(TOOL, assembly, "--from", source_arch, *FLAGS, "--target", target, "--emit", "obj", "-o", obj)
            unresolved = subprocess.check_output(["llvm-nm", "-P", "--undefined-only", obj], text=True)
            if not re.search(r"(?m)^external_value U(?: |$)", unresolved):
                raise RuntimeError(f"{source_arch}->{target}: external data symbol was not retained")
            executable(work, target, f"global-{source_arch}-{target}", CHECK, obj)
        if source_arch == "x86_64":
            cross_os_data(work, assembly)
        big = work / f"big-{source_arch}.o"
        bad = subprocess.run([TOOL, assembly, "--from", source_arch, *FLAGS, "--target", "s390x-linux-gnu",
                              "--emit", "obj", "-o", big], capture_output=True, text=True)
        if bad.returncode != 1 or "64-bit little-endian target" not in bad.stderr or big.exists():
            raise RuntimeError(f"{source_arch}: unexpected big-endian pointer diagnostic {bad.stderr}")
        clang(source_arch, "-S", "-O2", "-DNO_POINTERS", source, "-o", assembly)
        run(TOOL, assembly, "--from", source_arch, *FLAGS, "--target", "s390x-linux-gnu", "--emit", "obj", "-o", big)
        executable(work, "s390x", f"global-{source_arch}-big-endian", "#define NO_POINTERS\n" + CHECK, big)


def cross_os_data(work, assembly):
    provider = work / "external_data.c"
    provider.write_text("__UINT64_TYPE__ external_value = 9;\n")
    for target in ("x86_64-windows-msvc", "arm64-apple-macosx11.0"):
        obj = work / f"{target}-data.o"
        ext = work / f"{target}-external.o"
        run(TOOL, assembly, "--from", "x86_64", *FLAGS, "--target", target, "--emit", "obj", "-o", obj)
        run("clang", "--no-default-config", f"--target={target}", "-c", provider, "-o", ext)
        if target.startswith("x86_64"):
            library = work / "global-access.dll"
            run("lld-link", "/dll", "/noentry", "/nodefaultlib", f"/out:{library}",
                "/export:load_globals", "/export:counter,DATA", "/export:linkptr,DATA", obj, ext)
            headers = subprocess.check_output(["llvm-readobj", "--coff-exports", library], text=True)
            expected = ("Name: load_globals", "Name: counter", "Name: linkptr")
        else:
            library = work / "global-access.dylib"
            run("ld64.lld", "-dylib", "-arch", "arm64", "-platform_version", "macos", "11.0", "11.0",
                "-o", library, obj, ext)
            headers = subprocess.check_output(["llvm-nm", "-P", "--defined-only", "--extern-only", library], text=True)
            expected = ("_load_globals T", "_counter D", "_linkptr D")
        if not all(name in headers for name in expected):
            raise RuntimeError(f"{target}: linked library lacks expected data exports")


def portable_image(work):
    source = work / "local_data.pa"
    source.write_text(r"""
.const text, "0#OK,\n"
.data counter, 1, 0, 0, 0, 0, 0, 0, 0
.zero spare, 32
.func step(amount)
    addr pointer, counter
    load64 before, pointer, 0
    add after, before, amount
    store64 pointer, 0, after
    addr marker, text + 1
    load8 tag, marker, 0
    addr scratch, spare + 16
    load64 original, scratch, 0
    store64 scratch, 0, after
    xor result, tag, original
    ret result
""")
    check = """
extern u64 step(u64);
extern unsigned char counter[], spare[];
extern const unsigned char text[];
static int check(void) {
    if (text[1] != '#' || text[4] != ',' || text[5] != '\\n')
        return 1;
    if (step(4) != ('#' ^ 0) || counter[0] != 5 || spare[16] != 5)
        return 2;
    if (step(7) != ('#' ^ 5) || counter[0] != 12 || spare[16] != 12)
        return 3;
    return 0;
}
"""
    for target in (*ARCHES, "s390x"):
        obj = work / f"portable-data-{target}.o"
        run(TOOL, source, "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", obj)
        executable(work, target, f"portable-data-{target}", check, obj)


def rv_absolute(work):
    source = work / "rv-absolute.s"
    source.write_text("""
.text
.globl read_constant
read_constant:
    lui a0, %hi(value)
    ld a0, %lo(value)(a0)
    ret
.section .rodata
.p2align 3
value:
    .quad 3689348814741910323
""")
    check = """
extern u64 read_constant(void);
static int check(void) { return read_constant() != 3689348814741910323UL; }
"""
    executable(work, "riscv64", "original-absolute", check, source)
    obj = work / "rv-absolute.o"
    run(TOOL, source, "--from", "riscv64", "--args", "0", "--target", "x86_64", "--emit", "obj", "-o", obj)
    executable(work, "x86_64", "translated-absolute", check, obj)


def reject_invalid_data(work):
    source = work / "bad.s"
    cases = (
        ("x86_64", "f:\n movq missing(%rip), %rax\n ret\n", "no definition or declaration for symbol missing"),
        ("x86_64", "f:\n movq %rdi, %rax\n ret\n.data\nslot:\n .long f\n",
         "unsupported pointer relocation"),
        ("aarch64", "f:\n adrp x0, a\n add x0, x0, :lo12:b\n ret\n.data\na:\n .quad 0\nb:\n .quad 0\n",
         "low relocation has no matching high part"),
        ("riscv64", "f:\n bnez a0, .Lskip\n.Lpcrel_hi0:\n auipc a1, %pcrel_hi(a)\n.Lskip:\n"
                    " ld a0, %pcrel_lo(.Lpcrel_hi0)(a1)\n ret\n.data\na:\n .quad 0\n",
         "low relocation has no matching high part"),
        ("aarch64", "f:\n adrp x0, a\n ret\n.data\na:\n .quad 0\n", "read of undefined register x0"),
        ("riscv64", "f:\n.Lpcrel_hi0:\n auipc zero, %pcrel_hi(a)\n ld a0, %pcrel_lo(.Lpcrel_hi0)(zero)\n"
                    " ret\n.data\na:\n .quad 0\n", "high relocation cannot target the zero register"),
        ("x86_64", "f:\n movq %rdi, %rax\n ret\n.data\nslot:\n .quad f+1\n",
         "cannot point inside a translated function"),
    )
    for arch, assembly, expected in cases:
        source.write_text(assembly)
        result = subprocess.run([TOOL, source, "--from", arch, "--args", "1", "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode != 1 or result.stdout or expected not in result.stderr:
            raise RuntimeError(f"{arch}: unexpected data diagnostic: {result.stderr}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-data-test-") as temporary:
        work = Path(temporary)
        reject_invalid_data(work)
        data_matrix(work)
        portable_image(work)
        rv_absolute(work)
    print("Passed 9 relocated data translations, 3 big-endian native images, and portable data on 4 targets.")
    print("Linked relocated data on Windows and macOS and passed RV64 absolute and 7 rejection checks.")
