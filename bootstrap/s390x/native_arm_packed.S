    .file	"<stdin>"
    .text
    .globl	neon_find                       # -- Begin function neon_find
    .p2align	1
    .type	neon_find,@function
neon_find:                              # @neon_find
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
    cli	0(%r3), 0
    lghi	%r13, 0
    je	.LBB0_5
# %bb.1:                                # %next.6.preheader
    lgr	%r12, %r3
    lgr	%r11, %r4
    lgr	%r10, %r2
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_4
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    agr	%r12, %r11
    cli	0(%r12), 0
    jlh	.LBB0_2
    j	.LBB0_5
.LBB0_4:
    lgr	%r13, %r12
.LBB0_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end0:
    .size	neon_find, .Lfunc_end0-neon_find
    .cfi_endproc
                                        # -- End function
    .globl	neon_character                  # -- Begin function neon_character
    .p2align	1
    .type	neon_character,@function
neon_character:                         # @neon_character
# %bb.0:                                # %entry
    sllg	%r1, %r3, 3
    lrvg	%r1, 0(%r2,%r1)
    llgc	%r2, 0(%r1)
    br	%r14
.Lfunc_end1:
    .size	neon_character, .Lfunc_end1-neon_character
                                        # -- End function
    .globl	neon_arranged_register          # -- Begin function neon_arranged_register
    .p2align	1
    .type	neon_arranged_register,@function
neon_arranged_register:                 # @neon_arranged_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r1, %r2
    cli	0(%r2), 118
    lghi	%r2, 0
    jlh	.LBB2_18
# %bb.1:                                # %next.38
    llc	%r0, 1(%r1)
    la	%r13, 1(%r1)
    la	%r4, 1(%r1)
    la	%r9, 1(%r1)
    cijlh	%r0, 46, .LBB2_5
.LBB2_2:                                # %bb.layout
    lgr	%r11, %r3
    lgrl	%r12, neon_layouts@GOT
    la	%r10, 1(%r4)
.LBB2_3:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_15
# %bb.4:                                # %next.13.i
                                        #   in Loop: Header=BB2_3 Depth=1
    cli	20(%r12), 0
    la	%r12, 20(%r12)
    jlh	.LBB2_3
    j	.LBB2_19
.LBB2_5:                                # %next.47.preheader
    la	%r1, 5(%r1)
.LBB2_6:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    ahi	%r0, -58
    llcr	%r0, %r0
    chi	%r0, 246
    jl	.LBB2_18
# %bb.7:                                # %next.53
                                        #   in Loop: Header=BB2_6 Depth=1
    lgr	%r4, %r1
    llc	%r0, -3(%r1)
    cije	%r0, 46, .LBB2_20
# %bb.8:                                # %next.47.1
                                        #   in Loop: Header=BB2_6 Depth=1
    ahi	%r0, -58
    llcr	%r0, %r0
    chi	%r0, 246
    jl	.LBB2_18
# %bb.9:                                # %next.53.1
                                        #   in Loop: Header=BB2_6 Depth=1
    llc	%r0, -2(%r4)
    cije	%r0, 46, .LBB2_21
# %bb.10:                               # %next.47.2
                                        #   in Loop: Header=BB2_6 Depth=1
    ahi	%r0, -58
    llcr	%r0, %r0
    chi	%r0, 246
    jl	.LBB2_18
# %bb.11:                               # %next.53.2
                                        #   in Loop: Header=BB2_6 Depth=1
    llc	%r0, -1(%r4)
    cije	%r0, 46, .LBB2_22
# %bb.12:                               # %next.47.3
                                        #   in Loop: Header=BB2_6 Depth=1
    ahi	%r0, -58
    llcr	%r0, %r0
    chi	%r0, 246
    jl	.LBB2_18
# %bb.13:                               # %next.53.3
                                        #   in Loop: Header=BB2_6 Depth=1
    llc	%r0, 0(%r4)
    la	%r1, 4(%r4)
    cijlh	%r0, 46, .LBB2_6
# %bb.14:                               # %next.53.3.bb.layout.loopexit_crit_edge
    aghi	%r1, -4
    lgr	%r9, %r4
    lgr	%r4, %r1
    j	.LBB2_2
.LBB2_15:                               # %neon_find.exit
    cgije	%r12, 0, .LBB2_19
