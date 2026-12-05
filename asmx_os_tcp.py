"""Blocking IPv4 TCP bindings. Handles are distinct from the file interface."""

# sockaddr_in starts with a length byte on BSD-derived ABIs.
LENGTH_BYTE = {
    "__APPLE__", "__FreeBSD__", "__NetBSD__", "__OpenBSD__", "__DragonFly__",
    "__GNU__", "__HAIKU__", "_AIX",
}
# MSG_NOSIGNAL is absent on some libc targets. Omit send on those targets
# until a per-socket alternative can preserve the no-signal contract.
NO_SIGNAL = {
    "__linux__": 0x4000, "__Fuchsia__": 0x4000, "__GNU__": 0x400,
    "__FreeBSD__": 0x20000, "__DragonFly__": 0x400, "__NetBSD__": 0x400,
    "__OpenBSD__": 0x400, "__APPLE__": 0x80000, "__sun": 0x200,
    "__HAIKU__": 0x800, "__CYGWIN__": 0x20, "_AIX": 0x100,
}
NT_STARTUP = {"WSAStartup": "i32(i16 zeroext, ptr)", "WSACleanup": "i32()"}


def address_body(has_length, address_size):
    if has_length:
        family = f"""  store i8 {address_size}, ptr %address, align 1
  %family = getelementptr i8, ptr %address, i32 1
  store i8 2, ptr %family, align 1
"""
    else:
        family = "  store i16 2, ptr %address, align 2\n"
    return family + f"""  %port_slot = getelementptr i8, ptr %address, i32 2
  %addr_slot = getelementptr i8, ptr %address, i32 4
  %pad = getelementptr i8, ptr %address, i32 8
  %port16 = trunc i64 %port to i16
  %ip32 = trunc i64 %ipv4 to i32
  %network_port = call i16 @htons(i16 zeroext %port16)
  %network_ip = call i32 @htonl(i32 %ip32)
  store i16 %network_port, ptr %port_slot, align 2
  store i32 %network_ip, ptr %addr_slot, align 4
  store [{address_size - 8} x i8] zeroinitializer, ptr %pad, align 8
"""


def socket_open(listen, has_length, address_size, sock_stream, windows):
    min_port = "0" if listen else "1"
    count_check = """  %bad_backlog = icmp ugt i64 %backlog, 2147483647
  %bad_endpoint = or i1 %bad_port, %bad_addr
  %invalid = or i1 %bad_endpoint, %bad_backlog
""" if listen else "  %invalid = or i1 %bad_port, %bad_addr\n"
    handle = "ptr" if windows else "i32"
    failed = "icmp eq ptr %socket, inttoptr (i64 -1 to ptr)" if windows else "icmp slt i32 %socket, 0"
    result = "ptrtoint ptr %socket to i64" if windows else "zext i32 %socket to i64"
    close = "closesocket" if windows else "close"
    cleanup_target = "cleanup" if windows else "failure"
    allocate = "  %wsadata = alloca [512 x i8], align 8\n" if windows else ""
    start = """  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)
  %ready = icmp eq i32 %started, 0
  br i1 %ready, label %socket_open, label %failure
socket_open:
""" if windows else ""
    cleanup = """cleanup:
  %released = call i32 @WSACleanup()
  br label %failure
""" if windows else ""
    call = "bind" if listen else "connect"
    invoke_listen = f"""listen:
  %queue = trunc i64 %backlog to i32
  %listen_status = call i32 @listen({handle} %socket, i32 %queue)
  %listening = icmp eq i32 %listen_status, 0
  br i1 %listening, label %success, label %close
""" if listen else ""
    opened = "listen" if listen else "success"
    return f"""entry:
  %address = alloca [{address_size} x i8], align 8
{allocate}  %below = icmp ult i64 %port, {min_port}
  %above = icmp ugt i64 %port, 65535
  %bad_port = or i1 %below, %above
  %bad_addr = icmp ugt i64 %ipv4, 4294967295
{count_check}  br i1 %invalid, label %failure, label %open
open:
{start}  %socket = call {handle} @socket(i32 2, i32 {sock_stream}, i32 0)
  %socket_failed = {failed}
  br i1 %socket_failed, label %{cleanup_target}, label %prepare
prepare:
{address_body(has_length, address_size)}  %status = call i32 @{call}({handle} %socket, ptr %address, i32 {address_size})
  %ok = icmp eq i32 %status, 0
  br i1 %ok, label %{opened}, label %close
{invoke_listen}success:
  %result = {result}
  ret i64 %result
close:
  %closed = call i32 @{close}({handle} %socket)
  br label %{cleanup_target}
{cleanup}failure:
  ret i64 -1
"""


def socket_accept(windows):
    handle = "ptr" if windows else "i32"
    convert = "inttoptr i64 %handle to ptr" if windows else "trunc i64 %handle to i32"
    invalid = "icmp eq i64 %handle, -1" if windows else "icmp ugt i64 %handle, 2147483647"
    failed = "icmp eq ptr %accepted, inttoptr (i64 -1 to ptr)" if windows else "icmp slt i32 %accepted, 0"
    result = "ptrtoint ptr %accepted to i64" if windows else "zext i32 %accepted to i64"
    cleanup_target = "cleanup" if windows else "failure"
    allocate = "  %wsadata = alloca [512 x i8], align 8\n" if windows else ""
    start = """  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)
  %ready = icmp eq i32 %started, 0
  br i1 %ready, label %accept, label %failure
accept:
""" if windows else ""
    cleanup = """cleanup:
  %released = call i32 @WSACleanup()
  br label %failure
""" if windows else ""
    return f"""entry:
{allocate}  %invalid = {invalid}
  br i1 %invalid, label %failure, label %start
start:
{start}  %listener = {convert}
  %accepted = call {handle} @accept({handle} %listener, ptr null, ptr null)
  %failed = {failed}
  br i1 %failed, label %{cleanup_target}, label %success
success:
  %result = {result}
  ret i64 %result
{cleanup}failure:
  ret i64 -1
"""


