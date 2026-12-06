    .file	"<stdin>"
    .text
    .globl	asmx_cli_lookup                 # -- Begin function asmx_cli_lookup
    .p2align	1
    .type	asmx_cli_lookup,@function
asmx_cli_lookup:                        # @asmx_cli_lookup
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r3, cli_extern@GOT
    lgr	%r13, %r2
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 100
    jlh	.LBB0_6
# %bb.1:                                # %next.8
    lgrl	%r3, cli_extern_data@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 101
    jlh	.LBB0_6
# %bb.2:                                # %next.16
    lgrl	%r3, cli_indirect@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 102
    jlh	.LBB0_6
# %bb.3:                                # %next.29.preheader
    lgrl	%r12, cli_options@GOT
.LBB0_4:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_7
# %bb.5:                                # %next.36
                                        #   in Loop: Header=BB0_4 Depth=1
    cli	24(%r12), 0
    la	%r12, 24(%r12)
    lghi	%r2, 0
    jlh	.LBB0_4
.LBB0_6:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB0_7:                                # %bb.found
    llgc	%r2, 16(%r12)
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_cli_lookup, .Lfunc_end0-asmx_cli_lookup
    .cfi_endproc
                                        # -- End function
    .globl	asmx_cli_architecture           # -- Begin function asmx_cli_architecture
    .p2align	1
    .type	asmx_cli_architecture,@function
asmx_cli_architecture:                  # @asmx_cli_architecture
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r11, cli_architectures@GOT
    lgr	%r12, %r2
    lghi	%r13, 0
.LBB1_1:                                # %next.52
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.2:                                # %next.59
                                        #   in Loop: Header=BB1_1 Depth=1
    cli	16(%r11), 0
    la	%r11, 16(%r11)
    la	%r13, 1(%r13)
    jlh	.LBB1_1
# %bb.3:
    lghi	%r13, -1
.LBB1_4:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_cli_architecture, .Lfunc_end1-asmx_cli_architecture
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_triple              # -- Begin function asmx_native_triple
    .p2align	1
    .type	asmx_native_triple,@function
asmx_native_triple:                     # @asmx_native_triple
# %bb.0:                                # %entry
    aghi	%r2, -1
    lghi	%r0, 0
    clgijh	%r2, 15, .LBB2_2
# %bb.1:                                # %switch.lookup
    sllg	%r1, %r2, 3
    larl	%r2, .Lswitch.table.asmx_target_triple
    lg	%r0, 0(%r1,%r2)
.LBB2_2:                                # %common.ret
    lgr	%r2, %r0
    br	%r14
.Lfunc_end2:
    .size	asmx_native_triple, .Lfunc_end2-asmx_native_triple
                                        # -- End function
    .globl	asmx_target_triple              # -- Begin function asmx_target_triple
    .p2align	1
    .type	asmx_target_triple,@function
asmx_target_triple:                     # @asmx_target_triple
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r12, cli_architectures@GOT
    lgr	%r13, %r2
    larl	%r11, .Lswitch.table.asmx_target_triple
    lghi	%r10, -1
.LBB3_1:                                # %next.52.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_3
# %bb.2:                                # %next.59.i
                                        #   in Loop: Header=BB3_1 Depth=1
    cli	16(%r12), 0
    la	%r12, 16(%r12)
    la	%r11, 8(%r11)
    la	%r10, 1(%r10)
    jlh	.LBB3_1
    j	.LBB3_5
.LBB3_3:                                # %asmx_cli_architecture.exit
    clgijh	%r10, 15, .LBB3_5
# %bb.4:                                # %switch.lookup
    lg	%r13, -8(%r11)
.LBB3_5:                                # %asmx_native_triple.exit
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_target_triple, .Lfunc_end3-asmx_target_triple
    .cfi_endproc
                                        # -- End function
    .globl	cli_has_prefix                  # -- Begin function cli_has_prefix
    .p2align	1
    .type	cli_has_prefix,@function
cli_has_prefix:                         # @cli_has_prefix
# %bb.0:                                # %entry
    llc	%r0, 0(%r3)
    cije	%r0, 0, .LBB4_10
# %bb.1:                                # %next.136.preheader
    lgr	%r1, %r2
    la	%r3, 4(%r3)
.LBB4_2:                                # %next.136
                                        # =>This Inner Loop Header: Depth=1
    llc	%r2, 0(%r1)
    llcr	%r0, %r0
    cr	%r2, %r0
    lghi	%r2, 0
    jlh	.LBB4_11