# %bb.16:                               # %next.66
    mvi	0(%r9), 0
    lgr	%r2, %r13
    lgr	%r3, %r11
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    mvi	0(%r9), 46
    lghi	%r2, 0
    je	.LBB2_18
# %bb.17:                               # %next.77
    lrvg	%r2, 0(%r11)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 64(%r11)
    srl	%r12, 24
    stc	%r14, 71(%r11)
    stc	%r5, 70(%r11)
    stc	%r4, 69(%r11)
    stc	%r3, 68(%r11)
    stc	%r12, 67(%r11)
    stc	%r1, 66(%r11)
    stc	%r0, 65(%r11)
    brasl	%r14, asmx_arm_fp_name@PLT
.LBB2_18:                               # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB2_19:
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB2_20:                               # %bb.layout.loopexitsplitsplitsplit
    lay	%r9, -3(%r4)
    aghi	%r4, -3
    j	.LBB2_2
.LBB2_21:                               # %next.53.1.bb.layout.loopexitsplitsplit_crit_edge
    lay	%r9, -2(%r4)
    aghi	%r4, -2
    j	.LBB2_2
.LBB2_22:                               # %next.53.2.bb.layout.loopexitsplit_crit_edge
    lay	%r9, -1(%r4)
    aghi	%r4, -1
    j	.LBB2_2
.Lfunc_end2:
    .size	neon_arranged_register, .Lfunc_end2-neon_arranged_register
    .cfi_endproc
                                        # -- End function
    .globl	neon_memory                     # -- Begin function neon_memory
    .p2align	1
    .type	neon_memory,@function
neon_memory:                            # @neon_memory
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
    aghi	%r15, -200
    .cfi_def_cfa_offset 360
    lgr	%r9, %r4
    lgr	%r13, %r3
    lghi	%r11, 0
    cgije	%r5, 8, .LBB3_2
# %bb.1:                                # %entry
    cgijlh	%r5, 6, .LBB3_29
.LBB3_2:                                # %next.102
    lrvg	%r1, 8(%r9)
    llc	%r8, 0(%r1)
    lr	%r3, %r8
    ahi	%r3, -100
    clijh	%r3, 15, .LBB3_29
# %bb.3:                                # %next.102
    lhi	%r0, 1
    sll	%r0, 0(%r3)
    tmll	%r0, 40961
    je	.LBB3_29
# %bb.4:                                # %next.120
    lgr	%r12, %r5
    lgr	%r7, %r2
    la	%r2, 1(%r1)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_29
# %bb.5:                                # %next.129
    lrvg	%r2, 0(%r13)
    brasl	%r14, asmx_arm_fp_name@PLT
    cgije	%r2, 0, .LBB3_29
# %bb.6:                                # %next.136
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB3_29
# %bb.7:                                # %next.144
    lrvg	%r1, 24(%r9)
    cli	0(%r1), 91
    jlh	.LBB3_29
# %bb.8:                                # %next.152
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lrvg	%r2, 32(%r9)
    lghi	%r3, 120
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB3_29
# %bb.9:                                # %next.162
    cgijlh	%r12, 6, .LBB3_11
# %bb.10:
    lgr	%r0, %r12
    lgrl	%r10, neon_zero@GOT
    j	.LBB3_13
.LBB3_11:                               # %next.165
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lghi	%r3, 5
    lgr	%r2, %r9
    brasl	%r14, neon_character@PLT
    cgijlh	%r2, 44, .LBB3_29
# %bb.12:                               # %next.173
    lrvg	%r1, 48(%r9)
    cli	0(%r1), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r10, %r0, 63, 191, 33
    agr	%r10, %r1
    lgr	%r2, %r10
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lg	%r2, 184(%r15)                  # 8-byte Reload
    lgr	%r0, %r12
    je	.LBB3_29
.LBB3_13:                               # %bb.close
    sllg	%r1, %r0, 3
    lrvg	%r1, -8(%r1,%r9)
    cli	0(%r1), 93
    jlh	.LBB3_29
# %bb.14:                               # %next.200
    cijlh	%r8, 113, .LBB3_17
# %bb.15:                               # %bb.packed
    lgr	%r1, %r7
    cgije	%r6, 0, .LBB3_24
