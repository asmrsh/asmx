# Native-endian offsets to embedded runtime descriptions and SDK sources.
#ifdef __APPLE__
.section __DATA_CONST,__const
#elif defined(_WIN32)
.section .rdata,"dr"
#else
.section .rodata
#endif
.balign 4
.Los_ops:
    .long .Los_name_std - .Los_ops, .Los_symbol_std - .Los_ops
    .byte 1, 1, 0, 1
    .long 0
    .long .Los_name_open - .Los_ops, .Los_symbol_open - .Los_ops
    .byte 2, 2, 1, 1
    .long 0
    .long .Los_name_read - .Los_ops, .Los_symbol_read - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_write - .Los_ops, .Los_symbol_write - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_close - .Los_ops, .Los_symbol_close - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_sync - .Los_ops, .Los_symbol_sync - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_alloc - .Los_ops, .Los_symbol_alloc - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_free - .Los_ops, .Los_symbol_free - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_env - .Los_ops, .Los_symbol_env - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_monotonic_ms - .Los_ops, .Los_symbol_monotonic_ms - .Los_ops
    .byte 0, 0, 0, 1
    .long 0
    .long .Los_name_random - .Los_ops, .Los_symbol_random - .Los_ops
    .byte 2, 0, 0, 1
    .long 0
    .long .Los_name_sleep - .Los_ops, .Los_symbol_sleep - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_run - .Los_ops, .Los_symbol_run - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_spawn - .Los_ops, .Los_symbol_spawn - .Los_ops
    .byte 4, 0, 0, 1
    .long 0
    .long .Los_name_wait - .Los_ops, .Los_symbol_wait - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_process_terminate - .Los_ops, .Los_symbol_process_terminate - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_seek - .Los_ops, .Los_symbol_seek - .Los_ops
    .byte 3, 3, 2, 1
    .long 0
    .long .Los_name_stat - .Los_ops, .Los_symbol_stat - .Los_ops
    .byte 2, 0, 0, 1
    .long 0
    .long .Los_name_fstat - .Los_ops, .Los_symbol_fstat - .Los_ops
    .byte 2, 0, 0, 1
    .long 0
    .long .Los_name_mkdir - .Los_ops, .Los_symbol_mkdir - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_rmdir - .Los_ops, .Los_symbol_rmdir - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_unlink - .Los_ops, .Los_symbol_unlink - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_rename - .Los_ops, .Los_symbol_rename - .Los_ops
    .byte 2, 0, 0, 1
    .long 0
    .long .Los_name_dir_open - .Los_ops, .Los_symbol_dir_open - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_dir_next - .Los_ops, .Los_symbol_dir_next - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_dir_close - .Los_ops, .Los_symbol_dir_close - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_tcp_connect - .Los_ops, .Los_symbol_tcp_connect - .Los_ops
    .byte 2, 0, 0, 1
    .long 0
    .long .Los_name_tcp_listen - .Los_ops, .Los_symbol_tcp_listen - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_tcp_accept - .Los_ops, .Los_symbol_tcp_accept - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_tcp_port - .Los_ops, .Los_symbol_tcp_port - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_tcp_send - .Los_ops, .Los_symbol_tcp_send - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_tcp_recv - .Los_ops, .Los_symbol_tcp_recv - .Los_ops
    .byte 3, 0, 0, 1
    .long 0
    .long .Los_name_tcp_close - .Los_ops, .Los_symbol_tcp_close - .Los_ops
    .byte 1, 0, 0, 1
    .long 0
    .long .Los_name_pid - .Los_ops, .Los_symbol_pid - .Los_ops
    .byte 0, 0, 0, 1
    .long 0
    .long .Los_name_page_size - .Los_ops, .Los_symbol_page_size - .Los_ops
    .byte 0, 0, 0, 1
    .long 0
    .long .Los_name_exit - .Los_ops, .Los_symbol_exit - .Los_ops
    .byte 1, 0, 0, 6
    .long 0
    .long 0,0,0,0
