    .file	"<stdin>"
    .text
    .globl	flag_operand_width              # -- Begin function flag_operand_width
    .p2align	1
    .type	flag_operand_width,@function
flag_operand_width:                     # @flag_operand_width
# %bb.0:                                # %entry
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -119
    llcr	%r1, %r1
    cijl	%r1, 2, .LBB0_2
# %bb.1:                                # %entry
    lhi	%r0, 0
.LBB0_2:                                # %entry
    llgcr	%r2, %r0
    br	%r14
.Lfunc_end0:
    .size	flag_operand_width, .Lfunc_end0-flag_operand_width
                                        # -- End function
    .globl	flag_arithmetic_ir              # -- Begin function flag_arithmetic_ir
    .p2align	1
    .type	flag_arithmetic_ir,@function
flag_arithmetic_ir:                     # @flag_arithmetic_ir
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r7, %r15, 56(%r15)
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lg	%r8, 328(%r15)
    lgr	%r0, %r2
    sllg	%r1, %r8, 1
    la	%r1, 4(%r1)
    lghi	%r2, 0
    cgrjlh	%r5, %r1, .LBB1_32
# %bb.1:                                # %next.29
    lrvg	%r12, 8(%r4)
    lb	%r1, 0(%r12)
    lr	%r5, %r1
    ahi	%r5, -119
    llcr	%r5, %r5
    cijl	%r5, 2, .LBB1_3
# %bb.2:                                # %next.29
    lhi	%r1, 0
.LBB1_3:                                # %next.29
    tmll	%r1, 255
    je	.LBB1_32
# %bb.4:                                # %next.40
    lrvg	%r5, 16(%r4)
    cli	0(%r5), 44
    jlh	.LBB1_32
# %bb.5:                                # %next.48
    sllg	%r10, %r8, 4
    lrvg	%r5, 16(%r10,%r4)
    cli	0(%r5), 44
    jlh	.LBB1_32
# %bb.6:                                # %next.59
    lgr	%r7, %r0
    lgr	%r13, %r4
    lrvg	%r2, 8(%r10,%r4)
    llgcr	%r11, %r1
    lghi	%r5, 2
    lgr	%r4, %r3
    lgr	%r3, %r11
    stg	%r4, 160(%r15)                  # 8-byte Spill
    brasl	%r14, asmx_risc_operand@PLT
    cgije	%r2, 0, .LBB1_10
# %bb.7:                                # %next.72
    lgr	%r9, %r2
    lrvg	%r2, 24(%r10,%r13)
    lghi	%r5, 2
    lgr	%r3, %r11
    lg	%r4, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_risc_operand@PLT
    ltgr	%r10, %r2
    lghi	%r2, 0
    je	.LBB1_32
# %bb.8:                                # %next.87
    cgije	%r8, 0, .LBB1_11
# %bb.9:                                # %next.89
    lgr	%r2, %r12
    lgr	%r3, %r11
    lg	%r4, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_register@PLT
    ltgr	%r12, %r2
    lgr	%r2, %r7
    jlh	.LBB1_12
.LBB1_10:
    lghi	%r2, 0
    lmg	%r7, %r15, 224(%r15)
    br	%r14
.LBB1_11:
    lghi	%r12, 0
    lgr	%r2, %r7
.LBB1_12:                               # %bb.inputs
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r3, %r9
    srl	%r3, 16
    srlg	%r4, %r9, 32
    srlg	%r5, %r9, 40
    srlg	%r14, %r9, 48
    srlg	%r13, %r9, 56
    lg	%r1, 160(%r15)                  # 8-byte Reload
    stc	%r9, 8(%r1)
    srl	%r9, 24
    stc	%r13, 15(%r1)
    stc	%r14, 14(%r1)
    stc	%r5, 13(%r1)
    stc	%r4, 12(%r1)
    stc	%r9, 11(%r1)
    stc	%r3, 10(%r1)
    stc	%r0, 9(%r1)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r3, %r10
    srl	%r3, 16
    srlg	%r4, %r10, 32
    srlg	%r5, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r13, %r10, 56
    stc	%r10, 16(%r1)
    srl	%r10, 24
    stc	%r13, 23(%r1)
    stc	%r14, 22(%r1)
    stc	%r5, 21(%r1)
    stc	%r4, 20(%r1)
    stc	%r10, 19(%r1)
    stc	%r3, 18(%r1)
    chi	%r11, 119
    stc	%r0, 17(%r1)
    jlh	.LBB1_14
