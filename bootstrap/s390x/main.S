    .file	"<stdin>"
    .text
    .globl	host_align                      # -- Begin function host_align
    .p2align	1
    .type	host_align,@function
host_align:                             # @host_align
# %bb.0:                                # %entry
    la	%r2, 15(%r2)
    nill	%r2, 65520
    br	%r14
.Lfunc_end0:
    .size	host_align, .Lfunc_end0-host_align
                                        # -- End function
    .globl	main                            # -- Begin function main
    .p2align	1
    .type	main,@function
main:                                   # @main
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    stg	%r3, 168(%r15)                  # 8-byte Spill
    lgr	%r12, %r2
    brasl	%r14, asmx_host_assets@PLT
    lgr	%r10, %r2
    lghi	%r2, 1
    brasl	%r14, htonl@PLT
    chi	%r2, 1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r11, %r0, 63, 191, 33
    lghi	%r3, 0
    lghi	%r4, 8
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 8
    lghi	%r4, 8
    lgr	%r7, %r2
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 16
    lghi	%r4, 8
    lgr	%r8, %r2
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 24
    lghi	%r4, 8
    lgr	%r9, %r2
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r3, %r7
    srl	%r3, 16
    lr	%r4, %r7
    srl	%r4, 24
    srlg	%r5, %r7, 32
    lgrl	%r1, host_os_state@GOT
    srlg	%r14, %r7, 40
    srlg	%r6, %r7, 48
    srlg	%r13, %r7, 56
    stc	%r13, 31(%r1)
    stc	%r6, 30(%r1)
    stc	%r14, 29(%r1)
    stc	%r5, 28(%r1)
    stc	%r4, 27(%r1)
    stc	%r3, 26(%r1)
    stc	%r0, 25(%r1)
    stc	%r7, 24(%r1)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r3, %r8
    srl	%r3, 16
    lr	%r4, %r8
    srl	%r4, 24
    srlg	%r5, %r8, 32
    srlg	%r14, %r8, 40
    srlg	%r13, %r8, 48
    srlg	%r7, %r8, 56
    stc	%r7, 39(%r1)
    stc	%r13, 38(%r1)
    stc	%r14, 37(%r1)
    stc	%r5, 36(%r1)
    stc	%r4, 35(%r1)
    stc	%r3, 34(%r1)
    stc	%r0, 33(%r1)
    stc	%r8, 32(%r1)
    stc	%r11, 40(%r1)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r4, %r9
    srl	%r4, 16
    lr	%r5, %r9
    srl	%r5, 24
    srlg	%r14, %r9, 32
    lgrl	%r3, host_abi_config@GOT
    srlg	%r13, %r9, 40
    srlg	%r8, %r9, 48
    srlg	%r7, %r9, 56
    stc	%r7, 7(%r3)
    stc	%r8, 6(%r3)
    stc	%r13, 5(%r3)
    stc	%r14, 4(%r3)
    stc	%r5, 3(%r3)
    stc	%r4, 2(%r3)
    stc	%r0, 1(%r3)
    stc	%r9, 0(%r3)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r4, %r2
    srl	%r4, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r13, %r2, 48
    srlg	%r9, %r2, 56
    stc	%r2, 8(%r3)
    srl	%r2, 24
    stc	%r9, 15(%r3)
    stc	%r13, 14(%r3)
    stc	%r14, 13(%r3)
    stc	%r5, 12(%r3)
    stc	%r2, 11(%r3)
    stc	%r4, 10(%r3)
    stc	%r0, 9(%r3)
    mvi	16(%r3), 8
    stc	%r11, 17(%r3)
    l	%r0, 32(%r10)
    lgrl	%r2, host_stat_layout@GOT
    lgrl	%r4, host_register_state@GOT
    st	%r0, 0(%r2)
    stc	%r11, 4(%r2)
    lr	%r0, %r4
    lr	%r3, %r4
    srlg	%r5, %r4, 32
    lgrl	%r2, host_compiler_context@GOT
    srlg	%r14, %r4, 40
    srlg	%r13, %r4, 48
    srlg	%r10, %r4, 56
    stc	%r4, 0(%r2)
                                        # kill: def $r4l killed $r4l killed $r4d
    srl	%r4, 8
    srl	%r0, 16
    srl	%r3, 24
    stc	%r10, 7(%r2)
    stc	%r13, 6(%r2)
    stc	%r14, 5(%r2)
    stc	%r5, 4(%r2)
    larl	%r5, host_scanner_state@GOT
    lghi	%r14, 15
    ag	%r14, 0(%r5)
    stc	%r3, 3(%r2)
    stc	%r0, 2(%r2)
    stc	%r4, 1(%r2)
    lghi	%r6, 15
    lr	%r0, %r14
    lr	%r3, %r14
    lr	%r4, %r14
    srlg	%r5, %r14, 32
    srlg	%r13, %r14, 40
    srlg	%r10, %r14, 48
    srlg	%r9, %r14, 56
                                        # kill: def $r14l killed $r14l killed $r14d
    nilf	%r14, 240
    srl	%r0, 8
    srl	%r3, 16
    srl	%r4, 24
    stc	%r9, 15(%r2)
    stc	%r10, 14(%r2)
    stc	%r13, 13(%r2)
    stc	%r5, 12(%r2)
    lgrl	%r5, host_signature_header@GOT
    stc	%r4, 11(%r2)
    stc	%r3, 10(%r2)
    stc	%r0, 9(%r2)
    stc	%r14, 8(%r2)
    lr	%r0, %r5
    lr	%r3, %r5
    srlg	%r4, %r5, 32
    srlg	%r14, %r5, 40
    srlg	%r13, %r5, 48
    srlg	%r10, %r5, 56
    stc	%r5, 16(%r2)
                                        # kill: def $r5l killed $r5l killed $r5d
    srl	%r5, 8
    srl	%r0, 16
    srl	%r3, 24
    stc	%r10, 23(%r2)
    stc	%r13, 22(%r2)
    stc	%r14, 21(%r2)
    lgrl	%r14, host_vector_config@GOT
    stc	%r4, 20(%r2)
    stc	%r3, 19(%r2)
    stc	%r0, 18(%r2)
    stc	%r5, 17(%r2)
    lr	%r3, %r14
    lr	%r4, %r14
    srlg	%r5, %r14, 32
    srlg	%r0, %r14, 40
    srlg	%r13, %r14, 48
    srlg	%r10, %r14, 56
    stc	%r14, 24(%r2)
                                        # kill: def $r14l killed $r14l killed $r14d
    srl	%r14, 8
    srl	%r3, 16
    srl	%r4, 24
    stc	%r10, 31(%r2)
    stc	%r13, 30(%r2)
    stc	%r0, 29(%r2)
    lgrl	%r0, host_copy_buffer@GOT
    stc	%r5, 28(%r2)
    stc	%r4, 27(%r2)
    stc	%r3, 26(%r2)
    stc	%r14, 25(%r2)
    lr	%r3, %r0
    srl	%r3, 8
    lr	%r4, %r0
    srl	%r4, 16
    lr	%r5, %r0
    srl	%r5, 24
    srlg	%r14, %r0, 32
    srlg	%r13, %r0, 40
    srlg	%r10, %r0, 48
    srlg	%r9, %r0, 56
    stc	%r9, 39(%r2)
    stc	%r10, 38(%r2)
    stc	%r13, 37(%r2)
    stc	%r14, 36(%r2)
    larl	%r14, host_compiler_buffer@GOT
    lghi	%r13, 15
    ag	%r13, 0(%r14)
    stc	%r5, 35(%r2)
    stc	%r4, 34(%r2)
    stc	%r3, 33(%r2)
    stc	%r0, 32(%r2)
    lr	%r3, %r13
    lr	%r4, %r13
    lr	%r5, %r13
    srlg	%r14, %r13, 32
    srlg	%r10, %r13, 40
    srlg	%r9, %r13, 48
    srlg	%r8, %r13, 56
                                        # kill: def $r13l killed $r13l killed $r13d
    nilf	%r13, 240
    srl	%r3, 8
    srl	%r4, 16
    srl	%r5, 24
    stc	%r8, 47(%r2)
    stc	%r9, 46(%r2)
    stc	%r10, 45(%r2)
    stc	%r14, 44(%r2)
    lgrl	%r14, host_vector_buffer@GOT
    stc	%r5, 43(%r2)
    stc	%r4, 42(%r2)
    stc	%r3, 41(%r2)
    stc	%r13, 40(%r2)
    lr	%r3, %r14
    lr	%r4, %r14
    srlg	%r5, %r14, 32
    srlg	%r13, %r14, 40
    srlg	%r10, %r14, 48
    srlg	%r9, %r14, 56
    stc	%r14, 48(%r2)
                                        # kill: def $r14l killed $r14l killed $r14d
    srl	%r14, 8
    srl	%r3, 16
    srl	%r4, 24
    stc	%r9, 55(%r2)
    stc	%r10, 54(%r2)
    stc	%r13, 53(%r2)
    lgrl	%r13, host_register_buffer@GOT
    stc	%r5, 52(%r2)
    stc	%r4, 51(%r2)
    stc	%r3, 50(%r2)
    stc	%r14, 49(%r2)
    lr	%r3, %r13
    lr	%r4, %r13
    srlg	%r5, %r13, 32
    srlg	%r14, %r13, 40
    srlg	%r10, %r13, 48
    srlg	%r9, %r13, 56
    stc	%r13, 56(%r2)
                                        # kill: def $r13l killed $r13l killed $r13d
    srl	%r13, 8
    srl	%r3, 16
    srl	%r4, 24
    stc	%r9, 63(%r2)
    stc	%r10, 62(%r2)
    stc	%r14, 61(%r2)
    stc	%r5, 60(%r2)
    stc	%r4, 59(%r2)
    stc	%r3, 58(%r2)
    stc	%r13, 57(%r2)
    lr	%r3, %r1
    lr	%r4, %r1
    srlg	%r5, %r1, 32
    srlg	%r14, %r1, 40
    srlg	%r13, %r1, 48
    srlg	%r10, %r1, 56
    stc	%r1, 64(%r2)
                                        # kill: def $r1l killed $r1l killed $r1d
    srl	%r1, 8
    srl	%r3, 16
    srl	%r4, 24
    stc	%r10, 71(%r2)
    stc	%r13, 70(%r2)
    stc	%r14, 69(%r2)
    lgrl	%r14, host_float_features@GOT
    stc	%r5, 68(%r2)
    stc	%r4, 67(%r2)
    stc	%r3, 66(%r2)
    stc	%r1, 65(%r2)
    lr	%r1, %r14
    lr	%r3, %r14
    srlg	%r4, %r14, 32
    srlg	%r5, %r14, 40
    srlg	%r13, %r14, 48
    srlg	%r10, %r14, 56
    stc	%r14, 72(%r2)
                                        # kill: def $r14l killed $r14l killed $r14d
    srl	%r14, 8
    srl	%r1, 16
    srl	%r3, 24
    stc	%r10, 79(%r2)
    stc	%r13, 78(%r2)
    stc	%r5, 77(%r2)
    lgrl	%r5, host_vector_features@GOT
    stc	%r4, 76(%r2)
    stc	%r3, 75(%r2)
    stc	%r1, 74(%r2)
    stc	%r14, 73(%r2)
    lr	%r1, %r5
    lr	%r3, %r5
    srlg	%r4, %r5, 32
    srlg	%r14, %r5, 40
    srlg	%r13, %r5, 48
    srlg	%r10, %r5, 56
    stc	%r5, 88(%r2)
                                        # kill: def $r5l killed $r5l killed $r5d
    srl	%r5, 8
    srl	%r1, 16
    srl	%r3, 24
    stc	%r10, 95(%r2)
    stc	%r13, 94(%r2)
    stc	%r14, 93(%r2)
    stc	%r4, 92(%r2)
    larl	%r4, host_cli_state@GOT
    ag	%r6, 0(%r4)
    stc	%r3, 91(%r2)
    stc	%r1, 90(%r2)
    stc	%r5, 89(%r2)
    nill	%r6, 65520
    lghi	%r4, 8
    stg	%r0, 160(%r15)
    lgr	%r2, %r12
    lg	%r3, 168(%r15)                  # 8-byte Reload
    lgr	%r5, %r11
    brasl	%r14, asmx_host_main@PLT
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end1:
    .size	main, .Lfunc_end1-main
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_signature_cli       # -- Begin function asmx_native_signature_cli
    .p2align	1
    .type	asmx_native_signature_cli,@function
