"""Target-specific LLVM lowering for the portable system interface."""

from asmx_os_process import posix_process, windows_process
from asmx_os_service import posix_services, wasi_services, windows_services
from asmx_os_tcp import tcp_services

PARAMETERS = {
    "os_std": ("stream",),
    "os_open": ("path", "mode"),
    "os_read": ("handle", "buffer", "length"),
    "os_write": ("handle", "buffer", "length"),
    "os_close": ("handle",),
    "os_sync": ("handle",),
    "os_alloc": ("length",),
    "os_free": ("address",),
    "os_env": ("name", "buffer", "capacity"),
    "os_monotonic_ms": (),
    "os_random": ("buffer", "length"),
    "os_sleep": ("milliseconds",),
    "os_run": ("path",),
    "os_spawn": ("path", "arguments", "count", "stdio"),
    "os_wait": ("process",),
    "os_process_terminate": ("process",),
    "os_seek": ("handle", "offset", "origin"),
    "os_stat": ("path", "record"),
    "os_fstat": ("handle", "record"),
    "os_mkdir": ("path",),
    "os_rmdir": ("path",),
    "os_unlink": ("path",),
    "os_rename": ("from_path", "to_path"),
    "os_dir_open": ("path",),
    "os_dir_next": ("iterator", "buffer", "capacity"),
    "os_dir_close": ("iterator",),
    "os_tcp_connect": ("ipv4", "port"),
    "os_tcp_listen": ("ipv4", "port", "backlog"),
    "os_tcp_accept": ("handle",),
    "os_tcp_port": ("handle",),
    "os_tcp_send": ("handle", "buffer", "length"),
    "os_tcp_recv": ("handle", "buffer", "length"),
    "os_tcp_close": ("handle",),
    "os_pid": (),
    "os_page_size": (),
    "os_exit": ("status",),
}
LITERALS = {
    "stream": {"@stdin": "0", "@stdout": "1", "@stderr": "2"},
    "mode": {"@read": "0", "@truncate": "1", "@append": "2"},
    "origin": {"@start": "0", "@current": "1", "@end": "2"},
}
SDK_PROCESS = {"os_spawn", "os_wait", "os_process_terminate"}
SDK_OPERATIONS = SDK_PROCESS | {
    "os_seek", "os_stat", "os_fstat", "os_mkdir", "os_rmdir", "os_unlink",
    "os_rename", "os_dir_open", "os_dir_next", "os_dir_close",
}
# Values from the target libc's fcntl.h: read, write, create, truncate, append.
POSIX_OPEN = {
    "__linux__": (0, 1, 0x40, 0x200, 0x400),
    "__APPLE__": (0, 1, 0x200, 0x400, 8),
    "__FreeBSD__": (0, 1, 0x200, 0x400, 8),
    "__NetBSD__": (0, 1, 0x200, 0x400, 8),
    "__OpenBSD__": (0, 1, 0x200, 0x400, 8),
    "__DragonFly__": (0, 1, 0x200, 0x400, 8),
    "__CYGWIN__": (0, 1, 0x200, 0x400, 8),
    "__sun": (0, 1, 0x100, 0x200, 8),
    "_AIX": (0, 1, 0x100, 0x200, 8),
    "__HAIKU__": (0, 1, 0x200, 0x400, 0x800),
    "__GNU__": (1, 2, 0x10, 0x10000, 0x100),
    "__Fuchsia__": (0, 1, 0x40, 0x200, 0x400),
}


def open_flags(platform, macros):
    if platform == "__linux__":
        # Legacy Linux architectures override the generic UAPI flag numbers.
        if "__mips__" in macros:
            return 0, 1, 0x100, 0x200, 8
        if "__sparc__" in macros or "__alpha__" in macros:
            return 0, 1, 0x200, 0x400, 8
    return POSIX_OPEN[platform]


def open_modes(read, write, create, truncate, append):
    return (f"@asmx.os.modes = private unnamed_addr constant [3 x i32] "
            f"[i32 {read}, i32 {write | create | truncate}, i32 {write | create | append}]")


def symbol(operation):
    return f"asmx_{operation}"