# %bb.13:
    lgrl	%r3, flag_inputs32@GOT
    j	.LBB1_15
.LBB1_14:                               # %bb.inputs
    lgrl	%r3, flag_inputs64@GOT
.LBB1_15:                               # %bb.inputs
    jlh	.LBB1_17
# %bb.16:
    lgrl	%r11, flag_width32@GOT
    lhi	%r10, 31
    j	.LBB1_18
.LBB1_17:                               # %bb.inputs
    lgrl	%r11, flag_width64@GOT
    lhi	%r10, 63
.LBB1_18:                               # %bb.inputs
    lghi	%r5, 0
    lg	%r4, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    cgijlh	%r6, 1, .LBB1_20
# %bb.19:
    lgrl	%r0, flag_add@GOT
    j	.LBB1_21
.LBB1_20:                               # %bb.inputs
    lgrl	%r0, flag_sub@GOT
.LBB1_21:                               # %bb.inputs
    lg	%r4, 160(%r15)                  # 8-byte Reload
    cgijlh	%r6, 2, .LBB1_23
# %bb.22:
    lgrl	%r0, flag_and@GOT
.LBB1_23:                               # %bb.inputs
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    lr	%r5, %r0
    srl	%r5, 24
    srlg	%r14, %r0, 32
    srlg	%r13, %r0, 40
    srlg	%r9, %r0, 48
    srlg	%r7, %r0, 56
    stc	%r7, 7(%r4)
    stc	%r9, 6(%r4)
    stc	%r13, 5(%r4)
    stc	%r14, 4(%r4)
    stc	%r5, 3(%r4)
    stc	%r3, 2(%r4)
    stc	%r1, 1(%r4)
    stc	%r0, 0(%r4)
    lgrl	%r3, flag_calculate@GOT
    stc	%r10, 24(%r4)
    mvhi	25(%r4), 0
    mvhhi	29(%r4), 0
    mvi	31(%r4), 0
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    cgijlh	%r6, 2, .LBB1_25
# %bb.24:                               # %bb.logical_flags
    lgrl	%r3, flag_no_overflow@GOT
    lghi	%r5, 0
    lg	%r4, 160(%r15)                  # 8-byte Reload
    j	.LBB1_29
.LBB1_25:                               # %next.161
    lgrl	%r3, flag_arithmetic@GOT
    lghi	%r5, 0
    lg	%r4, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    cgijlh	%r6, 1, .LBB1_27
# %bb.26:
    lgrl	%r3, flag_addition@GOT
    j	.LBB1_28
.LBB1_27:                               # %next.161
    lgrl	%r3, flag_subtraction@GOT
.LBB1_28:                               # %next.161
    lghi	%r5, 0
    lg	%r11, 160(%r15)                 # 8-byte Reload
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, flag_overflow@GOT
    lghi	%r5, 0
    lgr	%r4, %r11
.LBB1_29:                               # %bb.write_register
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cgije	%r8, 0, .LBB1_32
# %bb.30:                               # %next.204
    cli	0(%r12), 48
    je	.LBB1_32
# %bb.31:                               # %next.210
    lgrl	%r3, flag_assign@GOT
    lgr	%r2, %r0
    lg	%r4, 160(%r15)                  # 8-byte Reload
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
.LBB1_32:                               # %common.ret
    lmg	%r7, %r15, 224(%r15)
    br	%r14
.Lfunc_end1:
    .size	flag_arithmetic_ir, .Lfunc_end1-flag_arithmetic_ir
    .cfi_endproc
                                        # -- End function
    .globl	flag_fp_ir                      # -- Begin function flag_fp_ir
    .p2align	1
    .type	flag_fp_ir,@function
flag_fp_ir:                             # @flag_fp_ir
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r7, %r15, 56(%r15)
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lghi	%r12, 0
    cgijlh	%r5, 4, .LBB2_12
# %bb.1:                                # %next.230
    lgr	%r11, %r4
    lgr	%r13, %r3
    lgr	%r9, %r2
    lrvg	%r2, 8(%r4)
    llc	%r8, 0(%r2)
    lghi	%r10, 4
    cije	%r8, 115, .LBB2_3
# %bb.2:                                # %next.230
    lghi	%r10, 5
.LBB2_3:                                # %next.230
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_float_register@PLT
    cgije	%r2, 0, .LBB2_12
# %bb.4:                                # %next.247
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 44
    jlh	.LBB2_12
# %bb.5:                                # %next.255
    lgr	%r7, %r2
    lrvg	%r11, 24(%r11)
    lgrl	%r3, flag_zero_float@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_7
