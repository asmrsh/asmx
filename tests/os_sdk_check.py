"""Build and exercise the SDK-backed process and filesystem instructions."""

import argparse
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
TOOL = ROOT / "asmx"

FILES = {
    "open_file": ("os_open", "path, mode"),
    "read_file": ("os_read", "handle, buffer, length"),
    "write_file": ("os_write", "handle, buffer, length"),
    "close_file": ("os_close", "handle"),
    "seek_start": ("os_seek", "handle, offset", "@start"),
    "seek_current": ("os_seek", "handle, offset", "@current"),
    "seek_end": ("os_seek", "handle, offset", "@end"),
    "seek_invalid": ("os_seek", "handle, offset", "3"),
    "metadata": ("os_stat", "path, record"),
    "file_metadata": ("os_fstat", "handle, record"),
    "make_directory": ("os_mkdir", "path"),
    "remove_directory": ("os_rmdir", "path"),
    "remove_file": ("os_unlink", "path"),
    "rename_file": ("os_rename", "from_path, to_path"),
    "open_directory": ("os_dir_open", "path"),
    "next_entry": ("os_dir_next", "iterator, buffer, capacity"),
    "close_directory": ("os_dir_close", "iterator"),
}
PROCESS = {
    "spawn": ("os_spawn", "path, arguments, count, stdio"),
    "wait_for": ("os_wait", "child"),
    "terminate": ("os_process_terminate", "child"),
}


def generate(operations):
    return "".join(f".func {name}({args})\n    {op} result, {args}"
                   f"{', ' + literal[0] if literal else ''}\n    ret result\n\n"
                   for name, (op, args, *literal) in operations.items())