# %bb.3:                                # %next.143
                                        #   in Loop: Header=BB4_2 Depth=1
    llc	%r0, -3(%r3)
    cije	%r0, 0, .LBB4_10
# %bb.4:                                # %next.136.1
                                        #   in Loop: Header=BB4_2 Depth=1
    llc	%r4, 1(%r1)
    crjlh	%r4, %r0, .LBB4_11
# %bb.5:                                # %next.143.1
                                        #   in Loop: Header=BB4_2 Depth=1
    llc	%r0, -2(%r3)
    cije	%r0, 0, .LBB4_10
# %bb.6:                                # %next.136.2
                                        #   in Loop: Header=BB4_2 Depth=1
    la	%r1, 1(%r1)
    llc	%r4, 1(%r1)
    crjlh	%r4, %r0, .LBB4_11
# %bb.7:                                # %next.143.2
                                        #   in Loop: Header=BB4_2 Depth=1
    llc	%r0, -1(%r3)
    cije	%r0, 0, .LBB4_10
# %bb.8:                                # %next.136.3
                                        #   in Loop: Header=BB4_2 Depth=1
    la	%r1, 1(%r1)
    llc	%r4, 1(%r1)
    crjlh	%r4, %r0, .LBB4_11
# %bb.9:                                # %next.143.3
                                        #   in Loop: Header=BB4_2 Depth=1
    llc	%r0, 0(%r3)
    la	%r1, 1(%r1)
    la	%r3, 4(%r3)
    la	%r1, 1(%r1)
    cijlh	%r0, 0, .LBB4_2
.LBB4_10:
    lghi	%r2, 1
.LBB4_11:                               # %common.ret
    br	%r14
.Lfunc_end4:
    .size	cli_has_prefix, .Lfunc_end4-cli_has_prefix
                                        # -- End function
    .globl	asmx_target_class               # -- Begin function asmx_target_class
    .p2align	1
    .type	asmx_target_class,@function
asmx_target_class:                      # @asmx_target_class
# %bb.0:                                # %entry
    larl	%r3, prefix_powerpc@GOT
    lghi	%r1, 4
    ag	%r1, 0(%r3)
    lhi	%r4, 112
    lgr	%r3, %r2
.LBB5_1:                                # %next.136.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r3)
    llcr	%r4, %r4
    crjlh	%r0, %r4, .LBB5_9
# %bb.2:                                # %next.143.i
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r4, -3(%r1)
    lhi	%r0, 1
    cije	%r4, 0, .LBB5_36
# %bb.3:                                # %next.136.i.1
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_9
# %bb.4:                                # %next.143.i.1
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r4, -2(%r1)
    cije	%r4, 0, .LBB5_36
# %bb.5:                                # %next.136.i.2
                                        #   in Loop: Header=BB5_1 Depth=1
    la	%r3, 1(%r3)
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_9
# %bb.6:                                # %next.143.i.2
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r4, -1(%r1)
    cije	%r4, 0, .LBB5_36
# %bb.7:                                # %next.136.i.3
                                        #   in Loop: Header=BB5_1 Depth=1
    la	%r3, 1(%r3)
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_9
# %bb.8:                                # %next.143.i.3
                                        #   in Loop: Header=BB5_1 Depth=1
    llc	%r4, 0(%r1)
    la	%r3, 1(%r3)
    la	%r1, 4(%r1)
    la	%r3, 1(%r3)
    cijlh	%r4, 0, .LBB5_1
    j	.LBB5_36
.LBB5_9:                                # %next.136.i10.preheader
    larl	%r3, prefix_mips64@GOT
    lghi	%r1, 4
    ag	%r1, 0(%r3)
    lhi	%r4, 109
    lgr	%r3, %r2
.LBB5_10:                               # %next.136.i10
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r3)
    llcr	%r4, %r4
    crjlh	%r0, %r4, .LBB5_18
# %bb.11:                               # %next.143.i19
                                        #   in Loop: Header=BB5_10 Depth=1
    llc	%r4, -3(%r1)
    lhi	%r0, 2
    cije	%r4, 0, .LBB5_36
# %bb.12:                               # %next.136.i10.1
                                        #   in Loop: Header=BB5_10 Depth=1
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_18
# %bb.13:                               # %next.143.i19.1
                                        #   in Loop: Header=BB5_10 Depth=1
    llc	%r4, -2(%r1)
    cije	%r4, 0, .LBB5_36