# %bb.6:
    lgrl	%r2, flag_zero_bits@GOT
    j	.LBB2_8
.LBB2_7:                                # %next.265
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_float_register@PLT
    cgije	%r2, 0, .LBB2_12
.LBB2_8:                                # %bb.emit
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r3, %r7, 32
    srlg	%r4, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    stc	%r7, 8(%r13)
    srl	%r7, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r7, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 16(%r13)
    srl	%r2, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r2, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    cijlh	%r8, 115, .LBB2_10
# %bb.9:
    lgrl	%r5, flag_float32@GOT
    j	.LBB2_11
.LBB2_10:                               # %bb.emit
    lgrl	%r5, flag_float64@GOT
.LBB2_11:                               # %bb.emit
    lgr	%r2, %r9
    lgrl	%r3, flag_fp_compare@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r12, 1
.LBB2_12:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end2:
    .size	flag_fp_ir, .Lfunc_end2-flag_fp_ir
    .cfi_endproc
                                        # -- End function
    .globl	flag_condition                  # -- Begin function flag_condition
    .p2align	1
    .type	flag_condition,@function
flag_condition:                         # @flag_condition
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
    lgrl	%r11, arm_conditions@GOT
    lgr	%r10, %r4
    lgr	%r13, %r3
    lgr	%r12, %r2
.LBB3_1:                                # %next.307
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_4
# %bb.2:                                # %next.314
                                        #   in Loop: Header=BB3_1 Depth=1
    cli	4(%r11), 0
    la	%r11, 4(%r11)
    jlh	.LBB3_1
.LBB3_3:
    lghi	%r2, 0
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB3_4:                                # %bb.found
    llgc	%r11, 3(%r11)
    aghi	%r11, -1
    srlg	%r0, %r11, 1
    cgijh	%r0, 6, .LBB3_3
# %bb.5:                                # %bb.found
    sllg	%r1, %r0, 2
    larl	%r2, .LJTI3_0
    agf	%r2, 0(%r1,%r2)
    lgrl	%r3, flag_condition_z@GOT
    br	%r2
.LBB3_6:                                # %bb.c
    lgrl	%r3, flag_condition_c@GOT
    j	.LBB3_12
.LBB3_7:                                # %bb.hi
    lgrl	%r3, flag_condition_hi@GOT
    j	.LBB3_12
.LBB3_8:                                # %bb.n
    lgrl	%r3, flag_condition_n@GOT
    j	.LBB3_12
.LBB3_9:                                # %bb.v
    lgrl	%r3, flag_condition_v@GOT
    j	.LBB3_12
.LBB3_10:                               # %bb.ge
    lgrl	%r3, flag_condition_ge@GOT
    j	.LBB3_12
.LBB3_11:                               # %bb.gt
    lgrl	%r3, flag_condition_gt@GOT
.LBB3_12:                               # %bb.emit
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    tmll	%r11, 1
    jne	.LBB3_14
# %bb.13:                               # %common.ret
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB3_14:                               # %next.342
    lgrl	%r3, flag_condition_invert@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r10, %r15, 240(%r15)
    jg	asmx_render@PLT
.Lfunc_end3:
    .size	flag_condition, .Lfunc_end3-flag_condition
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_12-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_8-.LJTI3_0
    .long	.LBB3_9-.LJTI3_0
    .long	.LBB3_7-.LJTI3_0
    .long	.LBB3_10-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
                                        # -- End function
    .text
    .globl	asmx_lower_arm_flags            # -- Begin function asmx_lower_arm_flags
    .p2align	1
    .type	asmx_lower_arm_flags,@function
asmx_lower_arm_flags:                   # @asmx_lower_arm_flags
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lgr	%r12, %r4
    lrvg	%r8, 0(%r4)
    lgrl	%r0, flag_cmp@GOT
    lgr	%r9, %r5
    lgr	%r13, %r3
    lgr	%r11, %r2
    lgr	%r2, %r8
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_2
# %bb.1:
    lghi	%r10, 0
    j	.LBB4_3
.LBB4_2:                                # %next.368
    lgrl	%r3, flag_subs@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r10, 1
    cgije	%r2, 0, .LBB4_5
.LBB4_3:                                # %bb.arithmetic
    lghi	%r6, 0
.LBB4_4:                                # %bb.arithmetic
    stg	%r10, 160(%r15)
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r12
    lgr	%r5, %r9
    brasl	%r14, flag_arithmetic_ir@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB4_5:                                # %next.376
    lgrl	%r3, flag_cmn@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 1
    cgije	%r2, 0, .LBB4_7