HARNESS = r"""
#include <stdint.h>
#include <stdio.h>
#include <string.h>

typedef uint64_t u64;
#define ERR UINT64_MAX
#define PTR(x) ((u64)(uintptr_t)(x))
#define TEST(condition) do { if (!(condition)) { fprintf(stderr, "line %d\n", __LINE__); return 1; } } while (0)

u64 open_file(u64, u64), read_file(u64, u64, u64), write_file(u64, u64, u64), close_file(u64);
u64 metadata(u64, u64), file_metadata(u64, u64);
u64 seek_start(u64, u64), seek_current(u64, u64), seek_end(u64, u64), seek_invalid(u64, u64);
u64 make_directory(u64), remove_directory(u64), remove_file(u64), rename_file(u64, u64);
u64 open_directory(u64), next_entry(u64, u64, u64), close_directory(u64);
#ifndef __wasi__
u64 spawn(u64, u64, u64, u64), wait_for(u64), terminate(u64);
#endif

static u64 load(const unsigned char *bytes) {
    u64 result = 0;
    for (unsigned i = 0; i < 8; ++i)
        result |= (u64)bytes[i] << (8 * i);
    return result;
}

static void store(unsigned char *bytes, u64 value) {
    for (unsigned i = 0; i < 8; ++i)
        bytes[i] = (unsigned char)(value >> (8 * i));
}

static int check_files(void) {
    static const char folder[] = "asmx-data";
    static const char before[] = "asmx-data/old.dat";
    static const char renamed[] = "asmx-data/\xe6\xb5\x8b\xe8\xaf\x95.dat";
    static const char name[] = "\xe6\xb5\x8b\xe8\xaf\x95.dat";
    unsigned char record[25] = {0};  /* Deliberately unaligned output. */
    TEST(make_directory(PTR(folder)) == 0);
    TEST(make_directory(PTR(folder)) == ERR);
    TEST(metadata(PTR(folder), PTR(record + 1)) == 0 && load(record + 1) == 2);
    u64 iterator = open_directory(PTR(folder));
    TEST(iterator != ERR && next_entry(iterator, 0, 0) == 0 && close_directory(iterator) == 0);
    TEST(open_directory(PTR(before)) == ERR);

    u64 output = open_file(PTR(before), 1);
    TEST(output != ERR);
    TEST(write_file(output, PTR("abcdef"), 6) == 6);
    TEST(seek_start(output, UINT64_C(1) << 40) == (UINT64_C(1) << 40));
    TEST(seek_end(output, (u64)-2) == 4);
    TEST(seek_current(output, (u64)-1) == 3);
    TEST(seek_invalid(output, 0) == ERR);
    TEST(seek_start(output, (u64)-1) == ERR);
    TEST(write_file(output, PTR("Z"), 1) == 1);
    TEST(file_metadata(output, PTR(record + 1)) == 0 &&
         load(record + 1) == 1 && load(record + 9) == 6 && load(record + 17) > 0);
    TEST(close_file(output) == 0);
    TEST(rename_file(PTR(before), PTR(renamed)) == 0);
    TEST(metadata(PTR(before), PTR(record + 1)) == ERR);
    TEST(metadata(PTR(renamed), PTR(record + 1)) == 0 &&
         load(record + 1) == 1 && load(record + 9) == 6);

    u64 file = open_file(PTR(renamed), 0);
    char contents[8] = {0};
    TEST(file != ERR && read_file(file, PTR(contents), sizeof(contents)) == 6 &&
         !strcmp(contents, "abcZef") && close_file(file) == 0);
    iterator = open_directory(PTR(folder));
    TEST(iterator != ERR);
    char listed[64] = {42};
    TEST(next_entry(iterator, 0, 0) == sizeof(name));
    TEST(next_entry(iterator, PTR(listed), 1) == sizeof(name) && listed[0] == 42);
    TEST(next_entry(iterator, PTR(listed), sizeof(listed)) == sizeof(name) && !strcmp(name, listed));
    TEST(next_entry(iterator, PTR(listed), sizeof(listed)) == 0);
    TEST(next_entry(iterator, 0, 0) == 0);
    TEST(close_directory(iterator) == 0);
    TEST(remove_file(PTR(renamed)) == 0 && remove_directory(PTR(folder)) == 0);
    return 0;
}

#ifndef __wasi__
static int check_child(void) {
#ifdef _WIN32
    const char child_path[] = ".\\asmx child.exe";
#else
    const char child_path[] = "./asmx child";
#endif
    static const char in_path[] = "child-input", out_path[] = "child-output", err_path[] = "child-error";
    static const char expected[] = "<>\n<with space>\n<some \"quotes\" and \\>\n<\xe6\xb5\x8b\xe8\xaf\x95>\ninput!\n";
    static const char *const arguments[] = {"", "with space", "some \"quotes\" and \\", "\xe6\xb5\x8b\xe8\xaf\x95"};
    unsigned char argv[32], redirects[24];
    for (unsigned i = 0; i < 4; ++i)
        store(argv + 8 * i, PTR(arguments[i]));
    u64 input = open_file(PTR(in_path), 1);
    TEST(input != ERR && write_file(input, PTR("input!\n"), 7) == 7 && close_file(input) == 0);
    input = open_file(PTR(in_path), 0);
    u64 output = open_file(PTR(out_path), 1), errors = open_file(PTR(err_path), 1);
    TEST(input != ERR && output != ERR && errors != ERR);
    store(redirects, input);
    store(redirects + 8, output);
    store(redirects + 16, errors);

    TEST(spawn(PTR(child_path), 0, 1, 0) == ERR);
    unsigned char invalid[24];
    memcpy(invalid, redirects, sizeof(invalid));
    store(invalid + 16, INT64_MAX);
    TEST(spawn(PTR(child_path), PTR(argv), 4, PTR(invalid)) == ERR);

    u64 process = spawn(PTR(child_path), PTR(argv), 4, PTR(redirects));
    TEST(process != ERR && wait_for(process) == 37);
    TEST(write_file(errors, PTR("+"), 1) == 1); /* The child owned only copies. */
    TEST(close_file(input) == 0 && close_file(output) == 0 && close_file(errors) == 0);

    char data[128] = {0};
    output = open_file(PTR(out_path), 0);
    TEST(output != ERR && read_file(output, PTR(data), sizeof(data)) == sizeof(expected) - 1 &&
         !memcmp(data, expected, sizeof(expected) - 1) && close_file(output) == 0);
    errors = open_file(PTR(err_path), 0);
    TEST(errors != ERR && read_file(errors, PTR(data), sizeof(data)) == 5 &&
         !memcmp(data, "err!+", 5) && close_file(errors) == 0);
    TEST(remove_file(PTR(in_path)) == 0 && remove_file(PTR(out_path)) == 0 &&
         remove_file(PTR(err_path)) == 0);

    store(argv, PTR("--wait"));
    process = spawn(PTR(child_path), PTR(argv), 1, 0);
    TEST(process != ERR && terminate(process) == 0);
#ifdef _WIN32
    TEST(wait_for(process) == 1);
#else
    TEST(wait_for(process) == ERR);
#endif
    return 0;
}
#endif

int main(void) {
    if (check_files())
        return 1;
#ifndef __wasi__
    if (check_child())
        return 1;
#endif
    return 0;
}
"""