# %bb.14:                               # %next.136.i10.2
                                        #   in Loop: Header=BB5_10 Depth=1
    la	%r3, 1(%r3)
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_18
# %bb.15:                               # %next.143.i19.2
                                        #   in Loop: Header=BB5_10 Depth=1
    llc	%r4, -1(%r1)
    cije	%r4, 0, .LBB5_36
# %bb.16:                               # %next.136.i10.3
                                        #   in Loop: Header=BB5_10 Depth=1
    la	%r3, 1(%r3)
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_18
# %bb.17:                               # %next.143.i19.3
                                        #   in Loop: Header=BB5_10 Depth=1
    llc	%r4, 0(%r1)
    la	%r3, 1(%r3)
    la	%r1, 4(%r1)
    la	%r3, 1(%r3)
    cijlh	%r4, 0, .LBB5_10
    j	.LBB5_36
.LBB5_18:                               # %next.136.i27.preheader
    larl	%r3, prefix_thumb@GOT
    lghi	%r1, 4
    ag	%r1, 0(%r3)
    lhi	%r4, 116
    lgr	%r3, %r2
.LBB5_19:                               # %next.136.i27
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r3)
    llcr	%r4, %r4
    crjlh	%r0, %r4, .LBB5_27
# %bb.20:                               # %next.143.i36
                                        #   in Loop: Header=BB5_19 Depth=1
    llc	%r4, -3(%r1)
    lhi	%r0, 3
    cije	%r4, 0, .LBB5_36
# %bb.21:                               # %next.136.i27.1
                                        #   in Loop: Header=BB5_19 Depth=1
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_27
# %bb.22:                               # %next.143.i36.1
                                        #   in Loop: Header=BB5_19 Depth=1
    llc	%r4, -2(%r1)
    cije	%r4, 0, .LBB5_36
# %bb.23:                               # %next.136.i27.2
                                        #   in Loop: Header=BB5_19 Depth=1
    la	%r3, 1(%r3)
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_27
# %bb.24:                               # %next.143.i36.2
                                        #   in Loop: Header=BB5_19 Depth=1
    llc	%r4, -1(%r1)
    cije	%r4, 0, .LBB5_36
# %bb.25:                               # %next.136.i27.3
                                        #   in Loop: Header=BB5_19 Depth=1
    la	%r3, 1(%r3)
    llc	%r5, 1(%r3)
    crjlh	%r5, %r4, .LBB5_27
# %bb.26:                               # %next.143.i36.3
                                        #   in Loop: Header=BB5_19 Depth=1
    llc	%r4, 0(%r1)
    la	%r3, 1(%r3)
    la	%r1, 4(%r1)
    la	%r3, 1(%r3)
    cijlh	%r4, 0, .LBB5_19
    j	.LBB5_36
.LBB5_27:                               # %next.136.i44.preheader
    larl	%r3, prefix_sparc@GOT
    lghi	%r1, 4
    ag	%r1, 0(%r3)
    lhi	%r3, 115
.LBB5_28:                               # %next.136.i44
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r2)
    llcr	%r3, %r3
    cr	%r0, %r3
    lhi	%r0, 0
    jlh	.LBB5_36
# %bb.29:                               # %next.143.i53
                                        #   in Loop: Header=BB5_28 Depth=1
    llc	%r3, -3(%r1)
    cije	%r3, 0, .LBB5_37
# %bb.30:                               # %next.136.i44.1
                                        #   in Loop: Header=BB5_28 Depth=1
    llc	%r4, 1(%r2)
    crjlh	%r4, %r3, .LBB5_36
# %bb.31:                               # %next.143.i53.1
                                        #   in Loop: Header=BB5_28 Depth=1
    llc	%r3, -2(%r1)
    cije	%r3, 0, .LBB5_37
# %bb.32:                               # %next.136.i44.2
                                        #   in Loop: Header=BB5_28 Depth=1
    la	%r2, 1(%r2)
    llc	%r4, 1(%r2)
    crjlh	%r4, %r3, .LBB5_36
# %bb.33:                               # %next.143.i53.2
                                        #   in Loop: Header=BB5_28 Depth=1
    llc	%r3, -1(%r1)
    cije	%r3, 0, .LBB5_37
# %bb.34:                               # %next.136.i44.3
                                        #   in Loop: Header=BB5_28 Depth=1
    la	%r2, 1(%r2)
    llc	%r4, 1(%r2)
    crjlh	%r4, %r3, .LBB5_36
