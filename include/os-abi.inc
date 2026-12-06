# LLVM assembly for the portable OS ABI. Fragments share dependency
# declarations through the import lists below.
.balign 4
.Los_abi_base:
    .byte 0
.balign 4
.Los_abi_targets:
    .long .Los_abi_text_0 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_1 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_2 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_3 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_4 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_5 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_6 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_7 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_8 - .Los_abi_base, .Los_abi_pack_0 - .Los_abi_base
    .long .Los_abi_text_9 - .Los_abi_base, .Los_abi_pack_1 - .Los_abi_base
    .long .Los_abi_text_10 - .Los_abi_base, .Los_abi_pack_1 - .Los_abi_base
    .long .Los_abi_text_11 - .Los_abi_base, .Los_abi_pack_2 - .Los_abi_base
    .long .Los_abi_text_12 - .Los_abi_base, .Los_abi_pack_2 - .Los_abi_base
    .long .Los_abi_text_13 - .Los_abi_base, .Los_abi_pack_2 - .Los_abi_base
    .long .Los_abi_text_14 - .Los_abi_base, .Los_abi_pack_2 - .Los_abi_base
    .long .Los_abi_text_15 - .Los_abi_base, .Los_abi_pack_3 - .Los_abi_base
    .long .Los_abi_text_16 - .Los_abi_base, .Los_abi_pack_4 - .Los_abi_base
    .long .Los_abi_text_17 - .Los_abi_base, .Los_abi_pack_4 - .Los_abi_base
    .long .Los_abi_text_18 - .Los_abi_base, .Los_abi_pack_4 - .Los_abi_base
    .long .Los_abi_text_19 - .Los_abi_base, .Los_abi_pack_5 - .Los_abi_base
    .long .Los_abi_text_20 - .Los_abi_base, .Los_abi_pack_5 - .Los_abi_base
    .long .Los_abi_text_21 - .Los_abi_base, .Los_abi_pack_6 - .Los_abi_base
    .long .Los_abi_text_22 - .Los_abi_base, .Los_abi_pack_7 - .Los_abi_base
    .long .Los_abi_text_23 - .Los_abi_base, .Los_abi_pack_6 - .Los_abi_base
    .long .Los_abi_text_24 - .Los_abi_base, .Los_abi_pack_8 - .Los_abi_base
    .long .Los_abi_text_25 - .Los_abi_base, .Los_abi_pack_8 - .Los_abi_base
    .long .Los_abi_text_304 - .Los_abi_base, .Los_abi_pack_9 - .Los_abi_base
    .long .Los_abi_text_330 - .Los_abi_base, .Los_abi_pack_10 - .Los_abi_base
    .long .Los_abi_text_337 - .Los_abi_base, .Los_abi_pack_11 - .Los_abi_base
    .long .Los_abi_text_339 - .Los_abi_base, .Los_abi_pack_12 - .Los_abi_base
    .long .Los_abi_text_342 - .Los_abi_base, .Los_abi_pack_13 - .Los_abi_base
    .long .Los_abi_text_350 - .Los_abi_base, .Los_abi_pack_14 - .Los_abi_base
    .long .Los_abi_text_357 - .Los_abi_base, .Los_abi_pack_15 - .Los_abi_base
    .long .Los_abi_text_367 - .Los_abi_base, .Los_abi_pack_16 - .Los_abi_base
    .long .Los_abi_text_373 - .Los_abi_base, .Los_abi_pack_17 - .Los_abi_base
    .long .Los_abi_text_377 - .Los_abi_base, .Los_abi_pack_18 - .Los_abi_base
    .long .Los_abi_text_379 - .Los_abi_base, .Los_abi_pack_19 - .Los_abi_base
    .long 0, 0
.Los_abi_pack_0:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_27 - .Los_abi_base, .Los_abi_text_28 - .Los_abi_base, .Los_abi_deps_0 - .Los_abi_base /* os_open */
    .long .Los_abi_text_29 - .Los_abi_base, 0, .Los_abi_deps_1 - .Los_abi_base /* os_read */
    .long .Los_abi_text_30 - .Los_abi_base, 0, .Los_abi_deps_2 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_33 - .Los_abi_base, 0, .Los_abi_deps_5 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_35 - .Los_abi_base, 0, .Los_abi_deps_7 - .Los_abi_base /* os_env */
    .long .Los_abi_text_36 - .Los_abi_base, 0, .Los_abi_deps_8 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_37 - .Los_abi_base, 0, .Los_abi_deps_9 - .Los_abi_base /* os_random */
    .long .Los_abi_text_38 - .Los_abi_base, 0, .Los_abi_deps_10 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_39 - .Los_abi_base, 0, .Los_abi_deps_11 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_40 - .Los_abi_base, 0, .Los_abi_deps_12 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_41 - .Los_abi_base, 0, .Los_abi_deps_13 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_42 - .Los_abi_base, 0, .Los_abi_deps_14 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_43 - .Los_abi_base, 0, .Los_abi_deps_15 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_44 - .Los_abi_base, 0, .Los_abi_deps_16 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_45 - .Los_abi_base, 0, .Los_abi_deps_17 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_46 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_47 - .Los_abi_base, 0, .Los_abi_deps_18 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_pack_1:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_27 - .Los_abi_base, .Los_abi_text_50 - .Los_abi_base, .Los_abi_deps_0 - .Los_abi_base /* os_open */
    .long .Los_abi_text_29 - .Los_abi_base, 0, .Los_abi_deps_1 - .Los_abi_base /* os_read */
    .long .Los_abi_text_30 - .Los_abi_base, 0, .Los_abi_deps_2 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_33 - .Los_abi_base, 0, .Los_abi_deps_5 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_35 - .Los_abi_base, 0, .Los_abi_deps_7 - .Los_abi_base /* os_env */
    .long .Los_abi_text_36 - .Los_abi_base, 0, .Los_abi_deps_8 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_37 - .Los_abi_base, 0, .Los_abi_deps_9 - .Los_abi_base /* os_random */
    .long .Los_abi_text_38 - .Los_abi_base, 0, .Los_abi_deps_10 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_39 - .Los_abi_base, 0, .Los_abi_deps_11 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_51 - .Los_abi_base, 0, .Los_abi_deps_12 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_52 - .Los_abi_base, 0, .Los_abi_deps_13 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_42 - .Los_abi_base, 0, .Los_abi_deps_14 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_43 - .Los_abi_base, 0, .Los_abi_deps_15 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_44 - .Los_abi_base, 0, .Los_abi_deps_16 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_45 - .Los_abi_base, 0, .Los_abi_deps_17 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_46 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_47 - .Los_abi_base, 0, .Los_abi_deps_18 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_pack_2:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_27 - .Los_abi_base, .Los_abi_text_28 - .Los_abi_base, .Los_abi_deps_0 - .Los_abi_base /* os_open */
    .long .Los_abi_text_53 - .Los_abi_base, 0, .Los_abi_deps_21 - .Los_abi_base /* os_read */
    .long .Los_abi_text_54 - .Los_abi_base, 0, .Los_abi_deps_22 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_55 - .Los_abi_base, 0, .Los_abi_deps_23 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_56 - .Los_abi_base, 0, .Los_abi_deps_24 - .Los_abi_base /* os_env */
    .long .Los_abi_text_57 - .Los_abi_base, 0, .Los_abi_deps_8 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_58 - .Los_abi_base, 0, .Los_abi_deps_25 - .Los_abi_base /* os_random */
    .long .Los_abi_text_59 - .Los_abi_base, 0, .Los_abi_deps_26 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_39 - .Los_abi_base, 0, .Los_abi_deps_11 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_40 - .Los_abi_base, 0, .Los_abi_deps_12 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_41 - .Los_abi_base, 0, .Los_abi_deps_13 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_42 - .Los_abi_base, 0, .Los_abi_deps_14 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_43 - .Los_abi_base, 0, .Los_abi_deps_15 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_60 - .Los_abi_base, 0, .Los_abi_deps_27 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_61 - .Los_abi_base, 0, .Los_abi_deps_28 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_46 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_47 - .Los_abi_base, 0, .Los_abi_deps_18 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_pack_3:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_27 - .Los_abi_base, .Los_abi_text_28 - .Los_abi_base, .Los_abi_deps_0 - .Los_abi_base /* os_open */
    .long .Los_abi_text_53 - .Los_abi_base, 0, .Los_abi_deps_21 - .Los_abi_base /* os_read */
    .long .Los_abi_text_54 - .Los_abi_base, 0, .Los_abi_deps_22 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_55 - .Los_abi_base, 0, .Los_abi_deps_23 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_56 - .Los_abi_base, 0, .Los_abi_deps_24 - .Los_abi_base /* os_env */
    .long 0, 0, 0 /* os_monotonic_ms */
    .long .Los_abi_text_58 - .Los_abi_base, 0, .Los_abi_deps_25 - .Los_abi_base /* os_random */
    .long .Los_abi_text_59 - .Los_abi_base, 0, .Los_abi_deps_26 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_39 - .Los_abi_base, 0, .Los_abi_deps_11 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_40 - .Los_abi_base, 0, .Los_abi_deps_12 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_41 - .Los_abi_base, 0, .Los_abi_deps_13 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_42 - .Los_abi_base, 0, .Los_abi_deps_14 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_43 - .Los_abi_base, 0, .Los_abi_deps_15 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_60 - .Los_abi_base, 0, .Los_abi_deps_27 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_61 - .Los_abi_base, 0, .Los_abi_deps_28 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_46 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_47 - .Los_abi_base, 0, .Los_abi_deps_18 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_pack_4:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_27 - .Los_abi_base, .Los_abi_text_62 - .Los_abi_base, .Los_abi_deps_0 - .Los_abi_base /* os_open */
    .long .Los_abi_text_29 - .Los_abi_base, 0, .Los_abi_deps_1 - .Los_abi_base /* os_read */
    .long .Los_abi_text_30 - .Los_abi_base, 0, .Los_abi_deps_2 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_33 - .Los_abi_base, 0, .Los_abi_deps_5 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_35 - .Los_abi_base, 0, .Los_abi_deps_7 - .Los_abi_base /* os_env */
    .long .Los_abi_text_63 - .Los_abi_base, 0, .Los_abi_deps_8 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_64 - .Los_abi_base, 0, .Los_abi_deps_29 - .Los_abi_base /* os_random */
    .long .Los_abi_text_59 - .Los_abi_base, 0, .Los_abi_deps_26 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_65 - .Los_abi_base, 0, .Los_abi_deps_30 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_66 - .Los_abi_base, 0, .Los_abi_deps_12 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_67 - .Los_abi_base, 0, .Los_abi_deps_13 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_42 - .Los_abi_base, 0, .Los_abi_deps_14 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_43 - .Los_abi_base, 0, .Los_abi_deps_15 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_68 - .Los_abi_base, 0, .Los_abi_deps_16 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_45 - .Los_abi_base, 0, .Los_abi_deps_17 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_46 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_47 - .Los_abi_base, 0, .Los_abi_deps_18 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_pack_5:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_27 - .Los_abi_base, .Los_abi_text_62 - .Los_abi_base, .Los_abi_deps_0 - .Los_abi_base /* os_open */
    .long .Los_abi_text_29 - .Los_abi_base, 0, .Los_abi_deps_1 - .Los_abi_base /* os_read */
    .long .Los_abi_text_30 - .Los_abi_base, 0, .Los_abi_deps_2 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_33 - .Los_abi_base, 0, .Los_abi_deps_5 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_35 - .Los_abi_base, 0, .Los_abi_deps_7 - .Los_abi_base /* os_env */
    .long .Los_abi_text_69 - .Los_abi_base, 0, .Los_abi_deps_8 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_37 - .Los_abi_base, 0, .Los_abi_deps_9 - .Los_abi_base /* os_random */
    .long .Los_abi_text_59 - .Los_abi_base, 0, .Los_abi_deps_26 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_70 - .Los_abi_base, 0, .Los_abi_deps_31 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_66 - .Los_abi_base, 0, .Los_abi_deps_12 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_67 - .Los_abi_base, 0, .Los_abi_deps_13 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_42 - .Los_abi_base, 0, .Los_abi_deps_14 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_43 - .Los_abi_base, 0, .Los_abi_deps_15 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_71 - .Los_abi_base, 0, .Los_abi_deps_16 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_45 - .Los_abi_base, 0, .Los_abi_deps_17 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_46 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_47 - .Los_abi_base, 0, .Los_abi_deps_18 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_pack_6:
    .long .Los_abi_text_72 - .Los_abi_base, 0, .Los_abi_deps_32 - .Los_abi_base /* os_std */
    .long .Los_abi_text_73 - .Los_abi_base, .Los_abi_text_74 - .Los_abi_base, .Los_abi_deps_33 - .Los_abi_base /* os_open */
    .long .Los_abi_text_75 - .Los_abi_base, 0, .Los_abi_deps_34 - .Los_abi_base /* os_read */
    .long .Los_abi_text_76 - .Los_abi_base, 0, .Los_abi_deps_35 - .Los_abi_base /* os_write */
    .long .Los_abi_text_77 - .Los_abi_base, 0, .Los_abi_deps_36 - .Los_abi_base /* os_close */
    .long .Los_abi_text_78 - .Los_abi_base, 0, .Los_abi_deps_37 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_79 - .Los_abi_base, 0, .Los_abi_deps_38 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_80 - .Los_abi_base, 0, .Los_abi_deps_39 - .Los_abi_base /* os_free */
    .long .Los_abi_text_81 - .Los_abi_base, 0, .Los_abi_deps_40 - .Los_abi_base /* os_env */
    .long .Los_abi_text_82 - .Los_abi_base, 0, .Los_abi_deps_41 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_83 - .Los_abi_base, 0, .Los_abi_deps_42 - .Los_abi_base /* os_random */
    .long .Los_abi_text_84 - .Los_abi_base, 0, .Los_abi_deps_43 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_85 - .Los_abi_base, 0, .Los_abi_deps_44 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_86 - .Los_abi_base, 0, .Los_abi_deps_45 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_87 - .Los_abi_base, 0, .Los_abi_deps_46 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_88 - .Los_abi_base, 0, .Los_abi_deps_47 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_89 - .Los_abi_base, 0, .Los_abi_deps_48 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_90 - .Los_abi_base, 0, .Los_abi_deps_49 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_91 - .Los_abi_base, 0, .Los_abi_deps_50 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_92 - .Los_abi_base, 0, .Los_abi_deps_51 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_93 - .Los_abi_base, 0, .Los_abi_deps_52 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_94 - .Los_abi_base, 0, .Los_abi_deps_53 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_95 - .Los_abi_base, 0, .Los_abi_deps_54 - .Los_abi_base /* os_exit */
.Los_abi_pack_7:
    .long .Los_abi_text_96 - .Los_abi_base, 0, .Los_abi_deps_55 - .Los_abi_base /* os_std */
    .long .Los_abi_text_97 - .Los_abi_base, .Los_abi_text_74 - .Los_abi_base, .Los_abi_deps_56 - .Los_abi_base /* os_open */
    .long .Los_abi_text_98 - .Los_abi_base, 0, .Los_abi_deps_57 - .Los_abi_base /* os_read */
    .long .Los_abi_text_99 - .Los_abi_base, 0, .Los_abi_deps_58 - .Los_abi_base /* os_write */
    .long .Los_abi_text_100 - .Los_abi_base, 0, .Los_abi_deps_59 - .Los_abi_base /* os_close */
    .long .Los_abi_text_101 - .Los_abi_base, 0, .Los_abi_deps_60 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_102 - .Los_abi_base, 0, .Los_abi_deps_61 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_103 - .Los_abi_base, 0, .Los_abi_deps_62 - .Los_abi_base /* os_free */
    .long .Los_abi_text_104 - .Los_abi_base, 0, .Los_abi_deps_63 - .Los_abi_base /* os_env */
    .long .Los_abi_text_105 - .Los_abi_base, 0, .Los_abi_deps_64 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_106 - .Los_abi_base, 0, .Los_abi_deps_65 - .Los_abi_base /* os_random */
    .long .Los_abi_text_107 - .Los_abi_base, 0, .Los_abi_deps_66 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_108 - .Los_abi_base, 0, .Los_abi_deps_67 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_109 - .Los_abi_base, 0, .Los_abi_deps_68 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_110 - .Los_abi_base, 0, .Los_abi_deps_69 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_111 - .Los_abi_base, 0, .Los_abi_deps_70 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_112 - .Los_abi_base, 0, .Los_abi_deps_71 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_113 - .Los_abi_base, 0, .Los_abi_deps_72 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_114 - .Los_abi_base, 0, .Los_abi_deps_73 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_115 - .Los_abi_base, 0, .Los_abi_deps_74 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_116 - .Los_abi_base, 0, .Los_abi_deps_75 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_117 - .Los_abi_base, 0, .Los_abi_deps_76 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_118 - .Los_abi_base, 0, .Los_abi_deps_77 - .Los_abi_base /* os_exit */
.Los_abi_pack_8:
    .long .Los_abi_text_26 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_119 - .Los_abi_base, .Los_abi_text_120 - .Los_abi_base, .Los_abi_deps_78 - .Los_abi_base /* os_open */
    .long .Los_abi_text_53 - .Los_abi_base, 0, .Los_abi_deps_21 - .Los_abi_base /* os_read */
    .long .Los_abi_text_54 - .Los_abi_base, 0, .Los_abi_deps_22 - .Los_abi_base /* os_write */
    .long .Los_abi_text_31 - .Los_abi_base, 0, .Los_abi_deps_3 - .Los_abi_base /* os_close */
    .long .Los_abi_text_32 - .Los_abi_base, 0, .Los_abi_deps_4 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_55 - .Los_abi_base, 0, .Los_abi_deps_23 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_34 - .Los_abi_base, 0, .Los_abi_deps_6 - .Los_abi_base /* os_free */
    .long .Los_abi_text_56 - .Los_abi_base, 0, .Los_abi_deps_24 - .Los_abi_base /* os_env */
    .long .Los_abi_text_121 - .Los_abi_base, 0, .Los_abi_deps_79 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_122 - .Los_abi_base, 0, .Los_abi_deps_80 - .Los_abi_base /* os_random */
    .long .Los_abi_text_59 - .Los_abi_base, 0, .Los_abi_deps_26 - .Los_abi_base /* os_sleep */
    .long 0, 0, 0 /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long 0, 0, 0 /* os_tcp_connect */
    .long 0, 0, 0 /* os_tcp_listen */
    .long 0, 0, 0 /* os_tcp_accept */
    .long 0, 0, 0 /* os_tcp_port */
    .long 0, 0, 0 /* os_tcp_send */
    .long 0, 0, 0 /* os_tcp_recv */
    .long 0, 0, 0 /* os_tcp_close */
    .long 0, 0, 0 /* os_pid */
    .long .Los_abi_text_48 - .Los_abi_base, 0, .Los_abi_deps_19 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_49 - .Los_abi_base, 0, .Los_abi_deps_20 - .Los_abi_base /* os_exit */