def signature(operation):
    result = "void" if operation == "os_exit" else "i64"
    params = ", ".join(f"i64 %{name}" for name in PARAMETERS[operation])
    return f"{result} @{symbol(operation)}({params})"


def ir_declarations(operations):
    return "\n".join(
        f"declare {signature(op)}{' noreturn' if op == 'os_exit' else ''}"
        for op in sorted(operations)
    )


def implementation(operation, body, attributes="alwaysinline"):
    return f"define internal {signature(operation)} {attributes} {{\n{body}}}\n"


def transfer_body(api, width, windows):
    length = "%length"
    args = ["ptr %native_handle"] if windows else ["i32 %fd"]
    handle = ("  %native_handle = inttoptr i64 %handle to ptr\n" if windows
              else "  %fd = trunc i64 %handle to i32\n")
    result = "%result"
    if width == 32:
        length = "%count"
        handle += "  %count = trunc i64 %length to i32\n"
        result = "%extended"
    args.extend(("ptr %ptr", f"i{width} {length}"))
    entry = """entry:
{alloca}  %bad_length = icmp ugt i64 %length, 2147483647
  %bad_handle = {handle_check}
  %invalid = or i1 %bad_length, %bad_handle
  br i1 %invalid, label %fail, label %transfer
transfer:
  %ptr = inttoptr i64 %buffer to ptr
{handle}""".format(
        alloca="  %transferred = alloca i32, align 4\n" if windows else "",
        handle_check="icmp eq i64 %handle, -1" if windows else "icmp ugt i64 %handle, 2147483647",
        handle=handle,
    )
    if windows:
        return entry + windows_transfer(api, ", ".join(args))
    body = f"  %result = call i{width} @{api}({', '.join(args)})\n"
    if width == 32:
        body += "  %extended = sext i32 %result to i64\n"
    return entry + body + f"""  ret i64 {result}
fail:
  ret i64 -1
"""


def windows_transfer(api, args):
    error = """read_error:
  %error = call i32 @GetLastError()
  switch i32 %error, label %fail [
    i32 38, label %eof
    i32 109, label %eof
    i32 234, label %done
  ]
eof:
  ret i64 0
""" if api == "ReadFile" else ""
    failure = "read_error" if error else "fail"
    return f"""  store i32 0, ptr %transferred, align 4
  %ok = call i32 @{api}({args}, ptr %transferred, ptr null)
  %success = icmp ne i32 %ok, 0
  br i1 %success, label %done, label %{failure}
{error}done:
  %bytes = load i32, ptr %transferred, align 4
  %result = zext i32 %bytes to i64
  ret i64 %result
fail:
  ret i64 -1
"""


def exit_body(api):
    return f"""entry:
  %low = trunc i64 %status to i32
  %code = and i32 %low, 255
  call void @{api}(i32 %code)
  unreachable
"""


def unsigned_result(api):
    return f"""entry:
  %native = call i32 @{api}()
  %value = zext i32 %native to i64
  ret i64 %value
"""


STD_POSIX = """entry:
  %valid = icmp ule i64 %stream, 2
  %fd = select i1 %valid, i64 %stream, i64 -1
  ret i64 %fd
"""

STD_WINDOWS = """entry:
  %valid = icmp ule i64 %stream, 2
  br i1 %valid, label %fetch, label %fail
fetch:
  %index = trunc i64 %stream to i32
  %selector = sub i32 -10, %index
  %native = call ptr @GetStdHandle(i32 %selector)
  %missing = icmp eq ptr %native, null
  %invalid = icmp eq ptr %native, inttoptr (i64 -1 to ptr)
  %failed = or i1 %missing, %invalid
  %handle = ptrtoint ptr %native to i64
  %result = select i1 %failed, i64 -1, i64 %handle
  ret i64 %result
fail:
  ret i64 -1
"""