.LBB4_6:
    lghi	%r10, 0
    j	.LBB4_4
.LBB4_7:                                # %next.384
    lgrl	%r3, flag_adds@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_4
# %bb.8:                                # %next.392
    lgrl	%r3, flag_tst@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r6, 2
    cgijlh	%r2, 0, .LBB4_6
# %bb.9:                                # %next.400
    lgrl	%r3, flag_ands@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_4
# %bb.10:                               # %next.408
    lgrl	%r3, flag_fcmp@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_12
# %bb.11:                               # %next.416
    lgrl	%r3, flag_fcmpe@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_13
.LBB4_12:                               # %bb.fp_compare
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r12
    lgr	%r5, %r9
    lmg	%r6, %r15, 216(%r15)
    jg	flag_fp_ir@PLT
.LBB4_13:                               # %next.424
    llh	%r0, 0(%r8)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 11874
    jlh	.LBB4_19
# %bb.14:                               # %bb.branch_on_condition
    lghi	%r10, 0
    cgijlh	%r9, 2, .LBB4_42
# %bb.15:                               # %next.484
    lrvg	%r2, 8(%r12)
    brasl	%r14, asmx_native_label@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.16:                               # %next.491
    lgr	%r12, %r2
    la	%r4, 2(%r8)
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, flag_condition@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.17:                               # %next.502
    lgrl	%r3, flag_ir_jump@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
.LBB4_18:                               # %common.ret
    brasl	%r14, asmx_render@PLT
    lghi	%r10, 1
    j	.LBB4_42
.LBB4_19:                               # %next.430
    lgrl	%r3, flag_cset@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    ltgr	%r7, %r2
    jlh	.LBB4_21
# %bb.20:                               # %next.438
    lgrl	%r3, flag_csetm@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_28
.LBB4_21:                               # %bb.set
    lghi	%r10, 0
    cgijlh	%r9, 4, .LBB4_42
# %bb.22:                               # %next.517
    lrvg	%r1, 16(%r12)
    cli	0(%r1), 44
    jlh	.LBB4_42
# %bb.23:                               # %next.525
    lrvg	%r2, 8(%r12)
    lb	%r8, 0(%r2)
    lr	%r0, %r8
    ahi	%r0, -121
    llcr	%r0, %r0
    chi	%r0, 254
    jl	.LBB4_42
# %bb.24:                               # %next.532
    llgcr	%r3, %r8
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.25:                               # %next.541
    lgr	%r9, %r2
    lrvg	%r4, 24(%r12)
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, flag_condition@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.26:                               # %next.552
    cgije	%r7, 0, .LBB4_43
# %bb.27:                               # %bb.set_bit
    lgrl	%r3, flag_ir_set@GOT
    lgr	%r4, %r13
    lgr	%r5, %r9
    j	.LBB4_18
.LBB4_28:                               # %next.446
    lgrl	%r3, flag_csel@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r10, 0
    cgije	%r2, 0, .LBB4_42
# %bb.29:                               # %next.446
    cgijlh	%r9, 8, .LBB4_42
# %bb.30:                               # %next.591
    lrvg	%r1, 16(%r12)
    cli	0(%r1), 44
    jlh	.LBB4_42
# %bb.31:                               # %next.607
    lrvg	%r1, 32(%r12)
    cli	0(%r1), 44
    jlh	.LBB4_42
# %bb.32:                               # %next.607
    lrvg	%r1, 48(%r12)
    lb	%r0, 0(%r1)
    llcr	%r0, %r0
    cijlh	%r0, 44, .LBB4_42
# %bb.33:                               # %next.615
    lrvg	%r2, 8(%r12)
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -119
    llcr	%r1, %r1
    cijl	%r1, 2, .LBB4_35
# %bb.34:                               # %next.615
    lhi	%r0, 0
.LBB4_35:                               # %next.615
    tmll	%r0, 255
    je	.LBB4_42
# %bb.36:                               # %next.622
    llgcr	%r8, %r0
    lgr	%r3, %r8
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.37:                               # %next.631
    lgr	%r9, %r2
    lrvg	%r2, 24(%r12)
    lghi	%r5, 2
    lgr	%r3, %r8
    lgr	%r4, %r13
    brasl	%r14, asmx_risc_operand@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.38:                               # %next.643
    lgr	%r6, %r2
    lrvg	%r2, 40(%r12)
    lghi	%r5, 2
    lgr	%r3, %r8
    lgr	%r4, %r13
    brasl	%r14, asmx_risc_operand@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.39:                               # %next.655
    lgr	%r7, %r2
    lrvg	%r4, 56(%r12)
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, flag_condition@PLT
    cgije	%r2, 0, .LBB4_42
