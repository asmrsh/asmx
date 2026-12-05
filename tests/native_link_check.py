"""Translate Clang inter-module calls and callbacks across the native frontend matrix."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run


CALLS = """
typedef unsigned long u64;
typedef u64 (*callback)(u64, u64);
extern u64 library(u64, u64);

u64 linked(u64 a, u64 b, callback cb) {
    return cb(library(a, b), b) + 23;
}

u64 chained(u64 a, u64 b, callback cb) {
    return cb(a, b);
}

u64 through_slot(u64 a, u64 b, callback *slot) {
    return (*slot)(a, b);
}
"""

CHECK = """
u64 linked(u64, u64, u64);
u64 chained(u64, u64, u64);
u64 through_slot(u64, u64, u64);
static u64 callback(u64 a, u64 b) { return (a + 3 * b) ^ 1; }
static u64 second(u64 a, u64 b) { return a - (b ^ 71); }
static int check(void) {
    _Alignas(8) unsigned char slot[8];
    for (unsigned k = 0; k < 8; ++k)
        slot[k] = (u64)second >> (8 * k);
    for (u64 i = 0; i < COUNT; ++i)
        for (u64 j = 0; j < COUNT; ++j) {
            u64 a = vectors[i], b = vectors[j];
            if (linked(a, b, (u64)callback) != callback((a ^ b) * 3, b) + 23)
                return 1;
            if (linked(a, b, (u64)second) != second((a ^ b) * 3, b) + 23)
                return 2;
            if (chained(a, b, (u64)callback) != callback(a, b))
                return 3;
            if (through_slot(a, b, (u64)slot) != second(a, b))
                return 4;
        }
    return 0;
}
"""


def link_matrix(work):
    source = work / "calls.c"
    library = work / "library.c"
    source.write_text(CALLS)
    library.write_text("typedef __UINT64_TYPE__ u64;\nu64 library(u64 a, u64 b) { return 3 * (a ^ b); }\n")
    indirect = {
        "x86_64": r"^\s*(?:callq?|jmpq?)\s+\*",
        "aarch64": r"^\s*(?:blr|br)\s+x",
        "riscv64": r"^\s*(?:jalr|jr)\s+",
    }
    libraries = {}
    targets = (*ARCHES, "s390x")
    for arch in targets:
        libraries[arch] = work / f"library-{arch}.o"
        clang(arch, "-O2", "-c", library, "-o", libraries[arch])
    for source_arch in ARCHES:
        assembly = work / f"calls-{source_arch}.s"
        clang(source_arch, "-O2", "-S", source, "-o", assembly)
        sites = [index for index, line in enumerate(assembly.read_text().splitlines(), 1)
                 if re.match(indirect[source_arch], line)]
        if len(sites) != 3:
            raise RuntimeError(f"{source_arch}: expected one indirect call and two indirect tail calls")
        executable(work, source_arch, f"original-linked-{source_arch}", CHECK, assembly, libraries[source_arch])
        flags = ["--from", source_arch, "--signature", "linked=3", "--signature", "chained=3",
                 "--signature", "through_slot=3", "--extern", "library=2"]
        for site in sites:
            flags.extend(["--indirect", f"{site}=2"])
        for target in targets:
            obj = work / f"linked-{source_arch}-{target}.o"
            run(TOOL, assembly, *flags, "--target", target, "--emit", "obj", "-o", obj)
            unresolved = subprocess.check_output(["llvm-nm", "--undefined-only", obj], text=True)
            if not re.search(r"(?m)^\s*U library$", unresolved):
                raise RuntimeError(f"{source_arch}->{target}: expected the library symbol to remain unresolved")
            executable(work, target, f"linked-{source_arch}-{target}", CHECK, obj, libraries[target])
        if source_arch == "x86_64":
            link_cross_os(work, assembly, flags, library)


def link_cross_os(work, assembly, flags, library):
    systems = [("x86_64-windows-msvc", "COFF-x86-64", "library"),
               ("arm64-apple-macosx11.0", "Mach-O arm64", "_library")]
    for target, format_name, symbol in systems:
        obj = work / f"{target}.o"
        implementation = work / f"library-{target}.o"
        run(TOOL, assembly, *flags, "--target", target, "--emit", "obj", "-o", obj)
        headers = subprocess.check_output(["llvm-readobj", "--file-headers", obj], text=True)
        unresolved = subprocess.check_output(["llvm-nm", "-P", "--undefined-only", obj], text=True)
        if format_name not in headers or not re.search(rf"(?m)^{symbol} U(?: |$)", unresolved):
            raise RuntimeError(f"{target}: expected the target object and external symbol")
        run("clang", "--no-default-config", f"--target={target}", "-O2", "-c", library, "-o", implementation)
        if target.startswith("x86_64"):
            linked = work / "calls.dll"
            run("lld-link", "/dll", "/noentry", "/nodefaultlib", f"/out:{linked}",
                "/export:linked", "/export:chained", "/export:through_slot", obj, implementation)
            description = subprocess.check_output(["llvm-readobj", "--file-headers", "--coff-exports", linked], text=True)
            expected = ("IMAGE_FILE_DLL", "Name: linked", "Name: through_slot")
        else:
            linked = work / "calls.dylib"
            run("ld64.lld", "-dylib", "-arch", "arm64", "-platform_version", "macos", "11.0", "11.0",
                "-o", linked, obj, implementation)
            description = subprocess.check_output(["llvm-nm", "-P", "--defined-only", "--extern-only", linked], text=True)
            expected = ("_linked T", "_through_slot T", "_library T")
        if not all(feature in description for feature in expected):
            raise RuntimeError(f"{target}: linked library lacks its expected exports")


def rejected_links(work):
    assembly = work / "invalid.s"
    cases = [
        ("f:\n jmpq *%rdi\n", (), "indirect call requires --indirect 2=COUNT"),
        ("f:\n jmpq *%rdi\n", ("--indirect", "2=9"), "outside the private frame or incoming arguments"),
        ("f:\n movq %rdi, %rax\n ret\n", ("--indirect", "2=1"), "does not match an indirect call"),
        ("f:\n jmpq *%rsi\n", ("--indirect", "2=1"), "undefined register rsi"),
        ("f:\n pushq %rdi\n jmpq *%rdi\n", ("--indirect", "3=1"), "unbalanced source stack"),
        ("f:\n movq %rdi, %rax\n ret\n", ("--extern", "f=1"), "also has a definition"),
        ("f:\n pushq %rax\n popq %rax\n ret\n", (), "uninitialized stack data"),
    ]
    for source, args, expected in cases:
        assembly.write_text(source)
        result = subprocess.run([TOOL, assembly, "--from", "x86_64", "--args", "1", "--emit", "ir", *args],
                                capture_output=True, text=True)
        if result.returncode != 1 or result.stdout or expected not in result.stderr:
            raise RuntimeError(f"unexpected call diagnostic: {result.stderr}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-link-test-") as folder:
        work = Path(folder)
        rejected_links(work)
        link_matrix(work)
    print("Passed 12 external/callback translations, Windows and macOS library linking and 7 rejection cases.")