CHILD_WIN = r"""
#include <fcntl.h>
#include <io.h>
#include <stdio.h>
#include <windows.h>
#include <wchar.h>

int wmain(int argc, wchar_t **argv) {
    if (argc == 2 && !wcscmp(argv[1], L"--wait")) {
        Sleep(INFINITE);
        return 2;
    }
    const wchar_t *expected[] = {L"", L"with space", L"some \"quotes\" and \\", L"\u6d4b\u8bd5"};
    if (argc != 5)
        return 3;
    for (int i = 1; i < argc; ++i)
        if (wcscmp(argv[i], expected[i - 1]))
            return 4;
    for (int fd = 0; fd < 3; ++fd)
        _setmode(fd, _O_BINARY);
    static const char output[] = "<>\n<with space>\n<some \"quotes\" and \\>\n<\xe6\xb5\x8b\xe8\xaf\x95>\n";
    fwrite(output, 1, sizeof(output) - 1, stdout);
    char input[7];
    if (fread(input, 1, sizeof(input), stdin) != sizeof(input))
        return 5;
    fwrite(input, 1, sizeof(input), stdout);
    fwrite("err!", 1, 4, stderr);
    return 37;
}
"""

CHILD_POSIX = """#!/bin/sh
if [ "$#" -eq 1 ] && [ "$1" = --wait ]; then
    exec sleep 60
fi
printf '<%s>\\n' "$@"
IFS= read -r line || exit 5
printf '%s\\n' "$line"
printf 'err!' >&2
exit 37
"""


def run(command, work, **options):
    return subprocess.run(command, cwd=work, timeout=120, check=True, **options)


def assemble(work, target, sysroot=None, include_process=True):
    source = work / "sdk.pa"
    source.write_text(generate(FILES | PROCESS if include_process else FILES))
    obj = work / "sdk.o"
    sdk = ["--os-sysroot", str(sysroot)] if sysroot else []
    run([TOOL, source, "--target", target, "--emit", "obj", "-o", obj, *sdk], work)
    public = subprocess.check_output(["llvm-nm", "-g", "--defined-only", obj], text=True)
    if "asmx_os_" in public:
        raise RuntimeError(f"SDK runtime leaked public symbols: {public}")
    return obj


def linux_check(work, architecture="x86_64"):
    work.mkdir()
    harness = work / "harness.c"
    harness.write_text(HARNESS)
    child = work / "asmx child"
    child.write_text(CHILD_POSIX)
    child.chmod(0o755)
    target = f"{architecture}-linux-gnu"
    obj = assemble(work, target, Path("/usr/aarch64-linux-gnu") if architecture == "aarch64" else None)
    compilers = {
        "x86_64": ["clang"],
        "aarch64": ["aarch64-linux-gnu-gcc", "-static"],
        "i686": ["gcc", "-m32"],
    }
    executable = work / "sdk-check"
    run([*compilers[architecture], "-O2", harness, obj, "-o", executable], work)
    runner = ["qemu-aarch64"] if architecture == "aarch64" else []
    run([*runner, executable], work)
    print(f"Passed SDK process and filesystem checks on {target}.", flush=True)


