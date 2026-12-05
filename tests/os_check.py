"""Verify portable OS lowering and run the same I/O contract on available hosts."""

from contextlib import contextmanager
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
TOOL = ROOT / "asmx"
WASI_TARGET = "wasm32-wasip1"
TARGETS = (
    "x86_64-linux-gnu", "aarch64-linux-gnu", "armv7-linux-gnueabihf",
    "riscv64-linux-gnu", "s390x-linux-gnu", "x86_64-linux-android",
    "x86_64-apple-darwin", "aarch64-apple-darwin",
    "x86_64-unknown-freebsd", "x86_64-unknown-netbsd",
    "x86_64-unknown-openbsd", "x86_64-unknown-dragonfly",
    "x86_64-pc-solaris", "x86_64-unknown-haiku", "i386-unknown-hurd",
    "powerpc64-ibm-aix", "x86_64-unknown-fuchsia", "x86_64-pc-cygwin",
    "x86_64-pc-windows-msvc", "aarch64-pc-windows-msvc",
    "i686-pc-windows-msvc", "x86_64-w64-windows-gnu",
)
FIXTURE = """
.extern custom_host(address)

.func read_file(path, buffer, length)
    os_open fd, path, 0
    eq failed, fd, -1
    br failed, failure
    os_read count, fd, buffer, length
    os_read end, fd, buffer, 1
    os_close closed, fd
    or status, closed, end
    br status, failure
    ret count
failure:
    ret -1

.func direct_output(buffer)
    os_std output, 1
    os_write count, output, buffer, 4
    ret count

.func report_error(buffer, length)
    os_std output, 2
    os_write count, output, buffer, length
    ret count

.func validate(buffer)
    os_std handle, 3
    os_read result, handle, buffer, 1
    os_close closed, handle
    os_std valid, 0
    os_read huge, valid, buffer, -1
    os_open invalid_mode, buffer, 3
    and status, result, closed
    and status, status, huge
    and status, status, invalid_mode
    ret status

.func page_size()
    os_page_size size
    ret size

.func memory_probe()
    os_alloc empty, 0
    br empty, unexpected
    os_alloc bytes, 8
    brz bytes, unexpected
    store8 bytes, 0, 17
    call changed, custom_host, bytes
    load8 value, bytes, 0
    os_free status, bytes
    sub diff, value, changed
    or result, diff, status
    ret result
unexpected:
    ret -1

.func sync_file(path, mode)
    os_open fd, path, mode
    eq failed, fd, -1
    br failed, sync_error
    os_sync synced, fd
    os_close status, fd
    or result, status, synced
    ret result
sync_error:
    ret -1

.func environment(key, output, capacity)
    os_env bytes, key, output, capacity
    ret bytes

.func entropy(output, length)
    os_random status, output, length
    ret status

.func sleep_ms(milliseconds)
    os_sleep status, milliseconds
    ret status

.func finish(code)
    os_exit code
"""
TIME_FIXTURE = """
.func monotonic()
    os_monotonic_ms ticks
    ret ticks
"""
NETWORK_FIXTURE = """
.func tcp_listen()
    os_tcp_listen result, 0x7f000001, 0, 4
    ret result

.func tcp_port(handle)
    os_tcp_port result, handle
    ret result

.func tcp_connect(port)
    os_tcp_connect result, 0x7f000001, port
    ret result

.func tcp_accept(handle)
    os_tcp_accept result, handle
    ret result

.func tcp_close(handle)
    os_tcp_close result, handle
    ret result

.func tcp_send(handle, buffer, length)
    os_tcp_send result, handle, buffer, length
    ret result

.func tcp_recv(handle, buffer, length)
    os_tcp_recv result, handle, buffer, length
    ret result
"""
RUN_FIXTURE = """
.func run_process(path)
    os_run result, path
    ret result
"""
PID_FIXTURE = """
.func identity()
    os_pid pid
    ret pid
"""
HARNESS = r"""
typedef __UINT64_TYPE__ u64;
typedef __UINTPTR_TYPE__ uptr;
u64 write_file(u64, u64, u64, u64), read_file(u64, u64, u64);
u64 echo_block(u64, u64), report_error(u64, u64), validate(u64);
u64 page_size(void), memory_probe(void), sync_file(u64, u64);
u64 environment(u64, u64, u64), entropy(u64, u64), sleep_ms(u64), monotonic(void);
#ifndef __wasi__
u64 tcp_listen(void), tcp_port(u64), tcp_connect(u64), tcp_accept(u64), tcp_close(u64);
u64 tcp_send(u64, u64, u64), tcp_recv(u64, u64, u64), run_process(u64);
#endif
#ifdef __linux__
#include <sys/resource.h>
#endif
#ifndef __wasi__
u64 identity(void);
#endif
u64 finish(u64);

static _Noreturn void halt(u64 status) {
    finish(status);
    __builtin_unreachable();
}

#ifndef _WIN32
extern int getpid(void), getpagesize(void);
#endif

u64 custom_host(u64 address) {
    unsigned char *bytes = (unsigned char *)(uptr)address;
    bytes[0] += 5;
    return bytes[0];
}

static void check_services(void) {
    char key[] = "ASMX_OS_TEST_VALUE", empty[] = "ASMX_OS_TEST_EMPTY";
    char unknown[] = "ASMX_OS_NO_SUCH_KEY";
    unsigned char output[32] = {99}, first[32], second[32];
    const unsigned char expected[] = "\xe6\xb5\x8b\xe8\xaf\x95";
    if (environment((uptr)key, 0, 0) != sizeof(expected) ||
        environment((uptr)key, (uptr)output, 1) != sizeof(expected) || output[0] != 99 ||
        environment((uptr)key, (uptr)output, sizeof(output)) != sizeof(expected))
        halt(20);
    for (unsigned i = 0; i < sizeof(expected); ++i)
        if (output[i] != expected[i])
            halt(21);
    if (environment((uptr)empty, (uptr)output, sizeof(output)) != 1 || output[0] ||
        environment((uptr)unknown, (uptr)output, sizeof(output)) != (u64)-1)
        halt(22);
    if (entropy(0, 0) || entropy(0, 257) != (u64)-1 ||
        entropy((uptr)first, sizeof(first)) || entropy((uptr)second, sizeof(second)))
        halt(23);
    int differ = 0;
    for (unsigned i = 0; i < sizeof(first); ++i)
        differ |= first[i] ^ second[i];
    if (!differ)
        halt(24);
    u64 before = monotonic();
    if (sleep_ms((u64)-1) != (u64)-1 || sleep_ms(25))
        halt(25);
    u64 after = monotonic();
    if (before == (u64)-1 || after == (u64)-1 || after < before + 1)
        halt(26);
}

#ifdef __linux__
static void check_single_descriptor(u64 path) {
    struct rlimit original;
    if (getrlimit(RLIMIT_NOFILE, &original))
        halt(27);
    struct rlimit reduced = {4, original.rlim_max};
    if (setrlimit(RLIMIT_NOFILE, &reduced))
        halt(27);
    u64 result = sync_file(path, 2);
    if (setrlimit(RLIMIT_NOFILE, &original) || result)
        halt(28);
}
#endif

#ifndef __wasi__
static void check_process_and_tcp(void) {
#ifdef _WIN32
    const char child[] = ".\\asmx-child.exe";
#else
    const char child[] = "./asmx-child";
#endif
    const char missing[] = "./no-such-asmx-child.exe";
    if (run_process((uptr)child) != 37)
        halt(29);
    u64 missing_status = run_process((uptr)missing);
#ifdef _WIN32
    if (missing_status != (u64)-1)
#else
    if (missing_status != (u64)-1 && missing_status != 127)
#endif
        halt(29);

    u64 listener = tcp_listen();
    u64 port = tcp_port(listener);
    if (listener == (u64)-1 || port == 0 || port > 65535)
        halt(30);
    u64 client = tcp_connect(port);
    if (client == (u64)-1)
        halt(31);
    u64 accepted = tcp_accept(listener);
    if (accepted == (u64)-1 || tcp_close(listener))
        halt(32);
    char data[] = "tcp!", result[4] = {0, 0, 0, 0};
    if (tcp_send(client, (uptr)data, 4) != 4 || tcp_close(client))
        halt(33);
    unsigned received = 0;
    while (received < sizeof(result)) {
        u64 count = tcp_recv(accepted, (uptr)(result + received), sizeof(result) - received);
        if (!count || count > sizeof(result) - received)
            halt(34);
        received += count;
    }
    if (tcp_recv(accepted, (uptr)result, 1) || tcp_close(accepted))
        halt(35);
    for (unsigned i = 0; i < sizeof(result); ++i)
        if (result[i] != data[i])
            halt(36);
}
#endif

static void check(void) {
    char file[] = "asmx-\xe6\xb5\x8b\xe8\xaf\x95.dat";
    char missing[] = "does-not-exist";
    char bytes[] = "abcdef";
    unsigned char buffer[32];
    u64 source = (uptr)bytes, path = (uptr)file, data = (uptr)buffer;
    if (read_file((uptr)missing, data, sizeof(buffer)) != (u64)-1 ||
        validate(data) != (u64)-1)
        halt(10);
    if (sync_file(path, 1) || sync_file(path, 2) || write_file(path, 1, source, 6) != 6 || write_file(path, 1, source, 2) != 2 ||
        write_file(path, 2, source + 2, 3) != 3 ||
        read_file(path, data, sizeof(buffer)) != 5)
        halt(11);
    for (unsigned idx = 0; idx < 5; idx++)
        if (buffer[idx] != (unsigned char)bytes[idx])
            halt(12);
    u64 page = page_size();
    if (memory_probe() || page < 512 || (page & (page - 1)))
        halt(13);
#ifndef __wasi__
    if (!identity())
        halt(14);
#ifndef _WIN32
    if (identity() != (u64)getpid())
        halt(14);
#endif
#endif
#ifndef _WIN32
    if (page != (u64)getpagesize())
        halt(14);
#endif
    check_services();
#ifndef __wasi__
    check_process_and_tcp();
#endif
#ifdef __linux__
    check_single_descriptor(path);
#endif
    if (echo_block(data, sizeof(buffer)) != 6 || echo_block(data, sizeof(buffer)) != 0)
        halt(15);
    if (report_error(source, 3) != 3)
        halt(16);
    halt(259);
}

#ifdef _WIN32
void start(void) { check(); }
#else
int main(void) { check(); }
#endif
"""


