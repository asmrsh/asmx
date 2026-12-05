"""Environment, clock, and entropy bindings for the portable OS instructions."""

# POSIX clock IDs are libc ABI values. Windows uses GetTickCount64 instead.
MONOTONIC_CLOCK = {
    "__linux__": 1, "__GNU__": 1, "__Fuchsia__": 1,
    "__APPLE__": 6, "__FreeBSD__": 4, "__DragonFly__": 4,
    "__NetBSD__": 3, "__OpenBSD__": 3, "__sun": 4,
    "__HAIKU__": 0, "__CYGWIN__": 4, "_AIX": 10,
}
POLL_ULONG = {"__linux__", "__GNU__", "__sun", "__HAIKU__"}


def posix_environment(width):
    size = f"i{width}"
    result = "%required" if width == 64 else "%wide"
    widen = "" if width == 64 else "  %wide = zext i32 %required to i64\n"
    return f"""entry:
  %invalid = icmp ugt i64 %capacity, 2147483647
  br i1 %invalid, label %fail, label %lookup
lookup:
  %key = inttoptr i64 %name to ptr
  %value = call ptr @getenv(ptr %key)
  %missing = icmp eq ptr %value, null
  br i1 %missing, label %fail, label %measure
measure:
  %length = call {size} @strlen(ptr %value)
  %required = add {size} %length, 1
{widen}  %fits = icmp ule i64 {result}, %capacity
  br i1 %fits, label %copy, label %done
copy:
  %out = inttoptr i64 %buffer to ptr
  %copied = call ptr @memcpy(ptr %out, ptr %value, {size} %required)
  br label %done
done:
  ret i64 {result}
fail:
  ret i64 -1
"""


def posix_random(width, read_flag):
    size = f"i{width}"
    remaining = "%remaining" if width == 64 else "%remaining32"
    received = "%read" if width == 64 else "%received"
    narrow = "" if width == 64 else "  %remaining32 = trunc i64 %remaining to i32\n"
    widen = "" if width == 64 else "  %received = zext i32 %read to i64\n"
    return f"""entry:
  %is_empty = icmp eq i64 %length, 0
  br i1 %is_empty, label %done, label %validate
validate:
  %too_large = icmp ugt i64 %length, 256
  br i1 %too_large, label %fail, label %open
open:
  %dev = alloca [13 x i8], align 1
  store [13 x i8] c"/dev/urandom\\00", ptr %dev, align 1
  %fd = call i32 (ptr, i32, ...) @open(ptr %dev, i32 {read_flag})
  %is_open = icmp sge i32 %fd, 0
  br i1 %is_open, label %begin, label %fail
begin:
  %ptr = inttoptr i64 %buffer to ptr
  br label %loop
loop:
  %offset = phi i64 [ 0, %begin ], [ %next, %advance ]
  %address = getelementptr i8, ptr %ptr, i64 %offset
  %remaining = sub i64 %length, %offset
{narrow}  %read = call {size} @read(i32 %fd, ptr %address, {size} {remaining})
  %progress = icmp sgt {size} %read, 0
  br i1 %progress, label %advance, label %release
advance:
{widen}  %next = add i64 %offset, {received}
  %complete = icmp eq i64 %next, %length
  br i1 %complete, label %release, label %loop
release:
  %result = phi i64 [ 0, %advance ], [ -1, %loop ]
  %closed = call i32 @close(i32 %fd)
  ret i64 %result
done:
  ret i64 0
fail:
  ret i64 -1
"""


SLEEP = """entry:
  %valid = icmp ule i64 %milliseconds, 2147483647
  br i1 %valid, label %wait, label %fail
wait:
  %delay = trunc i64 %milliseconds to i32
{body}fail:
  ret i64 -1
"""


def posix_sleep(nfds_width):
    return SLEEP.format(body=f"""  %polled = call i32 @poll(ptr null, i{nfds_width} 0, i32 %delay)
  %result = sext i32 %polled to i64
  ret i64 %result
""")


def posix_clock(clock, time_width, api):
    size = f"i{time_width}"
    result = "%ms" if time_width == 64 else "%extended_ms"
    if time_width == 64:
        calculation = """  %whole_ms = mul i64 %seconds, 1000
  %fraction_ms = udiv i64 %nanos, 1000000
  %ms = add i64 %whole_ms, %fraction_ms
"""
    else:
        calculation = """  %wide_seconds = zext i32 %seconds to i64
  %whole_ms = mul i64 %wide_seconds, 1000
  %fraction_ms = udiv i32 %nanos, 1000000
  %wide_fraction = zext i32 %fraction_ms to i64
  %extended_ms = add i64 %whole_ms, %wide_fraction
"""
    return f"""entry:
  %timespec = alloca [2 x {size}], align {time_width // 8}
  %status = call i32 @{api}(i32 {clock}, ptr %timespec)
  %ok = icmp eq i32 %status, 0
  br i1 %ok, label %read, label %fail
read:
  %seconds = load {size}, ptr %timespec, align {time_width // 8}
  %fraction = getelementptr {size}, ptr %timespec, i32 1
  %nanos = load {size}, ptr %fraction, align {time_width // 8}
{calculation}  ret i64 {result}
fail:
  ret i64 -1
"""


