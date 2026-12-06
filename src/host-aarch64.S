.text
.globl asmx_host_assets
.type asmx_host_assets,%function
asmx_host_assets:
    adrp x0, asmx_host_asset_table
    add x0, x0, :lo12:asmx_host_asset_table
    ret
.size asmx_host_assets,.-asmx_host_assets

.section .note.GNU-stack,"",%progbits