# %bb.40:                               # %next.666
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 8(%r13)
    lr	%r12, %r9
    srl	%r12, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r12, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r3, %r6, 32
    srlg	%r4, %r6, 40
    srlg	%r5, %r6, 48
    srlg	%r14, %r6, 56
    stc	%r6, 16(%r13)
    srl	%r6, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r6, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r3, %r7, 32
    srlg	%r4, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    stc	%r7, 24(%r13)
    srl	%r7, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    lgrl	%r3, flag_ir_select@GOT
    stc	%r7, 27(%r13)
    stc	%r1, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r10, 1
    cijlh	%r8, 119, .LBB4_42
# %bb.41:                               # %next.688
    lgrl	%r3, flag_ir_narrow@GOT
    lgr	%r4, %r13
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
.LBB4_42:                               # %common.ret
    lgr	%r2, %r10
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB4_43:                               # %next.554
    llcr	%r0, %r8
    cijlh	%r0, 119, .LBB4_45
# %bb.44:
    lgrl	%r5, flag_width32@GOT
    j	.LBB4_46
.LBB4_45:                               # %next.554
    lgrl	%r5, flag_width64@GOT
.LBB4_46:                               # %next.554
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r4, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r14, %r9, 48
    srlg	%r12, %r9, 56
    stc	%r9, 8(%r13)
    srl	%r9, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r3, 13(%r13)
    lgrl	%r3, flag_ir_set_mask@GOT
    stc	%r4, 12(%r13)
    stc	%r9, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lgr	%r4, %r13
    j	.LBB4_18
.Lfunc_end4:
    .size	asmx_lower_arm_flags, .Lfunc_end4-asmx_lower_arm_flags
    .cfi_endproc
                                        # -- End function
    .type	arm_conditions,@object          # @arm_conditions
    .section	.rodata,"a",@progbits
    .globl	arm_conditions
arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"
    .size	arm_conditions, 65

    .type	flag_cmp,@object                # @flag_cmp
    .globl	flag_cmp
flag_cmp:
    .asciz	"cmp"
    .size	flag_cmp, 4

    .type	flag_cmn,@object                # @flag_cmn
    .globl	flag_cmn
flag_cmn:
    .asciz	"cmn"
    .size	flag_cmn, 4

    .type	flag_tst,@object                # @flag_tst
    .globl	flag_tst
flag_tst:
    .asciz	"tst"
    .size	flag_tst, 4

    .type	flag_subs,@object               # @flag_subs
    .globl	flag_subs
flag_subs:
    .asciz	"subs"
    .size	flag_subs, 5

    .type	flag_adds,@object               # @flag_adds
    .globl	flag_adds
flag_adds:
    .asciz	"adds"
    .size	flag_adds, 5

    .type	flag_ands,@object               # @flag_ands
    .globl	flag_ands
flag_ands:
    .asciz	"ands"
    .size	flag_ands, 5

    .type	flag_cset,@object               # @flag_cset
    .globl	flag_cset
flag_cset:
    .asciz	"cset"
    .size	flag_cset, 5

    .type	flag_csetm,@object              # @flag_csetm
    .globl	flag_csetm
flag_csetm:
    .asciz	"csetm"
    .size	flag_csetm, 6

    .type	flag_csel,@object               # @flag_csel
    .globl	flag_csel
flag_csel:
    .asciz	"csel"
    .size	flag_csel, 5

    .type	flag_fcmp,@object               # @flag_fcmp
    .globl	flag_fcmp
flag_fcmp:
    .asciz	"fcmp"
    .size	flag_fcmp, 5

    .type	flag_fcmpe,@object              # @flag_fcmpe
    .globl	flag_fcmpe
flag_fcmpe:
    .asciz	"fcmpe"
    .size	flag_fcmpe, 6

    .type	flag_zero_float,@object         # @flag_zero_float
    .globl	flag_zero_float
flag_zero_float:
    .asciz	"#0.0"
    .size	flag_zero_float, 5

    .type	flag_zero_bits,@object          # @flag_zero_bits
    .globl	flag_zero_bits
flag_zero_bits:
    .asciz	"0"
    .size	flag_zero_bits, 2

    .type	flag_float32,@object            # @flag_float32
    .globl	flag_float32
