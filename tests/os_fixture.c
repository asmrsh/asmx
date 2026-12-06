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