.Los_abi_deps_0:
    .long .Los_abi_text_123 - .Los_abi_base, .Los_abi_text_124 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_1:
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_126 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_2:
    .long .Los_abi_text_127 - .Los_abi_base, .Los_abi_text_128 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_3:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_4:
    .long .Los_abi_text_131 - .Los_abi_base, .Los_abi_text_132 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_5:
    .long .Los_abi_text_133 - .Los_abi_base, .Los_abi_text_134 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_6:
    .long .Los_abi_text_135 - .Los_abi_base, .Los_abi_text_136 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_7:
    .long .Los_abi_text_137 - .Los_abi_base, .Los_abi_text_138 - .Los_abi_base
    .long .Los_abi_text_139 - .Los_abi_base, .Los_abi_text_140 - .Los_abi_base
    .long .Los_abi_text_141 - .Los_abi_base, .Los_abi_text_142 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_8:
    .long .Los_abi_text_143 - .Los_abi_base, .Los_abi_text_144 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_9:
    .long .Los_abi_text_145 - .Los_abi_base, .Los_abi_text_146 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_10:
    .long .Los_abi_text_147 - .Los_abi_base, .Los_abi_text_148 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_11:
    .long .Los_abi_text_149 - .Los_abi_base, .Los_abi_text_150 - .Los_abi_base
    .long .Los_abi_text_151 - .Los_abi_base, .Los_abi_text_152 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_12:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_157 - .Los_abi_base, .Los_abi_text_158 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_160 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_162 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_164 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_13:
    .long .Los_abi_text_165 - .Los_abi_base, .Los_abi_text_166 - .Los_abi_base
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_160 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_162 - .Los_abi_base
    .long .Los_abi_text_167 - .Los_abi_base, .Los_abi_text_168 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_164 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_14:
    .long .Los_abi_text_169 - .Los_abi_base, .Los_abi_text_170 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_15:
    .long .Los_abi_text_171 - .Los_abi_base, .Los_abi_text_172 - .Los_abi_base
    .long .Los_abi_text_173 - .Los_abi_base, .Los_abi_text_174 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_16:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_176 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_17:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_178 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_18:
    .long .Los_abi_text_179 - .Los_abi_base, .Los_abi_text_180 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_19:
    .long .Los_abi_text_181 - .Los_abi_base, .Los_abi_text_182 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_20:
    .long .Los_abi_text_183 - .Los_abi_base, .Los_abi_text_184 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_21:
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_185 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_22:
    .long .Los_abi_text_127 - .Los_abi_base, .Los_abi_text_186 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_23:
    .long .Los_abi_text_133 - .Los_abi_base, .Los_abi_text_187 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_24:
    .long .Los_abi_text_137 - .Los_abi_base, .Los_abi_text_138 - .Los_abi_base
    .long .Los_abi_text_139 - .Los_abi_base, .Los_abi_text_188 - .Los_abi_base
    .long .Los_abi_text_141 - .Los_abi_base, .Los_abi_text_189 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_25:
    .long .Los_abi_text_145 - .Los_abi_base, .Los_abi_text_190 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_26:
    .long .Los_abi_text_147 - .Los_abi_base, .Los_abi_text_191 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_27:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_192 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_28:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_193 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_29:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_123 - .Los_abi_base, .Los_abi_text_124 - .Los_abi_base
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_126 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_30:
    .long .Los_abi_text_194 - .Los_abi_base, .Los_abi_text_195 - .Los_abi_base
    .long .Los_abi_text_196 - .Los_abi_base, .Los_abi_text_197 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_31:
    .long .Los_abi_text_196 - .Los_abi_base, .Los_abi_text_197 - .Los_abi_base
    .long .Los_abi_text_151 - .Los_abi_base, .Los_abi_text_152 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_32:
    .long .Los_abi_text_198 - .Los_abi_base, .Los_abi_text_199 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_33:
    .long .Los_abi_text_200 - .Los_abi_base, .Los_abi_text_201 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_209 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_34:
    .long .Los_abi_text_210 - .Los_abi_base, .Los_abi_text_211 - .Los_abi_base
    .long .Los_abi_text_212 - .Los_abi_base, .Los_abi_text_213 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_35:
    .long .Los_abi_text_214 - .Los_abi_base, .Los_abi_text_215 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_36:
    .long .Los_abi_text_216 - .Los_abi_base, .Los_abi_text_217 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_37:
    .long .Los_abi_text_218 - .Los_abi_base, .Los_abi_text_219 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_38:
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_39:
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_40:
    .long .Los_abi_text_220 - .Los_abi_base, .Los_abi_text_221 - .Los_abi_base
    .long .Los_abi_text_210 - .Los_abi_base, .Los_abi_text_211 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_209 - .Los_abi_base
    .long .Los_abi_text_222 - .Los_abi_base, .Los_abi_text_223 - .Los_abi_base
    .long .Los_abi_text_224 - .Los_abi_base, .Los_abi_text_225 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_41:
    .long .Los_abi_text_226 - .Los_abi_base, .Los_abi_text_227 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_42:
    .long .Los_abi_text_228 - .Los_abi_base, .Los_abi_text_229 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_43:
    .long .Los_abi_text_230 - .Los_abi_base, .Los_abi_text_231 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_44:
    .long .Los_abi_text_216 - .Los_abi_base, .Los_abi_text_217 - .Los_abi_base
    .long .Los_abi_text_232 - .Los_abi_base, .Los_abi_text_233 - .Los_abi_base
    .long .Los_abi_text_234 - .Los_abi_base, .Los_abi_text_235 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_209 - .Los_abi_base
    .long .Los_abi_text_236 - .Los_abi_base, .Los_abi_text_237 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_45:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_241 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_243 - .Los_abi_base
    .long .Los_abi_text_157 - .Los_abi_base, .Los_abi_text_244 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_245 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_246 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_247 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_46:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_241 - .Los_abi_base
    .long .Los_abi_text_165 - .Los_abi_base, .Los_abi_text_248 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_243 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_245 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_246 - .Los_abi_base
    .long .Los_abi_text_167 - .Los_abi_base, .Los_abi_text_249 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_247 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_47:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_241 - .Los_abi_base
    .long .Los_abi_text_169 - .Los_abi_base, .Los_abi_text_250 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_48:
    .long .Los_abi_text_171 - .Los_abi_base, .Los_abi_text_251 - .Los_abi_base
    .long .Los_abi_text_173 - .Los_abi_base, .Los_abi_text_252 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_49:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_253 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_50:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_254 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_51:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_243 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_52:
    .long .Los_abi_text_255 - .Los_abi_base, .Los_abi_text_256 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_53:
    .long .Los_abi_text_257 - .Los_abi_base, .Los_abi_text_258 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_54:
    .long .Los_abi_text_259 - .Los_abi_base, .Los_abi_text_260 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_55:
    .long .Los_abi_text_198 - .Los_abi_base, .Los_abi_text_261 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_56:
    .long .Los_abi_text_200 - .Los_abi_base, .Los_abi_text_262 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_263 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_264 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_265 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_266 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_57:
    .long .Los_abi_text_210 - .Los_abi_base, .Los_abi_text_267 - .Los_abi_base
    .long .Los_abi_text_212 - .Los_abi_base, .Los_abi_text_268 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_58:
    .long .Los_abi_text_214 - .Los_abi_base, .Los_abi_text_269 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_59:
    .long .Los_abi_text_216 - .Los_abi_base, .Los_abi_text_270 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_60:
    .long .Los_abi_text_218 - .Los_abi_base, .Los_abi_text_271 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_61:
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_263 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_264 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_62:
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_263 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_265 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_63:
    .long .Los_abi_text_220 - .Los_abi_base, .Los_abi_text_272 - .Los_abi_base
    .long .Los_abi_text_210 - .Los_abi_base, .Los_abi_text_267 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_263 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_264 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_265 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_266 - .Los_abi_base
    .long .Los_abi_text_222 - .Los_abi_base, .Los_abi_text_273 - .Los_abi_base
    .long .Los_abi_text_224 - .Los_abi_base, .Los_abi_text_274 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_64:
    .long .Los_abi_text_226 - .Los_abi_base, .Los_abi_text_275 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_65:
    .long .Los_abi_text_228 - .Los_abi_base, .Los_abi_text_276 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_66:
    .long .Los_abi_text_230 - .Los_abi_base, .Los_abi_text_277 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_67:
    .long .Los_abi_text_216 - .Los_abi_base, .Los_abi_text_270 - .Los_abi_base
    .long .Los_abi_text_232 - .Los_abi_base, .Los_abi_text_278 - .Los_abi_base
    .long .Los_abi_text_234 - .Los_abi_base, .Los_abi_text_279 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_263 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_264 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_265 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_266 - .Los_abi_base
    .long .Los_abi_text_236 - .Los_abi_base, .Los_abi_text_280 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_68:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_281 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_282 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_283 - .Los_abi_base
    .long .Los_abi_text_157 - .Los_abi_base, .Los_abi_text_284 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_285 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_286 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_287 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_69:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_281 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_282 - .Los_abi_base
    .long .Los_abi_text_165 - .Los_abi_base, .Los_abi_text_288 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_283 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_285 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_286 - .Los_abi_base
    .long .Los_abi_text_167 - .Los_abi_base, .Los_abi_text_289 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_287 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_70:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_281 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_282 - .Los_abi_base
    .long .Los_abi_text_169 - .Los_abi_base, .Los_abi_text_290 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_71:
    .long .Los_abi_text_171 - .Los_abi_base, .Los_abi_text_291 - .Los_abi_base
    .long .Los_abi_text_173 - .Los_abi_base, .Los_abi_text_292 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_72:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_293 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_73:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_294 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_74:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_281 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_283 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_75:
    .long .Los_abi_text_255 - .Los_abi_base, .Los_abi_text_295 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_76:
    .long .Los_abi_text_257 - .Los_abi_base, .Los_abi_text_296 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_77:
    .long .Los_abi_text_259 - .Los_abi_base, .Los_abi_text_297 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_78:
    .long .Los_abi_text_298 - .Los_abi_base, .Los_abi_text_299 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_79:
    .long .Los_abi_text_300 - .Los_abi_base, .Los_abi_text_301 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_80:
    .long .Los_abi_text_302 - .Los_abi_base, .Los_abi_text_303 - .Los_abi_base
    .long 0, 0
.Los_abi_text_0:
    .ascii "x86_64-linux-gnu"
    .byte 0
.Los_abi_text_1:
    .ascii "x86_64-unknown-linux-gnu"
    .byte 0
.Los_abi_text_2:
    .ascii "aarch64-linux-gnu"
    .byte 0
.Los_abi_text_3:
    .ascii "aarch64-unknown-linux-gnu"
    .byte 0
.Los_abi_text_4:
    .ascii "riscv64-linux-gnu"
    .byte 0
.Los_abi_text_5:
    .ascii "s390x-linux-gnu"
    .byte 0
.Los_abi_text_6:
    .ascii "loongarch64-linux-gnu"
    .byte 0
.Los_abi_text_7:
    .ascii "powerpc64le-linux-gnu"
    .byte 0
.Los_abi_text_8:
    .ascii "powerpc64-linux-gnu"
    .byte 0
.Los_abi_text_9:
    .ascii "mips64-linux-gnuabi64"
    .byte 0
.Los_abi_text_10:
    .ascii "mips64el-linux-gnuabi64"
    .byte 0
.Los_abi_text_11:
    .ascii "i386-linux-gnu"
    .byte 0
.Los_abi_text_12:
    .ascii "i686-linux-gnu"
    .byte 0
.Los_abi_text_13:
    .ascii "armv7-linux-gnueabihf"
    .byte 0
.Los_abi_text_14:
    .ascii "thumbv7-linux-gnueabihf"
    .byte 0
.Los_abi_text_15:
    .ascii "riscv32-linux-gnu"
    .byte 0
.Los_abi_text_16:
    .ascii "arm64-apple-darwin"
    .byte 0
.Los_abi_text_17:
    .ascii "aarch64-apple-darwin"
    .byte 0
.Los_abi_text_18:
    .ascii "x86_64-apple-darwin"
    .byte 0
.Los_abi_text_19:
    .ascii "x86_64-unknown-freebsd"
    .byte 0
.Los_abi_text_20:
    .ascii "aarch64-unknown-freebsd"
    .byte 0
.Los_abi_text_21:
    .ascii "x86_64-pc-windows-msvc"
    .byte 0
.Los_abi_text_22:
    .ascii "i686-pc-windows-msvc"
    .byte 0
.Los_abi_text_23:
    .ascii "aarch64-pc-windows-msvc"
    .byte 0
.Los_abi_text_24:
    .ascii "wasm32-wasip1"
    .byte 0
.Los_abi_text_25:
    .ascii "wasm32-wasi"
    .byte 0
.Los_abi_text_26:
    .ascii "define internal i64 @asmx_os_std(i64 %stream) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %stream, 2\n"
    .ascii "  %fd = select i1 %valid, i64 %stream, i64 -1\n"
    .ascii "  ret i64 %fd\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_27:
    .ascii "define internal i64 @asmx_os_open(i64 %path, i64 %mode) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %mode, 2\n"
    .ascii "  br i1 %valid, label %open, label %fail\n"
    .ascii "open:\n"
    .ascii "  %ptr = inttoptr i64 %path to ptr\n"
    .ascii "  %slot = getelementptr inbounds [3 x i32], ptr @asmx.os.modes, i64 0, i64 %mode\n"
    .ascii "  %flags = load i32, ptr %slot, align 4\n"
    .ascii "  %fd = call i32 (ptr, i32, ...) @open(ptr %ptr, i32 %flags, i32 438)\n"
    .ascii "  %result = sext i32 %fd to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_28:
    .ascii "@asmx.os.modes = private unnamed_addr constant [3 x i32] [i32 0, i32 577, i32 1089]\n"
    .byte 0
.Los_abi_text_29:
    .ascii "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %fd = trunc i64 %handle to i32\n"
    .ascii "  %result = call i64 @read(i32 %fd, ptr %ptr, i64 %length)\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_30:
    .ascii "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %fd = trunc i64 %handle to i32\n"
    .ascii "  %result = call i64 @write(i32 %fd, ptr %ptr, i64 %length)\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_31:
    .ascii "define internal i64 @asmx_os_close(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %handle, 2147483647\n"
    .ascii "  br i1 %valid, label %close, label %fail\n"
    .ascii "close:\n"
    .ascii "  %fd = trunc i64 %handle to i32\n"
    .ascii "  %status = call i32 @close(i32 %fd)\n"
    .ascii "  %result = sext i32 %status to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_32:
    .ascii "define internal i64 @asmx_os_sync(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %handle, 2147483647\n"
    .ascii "  br i1 %valid, label %close, label %fail\n"
    .ascii "close:\n"
    .ascii "  %fd = trunc i64 %handle to i32\n"
    .ascii "  %status = call i32 @fsync(i32 %fd)\n"
    .ascii "  %result = sext i32 %status to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_33:
    .ascii "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %ptr = call ptr @malloc(i64 %length)\n"
    .ascii "  %address = ptrtoint ptr %ptr to i64\n"
    .ascii "  ret i64 %address\n"
    .ascii "fail:\n"
    .ascii "  ret i64 0\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_34:
    .ascii "define internal i64 @asmx_os_free(i64 %address) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %ptr = inttoptr i64 %address to ptr\n"
    .ascii "  call void @free(ptr %ptr)\n"
    .ascii "  ret i64 0\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_35:
    .ascii "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %invalid = icmp ugt i64 %capacity, 2147483647\n"
    .ascii "  br i1 %invalid, label %fail, label %lookup\n"
    .ascii "lookup:\n"
    .ascii "  %key = inttoptr i64 %name to ptr\n"
    .ascii "  %value = call ptr @getenv(ptr %key)\n"
    .ascii "  %missing = icmp eq ptr %value, null\n"
    .ascii "  br i1 %missing, label %fail, label %measure\n"
    .ascii "measure:\n"
    .ascii "  %length = call i64 @strlen(ptr %value)\n"
    .ascii "  %required = add i64 %length, 1\n"
    .ascii "  %fits = icmp ule i64 %required, %capacity\n"
    .ascii "  br i1 %fits, label %copy, label %done\n"
    .ascii "copy:\n"
    .ascii "  %out = inttoptr i64 %buffer to ptr\n"
    .ascii "  %copied = call ptr @memcpy(ptr %out, ptr %value, i64 %required)\n"
    .ascii "  br label %done\n"
    .ascii "done:\n"
    .ascii "  ret i64 %required\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_36:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %timespec = alloca [2 x i64], align 8\n"
    .ascii "  %status = call i32 @clock_gettime(i32 1, ptr %timespec)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %read, label %fail\n"
    .ascii "read:\n"
    .ascii "  %seconds = load i64, ptr %timespec, align 8\n"
    .ascii "  %fraction = getelementptr i64, ptr %timespec, i32 1\n"
    .ascii "  %nanos = load i64, ptr %fraction, align 8\n"
    .ascii "  %whole_ms = mul i64 %seconds, 1000\n"
    .ascii "  %fraction_ms = udiv i64 %nanos, 1000000\n"
    .ascii "  %ms = add i64 %whole_ms, %fraction_ms\n"
    .ascii "  ret i64 %ms\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_37:
    .ascii "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %done, label %validate\n"
    .ascii "validate:\n"
    .ascii "  %fits = icmp ule i64 %length, 256\n"
    .ascii "  br i1 %fits, label %random, label %fail\n"
    .ascii "random:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %status = call i32 @getentropy(ptr %ptr, i64 %length)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_38:
    .ascii "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %milliseconds, 2147483647\n"
    .ascii "  br i1 %valid, label %wait, label %fail\n"
    .ascii "wait:\n"
    .ascii "  %delay = trunc i64 %milliseconds to i32\n"
    .ascii "  %polled = call i32 @poll(ptr null, i64 0, i32 %delay)\n"
    .ascii "  %result = sext i32 %polled to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_39:
    .ascii "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %argv = alloca [2 x ptr]\n"
    .ascii "  %child = alloca i32, align 4\n"
    .ascii "  %status = alloca i32, align 4\n"
    .ascii "  %file = inttoptr i64 %path to ptr\n"
    .ascii "  store ptr %file, ptr %argv\n"
    .ascii "  %end = getelementptr ptr, ptr %argv, i32 1\n"
    .ascii "  store ptr null, ptr %end\n"
    .ascii "  %envp = load ptr, ptr @environ\n"
    .ascii "  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n"
    .ascii "  %spawned = icmp eq i32 %spawn, 0\n"
    .ascii "  br i1 %spawned, label %reap, label %fail\n"
    .ascii "reap:\n"
    .ascii "  %pid = load i32, ptr %child, align 4\n"
    .ascii "  br label %wait\n"
    .ascii "wait:\n"
    .ascii "  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n"
    .ascii "  %returned = icmp eq i32 %waited, %pid\n"
    .ascii "  br i1 %returned, label %verify, label %interrupted\n"
    .ascii "interrupted:\n"
    .ascii "  %error_ptr = call ptr @__errno_location()\n"
    .ascii "  %error = load i32, ptr %error_ptr, align 4\n"
    .ascii "  %retry = icmp eq i32 %error, 4\n"
    .ascii "  br i1 %retry, label %wait, label %fail\n"
    .ascii "verify:\n"
    .ascii "  %encoded = load i32, ptr %status, align 4\n"
    .ascii "  %signal = and i32 %encoded, 127\n"
    .ascii "  %exited = icmp eq i32 %signal, 0\n"
    .ascii "  br i1 %exited, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %shifted = lshr i32 %encoded, 8\n"
    .ascii "  %code = and i32 %shifted, 255\n"
    .ascii "  %result = zext i32 %code to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_40:
    .ascii "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 1\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %invalid = or i1 %bad_port, %bad_addr\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp slt i32 %socket, 0\n"
    .ascii "  br i1 %socket_failed, label %failure, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @connect(i32 %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @close(i32 %socket)\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_41:
    .ascii "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 0\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n"
    .ascii "  %bad_endpoint = or i1 %bad_port, %bad_addr\n"
    .ascii "  %invalid = or i1 %bad_endpoint, %bad_backlog\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp slt i32 %socket, 0\n"
    .ascii "  br i1 %socket_failed, label %failure, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @bind(i32 %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %listen, label %close\n"
    .ascii "listen:\n"
    .ascii "  %queue = trunc i64 %backlog to i32\n"
    .ascii "  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n"
    .ascii "  %listening = icmp eq i32 %listen_status, 0\n"
    .ascii "  br i1 %listening, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @close(i32 %socket)\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_42:
    .ascii "define internal i64 @asmx_os_tcp_accept(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %invalid = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  br i1 %invalid, label %failure, label %start\n"
    .ascii "start:\n"
    .ascii "  %listener = trunc i64 %handle to i32\n"
    .ascii "  %accepted = call i32 @accept(i32 %listener, ptr null, ptr null)\n"
    .ascii "  %failed = icmp slt i32 %accepted, 0\n"
    .ascii "  br i1 %failed, label %failure, label %success\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %accepted to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_43:
    .ascii "define internal i64 @asmx_os_tcp_port(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %length = alloca i32, align 4\n"
    .ascii "  %invalid = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  br i1 %invalid, label %failure, label %query\n"
    .ascii "query:\n"
    .ascii "  store i32 16, ptr %length, align 4\n"
    .ascii "  %socket = trunc i64 %handle to i32\n"
    .ascii "  %status = call i32 @getsockname(i32 %socket, ptr %address, ptr %length)\n"
    .ascii "  %read = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %read, label %done, label %failure\n"
    .ascii "done:\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %network_port = load i16, ptr %port_slot, align 2\n"
    .ascii "  %port = call zeroext i16 @ntohs(i16 zeroext %network_port)\n"
    .ascii "  %result = zext i16 %port to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_44:
    .ascii "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = trunc i64 %handle to i32\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 16384)\n"
    .ascii "  ret i64 %transferred\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_45:
    .ascii "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = trunc i64 %handle to i32\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %transferred = call i64 @recv(i32 %native, ptr %ptr, i64 %length, i32 0)\n"
    .ascii "  ret i64 %transferred\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_46:
    .ascii "define internal i64 @asmx_os_tcp_close(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %invalid = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  br i1 %invalid, label %fail, label %close\n"
    .ascii "close:\n"
    .ascii "  %socket = trunc i64 %handle to i32\n"
    .ascii "  %status = call i32 @close(i32 %socket)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_47:
    .ascii "define internal i64 @asmx_os_pid() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %native = call i32 @getpid()\n"
    .ascii "  %value = zext i32 %native to i64\n"
    .ascii "  ret i64 %value\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_48:
    .ascii "define internal i64 @asmx_os_page_size() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %native = call i32 @getpagesize()\n"
    .ascii "  %value = zext i32 %native to i64\n"
    .ascii "  ret i64 %value\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_49:
    .ascii "define internal void @asmx_os_exit(i64 %status) alwaysinline noreturn {\n"
    .ascii "entry:\n"
    .ascii "  %low = trunc i64 %status to i32\n"
    .ascii "  %code = and i32 %low, 255\n"
    .ascii "  call void @_exit(i32 %code)\n"
    .ascii "  unreachable\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_50:
    .ascii "@asmx.os.modes = private unnamed_addr constant [3 x i32] [i32 0, i32 769, i32 265]\n"
    .byte 0
.Los_abi_text_51:
    .ascii "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 1\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %invalid = or i1 %bad_port, %bad_addr\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %socket = call i32 @socket(i32 2, i32 2, i32 0)\n"
    .ascii "  %socket_failed = icmp slt i32 %socket, 0\n"
    .ascii "  br i1 %socket_failed, label %failure, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @connect(i32 %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @close(i32 %socket)\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_52:
    .ascii "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 0\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n"
    .ascii "  %bad_endpoint = or i1 %bad_port, %bad_addr\n"
    .ascii "  %invalid = or i1 %bad_endpoint, %bad_backlog\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %socket = call i32 @socket(i32 2, i32 2, i32 0)\n"
    .ascii "  %socket_failed = icmp slt i32 %socket, 0\n"
    .ascii "  br i1 %socket_failed, label %failure, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @bind(i32 %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %listen, label %close\n"
    .ascii "listen:\n"
    .ascii "  %queue = trunc i64 %backlog to i32\n"
    .ascii "  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n"
    .ascii "  %listening = icmp eq i32 %listen_status, 0\n"
    .ascii "  br i1 %listening, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @close(i32 %socket)\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_53:
    .ascii "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %fd = trunc i64 %handle to i32\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %result = call i32 @read(i32 %fd, ptr %ptr, i32 %count)\n"
    .ascii "  %extended = sext i32 %result to i64\n"
    .ascii "  ret i64 %extended\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_54:
    .ascii "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %fd = trunc i64 %handle to i32\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %result = call i32 @write(i32 %fd, ptr %ptr, i32 %count)\n"
    .ascii "  %extended = sext i32 %result to i64\n"
    .ascii "  ret i64 %extended\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_55:
    .ascii "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  %out_of_range = icmp ugt i64 %length, 4294967295\n"
    .ascii "  %invalid = or i1 %empty, %out_of_range\n"
    .ascii "  br i1 %invalid, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %size = trunc i64 %length to i32\n"
    .ascii "  %ptr = call ptr @malloc(i32 %size)\n"
    .ascii "  %address = ptrtoint ptr %ptr to i64\n"
    .ascii "  ret i64 %address\n"
    .ascii "fail:\n"
    .ascii "  ret i64 0\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_56:
    .ascii "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %invalid = icmp ugt i64 %capacity, 2147483647\n"
    .ascii "  br i1 %invalid, label %fail, label %lookup\n"
    .ascii "lookup:\n"
    .ascii "  %key = inttoptr i64 %name to ptr\n"
    .ascii "  %value = call ptr @getenv(ptr %key)\n"
    .ascii "  %missing = icmp eq ptr %value, null\n"
    .ascii "  br i1 %missing, label %fail, label %measure\n"
    .ascii "measure:\n"
    .ascii "  %length = call i32 @strlen(ptr %value)\n"
    .ascii "  %required = add i32 %length, 1\n"
    .ascii "  %wide = zext i32 %required to i64\n"
    .ascii "  %fits = icmp ule i64 %wide, %capacity\n"
    .ascii "  br i1 %fits, label %copy, label %done\n"
    .ascii "copy:\n"
    .ascii "  %out = inttoptr i64 %buffer to ptr\n"
    .ascii "  %copied = call ptr @memcpy(ptr %out, ptr %value, i32 %required)\n"
    .ascii "  br label %done\n"
    .ascii "done:\n"
    .ascii "  ret i64 %wide\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_57:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %timespec = alloca [2 x i32], align 4\n"
    .ascii "  %status = call i32 @clock_gettime(i32 1, ptr %timespec)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %read, label %fail\n"
    .ascii "read:\n"
    .ascii "  %seconds = load i32, ptr %timespec, align 4\n"
    .ascii "  %fraction = getelementptr i32, ptr %timespec, i32 1\n"
    .ascii "  %nanos = load i32, ptr %fraction, align 4\n"
    .ascii "  %wide_seconds = zext i32 %seconds to i64\n"
    .ascii "  %whole_ms = mul i64 %wide_seconds, 1000\n"
    .ascii "  %fraction_ms = udiv i32 %nanos, 1000000\n"
    .ascii "  %wide_fraction = zext i32 %fraction_ms to i64\n"
    .ascii "  %extended_ms = add i64 %whole_ms, %wide_fraction\n"
    .ascii "  ret i64 %extended_ms\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_58:
    .ascii "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %done, label %validate\n"
    .ascii "validate:\n"
    .ascii "  %fits = icmp ule i64 %length, 256\n"
    .ascii "  br i1 %fits, label %random, label %fail\n"
    .ascii "random:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %status = call i32 @getentropy(ptr %ptr, i32 %count)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_59:
    .ascii "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %milliseconds, 2147483647\n"
    .ascii "  br i1 %valid, label %wait, label %fail\n"
    .ascii "wait:\n"
    .ascii "  %delay = trunc i64 %milliseconds to i32\n"
    .ascii "  %polled = call i32 @poll(ptr null, i32 0, i32 %delay)\n"
    .ascii "  %result = sext i32 %polled to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_60:
    .ascii "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = trunc i64 %handle to i32\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %transferred = call i32 @send(i32 %native, ptr %ptr, i32 %count, i32 16384)\n"
    .ascii "  %wide = sext i32 %transferred to i64\n"
    .ascii "  ret i64 %wide\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_61:
    .ascii "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = trunc i64 %handle to i32\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %transferred = call i32 @recv(i32 %native, ptr %ptr, i32 %count, i32 0)\n"
    .ascii "  %wide = sext i32 %transferred to i64\n"
    .ascii "  ret i64 %wide\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_62:
    .ascii "@asmx.os.modes = private unnamed_addr constant [3 x i32] [i32 0, i32 1537, i32 521]\n"
    .byte 0
