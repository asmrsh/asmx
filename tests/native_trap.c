#include <signal.h>
#include <sys/wait.h>
#include <unistd.h>

unsigned asmx_mips_add_mips(unsigned, unsigned);
unsigned asmx_mips_add_mipsel(unsigned, unsigned);
unsigned asmx_mips_sub_mips(unsigned, unsigned);
unsigned asmx_mips_sub_mipsel(unsigned, unsigned);
unsigned asmx_mips_check_mips(unsigned, unsigned);
unsigned asmx_mips_check_mipsel(unsigned, unsigned);
typedef unsigned long long u64;
u64 asmx_native_div_word(unsigned, unsigned);
u64 asmx_native_div_unsigned(u64, u64, u64, void *);
u64 asmx_native_div_signed(u64, u64, u64, void *);

static unsigned divide_word(unsigned a, unsigned b) {
    return (unsigned)asmx_native_div_word(a, b);
}

static unsigned divide_quad_overflow(unsigned a, unsigned b) {
    unsigned char bytes[8];
    return (unsigned)asmx_native_div_unsigned(1, a, b, bytes);
}

static unsigned divide_quad_signed(unsigned a, unsigned b) {
    unsigned char bytes[8];
    return (unsigned)asmx_native_div_signed((u64)a << 32, (u64)-1, (u64)(int)b, bytes);
}

static int traps(unsigned (*function)(unsigned, unsigned), unsigned a, unsigned b) {
    pid_t child = fork();
    if (child < 0)
        return 0;
    if (child == 0) {
        function(a, b);
        _exit(0);
    }
    int status;
    if (waitpid(child, &status, 0) != child || !WIFSIGNALED(status))
        return 0;
    return WTERMSIG(status) == SIGILL || WTERMSIG(status) == SIGTRAP;
}

int main(void) {
    if (asmx_mips_add_mips((unsigned)-10, 7) != (unsigned)-3 ||
        asmx_mips_add_mipsel((unsigned)-10, 7) != (unsigned)-3 ||
        asmx_mips_sub_mips(9, 4) != 5 || asmx_mips_sub_mipsel(9, 4) != 5 ||
        asmx_mips_check_mips(4, 8) != 8 || asmx_mips_check_mipsel(4, 8) != 8)
        return 1;
    if (!traps(asmx_mips_add_mips, 0x7fffffffU, 1) ||
        !traps(asmx_mips_add_mipsel, 0x7fffffffU, 1) ||
        !traps(asmx_mips_sub_mips, 0x80000000U, 1) ||
        !traps(asmx_mips_sub_mipsel, 0x80000000U, 1) ||
        !traps(asmx_mips_check_mips, 11, 11) ||
        !traps(asmx_mips_check_mipsel, 11, 11))
        return 2;
    if (!traps(divide_word, 1, 0) || !traps(divide_word, 0x80000000U, (unsigned)-1) ||
        !traps(divide_quad_overflow, 1, 1) ||
        !traps(divide_quad_signed, 0x80000000U, (unsigned)-1))
        return 3;
    return 0;
}