# %bb.35:                               # %next.143.i53.3
                                        #   in Loop: Header=BB5_28 Depth=1
    llc	%r3, 0(%r1)
    la	%r2, 1(%r2)
    la	%r1, 4(%r1)
    la	%r2, 1(%r2)
    lhi	%r0, 4
    cijlh	%r3, 0, .LBB5_28
.LBB5_36:                               # %common.ret
    llgfr	%r2, %r0
    br	%r14
.LBB5_37:
    lhi	%r0, 4
    llgfr	%r2, %r0
    br	%r14
.Lfunc_end5:
    .size	asmx_target_class, .Lfunc_end5-asmx_target_class
                                        # -- End function
    .globl	asmx_cli                        # -- Begin function asmx_cli
    .p2align	1
    .type	asmx_cli,@function
asmx_cli:                               # @asmx_cli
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
    lgrl	%r0, cli_clang_default@GOT
    lgr	%r13, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r7, %r2
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 16(%r12)
    srl	%r0, 24
    stc	%r14, 23(%r12)
    stc	%r5, 22(%r12)
    stc	%r4, 21(%r12)
    lgrl	%r4, cli_emit_default@GOT
    stc	%r3, 20(%r12)
    stc	%r0, 19(%r12)
    stc	%r2, 18(%r12)
    stc	%r1, 17(%r12)
    lr	%r0, %r4
    srl	%r0, 8
    lr	%r1, %r4
    srl	%r1, 16
    srlg	%r2, %r4, 32
    srlg	%r3, %r4, 40
    srlg	%r5, %r4, 48
    srlg	%r14, %r4, 56
    stc	%r4, 56(%r12)
    srl	%r4, 24
    stc	%r14, 63(%r12)
    stc	%r5, 62(%r12)
    stc	%r3, 61(%r12)
    stc	%r2, 60(%r12)
    stc	%r4, 59(%r12)
    stc	%r1, 58(%r12)
    stc	%r0, 57(%r12)
    cijlh	%r7, 2, .LBB6_4
# %bb.1:                                # %next.204
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_elf_word@PLT
    lgrl	%r3, cli_help@GOT
    lgr	%r10, %r2
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 2
    cgijlh	%r2, 0, .LBB6_70
# %bb.2:                                # %next.221
    lgrl	%r3, cli_help_short@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_70
# %bb.3:                                # %next.229
    lgrl	%r3, cli_version@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 3
    cgijlh	%r2, 0, .LBB6_70
    j	.LBB6_5
.LBB6_4:                                # %bb.argument.preheader
    lghi	%r8, 1
    clijl	%r7, 2, .LBB6_70
.LBB6_5:                                # %next.242.lr.ph
    lgrl	%r8, cli_stop@GOT
    llgfr	%r0, %r7
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lghi	%r10, 1
    stg	%r6, 160(%r15)                  # 8-byte Spill
.LBB6_6:                                # %next.242
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_15 Depth 2
                                        #     Child Loop BB6_39 Depth 2
                                        #     Child Loop BB6_28 Depth 2
                                        #     Child Loop BB6_52 Depth 2
    lgr	%r3, %r10
    msgr	%r3, %r13
    lgr	%r2, %r11
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r7, %r2
    cli	0(%r2), 45
    jlh	.LBB6_10
# %bb.7:                                # %next.260
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r8
    lgr	%r3, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_13
# %bb.8:                                # %bb.last_input
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r0, 2(%r10)
    cg	%r0, 168(%r15)                  # 8-byte Folded Reload
    jlh	.LBB6_69
# %bb.9:                                # %next.429
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r10, 1(%r10)
    lgr	%r3, %r10
    msgr	%r3, %r13
    lgr	%r2, %r11
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r7, %r2
.LBB6_10:                               # %bb.input
                                        #   in Loop: Header=BB6_6 Depth=1
    llc	%r0, 7(%r12)
    llc	%r1, 6(%r12)
    llc	%r2, 5(%r12)
    llc	%r3, 0(%r12)
    llc	%r4, 1(%r12)
    llc	%r5, 2(%r12)
    llc	%r14, 3(%r12)
    llc	%r9, 4(%r12)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r9
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB6_69
# %bb.11:                               # %next.445
                                        #   in Loop: Header=BB6_6 Depth=1
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r2, %r7, 32
    srlg	%r3, %r7, 40
    srlg	%r4, %r7, 48
    srlg	%r5, %r7, 56
    stc	%r7, 0(%r12)
    srl	%r7, 24
    stc	%r5, 7(%r12)
    stc	%r4, 6(%r12)
    stc	%r3, 5(%r12)
    stc	%r2, 4(%r12)
    stc	%r7, 3(%r12)
    stc	%r1, 2(%r12)
    stc	%r0, 1(%r12)