def build(work):
    source = work / "full.pa"
    examples = "".join((ROOT / "examples" / example).read_text() + "\n"
                       for example in ("os_io.pa", "os_file.pa"))
    baseline = FIXTURE + PID_FIXTURE + NETWORK_FIXTURE + examples
    source.write_text(baseline + TIME_FIXTURE + RUN_FIXTURE)
    without_run = work / "without-run.pa"
    without_run.write_text(baseline + TIME_FIXTURE)
    without_clock = work / "without-clock.pa"
    without_clock.write_text(baseline + RUN_FIXTURE)
    harness = work / "harness.c"
    harness.write_text(HARNESS)
    objects = {}
    for target in TARGETS:
        obj = work / f"{target}.o"
        input_file = {
            "i386-unknown-hurd": without_clock,
            "x86_64-unknown-fuchsia": without_run,
            "x86_64-unknown-haiku": without_run,
        }.get(target, source)
        subprocess.run([TOOL, input_file, "--target", target, "--emit", "obj", "-o", obj], check=True)
        symbols = subprocess.check_output(["llvm-nm", "-u", obj], text=True)
        if "windows" in target:
            expected = ("ReadFile", "WriteFile", "CreateFileW", "GetStdHandle",
                        "ExitProcess", "GetSystemInfo", "HeapAlloc", "NtFlushBuffersFile", "BCryptGenRandom")
            if re.search(r"\b(write|fopen|getpagesize)\b", symbols) or "chkstk" in symbols:
                raise RuntimeError(f"unexpected Windows dependencies for {target}: {symbols}")
            if target.startswith("i686") and "__imp__WriteFile@20" not in symbols:
                raise RuntimeError("i686 Windows WriteFile must use stdcall")
        else:
            expected = ("read", "write", "open", "_exit", "getpagesize", "malloc", "free", "fsync", "getenv", "poll")
            if "WriteFile" in symbols:
                raise RuntimeError(f"Win32 provider leaked into {target}: {symbols}")
        if not all(symbol in symbols for symbol in expected):
            raise RuntimeError(f"missing OS imports for {target}: {symbols}")
        objects[target] = obj

    wasi_source = work / "wasi.pa"
    wasi_source.write_text(FIXTURE + TIME_FIXTURE + examples)
    wasi_object = work / "wasi.o"
    subprocess.run([TOOL, wasi_source, "--target", WASI_TARGET, "--emit", "obj",
                    "-o", wasi_object], check=True)
    wasi_imports = subprocess.check_output(["llvm-nm", "-u", wasi_object], text=True)
    if "__wasilibc_open_nomode" not in wasi_imports or "getpid" in wasi_imports:
        raise RuntimeError(f"unexpected WASI ABI dependencies: {wasi_imports}")
    objects[WASI_TARGET] = wasi_object

    unbound = subprocess.check_output([TOOL, source, "--emit", "ir"], text=True)
    bound = subprocess.check_output([TOOL, source, "--emit", "ir", "--target", TARGETS[0]], text=True)
    if "declare i64 @asmx_os_write" not in unbound or "target triple =" in unbound:
        raise RuntimeError("target-independent IR does not expose the OS interface")
    if "target triple =" not in bound or "@WriteFile(" in bound:
        raise RuntimeError("target-bound Linux IR has incorrect dependencies")
    direct = re.search(r"define (?:\w+ )*i64 @direct_output\([^\n]*\{(.*?)\n\}", bound, re.S)
    if not direct or "@write(i32 1" not in direct[1] or " br " in direct[1]:
        raise RuntimeError("constant Linux output must lower to a direct call with no branch")
    for body, target, diagnostic in (
        (".func f()\n os_exit 0\n ret 1\n", TARGETS[0], "instruction after os_exit"),
        (".func f()\n os_write r, missing, 0, 1\n ret r\n", TARGETS[0], "undefined register missing"),
        (".func f()\n os_exit 0\n", "wasm32-unknown-unknown", "no OS backend"),
        (PID_FIXTURE, WASI_TARGET, "os_pid is unavailable"),
        (NETWORK_FIXTURE, WASI_TARGET, "is unavailable"),
        (RUN_FIXTURE, WASI_TARGET, "os_run is unavailable"),
        (".func asmx_os_exit()\n os_exit 0\n", TARGETS[0], "conflicts with the portable OS ABI"),
        (".extern f(x)\n.func g()\n call value, f\n ret value\n", TARGETS[0], "invalid call to f"),
        (".func g()\n ret 0\n.extern f(x)\n", TARGETS[0], "must precede functions"),
        (".func write()\n os_std out, 1\n os_write r, out, 0, 0\n ret r\n",
         TARGETS[0], "conflicts with an OS API"),
    ):
        bad = work / "bad-os.pa"
        bad.write_text(body)
        failed = subprocess.run([TOOL, bad, "--target", target], capture_output=True, text=True)
        if failed.returncode != 1 or diagnostic not in failed.stderr or failed.stdout:
            raise RuntimeError(f"unexpected OS diagnostic: {failed.stderr}")
    wasm = work / "external-os.o"
    subprocess.run([TOOL, source, "--target", "wasm32-unknown-unknown",
                    "--os-runtime", "external", "--emit", "obj", "-o", wasm], check=True)
    unresolved = subprocess.check_output(["llvm-nm", "-u", wasm], text=True)
    if "asmx_os_write" not in unresolved or "WriteFile" in unresolved:
        raise RuntimeError("the freestanding object did not preserve the external OS interface")
    return harness, objects


