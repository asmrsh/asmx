"""Synchronous direct process launch using the platform's normal executable ABI."""

# An interrupted wait must keep waiting for the child so it is reaped.
ERRNO = {
    "__linux__": "__errno_location",
    "__APPLE__": "__error",
    "__FreeBSD__": "__error",
    "__DragonFly__": "__errno_location",
    "__NetBSD__": "__errno",
    "__OpenBSD__": "__errno",
    "__GNU__": "__errno_location",
    "__sun": "___errno",
    "__CYGWIN__": "__errno",
    "_AIX": "_Errno",
}


def posix_process(platform, macros):
    errno = "__errno" if "__ANDROID__" in macros else ERRNO.get(platform)
    if errno is None:
        return {}
    imports = {
        "posix_spawn": "i32(ptr, ptr, ptr, ptr, ptr, ptr)",
        "waitpid": "i32(i32, ptr, i32)",
        errno: "ptr()",
    }
    if platform == "__APPLE__":
        environment = "  %global_env = call ptr @_NSGetEnviron()\n"
        imports["_NSGetEnviron"] = "ptr()"
    else:
        environment = ""
        imports["environ"] = "global ptr"
    env_slot = "%global_env" if environment else "@environ"
    eintr = 0x40000004 if platform == "__GNU__" else 4
    body = f"""entry:
  %argv = alloca [2 x ptr]
  %child = alloca i32, align 4
  %status = alloca i32, align 4
  %file = inttoptr i64 %path to ptr
  store ptr %file, ptr %argv
  %end = getelementptr ptr, ptr %argv, i32 1
  store ptr null, ptr %end
{environment}  %envp = load ptr, ptr {env_slot}
  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)
  %spawned = icmp eq i32 %spawn, 0
  br i1 %spawned, label %reap, label %fail
reap:
  %pid = load i32, ptr %child, align 4
  br label %wait
wait:
  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)
  %returned = icmp eq i32 %waited, %pid
  br i1 %returned, label %verify, label %interrupted
interrupted:
  %error_ptr = call ptr @{errno}()
  %error = load i32, ptr %error_ptr, align 4
  %retry = icmp eq i32 %error, {eintr}
  br i1 %retry, label %wait, label %fail
verify:
  %encoded = load i32, ptr %status, align 4
  %signal = and i32 %encoded, 127
  %exited = icmp eq i32 %signal, 0
  br i1 %exited, label %done, label %fail
done:
  %shifted = lshr i32 %encoded, 8
  %code = and i32 %shifted, 255
  %result = zext i32 %code to i64
  ret i64 %result
fail:
  ret i64 -1
"""
    return {"os_run": (body, imports)}


WINDOWS_RUN = """entry:
  %startup = alloca [{startup} x i8], align 8
  %process = alloca [24 x i8], align 8
  %status = alloca i32, align 4
  %utf8 = inttoptr i64 %path to ptr
  %size = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)
  %too_large = icmp ugt i32 %size, 32768
  %empty = icmp ule i32 %size, 1
  %invalid = or i1 %too_large, %empty
  br i1 %invalid, label %fail, label %allocate
allocate:
  %heap = call ptr @GetProcessHeap()
  %missing_heap = icmp eq ptr %heap, null
  br i1 %missing_heap, label %fail, label %reserve
reserve:
  %bytes = shl nuw i32 %size, 1
{extend}  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, {count})
  %allocated = icmp ne ptr %wide, null
  br i1 %allocated, label %convert, label %fail
convert:
  %copied = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %size)
  %converted = icmp eq i32 %copied, %size
  br i1 %converted, label %launch, label %release
launch:
  store [{startup} x i8] zeroinitializer, ptr %startup, align 8
  store i32 {startup}, ptr %startup, align 8
  %started = call i32 @CreateProcessW(ptr %wide, ptr null, ptr null, ptr null,
                                     i32 0, i32 0, ptr null, ptr null, ptr %startup, ptr %process)
  %spawned = icmp ne i32 %started, 0
  br label %release
release:
  %launched = phi i1 [ false, %convert ], [ %spawned, %launch ]
  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)
  br i1 %launched, label %wait, label %fail
wait:
  %handle = load ptr, ptr %process
  %thread_slot = getelementptr ptr, ptr %process, i32 1
  %thread = load ptr, ptr %thread_slot
  %thread_closed = call i32 @CloseHandle(ptr %thread)
  %waited = call i32 @WaitForSingleObject(ptr %handle, i32 -1)
  %signalled = icmp eq i32 %waited, 0
  br i1 %signalled, label %verify, label %close
verify:
  %exit_status = call i32 @GetExitCodeProcess(ptr %handle, ptr %status)
  %ok = icmp ne i32 %exit_status, 0
  br i1 %ok, label %done, label %close
done:
  %code = load i32, ptr %status, align 4
  %low = and i32 %code, 255
  %result = zext i32 %low to i64
  br label %close
close:
  %returned = phi i64 [ -1, %wait ], [ -1, %verify ], [ %result, %done ]
  %closed = call i32 @CloseHandle(ptr %handle)
  ret i64 %returned
fail:
  ret i64 -1
"""


def windows_process(width):
    extend = "  %wide_bytes = zext i32 %bytes to i64\n" if width == 64 else ""
    count = "i64 %wide_bytes" if width == 64 else "i32 %bytes"
    body = WINDOWS_RUN.format(startup=104 if width == 64 else 68, extend=extend, count=count)
    return {"os_run": (body, {
        "MultiByteToWideChar": "i32(i32, i32, ptr, i32, ptr, i32)",
        "CreateProcessW": "i32(ptr, ptr, ptr, ptr, i32, i32, ptr, ptr, ptr, ptr)",
        "WaitForSingleObject": "i32(ptr, i32)",
        "GetExitCodeProcess": "i32(ptr, ptr)",
        "CloseHandle": "i32(ptr)",
        "GetProcessHeap": "ptr()",
        "HeapAlloc": f"ptr(ptr, i32, i{width})",
        "HeapFree": "i32(ptr, i32, ptr)",
    })}