.Los_abi_text_63:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %timespec = alloca [2 x i64], align 8\n"
    .ascii "  %status = call i32 @clock_gettime(i32 6, ptr %timespec)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %read, label %fail\n"
    .ascii "read:\n"
    .ascii "  %seconds = load i64, ptr %timespec, align 8\n"
    .ascii "  %fraction = getelementptr i64, ptr %timespec, i32 1\n"
    .ascii "  %nanos = load i64, ptr %fraction, align 8\n"
    .ascii "  %whole_ms = mul i64 %seconds, 1000\n"
    .ascii "  %fraction_ms = udiv i64 %nanos, 1000000\n"
    .ascii "  %ms = add i64 %whole_ms, %fraction_ms\n"
    .ascii "  ret i64 %ms\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_64:
    .ascii "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %is_empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %is_empty, label %done, label %validate\n"
    .ascii "validate:\n"
    .ascii "  %too_large = icmp ugt i64 %length, 256\n"
    .ascii "  br i1 %too_large, label %fail, label %open\n"
    .ascii "open:\n"
    .ascii "  %dev = alloca [13 x i8], align 1\n"
    .ascii "  store [13 x i8] c\"/dev/urandom\\00\", ptr %dev, align 1\n"
    .ascii "  %fd = call i32 (ptr, i32, ...) @open(ptr %dev, i32 0)\n"
    .ascii "  %is_open = icmp sge i32 %fd, 0\n"
    .ascii "  br i1 %is_open, label %begin, label %fail\n"
    .ascii "begin:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  br label %loop\n"
    .ascii "loop:\n"
    .ascii "  %offset = phi i64 [ 0, %begin ], [ %next, %advance ]\n"
    .ascii "  %address = getelementptr i8, ptr %ptr, i64 %offset\n"
    .ascii "  %remaining = sub i64 %length, %offset\n"
    .ascii "  %read = call i64 @read(i32 %fd, ptr %address, i64 %remaining)\n"
    .ascii "  %progress = icmp sgt i64 %read, 0\n"
    .ascii "  br i1 %progress, label %advance, label %release\n"
    .ascii "advance:\n"
    .ascii "  %next = add i64 %offset, %read\n"
    .ascii "  %complete = icmp eq i64 %next, %length\n"
    .ascii "  br i1 %complete, label %release, label %loop\n"
    .ascii "release:\n"
    .ascii "  %result = phi i64 [ 0, %advance ], [ -1, %loop ]\n"
    .ascii "  %closed = call i32 @close(i32 %fd)\n"
    .ascii "  ret i64 %result\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_65:
    .ascii "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %argv = alloca [2 x ptr]\n"
    .ascii "  %child = alloca i32, align 4\n"
    .ascii "  %status = alloca i32, align 4\n"
    .ascii "  %file = inttoptr i64 %path to ptr\n"
    .ascii "  store ptr %file, ptr %argv\n"
    .ascii "  %end = getelementptr ptr, ptr %argv, i32 1\n"
    .ascii "  store ptr null, ptr %end\n"
    .ascii "  %global_env = call ptr @_NSGetEnviron()\n"
    .ascii "  %envp = load ptr, ptr %global_env\n"
    .ascii "  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n"
    .ascii "  %spawned = icmp eq i32 %spawn, 0\n"
    .ascii "  br i1 %spawned, label %reap, label %fail\n"
    .ascii "reap:\n"
    .ascii "  %pid = load i32, ptr %child, align 4\n"
    .ascii "  br label %wait\n"
    .ascii "wait:\n"
    .ascii "  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n"
    .ascii "  %returned = icmp eq i32 %waited, %pid\n"
    .ascii "  br i1 %returned, label %verify, label %interrupted\n"
    .ascii "interrupted:\n"
    .ascii "  %error_ptr = call ptr @__error()\n"
    .ascii "  %error = load i32, ptr %error_ptr, align 4\n"
    .ascii "  %retry = icmp eq i32 %error, 4\n"
    .ascii "  br i1 %retry, label %wait, label %fail\n"
    .ascii "verify:\n"
    .ascii "  %encoded = load i32, ptr %status, align 4\n"
    .ascii "  %signal = and i32 %encoded, 127\n"
    .ascii "  %exited = icmp eq i32 %signal, 0\n"
    .ascii "  br i1 %exited, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %shifted = lshr i32 %encoded, 8\n"
    .ascii "  %code = and i32 %shifted, 255\n"
    .ascii "  %result = zext i32 %code to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_66:
    .ascii "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 1\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %invalid = or i1 %bad_port, %bad_addr\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp slt i32 %socket, 0\n"
    .ascii "  br i1 %socket_failed, label %failure, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i8 16, ptr %address, align 1\n"
    .ascii "  %family = getelementptr i8, ptr %address, i32 1\n"
    .ascii "  store i8 2, ptr %family, align 1\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @connect(i32 %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @close(i32 %socket)\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_67:
    .ascii "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 0\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n"
    .ascii "  %bad_endpoint = or i1 %bad_port, %bad_addr\n"
    .ascii "  %invalid = or i1 %bad_endpoint, %bad_backlog\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp slt i32 %socket, 0\n"
    .ascii "  br i1 %socket_failed, label %failure, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i8 16, ptr %address, align 1\n"
    .ascii "  %family = getelementptr i8, ptr %address, i32 1\n"
    .ascii "  store i8 2, ptr %family, align 1\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @bind(i32 %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %listen, label %close\n"
    .ascii "listen:\n"
    .ascii "  %queue = trunc i64 %backlog to i32\n"
    .ascii "  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n"
    .ascii "  %listening = icmp eq i32 %listen_status, 0\n"
    .ascii "  br i1 %listening, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = zext i32 %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @close(i32 %socket)\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_68:
    .ascii "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = trunc i64 %handle to i32\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 524288)\n"
    .ascii "  ret i64 %transferred\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_69:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %timespec = alloca [2 x i64], align 8\n"
    .ascii "  %status = call i32 @clock_gettime(i32 4, ptr %timespec)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %read, label %fail\n"
    .ascii "read:\n"
    .ascii "  %seconds = load i64, ptr %timespec, align 8\n"
    .ascii "  %fraction = getelementptr i64, ptr %timespec, i32 1\n"
    .ascii "  %nanos = load i64, ptr %fraction, align 8\n"
    .ascii "  %whole_ms = mul i64 %seconds, 1000\n"
    .ascii "  %fraction_ms = udiv i64 %nanos, 1000000\n"
    .ascii "  %ms = add i64 %whole_ms, %fraction_ms\n"
    .ascii "  ret i64 %ms\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_70:
    .ascii "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %argv = alloca [2 x ptr]\n"
    .ascii "  %child = alloca i32, align 4\n"
    .ascii "  %status = alloca i32, align 4\n"
    .ascii "  %file = inttoptr i64 %path to ptr\n"
    .ascii "  store ptr %file, ptr %argv\n"
    .ascii "  %end = getelementptr ptr, ptr %argv, i32 1\n"
    .ascii "  store ptr null, ptr %end\n"
    .ascii "  %envp = load ptr, ptr @environ\n"
    .ascii "  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n"
    .ascii "  %spawned = icmp eq i32 %spawn, 0\n"
    .ascii "  br i1 %spawned, label %reap, label %fail\n"
    .ascii "reap:\n"
    .ascii "  %pid = load i32, ptr %child, align 4\n"
    .ascii "  br label %wait\n"
    .ascii "wait:\n"
    .ascii "  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n"
    .ascii "  %returned = icmp eq i32 %waited, %pid\n"
    .ascii "  br i1 %returned, label %verify, label %interrupted\n"
    .ascii "interrupted:\n"
    .ascii "  %error_ptr = call ptr @__error()\n"
    .ascii "  %error = load i32, ptr %error_ptr, align 4\n"
    .ascii "  %retry = icmp eq i32 %error, 4\n"
    .ascii "  br i1 %retry, label %wait, label %fail\n"
    .ascii "verify:\n"
    .ascii "  %encoded = load i32, ptr %status, align 4\n"
    .ascii "  %signal = and i32 %encoded, 127\n"
    .ascii "  %exited = icmp eq i32 %signal, 0\n"
    .ascii "  br i1 %exited, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %shifted = lshr i32 %encoded, 8\n"
    .ascii "  %code = and i32 %shifted, 255\n"
    .ascii "  %result = zext i32 %code to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_71:
    .ascii "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp ugt i64 %handle, 2147483647\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = trunc i64 %handle to i32\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 131072)\n"
    .ascii "  ret i64 %transferred\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_72:
    .ascii "define internal i64 @asmx_os_std(i64 %stream) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %stream, 2\n"
    .ascii "  br i1 %valid, label %fetch, label %fail\n"
    .ascii "fetch:\n"
    .ascii "  %index = trunc i64 %stream to i32\n"
    .ascii "  %selector = sub i32 -10, %index\n"
    .ascii "  %native = call ptr @GetStdHandle(i32 %selector)\n"
    .ascii "  %missing = icmp eq ptr %native, null\n"
    .ascii "  %invalid = icmp eq ptr %native, inttoptr (i64 -1 to ptr)\n"
    .ascii "  %failed = or i1 %missing, %invalid\n"
    .ascii "  %handle = ptrtoint ptr %native to i64\n"
    .ascii "  %result = select i1 %failed, i64 -1, i64 %handle\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_73:
    .ascii "define internal i64 @asmx_os_open(i64 %path, i64 %mode) noinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %mode, 2\n"
    .ascii "  br i1 %valid, label %measure, label %fail\n"
    .ascii "measure:\n"
    .ascii "  %utf8 = inttoptr i64 %path to ptr\n"
    .ascii "  %count = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)\n"
    .ascii "  %above_limit = icmp ugt i32 %count, 32768\n"
    .ascii "  %empty = icmp eq i32 %count, 0\n"
    .ascii "  %invalid = or i1 %above_limit, %empty\n"
    .ascii "  br i1 %invalid, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call ptr @GetProcessHeap()\n"
    .ascii "  %missing_heap = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing_heap, label %fail, label %reserve\n"
    .ascii "reserve:\n"
    .ascii "  %bytes = shl nuw i32 %count, 1\n"
    .ascii "  %size = zext i32 %bytes to i64\n"
    .ascii "  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %size)\n"
    .ascii "  %missing_buffer = icmp eq ptr %wide, null\n"
    .ascii "  br i1 %missing_buffer, label %fail, label %convert\n"
    .ascii "convert:\n"
    .ascii "  %copied = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %count)\n"
    .ascii "  %converted = icmp eq i32 %copied, %count\n"
    .ascii "  br i1 %converted, label %open, label %release\n"
    .ascii "open:\n"
    .ascii "  %access_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.access, i64 0, i64 %mode\n"
    .ascii "  %access = load i32, ptr %access_slot, align 4\n"
    .ascii "  %disposition_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.disposition, i64 0, i64 %mode\n"
    .ascii "  %disposition = load i32, ptr %disposition_slot, align 4\n"
    .ascii "  %native = call ptr @CreateFileW(ptr %wide, i32 %access, i32 7, ptr null, i32 %disposition, i32 128, ptr null)\n"
    .ascii "  %invalid_handle = icmp eq ptr %native, inttoptr (i64 -1 to ptr)\n"
    .ascii "  %handle = ptrtoint ptr %native to i64\n"
    .ascii "  %opened = select i1 %invalid_handle, i64 -1, i64 %handle\n"
    .ascii "  br label %release\n"
    .ascii "release:\n"
    .ascii "  %result = phi i64 [ -1, %convert ], [ %opened, %open ]\n"
    .ascii "  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_74:
    .ascii "@asmx.os.access = private unnamed_addr constant [3 x i32] [i32 -2147483648, i32 1073741824, i32 4]\n"
    .ascii "@asmx.os.disposition = private unnamed_addr constant [3 x i32] [i32 3, i32 2, i32 4]\n"
    .byte 0