def check_process(command, work, env=None):
    wine = env is not None
    env = {**(os.environ if env is None else env), "ASMX_OS_TEST_VALUE": "测试", "ASMX_OS_TEST_EMPTY": ""}
    result = subprocess.run(command, cwd=work, input=b"abc\x00\r\n", capture_output=True,
                            timeout=100, env=env)
    stderr = result.stderr
    if wine:
        # Some packaged Wine launchers report their version on every invocation.
        stderr = re.sub(rb"\Awine version: [^\n]*\n", b"", stderr, count=1)
    if (result.returncode, result.stdout, stderr) != (3, b"abc\x00\r\n", b"abc"):
        raise RuntimeError(f"OS executable returned {result.returncode}, "
                           f"stdout={result.stdout!r}, stderr={result.stderr!r}")
    if (work / "asmx-测试.dat").read_bytes() != b"abcde":
        raise RuntimeError("the UTF-8 file path or truncation/append semantics did not survive")


def check_external_runtime(work):
    source = work / "external.pa"
    source.write_text(".func send(buffer)\n os_std out, @stdout\n"
                      " os_write count, out, buffer, 4\n ret count\n")
    provider = work / "provider.s"
    provider.write_text("""
.text
.globl asmx_os_std, asmx_os_write, _start
asmx_os_std:
    movq %rdi, %rax
    ret
asmx_os_write:
    movl $1, %eax
    syscall
    testq %rax, %rax
    jns 1f
    movq $-1, %rax
1:
    ret
_start:
    leaq message(%rip), %rdi
    call send
    cmpq $4, %rax
    setne %dil
    movzbl %dil, %edi
    movl $60, %eax
    syscall
message:
    .ascii "asmx"
.section .note.GNU-stack,"",@progbits
""")
    obj = work / "external.o"
    executable = work / "external"
    subprocess.run([TOOL, source, "--target", TARGETS[0], "--os-runtime", "external",
                    "--emit", "obj", "-o", obj], check=True)
    subprocess.run(["clang", "--no-default-config", "-fuse-ld=lld", "-nostdlib",
                    "-static", provider, obj, "-o", executable], check=True)
    if subprocess.check_output([executable]) != b"asmx":
        raise RuntimeError("custom assembly runtime failed")