def socket_transfer(api, width, no_signal, windows):
    handle = "ptr" if windows else "i32"
    convert = "inttoptr i64 %handle to ptr" if windows else "trunc i64 %handle to i32"
    invalid = "icmp eq i64 %handle, -1" if windows else "icmp ugt i64 %handle, 2147483647"
    size = f"i{width}"
    count = "%count" if width == 32 else "%length"
    narrow = "  %count = trunc i64 %length to i32\n" if width == 32 else ""
    result = "%wide" if width == 32 else "%transferred"
    widen = "  %wide = sext i32 %transferred to i64\n" if width == 32 else ""
    return f"""entry:
  %bad_handle = {invalid}
  %bad_length = icmp ugt i64 %length, 2147483647
  %invalid = or i1 %bad_handle, %bad_length
  br i1 %invalid, label %failure, label %transfer
transfer:
  %native = {convert}
  %ptr = inttoptr i64 %buffer to ptr
{narrow}  %transferred = call {size} @{api}({handle} %native, ptr %ptr, {size} {count}, i32 {no_signal})
{widen}  ret i64 {result}
failure:
  ret i64 -1
"""


CLOSE_TCP = """entry:
  %invalid = {invalid}
  br i1 %invalid, label %fail, label %close
close:
  %socket = {convert}
  %status = call i32 @{api}({handle} %socket)
  %ok = icmp eq i32 %status, 0
  br i1 %ok, label %done, label %fail
done:
{cleanup}  ret i64 0
fail:
  ret i64 -1
"""


TCP_PORT = """entry:
  %address = alloca [{address_size} x i8], align 8
  %length = alloca i32, align 4
  %invalid = {invalid}
  br i1 %invalid, label %failure, label %query
query:
  store i32 {address_size}, ptr %length, align 4
  %socket = {convert}
  %status = call i32 @getsockname({handle} %socket, ptr %address, ptr %length)
  %read = icmp eq i32 %status, 0
  br i1 %read, label %done, label %failure
done:
  %port_slot = getelementptr i8, ptr %address, i32 2
  %network_port = load i16, ptr %port_slot, align 2
  %port = call zeroext i16 @ntohs(i16 zeroext %network_port)
  %result = zext i16 %port to i64
  ret i64 %result
failure:
  ret i64 -1
"""


def tcp_services(operations, platform, macros, width, windows=False):
    if not windows and platform not in NO_SIGNAL:
        return {}
    handle = "ptr" if windows else "i32"
    close = "closesocket" if windows else "close"
    imports = NT_STARTUP if windows else {}
    # Linux MIPS and Solaris use the historical socket type numbering.
    stream = 2 if platform == "__sun" or "__mips__" in macros else 1
    address_size = 32 if platform == "__HAIKU__" else 16
    services = {}
    for listen, api in ((False, "connect"), (True, "bind")):
        operation = "os_tcp_listen" if listen else "os_tcp_connect"
        if operation not in operations:
            continue
        dependencies = {
            "socket": f"{handle}(i32, i32, i32)",
            "htons": "zeroext i16(i16 zeroext)",
            "htonl": "i32(i32)",
            api: f"i32({handle}, ptr, i32)",
            close: f"i32({handle})",
            **imports,
        }
        if listen:
            dependencies["listen"] = f"i32({handle}, i32)"
        services[operation] = (socket_open(listen, platform in LENGTH_BYTE, address_size, stream, windows), dependencies)
    services["os_tcp_accept"] = (socket_accept(windows), {
        "accept": f"{handle}({handle}, ptr, ptr)", **imports,
    })
    for api in ("send", "recv"):
        no_signal = NO_SIGNAL[platform] if not windows and api == "send" else 0
        services[f"os_tcp_{api}"] = (socket_transfer(api, width, no_signal, windows), {
            api: f"i{width}({handle}, ptr, i{width}, i32)",
        })
    convert = "inttoptr i64 %handle to ptr" if windows else "trunc i64 %handle to i32"
    invalid = "icmp eq i64 %handle, -1" if windows else "icmp ugt i64 %handle, 2147483647"
    cleanup = "  %released = call i32 @WSACleanup()\n" if windows else ""
    services["os_tcp_port"] = (TCP_PORT.format(
        invalid=invalid, convert=convert, handle=handle, address_size=address_size
    ), {"getsockname": f"i32({handle}, ptr, ptr)", "ntohs": "zeroext i16(i16 zeroext)"})
    services["os_tcp_close"] = (CLOSE_TCP.format(
        invalid=invalid, convert=convert, api=close, handle=handle, cleanup=cleanup
    ), {close: f"i32({handle})", **({"WSACleanup": "i32()"} if windows else {})})
    return services