flag_float32:
    .asciz	".f32"
    .size	flag_float32, 5

    .type	flag_float64,@object            # @flag_float64
    .globl	flag_float64
flag_float64:
    .asciz	".f64"
    .size	flag_float64, 5

    .type	flag_inputs64,@object           # @flag_inputs64
    .globl	flag_inputs64
flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"
    .size	flag_inputs64, 51

    .type	flag_inputs32,@object           # @flag_inputs32
    .globl	flag_inputs32
flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"
    .size	flag_inputs32, 55

    .type	flag_sub,@object                # @flag_sub
    .globl	flag_sub
flag_sub:
    .asciz	"sub"
    .size	flag_sub, 4

    .type	flag_add,@object                # @flag_add
    .globl	flag_add
flag_add:
    .asciz	"add"
    .size	flag_add, 4

    .type	flag_and,@object                # @flag_and
    .globl	flag_and
flag_and:
    .asciz	"and"
    .size	flag_and, 4

    .type	flag_width32,@object            # @flag_width32
    .globl	flag_width32
flag_width32:
    .asciz	"32"
    .size	flag_width32, 3

    .type	flag_width64,@object            # @flag_width64
    .globl	flag_width64
flag_width64:
    .space	1
    .size	flag_width64, 1

    .type	flag_calculate,@object          # @flag_calculate
    .globl	flag_calculate
flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"
    .size	flag_calculate, 134

    .type	flag_arithmetic,@object         # @flag_arithmetic
    .globl	flag_arithmetic
flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"
    .size	flag_arithmetic, 101

    .type	flag_addition,@object           # @flag_addition
    .globl	flag_addition
flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"
    .size	flag_addition, 91

    .type	flag_subtraction,@object        # @flag_subtraction
    .globl	flag_subtraction
flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"
    .size	flag_subtraction, 50

    .type	flag_overflow,@object           # @flag_overflow
    .globl	flag_overflow
flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"
    .size	flag_overflow, 128

    .type	flag_no_overflow,@object        # @flag_no_overflow
    .globl	flag_no_overflow
flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"
    .size	flag_no_overflow, 49

    .type	flag_assign,@object             # @flag_assign
    .globl	flag_assign
flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"
    .size	flag_assign, 28

    .type	flag_fp_compare,@object         # @flag_fp_compare
    .globl	flag_fp_compare
flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"
    .size	flag_fp_compare, 311

    .type	flag_condition_z,@object        # @flag_condition_z
    .globl	flag_condition_z
flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"
    .size	flag_condition_z, 39

    .type	flag_condition_c,@object        # @flag_condition_c
    .globl	flag_condition_c
flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"
    .size	flag_condition_c, 39

    .type	flag_condition_n,@object        # @flag_condition_n
    .globl	flag_condition_n
flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"
    .size	flag_condition_n, 39

    .type	flag_condition_v,@object        # @flag_condition_v
    .globl	flag_condition_v
flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"
    .size	flag_condition_v, 39

    .type	flag_condition_hi,@object       # @flag_condition_hi
    .globl	flag_condition_hi
flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"
    .size	flag_condition_hi, 99

    .type	flag_condition_ge,@object       # @flag_condition_ge
    .globl	flag_condition_ge
flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"
    .size	flag_condition_ge, 52

    .type	flag_condition_gt,@object       # @flag_condition_gt
    .globl	flag_condition_gt
flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"
    .size	flag_condition_gt, 153

    .type	flag_condition_invert,@object   # @flag_condition_invert
    .globl	flag_condition_invert
flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"
    .size	flag_condition_invert, 45

    .type	flag_ir_jump,@object            # @flag_ir_jump
    .globl	flag_ir_jump
flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"
    .size	flag_ir_jump, 36

    .type	flag_ir_set,@object             # @flag_ir_set
    .globl	flag_ir_set
flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"
    .size	flag_ir_set, 29

    .type	flag_ir_set_mask,@object        # @flag_ir_set_mask
    .globl	flag_ir_set_mask
flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"
    .size	flag_ir_set_mask, 34

    .type	flag_ir_select,@object          # @flag_ir_select
    .globl	flag_ir_select
flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"
    .size	flag_ir_select, 40

    .type	flag_ir_narrow,@object          # @flag_ir_narrow
    .globl	flag_ir_narrow
flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	flag_ir_narrow, 18

    .section	".note.GNU-stack","",@progbits
