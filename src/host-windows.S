.text
.globl asmx_host_assets
asmx_host_assets:
#if defined(__aarch64__)
    adrp x0, asmx_host_asset_table
    add x0, x0, :lo12:asmx_host_asset_table
    ret
#elif defined(__x86_64__)
    leaq asmx_host_asset_table(%rip), %rax
    ret
#else
#error Unsupported Windows host architecture
#endif
