.text
.globl _asmx_host_assets
_asmx_host_assets:
#if defined(__aarch64__)
    adrp x0, _asmx_host_asset_table@PAGE
    add x0, x0, _asmx_host_asset_table@PAGEOFF
    ret
#elif defined(__x86_64__)
    leaq _asmx_host_asset_table(%rip), %rax
    ret
#else
#error Unsupported Darwin host architecture
#endif

.globl ___errno_location
___errno_location:
#if defined(__aarch64__)
    b ___error
#else
    jmp ___error

/* The x86-64 Darwin ABI still exports a stat with 32-bit inode numbers. */
.globl _stat
_stat:
    jmp _stat$INODE64
#endif