.Los_abi_text_75:
    .ascii "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %transferred = alloca i32, align 4\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %native_handle = inttoptr i64 %handle to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  store i32 0, ptr %transferred, align 4\n"
    .ascii "  %ok = call i32 @ReadFile(ptr %native_handle, ptr %ptr, i32 %count, ptr %transferred, ptr null)\n"
    .ascii "  %success = icmp ne i32 %ok, 0\n"
    .ascii "  br i1 %success, label %done, label %read_error\n"
    .ascii "read_error:\n"
    .ascii "  %error = call i32 @GetLastError()\n"
    .ascii "  switch i32 %error, label %fail [\n"
    .ascii "    i32 38, label %eof\n"
    .ascii "    i32 109, label %eof\n"
    .ascii "    i32 234, label %done\n"
    .ascii "  ]\n"
    .ascii "eof:\n"
    .ascii "  ret i64 0\n"
    .ascii "done:\n"
    .ascii "  %bytes = load i32, ptr %transferred, align 4\n"
    .ascii "  %result = zext i32 %bytes to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_76:
    .ascii "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %transferred = alloca i32, align 4\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %native_handle = inttoptr i64 %handle to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  store i32 0, ptr %transferred, align 4\n"
    .ascii "  %ok = call i32 @WriteFile(ptr %native_handle, ptr %ptr, i32 %count, ptr %transferred, ptr null)\n"
    .ascii "  %success = icmp ne i32 %ok, 0\n"
    .ascii "  br i1 %success, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %bytes = load i32, ptr %transferred, align 4\n"
    .ascii "  %result = zext i32 %bytes to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_77:
    .ascii "define internal i64 @asmx_os_close(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %missing = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %missing, label %fail, label %close\n"
    .ascii "close:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call i32 @CloseHandle(ptr %native)\n"
    .ascii "  %success = icmp ne i32 %status, 0\n"
    .ascii "  %result = select i1 %success, i64 0, i64 -1\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_78:
    .ascii "define internal i64 @asmx_os_sync(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %io_status = alloca [2 x ptr], align 8\n"
    .ascii "  %missing = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %missing, label %fail, label %flush\n"
    .ascii "flush:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call i32 @NtFlushBuffersFile(ptr %native, ptr %io_status)\n"
    .ascii "  %success = icmp sge i32 %status, 0\n"
    .ascii "  %result = select i1 %success, i64 0, i64 -1\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_79:
    .ascii "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call ptr @GetProcessHeap()\n"
    .ascii "  %missing = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing, label %fail, label %reserve\n"
    .ascii "reserve:\n"
    .ascii "  %ptr = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %length)\n"
    .ascii "  %address = ptrtoint ptr %ptr to i64\n"
    .ascii "  ret i64 %address\n"
    .ascii "fail:\n"
    .ascii "  ret i64 0\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_80:
    .ascii "define internal i64 @asmx_os_free(i64 %address) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %address, 0\n"
    .ascii "  br i1 %empty, label %noop, label %release\n"
    .ascii "release:\n"
    .ascii "  %heap = call ptr @GetProcessHeap()\n"
    .ascii "  %missing = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing, label %fail, label %free\n"
    .ascii "free:\n"
    .ascii "  %ptr = inttoptr i64 %address to ptr\n"
    .ascii "  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %ptr)\n"
    .ascii "  %success = icmp ne i32 %freed, 0\n"
    .ascii "  %result = select i1 %success, i64 0, i64 -1\n"
    .ascii "  ret i64 %result\n"
    .ascii "noop:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_81:
    .ascii "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) noinline {\n"
    .ascii "entry:\n"
    .ascii "  %key = alloca [256 x i16], align 2\n"
    .ascii "  %valid = icmp ule i64 %capacity, 2147483647\n"
    .ascii "  br i1 %valid, label %convert_name, label %fail\n"
    .ascii "convert_name:\n"
    .ascii "  %name_ptr = inttoptr i64 %name to ptr\n"
    .ascii "  %name_count = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %name_ptr, i32 -1, ptr %key, i32 256)\n"
    .ascii "  %valid_key = icmp ugt i32 %name_count, 1\n"
    .ascii "  br i1 %valid_key, label %lookup, label %fail\n"
    .ascii "lookup:\n"
    .ascii "  call void @SetLastError(i32 0)\n"
    .ascii "  %size = call i32 @GetEnvironmentVariableW(ptr %key, ptr null, i32 0)\n"
    .ascii "  %size_is_zero = icmp eq i32 %size, 0\n"
    .ascii "  br i1 %size_is_zero, label %maybe_empty, label %allocate\n"
    .ascii "maybe_empty:\n"
    .ascii "  %error = call i32 @GetLastError()\n"
    .ascii "  %is_empty = icmp eq i32 %error, 0\n"
    .ascii "  br i1 %is_empty, label %empty, label %fail\n"
    .ascii "empty:\n"
    .ascii "  %room = icmp ne i64 %capacity, 0\n"
    .ascii "  br i1 %room, label %write_empty, label %report_empty\n"
    .ascii "write_empty:\n"
    .ascii "  %output_empty = inttoptr i64 %buffer to ptr\n"
    .ascii "  store i8 0, ptr %output_empty\n"
    .ascii "  br label %report_empty\n"
    .ascii "report_empty:\n"
    .ascii "  ret i64 1\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call ptr @GetProcessHeap()\n"
    .ascii "  %heap_ok = icmp ne ptr %heap, null\n"
    .ascii "  %bounded = icmp ule i32 %size, 32768\n"
    .ascii "  %can_allocate = and i1 %bounded, %heap_ok\n"
    .ascii "  br i1 %can_allocate, label %reserve, label %fail\n"
    .ascii "reserve:\n"
    .ascii "  %bytes = shl nuw i32 %size, 1\n"
    .ascii "  %wide_bytes = zext i32 %bytes to i64\n"
    .ascii "  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %wide_bytes)\n"
    .ascii "  %allocated = icmp ne ptr %wide, null\n"
    .ascii "  br i1 %allocated, label %fetch, label %fail\n"
    .ascii "fetch:\n"
    .ascii "  call void @SetLastError(i32 0)\n"
    .ascii "  %copied = call i32 @GetEnvironmentVariableW(ptr %key, ptr %wide, i32 %size)\n"
    .ascii "  %fits = icmp ult i32 %copied, %size\n"
    .ascii "  %returned = icmp ne i32 %copied, 0\n"
    .ascii "  br i1 %returned, label %check_capacity, label %check_empty\n"
    .ascii "check_capacity:\n"
    .ascii "  br i1 %fits, label %measure, label %release\n"
    .ascii "check_empty:\n"
    .ascii "  %changed_error = call i32 @GetLastError()\n"
    .ascii "  %still_exists = icmp eq i32 %changed_error, 0\n"
    .ascii "  br i1 %still_exists, label %prepare_empty, label %release\n"
    .ascii "prepare_empty:\n"
    .ascii "  store i16 0, ptr %wide, align 2\n"
    .ascii "  br label %measure\n"
    .ascii "measure:\n"
    .ascii "  %needed = call i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr null, i32 0, ptr null, ptr null)\n"
    .ascii "  %has_size = icmp ne i32 %needed, 0\n"
    .ascii "  br i1 %has_size, label %size_ok, label %release\n"
    .ascii "size_ok:\n"
    .ascii "  %required = zext i32 %needed to i64\n"
    .ascii "  %room_for_value = icmp ule i64 %required, %capacity\n"
    .ascii "  br i1 %room_for_value, label %convert, label %release\n"
    .ascii "convert:\n"
    .ascii "  %output = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = call i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr %output, i32 %needed, ptr null, ptr null)\n"
    .ascii "  %success = icmp eq i32 %count, %needed\n"
    .ascii "  %converted = select i1 %success, i64 %required, i64 -1\n"
    .ascii "  br label %release\n"
    .ascii "release:\n"
    .ascii "  %result = phi i64 [ -1, %check_capacity ], [ -1, %check_empty ], [ -1, %measure ],\n"
    .ascii "                    [ %required, %size_ok ], [ %converted, %convert ]\n"
    .ascii "  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_82:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %ms = call i64 @GetTickCount64()\n"
    .ascii "  ret i64 %ms\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_83:
    .ascii "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %done, label %validate\n"
    .ascii "validate:\n"
    .ascii "  %fits = icmp ule i64 %length, 256\n"
    .ascii "  br i1 %fits, label %random, label %fail\n"
    .ascii "random:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %status = call i32 @BCryptGenRandom(ptr null, ptr %ptr, i32 %count, i32 2)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_84:
    .ascii "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %milliseconds, 2147483647\n"
    .ascii "  br i1 %valid, label %wait, label %fail\n"
    .ascii "wait:\n"
    .ascii "  %delay = trunc i64 %milliseconds to i32\n"
    .ascii "  call void @Sleep(i32 %delay)\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_85:
    .ascii "define internal i64 @asmx_os_run(i64 %path) noinline {\n"
    .ascii "entry:\n"
    .ascii "  %startup = alloca [104 x i8], align 8\n"
    .ascii "  %process = alloca [24 x i8], align 8\n"
    .ascii "  %status = alloca i32, align 4\n"
    .ascii "  %utf8 = inttoptr i64 %path to ptr\n"
    .ascii "  %size = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)\n"
    .ascii "  %too_large = icmp ugt i32 %size, 32768\n"
    .ascii "  %empty = icmp ule i32 %size, 1\n"
    .ascii "  %invalid = or i1 %too_large, %empty\n"
    .ascii "  br i1 %invalid, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call ptr @GetProcessHeap()\n"
    .ascii "  %missing_heap = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing_heap, label %fail, label %reserve\n"
    .ascii "reserve:\n"
    .ascii "  %bytes = shl nuw i32 %size, 1\n"
    .ascii "  %wide_bytes = zext i32 %bytes to i64\n"
    .ascii "  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %wide_bytes)\n"
    .ascii "  %allocated = icmp ne ptr %wide, null\n"
    .ascii "  br i1 %allocated, label %convert, label %fail\n"
    .ascii "convert:\n"
    .ascii "  %copied = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %size)\n"
    .ascii "  %converted = icmp eq i32 %copied, %size\n"
    .ascii "  br i1 %converted, label %launch, label %release\n"
    .ascii "launch:\n"
    .ascii "  store [104 x i8] zeroinitializer, ptr %startup, align 8\n"
    .ascii "  store i32 104, ptr %startup, align 8\n"
    .ascii "  %started = call i32 @CreateProcessW(ptr %wide, ptr null, ptr null, ptr null,\n"
    .ascii "                                     i32 0, i32 0, ptr null, ptr null, ptr %startup, ptr %process)\n"
    .ascii "  %spawned = icmp ne i32 %started, 0\n"
    .ascii "  br label %release\n"
    .ascii "release:\n"
    .ascii "  %launched = phi i1 [ false, %convert ], [ %spawned, %launch ]\n"
    .ascii "  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n"
    .ascii "  br i1 %launched, label %wait, label %fail\n"
    .ascii "wait:\n"
    .ascii "  %handle = load ptr, ptr %process\n"
    .ascii "  %thread_slot = getelementptr ptr, ptr %process, i32 1\n"
    .ascii "  %thread = load ptr, ptr %thread_slot\n"
    .ascii "  %thread_closed = call i32 @CloseHandle(ptr %thread)\n"
    .ascii "  %waited = call i32 @WaitForSingleObject(ptr %handle, i32 -1)\n"
    .ascii "  %signalled = icmp eq i32 %waited, 0\n"
    .ascii "  br i1 %signalled, label %verify, label %close\n"
    .ascii "verify:\n"
    .ascii "  %exit_status = call i32 @GetExitCodeProcess(ptr %handle, ptr %status)\n"
    .ascii "  %ok = icmp ne i32 %exit_status, 0\n"
    .ascii "  br i1 %ok, label %done, label %close\n"
    .ascii "done:\n"
    .ascii "  %code = load i32, ptr %status, align 4\n"
    .ascii "  %low = and i32 %code, 255\n"
    .ascii "  %result = zext i32 %low to i64\n"
    .ascii "  br label %close\n"
    .ascii "close:\n"
    .ascii "  %returned = phi i64 [ -1, %wait ], [ -1, %verify ], [ %result, %done ]\n"
    .ascii "  %closed = call i32 @CloseHandle(ptr %handle)\n"
    .ascii "  ret i64 %returned\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_86:
    .ascii "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %wsadata = alloca [512 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 1\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %invalid = or i1 %bad_port, %bad_addr\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n"
    .ascii "  %ready = icmp eq i32 %started, 0\n"
    .ascii "  br i1 %ready, label %socket_open, label %failure\n"
    .ascii "socket_open:\n"
    .ascii "  %socket = call ptr @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp eq ptr %socket, inttoptr (i64 -1 to ptr)\n"
    .ascii "  br i1 %socket_failed, label %cleanup, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @connect(ptr %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = ptrtoint ptr %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @closesocket(ptr %socket)\n"
    .ascii "  br label %cleanup\n"
    .ascii "cleanup:\n"
    .ascii "  %released = call i32 @WSACleanup()\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_87:
    .ascii "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %wsadata = alloca [512 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 0\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n"
    .ascii "  %bad_endpoint = or i1 %bad_port, %bad_addr\n"
    .ascii "  %invalid = or i1 %bad_endpoint, %bad_backlog\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n"
    .ascii "  %ready = icmp eq i32 %started, 0\n"
    .ascii "  br i1 %ready, label %socket_open, label %failure\n"
    .ascii "socket_open:\n"
    .ascii "  %socket = call ptr @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp eq ptr %socket, inttoptr (i64 -1 to ptr)\n"
    .ascii "  br i1 %socket_failed, label %cleanup, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call i32 @bind(ptr %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %listen, label %close\n"
    .ascii "listen:\n"
    .ascii "  %queue = trunc i64 %backlog to i32\n"
    .ascii "  %listen_status = call i32 @listen(ptr %socket, i32 %queue)\n"
    .ascii "  %listening = icmp eq i32 %listen_status, 0\n"
    .ascii "  br i1 %listening, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = ptrtoint ptr %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call i32 @closesocket(ptr %socket)\n"
    .ascii "  br label %cleanup\n"
    .ascii "cleanup:\n"
    .ascii "  %released = call i32 @WSACleanup()\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_88:
    .ascii "define internal i64 @asmx_os_tcp_accept(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %wsadata = alloca [512 x i8], align 8\n"
    .ascii "  %invalid = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %invalid, label %failure, label %start\n"
    .ascii "start:\n"
    .ascii "  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n"
    .ascii "  %ready = icmp eq i32 %started, 0\n"
    .ascii "  br i1 %ready, label %accept, label %failure\n"
    .ascii "accept:\n"
    .ascii "  %listener = inttoptr i64 %handle to ptr\n"
    .ascii "  %accepted = call ptr @accept(ptr %listener, ptr null, ptr null)\n"
    .ascii "  %failed = icmp eq ptr %accepted, inttoptr (i64 -1 to ptr)\n"
    .ascii "  br i1 %failed, label %cleanup, label %success\n"
    .ascii "success:\n"
    .ascii "  %result = ptrtoint ptr %accepted to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "cleanup:\n"
    .ascii "  %released = call i32 @WSACleanup()\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_89:
    .ascii "define internal i64 @asmx_os_tcp_port(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %length = alloca i32, align 4\n"
    .ascii "  %invalid = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %invalid, label %failure, label %query\n"
    .ascii "query:\n"
    .ascii "  store i32 16, ptr %length, align 4\n"
    .ascii "  %socket = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call i32 @getsockname(ptr %socket, ptr %address, ptr %length)\n"
    .ascii "  %read = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %read, label %done, label %failure\n"
    .ascii "done:\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %network_port = load i16, ptr %port_slot, align 2\n"
    .ascii "  %port = call zeroext i16 @ntohs(i16 zeroext %network_port)\n"
    .ascii "  %result = zext i16 %port to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_90:
    .ascii "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %transferred = call i32 @send(ptr %native, ptr %ptr, i32 %count, i32 0)\n"
    .ascii "  %wide = sext i32 %transferred to i64\n"
    .ascii "  ret i64 %wide\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_91:
    .ascii "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %transferred = call i32 @recv(ptr %native, ptr %ptr, i32 %count, i32 0)\n"
    .ascii "  %wide = sext i32 %transferred to i64\n"
    .ascii "  ret i64 %wide\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_92:
    .ascii "define internal i64 @asmx_os_tcp_close(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %invalid = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %invalid, label %fail, label %close\n"
    .ascii "close:\n"
    .ascii "  %socket = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call i32 @closesocket(ptr %socket)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %released = call i32 @WSACleanup()\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_93:
    .ascii "define internal i64 @asmx_os_pid() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %native = call i32 @GetCurrentProcessId()\n"
    .ascii "  %value = zext i32 %native to i64\n"
    .ascii "  ret i64 %value\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_94:
    .ascii "define internal i64 @asmx_os_page_size() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %info = alloca [48 x i8], align 8\n"
    .ascii "  call void @GetSystemInfo(ptr %info)\n"
    .ascii "  %slot = getelementptr inbounds i8, ptr %info, i64 4\n"
    .ascii "  %page_size = load i32, ptr %slot, align 4\n"
    .ascii "  %result = zext i32 %page_size to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_95:
    .ascii "define internal void @asmx_os_exit(i64 %status) alwaysinline noreturn {\n"
    .ascii "entry:\n"
    .ascii "  %low = trunc i64 %status to i32\n"
    .ascii "  %code = and i32 %low, 255\n"
    .ascii "  call void @ExitProcess(i32 %code)\n"
    .ascii "  unreachable\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_96:
    .ascii "define internal i64 @asmx_os_std(i64 %stream) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %stream, 2\n"
    .ascii "  br i1 %valid, label %fetch, label %fail\n"
    .ascii "fetch:\n"
    .ascii "  %index = trunc i64 %stream to i32\n"
    .ascii "  %selector = sub i32 -10, %index\n"
    .ascii "  %native = call x86_stdcallcc ptr @GetStdHandle(i32 %selector)\n"
    .ascii "  %missing = icmp eq ptr %native, null\n"
    .ascii "  %invalid = icmp eq ptr %native, inttoptr (i64 -1 to ptr)\n"
    .ascii "  %failed = or i1 %missing, %invalid\n"
    .ascii "  %handle = ptrtoint ptr %native to i64\n"
    .ascii "  %result = select i1 %failed, i64 -1, i64 %handle\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_97:
    .ascii "define internal i64 @asmx_os_open(i64 %path, i64 %mode) noinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %mode, 2\n"
    .ascii "  br i1 %valid, label %measure, label %fail\n"
    .ascii "measure:\n"
    .ascii "  %utf8 = inttoptr i64 %path to ptr\n"
    .ascii "  %count = call x86_stdcallcc i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)\n"
    .ascii "  %above_limit = icmp ugt i32 %count, 32768\n"
    .ascii "  %empty = icmp eq i32 %count, 0\n"
    .ascii "  %invalid = or i1 %above_limit, %empty\n"
    .ascii "  br i1 %invalid, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call x86_stdcallcc ptr @GetProcessHeap()\n"
    .ascii "  %missing_heap = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing_heap, label %fail, label %reserve\n"
    .ascii "reserve:\n"
    .ascii "  %bytes = shl nuw i32 %count, 1\n"
    .ascii "  %wide = call x86_stdcallcc ptr @HeapAlloc(ptr %heap, i32 0, i32 %bytes)\n"
    .ascii "  %missing_buffer = icmp eq ptr %wide, null\n"
    .ascii "  br i1 %missing_buffer, label %fail, label %convert\n"
    .ascii "convert:\n"
    .ascii "  %copied = call x86_stdcallcc i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %count)\n"
    .ascii "  %converted = icmp eq i32 %copied, %count\n"
    .ascii "  br i1 %converted, label %open, label %release\n"
    .ascii "open:\n"
    .ascii "  %access_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.access, i64 0, i64 %mode\n"
    .ascii "  %access = load i32, ptr %access_slot, align 4\n"
    .ascii "  %disposition_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.disposition, i64 0, i64 %mode\n"
    .ascii "  %disposition = load i32, ptr %disposition_slot, align 4\n"
    .ascii "  %native = call x86_stdcallcc ptr @CreateFileW(ptr %wide, i32 %access, i32 7, ptr null, i32 %disposition, i32 128, ptr null)\n"
    .ascii "  %invalid_handle = icmp eq ptr %native, inttoptr (i64 -1 to ptr)\n"
    .ascii "  %handle = ptrtoint ptr %native to i64\n"
    .ascii "  %opened = select i1 %invalid_handle, i64 -1, i64 %handle\n"
    .ascii "  br label %release\n"
    .ascii "release:\n"
    .ascii "  %result = phi i64 [ -1, %convert ], [ %opened, %open ]\n"
    .ascii "  %freed = call x86_stdcallcc i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_98:
    .ascii "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %transferred = alloca i32, align 4\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %native_handle = inttoptr i64 %handle to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  store i32 0, ptr %transferred, align 4\n"
    .ascii "  %ok = call x86_stdcallcc i32 @ReadFile(ptr %native_handle, ptr %ptr, i32 %count, ptr %transferred, ptr null)\n"
    .ascii "  %success = icmp ne i32 %ok, 0\n"
    .ascii "  br i1 %success, label %done, label %read_error\n"
    .ascii "read_error:\n"
    .ascii "  %error = call x86_stdcallcc i32 @GetLastError()\n"
    .ascii "  switch i32 %error, label %fail [\n"
    .ascii "    i32 38, label %eof\n"
    .ascii "    i32 109, label %eof\n"
    .ascii "    i32 234, label %done\n"
    .ascii "  ]\n"
    .ascii "eof:\n"
    .ascii "  ret i64 0\n"
    .ascii "done:\n"
    .ascii "  %bytes = load i32, ptr %transferred, align 4\n"
    .ascii "  %result = zext i32 %bytes to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_99:
    .ascii "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %transferred = alloca i32, align 4\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %invalid = or i1 %bad_length, %bad_handle\n"
    .ascii "  br i1 %invalid, label %fail, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %native_handle = inttoptr i64 %handle to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  store i32 0, ptr %transferred, align 4\n"
    .ascii "  %ok = call x86_stdcallcc i32 @WriteFile(ptr %native_handle, ptr %ptr, i32 %count, ptr %transferred, ptr null)\n"
    .ascii "  %success = icmp ne i32 %ok, 0\n"
    .ascii "  br i1 %success, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %bytes = load i32, ptr %transferred, align 4\n"
    .ascii "  %result = zext i32 %bytes to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_100:
    .ascii "define internal i64 @asmx_os_close(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %missing = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %missing, label %fail, label %close\n"
    .ascii "close:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call x86_stdcallcc i32 @CloseHandle(ptr %native)\n"
    .ascii "  %success = icmp ne i32 %status, 0\n"
    .ascii "  %result = select i1 %success, i64 0, i64 -1\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_101:
    .ascii "define internal i64 @asmx_os_sync(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %io_status = alloca [2 x ptr], align 8\n"
    .ascii "  %missing = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %missing, label %fail, label %flush\n"
    .ascii "flush:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call x86_stdcallcc i32 @NtFlushBuffersFile(ptr %native, ptr %io_status)\n"
    .ascii "  %success = icmp sge i32 %status, 0\n"
    .ascii "  %result = select i1 %success, i64 0, i64 -1\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_102:
    .ascii "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  %out_of_range = icmp ugt i64 %length, 4294967295\n"
    .ascii "  %invalid = or i1 %empty, %out_of_range\n"
    .ascii "  br i1 %invalid, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %size = trunc i64 %length to i32\n"
    .ascii "  %heap = call x86_stdcallcc ptr @GetProcessHeap()\n"
    .ascii "  %missing = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing, label %fail, label %reserve\n"
    .ascii "reserve:\n"
    .ascii "  %ptr = call x86_stdcallcc ptr @HeapAlloc(ptr %heap, i32 0, i32 %size)\n"
    .ascii "  %address = ptrtoint ptr %ptr to i64\n"
    .ascii "  ret i64 %address\n"
    .ascii "fail:\n"
    .ascii "  ret i64 0\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_103:
    .ascii "define internal i64 @asmx_os_free(i64 %address) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %address, 0\n"
    .ascii "  br i1 %empty, label %noop, label %release\n"
    .ascii "release:\n"
    .ascii "  %heap = call x86_stdcallcc ptr @GetProcessHeap()\n"
    .ascii "  %missing = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing, label %fail, label %free\n"
    .ascii "free:\n"
    .ascii "  %ptr = inttoptr i64 %address to ptr\n"
    .ascii "  %freed = call x86_stdcallcc i32 @HeapFree(ptr %heap, i32 0, ptr %ptr)\n"
    .ascii "  %success = icmp ne i32 %freed, 0\n"
    .ascii "  %result = select i1 %success, i64 0, i64 -1\n"
    .ascii "  ret i64 %result\n"
    .ascii "noop:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_104:
    .ascii "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) noinline {\n"
    .ascii "entry:\n"
    .ascii "  %key = alloca [256 x i16], align 2\n"
    .ascii "  %valid = icmp ule i64 %capacity, 2147483647\n"
    .ascii "  br i1 %valid, label %convert_name, label %fail\n"
    .ascii "convert_name:\n"
    .ascii "  %name_ptr = inttoptr i64 %name to ptr\n"
    .ascii "  %name_count = call x86_stdcallcc i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %name_ptr, i32 -1, ptr %key, i32 256)\n"
    .ascii "  %valid_key = icmp ugt i32 %name_count, 1\n"
    .ascii "  br i1 %valid_key, label %lookup, label %fail\n"
    .ascii "lookup:\n"
    .ascii "  call x86_stdcallcc void @SetLastError(i32 0)\n"
    .ascii "  %size = call x86_stdcallcc i32 @GetEnvironmentVariableW(ptr %key, ptr null, i32 0)\n"
    .ascii "  %size_is_zero = icmp eq i32 %size, 0\n"
    .ascii "  br i1 %size_is_zero, label %maybe_empty, label %allocate\n"
    .ascii "maybe_empty:\n"
    .ascii "  %error = call x86_stdcallcc i32 @GetLastError()\n"
    .ascii "  %is_empty = icmp eq i32 %error, 0\n"
    .ascii "  br i1 %is_empty, label %empty, label %fail\n"
    .ascii "empty:\n"
    .ascii "  %room = icmp ne i64 %capacity, 0\n"
    .ascii "  br i1 %room, label %write_empty, label %report_empty\n"
    .ascii "write_empty:\n"
    .ascii "  %output_empty = inttoptr i64 %buffer to ptr\n"
    .ascii "  store i8 0, ptr %output_empty\n"
    .ascii "  br label %report_empty\n"
    .ascii "report_empty:\n"
    .ascii "  ret i64 1\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call x86_stdcallcc ptr @GetProcessHeap()\n"
    .ascii "  %heap_ok = icmp ne ptr %heap, null\n"
    .ascii "  %bounded = icmp ule i32 %size, 32768\n"
    .ascii "  %can_allocate = and i1 %bounded, %heap_ok\n"
    .ascii "  br i1 %can_allocate, label %reserve, label %fail\n"
    .ascii "reserve:\n"
    .ascii "  %bytes = shl nuw i32 %size, 1\n"
    .ascii "  %wide = call x86_stdcallcc ptr @HeapAlloc(ptr %heap, i32 0, i32 %bytes)\n"
    .ascii "  %allocated = icmp ne ptr %wide, null\n"
    .ascii "  br i1 %allocated, label %fetch, label %fail\n"
    .ascii "fetch:\n"
    .ascii "  call x86_stdcallcc void @SetLastError(i32 0)\n"
    .ascii "  %copied = call x86_stdcallcc i32 @GetEnvironmentVariableW(ptr %key, ptr %wide, i32 %size)\n"
    .ascii "  %fits = icmp ult i32 %copied, %size\n"
    .ascii "  %returned = icmp ne i32 %copied, 0\n"
    .ascii "  br i1 %returned, label %check_capacity, label %check_empty\n"
    .ascii "check_capacity:\n"
    .ascii "  br i1 %fits, label %measure, label %release\n"
    .ascii "check_empty:\n"
    .ascii "  %changed_error = call x86_stdcallcc i32 @GetLastError()\n"
    .ascii "  %still_exists = icmp eq i32 %changed_error, 0\n"
    .ascii "  br i1 %still_exists, label %prepare_empty, label %release\n"
    .ascii "prepare_empty:\n"
    .ascii "  store i16 0, ptr %wide, align 2\n"
    .ascii "  br label %measure\n"
    .ascii "measure:\n"
    .ascii "  %needed = call x86_stdcallcc i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr null, i32 0, ptr null, ptr null)\n"
    .ascii "  %has_size = icmp ne i32 %needed, 0\n"
    .ascii "  br i1 %has_size, label %size_ok, label %release\n"
    .ascii "size_ok:\n"
    .ascii "  %required = zext i32 %needed to i64\n"
    .ascii "  %room_for_value = icmp ule i64 %required, %capacity\n"
    .ascii "  br i1 %room_for_value, label %convert, label %release\n"
    .ascii "convert:\n"
    .ascii "  %output = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = call x86_stdcallcc i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr %output, i32 %needed, ptr null, ptr null)\n"
    .ascii "  %success = icmp eq i32 %count, %needed\n"
    .ascii "  %converted = select i1 %success, i64 %required, i64 -1\n"
    .ascii "  br label %release\n"
    .ascii "release:\n"
    .ascii "  %result = phi i64 [ -1, %check_capacity ], [ -1, %check_empty ], [ -1, %measure ],\n"
    .ascii "                    [ %required, %size_ok ], [ %converted, %convert ]\n"
    .ascii "  %freed = call x86_stdcallcc i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_105:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %ms = call x86_stdcallcc i64 @GetTickCount64()\n"
    .ascii "  ret i64 %ms\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_106:
    .ascii "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %done, label %validate\n"
    .ascii "validate:\n"
    .ascii "  %fits = icmp ule i64 %length, 256\n"
    .ascii "  br i1 %fits, label %random, label %fail\n"
    .ascii "random:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %status = call x86_stdcallcc i32 @BCryptGenRandom(ptr null, ptr %ptr, i32 %count, i32 2)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_107:
    .ascii "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %milliseconds, 2147483647\n"
    .ascii "  br i1 %valid, label %wait, label %fail\n"
    .ascii "wait:\n"
    .ascii "  %delay = trunc i64 %milliseconds to i32\n"
    .ascii "  call x86_stdcallcc void @Sleep(i32 %delay)\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_108:
    .ascii "define internal i64 @asmx_os_run(i64 %path) noinline {\n"
    .ascii "entry:\n"
    .ascii "  %startup = alloca [68 x i8], align 8\n"
    .ascii "  %process = alloca [24 x i8], align 8\n"
    .ascii "  %status = alloca i32, align 4\n"
    .ascii "  %utf8 = inttoptr i64 %path to ptr\n"
    .ascii "  %size = call x86_stdcallcc i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)\n"
    .ascii "  %too_large = icmp ugt i32 %size, 32768\n"
    .ascii "  %empty = icmp ule i32 %size, 1\n"
    .ascii "  %invalid = or i1 %too_large, %empty\n"
    .ascii "  br i1 %invalid, label %fail, label %allocate\n"
    .ascii "allocate:\n"
    .ascii "  %heap = call x86_stdcallcc ptr @GetProcessHeap()\n"
    .ascii "  %missing_heap = icmp eq ptr %heap, null\n"
    .ascii "  br i1 %missing_heap, label %fail, label %reserve\n"
    .ascii "reserve:\n"
    .ascii "  %bytes = shl nuw i32 %size, 1\n"
    .ascii "  %wide = call x86_stdcallcc ptr @HeapAlloc(ptr %heap, i32 0, i32 %bytes)\n"
    .ascii "  %allocated = icmp ne ptr %wide, null\n"
    .ascii "  br i1 %allocated, label %convert, label %fail\n"
    .ascii "convert:\n"
    .ascii "  %copied = call x86_stdcallcc i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %size)\n"
    .ascii "  %converted = icmp eq i32 %copied, %size\n"
    .ascii "  br i1 %converted, label %launch, label %release\n"
    .ascii "launch:\n"
    .ascii "  store [68 x i8] zeroinitializer, ptr %startup, align 8\n"
    .ascii "  store i32 68, ptr %startup, align 8\n"
    .ascii "  %started = call x86_stdcallcc i32 @CreateProcessW(ptr %wide, ptr null, ptr null, ptr null,\n"
    .ascii "                                     i32 0, i32 0, ptr null, ptr null, ptr %startup, ptr %process)\n"
    .ascii "  %spawned = icmp ne i32 %started, 0\n"
    .ascii "  br label %release\n"
    .ascii "release:\n"
    .ascii "  %launched = phi i1 [ false, %convert ], [ %spawned, %launch ]\n"
    .ascii "  %freed = call x86_stdcallcc i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n"
    .ascii "  br i1 %launched, label %wait, label %fail\n"
    .ascii "wait:\n"
    .ascii "  %handle = load ptr, ptr %process\n"
    .ascii "  %thread_slot = getelementptr ptr, ptr %process, i32 1\n"
    .ascii "  %thread = load ptr, ptr %thread_slot\n"
    .ascii "  %thread_closed = call x86_stdcallcc i32 @CloseHandle(ptr %thread)\n"
    .ascii "  %waited = call x86_stdcallcc i32 @WaitForSingleObject(ptr %handle, i32 -1)\n"
    .ascii "  %signalled = icmp eq i32 %waited, 0\n"
    .ascii "  br i1 %signalled, label %verify, label %close\n"
    .ascii "verify:\n"
    .ascii "  %exit_status = call x86_stdcallcc i32 @GetExitCodeProcess(ptr %handle, ptr %status)\n"
    .ascii "  %ok = icmp ne i32 %exit_status, 0\n"
    .ascii "  br i1 %ok, label %done, label %close\n"
    .ascii "done:\n"
    .ascii "  %code = load i32, ptr %status, align 4\n"
    .ascii "  %low = and i32 %code, 255\n"
    .ascii "  %result = zext i32 %low to i64\n"
    .ascii "  br label %close\n"
    .ascii "close:\n"
    .ascii "  %returned = phi i64 [ -1, %wait ], [ -1, %verify ], [ %result, %done ]\n"
    .ascii "  %closed = call x86_stdcallcc i32 @CloseHandle(ptr %handle)\n"
    .ascii "  ret i64 %returned\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_109:
    .ascii "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %wsadata = alloca [512 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 1\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %invalid = or i1 %bad_port, %bad_addr\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %started = call x86_stdcallcc i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n"
    .ascii "  %ready = icmp eq i32 %started, 0\n"
    .ascii "  br i1 %ready, label %socket_open, label %failure\n"
    .ascii "socket_open:\n"
    .ascii "  %socket = call x86_stdcallcc ptr @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp eq ptr %socket, inttoptr (i64 -1 to ptr)\n"
    .ascii "  br i1 %socket_failed, label %cleanup, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call x86_stdcallcc i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call x86_stdcallcc i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call x86_stdcallcc i32 @connect(ptr %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = ptrtoint ptr %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call x86_stdcallcc i32 @closesocket(ptr %socket)\n"
    .ascii "  br label %cleanup\n"
    .ascii "cleanup:\n"
    .ascii "  %released = call x86_stdcallcc i32 @WSACleanup()\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_110:
    .ascii "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %wsadata = alloca [512 x i8], align 8\n"
    .ascii "  %below = icmp ult i64 %port, 0\n"
    .ascii "  %above = icmp ugt i64 %port, 65535\n"
    .ascii "  %bad_port = or i1 %below, %above\n"
    .ascii "  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n"
    .ascii "  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n"
    .ascii "  %bad_endpoint = or i1 %bad_port, %bad_addr\n"
    .ascii "  %invalid = or i1 %bad_endpoint, %bad_backlog\n"
    .ascii "  br i1 %invalid, label %failure, label %open\n"
    .ascii "open:\n"
    .ascii "  %started = call x86_stdcallcc i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n"
    .ascii "  %ready = icmp eq i32 %started, 0\n"
    .ascii "  br i1 %ready, label %socket_open, label %failure\n"
    .ascii "socket_open:\n"
    .ascii "  %socket = call x86_stdcallcc ptr @socket(i32 2, i32 1, i32 0)\n"
    .ascii "  %socket_failed = icmp eq ptr %socket, inttoptr (i64 -1 to ptr)\n"
    .ascii "  br i1 %socket_failed, label %cleanup, label %prepare\n"
    .ascii "prepare:\n"
    .ascii "  store i16 2, ptr %address, align 2\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %addr_slot = getelementptr i8, ptr %address, i32 4\n"
    .ascii "  %pad = getelementptr i8, ptr %address, i32 8\n"
    .ascii "  %port16 = trunc i64 %port to i16\n"
    .ascii "  %ip32 = trunc i64 %ipv4 to i32\n"
    .ascii "  %network_port = call x86_stdcallcc i16 @htons(i16 zeroext %port16)\n"
    .ascii "  %network_ip = call x86_stdcallcc i32 @htonl(i32 %ip32)\n"
    .ascii "  store i16 %network_port, ptr %port_slot, align 2\n"
    .ascii "  store i32 %network_ip, ptr %addr_slot, align 4\n"
    .ascii "  store [8 x i8] zeroinitializer, ptr %pad, align 8\n"
    .ascii "  %status = call x86_stdcallcc i32 @bind(ptr %socket, ptr %address, i32 16)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %listen, label %close\n"
    .ascii "listen:\n"
    .ascii "  %queue = trunc i64 %backlog to i32\n"
    .ascii "  %listen_status = call x86_stdcallcc i32 @listen(ptr %socket, i32 %queue)\n"
    .ascii "  %listening = icmp eq i32 %listen_status, 0\n"
    .ascii "  br i1 %listening, label %success, label %close\n"
    .ascii "success:\n"
    .ascii "  %result = ptrtoint ptr %socket to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "close:\n"
    .ascii "  %closed = call x86_stdcallcc i32 @closesocket(ptr %socket)\n"
    .ascii "  br label %cleanup\n"
    .ascii "cleanup:\n"
    .ascii "  %released = call x86_stdcallcc i32 @WSACleanup()\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_111:
    .ascii "define internal i64 @asmx_os_tcp_accept(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %wsadata = alloca [512 x i8], align 8\n"
    .ascii "  %invalid = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %invalid, label %failure, label %start\n"
    .ascii "start:\n"
    .ascii "  %started = call x86_stdcallcc i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n"
    .ascii "  %ready = icmp eq i32 %started, 0\n"
    .ascii "  br i1 %ready, label %accept, label %failure\n"
    .ascii "accept:\n"
    .ascii "  %listener = inttoptr i64 %handle to ptr\n"
    .ascii "  %accepted = call x86_stdcallcc ptr @accept(ptr %listener, ptr null, ptr null)\n"
    .ascii "  %failed = icmp eq ptr %accepted, inttoptr (i64 -1 to ptr)\n"
    .ascii "  br i1 %failed, label %cleanup, label %success\n"
    .ascii "success:\n"
    .ascii "  %result = ptrtoint ptr %accepted to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "cleanup:\n"
    .ascii "  %released = call x86_stdcallcc i32 @WSACleanup()\n"
    .ascii "  br label %failure\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_112:
    .ascii "define internal i64 @asmx_os_tcp_port(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %address = alloca [16 x i8], align 8\n"
    .ascii "  %length = alloca i32, align 4\n"
    .ascii "  %invalid = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %invalid, label %failure, label %query\n"
    .ascii "query:\n"
    .ascii "  store i32 16, ptr %length, align 4\n"
    .ascii "  %socket = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call x86_stdcallcc i32 @getsockname(ptr %socket, ptr %address, ptr %length)\n"
    .ascii "  %read = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %read, label %done, label %failure\n"
    .ascii "done:\n"
    .ascii "  %port_slot = getelementptr i8, ptr %address, i32 2\n"
    .ascii "  %network_port = load i16, ptr %port_slot, align 2\n"
    .ascii "  %port = call x86_stdcallcc zeroext i16 @ntohs(i16 zeroext %network_port)\n"
    .ascii "  %result = zext i16 %port to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_113:
    .ascii "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %transferred = call x86_stdcallcc i32 @send(ptr %native, ptr %ptr, i32 %count, i32 0)\n"
    .ascii "  %wide = sext i32 %transferred to i64\n"
    .ascii "  ret i64 %wide\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_114:
    .ascii "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %bad_handle = icmp eq i64 %handle, -1\n"
    .ascii "  %bad_length = icmp ugt i64 %length, 2147483647\n"
    .ascii "  %invalid = or i1 %bad_handle, %bad_length\n"
    .ascii "  br i1 %invalid, label %failure, label %transfer\n"
    .ascii "transfer:\n"
    .ascii "  %native = inttoptr i64 %handle to ptr\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %transferred = call x86_stdcallcc i32 @recv(ptr %native, ptr %ptr, i32 %count, i32 0)\n"
    .ascii "  %wide = sext i32 %transferred to i64\n"
    .ascii "  ret i64 %wide\n"
    .ascii "failure:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_115:
    .ascii "define internal i64 @asmx_os_tcp_close(i64 %handle) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %invalid = icmp eq i64 %handle, -1\n"
    .ascii "  br i1 %invalid, label %fail, label %close\n"
    .ascii "close:\n"
    .ascii "  %socket = inttoptr i64 %handle to ptr\n"
    .ascii "  %status = call x86_stdcallcc i32 @closesocket(ptr %socket)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  %released = call x86_stdcallcc i32 @WSACleanup()\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_116:
    .ascii "define internal i64 @asmx_os_pid() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %native = call x86_stdcallcc i32 @GetCurrentProcessId()\n"
    .ascii "  %value = zext i32 %native to i64\n"
    .ascii "  ret i64 %value\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_117:
    .ascii "define internal i64 @asmx_os_page_size() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %info = alloca [48 x i8], align 8\n"
    .ascii "  call x86_stdcallcc void @GetSystemInfo(ptr %info)\n"
    .ascii "  %slot = getelementptr inbounds i8, ptr %info, i64 4\n"
    .ascii "  %page_size = load i32, ptr %slot, align 4\n"
    .ascii "  %result = zext i32 %page_size to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_118:
    .ascii "define internal void @asmx_os_exit(i64 %status) alwaysinline noreturn {\n"
    .ascii "entry:\n"
    .ascii "  %low = trunc i64 %status to i32\n"
    .ascii "  %code = and i32 %low, 255\n"
    .ascii "  call x86_stdcallcc void @ExitProcess(i32 %code)\n"
    .ascii "  unreachable\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_119:
    .ascii "define internal i64 @asmx_os_open(i64 %path, i64 %mode) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %valid = icmp ule i64 %mode, 2\n"
    .ascii "  br i1 %valid, label %open, label %fail\n"
    .ascii "open:\n"
    .ascii "  %ptr = inttoptr i64 %path to ptr\n"
    .ascii "  %slot = getelementptr inbounds [3 x i32], ptr @asmx.os.modes, i64 0, i64 %mode\n"
    .ascii "  %flags = load i32, ptr %slot, align 4\n"
    .ascii "  %fd = call i32 @__wasilibc_open_nomode(ptr %ptr, i32 %flags)\n"
    .ascii "  %result = sext i32 %fd to i64\n"
    .ascii "  ret i64 %result\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_120:
    .ascii "@asmx.os.modes = private unnamed_addr constant [3 x i32] [i32 67108864, i32 268472320, i32 268439553]\n"
    .byte 0