def check_wasi(work, sysroot, harness, obj):
    library = sysroot / "lib" / WASI_TARGET
    executable = work / "asmx-os-wasi.wasm"
    subprocess.run(["clang", "--no-default-config", f"--target={WASI_TARGET}",
                    f"--sysroot={sysroot}", "-nostdlib", "-Wl,--fatal-warnings", "-O2",
                    str(library / "crt1-command.o"), harness, obj,
                    str(library / "libc.a"), "-o", executable], check=True)
    runner = work / "run-wasi.cjs"
    runner.write_text("""
const fs = require('node:fs');
const { WASI } = require('node:wasi');
const env = { ASMX_OS_TEST_VALUE: process.env.ASMX_OS_TEST_VALUE, ASMX_OS_TEST_EMPTY: '' };
const wasi = new WASI({ version: 'preview1', env, preopens: { '.': process.cwd() }, returnOnExit: true });
const moduleBytes = new WebAssembly.Module(fs.readFileSync(process.argv[2]));
const instance = new WebAssembly.Instance(moduleBytes, wasi.getImportObject());
process.exitCode = wasi.start(instance);
""")
    check_process(["node", "--no-warnings", runner, executable], work)
    print("Passed WASI Preview 1 runtime checks in Node.js.", flush=True)


@contextmanager
def wine_environment(work, wine):
    prefix = work / "wine"
    env = {**os.environ, "WINEPREFIX": str(prefix), "WINEARCH": "win64",
           "WINEDEBUG": "-all", "WINEDLLOVERRIDES": "mscoree,mshtml="}
    server = Path(wine).parent / "wineserver"
    server = server if server.is_file() else "wineserver"
    try:
        setup = subprocess.run([wine, "wineboot.exe", "-i"], env=env,
                               capture_output=True, timeout=100)
        if setup.returncode:
            raise RuntimeError(f"Wine initialization failed: {setup.stderr!r}")
        yield env
    finally:
        subprocess.run([server, "-k"], env=env, timeout=20)
        subprocess.run([server, "-w"], env=env, timeout=20, check=True)