# Both libc ABIs can open a handle directly, including when only one slot remains.
OPEN_DESCRIPTOR = """entry:
  %valid = icmp ule i64 %mode, 2
  br i1 %valid, label %open, label %fail
open:
  %ptr = inttoptr i64 %path to ptr
  %slot = getelementptr inbounds [3 x i32], ptr @asmx.os.modes, i64 0, i64 %mode
  %flags = load i32, ptr %slot, align 4
  %fd = call {api}
  %result = sext i32 %fd to i64
  ret i64 %result
fail:
  ret i64 -1
"""
OPEN_POSIX = OPEN_DESCRIPTOR.format(api="i32 (ptr, i32, ...) @open(ptr %ptr, i32 %flags, i32 438)")
OPEN_WASI = OPEN_DESCRIPTOR.format(api="i32 @__wasilibc_open_nomode(ptr %ptr, i32 %flags)")
OPEN_WASI_DATA = open_modes(0x04000000, 0x10000000, 0x1000, 0x8000, 1)

# Win32 file selectors in portable mode order: read, truncate, append.
OPEN_WINDOWS_DATA = """@asmx.os.access = private unnamed_addr constant [3 x i32] [i32 -2147483648, i32 1073741824, i32 4]
@asmx.os.disposition = private unnamed_addr constant [3 x i32] [i32 3, i32 2, i32 4]
"""
OPEN_WINDOWS = """entry:
  %valid = icmp ule i64 %mode, 2
  br i1 %valid, label %measure, label %fail
measure:
  %utf8 = inttoptr i64 %path to ptr
  %count = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)
  %above_limit = icmp ugt i32 %count, 32768
  %empty = icmp eq i32 %count, 0
  %invalid = or i1 %above_limit, %empty
  br i1 %invalid, label %fail, label %allocate
allocate:
  %heap = call ptr @GetProcessHeap()
  %missing_heap = icmp eq ptr %heap, null
  br i1 %missing_heap, label %fail, label %reserve
reserve:
  %bytes = shl nuw i32 %count, 1
{heap_size}  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, {size})
  %missing_buffer = icmp eq ptr %wide, null
  br i1 %missing_buffer, label %fail, label %convert
convert:
  %copied = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %count)
  %converted = icmp eq i32 %copied, %count
  br i1 %converted, label %open, label %release
open:
  %access_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.access, i64 0, i64 %mode
  %access = load i32, ptr %access_slot, align 4
  %disposition_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.disposition, i64 0, i64 %mode
  %disposition = load i32, ptr %disposition_slot, align 4
  %native = call ptr @CreateFileW(ptr %wide, i32 %access, i32 7, ptr null, i32 %disposition, i32 128, ptr null)
  %invalid_handle = icmp eq ptr %native, inttoptr (i64 -1 to ptr)
  %handle = ptrtoint ptr %native to i64
  %opened = select i1 %invalid_handle, i64 -1, i64 %handle
  br label %release
release:
  %result = phi i64 [ -1, %convert ], [ %opened, %open ]
  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)
  ret i64 %result
fail:
  ret i64 -1
"""

HANDLE_POSIX = """entry:
  %valid = icmp ule i64 %handle, 2147483647
  br i1 %valid, label %close, label %fail
close:
  %fd = trunc i64 %handle to i32
  %status = call i32 @{api}(i32 %fd)
  %result = sext i32 %status to i64
  ret i64 %result
fail:
  ret i64 -1
"""
HANDLE_WINDOWS = """entry:
  %missing = icmp eq i64 %handle, -1
  br i1 %missing, label %fail, label %close
close:
  %native = inttoptr i64 %handle to ptr
  %status = call i32 @{api}(ptr %native)
  %success = icmp ne i32 %status, 0
  %result = select i1 %success, i64 0, i64 -1
  ret i64 %result
fail:
  ret i64 -1
"""

SYNC_WINDOWS = """entry:
  %io_status = alloca [2 x ptr], align 8
  %missing = icmp eq i64 %handle, -1
  br i1 %missing, label %fail, label %flush
flush:
  %native = inttoptr i64 %handle to ptr
  %status = call i32 @NtFlushBuffersFile(ptr %native, ptr %io_status)
  %success = icmp sge i32 %status, 0
  %result = select i1 %success, i64 0, i64 -1
  ret i64 %result
fail:
  ret i64 -1
"""


