.text
.globl asmx_host_assets
.type asmx_host_assets,@function
asmx_host_assets:
    larl %r2, asmx_host_asset_table
    br %r14
.size asmx_host_assets,.-asmx_host_assets

.section .note.GNU-stack,"",@progbits
