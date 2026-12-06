typedef __UINT64_TYPE__ u64;
typedef unsigned vector __attribute__((vector_size(16)));

vector n64_vector(u64, vector, u64);

_Noreturn void _start(void) {
    vector result = n64_vector(0x1234, (vector){1, 0xdeadbeefU, 37, 0xffffffffU}, 0x1237);
    register unsigned long status __asm__("$4") =
        result[0] != 4 || result[1] != 0xdeadbef2U || result[2] != 40 || result[3] != 2;
    register unsigned long number __asm__("$2") = 5058;
    __asm__ volatile("syscall" :: "r"(status), "r"(number) : "memory");
    __builtin_unreachable();
}
