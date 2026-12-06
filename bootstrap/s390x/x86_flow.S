    .file	"<stdin>"
    .text
    .globl	asmx_x86_find                   # -- Begin function asmx_x86_find
    .p2align	1
    .type	asmx_x86_find,@function
asmx_x86_find:                          # @asmx_x86_find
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
    .size	asmx_x86_find, .Lfunc_end0-asmx_x86_find
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_operand                # -- Begin function asmx_x86_operand
    .p2align	1
    .type	asmx_x86_operand,@function
asmx_x86_operand:                       # @asmx_x86_operand
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	0(%r2), 36
    jlh	.LBB1_4
# %bb.1:                                # %bb.constant
    la	%r13, 1(%r2)
    lgr	%r2, %r13
    lgr	%r3, %r4
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB1_3
# %bb.2:                                # %bb.constant
    lgr	%r2, %r13
.LBB1_3:                                # %bb.constant
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB1_4:                                # %next.28
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_x86_register@PLT
.Lfunc_end1:
    .size	asmx_x86_operand, .Lfunc_end1-asmx_x86_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_control                # -- Begin function asmx_x86_control
    .p2align	1
    .type	asmx_x86_control,@function
asmx_x86_control:                       # @asmx_x86_control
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
    lgr	%r9, %r4
    lrvg	%r10, 0(%r4)
    lgrl	%r11, x86_compare_codes@GOT
    lgr	%r8, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
.LBB2_1:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_3
# %bb.2:                                # %next.13.i
                                        #   in Loop: Header=BB2_1 Depth=1
    cli	20(%r11), 0
    la	%r11, 20(%r11)
    jlh	.LBB2_1
    j	.LBB2_10
.LBB2_3:                                # %asmx_x86_find.exit
    cgije	%r11, 0, .LBB2_10
# %bb.4:                                # %next.63
    lghi	%r2, 0
    cgijlh	%r8, 4, .LBB2_16
# %bb.5:                                # %next.67
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB2_16
# %bb.6:                                # %next.77
    lb	%r7, 16(%r11)
    lrvg	%r2, 24(%r9)
    llgcr	%r10, %r7
    lgr	%r3, %r10
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB2_9
# %bb.7:                                # %next.86
    lgr	%r8, %r2
    lrvg	%r2, 8(%r9)
    cli	0(%r2), 36
    jlh	.LBB2_20
# %bb.8:                                # %bb.constant.i
    la	%r9, 1(%r2)
    lgr	%r2, %r9
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgijlh	%r2, 0, .LBB2_21
.LBB2_9:
    lghi	%r2, 0
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB2_10:                               # %bb.branch
    cgijlh	%r8, 2, .LBB2_17
# %bb.11:                               # %next.126
    lrvg	%r2, 8(%r9)
    brasl	%r14, asmx_native_label@PLT
    ltgr	%r11, %r2
    lghi	%r2, 0
    je	.LBB2_16
# %bb.12:                               # %next.133
    lgrl	%r3, x86_jmp@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_14
# %bb.13:                               # %next.141
    lgrl	%r3, x86_jmpq@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_18
.LBB2_14:                               # %bb.unconditional
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    stc	%r11, 11(%r13)
    lgrl	%r3, x86_branch_jump@GOT
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    mvi	0(%r6), 0
.LBB2_15:                               # %bb.emit
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
.LBB2_16:                               # %common.ret
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB2_17:                               # %bb.conditional_move
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r8
    brasl	%r14, x86_lift_cmov@PLT
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB2_18:                               # %next.149
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r10
    lgr	%r5, %r6
    brasl	%r14, x86_read_condition@PLT
    ltgr	%r12, %r2
    lghi	%r2, 0
    je	.LBB2_16
# %bb.19:                               # %next.160
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    lgrl	%r3, x86_branch@GOT
    stc	%r11, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    j	.LBB2_15
.LBB2_20:                               # %next.28.i
    lgr	%r3, %r10
    brasl	%r14, asmx_x86_register@PLT
    lgr	%r9, %r2
.LBB2_21:                               # %asmx_x86_operand.exit
    lghi	%r2, 0
    cgije	%r9, 0, .LBB2_16
# %bb.22:                               # %next.97
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 0(%r13)
    srl	%r8, 24
    stc	%r5, 7(%r13)
    stc	%r4, 6(%r13)
    stc	%r3, 5(%r13)
    stc	%r2, 4(%r13)
    stc	%r8, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stc	%r9, 8(%r13)
    srl	%r9, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    stc	%r9, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    cijlh	%r10, 52, .LBB2_24
# %bb.23:
    lgrl	%r0, x86_compare_word@GOT
    lgrl	%r3, x86_test_word@GOT
    j	.LBB2_25
.LBB2_24:                               # %next.97
    lgrl	%r0, x86_compare_wide@GOT
    lgrl	%r3, x86_test_wide@GOT
.LBB2_25:                               # %next.97
    cli	8(%r11), 116
    je	.LBB2_27
# %bb.26:                               # %next.97
    lgr	%r3, %r0
.LBB2_27:                               # %next.97
    stc	%r7, 0(%r6)
    j	.LBB2_15
.Lfunc_end2:
    .size	asmx_x86_control, .Lfunc_end2-asmx_x86_control
    .cfi_endproc
                                        # -- End function
    .globl	x86_read_condition              # -- Begin function x86_read_condition
    .p2align	1
    .type	x86_read_condition,@function
x86_read_condition:                     # @x86_read_condition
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
    llc	%r10, 0(%r5)
    lgr	%r0, %r2
    lghi	%r2, 0
    cije	%r10, 0, .LBB3_3
# %bb.1:                                # %entry
    lgr	%r11, %r4
    cijlh	%r10, 1, .LBB3_4
# %bb.2:                                # %bb.float
    lgr	%r2, %r0
    lgr	%r4, %r11
    brasl	%r14, asmx_x86_float_condition@PLT
.LBB3_3:                                # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB3_4:                                # %next.6.i.preheader
    lgr	%r9, %r0
    lgr	%r13, %r3
    lgrl	%r12, x86_branch_codes@GOT
.LBB3_5:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_8
# %bb.6:                                # %next.13.i
                                        #   in Loop: Header=BB3_5 Depth=1
    cli	20(%r12), 0
    la	%r12, 20(%r12)
    jlh	.LBB3_5
# %bb.7:
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB3_8:                                # %asmx_x86_find.exit
    lghi	%r2, 0
    cgije	%r12, 0, .LBB3_3
# %bb.9:                                # %next.214
    cli	8(%r12), 106
    je	.LBB3_3
# %bb.10:                               # %next.222
    la	%r0, 8(%r12)
    la	%r2, 8(%r12)
    srl	%r2, 8
    la	%r3, 8(%r12)
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r11, 7(%r13)
    stc	%r14, 6(%r13)
    stc	%r5, 5(%r13)
    stc	%r4, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r3, 2(%r13)
    stc	%r2, 1(%r13)
    llc	%r0, 16(%r12)
    xilf	%r0, 115
    xilf	%r10, 52
    or	%r10, %r0
    je	.LBB3_12
# %bb.11:
    lgrl	%r3, x86_condition@GOT
    j	.LBB3_13
.LBB3_12:                               # %next.222
    lgrl	%r3, x86_condition_sign@GOT
.LBB3_13:                               # %next.222
    lgr	%r2, %r9
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r9, %r15, 232(%r15)
    jg	asmx_render@PLT
.Lfunc_end3:
    .size	x86_read_condition, .Lfunc_end3-x86_read_condition
    .cfi_endproc
                                        # -- End function
    .globl	x86_condition_name              # -- Begin function x86_condition_name
    .p2align	1
    .type	x86_condition_name,@function
x86_condition_name:                     # @x86_condition_name
# %bb.0:                                # %entry
    lgr	%r1, %r2
    mvi	0(%r3), 106
    llc	%r0, 0(%r2)
    lghi	%r2, 0
    cije	%r0, 0, .LBB4_10
# %bb.1:                                # %next.266.preheader
    stc	%r0, 1(%r3)
    llc	%r0, 1(%r1)
    cije	%r0, 0, .LBB4_6
# %bb.2:                                # %next.266.1
    stc	%r0, 2(%r3)
    llc	%r0, 2(%r1)
    cije	%r0, 0, .LBB4_7
# %bb.3:                                # %next.266.2
    stc	%r0, 3(%r3)
    llc	%r0, 3(%r1)
    cije	%r0, 0, .LBB4_8
# %bb.4:                                # %next.266.3
    stc	%r0, 4(%r3)
    cli	4(%r1), 0
    blhr	%r14
.LBB4_5:
    lghi	%r2, 5
    j	.LBB4_9
.LBB4_6:
    lghi	%r2, 2
    j	.LBB4_9
.LBB4_7:
    lghi	%r2, 3
    j	.LBB4_9
.LBB4_8:
    lghi	%r2, 4
.LBB4_9:                                # %next.282
    lhi	%r0, 0
    stc	%r0, 0(%r3,%r2)
.LBB4_10:                               # %common.ret
    br	%r14
.Lfunc_end4:
    .size	x86_condition_name, .Lfunc_end4-x86_condition_name
                                        # -- End function
    .globl	x86_lift_cmov                   # -- Begin function x86_lift_cmov
    .p2align	1
    .type	x86_lift_cmov,@function
x86_lift_cmov:                          # @x86_lift_cmov
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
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
    lgr	%r11, %r2
    lghi	%r2, 0
    cgijlh	%r5, 4, .LBB5_42
# %bb.1:                                # %next.297
    lrvg	%r1, 0(%r4)
    lrv	%r0, 0(%r1)
    cfi	%r0, 1987013987
    jlh	.LBB5_42
# %bb.2:                                # %next.305
    lgr	%r13, %r3
    mvi	80(%r3), 106
    llc	%r0, 4(%r1)
    cije	%r0, 0, .LBB5_42
# %bb.3:                                # %next.266.preheader.i
    stc	%r0, 81(%r13)
    llc	%r0, 5(%r1)
    cije	%r0, 0, .LBB5_8