.LBB6_12:                               # %bb.next
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r10, 1(%r10)
    clg	%r10, 168(%r15)                 # 8-byte Folded Reload
    jl	.LBB6_6
    j	.LBB6_67
.LBB6_13:                               # %next.268
                                        #   in Loop: Header=BB6_6 Depth=1
    cli	1(%r7), 0
    je	.LBB6_10
# %bb.14:                               # %bb.split.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r8, %r7
.LBB6_15:                               # %bb.split
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    llc	%r0, 0(%r8)
    cije	%r0, 0, .LBB6_24
# %bb.16:                               # %bb.split
                                        #   in Loop: Header=BB6_15 Depth=2
    cije	%r0, 61, .LBB6_30
# %bb.17:                               # %next.281
                                        #   in Loop: Header=BB6_15 Depth=2
    llc	%r0, 1(%r8)
    cije	%r0, 0, .LBB6_24
# %bb.18:                               # %next.281
                                        #   in Loop: Header=BB6_15 Depth=2
    cije	%r0, 61, .LBB6_31
# %bb.19:                               # %next.281.1
                                        #   in Loop: Header=BB6_15 Depth=2
    llc	%r0, 2(%r8)
    cije	%r0, 0, .LBB6_24
# %bb.20:                               # %next.281.1
                                        #   in Loop: Header=BB6_15 Depth=2
    cije	%r0, 61, .LBB6_32
# %bb.21:                               # %next.281.2
                                        #   in Loop: Header=BB6_15 Depth=2
    llc	%r0, 3(%r8)
    cije	%r0, 0, .LBB6_24
# %bb.22:                               # %next.281.2
                                        #   in Loop: Header=BB6_15 Depth=2
    cije	%r0, 61, .LBB6_33
# %bb.23:                               # %next.281.3
                                        #   in Loop: Header=BB6_15 Depth=2
    la	%r8, 4(%r8)
    j	.LBB6_15
.LBB6_24:                               # %bb.separate
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    lgrl	%r3, cli_extern@GOT
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 100
    cgijlh	%r2, 0, .LBB6_44
# %bb.25:                               # %next.8.i86
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    lgrl	%r3, cli_extern_data@GOT
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 101
    cgijlh	%r2, 0, .LBB6_44
# %bb.26:                               # %next.16.i89
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    lgrl	%r3, cli_indirect@GOT
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 102
    cgijlh	%r2, 0, .LBB6_44
# %bb.27:                               # %next.29.i92.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    lgrl	%r9, cli_options@GOT
.LBB6_28:                               # %next.29.i92
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lgr	%r2, %r7
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_43
# %bb.29:                               # %next.36.i102
                                        #   in Loop: Header=BB6_28 Depth=2
    cli	24(%r9), 0
    la	%r9, 24(%r9)
    lghi	%r6, 0
    jlh	.LBB6_28
    j	.LBB6_44
.LBB6_30:                               # %bb.split.bb.attachedsplitsplit_crit_edge
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r9, %r8
    j	.LBB6_34
.LBB6_31:                               # %bb.attachedsplitsplitsplit
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r9, 1(%r8)
    la	%r8, 1(%r8)
    j	.LBB6_34
.LBB6_32:                               # %next.281.1.bb.attachedsplit_crit_edge
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r9, 2(%r8)
    la	%r8, 2(%r8)
    j	.LBB6_34
.LBB6_33:                               # %next.281.2.bb.attached_crit_edge
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r9, 3(%r8)
    la	%r8, 3(%r8)
.LBB6_34:                               # %bb.attached
                                        #   in Loop: Header=BB6_6 Depth=1
    mvi	0(%r9), 0
    lgr	%r2, %r7
    lgrl	%r3, cli_extern@GOT
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 100
    cgijlh	%r2, 0, .LBB6_37
# %bb.35:                               # %next.8.i
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    lgrl	%r3, cli_extern_data@GOT
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 101
    cgijlh	%r2, 0, .LBB6_37
# %bb.36:                               # %next.16.i
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    lgrl	%r3, cli_indirect@GOT
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 102
    cgije	%r2, 0, .LBB6_38
.LBB6_37:                               # %asmx_cli_lookup.exit.thread
                                        #   in Loop: Header=BB6_6 Depth=1
    mvi	0(%r9), 61
    la	%r7, 1(%r8)
    j	.LBB6_47