asmx_native_signature_cli:              # @asmx_native_signature_cli
    .cfi_startproc
# %bb.0:                                # %entry
    lgrl	%r4, host_native_state@GOT
    lgrl	%r5, host_native_word@GOT
    jg	asmx_register_native_signature@PLT
.Lfunc_end2:
    .size	asmx_native_signature_cli, .Lfunc_end2-asmx_native_signature_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_external_data_cli   # -- Begin function asmx_native_external_data_cli
    .p2align	1
    .type	asmx_native_external_data_cli,@function
asmx_native_external_data_cli:          # @asmx_native_external_data_cli
    .cfi_startproc
# %bb.0:                                # %entry
    lgrl	%r3, host_native_state@GOT
    jg	asmx_register_native_external_data@PLT
.Lfunc_end3:
    .size	asmx_native_external_data_cli, .Lfunc_end3-asmx_native_external_data_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_indirect_cli        # -- Begin function asmx_native_indirect_cli
    .p2align	1
    .type	asmx_native_indirect_cli,@function
asmx_native_indirect_cli:               # @asmx_native_indirect_cli
    .cfi_startproc
# %bb.0:                                # %entry
    lgrl	%r3, host_native_state@GOT
    lgrl	%r4, host_copy_buffer@GOT
    jg	asmx_register_native_indirect@PLT