# %bb.4:                                # %next.266.1.i
    stc	%r0, 82(%r13)
    llc	%r0, 6(%r1)
    cije	%r0, 0, .LBB5_9
# %bb.5:                                # %next.266.2.i
    stc	%r0, 83(%r13)
    llc	%r0, 7(%r1)
    cije	%r0, 0, .LBB5_10
# %bb.6:                                # %next.266.3.i
    stc	%r0, 84(%r13)
    cli	8(%r1), 0
    jlh	.LBB5_42
# %bb.7:
    lgr	%r10, %r4
    lghi	%r9, 5
    j	.LBB5_11
.LBB5_8:
    lgr	%r10, %r4
    lghi	%r9, 2
    j	.LBB5_11
.LBB5_9:
    lgr	%r10, %r4
    lghi	%r9, 3
    j	.LBB5_11
.LBB5_10:
    lgr	%r10, %r4
    lghi	%r9, 4
.LBB5_11:                               # %next.316
    la	%r1, 80(%r13)
    lhi	%r0, 0
    stc	%r0, 0(%r1,%r9)
    llc	%r8, 0(%r6)
    cije	%r8, 0, .LBB5_20
# %bb.12:                               # %next.316
    cijlh	%r8, 1, .LBB5_15
# %bb.13:                               # %bb.float.i
    la	%r4, 80(%r13)
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, asmx_x86_float_condition@PLT
.LBB5_14:                               # %x86_read_condition.exit
    lghi	%r12, 0
    cgijlh	%r2, 0, .LBB5_27
    j	.LBB5_20
.LBB5_15:                               # %next.6.i.i.preheader
    lgrl	%r12, x86_branch_codes@GOT
.LBB5_16:                               # %next.6.i.i
                                        # =>This Inner Loop Header: Depth=1
    la	%r2, 80(%r13)
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_18
# %bb.17:                               # %next.13.i.i
                                        #   in Loop: Header=BB5_16 Depth=1
    cli	20(%r12), 0
    la	%r12, 20(%r12)
    jlh	.LBB5_16
    j	.LBB5_20
.LBB5_18:                               # %asmx_x86_find.exit.i
    cgije	%r12, 0, .LBB5_20
# %bb.19:                               # %next.214.i
    cli	8(%r12), 106
    jlh	.LBB5_43
.LBB5_20:                               # %next.327
    llc	%r0, 79(%r9,%r13)
    cije	%r0, 113, .LBB5_22
# %bb.21:                               # %next.327
    cijlh	%r0, 108, .LBB5_39
.LBB5_22:                               # %next.341
    lghi	%r12, 52
    lghi	%r2, 0
    cije	%r0, 108, .LBB5_24
# %bb.23:                               # %next.341
    lghi	%r12, 56
.LBB5_24:                               # %next.341
    lhi	%r0, 0
    stc	%r0, 79(%r9,%r13)
    llc	%r9, 0(%r6)
    cije	%r9, 0, .LBB5_42
# %bb.25:                               # %next.341
    cijlh	%r9, 1, .LBB5_36
# %bb.26:                               # %bb.float.i41
    la	%r4, 80(%r13)
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, asmx_x86_float_condition@PLT
    cgije	%r2, 0, .LBB5_39
.LBB5_27:                               # %bb.operands
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB5_39
# %bb.28:                               # %next.365
    lgr	%r11, %r2
    lgr	%r9, %r10
    lrvg	%r2, 24(%r10)
    cgijlh	%r12, 0, .LBB5_32
# %bb.29:                               # %next.369
    lghi	%r3, 52
    lgr	%r10, %r2
    brasl	%r14, asmx_x86_register@PLT
    lghi	%r12, 56
    cgije	%r2, 0, .LBB5_31
# %bb.30:                               # %next.369
    lghi	%r12, 52
.LBB5_31:                               # %next.369
    lgr	%r2, %r10
.LBB5_32:                               # %bb.explicit
    lgr	%r3, %r12
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB5_39
# %bb.33:                               # %next.382
    lgr	%r10, %r2
    lrvg	%r2, 8(%r9)
    lgr	%r3, %r12
    brasl	%r14, asmx_x86_register@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB5_42
# %bb.34:                               # %next.391
    lr	%r1, %r10
    srl	%r1, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 8(%r13)
    srl	%r10, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r10, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    lgrl	%r3, x86_cmov@GOT
    stc	%r0, 19(%r13)
    stc	%r2, 18(%r13)
    lghi	%r5, 0
    stc	%r1, 17(%r13)
    lgr	%r2, %r11
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cgijlh	%r12, 52, .LBB5_42
# %bb.35:                               # %next.410
    lgrl	%r3, x86_load_trunc@GOT
    lghi	%r5, 0
    lgr	%r2, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB5_36:                               # %next.6.i.i45.preheader
    lgr	%r8, %r11
    lgrl	%r11, x86_branch_codes@GOT
.LBB5_37:                               # %next.6.i.i45
                                        # =>This Inner Loop Header: Depth=1
    la	%r2, 80(%r13)
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_40
# %bb.38:                               # %next.13.i.i91
                                        #   in Loop: Header=BB5_37 Depth=1
    cli	20(%r11), 0
    la	%r11, 20(%r11)
    jlh	.LBB5_37
.LBB5_39:
    lghi	%r2, 0
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB5_40:                               # %asmx_x86_find.exit.i49
    lghi	%r2, 0
    cgije	%r11, 0, .LBB5_42
# %bb.41:                               # %next.214.i51
    cli	8(%r11), 106
    jlh	.LBB5_45
.LBB5_42:                               # %common.ret
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB5_43:                               # %next.222.i
    la	%r0, 8(%r12)
    la	%r1, 8(%r12)
    srl	%r1, 8
    la	%r2, 8(%r12)
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r1, 1(%r13)
    llc	%r0, 16(%r12)
    xilf	%r0, 115
    xilf	%r8, 52
    or	%r8, %r0
    je	.LBB5_47
# %bb.44:
    lgrl	%r3, x86_condition@GOT
    j	.LBB5_48
.LBB5_45:                               # %next.222.i57
    la	%r0, 8(%r11)
    la	%r1, 8(%r11)
    srl	%r1, 8
    la	%r2, 8(%r11)
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r1, 1(%r13)
    llc	%r0, 16(%r11)
    xilf	%r0, 115
    xilf	%r9, 52
    or	%r9, %r0
    je	.LBB5_49
# %bb.46:
    lgrl	%r3, x86_condition@GOT
    j	.LBB5_50
.LBB5_47:                               # %next.222.i
    lgrl	%r3, x86_condition_sign@GOT
.LBB5_48:                               # %next.222.i
    lgr	%r2, %r11
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    j	.LBB5_14
.LBB5_49:                               # %next.222.i57
    lgrl	%r3, x86_condition_sign@GOT
.LBB5_50:                               # %next.222.i57
    lgr	%r2, %r8
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cgijlh	%r2, 0, .LBB5_27
    j	.LBB5_39
.Lfunc_end5:
    .size	x86_lift_cmov, .Lfunc_end5-x86_lift_cmov
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_setcc            # -- Begin function asmx_lower_x86_setcc
    .p2align	1
    .type	asmx_lower_x86_setcc,@function
asmx_lower_x86_setcc:                   # @asmx_lower_x86_setcc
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
    lg	%r7, 320(%r15)
    lrvg	%r12, 168(%r7)
    lgr	%r13, %r4
    lrvg	%r11, 0(%r4)
    lgr	%r9, %r2
    cgije	%r12, 0, .LBB6_8
# %bb.1:                                # %bb.extend
    lghi	%r2, -1
    cgijlh	%r5, 4, .LBB6_25
# %bb.2:                                # %next.487
    lgr	%r10, %r3
    lgrl	%r3, x86_movzbl@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 52
    cgijlh	%r2, 0, .LBB6_4
# %bb.3:                                # %next.495
    lgrl	%r3, x86_movzbq@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    lghi	%r8, 56
    cgije	%r2, 0, .LBB6_17
.LBB6_4:                                # %bb.decode
    lrvg	%r1, 16(%r13)
    cli	0(%r1), 44
    jlh	.LBB6_17
# %bb.5:                                # %next.513
    lrvg	%r2, 8(%r13)
    lghi	%r3, 49
    brasl	%r14, asmx_x86_register@PLT
    cgrjlh	%r2, %r12, .LBB6_17
# %bb.6:                                # %next.524
    lrvg	%r2, 24(%r13)
    lgr	%r3, %r8
    brasl	%r14, asmx_x86_register@PLT
    cgr	%r2, %r12
    lghi	%r2, -1
    jlh	.LBB6_25
# %bb.7:                                # %next.536
    lgrl	%r3, x86_set_value@GOT
    lgr	%r2, %r9
    lgr	%r4, %r10
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lhi	%r13, 0
    lhi	%r0, 0
    lhi	%r1, 0
    lhi	%r2, 0
    lhi	%r3, 0
    lhi	%r4, 0
    lhi	%r5, 0
    lhi	%r14, 0
    j	.LBB6_24
.LBB6_8:                                # %next.433
    lghi	%r2, 0
    cgijlh	%r5, 2, .LBB6_25
# %bb.9:                                # %next.437
    llh	%r0, 0(%r11)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 25971
    jlh	.LBB6_25
# %bb.10:                               # %next.443
    cli	2(%r11), 116
    jlh	.LBB6_25
# %bb.11:                               # %next.449
    mvi	80(%r3), 106
    llc	%r0, 3(%r11)
    cije	%r0, 0, .LBB6_25
# %bb.12:                               # %next.266.preheader.i
    stc	%r0, 81(%r3)
    llc	%r0, 4(%r11)
    cije	%r0, 0, .LBB6_18
# %bb.13:                               # %next.266.1.i
    stc	%r0, 82(%r3)
    llc	%r0, 5(%r11)
    cije	%r0, 0, .LBB6_19
# %bb.14:                               # %next.266.2.i
    stc	%r0, 83(%r3)
    llc	%r0, 6(%r11)
    cije	%r0, 0, .LBB6_20