# %bb.16:                               # %next.249
    lgr	%r11, %r2
    lgr	%r12, %r6
    lghi	%r5, 0
    lgr	%r2, %r1
    lgr	%r3, %r13
    lg	%r9, 192(%r15)                  # 8-byte Reload
    lgr	%r4, %r9
    brasl	%r14, asmx_arm_vector_low@PLT
    lgrl	%r4, neon_store@GOT
    lgr	%r1, %r2
    j	.LBB3_25
.LBB3_17:                               # %next.202
    lgr	%r1, %r7
    cijlh	%r8, 115, .LBB3_19
# %bb.18:
    lgrl	%r3, neon_scalar_load_word@GOT
    lgrl	%r4, neon_scalar_store_word@GOT
    j	.LBB3_20
.LBB3_19:                               # %next.202
    lgrl	%r3, neon_scalar_load_wide@GOT
    lgrl	%r4, neon_scalar_store_wide@GOT
.LBB3_20:                               # %next.202
    lg	%r0, 192(%r15)                  # 8-byte Reload
    cgije	%r6, 0, .LBB3_22
# %bb.21:                               # %next.202
    lgr	%r3, %r4
.LBB3_22:                               # %next.202
    lr	%r4, %r0
    srl	%r4, 8
    lr	%r5, %r0
    srl	%r5, 16
    srlg	%r14, %r0, 32
    srlg	%r12, %r0, 40
    srlg	%r11, %r0, 48
    srlg	%r9, %r0, 56
    stc	%r0, 8(%r13)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 24
    stc	%r9, 15(%r13)
    stc	%r11, 14(%r13)
    stc	%r12, 13(%r13)
    stc	%r14, 12(%r13)
    stc	%r0, 11(%r13)
    stc	%r5, 10(%r13)
    stc	%r4, 9(%r13)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r4, %r2
    srl	%r4, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r12, %r2, 48
    srlg	%r11, %r2, 56
    stc	%r2, 16(%r13)
    srl	%r2, 24
    stc	%r11, 23(%r13)
    stc	%r12, 22(%r13)
    stc	%r14, 21(%r13)
    stc	%r5, 20(%r13)
    stc	%r2, 19(%r13)
    stc	%r4, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r4, %r10, 32
    srlg	%r5, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r12, %r10, 56
    stc	%r10, 24(%r13)
    srl	%r10, 24
    stc	%r12, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r10, 27(%r13)
    stc	%r2, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r2, %r1
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r11, 1
    cgijlh	%r6, 0, .LBB3_29
# %bb.23:                               # %next.237
    lghi	%r5, 2
    j	.LBB3_28
.LBB3_24:
    lgr	%r12, %r6
    lgrl	%r4, neon_load@GOT
    lgr	%r9, %r10
    lgr	%r10, %r2
    lg	%r11, 192(%r15)                 # 8-byte Reload
.LBB3_25:                               # %bb.exchange
    lgrl	%r5, neon_qword@GOT
    stg	%r9, 168(%r15)
    stg	%r10, 160(%r15)
    mvghi	176(%r15), 0
    lgr	%r10, %r1
    lgr	%r2, %r1
    lgr	%r3, %r13
    lgr	%r6, %r11
    brasl	%r14, asmx_expand_native_vector@PLT
    cghi	%r2, 0
    ipm	%r0
    afi	%r0, 1879048192
    risbg	%r11, %r0, 63, 191, 33
    cgijlh	%r12, 0, .LBB3_29
# %bb.26:                               # %bb.exchange
    cgije	%r2, 0, .LBB3_29
# %bb.27:                               # %next.296
    lgr	%r2, %r10
    brasl	%r14, strlen@PLT
    la	%r2, 0(%r2,%r10)
    lghi	%r5, 1
    lghi	%r11, 1
.LBB3_28:                               # %common.ret
    lgr	%r3, %r13
    lg	%r4, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_vector_low@PLT
.LBB3_29:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.Lfunc_end3:
    .size	neon_memory, .Lfunc_end3-neon_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_packed           # -- Begin function asmx_lower_arm_packed
    .p2align	1
    .type	asmx_lower_arm_packed,@function