def windows_check(work, wine):
    work.mkdir()
    harness = work / "harness.c"
    harness.write_text(HARNESS)
    obj = assemble(work, "x86_64-w64-windows-gnu")
    executable = work / "sdk-check.exe"
    run(["x86_64-w64-mingw32-gcc", "-O2", harness, obj, "-o", executable], work)
    child = work / "child.c"
    child.write_text(CHILD_WIN)
    run(["x86_64-w64-mingw32-gcc", "-municode", "-O2", child, "-o", work / "asmx child.exe"], work)
    from os_check import wine_environment
    with wine_environment(work, wine) as env:
        run([wine, executable], work, env=env)
    print("Passed SDK process and filesystem checks on Windows under Wine.", flush=True)


def wasi_check(work, sysroot):
    work.mkdir()
    harness = work / "harness.c"
    harness.write_text(HARNESS)
    target = "wasm32-wasip1"
    obj = assemble(work, target, sysroot, include_process=False)
    library = sysroot / "lib" / target
    executable = work / "sdk-check.wasm"
    run(["clang", "--no-default-config", f"--target={target}", f"--sysroot={sysroot}",
         "-nostdlib", "-Wl,--fatal-warnings", "-O2",
         library / "crt1-command.o", harness, obj, library / "libc.a", "-o", executable], work)
    launcher = work / "run.cjs"
    launcher.write_text("""
const fs = require('node:fs');
const { WASI } = require('node:wasi');
const wasi = new WASI({ version: 'preview1', preopens: { '.': process.cwd() }, returnOnExit: true });
const moduleBytes = new WebAssembly.Module(fs.readFileSync(process.argv[2]));
process.exitCode = wasi.start(new WebAssembly.Instance(moduleBytes, wasi.getImportObject()));
""")
    run(["node", "--no-warnings", launcher, executable], work)
    print("Passed SDK filesystem checks on WASI Preview 1.", flush=True)


def check_sdk_selection(work):
    unsupported = work / "spawn.pa"
    unsupported.write_text(generate({"spawn": PROCESS["spawn"]}))
    result = subprocess.run([TOOL, unsupported, "--target", "wasm32-wasip1"],
                            cwd=work, capture_output=True, text=True, timeout=30)
    if result.returncode != 1 or "os_spawn is unavailable" not in result.stderr:
        raise RuntimeError(result.stderr or "WASI unexpectedly bound process startup")

    source = work / "external.pa"
    source.write_text(generate({"seek_start": FILES["seek_start"]}))
    obj = work / "external.o"
    run([TOOL, source, "--target", "wasm32-unknown-unknown", "--os-runtime", "external",
         "--emit", "obj", "-o", obj], work)
    imports = subprocess.check_output(["llvm-nm", "-u", obj], text=True)
    if "asmx_os_seek" not in imports:
        raise RuntimeError(f"custom runtime call missing: {imports}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--aarch64", action="store_true", help="also test Linux AArch64 via QEMU")
    parser.add_argument("--i686", action="store_true", help="also test Linux i686 with multilib GCC")
    parser.add_argument("--wine", help="also test MinGW Windows output with the given Wine executable")
    parser.add_argument("--wasi-sysroot", type=Path, help="also test WASI using this wasi-libc sysroot")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-os-sdk-") as folder:
        work = Path(folder)
        check_sdk_selection(work)
        linux_check(work / "linux")
        if options.aarch64:
            linux_check(work / "aarch64", "aarch64")
        if options.i686:
            linux_check(work / "i686", "i686")
        if options.wine:
            windows_check(work / "windows", options.wine)
        if options.wasi_sysroot:
            wasi_check(work / "wasi", options.wasi_sysroot.resolve())


if __name__ == "__main__":
    main()
