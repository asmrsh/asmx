.text
.globl asmx_host_assets
.type asmx_host_assets,@function
asmx_host_assets:
    leaq asmx_host_asset_table(%rip), %rax
    ret
.size asmx_host_assets,.-asmx_host_assets

.section .note.GNU-stack,"",%progbits