.Lfunc_end4:
    .size	asmx_native_indirect_cli, .Lfunc_end4-asmx_native_indirect_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_option_flags        # -- Begin function asmx_native_option_flags
    .p2align	1
    .type	asmx_native_option_flags,@function
asmx_native_option_flags:               # @asmx_native_option_flags
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    lgrl	%r1, host_native_state@GOT
    llc	%r2, 8(%r1)
    llc	%r0, 9(%r1)
    llc	%r3, 15(%r1)
    llc	%r4, 10(%r1)
    llc	%r5, 11(%r1)
    or	%r0, %r2
    llc	%r2, 12(%r1)
    or	%r0, %r4
    llc	%r4, 13(%r1)
    or	%r0, %r5
    llc	%r5, 14(%r1)
    or	%r0, %r2
    llc	%r2, 22(%r1)
    or	%r0, %r4
    llc	%r4, 19(%r1)
    or	%r0, %r5
    llc	%r5, 16(%r1)
    or	%r0, %r3
    llc	%r14, 17(%r1)
    chi	%r0, 0
    llc	%r0, 18(%r1)
    ipm	%r3
    or	%r14, %r5
    llc	%r5, 20(%r1)
    or	%r14, %r0
    llc	%r0, 21(%r1)
    or	%r14, %r4
    llc	%r4, 23(%r1)
    or	%r14, %r5
    or	%r14, %r0
    or	%r14, %r2
    or	%r14, %r4
    afi	%r3, 1879048192
    lhi	%r2, 0
    lhi	%r0, 0
    cije	%r14, 0, .LBB5_2