.LBB6_38:                               # %next.29.i.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r6, %r9
    lgrl	%r9, cli_options@GOT
.LBB6_39:                               # %next.29.i
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lgr	%r2, %r7
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_41
# %bb.40:                               # %next.36.i
                                        #   in Loop: Header=BB6_39 Depth=2
    cli	24(%r9), 0
    la	%r9, 24(%r9)
    jlh	.LBB6_39
    j	.LBB6_68
.LBB6_41:                               # %asmx_cli_lookup.exit
                                        #   in Loop: Header=BB6_6 Depth=1
    llc	%r0, 16(%r9)
    mvi	0(%r6), 61
    cije	%r0, 0, .LBB6_69
# %bb.42:                               #   in Loop: Header=BB6_6 Depth=1
    llgfr	%r6, %r0
    la	%r7, 1(%r8)
    j	.LBB6_47
.LBB6_43:                               # %bb.found.i96
                                        #   in Loop: Header=BB6_6 Depth=1
    llgc	%r6, 16(%r9)
.LBB6_44:                               # %asmx_cli_lookup.exit108
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r10, 1(%r10)
    clg	%r10, 168(%r15)                 # 8-byte Folded Reload
    lghi	%r8, 0
    jhe	.LBB6_70
# %bb.45:                               # %next.302
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r3, %r10
    msgr	%r3, %r13
    lgr	%r2, %r11
    lgr	%r4, %r13
    lg	%r5, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_elf_word@PLT
    cli	0(%r2), 45
    je	.LBB6_70
# %bb.46:                               # %next.302
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r7, %r2
    cgije	%r6, 0, .LBB6_70
.LBB6_47:                               # %next.322
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r1, %r6
    aghi	%r1, -96
    clgijh	%r1, 6, .LBB6_50
# %bb.48:                               # %next.322
                                        #   in Loop: Header=BB6_6 Depth=1
    sllg	%r1, %r1, 2
    larl	%r2, .LJTI6_0
    agf	%r2, 0(%r1,%r2)
    lgrl	%r8, cli_stop@GOT
    br	%r2
.LBB6_49:                               # %bb.source_signature
                                        #   in Loop: Header=BB6_6 Depth=1
    cghi	%r6, 100
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r3, %r0, 63, 191, 33
    lgr	%r2, %r7
    brasl	%r14, asmx_native_signature_cli@PLT
    j	.LBB6_59
.LBB6_50:                               # %next.350
                                        #   in Loop: Header=BB6_6 Depth=1
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r2, %r7, 32
    srlg	%r3, %r7, 40
    srlg	%r4, %r7, 48
    srlg	%r5, %r7, 56
    stc	%r7, 0(%r12,%r6)
    srl	%r7, 24
    stc	%r5, 7(%r12,%r6)
    stc	%r4, 6(%r12,%r6)
    stc	%r3, 5(%r12,%r6)
    stc	%r2, 4(%r12,%r6)
    stc	%r7, 3(%r12,%r6)
    stc	%r1, 2(%r12,%r6)
    stc	%r0, 1(%r12,%r6)
    j	.LBB6_64
.LBB6_51:                               # %next.52.i.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    lghi	%r6, 0
    lgrl	%r9, cli_architectures@GOT
.LBB6_52:                               # %next.52.i
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lgr	%r2, %r7
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_62
# %bb.53:                               # %next.59.i
                                        #   in Loop: Header=BB6_52 Depth=2
    cli	16(%r9), 0
    la	%r9, 16(%r9)
    la	%r6, 1(%r6)
    lghi	%r8, 0
    jlh	.LBB6_52
    j	.LBB6_70
.LBB6_54:                               # %bb.source_arity
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r3, 64(%r12)
    lgr	%r2, %r7
    brasl	%r14, asmx_literal@PLT
    lghi	%r8, 0
    cgije	%r2, 0, .LBB6_70
# %bb.55:                               # %next.373
                                        #   in Loop: Header=BB6_6 Depth=1
    la	%r1, 64(%r12)
    lrvg	%r0, 0(%r1)
    clgijh	%r0, 8, .LBB6_70
# %bb.56:                               # %next.379
                                        #   in Loop: Header=BB6_6 Depth=1
    mvi	73(%r12), 1
    j	.LBB6_64
.LBB6_57:                               # %bb.source_data
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    brasl	%r14, asmx_native_external_data_cli@PLT
    j	.LBB6_59
.LBB6_58:                               # %bb.indirect_signature
                                        #   in Loop: Header=BB6_6 Depth=1
    lgr	%r2, %r7
    brasl	%r14, asmx_native_indirect_cli@PLT
