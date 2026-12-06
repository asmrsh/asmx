    .file	"<stdin>"
    .text
    .globl	asmx_native_label               # -- Begin function asmx_native_label
    .p2align	1
    .type	asmx_native_label,@function
asmx_native_label:                      # @asmx_native_label
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	0(%r2), 46
    jlh	.LBB0_2
# %bb.1:                                # %next.6
    la	%r13, 1(%r2)
    lgr	%r2, %r13
    brasl	%r14, asmx_is_identifier@PLT
    cgijlh	%r2, 0, .LBB0_3
.LBB0_2:                                # %bb.invalid
    lghi	%r13, 0
.LBB0_3:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_native_label, .Lfunc_end0-asmx_native_label
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_table                 # -- Begin function asmx_risc_table
    .p2align	1
    .type	asmx_risc_table,@function
asmx_risc_table:                        # @asmx_risc_table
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
    cli	0(%r2), 0
    lghi	%r13, 0
    je	.LBB1_5
# %bb.1:                                # %next.22.preheader
    lgr	%r12, %r2
    lgr	%r11, %r3
.LBB1_2:                                # %next.22
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.3:                                # %next.29
                                        #   in Loop: Header=BB1_2 Depth=1
    cli	20(%r12), 0
    la	%r12, 20(%r12)
    jlh	.LBB1_2
    j	.LBB1_5
.LBB1_4:
    lgr	%r13, %r12
.LBB1_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_risc_table, .Lfunc_end1-asmx_risc_table
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_flow                  # -- Begin function asmx_risc_flow
    .p2align	1
    .type	asmx_risc_flow,@function
asmx_risc_flow:                         # @asmx_risc_flow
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
    lgr	%r10, %r5
    lgr	%r11, %r4
    cgijlh	%r6, 2, .LBB2_2
# %bb.1:
    lgrl	%r9, arm_flow@GOT
    j	.LBB2_3
.LBB2_2:                                # %entry
    lgrl	%r9, rv_flow@GOT
.LBB2_3:                                # %entry
    cli	0(%r9), 0
    lghi	%r12, 0
    je	.LBB2_39
# %bb.4:                                # %next.22.i.preheader
    lgr	%r7, %r2
    lgr	%r13, %r3
    lrvg	%r8, 0(%r11)
.LBB2_5:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_7
# %bb.6:                                # %next.29.i
                                        #   in Loop: Header=BB2_5 Depth=1
    cli	20(%r9), 0
    la	%r9, 20(%r9)
    jlh	.LBB2_5
    j	.LBB2_39
.LBB2_7:                                # %asmx_risc_table.exit
    cgije	%r9, 0, .LBB2_39
# %bb.8:                                # %next.54
    llc	%r0, 16(%r9)
    la	%r9, 8(%r9)
    cije	%r0, 98, .LBB2_21
# %bb.9:                                # %next.54
    cijlh	%r0, 100, .LBB2_28
# %bb.10:                               # %bb.binary_branch
    cgijlh	%r10, 6, .LBB2_39