# %bb.15:                               # %next.266.3.i
    stc	%r0, 84(%r3)
    cli	7(%r11), 0
    jlh	.LBB6_25
# %bb.16:
    lghi	%r1, 5
    j	.LBB6_21
.LBB6_17:
    lghi	%r2, -1
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB6_18:
    lghi	%r1, 2
    j	.LBB6_21
.LBB6_19:
    lghi	%r1, 3
    j	.LBB6_21
.LBB6_20:
    lghi	%r1, 4
.LBB6_21:                               # %next.460
    lgr	%r12, %r3
    la	%r11, 80(%r3)
    lhi	%r0, 0
    stc	%r0, 0(%r11,%r1)
    lrvg	%r2, 8(%r13)
    lghi	%r3, 49
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB6_26
# %bb.22:                               # %next.468
    lgr	%r13, %r2
    lgr	%r2, %r9
    lgr	%r3, %r12
    lgr	%r4, %r11
    lgr	%r5, %r6
    brasl	%r14, x86_read_condition@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB6_25
# %bb.23:                               # %next.479
    srlg	%r0, %r13, 8
    srlg	%r1, %r13, 16
    srlg	%r2, %r13, 24
    srlg	%r3, %r13, 32
    srlg	%r4, %r13, 40
    srlg	%r5, %r13, 48
    srlg	%r14, %r13, 56
.LBB6_24:                               # %common.ret.sink.split
    stc	%r13, 168(%r7)
    stc	%r0, 169(%r7)
    stc	%r1, 170(%r7)
    stc	%r2, 171(%r7)
    stc	%r3, 172(%r7)
    stc	%r4, 173(%r7)
    stc	%r5, 174(%r7)
    stc	%r14, 175(%r7)
    lghi	%r2, 1
.LBB6_25:                               # %common.ret
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB6_26:
    lghi	%r2, 0
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_lower_x86_setcc, .Lfunc_end6-asmx_lower_x86_setcc
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_mark_initial_tls       # -- Begin function asmx_x86_mark_initial_tls
    .p2align	1
    .type	asmx_x86_mark_initial_tls,@function
asmx_x86_mark_initial_tls:              # @asmx_x86_mark_initial_tls
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    lgrl	%r0, x86_fs_name@GOT
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r13, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 0(%r2,%r3)
    srl	%r0, 24
    stc	%r12, 7(%r2,%r3)
    stc	%r13, 6(%r2,%r3)
    stc	%r14, 5(%r2,%r3)
    stc	%r5, 4(%r2,%r3)
    stc	%r0, 3(%r2,%r3)
    stc	%r4, 2(%r2,%r3)
    stc	%r1, 1(%r2,%r3)
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.Lfunc_end7:
    .size	asmx_x86_mark_initial_tls, .Lfunc_end7-asmx_x86_mark_initial_tls
                                        # -- End function
    .globl	asmx_x86_initial_symbol         # -- Begin function asmx_x86_initial_symbol
    .p2align	1
    .type	asmx_x86_initial_symbol,@function
asmx_x86_initial_symbol:                # @asmx_x86_initial_symbol
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
.LBB8_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r2)
    cije	%r0, 0, .LBB8_16
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB8_1 Depth=1
    cije	%r0, 64, .LBB8_10
# %bb.3:                                # %next.568
                                        #   in Loop: Header=BB8_1 Depth=1
    llc	%r0, 1(%r2)
    cije	%r0, 0, .LBB8_16
# %bb.4:                                # %next.568
                                        #   in Loop: Header=BB8_1 Depth=1
    cije	%r0, 64, .LBB8_11
# %bb.5:                                # %next.568.1
                                        #   in Loop: Header=BB8_1 Depth=1
    llc	%r0, 2(%r2)
    cije	%r0, 0, .LBB8_16
# %bb.6:                                # %next.568.1
                                        #   in Loop: Header=BB8_1 Depth=1
    cije	%r0, 64, .LBB8_12
# %bb.7:                                # %next.568.2
                                        #   in Loop: Header=BB8_1 Depth=1
    llc	%r0, 3(%r2)
    cije	%r0, 0, .LBB8_16
# %bb.8:                                # %next.568.2
                                        #   in Loop: Header=BB8_1 Depth=1
    cije	%r0, 64, .LBB8_13
# %bb.9:                                # %next.568.3
                                        #   in Loop: Header=BB8_1 Depth=1
    la	%r2, 4(%r2)
    j	.LBB8_1
.LBB8_10:                               # %bb.scan.bb.modelsplitsplit_crit_edge
    lgr	%r13, %r2
    j	.LBB8_14
.LBB8_11:                               # %bb.modelsplitsplitsplit
    la	%r13, 1(%r2)
    la	%r2, 1(%r2)
    j	.LBB8_14
.LBB8_12:                               # %next.568.1.bb.modelsplit_crit_edge
    la	%r13, 2(%r2)
    la	%r2, 2(%r2)
    j	.LBB8_14
.LBB8_13:                               # %next.568.2.bb.model_crit_edge
    la	%r13, 3(%r2)
    la	%r2, 3(%r2)
.LBB8_14:                               # %bb.model
    lgrl	%r3, x86_initial_relocation@GOT
    lgr	%r12, %r2
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB8_17
# %bb.15:                               # %next.578
    lgrl	%r3, x86_initial_relocation_lower@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB8_17
.LBB8_16:                               # %bb.invalid
    lghi	%r13, 0
.LBB8_17:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end8:
    .size	asmx_x86_initial_symbol, .Lfunc_end8-asmx_x86_initial_symbol
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_module_symbol          # -- Begin function asmx_x86_module_symbol
    .p2align	1
    .type	asmx_x86_module_symbol,@function
asmx_x86_module_symbol:                 # @asmx_x86_module_symbol
# %bb.0:                                # %entry
.LBB9_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r2)
    cije	%r0, 0, .LBB9_16
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB9_1 Depth=1
    cije	%r0, 64, .LBB9_10
# %bb.3:                                # %next.599
                                        #   in Loop: Header=BB9_1 Depth=1
    llc	%r0, 1(%r2)
    cije	%r0, 0, .LBB9_16
# %bb.4:                                # %next.599
                                        #   in Loop: Header=BB9_1 Depth=1
    cije	%r0, 64, .LBB9_11
# %bb.5:                                # %next.599.1
                                        #   in Loop: Header=BB9_1 Depth=1
    llc	%r0, 2(%r2)
    cije	%r0, 0, .LBB9_16
# %bb.6:                                # %next.599.1
                                        #   in Loop: Header=BB9_1 Depth=1
    cije	%r0, 64, .LBB9_12
# %bb.7:                                # %next.599.2
                                        #   in Loop: Header=BB9_1 Depth=1
    llc	%r0, 3(%r2)
    cije	%r0, 0, .LBB9_16
# %bb.8:                                # %next.599.2
                                        #   in Loop: Header=BB9_1 Depth=1
    cije	%r0, 64, .LBB9_13
# %bb.9:                                # %next.599.3
                                        #   in Loop: Header=BB9_1 Depth=1
    la	%r2, 4(%r2)
    j	.LBB9_1
.LBB9_10:                               # %bb.scan.bb.modelsplitsplit_crit_edge
    lgr	%r0, %r2
    j	.LBB9_14
.LBB9_11:                               # %bb.modelsplitsplitsplit
    la	%r0, 1(%r2)
    la	%r2, 1(%r2)
    j	.LBB9_14
.LBB9_12:                               # %next.599.1.bb.modelsplit_crit_edge
    la	%r0, 2(%r2)
    la	%r2, 2(%r2)
    j	.LBB9_14
.LBB9_13:                               # %next.599.2.bb.model_crit_edge
    la	%r0, 3(%r2)
    la	%r2, 3(%r2)
.LBB9_14:                               # %bb.model
    llh	%r1, 1(%r2)
    llgc	%r3, 3(%r2)
    lgb	%r4, 4(%r2)
    lrvr	%r1, %r1
    sllg	%r3, %r3, 16
    rosbg	%r3, %r1, 48, 63, 48
    rosbg	%r3, %r4, 0, 39, 24
    llilf	%r1, 3755991007
    ngr	%r1, %r3
    cgfi	%r1, 1330664516
    jlh	.LBB9_16
# %bb.15:                               # %next.609
    lgb	%r1, 6(%r2)
    sllg	%r1, %r1, 8
    ic	%r1, 5(%r2)
    llill	%r2, 57311
    ngr	%r2, %r1
    cghi	%r2, 17990
    je	.LBB9_17
.LBB9_16:                               # %bb.invalid
    lghi	%r0, 0
.LBB9_17:                               # %common.ret
    lgr	%r2, %r0
    br	%r14
.Lfunc_end9:
    .size	asmx_x86_module_symbol, .Lfunc_end9-asmx_x86_module_symbol
                                        # -- End function
    .globl	asmx_x86_initial_tls            # -- Begin function asmx_x86_initial_tls
    .p2align	1
    .type	asmx_x86_initial_tls,@function
asmx_x86_initial_tls:                   # @asmx_x86_initial_tls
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
    lgr	%r11, %r5
    lgr	%r13, %r4
    lgr	%r12, %r3
    lgr	%r8, %r4
    lghi	%r10, 0
.LBB10_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r8)
    cije	%r0, 0, .LBB10_20
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB10_1 Depth=1
    cije	%r0, 64, .LBB10_10
# %bb.3:                                # %next.568.i
                                        #   in Loop: Header=BB10_1 Depth=1
    llc	%r0, 1(%r8)
    cije	%r0, 0, .LBB10_20
# %bb.4:                                # %next.568.i
                                        #   in Loop: Header=BB10_1 Depth=1
    cije	%r0, 64, .LBB10_11
# %bb.5:                                # %next.568.i.1
                                        #   in Loop: Header=BB10_1 Depth=1
    llc	%r0, 2(%r8)
    cije	%r0, 0, .LBB10_20
# %bb.6:                                # %next.568.i.1
                                        #   in Loop: Header=BB10_1 Depth=1
    cije	%r0, 64, .LBB10_12