def check_os(work, wine=None, wasi_sysroot=None):
    harness, objects = build(work)
    child_sh = work / "asmx-child"
    child_sh.write_text("#!/bin/sh\nexit 37\n")
    child_sh.chmod(0o755)
    executable = work / "asmx-os-linux"
    subprocess.run(["clang", "--no-default-config", "-O2", harness, objects[TARGETS[0]],
                    "-o", executable], check=True)
    check_process([executable], work)
    check_external_runtime(work)
    print(f"Passed OS lowering on {len(objects)} targets and Linux runtime checks.", flush=True)
    if wasi_sysroot:
        check_wasi(work, wasi_sysroot, harness, objects[WASI_TARGET])
    if wine:
        harness_obj = work / "harness.obj"
        target = "x86_64-pc-windows-msvc"
        subprocess.run(["clang", "--no-default-config", f"--target={target}", "-c",
                        "-O2", "-ffreestanding", "-fno-stack-protector",
                        harness, "-o", harness_obj], check=True)
        definition = work / "kernel32.def"
        definition.write_text("LIBRARY KERNEL32.dll\nEXPORTS\n" + "\n".join((
            "CloseHandle", "CreateFileW", "ExitProcess", "GetCurrentProcessId",
            "GetLastError", "GetProcessHeap", "GetStdHandle", "GetSystemInfo",
            "HeapAlloc", "HeapFree", "MultiByteToWideChar", "ReadFile", "WriteFile",
            "GetEnvironmentVariableW", "SetLastError", "WideCharToMultiByte", "Sleep", "GetTickCount64",
            "CreateProcessW", "WaitForSingleObject", "GetExitCodeProcess",
        )) + "\n")
        library = work / "kernel32.lib"
        subprocess.run(["llvm-dlltool", "-m", "i386:x86-64", "-d", definition, "-l", library], check=True)
        additional_libs = []
        for dll, symbols in (
            ("ntdll", ("NtFlushBuffersFile",)), ("bcrypt", ("BCryptGenRandom",)),
            ("ws2_32", ("WSAStartup", "WSACleanup", "socket", "closesocket", "listen", "bind",
                        "connect", "accept", "send", "recv", "htons", "htonl", "ntohs", "getsockname")),
        ):
            definition = work / f"{dll}.def"
            definition.write_text(f"LIBRARY {dll}.dll\nEXPORTS\n" + "\n".join(symbols) + "\n")
            import_lib = work / f"{dll}.lib"
            subprocess.run(["llvm-dlltool", "-m", "i386:x86-64", "-d", definition,
                            "-l", import_lib], check=True)
            additional_libs.append(import_lib)
        pe = work / "asmx-os-windows.exe"
        subprocess.run(["lld-link", "/entry:start", "/subsystem:console", f"/out:{pe}",
                        harness_obj, objects[target], library, *additional_libs], check=True)
        child_source = work / "child.c"
        child_source.write_text("__declspec(dllimport) void ExitProcess(unsigned);\n"
                                "void start(void) { ExitProcess(37); }\n")
        child_obj = work / "child.obj"
        subprocess.run(["clang", "--no-default-config", f"--target={target}",
                        "-c", "-O2", child_source, "-o", child_obj], check=True)
        subprocess.run(["lld-link", "/entry:start", "/subsystem:console",
                        f"/out:{work / 'asmx-child.exe'}", child_obj, library], check=True)
        with wine_environment(work, wine) as env:
            check_process([wine, pe], work, env)
        print("Passed x86-64 Windows runtime checks under Wine.", flush=True)


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--wine", help="run the x86-64 Windows executable using Wine")
    parser.add_argument("--wasi-sysroot", type=Path,
                        help="link and run the WASI Preview 1 fixture using this wasi-libc sysroot")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-os-test-") as folder:
        check_os(Path(folder), options.wine, options.wasi_sysroot)