# %bb.11:                               # %next.130
    lrvg	%r2, 8(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB2_39
# %bb.12:                               # %next.137
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 44
    jlh	.LBB2_39
# %bb.13:                               # %next.145
    lgr	%r8, %r2
    lrvg	%r2, 24(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB2_39
# %bb.14:                               # %next.152
    lrvg	%r1, 32(%r11)
    cli	0(%r1), 44
    jlh	.LBB2_39
# %bb.15:                               # %next.160
    lrvg	%r11, 40(%r11)
    cli	0(%r11), 46
    jlh	.LBB2_39
# %bb.16:                               # %next.6.i71
    lgr	%r10, %r2
    lgr	%r2, %r11
    algfi	%r2, 1
    brasl	%r14, asmx_is_identifier@PLT
    algfi	%r11, 1
    jnle	.LBB2_39
# %bb.17:                               # %next.6.i71
    cgije	%r2, 0, .LBB2_39
# %bb.18:                               # %next.167
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 0(%r13)
    lr	%r12, %r9
    srl	%r12, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r12, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 8(%r13)
    srl	%r8, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r8, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 16(%r13)
    srl	%r10, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r10, 19(%r13)
    stc	%r2, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r2, %r11
    srl	%r2, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 24(%r13)
    srl	%r11, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    stc	%r11, 27(%r13)
    stc	%r2, 26(%r13)
    stc	%r0, 25(%r13)
    cgijlh	%r6, 11, .LBB2_41
# %bb.19:                               # %next.184
    cli	0(%r9), 115
    lgr	%r2, %r7
    jlh	.LBB2_42
# %bb.20:
    lgrl	%r3, flow_rv32_signed@GOT
    j	.LBB2_27
.LBB2_21:                               # %bb.simple_jump
    cgijlh	%r10, 2, .LBB2_39
# %bb.22:                               # %next.195
    lrvg	%r11, 8(%r11)
    cli	0(%r11), 46
    jlh	.LBB2_39
# %bb.23:                               # %next.6.i82
    lgr	%r2, %r11
    algfi	%r2, 1
    brasl	%r14, asmx_is_identifier@PLT
    algfi	%r11, 1
    jnle	.LBB2_39
# %bb.24:                               # %next.6.i82
    cgije	%r2, 0, .LBB2_39
# %bb.25:                               # %next.202
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 0(%r13)
    srl	%r9, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r9, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r2, %r11
    srl	%r2, 16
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
    lgrl	%r3, flow_jump@GOT
    stc	%r11, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r0, 9(%r13)
.LBB2_26:                               # %bb.render
    lgr	%r2, %r7
.LBB2_27:                               # %bb.render
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r12, 1
    j	.LBB2_39
.LBB2_28:                               # %next.66
    cgijlh	%r10, 4, .LBB2_39
# %bb.29:                               # %next.70
    lrvg	%r2, 8(%r11)
    lghi	%r10, 120
    cgijlh	%r6, 2, .LBB2_32
# %bb.30:                               # %next.74
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jl	.LBB2_39
# %bb.31:
    llgcr	%r10, %r0
.LBB2_32:                               # %bb.single_register
    lgr	%r3, %r10
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_risc_operand@PLT
    cgije	%r2, 0, .LBB2_39
# %bb.33:                               # %next.96
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 44
    jlh	.LBB2_39
# %bb.34:                               # %next.104
    lrvg	%r11, 24(%r11)
    cli	0(%r11), 46
    jlh	.LBB2_39
# %bb.35:                               # %next.6.i
    lgr	%r8, %r2
    lgr	%r2, %r11
    algfi	%r2, 1
    brasl	%r14, asmx_is_identifier@PLT
    algfi	%r11, 1
    jnle	.LBB2_39
# %bb.36:                               # %next.6.i
    cgije	%r2, 0, .LBB2_39
# %bb.37:                               # %next.111
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 0(%r13)
    srl	%r9, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r9, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 8(%r13)
    srl	%r8, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r8, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r2, %r11
    srl	%r2, 16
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
    stc	%r2, 18(%r13)
    stc	%r0, 17(%r13)
    cgijlh	%r10, 119, .LBB2_40
# %bb.38:
    lgrl	%r3, flow_narrow_branch@GOT
    j	.LBB2_26
.LBB2_39:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB2_40:                               # %next.111
    lgrl	%r3, flow_branch@GOT
    j	.LBB2_26
.LBB2_41:
    lgrl	%r3, flow_compare@GOT
    j	.LBB2_26
.LBB2_42:                               # %next.184
    lgrl	%r3, flow_compare@GOT
    j	.LBB2_27
.Lfunc_end2:
    .size	asmx_risc_flow, .Lfunc_end2-asmx_risc_flow
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_memory                # -- Begin function asmx_risc_memory
    .p2align	1
    .type	asmx_risc_memory,@function
asmx_risc_memory:                       # @asmx_risc_memory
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
    lghi	%r0, 0
    clgijl	%r5, 6, .LBB3_41
# %bb.1:                                # %next.230
    cgijlh	%r6, 2, .LBB3_3
# %bb.2:
    lgrl	%r12, arm_mem@GOT
    cli	0(%r12), 0
    jlh	.LBB3_4
    j	.LBB3_41
.LBB3_3:                                # %next.230
    lgrl	%r12, rv_mem@GOT
    cli	0(%r12), 0
    je	.LBB3_41
.LBB3_4:                                # %next.22.i.preheader
    lgr	%r8, %r5
    lgr	%r9, %r2
    lgr	%r13, %r3
    lgr	%r7, %r4
    lrvg	%r11, 0(%r4)
.LBB3_5:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_8
# %bb.6:                                # %next.29.i
                                        #   in Loop: Header=BB3_5 Depth=1
    cli	20(%r12), 0
    la	%r12, 20(%r12)
    jlh	.LBB3_5
.LBB3_7:
    lghi	%r0, 0
    j	.LBB3_41
.LBB3_8:                                # %asmx_risc_table.exit
    lghi	%r0, 0
    cgije	%r12, 0, .LBB3_41
# %bb.9:                                # %next.243
    lgr	%r1, %r7
    lrvg	%r2, 16(%r7)
    cli	0(%r2), 44
    jlh	.LBB3_41
# %bb.10:                               # %next.255
    lb	%r11, 16(%r12)
    lrvg	%r2, 8(%r1)
    la	%r10, 8(%r12)
    cgijlh	%r6, 2, .LBB3_20
# %bb.11:                               # %next.259
    lb	%r6, 0(%r2)
    lr	%r1, %r6
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jl	.LBB3_41
# %bb.12:                               # %next.270
    llgcr	%r3, %r6
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB3_7
# %bb.13:                               # %next.279
    cli	0(%r2), 48
    lghi	%r0, 0
    je	.LBB3_41
# %bb.14:                               # %next.285
    lrvg	%r3, 24(%r7)
    cli	0(%r3), 91
    jlh	.LBB3_41
# %bb.15:                               # %next.293
    stg	%r2, 168(%r15)                  # 8-byte Spill
    lrvg	%r2, 32(%r7)
    lghi	%r3, 120
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB3_7
# %bb.16:                               # %next.303
    cgije	%r8, 6, .LBB3_28
# %bb.17:                               # %next.303
    lghi	%r0, 0
    cgijlh	%r8, 8, .LBB3_41
# %bb.18:                               # %next.311
    lgr	%r1, %r7
    lrvg	%r3, 40(%r7)
    cli	0(%r3), 44
    jlh	.LBB3_41
# %bb.19:                               # %next.319
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lrvg	%r1, 48(%r1)
    cli	0(%r1), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r12, %r0, 63, 191, 33
    agr	%r12, %r1
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    lgr	%r3, %r13
    ltgr	%r1, %r2
    lghi	%r0, 0
    lgr	%r2, %r9
    lghi	%r4, 56
    lg	%r1, 168(%r15)                  # 8-byte Reload
    jlh	.LBB3_29
    j	.LBB3_41
.LBB3_20:                               # %bb.riscv
    cgijlh	%r8, 7, .LBB3_41
# %bb.21:                               # %next.364
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_7
# %bb.22:                               # %next.369
    cli	0(%r2), 48
    je	.LBB3_7
# %bb.23:                               # %next.375
    lgr	%r8, %r2
    lrvg	%r12, 24(%r7)
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_7
# %bb.24:                               # %next.384
    lrvg	%r2, 32(%r7)
    cli	0(%r2), 40
    jlh	.LBB3_7
# %bb.25:                               # %next.392
    lrvg	%r2, 40(%r7)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_7
# %bb.26:                               # %next.399
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lrvg	%r1, 48(%r7)
    cli	0(%r1), 41
    lghi	%r0, 0
    jlh	.LBB3_41
# %bb.27:                               # %next.407
    lgr	%r3, %r13
    lgr	%r2, %r9
    lgr	%r1, %r8
    cghi	%r6, 11
    ipm	%r9
    afi	%r9, 1879048192
    srl	%r9, 31
    llcr	%r0, %r11
    chi	%r0, 116
    ipm	%r0
    afi	%r0, -268435456
    rosbg	%r9, %r0, 63, 63, 33
    j	.LBB3_36
.LBB3_28:
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lgrl	%r12, memory_zero@GOT
    lghi	%r4, 40
    lgr	%r3, %r13
    lgr	%r2, %r9
    lghi	%r0, 0
    lg	%r1, 168(%r15)                  # 8-byte Reload
.LBB3_29:                               # %bb.arm_end
    lrvg	%r4, 0(%r4,%r7)
    cli	0(%r4), 93
    jlh	.LBB3_41
# %bb.30:                               # %next.346
    llcr	%r0, %r6
    lhi	%r9, 1
    cijlh	%r0, 119, .LBB3_36
# %bb.31:                               # %next.348
    llcr	%r0, %r11
    cije	%r0, 114, .LBB3_34
# %bb.32:                               # %next.348
    cijlh	%r0, 117, .LBB3_35
# %bb.33:                               # %bb.narrow_store
    lgrl	%r10, memory_w_store@GOT
    j	.LBB3_36
.LBB3_34:
    lgrl	%r10, memory_w_load@GOT
    j	.LBB3_36
.LBB3_35:                               # %next.356
    chi	%r0, 115
    ipm	%r9
    afi	%r9, 1879048192
    srl	%r9, 31
.LBB3_36:                               # %bb.choose
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r4, %r10
    srl	%r4, 16
    srlg	%r5, %r10, 32
    srlg	%r14, %r10, 40
    srlg	%r8, %r10, 48
    srlg	%r7, %r10, 56
    stc	%r10, 0(%r3)
    srl	%r10, 24
    stc	%r7, 7(%r3)
    stc	%r8, 6(%r3)
    stc	%r14, 5(%r3)
    stc	%r5, 4(%r3)
    stc	%r10, 3(%r3)
    stc	%r4, 2(%r3)
    stc	%r0, 1(%r3)
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r5, %r1, 32
    srlg	%r14, %r1, 40
    srlg	%r10, %r1, 48
    srlg	%r8, %r1, 56
    stc	%r1, 8(%r3)
    srl	%r1, 24
    stc	%r8, 15(%r3)
    stc	%r10, 14(%r3)
    stc	%r14, 13(%r3)
    stc	%r5, 12(%r3)
    stc	%r1, 11(%r3)
    stc	%r4, 10(%r3)
    stc	%r0, 9(%r3)
    lg	%r0, 160(%r15)                  # 8-byte Reload
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r10, %r0, 48
    srlg	%r8, %r0, 56
    stc	%r0, 16(%r3)
    srl	%r0, 24
    stc	%r8, 23(%r3)
    stc	%r10, 22(%r3)
    stc	%r14, 21(%r3)
    stc	%r5, 20(%r3)
    stc	%r0, 19(%r3)
    stc	%r4, 18(%r3)
    stc	%r1, 17(%r3)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r10, %r12, 56
    stc	%r12, 24(%r3)
    srl	%r12, 24
    stc	%r10, 31(%r3)
    stc	%r14, 30(%r3)
    stc	%r5, 29(%r3)
    stc	%r4, 28(%r3)
    stc	%r12, 27(%r3)
    stc	%r1, 26(%r3)
    nilf	%r11, 254
    stc	%r0, 25(%r3)
    cijlh	%r11, 116, .LBB3_38
# %bb.37:
    lgrl	%r3, memory_store@GOT
    j	.LBB3_39
.LBB3_38:                               # %bb.choose
    lgrl	%r3, memory_load@GOT
.LBB3_39:                               # %bb.choose
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r0, 1
    cijlh	%r9, 0, .LBB3_41
# %bb.40:                               # %next.448
    lgrl	%r3, memory_w_sign@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r0, 1
.LBB3_41:                               # %common.ret
    lgr	%r2, %r0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_risc_memory, .Lfunc_end3-asmx_risc_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc_full            # -- Begin function asmx_lower_risc_full
    .p2align	1
    .type	asmx_lower_risc_full,@function
asmx_lower_risc_full:                   # @asmx_lower_risc_full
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
    lgr	%r13, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    brasl	%r14, asmx_lower_risc@PLT
    cgije	%r2, 0, .LBB4_2
.LBB4_1:                                # %bb.done
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB4_2:                                # %next.477
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_risc_flow@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    jlh	.LBB4_1
# %bb.3:                                # %next.490
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_risc_memory@PLT
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_lower_risc_full, .Lfunc_end4-asmx_lower_risc_full
    .cfi_endproc
                                        # -- End function
    .type	arm_flow,@object                # @arm_flow
    .section	.rodata,"a",@progbits
    .globl	arm_flow
arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_flow, 80

    .type	rv_flow,@object                 # @rv_flow
    .globl	rv_flow
rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_flow, 200

    .type	arm_mem,@object                 # @arm_mem
    .globl	arm_mem
arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_mem, 240

    .type	rv_mem,@object                  # @rv_mem
    .globl	rv_mem
rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_mem, 240

    .type	flow_jump,@object               # @flow_jump
    .globl	flow_jump
flow_jump:
    .asciz	"    #a asmx_bb_#b\n"
    .size	flow_jump, 19

    .type	flow_branch,@object             # @flow_branch
    .globl	flow_branch
flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"
    .size	flow_branch, 23

    .type	flow_narrow_branch,@object      # @flow_narrow_branch
    .globl	flow_narrow_branch
flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"
    .size	flow_narrow_branch, 56

    .type	flow_rv32_signed,@object        # @flow_rv32_signed
    .globl	flow_rv32_signed
flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_rv32_signed, 155

    .type	flow_compare,@object            # @flow_compare
    .globl	flow_compare
flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_compare, 57

    .type	memory_load,@object             # @memory_load
    .globl	memory_load
memory_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	memory_load, 19

    .type	memory_store,@object            # @memory_store
    .globl	memory_store
memory_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	memory_store, 19

    .type	memory_zero,@object             # @memory_zero
    .globl	memory_zero
memory_zero:
    .asciz	"0"
    .size	memory_zero, 2

    .type	memory_w_load,@object           # @memory_w_load
    .globl	memory_w_load
memory_w_load:
    .asciz	"load32"
    .size	memory_w_load, 7

    .type	memory_w_store,@object          # @memory_w_store
    .globl	memory_w_store
memory_w_store:
    .asciz	"store32"
    .size	memory_w_store, 8

    .type	memory_w_sign,@object           # @memory_w_sign
    .globl	memory_w_sign
memory_w_sign:
    .asciz	"    mov32 #b, #b\n"
    .size	memory_w_sign, 18

    .section	".note.GNU-stack","",@progbits
