extern unsigned char asmx_reloc_data[];
extern unsigned char *asmx_reloc_pointer;

_Noreturn void _start(void) {
    int result = asmx_reloc_pointer != asmx_reloc_data + 4 || *asmx_reloc_pointer != 37;
#if defined(__mips__)
    register int code __asm__("$4") = result;
    register int service __asm__("$2") = 4001;
    __asm__ volatile("syscall" : "+r"(service) : "r"(code) : "memory");
#elif defined(__i386__)
    __asm__ volatile("int $0x80" :: "a"(1), "b"(result) : "memory");
#elif defined(__x86_64__)
    __asm__ volatile("syscall" :: "a"(60L), "D"((long)result) : "rcx", "r11", "memory");
#elif defined(__s390x__)
    register long code __asm__("r2") = result;
    __asm__ volatile("svc 1" :: "r"(code) : "memory");
#else
#error Unimplemented test system call
#endif
    __builtin_unreachable();
}