.Los_abi_text_121:
    .ascii "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %ticks = alloca i64, align 8\n"
    .ascii "  %status = call i32 @__wasi_clock_time_get(i32 1, i64 1000000, ptr %ticks)\n"
    .ascii "  %success = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %success, label %ready, label %fail\n"
    .ascii "ready:\n"
    .ascii "  %ns = load i64, ptr %ticks, align 8\n"
    .ascii "  %ms = udiv i64 %ns, 1000000\n"
    .ascii "  ret i64 %ms\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_122:
    .ascii "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\n"
    .ascii "entry:\n"
    .ascii "  %empty = icmp eq i64 %length, 0\n"
    .ascii "  br i1 %empty, label %done, label %validate\n"
    .ascii "validate:\n"
    .ascii "  %fits = icmp ule i64 %length, 256\n"
    .ascii "  br i1 %fits, label %random, label %fail\n"
    .ascii "random:\n"
    .ascii "  %ptr = inttoptr i64 %buffer to ptr\n"
    .ascii "  %count = trunc i64 %length to i32\n"
    .ascii "  %status = call i32 @__wasi_random_get(ptr %ptr, i32 %count)\n"
    .ascii "  %ok = icmp eq i32 %status, 0\n"
    .ascii "  br i1 %ok, label %done, label %fail\n"
    .ascii "done:\n"
    .ascii "  ret i64 0\n"
    .ascii "fail:\n"
    .ascii "  ret i64 -1\n"
    .ascii "}\n"
    .ascii "\n"
    .byte 0
.Los_abi_text_123:
    .ascii "open"
    .byte 0
.Los_abi_text_124:
    .ascii "declare i32 @open(ptr, i32, ...)\n"
    .byte 0
.Los_abi_text_125:
    .ascii "read"
    .byte 0
.Los_abi_text_126:
    .ascii "declare i64 @read(i32, ptr, i64)\n"
    .byte 0
.Los_abi_text_127:
    .ascii "write"
    .byte 0
.Los_abi_text_128:
    .ascii "declare i64 @write(i32, ptr, i64)\n"
    .byte 0
.Los_abi_text_129:
    .ascii "close"
    .byte 0
.Los_abi_text_130:
    .ascii "declare i32 @close(i32)\n"
    .byte 0
.Los_abi_text_131:
    .ascii "fsync"
    .byte 0
.Los_abi_text_132:
    .ascii "declare i32 @fsync(i32)\n"
    .byte 0
.Los_abi_text_133:
    .ascii "malloc"
    .byte 0
.Los_abi_text_134:
    .ascii "declare ptr @malloc(i64)\n"
    .byte 0
.Los_abi_text_135:
    .ascii "free"
    .byte 0
.Los_abi_text_136:
    .ascii "declare void @free(ptr)\n"
    .byte 0
.Los_abi_text_137:
    .ascii "getenv"
    .byte 0
.Los_abi_text_138:
    .ascii "declare ptr @getenv(ptr)\n"
    .byte 0
.Los_abi_text_139:
    .ascii "memcpy"
    .byte 0
.Los_abi_text_140:
    .ascii "declare ptr @memcpy(ptr, ptr, i64)\n"
    .byte 0
.Los_abi_text_141:
    .ascii "strlen"
    .byte 0
.Los_abi_text_142:
    .ascii "declare i64 @strlen(ptr)\n"
    .byte 0
.Los_abi_text_143:
    .ascii "clock_gettime"
    .byte 0
.Los_abi_text_144:
    .ascii "declare i32 @clock_gettime(i32, ptr)\n"
    .byte 0
.Los_abi_text_145:
    .ascii "getentropy"
    .byte 0
.Los_abi_text_146:
    .ascii "declare i32 @getentropy(ptr, i64)\n"
    .byte 0
.Los_abi_text_147:
    .ascii "poll"
    .byte 0
.Los_abi_text_148:
    .ascii "declare i32 @poll(ptr, i64, i32)\n"
    .byte 0
.Los_abi_text_149:
    .ascii "__errno_location"
    .byte 0
.Los_abi_text_150:
    .ascii "declare ptr @__errno_location()\n"
    .byte 0
.Los_abi_text_151:
    .ascii "environ"
    .byte 0
.Los_abi_text_152:
    .ascii "@environ = external global ptr\n"
    .byte 0
.Los_abi_text_153:
    .ascii "posix_spawn"
    .byte 0
.Los_abi_text_154:
    .ascii "declare i32 @posix_spawn(ptr, ptr, ptr, ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_155:
    .ascii "waitpid"
    .byte 0
.Los_abi_text_156:
    .ascii "declare i32 @waitpid(i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_157:
    .ascii "connect"
    .byte 0
.Los_abi_text_158:
    .ascii "declare i32 @connect(i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_159:
    .ascii "htonl"
    .byte 0
.Los_abi_text_160:
    .ascii "declare i32 @htonl(i32)\n"
    .byte 0
.Los_abi_text_161:
    .ascii "htons"
    .byte 0
.Los_abi_text_162:
    .ascii "declare zeroext i16 @htons(i16 zeroext)\n"
    .byte 0
.Los_abi_text_163:
    .ascii "socket"
    .byte 0
.Los_abi_text_164:
    .ascii "declare i32 @socket(i32, i32, i32)\n"
    .byte 0
.Los_abi_text_165:
    .ascii "bind"
    .byte 0
.Los_abi_text_166:
    .ascii "declare i32 @bind(i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_167:
    .ascii "listen"
    .byte 0
.Los_abi_text_168:
    .ascii "declare i32 @listen(i32, i32)\n"
    .byte 0
.Los_abi_text_169:
    .ascii "accept"
    .byte 0
.Los_abi_text_170:
    .ascii "declare i32 @accept(i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_171:
    .ascii "getsockname"
    .byte 0
.Los_abi_text_172:
    .ascii "declare i32 @getsockname(i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_173:
    .ascii "ntohs"
    .byte 0
.Los_abi_text_174:
    .ascii "declare zeroext i16 @ntohs(i16 zeroext)\n"
    .byte 0
.Los_abi_text_175:
    .ascii "send"
    .byte 0
.Los_abi_text_176:
    .ascii "declare i64 @send(i32, ptr, i64, i32)\n"
    .byte 0
.Los_abi_text_177:
    .ascii "recv"
    .byte 0
.Los_abi_text_178:
    .ascii "declare i64 @recv(i32, ptr, i64, i32)\n"
    .byte 0
.Los_abi_text_179:
    .ascii "getpid"
    .byte 0
.Los_abi_text_180:
    .ascii "declare i32 @getpid()\n"
    .byte 0
.Los_abi_text_181:
    .ascii "getpagesize"
    .byte 0
.Los_abi_text_182:
    .ascii "declare i32 @getpagesize()\n"
    .byte 0
.Los_abi_text_183:
    .ascii "_exit"
    .byte 0
.Los_abi_text_184:
    .ascii "declare void @_exit(i32) noreturn\n"
    .byte 0
.Los_abi_text_185:
    .ascii "declare i32 @read(i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_186:
    .ascii "declare i32 @write(i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_187:
    .ascii "declare ptr @malloc(i32)\n"
    .byte 0
.Los_abi_text_188:
    .ascii "declare ptr @memcpy(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_189:
    .ascii "declare i32 @strlen(ptr)\n"
    .byte 0
.Los_abi_text_190:
    .ascii "declare i32 @getentropy(ptr, i32)\n"
    .byte 0
.Los_abi_text_191:
    .ascii "declare i32 @poll(ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_192:
    .ascii "declare i32 @send(i32, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_193:
    .ascii "declare i32 @recv(i32, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_194:
    .ascii "_NSGetEnviron"
    .byte 0
.Los_abi_text_195:
    .ascii "declare ptr @_NSGetEnviron()\n"
    .byte 0
.Los_abi_text_196:
    .ascii "__error"
    .byte 0
.Los_abi_text_197:
    .ascii "declare ptr @__error()\n"
    .byte 0
.Los_abi_text_198:
    .ascii "GetStdHandle"
    .byte 0
.Los_abi_text_199:
    .ascii "declare dllimport ptr @GetStdHandle(i32)\n"
    .byte 0
.Los_abi_text_200:
    .ascii "CreateFileW"
    .byte 0
.Los_abi_text_201:
    .ascii "declare dllimport ptr @CreateFileW(ptr, i32, i32, ptr, i32, i32, ptr)\n"
    .byte 0
.Los_abi_text_202:
    .ascii "GetProcessHeap"
    .byte 0
.Los_abi_text_203:
    .ascii "declare dllimport ptr @GetProcessHeap()\n"
    .byte 0
.Los_abi_text_204:
    .ascii "HeapAlloc"
    .byte 0
.Los_abi_text_205:
    .ascii "declare dllimport ptr @HeapAlloc(ptr, i32, i64)\n"
    .byte 0
.Los_abi_text_206:
    .ascii "HeapFree"
    .byte 0
.Los_abi_text_207:
    .ascii "declare dllimport i32 @HeapFree(ptr, i32, ptr)\n"
    .byte 0
.Los_abi_text_208:
    .ascii "MultiByteToWideChar"
    .byte 0
.Los_abi_text_209:
    .ascii "declare dllimport i32 @MultiByteToWideChar(i32, i32, ptr, i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_210:
    .ascii "GetLastError"
    .byte 0
.Los_abi_text_211:
    .ascii "declare dllimport i32 @GetLastError()\n"
    .byte 0
.Los_abi_text_212:
    .ascii "ReadFile"
    .byte 0
.Los_abi_text_213:
    .ascii "declare dllimport i32 @ReadFile(ptr, ptr, i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_214:
    .ascii "WriteFile"
    .byte 0
.Los_abi_text_215:
    .ascii "declare dllimport i32 @WriteFile(ptr, ptr, i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_216:
    .ascii "CloseHandle"
    .byte 0
.Los_abi_text_217:
    .ascii "declare dllimport i32 @CloseHandle(ptr)\n"
    .byte 0
.Los_abi_text_218:
    .ascii "NtFlushBuffersFile"
    .byte 0
.Los_abi_text_219:
    .ascii "declare dllimport i32 @NtFlushBuffersFile(ptr, ptr)\n"
    .byte 0
.Los_abi_text_220:
    .ascii "GetEnvironmentVariableW"
    .byte 0
.Los_abi_text_221:
    .ascii "declare dllimport i32 @GetEnvironmentVariableW(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_222:
    .ascii "SetLastError"
    .byte 0
.Los_abi_text_223:
    .ascii "declare dllimport void @SetLastError(i32)\n"
    .byte 0
.Los_abi_text_224:
    .ascii "WideCharToMultiByte"
    .byte 0
.Los_abi_text_225:
    .ascii "declare dllimport i32 @WideCharToMultiByte(i32, i32, ptr, i32, ptr, i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_226:
    .ascii "GetTickCount64"
    .byte 0
.Los_abi_text_227:
    .ascii "declare dllimport i64 @GetTickCount64()\n"
    .byte 0
.Los_abi_text_228:
    .ascii "BCryptGenRandom"
    .byte 0
.Los_abi_text_229:
    .ascii "declare dllimport i32 @BCryptGenRandom(ptr, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_230:
    .ascii "Sleep"
    .byte 0
.Los_abi_text_231:
    .ascii "declare dllimport void @Sleep(i32)\n"
    .byte 0
.Los_abi_text_232:
    .ascii "CreateProcessW"
    .byte 0
.Los_abi_text_233:
    .ascii "declare dllimport i32 @CreateProcessW(ptr, ptr, ptr, ptr, i32, i32, ptr, ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_234:
    .ascii "GetExitCodeProcess"
    .byte 0
.Los_abi_text_235:
    .ascii "declare dllimport i32 @GetExitCodeProcess(ptr, ptr)\n"
    .byte 0
.Los_abi_text_236:
    .ascii "WaitForSingleObject"
    .byte 0
.Los_abi_text_237:
    .ascii "declare dllimport i32 @WaitForSingleObject(ptr, i32)\n"
    .byte 0
.Los_abi_text_238:
    .ascii "WSACleanup"
    .byte 0
.Los_abi_text_239:
    .ascii "declare dllimport i32 @WSACleanup()\n"
    .byte 0
.Los_abi_text_240:
    .ascii "WSAStartup"
    .byte 0
.Los_abi_text_241:
    .ascii "declare dllimport i32 @WSAStartup(i16 zeroext, ptr)\n"
    .byte 0
.Los_abi_text_242:
    .ascii "closesocket"
    .byte 0
.Los_abi_text_243:
    .ascii "declare dllimport i32 @closesocket(ptr)\n"
    .byte 0
.Los_abi_text_244:
    .ascii "declare dllimport i32 @connect(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_245:
    .ascii "declare dllimport i32 @htonl(i32)\n"
    .byte 0
.Los_abi_text_246:
    .ascii "declare dllimport zeroext i16 @htons(i16 zeroext)\n"
    .byte 0
.Los_abi_text_247:
    .ascii "declare dllimport ptr @socket(i32, i32, i32)\n"
    .byte 0
.Los_abi_text_248:
    .ascii "declare dllimport i32 @bind(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_249:
    .ascii "declare dllimport i32 @listen(ptr, i32)\n"
    .byte 0
.Los_abi_text_250:
    .ascii "declare dllimport ptr @accept(ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_251:
    .ascii "declare dllimport i32 @getsockname(ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_252:
    .ascii "declare dllimport zeroext i16 @ntohs(i16 zeroext)\n"
    .byte 0
.Los_abi_text_253:
    .ascii "declare dllimport i32 @send(ptr, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_254:
    .ascii "declare dllimport i32 @recv(ptr, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_255:
    .ascii "GetCurrentProcessId"
    .byte 0
.Los_abi_text_256:
    .ascii "declare dllimport i32 @GetCurrentProcessId()\n"
    .byte 0
.Los_abi_text_257:
    .ascii "GetSystemInfo"
    .byte 0
.Los_abi_text_258:
    .ascii "declare dllimport void @GetSystemInfo(ptr)\n"
    .byte 0
.Los_abi_text_259:
    .ascii "ExitProcess"
    .byte 0
.Los_abi_text_260:
    .ascii "declare dllimport void @ExitProcess(i32) noreturn\n"
    .byte 0
.Los_abi_text_261:
    .ascii "declare dllimport x86_stdcallcc ptr @GetStdHandle(i32)\n"
    .byte 0
.Los_abi_text_262:
    .ascii "declare dllimport x86_stdcallcc ptr @CreateFileW(ptr, i32, i32, ptr, i32, i32, ptr)\n"
    .byte 0
.Los_abi_text_263:
    .ascii "declare dllimport x86_stdcallcc ptr @GetProcessHeap()\n"
    .byte 0
.Los_abi_text_264:
    .ascii "declare dllimport x86_stdcallcc ptr @HeapAlloc(ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_265:
    .ascii "declare dllimport x86_stdcallcc i32 @HeapFree(ptr, i32, ptr)\n"
    .byte 0
.Los_abi_text_266:
    .ascii "declare dllimport x86_stdcallcc i32 @MultiByteToWideChar(i32, i32, ptr, i32, ptr, i32)\n"
    .byte 0
.Los_abi_text_267:
    .ascii "declare dllimport x86_stdcallcc i32 @GetLastError()\n"
    .byte 0
.Los_abi_text_268:
    .ascii "declare dllimport x86_stdcallcc i32 @ReadFile(ptr, ptr, i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_269:
    .ascii "declare dllimport x86_stdcallcc i32 @WriteFile(ptr, ptr, i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_270:
    .ascii "declare dllimport x86_stdcallcc i32 @CloseHandle(ptr)\n"
    .byte 0
.Los_abi_text_271:
    .ascii "declare dllimport x86_stdcallcc i32 @NtFlushBuffersFile(ptr, ptr)\n"
    .byte 0
.Los_abi_text_272:
    .ascii "declare dllimport x86_stdcallcc i32 @GetEnvironmentVariableW(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_273:
    .ascii "declare dllimport x86_stdcallcc void @SetLastError(i32)\n"
    .byte 0
.Los_abi_text_274:
    .ascii "declare dllimport x86_stdcallcc i32 @WideCharToMultiByte(i32, i32, ptr, i32, ptr, i32, ptr, ptr)\n"
    .byte 0
.Los_abi_text_275:
    .ascii "declare dllimport x86_stdcallcc i64 @GetTickCount64()\n"
    .byte 0
.Los_abi_text_276:
    .ascii "declare dllimport x86_stdcallcc i32 @BCryptGenRandom(ptr, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_277:
    .ascii "declare dllimport x86_stdcallcc void @Sleep(i32)\n"
    .byte 0