# %bb.1:                                # %entry
    lhi	%r0, 2
.LBB5_2:                                # %entry
    rosbg	%r0, %r3, 63, 63, 33
    llc	%r3, 63(%r1)
    llc	%r4, 62(%r1)
    llc	%r5, 61(%r1)
    llc	%r14, 56(%r1)
    llc	%r13, 57(%r1)
    llc	%r12, 58(%r1)
    llc	%r11, 59(%r1)
    llc	%r1, 60(%r1)
    or	%r13, %r14
    or	%r13, %r12
    or	%r13, %r11
    or	%r13, %r1
    or	%r13, %r5
    or	%r13, %r4
    or	%r13, %r3
    je	.LBB5_4
# %bb.3:                                # %entry
    lhi	%r2, 4
.LBB5_4:                                # %entry
    or	%r0, %r2
    llgfr	%r2, %r0
    lmg	%r11, %r15, 88(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_native_option_flags, .Lfunc_end5-asmx_native_option_flags
                                        # -- End function
    .globl	asmx_set_system_os              # -- Begin function asmx_set_system_os
    .p2align	1
    .type	asmx_set_system_os,@function
asmx_set_system_os:                     # @asmx_set_system_os
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    larl	%r1, host_cli_state@GOT
    lghi	%r2, 15
    ag	%r2, 0(%r1)
    lgrl	%r1, host_abi_config@GOT
    lgrl	%r13, host_os_state@GOT
    nill	%r2, 65520
    lrvg	%r2, 8(%r2)
    lrvg	%r3, 0(%r1)
    lrvg	%r4, 32(%r13)
    llgc	%r5, 17(%r1)
    brasl	%r14, asmx_choose_os_pack@PLT
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 8(%r13)
    srl	%r2, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r2, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_set_system_os, .Lfunc_end6-asmx_set_system_os
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_path_status           # -- Begin function asmx_host_path_status
    .p2align	1
    .type	asmx_host_path_status,@function
asmx_host_path_status:                  # @asmx_host_path_status
    .cfi_startproc
# %bb.0:                                # %entry
    larl	%r1, host_stat_buffer@GOT
    lghi	%r4, 15
    ag	%r4, 0(%r1)
    lgrl	%r5, host_stat_layout@GOT
    nill	%r4, 65520
    jg	asmx_host_stat_paths@PLT
.Lfunc_end7:
    .size	asmx_host_path_status, .Lfunc_end7-asmx_host_path_status
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_compile_diagnostic    # -- Begin function asmx_host_compile_diagnostic
    .p2align	1
    .type	asmx_host_compile_diagnostic,@function
asmx_host_compile_diagnostic:           # @asmx_host_compile_diagnostic
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r1, host_os_state@GOT
    lrvg	%r3, 112(%r1)
    cgije	%r3, 0, .LBB8_2
# %bb.1:                                # %next.256
    larl	%r2, host_compiler_buffer@GOT
    lghi	%r13, 15
    ag	%r13, 0(%r2)
    lg	%r0, 120(%r1)
    lrvg	%r5, 104(%r1)
    nill	%r13, 65520
    lay	%r4, 8192(%r13)
    stg	%r0, 8200(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    j	.LBB8_3
.LBB8_2:                                # %bb.absent
    lgrl	%r1, host_register_state@GOT
    lrvg	%r13, 152(%r1)
.LBB8_3:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end8:
    .size	asmx_host_compile_diagnostic, .Lfunc_end8-asmx_host_compile_diagnostic
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_compile_source        # -- Begin function asmx_host_compile_source
    .p2align	1
    .type	asmx_host_compile_source,@function
asmx_host_compile_source:               # @asmx_host_compile_source
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -184
    .cfi_def_cfa_offset 344
    lgrl	%r11, host_abi_config@GOT
    larl	%r1, host_cli_state@GOT
    lghi	%r13, 15
    ag	%r13, 0(%r1)
    llgc	%r6, 16(%r11)
    llgc	%r12, 17(%r11)
    lgrl	%r4, host_compiler_context@GOT
    lgrl	%r5, host_native_state@GOT
    nill	%r13, 65520
    stg	%r12, 160(%r15)
    lgr	%r3, %r13
    brasl	%r14, asmx_compile_source@PLT
    cgije	%r2, 0, .LBB9_5
# %bb.1:                                # %next.312
    lgrl	%r1, host_register_state@GOT
    lb	%r0, 160(%r1)
    lgrl	%r1, host_os_state@GOT
    stc	%r0, 105(%r13)
    llc	%r0, 15(%r1)
    llc	%r3, 14(%r1)
    llc	%r4, 13(%r1)
    llc	%r5, 8(%r1)
    llc	%r14, 9(%r1)
    llc	%r10, 10(%r1)
    llc	%r9, 11(%r1)
    llc	%r8, 12(%r1)
    or	%r14, %r5
    or	%r14, %r10
    or	%r14, %r9
    or	%r14, %r8
    or	%r14, %r4
    or	%r14, %r3
    or	%r14, %r0
    je	.LBB9_4
# %bb.2:                                # %next.323
    llgc	%r0, 1(%r1)
    llgc	%r3, 2(%r1)
    lgb	%r1, 3(%r1)
    sllg	%r0, %r0, 8
    rosbg	%r0, %r3, 0, 47, 16
    rosbg	%r0, %r1, 0, 39, 24
    risbg	%r5, %r0, 38, 178, 0
    je	.LBB9_4
# %bb.3:                                # %next.329
    larl	%r1, host_compiler_buffer@GOT
    lghi	%r3, 15
    ag	%r3, 0(%r1)
    lrvg	%r0, 8(%r11)
    lgrl	%r4, host_register_state@GOT
    nill	%r3, 65520
    stg	%r12, 176(%r15)
    stg	%r6, 168(%r15)
    stg	%r3, 160(%r15)
    lgr	%r3, %r13
    lgr	%r6, %r0
    brasl	%r14, asmx_link_sdk@PLT
.LBB9_4:                                # %bb.done
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB9_5:
    lghi	%r2, 0
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end9:
    .size	asmx_host_compile_source, .Lfunc_end9-asmx_host_compile_source
    .cfi_endproc
                                        # -- End function
    .type	host_cli_state,@object          # @host_cli_state
    .section	.bss,"aw",@nobits
    .globl	host_cli_state
host_cli_state:
    .space	575
    .size	host_cli_state, 575

    .type	host_native_state,@object       # @host_native_state
    .globl	host_native_state
host_native_state:
    .space	312
    .size	host_native_state, 312

    .type	host_native_word,@object        # @host_native_word
    .globl	host_native_word
host_native_word:
    .space	8
    .size	host_native_word, 8

    .type	host_compiler_context,@object   # @host_compiler_context
    .globl	host_compiler_context
host_compiler_context:
    .space	96
    .size	host_compiler_context, 96

    .type	host_os_state,@object           # @host_os_state
    .globl	host_os_state
host_os_state:
    .space	128
    .size	host_os_state, 128

    .type	host_register_state,@object     # @host_register_state
    .globl	host_register_state
host_register_state:
    .space	176
    .size	host_register_state, 176

    .type	host_scanner_state,@object      # @host_scanner_state
    .globl	host_scanner_state
host_scanner_state:
    .space	9207
    .size	host_scanner_state, 9207

    .type	host_signature_header,@object   # @host_signature_header
    .globl	host_signature_header
host_signature_header:
    .space	800
    .size	host_signature_header, 800

    .type	host_vector_config,@object      # @host_vector_config
    .globl	host_vector_config
host_vector_config:
    .space	4
    .size	host_vector_config, 4

    .type	host_vector_features,@object    # @host_vector_features
    .globl	host_vector_features
host_vector_features:
    .space	2
    .size	host_vector_features, 2

    .type	host_float_features,@object     # @host_float_features
    .globl	host_float_features
host_float_features:
    .space	8
    .size	host_float_features, 8

    .type	host_copy_buffer,@object        # @host_copy_buffer
    .globl	host_copy_buffer
host_copy_buffer:
    .space	8192
    .size	host_copy_buffer, 8192

    .type	host_compiler_buffer,@object    # @host_compiler_buffer
    .globl	host_compiler_buffer
host_compiler_buffer:
    .space	20527
    .size	host_compiler_buffer, 20527

    .type	host_vector_buffer,@object      # @host_vector_buffer
    .globl	host_vector_buffer
host_vector_buffer:
    .space	65536
    .size	host_vector_buffer, 65536

    .type	host_register_buffer,@object    # @host_register_buffer
    .globl	host_register_buffer
host_register_buffer:
    .space	8224
    .size	host_register_buffer, 8224

    .type	host_stat_buffer,@object        # @host_stat_buffer
    .globl	host_stat_buffer
host_stat_buffer:
    .space	271
    .size	host_stat_buffer, 271

    .type	host_stat_layout,@object        # @host_stat_layout
    .globl	host_stat_layout
host_stat_layout:
    .space	5
    .size	host_stat_layout, 5

    .type	host_abi_config,@object         # @host_abi_config
    .globl	host_abi_config
host_abi_config:
    .space	24
    .size	host_abi_config, 24

    .section	".note.GNU-stack","",@progbits