def alloc_body(width, windows):
    size_type = f"i{width}"
    if width == 32:
        bounds = """  %out_of_range = icmp ugt i64 %length, 4294967295
  %invalid = or i1 %empty, %out_of_range
"""
        convert = "  %size = trunc i64 %length to i32\n"
        size = "%size"
        invalid = "%invalid"
    else:
        bounds = convert = ""
        size = "%length"
        invalid = "%empty"
    if windows:
        allocate = f"""  %heap = call ptr @GetProcessHeap()
  %missing = icmp eq ptr %heap, null
  br i1 %missing, label %fail, label %reserve
reserve:
  %ptr = call ptr @HeapAlloc(ptr %heap, i32 0, {size_type} {size})
"""
    else:
        allocate = f"  %ptr = call ptr @malloc({size_type} {size})\n"
    return f"""entry:
  %empty = icmp eq i64 %length, 0
{bounds}  br i1 {invalid}, label %fail, label %allocate
allocate:
{convert}{allocate}  %address = ptrtoint ptr %ptr to i64
  ret i64 %address
fail:
  ret i64 0
"""


FREE_POSIX = """entry:
  %ptr = inttoptr i64 %address to ptr
  call void @free(ptr %ptr)
  ret i64 0
"""

FREE_WINDOWS = """entry:
  %empty = icmp eq i64 %address, 0
  br i1 %empty, label %noop, label %release
release:
  %heap = call ptr @GetProcessHeap()
  %missing = icmp eq ptr %heap, null
  br i1 %missing, label %fail, label %free
free:
  %ptr = inttoptr i64 %address to ptr
  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %ptr)
  %success = icmp ne i32 %freed, 0
  %result = select i1 %success, i64 0, i64 -1
  ret i64 %result
noop:
  ret i64 0
fail:
  ret i64 -1
"""

PAGE_SIZE_WINDOWS = """entry:
  %info = alloca [48 x i8], align 8
  call void @GetSystemInfo(ptr %info)
  %slot = getelementptr inbounds i8, ptr %info, i64 4
  %page_size = load i32, ptr %slot, align 4
  %result = zext i32 %page_size to i64
  ret i64 %result
"""


def posix(operations, width):
    result = {
        "os_std": (STD_POSIX, {}),
        "os_open": (OPEN_POSIX, {"open": "i32(ptr, i32, ...)"}),
        "os_close": (HANDLE_POSIX.format(api="close"), {"close": "i32(i32)"}),
        "os_sync": (HANDLE_POSIX.format(api="fsync"), {"fsync": "i32(i32)"}),
        "os_alloc": (alloc_body(width, False), {"malloc": f"ptr(i{width})"}),
        "os_free": (FREE_POSIX, {"free": "void(ptr)"}),
        "os_pid": (unsigned_result("getpid"), {"getpid": "i32()"}),
        "os_page_size": (unsigned_result("getpagesize"), {"getpagesize": "i32()"}),
        "os_exit": (exit_body("_exit"), {"_exit": "void(i32) noreturn"}),
    }
    for operation in operations & {"os_read", "os_write"}:
        api = operation.removeprefix("os_")
        result[operation] = (transfer_body(api, width, False), {api: f"i{width}(i32, ptr, i{width})"})
    return result


def wasi(operations, width):
    result = posix(operations, width)
    del result["os_pid"]
    result["os_open"] = (OPEN_WASI, {"__wasilibc_open_nomode": "i32(ptr, i32)"})
    result.update(wasi_services())
    return result, OPEN_WASI_DATA