def posix_services(platform, width, read_flag, macros, target):
    nfds = width if platform in POLL_ULONG and "__ANDROID__" not in macros else 32
    services = {
        "os_env": (posix_environment(width), {
            "getenv": "ptr(ptr)", "strlen": f"i{width}(ptr)",
            "memcpy": f"ptr(ptr, ptr, i{width})",
        }),
        "os_sleep": (posix_sleep(nfds), {"poll": f"i32(ptr, i{nfds}, i32)"}),
        "os_random": (posix_random(width, read_flag), {
            "open": "i32(ptr, i32, ...)", "read": f"i{width}(i32, ptr, i{width})",
            "close": "i32(i32)",
        }),
    }
    if platform in {"__linux__", "__FreeBSD__"} and "__ANDROID__" not in macros:
        services["os_random"] = (
            bounded_entropy(f"i32 @getentropy(ptr %ptr, i{width} {{length}})", width),
            {"getentropy": f"i32(ptr, i{width})"},
        )
    elif platform == "__Fuchsia__":
        services["os_random"] = (
            bounded_entropy(f"void @zx_cprng_draw(ptr %ptr, i{width} {{length}})", width),
            {"zx_cprng_draw": f"void(ptr, i{width})"},
        )
    # LP64 timespec uses two 64-bit fields on these targets. Legacy Linux
    # glibc/Bionic exports the time32 symbol on these 32-bit architectures.
    legacy_linux = (platform == "__linux__" and "__x86_64__" not in macros
                    and "__riscv" not in macros and "musl" not in target
                    and ("gnu" in target or "__ANDROID__" in macros))
    if macros.get("__SIZEOF_LONG__") == "8" or legacy_linux:
        api = "__clock_gettime50" if platform == "__NetBSD__" else "clock_gettime"
        services["os_monotonic_ms"] = (
            posix_clock(MONOTONIC_CLOCK[platform], width, api), {api: "i32(i32, ptr)"}
        )
    return services


WASI_CLOCK = """entry:
  %ticks = alloca i64, align 8
  %status = call i32 @__wasi_clock_time_get(i32 1, i64 1000000, ptr %ticks)
  %success = icmp eq i32 %status, 0
  br i1 %success, label %ready, label %fail
ready:
  %ns = load i64, ptr %ticks, align 8
  %ms = udiv i64 %ns, 1000000
  ret i64 %ms
fail:
  ret i64 -1
"""


def bounded_entropy(call, width):
    length = "%count" if width == 32 else "%length"
    narrow = "  %count = trunc i64 %length to i32\n" if width == 32 else ""
    invocation = call.format(length=length)
    if call.startswith("void"):
        generate = f"  call {invocation}\n  br label %done\n"
    else:
        generate = (f"  %status = call {invocation}\n"
                    "  %ok = icmp eq i32 %status, 0\n"
                    "  br i1 %ok, label %done, label %fail\n")
    return f"""entry:
  %empty = icmp eq i64 %length, 0
  br i1 %empty, label %done, label %validate
validate:
  %fits = icmp ule i64 %length, 256
  br i1 %fits, label %random, label %fail
random:
  %ptr = inttoptr i64 %buffer to ptr
{narrow}{generate}done:
  ret i64 0
fail:
  ret i64 -1
"""


def wasi_services():
    return {
        "os_env": (posix_environment(32), {
            "getenv": "ptr(ptr)", "strlen": "i32(ptr)", "memcpy": "ptr(ptr, ptr, i32)",
        }),
        "os_sleep": (posix_sleep(32), {"poll": "i32(ptr, i32, i32)"}),
        "os_random": (bounded_entropy("i32 @__wasi_random_get(ptr %ptr, i32 {length})", 32),
                      {"__wasi_random_get": "i32(ptr, i32)"}),
        "os_monotonic_ms": (WASI_CLOCK, {"__wasi_clock_time_get": "i32(i32, i64, ptr)"}),
    }