# %bb.7:                                # %next.568.i.2
                                        #   in Loop: Header=BB10_1 Depth=1
    llc	%r0, 3(%r8)
    cije	%r0, 0, .LBB10_20
# %bb.8:                                # %next.568.i.2
                                        #   in Loop: Header=BB10_1 Depth=1
    cije	%r0, 64, .LBB10_13
# %bb.9:                                # %next.568.i.3
                                        #   in Loop: Header=BB10_1 Depth=1
    la	%r8, 4(%r8)
    j	.LBB10_1
.LBB10_10:                              # %bb.scan.i.bb.model.isplitsplit_crit_edge
    lgr	%r9, %r2
    lgr	%r7, %r8
    j	.LBB10_14
.LBB10_11:                              # %bb.model.isplitsplitsplit
    lgr	%r9, %r2
    la	%r7, 1(%r8)
    la	%r8, 1(%r8)
    j	.LBB10_14
.LBB10_12:                              # %next.568.i.1.bb.model.isplit_crit_edge
    lgr	%r9, %r2
    la	%r7, 2(%r8)
    la	%r8, 2(%r8)
    j	.LBB10_14
.LBB10_13:                              # %next.568.i.2.bb.model.i_crit_edge
    lgr	%r9, %r2
    la	%r7, 3(%r8)
    la	%r8, 3(%r8)
.LBB10_14:                              # %bb.model.i
    lgrl	%r3, x86_initial_relocation@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB10_16
# %bb.15:                               # %next.578.i
    lgrl	%r3, x86_initial_relocation_lower@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_20
.LBB10_16:                              # %next.629
    mvi	0(%r7), 0
    lgr	%r2, %r13
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB10_18
# %bb.17:                               # %next.636
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 8(%r12)
    srl	%r11, 24
    stc	%r5, 15(%r12)
    stc	%r4, 14(%r12)
    stc	%r3, 13(%r12)
    lgrl	%r3, x86_tls_address@GOT
    stc	%r2, 12(%r12)
    stc	%r11, 11(%r12)
    stc	%r1, 10(%r12)
    stc	%r0, 9(%r12)
    lgr	%r2, %r9
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r10, %r2
    j	.LBB10_19
.LBB10_18:
    lghi	%r10, 0
.LBB10_19:                              # %bb.restore
    mvi	0(%r7), 64
.LBB10_20:                              # %common.ret
    lgr	%r2, %r10
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end10:
    .size	asmx_x86_initial_tls, .Lfunc_end10-asmx_x86_initial_tls
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_address                # -- Begin function asmx_x86_address
    .p2align	1
    .type	asmx_x86_address,@function
asmx_x86_address:                       # @asmx_x86_address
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
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r5
    lrvg	%r12, 0(%r3)
    lrvg	%r0, 32(%r5)
    cgrjlh	%r0, %r12, .LBB11_3
# %bb.1:                                # %bb.module_pointer
    lgrl	%r11, x86_tls_slot@GOT
    lghi	%r6, 1
    lgr	%r3, %r13
    lgr	%r4, %r12
    lgr	%r5, %r11
    brasl	%r14, x86_tls_symbol@PLT
    cgijlh	%r2, 0, .LBB11_11
.LBB11_2:
    lghi	%r9, 0
    j	.LBB11_13
.LBB11_3:                               # %next.670
    cgrl	%r12, x86_fs_name@GOT
    jlh	.LBB11_7
# %bb.4:                                # %bb.initial_pointer
    lgrl	%r11, x86_initial_tls_slot@GOT
    cgije	%r4, 5, .LBB11_11
# %bb.5:                                # %bb.initial_pointer
    lghi	%r9, 0
    cgijlh	%r4, 6, .LBB11_13
# %bb.6:                                # %next.809
    lrvg	%r12, 16(%r3)
    j	.LBB11_12
.LBB11_7:                               # %next.676
    lgr	%r8, %r4
    lgr	%r7, %r3
    lgr	%r10, %r2
    lgrl	%r3, x86_fs_name@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB11_14
# %bb.8:                                # %bb.thread_pointer
    lghi	%r9, 0
    cgijlh	%r8, 3, .LBB11_13
# %bb.9:                                # %next.931.i
    lrvg	%r1, 8(%r7)
    cli	0(%r1), 58
    jlh	.LBB11_13
# %bb.10:                               # %x86_fs_address.exit
    lrvg	%r4, 16(%r7)
    lgrl	%r11, x86_tls_slot@GOT
    lghi	%r6, 0
    lgr	%r2, %r10
    lgr	%r3, %r13
    lgr	%r5, %r11
    brasl	%r14, x86_tls_symbol@PLT
    cgije	%r2, 0, .LBB11_13
.LBB11_11:
    lgrl	%r12, x86_zero_offset@GOT
.LBB11_12:                              # %bb.ready
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 16(%r13)
    srl	%r11, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r11, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 24(%r13)
    srl	%r12, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    stc	%r12, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    lgr	%r9, %r2
.LBB11_13:                              # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB11_14:                              # %next.683
    cli	0(%r12), 40
    lgr	%r5, %r8
    jlh	.LBB11_16
# %bb.15:
    lgr	%r2, %r10
    lgr	%r4, %r7
    lgrl	%r12, x86_zero_offset@GOT
    lghi	%r11, 0
    j	.LBB11_20
.LBB11_16:                              # %next.689
    lghi	%r9, 0
    clgijl	%r5, 4, .LBB11_13
# %bb.17:                               # %next.693
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    lgr	%r11, %r12
    cgije	%r2, 0, .LBB11_19
# %bb.18:                               # %next.693
    lghi	%r11, 0
.LBB11_19:                              # %next.693
    la	%r4, 8(%r7)
    lgr	%r5, %r8
    aghi	%r5, -1
    lgr	%r2, %r10
.LBB11_20:                              # %bb.base
    lrvg	%r1, 0(%r4)
    cli	0(%r1), 40
    jlh	.LBB11_2
# %bb.21:                               # %next.715
    cgijlh	%r5, 3, .LBB11_27
# %bb.22:                               # %next.719
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 41
    jlh	.LBB11_2
# %bb.23:                               # %next.727
    lrvg	%r9, 8(%r4)
    lgrl	%r3, x86_rip_name@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB11_30
# %bb.24:                               # %bb.pc_relative
    cgije	%r11, 0, .LBB11_2
# %bb.25:                               # %next.761
    lgr	%r2, %r10
    lgr	%r3, %r13
    lgr	%r4, %r11
    brasl	%r14, x86_rip_relative@PLT
    lghi	%r9, 0
    cgije	%r2, 0, .LBB11_13
# %bb.26:
    lgrl	%r11, x86_rip_slot@GOT
    j	.LBB11_11
.LBB11_27:                              # %bb.indexed
    cgijlh	%r11, 0, .LBB11_2
# %bb.28:                               # %next.747
    lgr	%r3, %r13
    brasl	%r14, x86_indexed_address@PLT
    lghi	%r9, 0
    cgije	%r2, 0, .LBB11_13
# %bb.29:
    lgrl	%r11, x86_index_slot@GOT
    j	.LBB11_12
.LBB11_30:                              # %next.737
    cgijlh	%r11, 0, .LBB11_2
# %bb.31:                               # %next.739
    lghi	%r3, 56
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_register@PLT
    ltgr	%r11, %r2
    lghi	%r9, 0
    lgr	%r2, %r10
    jlh	.LBB11_12
    j	.LBB11_13
.Lfunc_end11:
    .size	asmx_x86_address, .Lfunc_end11-asmx_x86_address
    .cfi_endproc
                                        # -- End function
    .globl	x86_indexed_address             # -- Begin function x86_indexed_address
    .p2align	1
    .type	x86_indexed_address,@function
x86_indexed_address:                    # @x86_indexed_address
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
    clgijl	%r5, 4, .LBB12_16
# %bb.1:                                # %next.828
    lgr	%r9, %r5
    lgr	%r10, %r4
    lgr	%r13, %r3
    lgr	%r12, %r2
    lrvg	%r2, 8(%r4)
    cli	0(%r2), 44
    jlh	.LBB12_3
# %bb.2:
    lgrl	%r11, x86_zero_offset@GOT
    j	.LBB12_5
.LBB12_3:                               # %next.836
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB12_16
# %bb.4:                                # %next.842
    lgr	%r11, %r2
    la	%r10, 8(%r10)
    aghi	%r9, -1
.LBB12_5:                               # %bb.punctuation
    lgr	%r0, %r9
    oill	%r0, 2
    cgijlh	%r0, 6, .LBB12_16
# %bb.6:                                # %next.856
    lrvg	%r1, 8(%r10)
    cli	0(%r1), 44
    jlh	.LBB12_16
# %bb.7:                                # %next.864
    lrvg	%r2, 16(%r10)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB12_16
# %bb.8:                                # %next.872
    lrvg	%r1, 24(%r10)
    lhi	%r0, 0
    cgijlh	%r9, 4, .LBB12_11
# %bb.9:                                # %bb.close
    cli	0(%r1), 41
    jlh	.LBB12_16