def windows(operations, width):
    wide_size = "  %size = zext i32 %bytes to i64\n" if width == 64 else ""
    size_operand = "i64 %size" if width == 64 else "i32 %bytes"
    result = {
        "os_std": (STD_WINDOWS, {"GetStdHandle": "ptr(i32)"}),
        "os_open": (OPEN_WINDOWS.format(heap_size=wide_size, size=size_operand), {
            "MultiByteToWideChar": "i32(i32, i32, ptr, i32, ptr, i32)",
            "CreateFileW": "ptr(ptr, i32, i32, ptr, i32, i32, ptr)",
            "GetProcessHeap": "ptr()",
            "HeapAlloc": f"ptr(ptr, i32, i{width})",
            "HeapFree": "i32(ptr, i32, ptr)",
        }),
        "os_close": (HANDLE_WINDOWS.format(api="CloseHandle"), {"CloseHandle": "i32(ptr)"}),
        "os_sync": (SYNC_WINDOWS, {"NtFlushBuffersFile": "i32(ptr, ptr)"}),
        "os_alloc": (alloc_body(width, True), {
            "GetProcessHeap": "ptr()", "HeapAlloc": f"ptr(ptr, i32, i{width})",
        }),
        "os_free": (FREE_WINDOWS, {"GetProcessHeap": "ptr()", "HeapFree": "i32(ptr, i32, ptr)"}),
        "os_pid": (unsigned_result("GetCurrentProcessId"), {"GetCurrentProcessId": "i32()"}),
        "os_page_size": (PAGE_SIZE_WINDOWS, {"GetSystemInfo": "void(ptr)"}),
        "os_exit": (exit_body("ExitProcess"), {"ExitProcess": "void(i32) noreturn"}),
    }
    for operation in operations & {"os_read", "os_write"}:
        api = "ReadFile" if operation == "os_read" else "WriteFile"
        imports = {api: "i32(ptr, ptr, i32, ptr, ptr)"}
        if operation == "os_read":
            imports["GetLastError"] = "i32()"
        result[operation] = (transfer_body(api, 32, True), imports)
    result.update(windows_services(width))
    return result, OPEN_WINDOWS_DATA


def bind_os(operations, definitions, target, predefined_macros):
    macros = {fields[1]: fields[2] for line in predefined_macros.splitlines()
              if len(fields := line.split(maxsplit=2)) == 3 and fields[0] == "#define"}
    used = operations.keys()
    linkage = cc = ""
    is_wasi = "__wasip1__" in macros or ("__wasi__" in macros and target.endswith("-wasi"))
    platform = next((name for name in POSIX_OPEN if name in macros), None)
    is_windows = "_WIN32" in macros and platform is None
    if not (is_wasi or platform or is_windows):
        raise ValueError(f"line {min(operations.values())}: no OS backend for target {target}")
    size = macros.get("__SIZEOF_SIZE_T__")
    if size not in {"4", "8"}:
        raise ValueError(f"unsupported size_t width for OS instructions on {target}")
    width = int(size) * 8
    if is_wasi:
        backend, data = wasi(used, width)
    elif platform:
        flags = open_flags(platform, macros)
        backend, data = posix(used, width), open_modes(*flags)
        backend.update(posix_services(platform, width, flags[0], macros, target))
        backend.update(tcp_services(used, platform, macros, width))
        backend.update(posix_process(platform, macros))
    else:
        backend, data = windows(used, width)
        backend.update(tcp_services(used, None, macros, 32, windows=True))
        backend.update(windows_process(width))
        linkage = "dllimport "
        if "__i386__" in macros:
            cc = "x86_stdcallcc "

    bodies = []
    imports = {}
    for operation in sorted(used):
        if operation in SDK_OPERATIONS:
            if operation in SDK_PROCESS and (is_wasi or platform == "__Fuchsia__"):
                raise ValueError(f"line {operations[operation]}: {operation} is unavailable on {target}")
            continue
        if operation not in backend:
            raise ValueError(f"line {operations[operation]}: {operation} is unavailable on {target}")
        body, calls = backend[operation]
        imports.update(calls)
        if cc:
            body = body.replace("call ", f"call {cc}")
        # Share the larger UTF-8 conversion path between call sites.
        attributes = "alwaysinline noreturn" if operation == "os_exit" else "alwaysinline"
        if is_windows and operation in {"os_open", "os_env", "os_run"}:
            attributes = "noinline"
        bodies.append(implementation(operation, body, attributes))
    if conflict := imports.keys() & definitions:
        raise ValueError(f"function {min(conflict)} conflicts with an OS API on {target}")
    declarations = []
    for name, declaration in sorted(imports.items()):
        if declaration.startswith("global "):
            declarations.append(f"@{name} = external {declaration}")
            continue
        result, args = declaration.split("(", 1)
        declarations.append(f"declare {linkage}{cc}{result} @{name}({args}")
    return "\n".join([*declarations, ir_declarations(used & SDK_OPERATIONS),
                      data if "os_open" in used else "", *bodies])