WINDOWS_ENV = """entry:
  %key = alloca [256 x i16], align 2
  %valid = icmp ule i64 %capacity, 2147483647
  br i1 %valid, label %convert_name, label %fail
convert_name:
  %name_ptr = inttoptr i64 %name to ptr
  %name_count = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %name_ptr, i32 -1, ptr %key, i32 256)
  %valid_key = icmp ugt i32 %name_count, 1
  br i1 %valid_key, label %lookup, label %fail
lookup:
  call void @SetLastError(i32 0)
  %size = call i32 @GetEnvironmentVariableW(ptr %key, ptr null, i32 0)
  %size_is_zero = icmp eq i32 %size, 0
  br i1 %size_is_zero, label %maybe_empty, label %allocate
maybe_empty:
  %error = call i32 @GetLastError()
  %is_empty = icmp eq i32 %error, 0
  br i1 %is_empty, label %empty, label %fail
empty:
  %room = icmp ne i64 %capacity, 0
  br i1 %room, label %write_empty, label %report_empty
write_empty:
  %output_empty = inttoptr i64 %buffer to ptr
  store i8 0, ptr %output_empty
  br label %report_empty
report_empty:
  ret i64 1
allocate:
  %heap = call ptr @GetProcessHeap()
  %heap_ok = icmp ne ptr %heap, null
  %bounded = icmp ule i32 %size, 32768
  %can_allocate = and i1 %bounded, %heap_ok
  br i1 %can_allocate, label %reserve, label %fail
reserve:
  %bytes = shl nuw i32 %size, 1
{extend}  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, {bytes})
  %allocated = icmp ne ptr %wide, null
  br i1 %allocated, label %fetch, label %fail
fetch:
  call void @SetLastError(i32 0)
  %copied = call i32 @GetEnvironmentVariableW(ptr %key, ptr %wide, i32 %size)
  %fits = icmp ult i32 %copied, %size
  %returned = icmp ne i32 %copied, 0
  br i1 %returned, label %check_capacity, label %check_empty
check_capacity:
  br i1 %fits, label %measure, label %release
check_empty:
  %changed_error = call i32 @GetLastError()
  %still_exists = icmp eq i32 %changed_error, 0
  br i1 %still_exists, label %prepare_empty, label %release
prepare_empty:
  store i16 0, ptr %wide, align 2
  br label %measure
measure:
  %needed = call i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr null, i32 0, ptr null, ptr null)
  %has_size = icmp ne i32 %needed, 0
  br i1 %has_size, label %size_ok, label %release
size_ok:
  %required = zext i32 %needed to i64
  %room_for_value = icmp ule i64 %required, %capacity
  br i1 %room_for_value, label %convert, label %release
convert:
  %output = inttoptr i64 %buffer to ptr
  %count = call i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr %output, i32 %needed, ptr null, ptr null)
  %success = icmp eq i32 %count, %needed
  %converted = select i1 %success, i64 %required, i64 -1
  br label %release
release:
  %result = phi i64 [ -1, %check_capacity ], [ -1, %check_empty ], [ -1, %measure ],
                    [ %required, %size_ok ], [ %converted, %convert ]
  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)
  ret i64 %result
fail:
  ret i64 -1
"""


def windows_services(width):
    extend = "  %wide_bytes = zext i32 %bytes to i64\n" if width == 64 else ""
    count = "i64 %wide_bytes" if width == 64 else "i32 %bytes"
    return {
        "os_env": (WINDOWS_ENV.format(extend=extend, bytes=count), {
            "MultiByteToWideChar": "i32(i32, i32, ptr, i32, ptr, i32)",
            "WideCharToMultiByte": "i32(i32, i32, ptr, i32, ptr, i32, ptr, ptr)",
            "GetEnvironmentVariableW": "i32(ptr, ptr, i32)",
            "SetLastError": "void(i32)", "GetLastError": "i32()",
            "GetProcessHeap": "ptr()", "HeapAlloc": f"ptr(ptr, i32, i{width})",
            "HeapFree": "i32(ptr, i32, ptr)",
        }),
        "os_sleep": (SLEEP.format(body="  call void @Sleep(i32 %delay)\n  ret i64 0\n"),
                     {"Sleep": "void(i32)"}),
        "os_random": (bounded_entropy("i32 @BCryptGenRandom(ptr null, ptr %ptr, i32 {length}, i32 2)", 32),
                      {"BCryptGenRandom": "i32(ptr, ptr, i32, i32)"}),
        "os_monotonic_ms": ("entry:\n  %ms = call i64 @GetTickCount64()\n  ret i64 %ms\n",
                            {"GetTickCount64": "i64()"}),
    }