.LBB6_59:                               # %bb.source_data
                                        #   in Loop: Header=BB6_6 Depth=1
    lg	%r6, 160(%r15)                  # 8-byte Reload
    cije	%r2, 0, .LBB6_12
    j	.LBB6_69
.LBB6_60:                               # %bb.os_runtime
                                        #   in Loop: Header=BB6_6 Depth=1
    lgrl	%r2, cli_system@GOT
    lgr	%r3, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_65
# %bb.61:                               # %bb.system_runtime
                                        #   in Loop: Header=BB6_6 Depth=1
    mvi	74(%r12), 0
    lg	%r6, 160(%r15)                  # 8-byte Reload
    j	.LBB6_12
.LBB6_62:                               # %asmx_cli_architecture.exit
                                        #   in Loop: Header=BB6_6 Depth=1
    cgije	%r6, -1, .LBB6_69
# %bb.63:                               # %next.361
                                        #   in Loop: Header=BB6_6 Depth=1
    stc	%r6, 72(%r12)
.LBB6_64:                               # %bb.next
                                        #   in Loop: Header=BB6_6 Depth=1
    lg	%r6, 160(%r15)                  # 8-byte Reload
    lgrl	%r8, cli_stop@GOT
    j	.LBB6_12
.LBB6_65:                               # %next.408
                                        #   in Loop: Header=BB6_6 Depth=1
    lgrl	%r2, cli_external@GOT
    lgr	%r3, %r7
    brasl	%r14, asmx_streq@PLT
    lg	%r6, 160(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB6_69
# %bb.66:                               # %next.416
                                        #   in Loop: Header=BB6_6 Depth=1
    mvi	74(%r12), 1
    j	.LBB6_12
.LBB6_67:
    lghi	%r8, 1
    j	.LBB6_70
.LBB6_68:                               # %asmx_cli_lookup.exit.thread113
    mvi	0(%r6), 61
.LBB6_69:
    lghi	%r8, 0
.LBB6_70:                               # %common.ret
    lgr	%r2, %r8
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_cli, .Lfunc_end6-asmx_cli
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_51-.LJTI6_0
    .long	.LBB6_54-.LJTI6_0
    .long	.LBB6_49-.LJTI6_0
    .long	.LBB6_60-.LJTI6_0
    .long	.LBB6_49-.LJTI6_0
    .long	.LBB6_57-.LJTI6_0
    .long	.LBB6_58-.LJTI6_0
                                        # -- End function
    .type	cli_options,@object             # @cli_options
    .globl	cli_options
cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	cli_options, 288

    .type	cli_architectures,@object       # @cli_architectures
    .globl	cli_architectures
cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"
    .size	cli_architectures, 273

    .type	cli_help,@object                # @cli_help
    .globl	cli_help
cli_help:
    .asciz	"--help"
    .size	cli_help, 7

    .type	cli_help_short,@object          # @cli_help_short
    .globl	cli_help_short
cli_help_short:
    .asciz	"-h"
    .size	cli_help_short, 3

    .type	cli_version,@object             # @cli_version
    .globl	cli_version
cli_version:
    .asciz	"--version"
    .size	cli_version, 10

    .type	cli_stop,@object                # @cli_stop
    .globl	cli_stop
cli_stop:
    .asciz	"--"
    .size	cli_stop, 3

    .type	cli_clang_default,@object       # @cli_clang_default
    .globl	cli_clang_default
cli_clang_default:
    .asciz	"clang"
    .size	cli_clang_default, 6

    .type	cli_emit_default,@object        # @cli_emit_default
    .globl	cli_emit_default
cli_emit_default:
    .asciz	"asm"
    .size	cli_emit_default, 4

    .type	cli_system,@object              # @cli_system
    .globl	cli_system
cli_system:
    .asciz	"system"
    .size	cli_system, 7

    .type	cli_external,@object            # @cli_external
    .globl	cli_external
cli_external:
    .asciz	"external"
    .size	cli_external, 9

    .type	cli_extern,@object              # @cli_extern
    .globl	cli_extern
cli_extern:
    .asciz	"--extern"
    .size	cli_extern, 9

    .type	cli_extern_data,@object         # @cli_extern_data
    .globl	cli_extern_data
cli_extern_data:
    .asciz	"--extern-data"
    .size	cli_extern_data, 14

    .type	cli_indirect,@object            # @cli_indirect
    .globl	cli_indirect
cli_indirect:
    .asciz	"--indirect"
    .size	cli_indirect, 11

    .type	triple_x86_64,@object           # @triple_x86_64
    .globl	triple_x86_64
triple_x86_64:
    .asciz	"x86_64-linux-gnu"
    .size	triple_x86_64, 17

    .type	triple_aarch64,@object          # @triple_aarch64
    .globl	triple_aarch64
triple_aarch64:
    .asciz	"aarch64-linux-gnu"
    .size	triple_aarch64, 18

    .type	triple_riscv64,@object          # @triple_riscv64
    .globl	triple_riscv64
triple_riscv64:
    .asciz	"riscv64-linux-gnu"
    .size	triple_riscv64, 18

    .type	triple_armv7,@object            # @triple_armv7
    .globl	triple_armv7
triple_armv7:
    .asciz	"armv7-linux-gnueabihf"
    .size	triple_armv7, 22

    .type	triple_thumbv7,@object          # @triple_thumbv7
    .globl	triple_thumbv7
triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"
    .size	triple_thumbv7, 24

    .type	triple_powerpc64le,@object      # @triple_powerpc64le
    .globl	triple_powerpc64le
triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"
    .size	triple_powerpc64le, 22

    .type	triple_powerpc64,@object        # @triple_powerpc64
    .globl	triple_powerpc64
triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"
    .size	triple_powerpc64, 20

    .type	triple_s390x,@object            # @triple_s390x
    .globl	triple_s390x
triple_s390x:
    .asciz	"s390x-linux-gnu"
    .size	triple_s390x, 16

    .type	triple_loongarch64,@object      # @triple_loongarch64
    .globl	triple_loongarch64
triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"
    .size	triple_loongarch64, 22

    .type	triple_i386,@object             # @triple_i386
    .globl	triple_i386
triple_i386:
    .asciz	"i386-linux-gnu"
    .size	triple_i386, 15

    .type	triple_riscv32,@object          # @triple_riscv32
    .globl	triple_riscv32
triple_riscv32:
    .asciz	"riscv32-linux-gnu"
    .size	triple_riscv32, 18

    .type	triple_mips64,@object           # @triple_mips64
    .globl	triple_mips64
triple_mips64:
    .asciz	"mips64-linux-gnuabi64"
    .size	triple_mips64, 22

    .type	triple_mips64el,@object         # @triple_mips64el
    .globl	triple_mips64el
triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"
    .size	triple_mips64el, 24

    .type	triple_mips,@object             # @triple_mips
    .globl	triple_mips
triple_mips:
    .asciz	"mips-linux-gnu"
    .size	triple_mips, 15

    .type	triple_mipsel,@object           # @triple_mipsel
    .globl	triple_mipsel
triple_mipsel:
    .asciz	"mipsel-linux-gnu"
    .size	triple_mipsel, 17

    .type	triple_sparc,@object            # @triple_sparc
    .globl	triple_sparc
triple_sparc:
    .asciz	"sparcv9-linux-gnu"
    .size	triple_sparc, 18

    .type	prefix_powerpc,@object          # @prefix_powerpc
    .globl	prefix_powerpc
prefix_powerpc:
    .asciz	"powerpc64"
    .size	prefix_powerpc, 10

    .type	prefix_mips64,@object           # @prefix_mips64
    .globl	prefix_mips64
prefix_mips64:
    .asciz	"mips64"
    .size	prefix_mips64, 7

    .type	prefix_thumb,@object            # @prefix_thumb
    .globl	prefix_thumb
prefix_thumb:
    .asciz	"thumb"
    .size	prefix_thumb, 6

    .type	prefix_sparc,@object            # @prefix_sparc
    .globl	prefix_sparc
prefix_sparc:
    .asciz	"sparc"
    .size	prefix_sparc, 6

    .type	.Lswitch.table.asmx_target_triple,@object # @switch.table.asmx_target_triple
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_target_triple:
    .quad	triple_x86_64
    .quad	triple_aarch64
    .quad	triple_riscv64
    .quad	triple_armv7
    .quad	triple_thumbv7
    .quad	triple_powerpc64le
    .quad	triple_powerpc64
    .quad	triple_s390x
    .quad	triple_loongarch64
    .quad	triple_i386
    .quad	triple_riscv32
    .quad	triple_mips64
    .quad	triple_mips64el
    .quad	triple_mips
    .quad	triple_mipsel
    .quad	triple_sparc
    .size	.Lswitch.table.asmx_target_triple, 128

    .section	".note.GNU-stack","",@progbits