asmx_lower_arm_packed:                  # @asmx_lower_arm_packed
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
    aghi	%r15, -200
    .cfi_def_cfa_offset 360
    lghi	%r12, 0
    clgijhe	%r5, 4, .LBB4_2
.LBB4_1:                                # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB4_2:                                # %next.320
    lgr	%r10, %r5
    lgr	%r11, %r2
    lgr	%r13, %r3
    lgr	%r9, %r4
    lrvg	%r7, 0(%r4)
    lgrl	%r3, neon_ldr@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_4
# %bb.3:                                # %bb.load
    lghi	%r6, 0
    j	.LBB4_6
.LBB4_4:                                # %next.330
    lgrl	%r3, neon_str@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_7
# %bb.5:                                # %bb.store
    lghi	%r6, 1
.LBB4_6:                                # %bb.load
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r10
    brasl	%r14, neon_memory@PLT
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB4_7:                                # %next.6.i.preheader
    lgrl	%r8, neon_codes@GOT
.LBB4_8:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_10
# %bb.9:                                # %next.13.i
                                        #   in Loop: Header=BB4_8 Depth=1
    cli	10(%r8), 0
    la	%r8, 10(%r8)
    jlh	.LBB4_8
    j	.LBB4_1
.LBB4_10:                               # %neon_find.exit
    cgije	%r8, 0, .LBB4_1
# %bb.11:                               # %next.347
    llgc	%r7, 9(%r8)
    tmll	%r7, 6
    lghi	%r0, 6
    je	.LBB4_13
# %bb.12:                               # %next.347
    lghi	%r0, 4
.LBB4_13:                               # %next.347
    cgrjlh	%r10, %r0, .LBB4_1
# %bb.14:                               # %next.369
    lgr	%r1, %r9
    lrvg	%r2, 16(%r9)
    cli	0(%r2), 44
    jlh	.LBB4_1
# %bb.15:                               # %next.377
    lgr	%r3, %r13
    lrvg	%r2, 8(%r1)
    llgc	%r8, 8(%r8)
    brasl	%r14, neon_arranged_register@PLT
    cgije	%r2, 0, .LBB4_1
# %bb.16:                               # %next.386
    lgr	%r6, %r2
    lrvg	%r2, 24(%r9)
    lgr	%r3, %r13
    lrvg	%r10, 64(%r13)
    brasl	%r14, neon_arranged_register@PLT
    cgije	%r2, 0, .LBB4_1
# %bb.17:                               # %next.397
    lrvg	%r0, 64(%r13)
    cgrjlh	%r0, %r10, .LBB4_1
# %bb.18:                               # %next.404
    lgr	%r4, %r13
    tmll	%r7, 6
    lgr	%r5, %r2
    je	.LBB4_22
.LBB4_19:                               # %bb.evaluate
    cijlh	%r8, 5, .LBB4_25
# %bb.20:                               # %bb.evaluate
    cgrjlh	%r2, %r5, .LBB4_25
# %bb.21:                               # %bb.zero
    lgrl	%r3, neon_clear_both@GOT
    lgr	%r2, %r11
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    lghi	%r12, 1
    j	.LBB4_1
.LBB4_22:                               # %next.407
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lghi	%r3, 4
    lgr	%r2, %r9
    brasl	%r14, neon_character@PLT
    cgijlh	%r2, 44, .LBB4_1
# %bb.23:                               # %next.415
    lrvg	%r2, 40(%r9)
    lgr	%r3, %r13
    brasl	%r14, neon_arranged_register@PLT
    cgije	%r2, 0, .LBB4_1
# %bb.24:                               # %next.424
    lgr	%r5, %r2
    lgr	%r4, %r13
    lrvg	%r0, 64(%r13)
    lg	%r2, 192(%r15)                  # 8-byte Reload
    cgrjlh	%r0, %r10, .LBB4_1
    j	.LBB4_19
.LBB4_25:                               # %next.441
    tmll	%r7, 1
    lghi	%r1, 4
    lgr	%r0, %r11
    je	.LBB4_27
# %bb.26:                               # %next.441
    lghi	%r1, 12
.LBB4_27:                               # %next.441
    sllg	%r11, %r8, 3
    tmll	%r7, 8
    larl	%r3, neon_portable@GOT
    stg	%r2, 192(%r15)                  # 8-byte Spill
    jne	.LBB4_29