.Los_name_std: .asciz "os_std"
.Los_symbol_std: .asciz "asmx_os_std"
.Los_name_open: .asciz "os_open"
.Los_symbol_open: .asciz "asmx_os_open"
.Los_name_read: .asciz "os_read"
.Los_symbol_read: .asciz "asmx_os_read"
.Los_name_write: .asciz "os_write"
.Los_symbol_write: .asciz "asmx_os_write"
.Los_name_close: .asciz "os_close"
.Los_symbol_close: .asciz "asmx_os_close"
.Los_name_sync: .asciz "os_sync"
.Los_symbol_sync: .asciz "asmx_os_sync"
.Los_name_alloc: .asciz "os_alloc"
.Los_symbol_alloc: .asciz "asmx_os_alloc"
.Los_name_free: .asciz "os_free"
.Los_symbol_free: .asciz "asmx_os_free"
.Los_name_env: .asciz "os_env"
.Los_symbol_env: .asciz "asmx_os_env"
.Los_name_monotonic_ms: .asciz "os_monotonic_ms"
.Los_symbol_monotonic_ms: .asciz "asmx_os_monotonic_ms"
.Los_name_random: .asciz "os_random"
.Los_symbol_random: .asciz "asmx_os_random"
.Los_name_sleep: .asciz "os_sleep"
.Los_symbol_sleep: .asciz "asmx_os_sleep"
.Los_name_run: .asciz "os_run"
.Los_symbol_run: .asciz "asmx_os_run"
.Los_name_spawn: .asciz "os_spawn"
.Los_symbol_spawn: .asciz "asmx_os_spawn"
.Los_name_wait: .asciz "os_wait"
.Los_symbol_wait: .asciz "asmx_os_wait"
.Los_name_process_terminate: .asciz "os_process_terminate"
.Los_symbol_process_terminate: .asciz "asmx_os_process_terminate"
.Los_name_seek: .asciz "os_seek"
.Los_symbol_seek: .asciz "asmx_os_seek"
.Los_name_stat: .asciz "os_stat"
.Los_symbol_stat: .asciz "asmx_os_stat"
.Los_name_fstat: .asciz "os_fstat"
.Los_symbol_fstat: .asciz "asmx_os_fstat"
.Los_name_mkdir: .asciz "os_mkdir"
.Los_symbol_mkdir: .asciz "asmx_os_mkdir"
.Los_name_rmdir: .asciz "os_rmdir"
.Los_symbol_rmdir: .asciz "asmx_os_rmdir"
.Los_name_unlink: .asciz "os_unlink"
.Los_symbol_unlink: .asciz "asmx_os_unlink"
.Los_name_rename: .asciz "os_rename"
.Los_symbol_rename: .asciz "asmx_os_rename"
.Los_name_dir_open: .asciz "os_dir_open"
.Los_symbol_dir_open: .asciz "asmx_os_dir_open"
.Los_name_dir_next: .asciz "os_dir_next"
.Los_symbol_dir_next: .asciz "asmx_os_dir_next"
.Los_name_dir_close: .asciz "os_dir_close"
.Los_symbol_dir_close: .asciz "asmx_os_dir_close"
.Los_name_tcp_connect: .asciz "os_tcp_connect"
.Los_symbol_tcp_connect: .asciz "asmx_os_tcp_connect"
.Los_name_tcp_listen: .asciz "os_tcp_listen"
.Los_symbol_tcp_listen: .asciz "asmx_os_tcp_listen"
.Los_name_tcp_accept: .asciz "os_tcp_accept"
.Los_symbol_tcp_accept: .asciz "asmx_os_tcp_accept"
.Los_name_tcp_port: .asciz "os_tcp_port"
.Los_symbol_tcp_port: .asciz "asmx_os_tcp_port"
.Los_name_tcp_send: .asciz "os_tcp_send"
.Los_symbol_tcp_send: .asciz "asmx_os_tcp_send"
.Los_name_tcp_recv: .asciz "os_tcp_recv"
.Los_symbol_tcp_recv: .asciz "asmx_os_tcp_recv"
.Los_name_tcp_close: .asciz "os_tcp_close"
.Los_symbol_tcp_close: .asciz "asmx_os_tcp_close"
.Los_name_pid: .asciz "os_pid"
.Los_symbol_pid: .asciz "asmx_os_pid"
.Los_name_page_size: .asciz "os_page_size"
.Los_symbol_page_size: .asciz "asmx_os_page_size"
.Los_name_exit: .asciz "os_exit"
.Los_symbol_exit: .asciz "asmx_os_exit"

.include "include/os-abi.inc"
.include "include/sdk-data.inc"

.balign 8
#ifdef __APPLE__
.private_extern _asmx_host_asset_table
_asmx_host_asset_table:
#else
.globl asmx_host_asset_table
#ifndef _WIN32
.type asmx_host_asset_table,%object
#endif
asmx_host_asset_table:
#endif
    .quad .Los_ops, .Los_abi_base, .Los_abi_targets, .Lsdk_assets
    # The stat record layout gives the offset and size of each identifier.
#ifdef __APPLE__
    .byte 0, 4, 8, 8
#else
    .byte 0, 8, 8, 8
#endif
    # The first byte is 1 on a big-endian host and 0 on a little-endian host.
    .long 0x01000000
#if !defined(__APPLE__) && !defined(_WIN32)
.size asmx_host_asset_table,.-asmx_host_asset_table

.section .note.GNU-stack,"",%progbits
#endif