.Los_abi_text_278:
    .ascii "declare dllimport x86_stdcallcc i32 @CreateProcessW(ptr, ptr, ptr, ptr, i32, i32, ptr, ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_279:
    .ascii "declare dllimport x86_stdcallcc i32 @GetExitCodeProcess(ptr, ptr)\n"
    .byte 0
.Los_abi_text_280:
    .ascii "declare dllimport x86_stdcallcc i32 @WaitForSingleObject(ptr, i32)\n"
    .byte 0
.Los_abi_text_281:
    .ascii "declare dllimport x86_stdcallcc i32 @WSACleanup()\n"
    .byte 0
.Los_abi_text_282:
    .ascii "declare dllimport x86_stdcallcc i32 @WSAStartup(i16 zeroext, ptr)\n"
    .byte 0
.Los_abi_text_283:
    .ascii "declare dllimport x86_stdcallcc i32 @closesocket(ptr)\n"
    .byte 0
.Los_abi_text_284:
    .ascii "declare dllimport x86_stdcallcc i32 @connect(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_285:
    .ascii "declare dllimport x86_stdcallcc i32 @htonl(i32)\n"
    .byte 0
.Los_abi_text_286:
    .ascii "declare dllimport x86_stdcallcc zeroext i16 @htons(i16 zeroext)\n"
    .byte 0
.Los_abi_text_287:
    .ascii "declare dllimport x86_stdcallcc ptr @socket(i32, i32, i32)\n"
    .byte 0
.Los_abi_text_288:
    .ascii "declare dllimport x86_stdcallcc i32 @bind(ptr, ptr, i32)\n"
    .byte 0
.Los_abi_text_289:
    .ascii "declare dllimport x86_stdcallcc i32 @listen(ptr, i32)\n"
    .byte 0
.Los_abi_text_290:
    .ascii "declare dllimport x86_stdcallcc ptr @accept(ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_291:
    .ascii "declare dllimport x86_stdcallcc i32 @getsockname(ptr, ptr, ptr)\n"
    .byte 0
.Los_abi_text_292:
    .ascii "declare dllimport x86_stdcallcc zeroext i16 @ntohs(i16 zeroext)\n"
    .byte 0
.Los_abi_text_293:
    .ascii "declare dllimport x86_stdcallcc i32 @send(ptr, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_294:
    .ascii "declare dllimport x86_stdcallcc i32 @recv(ptr, ptr, i32, i32)\n"
    .byte 0
.Los_abi_text_295:
    .ascii "declare dllimport x86_stdcallcc i32 @GetCurrentProcessId()\n"
    .byte 0
.Los_abi_text_296:
    .ascii "declare dllimport x86_stdcallcc void @GetSystemInfo(ptr)\n"
    .byte 0
.Los_abi_text_297:
    .ascii "declare dllimport x86_stdcallcc void @ExitProcess(i32) noreturn\n"
    .byte 0
.Los_abi_text_298:
    .ascii "__wasilibc_open_nomode"
    .byte 0
.Los_abi_text_299:
    .ascii "declare i32 @__wasilibc_open_nomode(ptr, i32)\n"
    .byte 0
.Los_abi_text_300:
    .ascii "__wasi_clock_time_get"
    .byte 0
.Los_abi_text_301:
    .ascii "declare i32 @__wasi_clock_time_get(i32, i64, ptr)\n"
    .byte 0
.Los_abi_text_302:
    .ascii "__wasi_random_get"
    .byte 0
.Los_abi_text_303:
    .ascii "declare i32 @__wasi_random_get(ptr, i32)\n"
    .byte 0

.Los_abi_pack_9:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_28 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_314 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_319 - .Los_abi_base, 0, .Los_abi_deps_92 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_320 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_321 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_324 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_10:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_62 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_333 - .Los_abi_base, 0, .Los_abi_deps_102 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_319 - .Los_abi_base, 0, .Los_abi_deps_92 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_334 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_335 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_336 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_11:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_62 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_338 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_319 - .Los_abi_base, 0, .Los_abi_deps_92 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_334 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_335 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_336 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_12:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_62 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_340 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_341 - .Los_abi_base, 0, .Los_abi_deps_103 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_334 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_335 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_336 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_13:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_50 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_340 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_343 - .Los_abi_base, 0, .Los_abi_deps_104 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_346 - .Los_abi_base, 0, .Los_abi_deps_105 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_347 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_348 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_349 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_14:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_351 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_352 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_343 - .Los_abi_base, 0, .Los_abi_deps_104 - .Los_abi_base /* os_sleep */
    .long 0, 0, 0 /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_353 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_354 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_355 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_356 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_15:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_358 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_359 - .Los_abi_base, 0, .Los_abi_deps_106 - .Los_abi_base /* os_read */
    .long .Los_abi_text_360 - .Los_abi_base, 0, .Los_abi_deps_107 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_361 - .Los_abi_base, 0, .Los_abi_deps_108 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_362 - .Los_abi_base, 0, .Los_abi_deps_109 - .Los_abi_base /* os_env */
    .long 0, 0, 0 /* os_monotonic_ms */
    .long .Los_abi_text_363 - .Los_abi_base, 0, .Los_abi_deps_110 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_364 - .Los_abi_base, 0, .Los_abi_deps_103 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_334 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_335 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_365 - .Los_abi_base, 0, .Los_abi_deps_111 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_366 - .Los_abi_base, 0, .Los_abi_deps_112 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_16:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_50 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_368 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_371 - .Los_abi_base, 0, .Los_abi_deps_113 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_334 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_335 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_372 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_17:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_28 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_314 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_376 - .Los_abi_base, 0, .Los_abi_deps_114 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long 0, 0, 0 /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_320 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_321 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_324 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_18:
    .long .Los_abi_text_305 - .Los_abi_base, 0, 0 /* os_std */
    .long .Los_abi_text_306 - .Los_abi_base, .Los_abi_text_62 - .Los_abi_base, .Los_abi_deps_81 - .Los_abi_base /* os_open */
    .long .Los_abi_text_307 - .Los_abi_base, 0, .Los_abi_deps_82 - .Los_abi_base /* os_read */
    .long .Los_abi_text_308 - .Los_abi_base, 0, .Los_abi_deps_83 - .Los_abi_base /* os_write */
    .long .Los_abi_text_309 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_close */
    .long .Los_abi_text_310 - .Los_abi_base, 0, .Los_abi_deps_85 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_311 - .Los_abi_base, 0, .Los_abi_deps_86 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_312 - .Los_abi_base, 0, .Los_abi_deps_87 - .Los_abi_base /* os_free */
    .long .Los_abi_text_313 - .Los_abi_base, 0, .Los_abi_deps_88 - .Los_abi_base /* os_env */
    .long .Los_abi_text_340 - .Los_abi_base, 0, .Los_abi_deps_89 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_315 - .Los_abi_base, 0, .Los_abi_deps_90 - .Los_abi_base /* os_random */
    .long .Los_abi_text_316 - .Los_abi_base, 0, .Los_abi_deps_91 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_319 - .Los_abi_base, 0, .Los_abi_deps_92 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_320 - .Los_abi_base, 0, .Los_abi_deps_93 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_321 - .Los_abi_base, 0, .Los_abi_deps_94 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_322 - .Los_abi_base, 0, .Los_abi_deps_95 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_323 - .Los_abi_base, 0, .Los_abi_deps_96 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_378 - .Los_abi_base, 0, .Los_abi_deps_97 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_325 - .Los_abi_base, 0, .Los_abi_deps_98 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_326 - .Los_abi_base, 0, .Los_abi_deps_84 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_327 - .Los_abi_base, 0, .Los_abi_deps_99 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_328 - .Los_abi_base, 0, .Los_abi_deps_100 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_329 - .Los_abi_base, 0, .Los_abi_deps_101 - .Los_abi_base /* os_exit */
.Los_abi_pack_19:
    .long .Los_abi_text_380 - .Los_abi_base, 0, .Los_abi_deps_115 - .Los_abi_base /* os_std */
    .long .Los_abi_text_381 - .Los_abi_base, .Los_abi_text_382 - .Los_abi_base, .Los_abi_deps_116 - .Los_abi_base /* os_open */
    .long .Los_abi_text_383 - .Los_abi_base, 0, .Los_abi_deps_117 - .Los_abi_base /* os_read */
    .long .Los_abi_text_384 - .Los_abi_base, 0, .Los_abi_deps_118 - .Los_abi_base /* os_write */
    .long .Los_abi_text_385 - .Los_abi_base, 0, .Los_abi_deps_119 - .Los_abi_base /* os_close */
    .long .Los_abi_text_386 - .Los_abi_base, 0, .Los_abi_deps_120 - .Los_abi_base /* os_sync */
    .long .Los_abi_text_387 - .Los_abi_base, 0, .Los_abi_deps_121 - .Los_abi_base /* os_alloc */
    .long .Los_abi_text_388 - .Los_abi_base, 0, .Los_abi_deps_122 - .Los_abi_base /* os_free */
    .long .Los_abi_text_389 - .Los_abi_base, 0, .Los_abi_deps_123 - .Los_abi_base /* os_env */
    .long .Los_abi_text_390 - .Los_abi_base, 0, .Los_abi_deps_124 - .Los_abi_base /* os_monotonic_ms */
    .long .Los_abi_text_391 - .Los_abi_base, 0, .Los_abi_deps_125 - .Los_abi_base /* os_random */
    .long .Los_abi_text_392 - .Los_abi_base, 0, .Los_abi_deps_126 - .Los_abi_base /* os_sleep */
    .long .Los_abi_text_393 - .Los_abi_base, 0, .Los_abi_deps_127 - .Los_abi_base /* os_run */
    .long 0, 0, 0 /* os_spawn */
    .long 0, 0, 0 /* os_wait */
    .long 0, 0, 0 /* os_process_terminate */
    .long 0, 0, 0 /* os_seek */
    .long 0, 0, 0 /* os_stat */
    .long 0, 0, 0 /* os_fstat */
    .long 0, 0, 0 /* os_mkdir */
    .long 0, 0, 0 /* os_rmdir */
    .long 0, 0, 0 /* os_unlink */
    .long 0, 0, 0 /* os_rename */
    .long 0, 0, 0 /* os_dir_open */
    .long 0, 0, 0 /* os_dir_next */
    .long 0, 0, 0 /* os_dir_close */
    .long .Los_abi_text_394 - .Los_abi_base, 0, .Los_abi_deps_128 - .Los_abi_base /* os_tcp_connect */
    .long .Los_abi_text_395 - .Los_abi_base, 0, .Los_abi_deps_129 - .Los_abi_base /* os_tcp_listen */
    .long .Los_abi_text_396 - .Los_abi_base, 0, .Los_abi_deps_130 - .Los_abi_base /* os_tcp_accept */
    .long .Los_abi_text_397 - .Los_abi_base, 0, .Los_abi_deps_131 - .Los_abi_base /* os_tcp_port */
    .long .Los_abi_text_398 - .Los_abi_base, 0, .Los_abi_deps_132 - .Los_abi_base /* os_tcp_send */
    .long .Los_abi_text_399 - .Los_abi_base, 0, .Los_abi_deps_133 - .Los_abi_base /* os_tcp_recv */
    .long .Los_abi_text_400 - .Los_abi_base, 0, .Los_abi_deps_134 - .Los_abi_base /* os_tcp_close */
    .long .Los_abi_text_401 - .Los_abi_base, 0, .Los_abi_deps_135 - .Los_abi_base /* os_pid */
    .long .Los_abi_text_402 - .Los_abi_base, 0, .Los_abi_deps_136 - .Los_abi_base /* os_page_size */
    .long .Los_abi_text_403 - .Los_abi_base, 0, .Los_abi_deps_137 - .Los_abi_base /* os_exit */
.Los_abi_deps_81:
    .long .Los_abi_text_123 - .Los_abi_base, .Los_abi_text_124 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_82:
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_126 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_83:
    .long .Los_abi_text_127 - .Los_abi_base, .Los_abi_text_128 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_84:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_85:
    .long .Los_abi_text_131 - .Los_abi_base, .Los_abi_text_132 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_86:
    .long .Los_abi_text_133 - .Los_abi_base, .Los_abi_text_134 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_87:
    .long .Los_abi_text_135 - .Los_abi_base, .Los_abi_text_136 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_88:
    .long .Los_abi_text_137 - .Los_abi_base, .Los_abi_text_138 - .Los_abi_base
    .long .Los_abi_text_139 - .Los_abi_base, .Los_abi_text_140 - .Los_abi_base
    .long .Los_abi_text_141 - .Los_abi_base, .Los_abi_text_142 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_89:
    .long .Los_abi_text_143 - .Los_abi_base, .Los_abi_text_144 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_90:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_123 - .Los_abi_base, .Los_abi_text_124 - .Los_abi_base
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_126 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_91:
    .long .Los_abi_text_147 - .Los_abi_base, .Los_abi_text_191 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_92:
    .long .Los_abi_text_317 - .Los_abi_base, .Los_abi_text_318 - .Los_abi_base
    .long .Los_abi_text_151 - .Los_abi_base, .Los_abi_text_152 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_93:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_157 - .Los_abi_base, .Los_abi_text_158 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_160 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_162 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_164 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_94:
    .long .Los_abi_text_165 - .Los_abi_base, .Los_abi_text_166 - .Los_abi_base
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_160 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_162 - .Los_abi_base
    .long .Los_abi_text_167 - .Los_abi_base, .Los_abi_text_168 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_164 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_95:
    .long .Los_abi_text_169 - .Los_abi_base, .Los_abi_text_170 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_96:
    .long .Los_abi_text_171 - .Los_abi_base, .Los_abi_text_172 - .Los_abi_base
    .long .Los_abi_text_173 - .Los_abi_base, .Los_abi_text_174 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_97:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_176 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_98:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_178 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_99:
    .long .Los_abi_text_179 - .Los_abi_base, .Los_abi_text_180 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_100:
    .long .Los_abi_text_181 - .Los_abi_base, .Los_abi_text_182 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_101:
    .long .Los_abi_text_183 - .Los_abi_base, .Los_abi_text_184 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_102:
    .long .Los_abi_text_331 - .Los_abi_base, .Los_abi_text_332 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_103:
    .long .Los_abi_text_149 - .Los_abi_base, .Los_abi_text_150 - .Los_abi_base
    .long .Los_abi_text_151 - .Los_abi_base, .Los_abi_text_152 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_104:
    .long .Los_abi_text_147 - .Los_abi_base, .Los_abi_text_148 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_105:
    .long .Los_abi_text_344 - .Los_abi_base, .Los_abi_text_345 - .Los_abi_base
    .long .Los_abi_text_151 - .Los_abi_base, .Los_abi_text_152 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_106:
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_185 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_107:
    .long .Los_abi_text_127 - .Los_abi_base, .Los_abi_text_186 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_108:
    .long .Los_abi_text_133 - .Los_abi_base, .Los_abi_text_187 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_109:
    .long .Los_abi_text_137 - .Los_abi_base, .Los_abi_text_138 - .Los_abi_base
    .long .Los_abi_text_139 - .Los_abi_base, .Los_abi_text_188 - .Los_abi_base
    .long .Los_abi_text_141 - .Los_abi_base, .Los_abi_text_189 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_110:
    .long .Los_abi_text_129 - .Los_abi_base, .Los_abi_text_130 - .Los_abi_base
    .long .Los_abi_text_123 - .Los_abi_base, .Los_abi_text_124 - .Los_abi_base
    .long .Los_abi_text_125 - .Los_abi_base, .Los_abi_text_185 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_111:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_192 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_112:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_193 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_113:
    .long .Los_abi_text_369 - .Los_abi_base, .Los_abi_text_370 - .Los_abi_base
    .long .Los_abi_text_151 - .Los_abi_base, .Los_abi_text_152 - .Los_abi_base
    .long .Los_abi_text_153 - .Los_abi_base, .Los_abi_text_154 - .Los_abi_base
    .long .Los_abi_text_155 - .Los_abi_base, .Los_abi_text_156 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_114:
    .long .Los_abi_text_374 - .Los_abi_base, .Los_abi_text_375 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_115:
    .long .Los_abi_text_198 - .Los_abi_base, .Los_abi_text_199 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_116:
    .long .Los_abi_text_200 - .Los_abi_base, .Los_abi_text_201 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_209 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_117:
    .long .Los_abi_text_210 - .Los_abi_base, .Los_abi_text_211 - .Los_abi_base
    .long .Los_abi_text_212 - .Los_abi_base, .Los_abi_text_213 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_118:
    .long .Los_abi_text_214 - .Los_abi_base, .Los_abi_text_215 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_119:
    .long .Los_abi_text_216 - .Los_abi_base, .Los_abi_text_217 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_120:
    .long .Los_abi_text_218 - .Los_abi_base, .Los_abi_text_219 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_121:
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_122:
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_123:
    .long .Los_abi_text_220 - .Los_abi_base, .Los_abi_text_221 - .Los_abi_base
    .long .Los_abi_text_210 - .Los_abi_base, .Los_abi_text_211 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_209 - .Los_abi_base
    .long .Los_abi_text_222 - .Los_abi_base, .Los_abi_text_223 - .Los_abi_base
    .long .Los_abi_text_224 - .Los_abi_base, .Los_abi_text_225 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_124:
    .long .Los_abi_text_226 - .Los_abi_base, .Los_abi_text_227 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_125:
    .long .Los_abi_text_228 - .Los_abi_base, .Los_abi_text_229 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_126:
    .long .Los_abi_text_230 - .Los_abi_base, .Los_abi_text_231 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_127:
    .long .Los_abi_text_216 - .Los_abi_base, .Los_abi_text_217 - .Los_abi_base
    .long .Los_abi_text_232 - .Los_abi_base, .Los_abi_text_233 - .Los_abi_base
    .long .Los_abi_text_234 - .Los_abi_base, .Los_abi_text_235 - .Los_abi_base
    .long .Los_abi_text_202 - .Los_abi_base, .Los_abi_text_203 - .Los_abi_base
    .long .Los_abi_text_204 - .Los_abi_base, .Los_abi_text_205 - .Los_abi_base
    .long .Los_abi_text_206 - .Los_abi_base, .Los_abi_text_207 - .Los_abi_base
    .long .Los_abi_text_208 - .Los_abi_base, .Los_abi_text_209 - .Los_abi_base
    .long .Los_abi_text_236 - .Los_abi_base, .Los_abi_text_237 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_128:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_241 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_243 - .Los_abi_base
    .long .Los_abi_text_157 - .Los_abi_base, .Los_abi_text_244 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_245 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_246 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_247 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_129:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_241 - .Los_abi_base
    .long .Los_abi_text_165 - .Los_abi_base, .Los_abi_text_248 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_243 - .Los_abi_base
    .long .Los_abi_text_159 - .Los_abi_base, .Los_abi_text_245 - .Los_abi_base
    .long .Los_abi_text_161 - .Los_abi_base, .Los_abi_text_246 - .Los_abi_base
    .long .Los_abi_text_167 - .Los_abi_base, .Los_abi_text_249 - .Los_abi_base
    .long .Los_abi_text_163 - .Los_abi_base, .Los_abi_text_247 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_130:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_240 - .Los_abi_base, .Los_abi_text_241 - .Los_abi_base
    .long .Los_abi_text_169 - .Los_abi_base, .Los_abi_text_250 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_131:
    .long .Los_abi_text_171 - .Los_abi_base, .Los_abi_text_251 - .Los_abi_base
    .long .Los_abi_text_173 - .Los_abi_base, .Los_abi_text_252 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_132:
    .long .Los_abi_text_175 - .Los_abi_base, .Los_abi_text_253 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_133:
    .long .Los_abi_text_177 - .Los_abi_base, .Los_abi_text_254 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_134:
    .long .Los_abi_text_238 - .Los_abi_base, .Los_abi_text_239 - .Los_abi_base
    .long .Los_abi_text_242 - .Los_abi_base, .Los_abi_text_243 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_135:
    .long .Los_abi_text_255 - .Los_abi_base, .Los_abi_text_256 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_136:
    .long .Los_abi_text_257 - .Los_abi_base, .Los_abi_text_258 - .Los_abi_base
    .long 0, 0
.Los_abi_deps_137:
    .long .Los_abi_text_259 - .Los_abi_base, .Los_abi_text_260 - .Los_abi_base
    .long 0, 0
.Los_abi_text_304:
    .asciz "x86_64-linux-android"
.Los_abi_text_305:
    .asciz "define internal i64 @asmx_os_std(i64 %stream) alwaysinline {\nentry:\n  %valid = icmp ule i64 %stream, 2\n  %fd = select i1 %valid, i64 %stream, i64 -1\n  ret i64 %fd\n}\n"
.Los_abi_text_306:
    .asciz "define internal i64 @asmx_os_open(i64 %path, i64 %mode) alwaysinline {\nentry:\n  %valid = icmp ule i64 %mode, 2\n  br i1 %valid, label %open, label %fail\nopen:\n  %ptr = inttoptr i64 %path to ptr\n  %slot = getelementptr inbounds [3 x i32], ptr @asmx.os.modes, i64 0, i64 %mode\n  %flags = load i32, ptr %slot, align 4\n  %fd = call i32 (ptr, i32, ...) @open(ptr %ptr, i32 %flags, i32 438)\n  %result = sext i32 %fd to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_307:
    .asciz "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %invalid = or i1 %bad_length, %bad_handle\n  br i1 %invalid, label %fail, label %transfer\ntransfer:\n  %ptr = inttoptr i64 %buffer to ptr\n  %fd = trunc i64 %handle to i32\n  %result = call i64 @read(i32 %fd, ptr %ptr, i64 %length)\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_308:
    .asciz "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %invalid = or i1 %bad_length, %bad_handle\n  br i1 %invalid, label %fail, label %transfer\ntransfer:\n  %ptr = inttoptr i64 %buffer to ptr\n  %fd = trunc i64 %handle to i32\n  %result = call i64 @write(i32 %fd, ptr %ptr, i64 %length)\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_309:
    .asciz "define internal i64 @asmx_os_close(i64 %handle) alwaysinline {\nentry:\n  %valid = icmp ule i64 %handle, 2147483647\n  br i1 %valid, label %close, label %fail\nclose:\n  %fd = trunc i64 %handle to i32\n  %status = call i32 @close(i32 %fd)\n  %result = sext i32 %status to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_310:
    .asciz "define internal i64 @asmx_os_sync(i64 %handle) alwaysinline {\nentry:\n  %valid = icmp ule i64 %handle, 2147483647\n  br i1 %valid, label %close, label %fail\nclose:\n  %fd = trunc i64 %handle to i32\n  %status = call i32 @fsync(i32 %fd)\n  %result = sext i32 %status to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_311:
    .asciz "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\nentry:\n  %empty = icmp eq i64 %length, 0\n  br i1 %empty, label %fail, label %allocate\nallocate:\n  %ptr = call ptr @malloc(i64 %length)\n  %address = ptrtoint ptr %ptr to i64\n  ret i64 %address\nfail:\n  ret i64 0\n}\n"
.Los_abi_text_312:
    .asciz "define internal i64 @asmx_os_free(i64 %address) alwaysinline {\nentry:\n  %ptr = inttoptr i64 %address to ptr\n  call void @free(ptr %ptr)\n  ret i64 0\n}\n"