# %bb.28:
    lgr	%r9, %r2
    stg	%r5, 184(%r15)                  # 8-byte Spill
    j	.LBB4_30
.LBB4_29:                               # %next.441
    lgr	%r9, %r5
    stg	%r2, 184(%r15)                  # 8-byte Spill
.LBB4_30:                               # %next.441
    lgr	%r8, %r5
    risbg	%r7, %r7, 62, 190, 0
    ag	%r11, 0(%r3)
    agr	%r10, %r1
    lghi	%r5, 0
    lghi	%r12, 0
    lgr	%r2, %r0
    lgr	%r3, %r4
    lgr	%r4, %r9
    brasl	%r14, asmx_arm_vector_low@PLT
    cg	%r8, 192(%r15)                  # 8-byte Folded Reload
    lgr	%r8, %r2
    je	.LBB4_32
# %bb.31:                               # %next.470
    lghi	%r5, 0
    lgr	%r2, %r8
    lgr	%r3, %r13
    lg	%r4, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_vector_low@PLT
    lgr	%r8, %r2
.LBB4_32:                               # %bb.expand
    stg	%r7, 176(%r15)
    mvc	168(8,%r15), 184(%r15)          # 8-byte Folded Reload
    stg	%r9, 160(%r15)
    lgr	%r2, %r8
    lgr	%r3, %r13
    lgr	%r4, %r11
    lgr	%r5, %r10
    brasl	%r14, asmx_expand_native_vector@PLT
    cgije	%r2, 0, .LBB4_1
# %bb.33:                               # %next.497
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    la	%r2, 0(%r2,%r8)
    lghi	%r5, 1
    lghi	%r12, 1
    lgr	%r3, %r13
    lgr	%r4, %r6
    brasl	%r14, asmx_arm_vector_low@PLT
    j	.LBB4_1
.Lfunc_end4:
    .size	asmx_lower_arm_packed, .Lfunc_end4-asmx_lower_arm_packed
    .cfi_endproc
                                        # -- End function
    .type	neon_codes,@object              # @neon_codes
    .section	.rodata,"a",@progbits
    .globl	neon_codes
neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"
    .size	neon_codes, 171

    .type	neon_portable,@object           # @neon_portable
    .globl	neon_portable
neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"
    .size	neon_portable, 88

    .type	neon_layouts,@object            # @neon_layouts
    .globl	neon_layouts
neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"
    .size	neon_layouts, 161

    .type	neon_ldr,@object                # @neon_ldr
    .globl	neon_ldr
neon_ldr:
    .asciz	"ldr"
    .size	neon_ldr, 4

    .type	neon_str,@object                # @neon_str
    .globl	neon_str
neon_str:
    .asciz	"str"
    .size	neon_str, 4

    .type	neon_load,@object               # @neon_load
    .globl	neon_load
neon_load:
    .asciz	"vload"
    .size	neon_load, 6

    .type	neon_store,@object              # @neon_store
    .globl	neon_store
neon_store:
    .asciz	"vstore"
    .size	neon_store, 7

    .type	neon_qword,@object              # @neon_qword
    .globl	neon_qword
neon_qword:
    .asciz	"i64x2"
    .size	neon_qword, 6

    .type	neon_zero,@object               # @neon_zero
    .globl	neon_zero
neon_zero:
    .asciz	"0"
    .size	neon_zero, 2

    .type	neon_scalar_load_word,@object   # @neon_scalar_load_word
    .globl	neon_scalar_load_word
neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"
    .size	neon_scalar_load_word, 23

    .type	neon_scalar_load_wide,@object   # @neon_scalar_load_wide
    .globl	neon_scalar_load_wide
neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"
    .size	neon_scalar_load_wide, 23

    .type	neon_scalar_store_word,@object  # @neon_scalar_store_word
    .globl	neon_scalar_store_word
neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"
    .size	neon_scalar_store_word, 24

    .type	neon_scalar_store_wide,@object  # @neon_scalar_store_wide
    .globl	neon_scalar_store_wide
neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"
    .size	neon_scalar_store_wide, 24

    .type	neon_clear_both,@object         # @neon_clear_both
    .globl	neon_clear_both
neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"
    .size	neon_clear_both, 40

    .section	".note.GNU-stack","",@progbits