.LBB12_10:                              # %next.902
    stc	%r0, 0(%r13)
    mvi	7(%r13), 0
    mvhhi	5(%r13), 0
    mvhi	1(%r13), 0
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r11, 11(%r13)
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
    lgrl	%r3, x86_index_address@GOT
    stc	%r2, 19(%r13)
    stc	%r1, 18(%r13)
    lghi	%r5, 0
    stc	%r0, 17(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    lmg	%r9, %r15, 232(%r15)
    jg	asmx_render@PLT
.LBB12_11:                              # %next.876
    cli	0(%r1), 44
    jlh	.LBB12_16
# %bb.12:                               # %next.882
    lrvg	%r0, 32(%r10)
    lgr	%r9, %r2
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB12_16
# %bb.13:                               # %next.891
    lrvg	%r1, 0(%r13)
    lay	%r0, -1(%r1)
    lgr	%r3, %r1
    xgr	%r3, %r0
    clgrjle	%r3, %r0, .LBB12_16
# %bb.14:                               # %next.891.split
    ngr	%r1, %r0
    xgr	%r1, %r0
    flogr	%r4, %r1
    lghi	%r0, 64
    sgr	%r0, %r4
    cgijh	%r0, 3, .LBB12_16
# %bb.15:                               # %bb.end_scale
    lgr	%r2, %r9
    lrvg	%r1, 40(%r10)
    cli	0(%r1), 41
    je	.LBB12_10
.LBB12_16:                              # %common.ret
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end12:
    .size	x86_indexed_address, .Lfunc_end12-x86_indexed_address
    .cfi_endproc
                                        # -- End function
    .globl	x86_fs_address                  # -- Begin function x86_fs_address
    .p2align	1
    .type	x86_fs_address,@function
x86_fs_address:                         # @x86_fs_address
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cgijlh	%r5, 3, .LBB13_3
# %bb.1:                                # %next.931
    lrvg	%r1, 8(%r4)
    cli	0(%r1), 58
    jlh	.LBB13_3
# %bb.2:                                # %next.939
    lrvg	%r4, 16(%r4)
    lgrl	%r5, x86_tls_slot@GOT
    lghi	%r6, 0
    brasl	%r14, x86_tls_symbol@PLT
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB13_3:                               # %common.ret
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end13:
    .size	x86_fs_address, .Lfunc_end13-x86_fs_address
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_symbol                  # -- Begin function x86_tls_symbol
    .p2align	1
    .type	x86_tls_symbol,@function
x86_tls_symbol:                         # @x86_tls_symbol
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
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
    lgr	%r0, %r2
    lgr	%r1, %r4
    lghi	%r2, 0
    cgije	%r6, 0, .LBB14_17
.LBB14_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r14, 0(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB14_1 Depth=1
    cije	%r14, 64, .LBB14_20
# %bb.3:                                # %next.599.i
                                        #   in Loop: Header=BB14_1 Depth=1
    llc	%r14, 1(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.4:                                # %next.599.i
                                        #   in Loop: Header=BB14_1 Depth=1
    cije	%r14, 64, .LBB14_21
# %bb.5:                                # %next.599.i.1
                                        #   in Loop: Header=BB14_1 Depth=1
    llc	%r14, 2(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.6:                                # %next.599.i.1
                                        #   in Loop: Header=BB14_1 Depth=1
    cije	%r14, 64, .LBB14_22
# %bb.7:                                # %next.599.i.2
                                        #   in Loop: Header=BB14_1 Depth=1
    llc	%r14, 3(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.8:                                # %next.599.i.2
                                        #   in Loop: Header=BB14_1 Depth=1
    cije	%r14, 64, .LBB14_23
# %bb.9:                                # %next.599.i.3
                                        #   in Loop: Header=BB14_1 Depth=1
    la	%r1, 4(%r1)
    j	.LBB14_1
.LBB14_10:                              # %next.971
                                        #   in Loop: Header=BB14_17 Depth=1
    llc	%r14, 1(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.11:                               # %next.971
                                        #   in Loop: Header=BB14_17 Depth=1
    cije	%r14, 64, .LBB14_27
# %bb.12:                               # %next.971.1
                                        #   in Loop: Header=BB14_17 Depth=1
    llc	%r14, 2(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.13:                               # %next.971.1
                                        #   in Loop: Header=BB14_17 Depth=1
    cije	%r14, 64, .LBB14_28
# %bb.14:                               # %next.971.2
                                        #   in Loop: Header=BB14_17 Depth=1
    llc	%r14, 3(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.15:                               # %next.971.2
                                        #   in Loop: Header=BB14_17 Depth=1
    cije	%r14, 64, .LBB14_29
# %bb.16:                               # %next.971.3
                                        #   in Loop: Header=BB14_17 Depth=1
    la	%r1, 4(%r1)
.LBB14_17:                              # %bb.modifier
                                        # =>This Inner Loop Header: Depth=1
    llc	%r14, 0(%r1)
    cije	%r14, 0, .LBB14_43
# %bb.18:                               # %bb.modifier
                                        #   in Loop: Header=BB14_17 Depth=1
    cijlh	%r14, 64, .LBB14_10
# %bb.19:                               # %bb.modifier.bb.suffixsplitsplit_crit_edge
    lgr	%r9, %r1
    j	.LBB14_30
.LBB14_20:                              # %bb.scan.i.bb.model.isplitsplit_crit_edge
    lgr	%r9, %r1
    j	.LBB14_24
.LBB14_21:                              # %bb.model.isplitsplitsplit
    la	%r9, 1(%r1)
    la	%r1, 1(%r1)
    j	.LBB14_24
.LBB14_22:                              # %next.599.i.1.bb.model.isplit_crit_edge
    la	%r9, 2(%r1)
    la	%r1, 2(%r1)
    j	.LBB14_24
.LBB14_23:                              # %next.599.i.2.bb.model.i_crit_edge
    la	%r9, 3(%r1)
    la	%r1, 3(%r1)
.LBB14_24:                              # %bb.model.i
    llh	%r14, 1(%r1)
    llgc	%r13, 3(%r1)
    lgb	%r12, 4(%r1)
    lrvr	%r14, %r14
    sllg	%r13, %r13, 16
    rosbg	%r13, %r14, 48, 63, 48
    rosbg	%r13, %r12, 0, 39, 24
    llilf	%r14, 3755991007
    ngr	%r14, %r13
    cgfi	%r14, 1330664516
    jlh	.LBB14_43
# %bb.25:                               # %next.609.i
    lgb	%r14, 6(%r1)
    sllg	%r14, %r14, 8
    ic	%r14, 5(%r1)
    llill	%r13, 57311
    ngr	%r13, %r14
    cghi	%r13, 17990
    jlh	.LBB14_43
# %bb.26:                               # %next.996
    la	%r1, 7(%r1)
    j	.LBB14_33
.LBB14_27:                              # %bb.suffixsplitsplitsplit
    la	%r9, 1(%r1)
    la	%r1, 1(%r1)
    j	.LBB14_30
.LBB14_28:                              # %next.971.1.bb.suffixsplit_crit_edge
    la	%r9, 2(%r1)
    la	%r1, 2(%r1)
    j	.LBB14_30
.LBB14_29:                              # %next.971.2.bb.suffix_crit_edge
    la	%r9, 3(%r1)
    la	%r1, 3(%r1)
.LBB14_30:                              # %bb.suffix
    llh	%r14, 1(%r1)
    llgc	%r13, 3(%r1)
    lgb	%r12, 4(%r1)
    lrvr	%r14, %r14
    sllg	%r13, %r13, 16
    rosbg	%r13, %r14, 48, 63, 48
    rosbg	%r13, %r12, 0, 39, 24
    llilf	%r14, 3755991007
    ngr	%r14, %r13
    cgfi	%r14, 1179603028
    jlh	.LBB14_43
# %bb.31:                               # %next.981
    llc	%r14, 5(%r1)
    nill	%r14, 65503
    cijlh	%r14, 70, .LBB14_43
# %bb.32:                               # %bb.address
    la	%r1, 6(%r1)
.LBB14_33:                              # %bb.addend
    llc	%r14, 0(%r1)
    cije	%r14, 0, .LBB14_38
# %bb.34:                               # %bb.addend
    lghi	%r2, 0
    cije	%r14, 45, .LBB14_36
# %bb.35:                               # %bb.addend
    cijlh	%r14, 43, .LBB14_43
.LBB14_36:                              # %next.1012
    lgr	%r13, %r0
    lgr	%r2, %r1
    lgr	%r10, %r3
    lgr	%r12, %r4
    lgr	%r8, %r5
    brasl	%r14, asmx_literal@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB14_43
# %bb.37:
    lgr	%r4, %r12
    lgrl	%r12, x86_tls_displaced@GOT
    j	.LBB14_39
.LBB14_38:
    lgr	%r8, %r5
    lgr	%r13, %r0
    lgr	%r10, %r3
    lgrl	%r12, x86_tls_address@GOT
.LBB14_39:                              # %bb.named
    mvi	0(%r9), 0
    lgr	%r11, %r4
    lgr	%r2, %r4
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB14_41
# %bb.40:                               # %next.1027
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 8(%r10)
    srl	%r8, 24
    stc	%r14, 15(%r10)
    stc	%r5, 14(%r10)
    stc	%r3, 13(%r10)
    stc	%r2, 12(%r10)
    stc	%r8, 11(%r10)
    stc	%r1, 10(%r10)
    stc	%r0, 9(%r10)
    lgr	%r2, %r13
    lgr	%r3, %r12
    lgr	%r4, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    j	.LBB14_42
.LBB14_41:
    lghi	%r2, 0
.LBB14_42:                              # %bb.restore
    mvi	0(%r9), 64
.LBB14_43:                              # %common.ret
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end14:
    .size	x86_tls_symbol, .Lfunc_end14-x86_tls_symbol
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_pointer      # -- Begin function asmx_lower_x86_tls_pointer
    .p2align	1
    .type	asmx_lower_x86_tls_pointer,@function
asmx_lower_x86_tls_pointer:             # @asmx_lower_x86_tls_pointer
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
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lrvg	%r11, 160(%r6)
    lgr	%r12, %r4
    lrvg	%r7, 0(%r4)
    cgije	%r11, 0, .LBB15_7
# %bb.1:                                # %bb.complete_pointer
    lghi	%r13, -1
    cgijlh	%r5, 7, .LBB15_26
# %bb.2:                                # %next.1132
    lgr	%r9, %r2
    lgr	%r10, %r3
    lgrl	%r3, x86_lea_q@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    ltgr	%r8, %r2
    jlh	.LBB15_4
# %bb.3:                                # %next.1140
    lgrl	%r3, x86_add_q@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB15_26
.LBB15_4:                               # %bb.complete_address
    lrvg	%r1, 16(%r12)
    cli	0(%r1), 40
    jlh	.LBB15_26
# %bb.5:                                # %next.1158
    lrvg	%r2, 24(%r12)
    cgije	%r8, 0, .LBB15_15
# %bb.6:                                # %next.1162
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgrje	%r2, %r11, .LBB15_16
    j	.LBB15_26
.LBB15_7:                               # %next.1058
    lghi	%r13, 0
    cgijlh	%r5, 6, .LBB15_26
# %bb.8:                                # %next.1062
    lgr	%r10, %r2
    lgr	%r11, %r3
    lgrl	%r3, x86_move_q@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB15_26
# %bb.9:                                # %next.1070
    lrvg	%r2, 8(%r12)
    lgrl	%r3, x86_fs_name@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB15_26
# %bb.10:                               # %next.1080
    lrvg	%r1, 16(%r12)
    cli	0(%r1), 58
    jlh	.LBB15_26
# %bb.11:                               # %next.1088
    lrvg	%r2, 24(%r12)
    lgrl	%r3, x86_zero_offset@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB15_26
# %bb.12:                               # %next.1098
    lrvg	%r1, 32(%r12)
    cli	0(%r1), 44
    lghi	%r13, -1
    jlh	.LBB15_26
# %bb.13:                               # %next.1106
    lrvg	%r2, 40(%r12)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB15_26
# %bb.14:                               # %next.1114
    lgr	%r5, %r2
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r1, %r5
    srl	%r1, 16
    srlg	%r2, %r2, 32
    srlg	%r3, %r5, 40
    srlg	%r4, %r5, 48
    srlg	%r14, %r5, 56
    stc	%r5, 160(%r6)
    lr	%r13, %r5
    srl	%r13, 24
    stc	%r14, 167(%r6)
    stc	%r4, 166(%r6)
    stc	%r3, 165(%r6)
    lgrl	%r3, x86_tls_kill_base@GOT
    stc	%r2, 164(%r6)
    stc	%r13, 163(%r6)
    stc	%r1, 162(%r6)
    stc	%r0, 161(%r6)
    lgr	%r2, %r10
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    j	.LBB15_25
.LBB15_15:                              # %bb.initial_rip
    lgrl	%r3, x86_rip_name@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB15_26
.LBB15_16:                              # %bb.closing_paren
    lrvg	%r1, 32(%r12)
    cli	0(%r1), 41
    jlh	.LBB15_26
# %bb.17:                               # %next.1187
    lrvg	%r1, 40(%r12)
    cli	0(%r1), 44
    jlh	.LBB15_26
# %bb.18:                               # %next.1195
    lrvg	%r2, 48(%r12)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB15_26
# %bb.19:                               # %next.1203
    lgr	%r5, %r2
    lgr	%r7, %r6
    lrvg	%r4, 8(%r12)
    cgije	%r8, 0, .LBB15_21
# %bb.20:                               # %next.1207
    lghi	%r6, 0
    lgr	%r2, %r9
    lgr	%r3, %r10
    brasl	%r14, x86_tls_symbol@PLT
    j	.LBB15_23
.LBB15_21:                              # %bb.initial_tls
    cgrjlh	%r5, %r11, .LBB15_26
# %bb.22:                               # %next.1222
    lgr	%r2, %r9
    lgr	%r3, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_x86_initial_tls@PLT
    mvghi	40(%r7), 0
.LBB15_23:                              # %bb.validated
    cgije	%r2, 0, .LBB15_26
# %bb.24:                               # %next.1235
    mvghi	160(%r7), 0
.LBB15_25:                              # %common.ret
    lghi	%r13, 1
.LBB15_26:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end15:
    .size	asmx_lower_x86_tls_pointer, .Lfunc_end15-asmx_lower_x86_tls_pointer
    .cfi_endproc
                                        # -- End function
    .globl	x86_rip_relative                # -- Begin function x86_rip_relative
    .p2align	1
    .type	x86_rip_relative,@function
x86_rip_relative:                       # @x86_rip_relative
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
    lgr	%r13, %r4
    lgr	%r12, %r3
    lgr	%r11, %r2
    lgr	%r2, %r4
.LBB16_1:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r10, 0(%r2)
    cije	%r10, 0, .LBB16_14
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 43, .LBB16_16
# %bb.3:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 45, .LBB16_16
# %bb.4:                                # %next.1257
                                        #   in Loop: Header=BB16_1 Depth=1
    llc	%r10, 1(%r2)
    cije	%r10, 0, .LBB16_14
# %bb.5:                                # %next.1257
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 43, .LBB16_17
# %bb.6:                                # %next.1257
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 45, .LBB16_17
# %bb.7:                                # %next.1257.1
                                        #   in Loop: Header=BB16_1 Depth=1
    llc	%r10, 2(%r2)
    cije	%r10, 0, .LBB16_14
# %bb.8:                                # %next.1257.1
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 43, .LBB16_18
# %bb.9:                                # %next.1257.1
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 45, .LBB16_18
# %bb.10:                               # %next.1257.2
                                        #   in Loop: Header=BB16_1 Depth=1
    llc	%r10, 3(%r2)
    cije	%r10, 0, .LBB16_14
# %bb.11:                               # %next.1257.2
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 43, .LBB16_19
# %bb.12:                               # %next.1257.2
                                        #   in Loop: Header=BB16_1 Depth=1
    cije	%r10, 45, .LBB16_19
# %bb.13:                               # %next.1257.3
                                        #   in Loop: Header=BB16_1 Depth=1
    la	%r2, 4(%r2)
    j	.LBB16_1
.LBB16_14:                              # %bb.direct
    lgr	%r2, %r13
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB16_24
# %bb.15:                               # %next.1264
    lgrl	%r3, x86_rip_address@GOT
    lgr	%r2, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    lmg	%r9, %r15, 232(%r15)
    jg	asmx_render@PLT
.LBB16_16:                              # %bb.scan.bb.displacedsplitsplit_crit_edge
    lgr	%r9, %r2
    j	.LBB16_20
.LBB16_17:                              # %bb.displacedsplitsplitsplit
    la	%r9, 1(%r2)
    la	%r2, 1(%r2)
    j	.LBB16_20
.LBB16_18:                              # %next.1257.1.bb.displacedsplit_crit_edge
    la	%r9, 2(%r2)
    la	%r2, 2(%r2)
    j	.LBB16_20
.LBB16_19:                              # %next.1257.2.bb.displaced_crit_edge
    la	%r9, 3(%r2)
    la	%r2, 3(%r2)
.LBB16_20:                              # %bb.displaced
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB16_24
# %bb.21:                               # %next.1283
    mvi	0(%r9), 0
    lgr	%r2, %r13
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB16_23
# %bb.22:                               # %next.1290
    lgrl	%r3, x86_rip_displaced@GOT
    lgr	%r2, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    stc	%r10, 0(%r9)
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB16_23:                              # %bb.bad_name
    stc	%r10, 0(%r9)
.LBB16_24:                              # %common.ret
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end16:
    .size	x86_rip_relative, .Lfunc_end16-x86_rip_relative
    .cfi_endproc
                                        # -- End function
    .globl	x86_lea                         # -- Begin function x86_lea
    .p2align	1
    .type	x86_lea,@function
x86_lea:                                # @x86_lea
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
    lgr	%r0, %r5
    aghi	%r0, -12
    lghi	%r1, -6
    lghi	%r12, 0
    clgrjl	%r0, %r1, .LBB17_11
# %bb.1:                                # %next.1319
    lgr	%r10, %r5
    lgr	%r8, %r4
    lgr	%r9, %r2
    lgr	%r13, %r3
    lrvg	%r7, 0(%r4)
    lgrl	%r3, x86_lea_q@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    ltgr	%r11, %r2
    jlh	.LBB17_3
# %bb.2:                                # %next.1329
    lgrl	%r3, x86_lea_l@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB17_11
.LBB17_3:                               # %bb.operands
    lrvg	%r2, 8(%r8)
    lgrl	%r3, x86_fs_name@GOT
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB17_11
# %bb.4:                                # %next.1347
    la	%r7, 8(%r8)
    aghi	%r10, -3
    sllg	%r1, %r10, 3
    lrvg	%r2, 0(%r1,%r7)
    cli	0(%r2), 44
    jlh	.LBB17_11
# %bb.5:                                # %next.1362
    lrvg	%r2, 16(%r1,%r8)
    lghi	%r3, 52
    cgije	%r11, 0, .LBB17_7
# %bb.6:                                # %next.1362
    lghi	%r3, 56
.LBB17_7:                               # %next.1362
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB17_11
# %bb.8:                                # %next.1376
    lgr	%r8, %r2
    lgr	%r2, %r9
    lgr	%r3, %r7
    lgr	%r4, %r10
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB17_11
# %bb.9:                                # %next.1389
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r3, %r8, 32
    srlg	%r5, %r8, 40
    srlg	%r14, %r8, 48
    srlg	%r12, %r8, 56
    lgr	%r4, %r13
    stc	%r8, 8(%r13)
    srl	%r8, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r3, 12(%r13)
    lgrl	%r3, x86_lea_address@GOT
    stc	%r8, 11(%r13)
    stc	%r1, 10(%r13)
    lghi	%r5, 0
    stc	%r0, 9(%r13)
    brasl	%r14, asmx_render@PLT
    lghi	%r12, 1
    cgijlh	%r11, 0, .LBB17_11
# %bb.10:                               # %next.1403
    lgrl	%r3, x86_load_trunc@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
.LBB17_11:                              # %common.ret
    lgr	%r2, %r12
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end17:
    .size	x86_lea, .Lfunc_end17-x86_lea
    .cfi_endproc
                                        # -- End function
    .globl	x86_got                         # -- Begin function x86_got
    .p2align	1
    .type	x86_got,@function
x86_got:                                # @x86_got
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
    lghi	%r13, 0
    cgijlh	%r5, 7, .LBB18_26
# %bb.1:                                # %next.1422
    lgr	%r11, %r4
    lgr	%r12, %r2
    lgr	%r9, %r3
    lrvg	%r2, 0(%r4)
    lgrl	%r3, x86_move_q@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB18_26
# %bb.2:                                # %next.1432
    lrvg	%r2, 24(%r11)
    lgrl	%r3, x86_rip_name@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB18_26
# %bb.3:                                # %next.1442
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 40
    jlh	.LBB18_26
# %bb.4:                                # %next.1450
    lrvg	%r1, 32(%r11)
    cli	0(%r1), 41
    jlh	.LBB18_26
# %bb.5:                                # %next.1458
    lrvg	%r1, 40(%r11)
    cli	0(%r1), 44
    jlh	.LBB18_26
# %bb.6:                                # %next.1466
    lrvg	%r2, 48(%r11)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB18_26
# %bb.7:                                # %next.1474
    lrvg	%r11, 8(%r11)
    lgr	%r10, %r11
.LBB18_8:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r10)
    cije	%r0, 0, .LBB18_26
# %bb.9:                                # %bb.scan
                                        #   in Loop: Header=BB18_8 Depth=1
    cije	%r0, 64, .LBB18_17
# %bb.10:                               # %next.1485
                                        #   in Loop: Header=BB18_8 Depth=1
    llc	%r0, 1(%r10)
    cije	%r0, 0, .LBB18_26
# %bb.11:                               # %next.1485
                                        #   in Loop: Header=BB18_8 Depth=1
    cije	%r0, 64, .LBB18_18
# %bb.12:                               # %next.1485.1
                                        #   in Loop: Header=BB18_8 Depth=1
    llc	%r0, 2(%r10)
    cije	%r0, 0, .LBB18_26
# %bb.13:                               # %next.1485.1
                                        #   in Loop: Header=BB18_8 Depth=1
    cije	%r0, 64, .LBB18_19
# %bb.14:                               # %next.1485.2
                                        #   in Loop: Header=BB18_8 Depth=1
    llc	%r0, 3(%r10)
    cije	%r0, 0, .LBB18_26
# %bb.15:                               # %next.1485.2
                                        #   in Loop: Header=BB18_8 Depth=1
    cije	%r0, 64, .LBB18_20
# %bb.16:                               # %next.1485.3
                                        #   in Loop: Header=BB18_8 Depth=1
    la	%r10, 4(%r10)
    j	.LBB18_8
.LBB18_17:                              # %bb.scan.bb.suffixsplitsplit_crit_edge
    lgr	%r7, %r2
    lgr	%r8, %r10
    j	.LBB18_21
.LBB18_18:                              # %bb.suffixsplitsplitsplit
    lgr	%r7, %r2
    la	%r8, 1(%r10)
    la	%r10, 1(%r10)
    j	.LBB18_21
.LBB18_19:                              # %next.1485.1.bb.suffixsplit_crit_edge
    lgr	%r7, %r2
    la	%r8, 2(%r10)
    la	%r10, 2(%r10)
    j	.LBB18_21
.LBB18_20:                              # %next.1485.2.bb.suffix_crit_edge
    lgr	%r7, %r2
    la	%r8, 3(%r10)
    la	%r10, 3(%r10)
.LBB18_21:                              # %bb.suffix
    lgrl	%r3, x86_got_suffix@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB18_23
# %bb.22:                               # %next.1495
    lgrl	%r3, x86_got_suffix_lower@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB18_26
.LBB18_23:                              # %bb.address
    mvi	0(%r8), 0
    lgr	%r2, %r11
    brasl	%r14, asmx_is_data_name@PLT
    ltgr	%r13, %r2
    je	.LBB18_25
# %bb.24:                               # %next.1510
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r2, %r7, 32
    srlg	%r3, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    lgr	%r4, %r9
    stc	%r7, 8(%r9)
    srl	%r7, 24
    stc	%r14, 15(%r9)
    stc	%r5, 14(%r9)
    stc	%r3, 13(%r9)
    lgrl	%r3, x86_got_address@GOT
    stc	%r2, 12(%r9)
    stc	%r7, 11(%r9)
    stc	%r1, 10(%r9)
    stc	%r0, 9(%r9)
    lgr	%r2, %r12
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
.LBB18_25:                              # %bb.restore
    mvi	0(%r8), 64
.LBB18_26:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end18:
    .size	x86_got, .Lfunc_end18-x86_got
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_memory                 # -- Begin function asmx_x86_memory
    .p2align	1
    .type	asmx_x86_memory,@function
asmx_x86_memory:                        # @asmx_x86_memory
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
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r0, %r5
    aghi	%r0, -12
    lghi	%r1, -6
    lghi	%r12, 0
    clgrjl	%r0, %r1, .LBB19_19
# %bb.1:                                # %next.1540
    lgr	%r10, %r4
    lgr	%r9, %r2
    lgr	%r7, %r5
    lgr	%r13, %r3
    larl	%r1, x86_memory_codes@GOT
    lghi	%r6, 16
    ag	%r6, 0(%r1)
    lrvg	%r11, 0(%r4)
.LBB19_2:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r6
    aghi	%r3, -16
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB19_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB19_2 Depth=1
    cli	16(%r6), 0
    la	%r6, 32(%r6)
    jlh	.LBB19_2
    j	.LBB19_19
.LBB19_4:                               # %asmx_x86_find.exit
    cgije	%r6, 16, .LBB19_19
# %bb.5:                                # %next.1551
    lrvg	%r8, 8(%r10)
    cli	0(%r8), 37
    llgc	%r11, 8(%r6)
    jlh	.LBB19_7
# %bb.6:                                # %next.1561
    lgrl	%r3, x86_fs_name@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB19_14
.LBB19_7:                               # %bb.load_instruction
    cliy	-8(%r6), 0
    je	.LBB19_19
# %bb.8:                                # %next.1573
    la	%r8, 8(%r10)
    aghi	%r7, -3
    sllg	%r1, %r7, 3
    lrvg	%r2, 0(%r1,%r8)
    cli	0(%r2), 44
    jlh	.LBB19_19
# %bb.9:                                # %next.1588
    lrvg	%r2, 16(%r1,%r10)
    lgr	%r3, %r11
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB19_19
# %bb.10:                               # %next.1600
    lgr	%r11, %r2
    lgr	%r2, %r9
    lgr	%r3, %r8
    lgr	%r4, %r7
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB19_19
# %bb.11:                               # %next.1613
    cli	9(%r6), 116
    lay	%r6, -8(%r6)
    lgrl	%r3, x86_load@GOT
    ipm	%r12
    afi	%r12, 1879048192
    srl	%r12, 31
.LBB19_12:                              # %bb.render
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r5, %r6, 32
    srlg	%r14, %r6, 40
    srlg	%r10, %r6, 48
    srlg	%r9, %r6, 56
    lgr	%r4, %r13
    stc	%r6, 0(%r13)
    srl	%r6, 24
    stc	%r9, 7(%r13)
    stc	%r10, 6(%r13)
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r6, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r5, %r11, 32
    srlg	%r14, %r11, 40
    srlg	%r10, %r11, 48
    srlg	%r9, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r9, 15(%r13)
    stc	%r10, 14(%r13)
    stc	%r14, 13(%r13)
    stc	%r5, 12(%r13)
    stc	%r11, 11(%r13)
    stc	%r1, 10(%r13)
    lghi	%r5, 0
    stc	%r0, 9(%r13)
    brasl	%r14, asmx_render@PLT
    chi	%r12, 0
    lghi	%r12, 1
    jlh	.LBB19_19
# %bb.13:                               # %next.1673
    lgrl	%r3, x86_load_trunc@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    j	.LBB19_19
.LBB19_14:                              # %bb.store_instruction
    cli	0(%r6), 0
    je	.LBB19_19
# %bb.15:                               # %next.1624
    lgr	%r2, %r8
    lgr	%r3, %r11
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB19_19
# %bb.16:                               # %next.1631
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB19_19
# %bb.17:                               # %next.1639
    lgr	%r11, %r2
    aghi	%r7, -3
    la	%r3, 24(%r10)
    lgr	%r2, %r9
    lgr	%r4, %r7
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB19_19
# %bb.18:
    lgrl	%r3, x86_store@GOT
    lhi	%r12, 1
    j	.LBB19_12
.LBB19_19:                              # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end19:
    .size	asmx_x86_memory, .Lfunc_end19-asmx_x86_memory
    .cfi_endproc
                                        # -- End function
    .globl	x86_memory_alu                  # -- Begin function x86_memory_alu
    .p2align	1
    .type	x86_memory_alu,@function
x86_memory_alu:                         # @x86_memory_alu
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
    lgr	%r0, %r5
    aghi	%r0, -12
    lghi	%r1, -6
    lghi	%r12, 0
    clgrjl	%r0, %r1, .LBB20_12
# %bb.1:                                # %next.1695
    lgr	%r10, %r5
    lgr	%r8, %r4
    lgr	%r7, %r2
    lgr	%r13, %r3
    lrvg	%r11, 0(%r4)
    lgrl	%r9, x86_memory_alu_codes@GOT
.LBB20_2:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB20_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB20_2 Depth=1
    cli	17(%r9), 0
    la	%r9, 17(%r9)
    jlh	.LBB20_2
    j	.LBB20_12
.LBB20_4:                               # %asmx_x86_find.exit
    cgije	%r9, 0, .LBB20_12
# %bb.5:                                # %next.1706
    aghi	%r10, -3
    sllg	%r1, %r10, 3
    lrvg	%r2, 8(%r1,%r8)
    cli	0(%r2), 44
    jlh	.LBB20_12
# %bb.6:                                # %next.1723
    lb	%r0, 16(%r9)
    lrvg	%r2, 16(%r1,%r8)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    llgcr	%r3, %r0
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB20_12
# %bb.7:                                # %next.1735
    lgr	%r11, %r2
    la	%r3, 8(%r8)
    lgr	%r2, %r7
    lgr	%r4, %r10
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB20_12
# %bb.8:                                # %next.1748
    la	%r0, 8(%r9)
    lr	%r3, %r0
    srl	%r3, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r10, 7(%r13)
    stc	%r12, 6(%r13)
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r3, 1(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r3, %r11
    srl	%r3, 16
    srlg	%r4, %r11, 32
    srlg	%r5, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r12, %r11, 56
    stc	%r11, 8(%r13)
    srl	%r11, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r11, 11(%r13)
    stc	%r3, 10(%r13)
    lg	%r3, 160(%r15)                  # 8-byte Reload
    llcr	%r3, %r3
    stc	%r0, 9(%r13)
    cijlh	%r3, 56, .LBB20_10
# %bb.9:
    lgrl	%r3, x86_memory_alu_wide@GOT
    j	.LBB20_11
.LBB20_10:                              # %next.1748
    lgrl	%r3, x86_memory_alu_word@GOT
.LBB20_11:                              # %next.1748
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    mvi	0(%r6), 0
    lghi	%r12, 1
.LBB20_12:                              # %common.ret
    lgr	%r2, %r12
    lmg	%r7, %r15, 224(%r15)
    br	%r14
.Lfunc_end20:
    .size	x86_memory_alu, .Lfunc_end20-x86_memory_alu
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_full             # -- Begin function asmx_lower_x86_full
    .p2align	1
    .type	asmx_lower_x86_full,@function
asmx_lower_x86_full:                    # @asmx_lower_x86_full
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
    lgr	%r12, %r5
    lgr	%r13, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    brasl	%r14, asmx_x86_control@PLT
    cgije	%r2, 0, .LBB21_2
.LBB21_1:
    lghi	%r2, 1
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB21_2:                               # %next.1794
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, x86_got@PLT
    cgije	%r2, 0, .LBB21_4
.LBB21_3:                               # %bb.done
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB21_4:                               # %next.1805
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_x86_memory@PLT
    cgijlh	%r2, 0, .LBB21_1
# %bb.5:                                # %next.1816
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, x86_memory_alu@PLT
    cgijlh	%r2, 0, .LBB21_1
# %bb.6:                                # %next.1829
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, x86_lea@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    jlh	.LBB21_3
# %bb.7:                                # %next.1840
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_lower_x86@PLT
    cgije	%r2, 0, .LBB21_12
# %bb.8:                                # %next.1851
    lrvg	%r1, 0(%r13)
    cli	0(%r1), 109
    jlh	.LBB21_11
# %bb.9:                                # %next.1859
    cli	1(%r1), 111
    jlh	.LBB21_11
# %bb.10:                               # %next.1865
    cli	2(%r1), 118
    je	.LBB21_3
.LBB21_11:                              # %bb.clobber
    mvi	0(%r6), 0
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB21_12:
    lghi	%r2, 0
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end21:
    .size	asmx_lower_x86_full, .Lfunc_end21-asmx_lower_x86_full
    .cfi_endproc
                                        # -- End function
    .type	x86_compare_codes,@object       # @x86_compare_codes
    .section	.rodata,"a",@progbits
    .globl	x86_compare_codes
x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_compare_codes, 100

    .type	x86_branch_codes,@object        # @x86_branch_codes
    .globl	x86_branch_codes
x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_branch_codes, 480

    .type	x86_memory_codes,@object        # @x86_memory_codes
    .globl	x86_memory_codes
x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_memory_codes, 448

    .type	x86_compare_wide,@object        # @x86_compare_wide
    .globl	x86_compare_wide
x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"
    .size	x86_compare_wide, 48

    .type	x86_compare_word,@object        # @x86_compare_word
    .globl	x86_compare_word
x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"
    .size	x86_compare_word, 52

    .type	x86_test_wide,@object           # @x86_test_wide
    .globl	x86_test_wide
x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"
    .size	x86_test_wide, 51

    .type	x86_test_word,@object           # @x86_test_word
    .globl	x86_test_word
x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"
    .size	x86_test_word, 53

    .type	x86_condition,@object           # @x86_condition
    .globl	x86_condition
x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"
    .size	x86_condition, 44

    .type	x86_condition_sign,@object      # @x86_condition_sign
    .globl	x86_condition_sign
x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"
    .size	x86_condition_sign, 120

    .type	x86_branch,@object              # @x86_branch
    .globl	x86_branch
x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"
    .size	x86_branch, 31

    .type	x86_branch_jump,@object         # @x86_branch_jump
    .globl	x86_branch_jump
x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"
    .size	x86_branch_jump, 20

    .type	x86_jmp,@object                 # @x86_jmp
    .globl	x86_jmp
x86_jmp:
    .asciz	"jmp"
    .size	x86_jmp, 4

    .type	x86_jmpq,@object                # @x86_jmpq
    .globl	x86_jmpq
x86_jmpq:
    .asciz	"jmpq"
    .size	x86_jmpq, 5

    .type	x86_cmov,@object                # @x86_cmov
    .globl	x86_cmov
x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"
    .size	x86_cmov, 35

    .type	x86_set_value,@object           # @x86_set_value
    .globl	x86_set_value
x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"
    .size	x86_set_value, 24

    .type	x86_movzbl,@object              # @x86_movzbl
    .globl	x86_movzbl
x86_movzbl:
    .asciz	"movzbl"
    .size	x86_movzbl, 7

    .type	x86_movzbq,@object              # @x86_movzbq
    .globl	x86_movzbq
x86_movzbq:
    .asciz	"movzbq"
    .size	x86_movzbq, 7

    .type	x86_load,@object                # @x86_load
    .globl	x86_load
x86_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	x86_load, 19

    .type	x86_store,@object               # @x86_store
    .globl	x86_store
x86_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	x86_store, 19

    .type	x86_load_trunc,@object          # @x86_load_trunc
    .globl	x86_load_trunc
x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"
    .size	x86_load_trunc, 18

    .type	x86_zero_offset,@object         # @x86_zero_offset
    .globl	x86_zero_offset
x86_zero_offset:
    .asciz	"0"
    .size	x86_zero_offset, 2

    .type	x86_rip_name,@object            # @x86_rip_name
    .globl	x86_rip_name
x86_rip_name:
    .asciz	"%rip"
    .size	x86_rip_name, 5

    .type	x86_rip_slot,@object            # @x86_rip_slot
    .globl	x86_rip_slot
x86_rip_slot:
    .asciz	"__asmx_rip_address"
    .size	x86_rip_slot, 19

    .type	x86_index_slot,@object          # @x86_index_slot
    .globl	x86_index_slot
x86_index_slot:
    .asciz	"__asmx_x86_indexed"
    .size	x86_index_slot, 19

    .type	x86_index_address,@object       # @x86_index_address
    .globl	x86_index_address
x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"
    .size	x86_index_address, 87

    .type	x86_fs_name,@object             # @x86_fs_name
    .globl	x86_fs_name
x86_fs_name:
    .asciz	"%fs"
    .size	x86_fs_name, 4

    .type	x86_tls_slot,@object            # @x86_tls_slot
    .globl	x86_tls_slot
x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"
    .size	x86_tls_slot, 23

    .type	x86_tls_address,@object         # @x86_tls_address
    .globl	x86_tls_address
x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	x86_tls_address, 27

    .type	x86_tls_displaced,@object       # @x86_tls_displaced
    .globl	x86_tls_displaced
x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"
    .size	x86_tls_displaced, 32

    .type	x86_tls_kill_base,@object       # @x86_tls_kill_base
    .globl	x86_tls_kill_base
x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"
    .size	x86_tls_kill_base, 19

    .type	x86_initial_tls_slot,@object    # @x86_initial_tls_slot
    .globl	x86_initial_tls_slot
x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"
    .size	x86_initial_tls_slot, 23

    .type	x86_initial_relocation,@object  # @x86_initial_relocation
    .globl	x86_initial_relocation
x86_initial_relocation:
    .asciz	"@GOTTPOFF"
    .size	x86_initial_relocation, 10

    .type	x86_initial_relocation_lower,@object # @x86_initial_relocation_lower
    .globl	x86_initial_relocation_lower
x86_initial_relocation_lower:
    .asciz	"@gottpoff"
    .size	x86_initial_relocation_lower, 10

    .type	x86_add_q,@object               # @x86_add_q
    .globl	x86_add_q
x86_add_q:
    .asciz	"addq"
    .size	x86_add_q, 5

    .type	x86_rip_address,@object         # @x86_rip_address
    .globl	x86_rip_address
x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"
    .size	x86_rip_address, 33

    .type	x86_rip_displaced,@object       # @x86_rip_displaced
    .globl	x86_rip_displaced
x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"
    .size	x86_rip_displaced, 38

    .type	x86_lea_address,@object         # @x86_lea_address
    .globl	x86_lea_address
x86_lea_address:
    .asciz	"    add #b, #c, #d\n"
    .size	x86_lea_address, 20

    .type	x86_lea_q,@object               # @x86_lea_q
    .globl	x86_lea_q
x86_lea_q:
    .asciz	"leaq"
    .size	x86_lea_q, 5

    .type	x86_lea_l,@object               # @x86_lea_l
    .globl	x86_lea_l
x86_lea_l:
    .asciz	"leal"
    .size	x86_lea_l, 5

    .type	x86_move_q,@object              # @x86_move_q
    .globl	x86_move_q
x86_move_q:
    .asciz	"movq"
    .size	x86_move_q, 5

    .type	x86_got_suffix,@object          # @x86_got_suffix
    .globl	x86_got_suffix
x86_got_suffix:
    .asciz	"@GOTPCREL"
    .size	x86_got_suffix, 10

    .type	x86_got_suffix_lower,@object    # @x86_got_suffix_lower
    .globl	x86_got_suffix_lower
x86_got_suffix_lower:
    .asciz	"@gotpcrel"
    .size	x86_got_suffix_lower, 10

    .type	x86_got_address,@object         # @x86_got_address
    .globl	x86_got_address
x86_got_address:
    .asciz	"    addr #b, #s\n"
    .size	x86_got_address, 17

    .type	x86_memory_alu_codes,@object    # @x86_memory_alu_codes
    .globl	x86_memory_alu_codes
x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"
    .size	x86_memory_alu_codes, 205

    .type	x86_memory_alu_wide,@object     # @x86_memory_alu_wide
    .globl	x86_memory_alu_wide
x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"
    .size	x86_memory_alu_wide, 71

    .type	x86_memory_alu_word,@object     # @x86_memory_alu_word
    .globl	x86_memory_alu_word
x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"
    .size	x86_memory_alu_word, 71

    .section	".note.GNU-stack","",@progbits