.Los_abi_text_313:
    .asciz "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) alwaysinline {\nentry:\n  %invalid = icmp ugt i64 %capacity, 2147483647\n  br i1 %invalid, label %fail, label %lookup\nlookup:\n  %key = inttoptr i64 %name to ptr\n  %value = call ptr @getenv(ptr %key)\n  %missing = icmp eq ptr %value, null\n  br i1 %missing, label %fail, label %measure\nmeasure:\n  %length = call i64 @strlen(ptr %value)\n  %required = add i64 %length, 1\n  %fits = icmp ule i64 %required, %capacity\n  br i1 %fits, label %copy, label %done\ncopy:\n  %out = inttoptr i64 %buffer to ptr\n  %copied = call ptr @memcpy(ptr %out, ptr %value, i64 %required)\n  br label %done\ndone:\n  ret i64 %required\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_314:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %timespec = alloca [2 x i64], align 8\n  %status = call i32 @clock_gettime(i32 1, ptr %timespec)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %read, label %fail\nread:\n  %seconds = load i64, ptr %timespec, align 8\n  %fraction = getelementptr i64, ptr %timespec, i32 1\n  %nanos = load i64, ptr %fraction, align 8\n  %whole_ms = mul i64 %seconds, 1000\n  %fraction_ms = udiv i64 %nanos, 1000000\n  %ms = add i64 %whole_ms, %fraction_ms\n  ret i64 %ms\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_315:
    .asciz "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %is_empty = icmp eq i64 %length, 0\n  br i1 %is_empty, label %done, label %validate\nvalidate:\n  %too_large = icmp ugt i64 %length, 256\n  br i1 %too_large, label %fail, label %open\nopen:\n  %dev = alloca [13 x i8], align 1\n  store [13 x i8] c\"/dev/urandom\\00\", ptr %dev, align 1\n  %fd = call i32 (ptr, i32, ...) @open(ptr %dev, i32 0)\n  %is_open = icmp sge i32 %fd, 0\n  br i1 %is_open, label %begin, label %fail\nbegin:\n  %ptr = inttoptr i64 %buffer to ptr\n  br label %loop\nloop:\n  %offset = phi i64 [ 0, %begin ], [ %next, %advance ]\n  %address = getelementptr i8, ptr %ptr, i64 %offset\n  %remaining = sub i64 %length, %offset\n  %read = call i64 @read(i32 %fd, ptr %address, i64 %remaining)\n  %progress = icmp sgt i64 %read, 0\n  br i1 %progress, label %advance, label %release\nadvance:\n  %next = add i64 %offset, %read\n  %complete = icmp eq i64 %next, %length\n  br i1 %complete, label %release, label %loop\nrelease:\n  %result = phi i64 [ 0, %advance ], [ -1, %loop ]\n  %closed = call i32 @close(i32 %fd)\n  ret i64 %result\ndone:\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_316:
    .asciz "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\nentry:\n  %valid = icmp ule i64 %milliseconds, 2147483647\n  br i1 %valid, label %wait, label %fail\nwait:\n  %delay = trunc i64 %milliseconds to i32\n  %polled = call i32 @poll(ptr null, i32 0, i32 %delay)\n  %result = sext i32 %polled to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_317:
    .asciz "__errno"
.Los_abi_text_318:
    .asciz "declare ptr @__errno()\n"
.Los_abi_text_319:
    .asciz "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\nentry:\n  %argv = alloca [2 x ptr]\n  %child = alloca i32, align 4\n  %status = alloca i32, align 4\n  %file = inttoptr i64 %path to ptr\n  store ptr %file, ptr %argv\n  %end = getelementptr ptr, ptr %argv, i32 1\n  store ptr null, ptr %end\n  %envp = load ptr, ptr @environ\n  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n  %spawned = icmp eq i32 %spawn, 0\n  br i1 %spawned, label %reap, label %fail\nreap:\n  %pid = load i32, ptr %child, align 4\n  br label %wait\nwait:\n  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n  %returned = icmp eq i32 %waited, %pid\n  br i1 %returned, label %verify, label %interrupted\ninterrupted:\n  %error_ptr = call ptr @__errno()\n  %error = load i32, ptr %error_ptr, align 4\n  %retry = icmp eq i32 %error, 4\n  br i1 %retry, label %wait, label %fail\nverify:\n  %encoded = load i32, ptr %status, align 4\n  %signal = and i32 %encoded, 127\n  %exited = icmp eq i32 %signal, 0\n  br i1 %exited, label %done, label %fail\ndone:\n  %shifted = lshr i32 %encoded, 8\n  %code = and i32 %shifted, 255\n  %result = zext i32 %code to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_320:
    .asciz "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %below = icmp ult i64 %port, 1\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %invalid = or i1 %bad_port, %bad_addr\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i16 2, ptr %address, align 2\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @connect(i32 %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_321:
    .asciz "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %below = icmp ult i64 %port, 0\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n  %bad_endpoint = or i1 %bad_port, %bad_addr\n  %invalid = or i1 %bad_endpoint, %bad_backlog\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i16 2, ptr %address, align 2\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @bind(i32 %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %listen, label %close\nlisten:\n  %queue = trunc i64 %backlog to i32\n  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n  %listening = icmp eq i32 %listen_status, 0\n  br i1 %listening, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_322:
    .asciz "define internal i64 @asmx_os_tcp_accept(i64 %handle) alwaysinline {\nentry:\n  %invalid = icmp ugt i64 %handle, 2147483647\n  br i1 %invalid, label %failure, label %start\nstart:\n  %listener = trunc i64 %handle to i32\n  %accepted = call i32 @accept(i32 %listener, ptr null, ptr null)\n  %failed = icmp slt i32 %accepted, 0\n  br i1 %failed, label %failure, label %success\nsuccess:\n  %result = zext i32 %accepted to i64\n  ret i64 %result\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_323:
    .asciz "define internal i64 @asmx_os_tcp_port(i64 %handle) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %length = alloca i32, align 4\n  %invalid = icmp ugt i64 %handle, 2147483647\n  br i1 %invalid, label %failure, label %query\nquery:\n  store i32 16, ptr %length, align 4\n  %socket = trunc i64 %handle to i32\n  %status = call i32 @getsockname(i32 %socket, ptr %address, ptr %length)\n  %read = icmp eq i32 %status, 0\n  br i1 %read, label %done, label %failure\ndone:\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %network_port = load i16, ptr %port_slot, align 2\n  %port = call zeroext i16 @ntohs(i16 zeroext %network_port)\n  %result = zext i16 %port to i64\n  ret i64 %result\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_324:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 16384)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_325:
    .asciz "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @recv(i32 %native, ptr %ptr, i64 %length, i32 0)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_326:
    .asciz "define internal i64 @asmx_os_tcp_close(i64 %handle) alwaysinline {\nentry:\n  %invalid = icmp ugt i64 %handle, 2147483647\n  br i1 %invalid, label %fail, label %close\nclose:\n  %socket = trunc i64 %handle to i32\n  %status = call i32 @close(i32 %socket)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %done, label %fail\ndone:\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_327:
    .asciz "define internal i64 @asmx_os_pid() alwaysinline {\nentry:\n  %native = call i32 @getpid()\n  %value = zext i32 %native to i64\n  ret i64 %value\n}\n"
.Los_abi_text_328:
    .asciz "define internal i64 @asmx_os_page_size() alwaysinline {\nentry:\n  %native = call i32 @getpagesize()\n  %value = zext i32 %native to i64\n  ret i64 %value\n}\n"
.Los_abi_text_329:
    .asciz "define internal void @asmx_os_exit(i64 %status) alwaysinline noreturn {\nentry:\n  %low = trunc i64 %status to i32\n  %code = and i32 %low, 255\n  call void @_exit(i32 %code)\n  unreachable\n}\n"
.Los_abi_text_330:
    .asciz "x86_64-unknown-netbsd"
.Los_abi_text_331:
    .asciz "__clock_gettime50"
.Los_abi_text_332:
    .asciz "declare i32 @__clock_gettime50(i32, ptr)\n"
.Los_abi_text_333:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %timespec = alloca [2 x i64], align 8\n  %status = call i32 @__clock_gettime50(i32 3, ptr %timespec)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %read, label %fail\nread:\n  %seconds = load i64, ptr %timespec, align 8\n  %fraction = getelementptr i64, ptr %timespec, i32 1\n  %nanos = load i64, ptr %fraction, align 8\n  %whole_ms = mul i64 %seconds, 1000\n  %fraction_ms = udiv i64 %nanos, 1000000\n  %ms = add i64 %whole_ms, %fraction_ms\n  ret i64 %ms\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_334:
    .asciz "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %below = icmp ult i64 %port, 1\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %invalid = or i1 %bad_port, %bad_addr\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i8 16, ptr %address, align 1\n  %family = getelementptr i8, ptr %address, i32 1\n  store i8 2, ptr %family, align 1\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @connect(i32 %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_335:
    .asciz "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %below = icmp ult i64 %port, 0\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n  %bad_endpoint = or i1 %bad_port, %bad_addr\n  %invalid = or i1 %bad_endpoint, %bad_backlog\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i8 16, ptr %address, align 1\n  %family = getelementptr i8, ptr %address, i32 1\n  store i8 2, ptr %family, align 1\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @bind(i32 %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %listen, label %close\nlisten:\n  %queue = trunc i64 %backlog to i32\n  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n  %listening = icmp eq i32 %listen_status, 0\n  br i1 %listening, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_336:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 1024)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_337:
    .asciz "x86_64-unknown-openbsd"
.Los_abi_text_338:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %timespec = alloca [2 x i64], align 8\n  %status = call i32 @clock_gettime(i32 3, ptr %timespec)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %read, label %fail\nread:\n  %seconds = load i64, ptr %timespec, align 8\n  %fraction = getelementptr i64, ptr %timespec, i32 1\n  %nanos = load i64, ptr %fraction, align 8\n  %whole_ms = mul i64 %seconds, 1000\n  %fraction_ms = udiv i64 %nanos, 1000000\n  %ms = add i64 %whole_ms, %fraction_ms\n  ret i64 %ms\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_339:
    .asciz "x86_64-unknown-dragonfly"
.Los_abi_text_340:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %timespec = alloca [2 x i64], align 8\n  %status = call i32 @clock_gettime(i32 4, ptr %timespec)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %read, label %fail\nread:\n  %seconds = load i64, ptr %timespec, align 8\n  %fraction = getelementptr i64, ptr %timespec, i32 1\n  %nanos = load i64, ptr %fraction, align 8\n  %whole_ms = mul i64 %seconds, 1000\n  %fraction_ms = udiv i64 %nanos, 1000000\n  %ms = add i64 %whole_ms, %fraction_ms\n  ret i64 %ms\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_341:
    .asciz "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\nentry:\n  %argv = alloca [2 x ptr]\n  %child = alloca i32, align 4\n  %status = alloca i32, align 4\n  %file = inttoptr i64 %path to ptr\n  store ptr %file, ptr %argv\n  %end = getelementptr ptr, ptr %argv, i32 1\n  store ptr null, ptr %end\n  %envp = load ptr, ptr @environ\n  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n  %spawned = icmp eq i32 %spawn, 0\n  br i1 %spawned, label %reap, label %fail\nreap:\n  %pid = load i32, ptr %child, align 4\n  br label %wait\nwait:\n  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n  %returned = icmp eq i32 %waited, %pid\n  br i1 %returned, label %verify, label %interrupted\ninterrupted:\n  %error_ptr = call ptr @__errno_location()\n  %error = load i32, ptr %error_ptr, align 4\n  %retry = icmp eq i32 %error, 4\n  br i1 %retry, label %wait, label %fail\nverify:\n  %encoded = load i32, ptr %status, align 4\n  %signal = and i32 %encoded, 127\n  %exited = icmp eq i32 %signal, 0\n  br i1 %exited, label %done, label %fail\ndone:\n  %shifted = lshr i32 %encoded, 8\n  %code = and i32 %shifted, 255\n  %result = zext i32 %code to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_342:
    .asciz "x86_64-pc-solaris"
.Los_abi_text_343:
    .asciz "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\nentry:\n  %valid = icmp ule i64 %milliseconds, 2147483647\n  br i1 %valid, label %wait, label %fail\nwait:\n  %delay = trunc i64 %milliseconds to i32\n  %polled = call i32 @poll(ptr null, i64 0, i32 %delay)\n  %result = sext i32 %polled to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_344:
    .asciz "___errno"
.Los_abi_text_345:
    .asciz "declare ptr @___errno()\n"
.Los_abi_text_346:
    .asciz "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\nentry:\n  %argv = alloca [2 x ptr]\n  %child = alloca i32, align 4\n  %status = alloca i32, align 4\n  %file = inttoptr i64 %path to ptr\n  store ptr %file, ptr %argv\n  %end = getelementptr ptr, ptr %argv, i32 1\n  store ptr null, ptr %end\n  %envp = load ptr, ptr @environ\n  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n  %spawned = icmp eq i32 %spawn, 0\n  br i1 %spawned, label %reap, label %fail\nreap:\n  %pid = load i32, ptr %child, align 4\n  br label %wait\nwait:\n  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n  %returned = icmp eq i32 %waited, %pid\n  br i1 %returned, label %verify, label %interrupted\ninterrupted:\n  %error_ptr = call ptr @___errno()\n  %error = load i32, ptr %error_ptr, align 4\n  %retry = icmp eq i32 %error, 4\n  br i1 %retry, label %wait, label %fail\nverify:\n  %encoded = load i32, ptr %status, align 4\n  %signal = and i32 %encoded, 127\n  %exited = icmp eq i32 %signal, 0\n  br i1 %exited, label %done, label %fail\ndone:\n  %shifted = lshr i32 %encoded, 8\n  %code = and i32 %shifted, 255\n  %result = zext i32 %code to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_347:
    .asciz "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %below = icmp ult i64 %port, 1\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %invalid = or i1 %bad_port, %bad_addr\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 2, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i16 2, ptr %address, align 2\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @connect(i32 %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_348:
    .asciz "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %below = icmp ult i64 %port, 0\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n  %bad_endpoint = or i1 %bad_port, %bad_addr\n  %invalid = or i1 %bad_endpoint, %bad_backlog\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 2, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i16 2, ptr %address, align 2\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @bind(i32 %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %listen, label %close\nlisten:\n  %queue = trunc i64 %backlog to i32\n  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n  %listening = icmp eq i32 %listen_status, 0\n  br i1 %listening, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_349:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 512)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_350:
    .asciz "x86_64-unknown-haiku"
.Los_abi_text_351:
    .asciz "@asmx.os.modes = private unnamed_addr constant [3 x i32] [i32 0, i32 1537, i32 2561]\n"
.Los_abi_text_352:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %timespec = alloca [2 x i64], align 8\n  %status = call i32 @clock_gettime(i32 0, ptr %timespec)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %read, label %fail\nread:\n  %seconds = load i64, ptr %timespec, align 8\n  %fraction = getelementptr i64, ptr %timespec, i32 1\n  %nanos = load i64, ptr %fraction, align 8\n  %whole_ms = mul i64 %seconds, 1000\n  %fraction_ms = udiv i64 %nanos, 1000000\n  %ms = add i64 %whole_ms, %fraction_ms\n  ret i64 %ms\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_353:
    .asciz "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\nentry:\n  %address = alloca [32 x i8], align 8\n  %below = icmp ult i64 %port, 1\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %invalid = or i1 %bad_port, %bad_addr\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i8 32, ptr %address, align 1\n  %family = getelementptr i8, ptr %address, i32 1\n  store i8 2, ptr %family, align 1\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [24 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @connect(i32 %socket, ptr %address, i32 32)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_354:
    .asciz "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\nentry:\n  %address = alloca [32 x i8], align 8\n  %below = icmp ult i64 %port, 0\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n  %bad_endpoint = or i1 %bad_port, %bad_addr\n  %invalid = or i1 %bad_endpoint, %bad_backlog\n  br i1 %invalid, label %failure, label %open\nopen:\n  %socket = call i32 @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp slt i32 %socket, 0\n  br i1 %socket_failed, label %failure, label %prepare\nprepare:\n  store i8 32, ptr %address, align 1\n  %family = getelementptr i8, ptr %address, i32 1\n  store i8 2, ptr %family, align 1\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [24 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @bind(i32 %socket, ptr %address, i32 32)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %listen, label %close\nlisten:\n  %queue = trunc i64 %backlog to i32\n  %listen_status = call i32 @listen(i32 %socket, i32 %queue)\n  %listening = icmp eq i32 %listen_status, 0\n  br i1 %listening, label %success, label %close\nsuccess:\n  %result = zext i32 %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @close(i32 %socket)\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_355:
    .asciz "define internal i64 @asmx_os_tcp_port(i64 %handle) alwaysinline {\nentry:\n  %address = alloca [32 x i8], align 8\n  %length = alloca i32, align 4\n  %invalid = icmp ugt i64 %handle, 2147483647\n  br i1 %invalid, label %failure, label %query\nquery:\n  store i32 32, ptr %length, align 4\n  %socket = trunc i64 %handle to i32\n  %status = call i32 @getsockname(i32 %socket, ptr %address, ptr %length)\n  %read = icmp eq i32 %status, 0\n  br i1 %read, label %done, label %failure\ndone:\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %network_port = load i16, ptr %port_slot, align 2\n  %port = call zeroext i16 @ntohs(i16 zeroext %network_port)\n  %result = zext i16 %port to i64\n  ret i64 %result\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_356:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 2048)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_357:
    .asciz "i386-unknown-hurd"
.Los_abi_text_358:
    .asciz "@asmx.os.modes = private unnamed_addr constant [3 x i32] [i32 1, i32 65554, i32 274]\n"
.Los_abi_text_359:
    .asciz "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %invalid = or i1 %bad_length, %bad_handle\n  br i1 %invalid, label %fail, label %transfer\ntransfer:\n  %ptr = inttoptr i64 %buffer to ptr\n  %fd = trunc i64 %handle to i32\n  %count = trunc i64 %length to i32\n  %result = call i32 @read(i32 %fd, ptr %ptr, i32 %count)\n  %extended = sext i32 %result to i64\n  ret i64 %extended\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_360:
    .asciz "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %invalid = or i1 %bad_length, %bad_handle\n  br i1 %invalid, label %fail, label %transfer\ntransfer:\n  %ptr = inttoptr i64 %buffer to ptr\n  %fd = trunc i64 %handle to i32\n  %count = trunc i64 %length to i32\n  %result = call i32 @write(i32 %fd, ptr %ptr, i32 %count)\n  %extended = sext i32 %result to i64\n  ret i64 %extended\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_361:
    .asciz "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\nentry:\n  %empty = icmp eq i64 %length, 0\n  %out_of_range = icmp ugt i64 %length, 4294967295\n  %invalid = or i1 %empty, %out_of_range\n  br i1 %invalid, label %fail, label %allocate\nallocate:\n  %size = trunc i64 %length to i32\n  %ptr = call ptr @malloc(i32 %size)\n  %address = ptrtoint ptr %ptr to i64\n  ret i64 %address\nfail:\n  ret i64 0\n}\n"
.Los_abi_text_362:
    .asciz "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) alwaysinline {\nentry:\n  %invalid = icmp ugt i64 %capacity, 2147483647\n  br i1 %invalid, label %fail, label %lookup\nlookup:\n  %key = inttoptr i64 %name to ptr\n  %value = call ptr @getenv(ptr %key)\n  %missing = icmp eq ptr %value, null\n  br i1 %missing, label %fail, label %measure\nmeasure:\n  %length = call i32 @strlen(ptr %value)\n  %required = add i32 %length, 1\n  %wide = zext i32 %required to i64\n  %fits = icmp ule i64 %wide, %capacity\n  br i1 %fits, label %copy, label %done\ncopy:\n  %out = inttoptr i64 %buffer to ptr\n  %copied = call ptr @memcpy(ptr %out, ptr %value, i32 %required)\n  br label %done\ndone:\n  ret i64 %wide\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_363:
    .asciz "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %is_empty = icmp eq i64 %length, 0\n  br i1 %is_empty, label %done, label %validate\nvalidate:\n  %too_large = icmp ugt i64 %length, 256\n  br i1 %too_large, label %fail, label %open\nopen:\n  %dev = alloca [13 x i8], align 1\n  store [13 x i8] c\"/dev/urandom\\00\", ptr %dev, align 1\n  %fd = call i32 (ptr, i32, ...) @open(ptr %dev, i32 1)\n  %is_open = icmp sge i32 %fd, 0\n  br i1 %is_open, label %begin, label %fail\nbegin:\n  %ptr = inttoptr i64 %buffer to ptr\n  br label %loop\nloop:\n  %offset = phi i64 [ 0, %begin ], [ %next, %advance ]\n  %address = getelementptr i8, ptr %ptr, i64 %offset\n  %remaining = sub i64 %length, %offset\n  %remaining32 = trunc i64 %remaining to i32\n  %read = call i32 @read(i32 %fd, ptr %address, i32 %remaining32)\n  %progress = icmp sgt i32 %read, 0\n  br i1 %progress, label %advance, label %release\nadvance:\n  %received = zext i32 %read to i64\n  %next = add i64 %offset, %received\n  %complete = icmp eq i64 %next, %length\n  br i1 %complete, label %release, label %loop\nrelease:\n  %result = phi i64 [ 0, %advance ], [ -1, %loop ]\n  %closed = call i32 @close(i32 %fd)\n  ret i64 %result\ndone:\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_364:
    .asciz "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\nentry:\n  %argv = alloca [2 x ptr]\n  %child = alloca i32, align 4\n  %status = alloca i32, align 4\n  %file = inttoptr i64 %path to ptr\n  store ptr %file, ptr %argv\n  %end = getelementptr ptr, ptr %argv, i32 1\n  store ptr null, ptr %end\n  %envp = load ptr, ptr @environ\n  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n  %spawned = icmp eq i32 %spawn, 0\n  br i1 %spawned, label %reap, label %fail\nreap:\n  %pid = load i32, ptr %child, align 4\n  br label %wait\nwait:\n  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n  %returned = icmp eq i32 %waited, %pid\n  br i1 %returned, label %verify, label %interrupted\ninterrupted:\n  %error_ptr = call ptr @__errno_location()\n  %error = load i32, ptr %error_ptr, align 4\n  %retry = icmp eq i32 %error, 1073741828\n  br i1 %retry, label %wait, label %fail\nverify:\n  %encoded = load i32, ptr %status, align 4\n  %signal = and i32 %encoded, 127\n  %exited = icmp eq i32 %signal, 0\n  br i1 %exited, label %done, label %fail\ndone:\n  %shifted = lshr i32 %encoded, 8\n  %code = and i32 %shifted, 255\n  %result = zext i32 %code to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_365:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %count = trunc i64 %length to i32\n  %transferred = call i32 @send(i32 %native, ptr %ptr, i32 %count, i32 1024)\n  %wide = sext i32 %transferred to i64\n  ret i64 %wide\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_366:
    .asciz "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %count = trunc i64 %length to i32\n  %transferred = call i32 @recv(i32 %native, ptr %ptr, i32 %count, i32 0)\n  %wide = sext i32 %transferred to i64\n  ret i64 %wide\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_367:
    .asciz "powerpc64-ibm-aix"
.Los_abi_text_368:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %timespec = alloca [2 x i64], align 8\n  %status = call i32 @clock_gettime(i32 10, ptr %timespec)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %read, label %fail\nread:\n  %seconds = load i64, ptr %timespec, align 8\n  %fraction = getelementptr i64, ptr %timespec, i32 1\n  %nanos = load i64, ptr %fraction, align 8\n  %whole_ms = mul i64 %seconds, 1000\n  %fraction_ms = udiv i64 %nanos, 1000000\n  %ms = add i64 %whole_ms, %fraction_ms\n  ret i64 %ms\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_369:
    .asciz "_Errno"
.Los_abi_text_370:
    .asciz "declare ptr @_Errno()\n"
.Los_abi_text_371:
    .asciz "define internal i64 @asmx_os_run(i64 %path) alwaysinline {\nentry:\n  %argv = alloca [2 x ptr]\n  %child = alloca i32, align 4\n  %status = alloca i32, align 4\n  %file = inttoptr i64 %path to ptr\n  store ptr %file, ptr %argv\n  %end = getelementptr ptr, ptr %argv, i32 1\n  store ptr null, ptr %end\n  %envp = load ptr, ptr @environ\n  %spawn = call i32 @posix_spawn(ptr %child, ptr %file, ptr null, ptr null, ptr %argv, ptr %envp)\n  %spawned = icmp eq i32 %spawn, 0\n  br i1 %spawned, label %reap, label %fail\nreap:\n  %pid = load i32, ptr %child, align 4\n  br label %wait\nwait:\n  %waited = call i32 @waitpid(i32 %pid, ptr %status, i32 0)\n  %returned = icmp eq i32 %waited, %pid\n  br i1 %returned, label %verify, label %interrupted\ninterrupted:\n  %error_ptr = call ptr @_Errno()\n  %error = load i32, ptr %error_ptr, align 4\n  %retry = icmp eq i32 %error, 4\n  br i1 %retry, label %wait, label %fail\nverify:\n  %encoded = load i32, ptr %status, align 4\n  %signal = and i32 %encoded, 127\n  %exited = icmp eq i32 %signal, 0\n  br i1 %exited, label %done, label %fail\ndone:\n  %shifted = lshr i32 %encoded, 8\n  %code = and i32 %shifted, 255\n  %result = zext i32 %code to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_372:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 256)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_373:
    .asciz "x86_64-unknown-fuchsia"
.Los_abi_text_374:
    .asciz "zx_cprng_draw"
.Los_abi_text_375:
    .asciz "declare void @zx_cprng_draw(ptr, i64)\n"
.Los_abi_text_376:
    .asciz "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %empty = icmp eq i64 %length, 0\n  br i1 %empty, label %done, label %validate\nvalidate:\n  %fits = icmp ule i64 %length, 256\n  br i1 %fits, label %random, label %fail\nrandom:\n  %ptr = inttoptr i64 %buffer to ptr\n  call void @zx_cprng_draw(ptr %ptr, i64 %length)\n  br label %done\ndone:\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_377:
    .asciz "x86_64-pc-cygwin"
.Los_abi_text_378:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp ugt i64 %handle, 2147483647\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = trunc i64 %handle to i32\n  %ptr = inttoptr i64 %buffer to ptr\n  %transferred = call i64 @send(i32 %native, ptr %ptr, i64 %length, i32 32)\n  ret i64 %transferred\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_379:
    .asciz "x86_64-w64-windows-gnu"
.Los_abi_text_380:
    .asciz "define internal i64 @asmx_os_std(i64 %stream) alwaysinline {\nentry:\n  %valid = icmp ule i64 %stream, 2\n  br i1 %valid, label %fetch, label %fail\nfetch:\n  %index = trunc i64 %stream to i32\n  %selector = sub i32 -10, %index\n  %native = call ptr @GetStdHandle(i32 %selector)\n  %missing = icmp eq ptr %native, null\n  %invalid = icmp eq ptr %native, inttoptr (i64 -1 to ptr)\n  %failed = or i1 %missing, %invalid\n  %handle = ptrtoint ptr %native to i64\n  %result = select i1 %failed, i64 -1, i64 %handle\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_381:
    .asciz "define internal i64 @asmx_os_open(i64 %path, i64 %mode) noinline {\nentry:\n  %valid = icmp ule i64 %mode, 2\n  br i1 %valid, label %measure, label %fail\nmeasure:\n  %utf8 = inttoptr i64 %path to ptr\n  %count = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)\n  %above_limit = icmp ugt i32 %count, 32768\n  %empty = icmp eq i32 %count, 0\n  %invalid = or i1 %above_limit, %empty\n  br i1 %invalid, label %fail, label %allocate\nallocate:\n  %heap = call ptr @GetProcessHeap()\n  %missing_heap = icmp eq ptr %heap, null\n  br i1 %missing_heap, label %fail, label %reserve\nreserve:\n  %bytes = shl nuw i32 %count, 1\n  %size = zext i32 %bytes to i64\n  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %size)\n  %missing_buffer = icmp eq ptr %wide, null\n  br i1 %missing_buffer, label %fail, label %convert\nconvert:\n  %copied = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %count)\n  %converted = icmp eq i32 %copied, %count\n  br i1 %converted, label %open, label %release\nopen:\n  %access_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.access, i64 0, i64 %mode\n  %access = load i32, ptr %access_slot, align 4\n  %disposition_slot = getelementptr inbounds [3 x i32], ptr @asmx.os.disposition, i64 0, i64 %mode\n  %disposition = load i32, ptr %disposition_slot, align 4\n  %native = call ptr @CreateFileW(ptr %wide, i32 %access, i32 7, ptr null, i32 %disposition, i32 128, ptr null)\n  %invalid_handle = icmp eq ptr %native, inttoptr (i64 -1 to ptr)\n  %handle = ptrtoint ptr %native to i64\n  %opened = select i1 %invalid_handle, i64 -1, i64 %handle\n  br label %release\nrelease:\n  %result = phi i64 [ -1, %convert ], [ %opened, %open ]\n  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_382:
    .asciz "@asmx.os.access = private unnamed_addr constant [3 x i32] [i32 -2147483648, i32 1073741824, i32 4]\n@asmx.os.disposition = private unnamed_addr constant [3 x i32] [i32 3, i32 2, i32 4]\n"
.Los_abi_text_383:
    .asciz "define internal i64 @asmx_os_read(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %transferred = alloca i32, align 4\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %bad_handle = icmp eq i64 %handle, -1\n  %invalid = or i1 %bad_length, %bad_handle\n  br i1 %invalid, label %fail, label %transfer\ntransfer:\n  %ptr = inttoptr i64 %buffer to ptr\n  %native_handle = inttoptr i64 %handle to ptr\n  %count = trunc i64 %length to i32\n  store i32 0, ptr %transferred, align 4\n  %ok = call i32 @ReadFile(ptr %native_handle, ptr %ptr, i32 %count, ptr %transferred, ptr null)\n  %success = icmp ne i32 %ok, 0\n  br i1 %success, label %done, label %read_error\nread_error:\n  %error = call i32 @GetLastError()\n  switch i32 %error, label %fail [\n    i32 38, label %eof\n    i32 109, label %eof\n    i32 234, label %done\n  ]\neof:\n  ret i64 0\ndone:\n  %bytes = load i32, ptr %transferred, align 4\n  %result = zext i32 %bytes to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_384:
    .asciz "define internal i64 @asmx_os_write(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %transferred = alloca i32, align 4\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %bad_handle = icmp eq i64 %handle, -1\n  %invalid = or i1 %bad_length, %bad_handle\n  br i1 %invalid, label %fail, label %transfer\ntransfer:\n  %ptr = inttoptr i64 %buffer to ptr\n  %native_handle = inttoptr i64 %handle to ptr\n  %count = trunc i64 %length to i32\n  store i32 0, ptr %transferred, align 4\n  %ok = call i32 @WriteFile(ptr %native_handle, ptr %ptr, i32 %count, ptr %transferred, ptr null)\n  %success = icmp ne i32 %ok, 0\n  br i1 %success, label %done, label %fail\ndone:\n  %bytes = load i32, ptr %transferred, align 4\n  %result = zext i32 %bytes to i64\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_385:
    .asciz "define internal i64 @asmx_os_close(i64 %handle) alwaysinline {\nentry:\n  %missing = icmp eq i64 %handle, -1\n  br i1 %missing, label %fail, label %close\nclose:\n  %native = inttoptr i64 %handle to ptr\n  %status = call i32 @CloseHandle(ptr %native)\n  %success = icmp ne i32 %status, 0\n  %result = select i1 %success, i64 0, i64 -1\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_386:
    .asciz "define internal i64 @asmx_os_sync(i64 %handle) alwaysinline {\nentry:\n  %io_status = alloca [2 x ptr], align 8\n  %missing = icmp eq i64 %handle, -1\n  br i1 %missing, label %fail, label %flush\nflush:\n  %native = inttoptr i64 %handle to ptr\n  %status = call i32 @NtFlushBuffersFile(ptr %native, ptr %io_status)\n  %success = icmp sge i32 %status, 0\n  %result = select i1 %success, i64 0, i64 -1\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_387:
    .asciz "define internal i64 @asmx_os_alloc(i64 %length) alwaysinline {\nentry:\n  %empty = icmp eq i64 %length, 0\n  br i1 %empty, label %fail, label %allocate\nallocate:\n  %heap = call ptr @GetProcessHeap()\n  %missing = icmp eq ptr %heap, null\n  br i1 %missing, label %fail, label %reserve\nreserve:\n  %ptr = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %length)\n  %address = ptrtoint ptr %ptr to i64\n  ret i64 %address\nfail:\n  ret i64 0\n}\n"
.Los_abi_text_388:
    .asciz "define internal i64 @asmx_os_free(i64 %address) alwaysinline {\nentry:\n  %empty = icmp eq i64 %address, 0\n  br i1 %empty, label %noop, label %release\nrelease:\n  %heap = call ptr @GetProcessHeap()\n  %missing = icmp eq ptr %heap, null\n  br i1 %missing, label %fail, label %free\nfree:\n  %ptr = inttoptr i64 %address to ptr\n  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %ptr)\n  %success = icmp ne i32 %freed, 0\n  %result = select i1 %success, i64 0, i64 -1\n  ret i64 %result\nnoop:\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_389:
    .asciz "define internal i64 @asmx_os_env(i64 %name, i64 %buffer, i64 %capacity) noinline {\nentry:\n  %key = alloca [256 x i16], align 2\n  %valid = icmp ule i64 %capacity, 2147483647\n  br i1 %valid, label %convert_name, label %fail\nconvert_name:\n  %name_ptr = inttoptr i64 %name to ptr\n  %name_count = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %name_ptr, i32 -1, ptr %key, i32 256)\n  %valid_key = icmp ugt i32 %name_count, 1\n  br i1 %valid_key, label %lookup, label %fail\nlookup:\n  call void @SetLastError(i32 0)\n  %size = call i32 @GetEnvironmentVariableW(ptr %key, ptr null, i32 0)\n  %size_is_zero = icmp eq i32 %size, 0\n  br i1 %size_is_zero, label %maybe_empty, label %allocate\nmaybe_empty:\n  %error = call i32 @GetLastError()\n  %is_empty = icmp eq i32 %error, 0\n  br i1 %is_empty, label %empty, label %fail\nempty:\n  %room = icmp ne i64 %capacity, 0\n  br i1 %room, label %write_empty, label %report_empty\nwrite_empty:\n  %output_empty = inttoptr i64 %buffer to ptr\n  store i8 0, ptr %output_empty\n  br label %report_empty\nreport_empty:\n  ret i64 1\nallocate:\n  %heap = call ptr @GetProcessHeap()\n  %heap_ok = icmp ne ptr %heap, null\n  %bounded = icmp ule i32 %size, 32768\n  %can_allocate = and i1 %bounded, %heap_ok\n  br i1 %can_allocate, label %reserve, label %fail\nreserve:\n  %bytes = shl nuw i32 %size, 1\n  %wide_bytes = zext i32 %bytes to i64\n  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %wide_bytes)\n  %allocated = icmp ne ptr %wide, null\n  br i1 %allocated, label %fetch, label %fail\nfetch:\n  call void @SetLastError(i32 0)\n  %copied = call i32 @GetEnvironmentVariableW(ptr %key, ptr %wide, i32 %size)\n  %fits = icmp ult i32 %copied, %size\n  %returned = icmp ne i32 %copied, 0\n  br i1 %returned, label %check_capacity, label %check_empty\ncheck_capacity:\n  br i1 %fits, label %measure, label %release\ncheck_empty:\n  %changed_error = call i32 @GetLastError()\n  %still_exists = icmp eq i32 %changed_error, 0\n  br i1 %still_exists, label %prepare_empty, label %release\nprepare_empty:\n  store i16 0, ptr %wide, align 2\n  br label %measure\nmeasure:\n  %needed = call i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr null, i32 0, ptr null, ptr null)\n  %has_size = icmp ne i32 %needed, 0\n  br i1 %has_size, label %size_ok, label %release\nsize_ok:\n  %required = zext i32 %needed to i64\n  %room_for_value = icmp ule i64 %required, %capacity\n  br i1 %room_for_value, label %convert, label %release\nconvert:\n  %output = inttoptr i64 %buffer to ptr\n  %count = call i32 @WideCharToMultiByte(i32 65001, i32 128, ptr %wide, i32 -1, ptr %output, i32 %needed, ptr null, ptr null)\n  %success = icmp eq i32 %count, %needed\n  %converted = select i1 %success, i64 %required, i64 -1\n  br label %release\nrelease:\n  %result = phi i64 [ -1, %check_capacity ], [ -1, %check_empty ], [ -1, %measure ],\n                    [ %required, %size_ok ], [ %converted, %convert ]\n  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n  ret i64 %result\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_390:
    .asciz "define internal i64 @asmx_os_monotonic_ms() alwaysinline {\nentry:\n  %ms = call i64 @GetTickCount64()\n  ret i64 %ms\n}\n"
.Los_abi_text_391:
    .asciz "define internal i64 @asmx_os_random(i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %empty = icmp eq i64 %length, 0\n  br i1 %empty, label %done, label %validate\nvalidate:\n  %fits = icmp ule i64 %length, 256\n  br i1 %fits, label %random, label %fail\nrandom:\n  %ptr = inttoptr i64 %buffer to ptr\n  %count = trunc i64 %length to i32\n  %status = call i32 @BCryptGenRandom(ptr null, ptr %ptr, i32 %count, i32 2)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %done, label %fail\ndone:\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_392:
    .asciz "define internal i64 @asmx_os_sleep(i64 %milliseconds) alwaysinline {\nentry:\n  %valid = icmp ule i64 %milliseconds, 2147483647\n  br i1 %valid, label %wait, label %fail\nwait:\n  %delay = trunc i64 %milliseconds to i32\n  call void @Sleep(i32 %delay)\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_393:
    .asciz "define internal i64 @asmx_os_run(i64 %path) noinline {\nentry:\n  %startup = alloca [104 x i8], align 8\n  %process = alloca [24 x i8], align 8\n  %status = alloca i32, align 4\n  %utf8 = inttoptr i64 %path to ptr\n  %size = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr null, i32 0)\n  %too_large = icmp ugt i32 %size, 32768\n  %empty = icmp ule i32 %size, 1\n  %invalid = or i1 %too_large, %empty\n  br i1 %invalid, label %fail, label %allocate\nallocate:\n  %heap = call ptr @GetProcessHeap()\n  %missing_heap = icmp eq ptr %heap, null\n  br i1 %missing_heap, label %fail, label %reserve\nreserve:\n  %bytes = shl nuw i32 %size, 1\n  %wide_bytes = zext i32 %bytes to i64\n  %wide = call ptr @HeapAlloc(ptr %heap, i32 0, i64 %wide_bytes)\n  %allocated = icmp ne ptr %wide, null\n  br i1 %allocated, label %convert, label %fail\nconvert:\n  %copied = call i32 @MultiByteToWideChar(i32 65001, i32 8, ptr %utf8, i32 -1, ptr %wide, i32 %size)\n  %converted = icmp eq i32 %copied, %size\n  br i1 %converted, label %launch, label %release\nlaunch:\n  store [104 x i8] zeroinitializer, ptr %startup, align 8\n  store i32 104, ptr %startup, align 8\n  %started = call i32 @CreateProcessW(ptr %wide, ptr null, ptr null, ptr null,\n                                     i32 0, i32 0, ptr null, ptr null, ptr %startup, ptr %process)\n  %spawned = icmp ne i32 %started, 0\n  br label %release\nrelease:\n  %launched = phi i1 [ false, %convert ], [ %spawned, %launch ]\n  %freed = call i32 @HeapFree(ptr %heap, i32 0, ptr %wide)\n  br i1 %launched, label %wait, label %fail\nwait:\n  %handle = load ptr, ptr %process\n  %thread_slot = getelementptr ptr, ptr %process, i32 1\n  %thread = load ptr, ptr %thread_slot\n  %thread_closed = call i32 @CloseHandle(ptr %thread)\n  %waited = call i32 @WaitForSingleObject(ptr %handle, i32 -1)\n  %signalled = icmp eq i32 %waited, 0\n  br i1 %signalled, label %verify, label %close\nverify:\n  %exit_status = call i32 @GetExitCodeProcess(ptr %handle, ptr %status)\n  %ok = icmp ne i32 %exit_status, 0\n  br i1 %ok, label %done, label %close\ndone:\n  %code = load i32, ptr %status, align 4\n  %low = and i32 %code, 255\n  %result = zext i32 %low to i64\n  br label %close\nclose:\n  %returned = phi i64 [ -1, %wait ], [ -1, %verify ], [ %result, %done ]\n  %closed = call i32 @CloseHandle(ptr %handle)\n  ret i64 %returned\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_394:
    .asciz "define internal i64 @asmx_os_tcp_connect(i64 %ipv4, i64 %port) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %wsadata = alloca [512 x i8], align 8\n  %below = icmp ult i64 %port, 1\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %invalid = or i1 %bad_port, %bad_addr\n  br i1 %invalid, label %failure, label %open\nopen:\n  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n  %ready = icmp eq i32 %started, 0\n  br i1 %ready, label %socket_open, label %failure\nsocket_open:\n  %socket = call ptr @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp eq ptr %socket, inttoptr (i64 -1 to ptr)\n  br i1 %socket_failed, label %cleanup, label %prepare\nprepare:\n  store i16 2, ptr %address, align 2\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @connect(ptr %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %success, label %close\nsuccess:\n  %result = ptrtoint ptr %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @closesocket(ptr %socket)\n  br label %cleanup\ncleanup:\n  %released = call i32 @WSACleanup()\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_395:
    .asciz "define internal i64 @asmx_os_tcp_listen(i64 %ipv4, i64 %port, i64 %backlog) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %wsadata = alloca [512 x i8], align 8\n  %below = icmp ult i64 %port, 0\n  %above = icmp ugt i64 %port, 65535\n  %bad_port = or i1 %below, %above\n  %bad_addr = icmp ugt i64 %ipv4, 4294967295\n  %bad_backlog = icmp ugt i64 %backlog, 2147483647\n  %bad_endpoint = or i1 %bad_port, %bad_addr\n  %invalid = or i1 %bad_endpoint, %bad_backlog\n  br i1 %invalid, label %failure, label %open\nopen:\n  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n  %ready = icmp eq i32 %started, 0\n  br i1 %ready, label %socket_open, label %failure\nsocket_open:\n  %socket = call ptr @socket(i32 2, i32 1, i32 0)\n  %socket_failed = icmp eq ptr %socket, inttoptr (i64 -1 to ptr)\n  br i1 %socket_failed, label %cleanup, label %prepare\nprepare:\n  store i16 2, ptr %address, align 2\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %addr_slot = getelementptr i8, ptr %address, i32 4\n  %pad = getelementptr i8, ptr %address, i32 8\n  %port16 = trunc i64 %port to i16\n  %ip32 = trunc i64 %ipv4 to i32\n  %network_port = call i16 @htons(i16 zeroext %port16)\n  %network_ip = call i32 @htonl(i32 %ip32)\n  store i16 %network_port, ptr %port_slot, align 2\n  store i32 %network_ip, ptr %addr_slot, align 4\n  store [8 x i8] zeroinitializer, ptr %pad, align 8\n  %status = call i32 @bind(ptr %socket, ptr %address, i32 16)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %listen, label %close\nlisten:\n  %queue = trunc i64 %backlog to i32\n  %listen_status = call i32 @listen(ptr %socket, i32 %queue)\n  %listening = icmp eq i32 %listen_status, 0\n  br i1 %listening, label %success, label %close\nsuccess:\n  %result = ptrtoint ptr %socket to i64\n  ret i64 %result\nclose:\n  %closed = call i32 @closesocket(ptr %socket)\n  br label %cleanup\ncleanup:\n  %released = call i32 @WSACleanup()\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_396:
    .asciz "define internal i64 @asmx_os_tcp_accept(i64 %handle) alwaysinline {\nentry:\n  %wsadata = alloca [512 x i8], align 8\n  %invalid = icmp eq i64 %handle, -1\n  br i1 %invalid, label %failure, label %start\nstart:\n  %started = call i32 @WSAStartup(i16 zeroext 514, ptr %wsadata)\n  %ready = icmp eq i32 %started, 0\n  br i1 %ready, label %accept, label %failure\naccept:\n  %listener = inttoptr i64 %handle to ptr\n  %accepted = call ptr @accept(ptr %listener, ptr null, ptr null)\n  %failed = icmp eq ptr %accepted, inttoptr (i64 -1 to ptr)\n  br i1 %failed, label %cleanup, label %success\nsuccess:\n  %result = ptrtoint ptr %accepted to i64\n  ret i64 %result\ncleanup:\n  %released = call i32 @WSACleanup()\n  br label %failure\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_397:
    .asciz "define internal i64 @asmx_os_tcp_port(i64 %handle) alwaysinline {\nentry:\n  %address = alloca [16 x i8], align 8\n  %length = alloca i32, align 4\n  %invalid = icmp eq i64 %handle, -1\n  br i1 %invalid, label %failure, label %query\nquery:\n  store i32 16, ptr %length, align 4\n  %socket = inttoptr i64 %handle to ptr\n  %status = call i32 @getsockname(ptr %socket, ptr %address, ptr %length)\n  %read = icmp eq i32 %status, 0\n  br i1 %read, label %done, label %failure\ndone:\n  %port_slot = getelementptr i8, ptr %address, i32 2\n  %network_port = load i16, ptr %port_slot, align 2\n  %port = call zeroext i16 @ntohs(i16 zeroext %network_port)\n  %result = zext i16 %port to i64\n  ret i64 %result\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_398:
    .asciz "define internal i64 @asmx_os_tcp_send(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp eq i64 %handle, -1\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = inttoptr i64 %handle to ptr\n  %ptr = inttoptr i64 %buffer to ptr\n  %count = trunc i64 %length to i32\n  %transferred = call i32 @send(ptr %native, ptr %ptr, i32 %count, i32 0)\n  %wide = sext i32 %transferred to i64\n  ret i64 %wide\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_399:
    .asciz "define internal i64 @asmx_os_tcp_recv(i64 %handle, i64 %buffer, i64 %length) alwaysinline {\nentry:\n  %bad_handle = icmp eq i64 %handle, -1\n  %bad_length = icmp ugt i64 %length, 2147483647\n  %invalid = or i1 %bad_handle, %bad_length\n  br i1 %invalid, label %failure, label %transfer\ntransfer:\n  %native = inttoptr i64 %handle to ptr\n  %ptr = inttoptr i64 %buffer to ptr\n  %count = trunc i64 %length to i32\n  %transferred = call i32 @recv(ptr %native, ptr %ptr, i32 %count, i32 0)\n  %wide = sext i32 %transferred to i64\n  ret i64 %wide\nfailure:\n  ret i64 -1\n}\n"
.Los_abi_text_400:
    .asciz "define internal i64 @asmx_os_tcp_close(i64 %handle) alwaysinline {\nentry:\n  %invalid = icmp eq i64 %handle, -1\n  br i1 %invalid, label %fail, label %close\nclose:\n  %socket = inttoptr i64 %handle to ptr\n  %status = call i32 @closesocket(ptr %socket)\n  %ok = icmp eq i32 %status, 0\n  br i1 %ok, label %done, label %fail\ndone:\n  %released = call i32 @WSACleanup()\n  ret i64 0\nfail:\n  ret i64 -1\n}\n"
.Los_abi_text_401:
    .asciz "define internal i64 @asmx_os_pid() alwaysinline {\nentry:\n  %native = call i32 @GetCurrentProcessId()\n  %value = zext i32 %native to i64\n  ret i64 %value\n}\n"
.Los_abi_text_402:
    .asciz "define internal i64 @asmx_os_page_size() alwaysinline {\nentry:\n  %info = alloca [48 x i8], align 8\n  call void @GetSystemInfo(ptr %info)\n  %slot = getelementptr inbounds i8, ptr %info, i64 4\n  %page_size = load i32, ptr %slot, align 4\n  %result = zext i32 %page_size to i64\n  ret i64 %result\n}\n"
.Los_abi_text_403:
    .asciz "define internal void @asmx_os_exit(i64 %status) alwaysinline noreturn {\nentry:\n  %low = trunc i64 %status to i32\n  %code = and i32 %low, 255\n  call void @ExitProcess(i32 %code)\n  unreachable\n}\n"
