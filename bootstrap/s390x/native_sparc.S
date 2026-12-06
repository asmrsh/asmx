    .file	"<stdin>"
    .text
    .globl	sparc_register                  # -- Begin function sparc_register
    .p2align	1
    .type	sparc_register,@function
sparc_register:                         # @sparc_register
# %bb.0:                                # %entry
    cli	0(%r2), 37
    jlh	.LBB0_3
# %bb.1:                                # %next.7
    cli	3(%r2), 0
    jlh	.LBB0_3
# %bb.2:                                # %next.15
    lb	%r1, 2(%r2)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijle	%r0, 7, .LBB0_4
.LBB0_3:                                # %bb.invalid
    lghi	%r2, 0
    br	%r14
.LBB0_4:                                # %next.21
    lb	%r2, 1(%r2)
    llcr	%r2, %r2
    ahi	%r2, -103
    clijh	%r2, 8, .LBB0_3
# %bb.5:                                # %next.21
    llgfr	%r2, %r2
    sllg	%r2, %r2, 2
    larl	%r4, .LJTI0_0
    agf	%r4, 0(%r2,%r4)
    br	%r4
.LBB0_6:                                # %bb.global
    cgije	%r0, 0, .LBB0_16
# %bb.7:                                # %bb.global
    cgijlh	%r0, 1, .LBB0_3
# %bb.8:
    lgrl	%r2, sparc_g1@GOT
    br	%r14
.LBB0_9:                                # %bb.local
    cgije	%r3, 0, .LBB0_3
# %bb.10:
    lgrl	%r1, sparc_local@GOT
    j	.LBB0_18
.LBB0_11:                               # %bb.incoming
    cgije	%r3, 0, .LBB0_3
# %bb.12:                               # %bb.incoming
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB0_15
    j	.LBB0_3
.LBB0_13:                               # %bb.outgoing
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB0_3
# %bb.14:                               # %next.50
    cgijlh	%r3, 0, .LBB0_17
.LBB0_15:
    lgrl	%r1, sparc_out@GOT
    j	.LBB0_18
.LBB0_16:                               # %bb.zero
    lgrl	%r2, sparc_zero@GOT
    br	%r14
.LBB0_17:                               # %next.50
    lgrl	%r1, sparc_window_out@GOT
.LBB0_18:                               # %bb.selected
    sllg	%r2, %r0, 3
    agr	%r2, %r1
    br	%r14
.Lfunc_end0:
    .size	sparc_register, .Lfunc_end0-sparc_register
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_6-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_11-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_9-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_13-.LJTI0_0
                                        # -- End function
    .text
    .globl	sparc_operand                   # -- Begin function sparc_operand
    .p2align	1
    .type	sparc_operand,@function
sparc_operand:                          # @sparc_operand
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    cli	0(%r2), 37
    jlh	.LBB1_4
# %bb.1:                                # %next.7.i
    cli	3(%r13), 0
    jlh	.LBB1_3
# %bb.2:                                # %next.15.i
    lb	%r1, 2(%r13)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijle	%r0, 7, .LBB1_7
.LBB1_3:                                # %bb.invalid.i
    lghi	%r2, 0
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB1_4:                                # %next.71
    lgr	%r2, %r13
    lgr	%r3, %r4
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    jlh	.LBB1_6
# %bb.5:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB1_6:                                # %next.71
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB1_7:                                # %next.21.i
    lb	%r2, 1(%r13)
    llcr	%r2, %r2
    ahi	%r2, -103
    clijh	%r2, 8, .LBB1_3
# %bb.8:                                # %next.21.i
    llgfr	%r2, %r2
    sllg	%r2, %r2, 2
    larl	%r4, .LJTI1_0
    agf	%r4, 0(%r2,%r4)
    br	%r4
.LBB1_9:                                # %bb.global.i
    cgije	%r0, 1, .LBB1_19
# %bb.10:                               # %bb.global.i
    cgijlh	%r0, 0, .LBB1_3
# %bb.11:                               # %bb.zero.i
    lgrl	%r2, sparc_zero@GOT
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB1_12:                               # %bb.local.i
    cgije	%r3, 0, .LBB1_3
# %bb.13:
    lgrl	%r1, sparc_local@GOT
    j	.LBB1_21
.LBB1_14:                               # %bb.incoming.i
    cgije	%r3, 0, .LBB1_3
# %bb.15:                               # %bb.incoming.i
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB1_18
    j	.LBB1_3
.LBB1_16:                               # %bb.outgoing.i
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB1_3
# %bb.17:                               # %next.50.i
    cgijlh	%r3, 0, .LBB1_20
.LBB1_18:
    lgrl	%r1, sparc_out@GOT
    j	.LBB1_21
.LBB1_19:
    lgrl	%r2, sparc_g1@GOT
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB1_20:                               # %next.50.i
    lgrl	%r1, sparc_window_out@GOT
.LBB1_21:                               # %bb.selected.i
    sllg	%r2, %r0, 3
    agr	%r2, %r1
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end1:
    .size	sparc_operand, .Lfunc_end1-sparc_operand
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_9-.LJTI1_0
    .long	.LBB1_3-.LJTI1_0
    .long	.LBB1_14-.LJTI1_0
    .long	.LBB1_3-.LJTI1_0
    .long	.LBB1_3-.LJTI1_0
    .long	.LBB1_12-.LJTI1_0
    .long	.LBB1_3-.LJTI1_0
    .long	.LBB1_3-.LJTI1_0
    .long	.LBB1_16-.LJTI1_0
                                        # -- End function
    .text
    .globl	sparc_memory_address            # -- Begin function sparc_memory_address
    .p2align	1
    .type	sparc_memory_address,@function
sparc_memory_address:                   # @sparc_memory_address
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
    lrvg	%r14, 0(%r2)
    lb	%r0, 3(%r14)
    cgijlh	%r3, 1, .LBB2_8
# %bb.1:                                # %next.100
    tmll	%r0, 255
    lghi	%r2, 0
    je	.LBB2_29
# %bb.2:                                # %next.100
    llcr	%r1, %r0
    cije	%r1, 45, .LBB2_4
# %bb.3:                                # %next.100
    cijlh	%r1, 43, .LBB2_99
.LBB2_4:                                # %next.111
    mvi	3(%r14), 0
    cli	0(%r14), 37
    la	%r1, 3(%r14)
    jlh	.LBB2_6
# %bb.5:                                # %next.15.i
    lb	%r3, 2(%r14)
    llgcr	%r2, %r3
    aghi	%r2, -48
    clgijle	%r2, 7, .LBB2_44
.LBB2_6:                                # %bb.invalid.i
    lghi	%r13, 0
.LBB2_7:                                # %sparc_register.exit
    stc	%r0, 0(%r1)
    j	.LBB2_15
.LBB2_8:                                # %bb.spaced
    cli	0(%r14), 37
    jlh	.LBB2_11
# %bb.9:                                # %next.7.i100
    tmll	%r0, 255
    jne	.LBB2_11
# %bb.10:                               # %next.15.i110
    lb	%r1, 2(%r14)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijle	%r0, 7, .LBB2_49
.LBB2_11:                               # %bb.invalid.i98
    lghi	%r13, 0
.LBB2_12:                               # %sparc_register.exit136
    lgr	%r14, %r2
    lrvg	%r1, 8(%r2)
    llc	%r0, 0(%r1)
    lghi	%r2, 0
    cije	%r0, 45, .LBB2_14
# %bb.13:                               # %sparc_register.exit136
    cijlh	%r0, 43, .LBB2_99
.LBB2_14:                               # %next.147
    cgijlh	%r3, 2, .LBB2_25
.LBB2_15:                               # %bb.displacement
    llcr	%r0, %r0
    cijlh	%r0, 43, .LBB2_37
# %bb.16:                               # %bb.displacement
    lb	%r0, 1(%r1)
    llcr	%r2, %r0
    la	%r3, 1(%r1)
    cijlh	%r2, 37, .LBB2_37
.LBB2_17:                               # %bb.index_operand
    llcr	%r0, %r0
    cijlh	%r0, 37, .LBB2_36
# %bb.18:                               # %next.7.i143
    cli	3(%r3), 0
    lghi	%r2, 0
    jlh	.LBB2_99
# %bb.19:                               # %next.15.i153
    lb	%r1, 2(%r3)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijh	%r0, 7, .LBB2_99
# %bb.20:                               # %next.21.i161
    lb	%r3, 1(%r3)
    llcr	%r3, %r3
    ahi	%r3, -103
    clijh	%r3, 8, .LBB2_99
# %bb.21:                               # %next.21.i161
    llgfr	%r3, %r3
    sllg	%r3, %r3, 2
    larl	%r14, .LJTI2_2
    agf	%r14, 0(%r3,%r14)
    br	%r14
.LBB2_22:                               # %bb.global.i177
    cgije	%r0, 1, .LBB2_93
# %bb.23:                               # %bb.global.i177
    cgijlh	%r0, 0, .LBB2_99
# %bb.24:                               # %bb.zero.i178
    lgrl	%r0, sparc_zero@GOT
    j	.LBB2_96
.LBB2_25:                               # %next.151
    cli	1(%r1), 0
    jlh	.LBB2_99
# %bb.26:                               # %next.155
    lrvg	%r3, 16(%r14)
    cijlh	%r0, 45, .LBB2_54
# %bb.27:                               # %next.159
    lgr	%r2, %r3
    lgr	%r3, %r5
    lgr	%r12, %r5
    brasl	%r14, asmx_literal@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB2_99
# %bb.28:                               # %next.166
    lgr	%r5, %r12
    lrvg	%r0, 0(%r12)
    lcgr	%r0, %r0
    j	.LBB2_39
.LBB2_29:                               # %bb.bare
    cli	0(%r14), 37
    jlh	.LBB2_99
# %bb.30:                               # %next.15.i67
    lb	%r1, 2(%r14)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijh	%r0, 7, .LBB2_99
# %bb.31:                               # %next.21.i75
    llc	%r3, 1(%r14)
    ahi	%r3, -103
    clijh	%r3, 8, .LBB2_99
# %bb.32:                               # %next.21.i75
    llgfr	%r3, %r3
    sllg	%r3, %r3, 2
    larl	%r14, .LJTI2_3
    agf	%r14, 0(%r3,%r14)
    br	%r14
.LBB2_33:                               # %bb.global.i91
    cgije	%r0, 1, .LBB2_89
# %bb.34:                               # %bb.global.i91
    cgijlh	%r0, 0, .LBB2_99
# %bb.35:                               # %bb.zero.i92
    lgrl	%r0, sparc_zero@GOT
    lgr	%r13, %r0
    j	.LBB2_98
.LBB2_36:
    lgr	%r1, %r3
.LBB2_37:                               # %bb.immediate
    lgr	%r2, %r1
    lgr	%r12, %r5
    lgr	%r3, %r5
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB2_43
# %bb.38:                               # %next.189
    lgr	%r5, %r12
    lrvg	%r0, 0(%r12)
.LBB2_39:                               # %bb.number_range
    lgr	%r1, %r0
    aghi	%r1, -4096
    lghi	%r2, -8192
    clgr	%r1, %r2
    lghi	%r2, 0
    jl	.LBB2_99
# %bb.40:                               # %next.213
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 24(%r5)
    srl	%r0, 24
    stc	%r11, 31(%r5)
    stc	%r12, 30(%r5)
    stc	%r14, 29(%r5)
    stc	%r4, 28(%r5)
    stc	%r0, 27(%r5)
    stc	%r3, 26(%r5)
    stc	%r1, 25(%r5)
    cgije	%r13, 0, .LBB2_99
# %bb.41:
    lghi	%r2, 2
    lghi	%r1, 16
.LBB2_42:                               # %common.ret.sink.split
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r3, %r13
    srl	%r3, 16
    srlg	%r4, %r13, 32
    srlg	%r14, %r13, 40
    srlg	%r12, %r13, 48
    srlg	%r11, %r13, 56
    stc	%r13, 0(%r1,%r5)
    srl	%r13, 24
    stc	%r11, 7(%r1,%r5)
    stc	%r12, 6(%r1,%r5)
    stc	%r14, 5(%r1,%r5)
    stc	%r4, 4(%r1,%r5)
    stc	%r13, 3(%r1,%r5)
    stc	%r3, 2(%r1,%r5)
    stc	%r0, 1(%r1,%r5)
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB2_43:
    lghi	%r2, 0
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB2_44:                               # %next.21.i
    llc	%r14, 1(%r14)
    ahi	%r14, -103
    clijh	%r14, 8, .LBB2_6
# %bb.45:                               # %next.21.i
    llgfr	%r14, %r14
    sllg	%r14, %r14, 2
    larl	%r13, .LJTI2_1
    agf	%r13, 0(%r14,%r13)
    br	%r13
.LBB2_46:                               # %bb.global.i
    cgije	%r2, 1, .LBB2_83
# %bb.47:                               # %bb.global.i
    cgijlh	%r2, 0, .LBB2_6
# %bb.48:                               # %bb.zero.i
    lgrl	%r13, sparc_zero@GOT
    j	.LBB2_7
.LBB2_49:                               # %next.21.i118
    lb	%r14, 1(%r14)
    llcr	%r14, %r14
    ahi	%r14, -103
    clijh	%r14, 8, .LBB2_11
# %bb.50:                               # %next.21.i118
    llgfr	%r14, %r14
    sllg	%r14, %r14, 2
    larl	%r13, .LJTI2_0
    agf	%r13, 0(%r14,%r13)
    br	%r13
.LBB2_51:                               # %bb.global.i134
    cgije	%r0, 1, .LBB2_84
# %bb.52:                               # %bb.global.i134
    cgijlh	%r0, 0, .LBB2_11
# %bb.53:                               # %bb.zero.i135
    lgrl	%r13, sparc_zero@GOT
    j	.LBB2_12
.LBB2_54:                               # %next.155.bb.index_operand_crit_edge
    lb	%r0, 0(%r3)
    j	.LBB2_17
.LBB2_55:                               # %bb.local.i
    cgije	%r4, 0, .LBB2_6
# %bb.56:
    lgrl	%r3, sparc_local@GOT
    j	.LBB2_86
.LBB2_57:                               # %bb.incoming.i
    cgije	%r4, 0, .LBB2_6
# %bb.58:                               # %bb.incoming.i
    llcr	%r3, %r3
    cijle	%r3, 53, .LBB2_61
    j	.LBB2_6
.LBB2_59:                               # %bb.outgoing.i
    llcr	%r3, %r3
    cijh	%r3, 53, .LBB2_6
# %bb.60:                               # %next.50.i
    cgijlh	%r4, 0, .LBB2_85
.LBB2_61:
    lgrl	%r3, sparc_out@GOT
    j	.LBB2_86
.LBB2_62:                               # %bb.local.i128
    cgije	%r4, 0, .LBB2_11
# %bb.63:
    lgrl	%r1, sparc_local@GOT
    j	.LBB2_88
.LBB2_64:                               # %bb.incoming.i130
    cgije	%r4, 0, .LBB2_11
# %bb.65:                               # %bb.incoming.i130
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB2_68
    j	.LBB2_11
.LBB2_66:                               # %bb.outgoing.i120
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB2_11
# %bb.67:                               # %next.50.i122
    cgijlh	%r4, 0, .LBB2_87
.LBB2_68:
    lgrl	%r1, sparc_out@GOT
    j	.LBB2_88
.LBB2_69:                               # %bb.local.i85
    cgije	%r4, 0, .LBB2_99
# %bb.70:
    lgrl	%r1, sparc_local@GOT
    j	.LBB2_91
.LBB2_71:                               # %bb.incoming.i87
    cgije	%r4, 0, .LBB2_99
# %bb.72:                               # %bb.incoming.i87
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB2_75
    j	.LBB2_99
.LBB2_73:                               # %bb.outgoing.i77
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB2_99
# %bb.74:                               # %next.50.i79
    cgijlh	%r4, 0, .LBB2_90
.LBB2_75:
    lgrl	%r1, sparc_out@GOT
    j	.LBB2_91
.LBB2_76:                               # %bb.local.i171
    cgije	%r4, 0, .LBB2_99
# %bb.77:
    lgrl	%r1, sparc_local@GOT
    j	.LBB2_95
.LBB2_78:                               # %bb.incoming.i173
    cgije	%r4, 0, .LBB2_99
# %bb.79:                               # %bb.incoming.i173
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB2_82
    j	.LBB2_99
.LBB2_80:                               # %bb.outgoing.i163
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB2_99
# %bb.81:                               # %next.50.i165
    cgijlh	%r4, 0, .LBB2_94
.LBB2_82:
    lgrl	%r1, sparc_out@GOT
    j	.LBB2_95
.LBB2_83:
    lgrl	%r13, sparc_g1@GOT
    j	.LBB2_7
.LBB2_84:
    lgrl	%r13, sparc_g1@GOT
    j	.LBB2_12
.LBB2_85:                               # %next.50.i
    lgrl	%r3, sparc_window_out@GOT
.LBB2_86:                               # %bb.selected.i
    sllg	%r13, %r2, 3
    agr	%r13, %r3
    j	.LBB2_7
.LBB2_87:                               # %next.50.i122
    lgrl	%r1, sparc_window_out@GOT
.LBB2_88:                               # %bb.selected.i125
    sllg	%r13, %r0, 3
    agr	%r13, %r1
    j	.LBB2_12
.LBB2_89:
    lgrl	%r13, sparc_g1@GOT
    lgrl	%r0, sparc_zero@GOT
    j	.LBB2_98
.LBB2_90:                               # %next.50.i79
    lgrl	%r1, sparc_window_out@GOT
.LBB2_91:                               # %sparc_register.exit93
    sllg	%r13, %r0, 3
    algr	%r13, %r1
    jhe	.LBB2_99
# %bb.92:
    lgrl	%r0, sparc_zero@GOT
    j	.LBB2_98
.LBB2_93:
    lgrl	%r0, sparc_g1@GOT
    j	.LBB2_96
.LBB2_94:                               # %next.50.i165
    lgrl	%r1, sparc_window_out@GOT
.LBB2_95:                               # %bb.selected.i168
    sllg	%r0, %r0, 3
    agr	%r0, %r1
.LBB2_96:                               # %sparc_register.exit179
    cgije	%r0, 0, .LBB2_99
# %bb.97:                               # %sparc_register.exit179
    cgije	%r13, 0, .LBB2_99
.LBB2_98:                               # %next.224
    lr	%r1, %r13
    srl	%r1, 8
    lr	%r2, %r13
    srl	%r2, 16
    srlg	%r3, %r13, 32
    srlg	%r4, %r13, 40
    srlg	%r14, %r13, 48
    srlg	%r12, %r13, 56
    stc	%r13, 16(%r5)
    srl	%r13, 24
    stc	%r12, 23(%r5)
    stc	%r14, 22(%r5)
    stc	%r4, 21(%r5)
    stc	%r3, 20(%r5)
    stc	%r13, 19(%r5)
    stc	%r2, 18(%r5)
    stc	%r1, 17(%r5)
    lghi	%r2, 1
    lghi	%r1, 24
    lgr	%r13, %r0
    j	.LBB2_42
.LBB2_99:                               # %common.ret
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end2:
    .size	sparc_memory_address, .Lfunc_end2-sparc_memory_address
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_51-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_64-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_62-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_66-.LJTI2_0
.LJTI2_1:
    .long	.LBB2_46-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_57-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_55-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_59-.LJTI2_1
.LJTI2_2:
    .long	.LBB2_22-.LJTI2_2
    .long	.LBB2_99-.LJTI2_2
    .long	.LBB2_78-.LJTI2_2
    .long	.LBB2_99-.LJTI2_2
    .long	.LBB2_99-.LJTI2_2
    .long	.LBB2_76-.LJTI2_2
    .long	.LBB2_99-.LJTI2_2
    .long	.LBB2_99-.LJTI2_2
    .long	.LBB2_80-.LJTI2_2
.LJTI2_3:
    .long	.LBB2_33-.LJTI2_3
    .long	.LBB2_99-.LJTI2_3
    .long	.LBB2_71-.LJTI2_3
    .long	.LBB2_99-.LJTI2_3
    .long	.LBB2_99-.LJTI2_3
    .long	.LBB2_69-.LJTI2_3
    .long	.LBB2_99-.LJTI2_3
    .long	.LBB2_99-.LJTI2_3
    .long	.LBB2_73-.LJTI2_3
                                        # -- End function
    .text
    .globl	sparc_memory                    # -- Begin function sparc_memory
    .p2align	1
    .type	sparc_memory,@function
sparc_memory:                           # @sparc_memory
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
    aghi	%r15, -208
    .cfi_def_cfa_offset 368
    lgr	%r0, %r5
    aghi	%r0, -9
    lghi	%r1, -3
    lghi	%r12, 0
    clgrjl	%r0, %r1, .LBB3_64
# %bb.1:                                # %next.246
    lgr	%r9, %r5
    lgr	%r8, %r4
    lgr	%r11, %r2
    stg	%r3, 200(%r15)                  # 8-byte Spill
    lrvg	%r7, 0(%r4)
    lgrl	%r3, sparc_memory_ops@GOT
    lghi	%r4, 7
    lgr	%r2, %r7
    brasl	%r14, asmx_x86_find@PLT
    ltgr	%r10, %r2
    je	.LBB3_3
# %bb.2:                                # %next.257
    llgc	%r13, 5(%r10)
    llgc	%r4, 6(%r10)
    j	.LBB3_5
.LBB3_3:                                # %bb.double_memory
    lgrl	%r3, sparc_ldd@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    lghi	%r13, 64
    lghi	%r4, 0
    cgijlh	%r2, 0, .LBB3_5
# %bb.4:                                # %next.269
    lgrl	%r3, sparc_std@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    lghi	%r4, 2
    cgije	%r2, 0, .LBB3_64
.LBB3_5:                                # %bb.direction
    stg	%r11, 176(%r15)                 # 8-byte Spill
    stg	%r13, 192(%r15)                 # 8-byte Spill
    sllg	%r13, %r9, 3
    lay	%r1, -8(%r13)
    stg	%r1, 168(%r15)                  # 8-byte Spill
    lay	%r1, -8(%r13)
    cgijl	%r4, 2, .LBB3_7
# %bb.6:                                # %bb.direction
    lghi	%r1, 8
.LBB3_7:                                # %bb.direction
    lrvg	%r11, 0(%r8,%r1)
    cghi	%r10, 0
    lg	%r10, 200(%r15)                 # 8-byte Reload
    stg	%r4, 184(%r15)                  # 8-byte Spill
    je	.LBB3_15
# %bb.8:                                # %next.291
    cli	0(%r11), 37
    jlh	.LBB3_11
# %bb.9:                                # %next.7.i
    cli	3(%r11), 0
    jlh	.LBB3_11
# %bb.10:                               # %next.15.i
    lb	%r1, 2(%r11)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijle	%r0, 7, .LBB3_29
.LBB3_11:                               # %bb.single_operand
    cgijhe	%r4, 2, .LBB3_13
# %bb.12:
    lgrl	%r3, sparc_ld@GOT
    j	.LBB3_14
.LBB3_13:                               # %bb.single_operand
    lgrl	%r3, sparc_st@GOT
.LBB3_14:                               # %bb.single_operand
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB3_64
.LBB3_15:                               # %bb.float_operand
    lgr	%r2, %r11
    lg	%r11, 192(%r15)                 # 8-byte Reload
    lgr	%r3, %r11
    lgr	%r4, %r10
    brasl	%r14, asmx_sparc_fp_register@PLT
    cgije	%r2, -1, .LBB3_64
# %bb.16:                               # %next.333
    lgr	%r7, %r2
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgrl	%r1, sparc_float_memory_value@GOT
    cgijhe	%r4, 2, .LBB3_18
# %bb.17:
    stg	%r1, 160(%r15)                  # 8-byte Spill
    j	.LBB3_19
.LBB3_18:                               # %next.336
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lgr	%r3, %r10
    lgr	%r4, %r7
    lgr	%r5, %r11
    lgr	%r11, %r6
    stg	%r1, 160(%r15)                  # 8-byte Spill
    lgr	%r6, %r1
    brasl	%r14, asmx_sparc_float_read@PLT
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r6, %r11
    lg	%r11, 192(%r15)                 # 8-byte Reload
    stg	%r2, 176(%r15)                  # 8-byte Spill
.LBB3_19:                               # %bb.operands
    cgijhe	%r4, 2, .LBB3_21
# %bb.20:
    lay	%r3, -24(%r13)
    lay	%r2, -16(%r13)
    lghi	%r1, 8
    j	.LBB3_22
.LBB3_21:                               # %bb.operands
    lghi	%r2, 16
    lghi	%r1, 24
    lg	%r3, 168(%r15)                  # 8-byte Reload
.LBB3_22:                               # %bb.operands
    lrvg	%r2, 0(%r8,%r2)
    cli	0(%r2), 44
    jlh	.LBB3_64
# %bb.23:                               # %next.369
    lrvg	%r2, 0(%r8,%r1)
    cli	0(%r2), 91
    jlh	.LBB3_64
# %bb.24:                               # %next.378
    lrvg	%r2, 0(%r8,%r3)
    cli	0(%r2), 93
    jlh	.LBB3_64
# %bb.25:                               # %next.387
    la	%r2, 8(%r1,%r8)
    aghi	%r9, -5
    lgr	%r3, %r9
    lgr	%r4, %r6
    lgr	%r5, %r10
    brasl	%r14, sparc_memory_address@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.26:                               # %next.405
    lg	%r0, 184(%r15)                  # 8-byte Reload
    tmll	%r0, 2
    je	.LBB3_41
# %bb.27:                               # %next.405
    lg	%r4, 160(%r15)                  # 8-byte Reload
    cgije	%r11, 8, .LBB3_42
# %bb.28:                               # %next.414
    lgr	%r13, %r2
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lgr	%r3, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_native_byte_swap@PLT
    lg	%r0, 184(%r15)                  # 8-byte Reload
    lgrl	%r4, sparc_endian_value@GOT
    stg	%r2, 176(%r15)                  # 8-byte Spill
    lgr	%r2, %r13
    j	.LBB3_42
.LBB3_29:                               # %next.21.i
    lb	%r2, 1(%r11)
    llcr	%r2, %r2
    ahi	%r2, -103
    clijh	%r2, 8, .LBB3_11
# %bb.30:                               # %next.21.i
    llgfr	%r2, %r2
    sllg	%r2, %r2, 2
    larl	%r3, .LJTI3_0
    agf	%r3, 0(%r2,%r3)
    br	%r3
.LBB3_31:                               # %bb.global.i
    cgije	%r0, 1, .LBB3_55
# %bb.32:                               # %bb.global.i
    cgijlh	%r0, 0, .LBB3_11
# %bb.33:                               # %bb.zero.i
    lgrl	%r1, sparc_zero@GOT
    j	.LBB3_56
.LBB3_34:                               # %bb.local.i
    cgije	%r6, 0, .LBB3_11
# %bb.35:
    lgrl	%r1, sparc_local@GOT
    j	.LBB3_58
.LBB3_36:                               # %bb.incoming.i
    cgije	%r6, 0, .LBB3_11
# %bb.37:                               # %bb.incoming.i
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB3_40
    j	.LBB3_11
.LBB3_38:                               # %bb.outgoing.i
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB3_11
# %bb.39:                               # %next.50.i
    cgijlh	%r6, 0, .LBB3_57
.LBB3_40:
    lgrl	%r1, sparc_out@GOT
    j	.LBB3_58
.LBB3_41:
    lg	%r4, 160(%r15)                  # 8-byte Reload
.LBB3_42:                               # %bb.emit
    stc	%r11, 0(%r10)
    mvi	7(%r10), 0
    mvhhi	5(%r10), 0
    mvhi	1(%r10), 0
    srlg	%r13, %r4, 8
    srlg	%r11, %r4, 16
    lgr	%r1, %r10
    srlg	%r10, %r4, 24
    srlg	%r9, %r4, 32
    srlg	%r8, %r4, 40
    srlg	%r6, %r4, 48
    srlg	%r3, %r4, 56
    stc	%r4, 8(%r1)
    stg	%r3, 168(%r15)                  # 8-byte Spill
    stc	%r3, 15(%r1)
    stc	%r6, 14(%r1)
    stc	%r8, 13(%r1)
    stc	%r9, 12(%r1)
    stc	%r10, 11(%r1)
    stc	%r11, 10(%r1)
    stc	%r13, 9(%r1)
    cgijhe	%r0, 2, .LBB3_44
# %bb.43:
    lgrl	%r0, sparc_access_load@GOT
    lgrl	%r3, sparc_access_load_immediate@GOT
    j	.LBB3_45
.LBB3_44:                               # %bb.emit
    lgrl	%r0, sparc_access_store@GOT
    lgrl	%r3, sparc_access_store_immediate@GOT
.LBB3_45:                               # %bb.emit
    stg	%r4, 160(%r15)                  # 8-byte Spill
    cgije	%r2, 2, .LBB3_47
# %bb.46:                               # %bb.emit
    lgr	%r3, %r0
.LBB3_47:                               # %bb.emit
    lghi	%r5, 0
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lg	%r4, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lghi	%r12, 1
    cgijh	%r1, 1, .LBB3_64
# %bb.48:                               # %next.454
    lg	%r5, 192(%r15)                  # 8-byte Reload
    cgije	%r5, 8, .LBB3_50
# %bb.49:                               # %next.457
    lgrl	%r4, sparc_memory_value@GOT
    lg	%r3, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_byte_swap@PLT
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lgrl	%r0, sparc_endian_value@GOT
    j	.LBB3_51
.LBB3_50:
    lgrl	%r0, sparc_memory_value@GOT
.LBB3_51:                               # %bb.extend
    cgije	%r7, -1, .LBB3_53
# %bb.52:                               # %bb.result_float
    lg	%r3, 200(%r15)                  # 8-byte Reload
    lgr	%r4, %r7
    lg	%r5, 192(%r15)                  # 8-byte Reload
    lgr	%r6, %r0
    brasl	%r14, asmx_sparc_float_write@PLT
    j	.LBB3_64
.LBB3_53:                               # %next.471
    cgije	%r1, 0, .LBB3_62
# %bb.54:                               # %next.476
    lghi	%r1, 64
    sg	%r1, 192(%r15)                  # 8-byte Folded Reload
    lr	%r3, %r1
    srl	%r3, 8
    lr	%r5, %r1
    srl	%r5, 16
    srlg	%r4, %r1, 32
    stg	%r4, 192(%r15)                  # 8-byte Spill
    srlg	%r4, %r1, 40
    stg	%r4, 184(%r15)                  # 8-byte Spill
    srlg	%r7, %r1, 48
    srlg	%r14, %r1, 56
    lg	%r4, 200(%r15)                  # 8-byte Reload
    stc	%r1, 8(%r4)
    srl	%r1, 24
    stc	%r14, 15(%r4)
    stc	%r7, 14(%r4)
    lg	%r14, 184(%r15)                 # 8-byte Reload
    stc	%r14, 13(%r4)
    lg	%r14, 192(%r15)                 # 8-byte Reload
    stc	%r14, 12(%r4)
    lgrl	%r14, sparc_memory_extend@GOT
    stc	%r1, 11(%r4)
    stc	%r5, 10(%r4)
    stc	%r3, 9(%r4)
    j	.LBB3_63
.LBB3_55:
    lgrl	%r1, sparc_g1@GOT
.LBB3_56:                               # %next.298
    stg	%r1, 160(%r15)                  # 8-byte Spill
    j	.LBB3_59
.LBB3_57:                               # %next.50.i
    lgrl	%r1, sparc_window_out@GOT
.LBB3_58:                               # %sparc_register.exit
    sllg	%r2, %r0, 3
    algr	%r2, %r1
    stg	%r2, 160(%r15)                  # 8-byte Spill
    jhe	.LBB3_11
.LBB3_59:                               # %next.298
    lghi	%r7, -1
    cgijh	%r4, 1, .LBB3_61
# %bb.60:                               # %next.298
    lg	%r1, 160(%r15)                  # 8-byte Reload
    lb	%r0, 0(%r1)
    llcr	%r0, %r0
    lg	%r11, 192(%r15)                 # 8-byte Reload
    cije	%r0, 48, .LBB3_64
    j	.LBB3_19
.LBB3_61:
    lg	%r11, 192(%r15)                 # 8-byte Reload
    j	.LBB3_19
.LBB3_62:
    lgrl	%r14, sparc_memory_move@GOT
    lg	%r4, 200(%r15)                  # 8-byte Reload
.LBB3_63:                               # %bb.result
    lg	%r1, 160(%r15)                  # 8-byte Reload
    stc	%r1, 0(%r4)
    stc	%r13, 1(%r4)
    stc	%r11, 2(%r4)
    stc	%r10, 3(%r4)
    stc	%r9, 4(%r4)
    stc	%r8, 5(%r4)
    stc	%r6, 6(%r4)
    lg	%r1, 168(%r15)                  # 8-byte Reload
    stc	%r1, 7(%r4)
    lgr	%r3, %r14
    lgr	%r5, %r0
    brasl	%r14, asmx_render@PLT
.LBB3_64:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 256(%r15)
    br	%r14
.Lfunc_end3:
    .size	sparc_memory, .Lfunc_end3-sparc_memory
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_31-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_36-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_34-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_38-.LJTI3_0
                                        # -- End function
    .text
    .globl	sparc_direct_call               # -- Begin function sparc_direct_call
    .p2align	1
    .type	sparc_direct_call,@function
sparc_direct_call:                      # @sparc_direct_call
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
    lghi	%r10, 0
    cgijlh	%r5, 2, .LBB4_27
# %bb.1:                                # %entry
    ltg	%r0, 336(%r15)
    je	.LBB4_27
# %bb.2:                                # %next.520
    lgr	%r13, %r3
    stg	%r2, 168(%r15)                  # 8-byte Spill
    lrvg	%r11, 8(%r4)
    lgr	%r2, %r11
    lgr	%r3, %r6
    brasl	%r14, asmx_get_native_call_signature@PLT
    cgije	%r2, 0, .LBB4_27
# %bb.3:                                # %next.529
    lgr	%r12, %r2
    lrvg	%r0, 8(%r2)
    clgijh	%r0, 2, .LBB4_27
# %bb.4:                                # %next.535
    lghi	%r3, 16
    lgr	%r2, %r12
    brasl	%r14, asmx_native_word_contract@PLT
    cgije	%r2, 0, .LBB4_27
# %bb.5:                                # %next.541
    lrvg	%r8, 16(%r12)
    lg	%r2, 344(%r15)
    lrvg	%r6, 0(%r12)
    risbg	%r9, %r8, 0, 190, 0
    cgije	%r8, 0, .LBB4_7
# %bb.6:                                # %next.541
    cgijlh	%r6, 0, .LBB4_10
.LBB4_7:                                # %bb.call_format
    cgijlh	%r9, 4, .LBB4_12
# %bb.8:
    lgrl	%r3, sparc_call_float@GOT
    cgije	%r8, 6, .LBB4_13
    j	.LBB4_14
.LBB4_9:                                # %bb.next_prepared
                                        #   in Loop: Header=BB4_10 Depth=1
    la	%r10, 1(%r10)
    cgrje	%r6, %r10, .LBB4_7
.LBB4_10:                               # %next.559
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 24(%r10,%r12)
    cijl	%r0, 4, .LBB4_9
# %bb.11:                               # %next.568
                                        #   in Loop: Header=BB4_10 Depth=1
    llgfr	%r5, %r0
    lgr	%r3, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_sparc_fp_call_argument@PLT
    j	.LBB4_9
.LBB4_12:                               # %bb.call_format
    lgrl	%r3, sparc_call_value@GOT
    cgijlh	%r8, 6, .LBB4_14
.LBB4_13:
    lgrl	%r3, sparc_call_void@GOT
.LBB4_14:                               # %bb.call_format
    stg	%r9, 160(%r15)                  # 8-byte Spill
    lgr	%r4, %r13
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    cgije	%r6, 0, .LBB4_20
# %bb.15:                               # %next.605.lr.ph
    lgrl	%r7, sparc_window_out@GOT
    lgrl	%r11, sparc_call_argument@GOT
    lghi	%r10, 0
    j	.LBB4_17
.LBB4_16:                               # %bb.render_parameter
                                        #   in Loop: Header=BB4_17 Depth=1
    lgr	%r3, %r11
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    la	%r10, 1(%r10)
    la	%r7, 8(%r7)
    cgrje	%r6, %r10, .LBB4_20
.LBB4_17:                               # %next.605
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r7
    cgije	%r8, 0, .LBB4_16
# %bb.18:                               # %next.607
                                        #   in Loop: Header=BB4_17 Depth=1
    lgr	%r1, %r12
    agr	%r1, %r10
    cli	24(%r1), 4
    lgr	%r5, %r7
    jl	.LBB4_16
# %bb.19:                               # %bb.float_parameter
                                        #   in Loop: Header=BB4_17 Depth=1
    lgr	%r9, %r2
    lgr	%r2, %r10
    brasl	%r14, asmx_sparc_fp_call_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r9
    j	.LBB4_16
.LBB4_20:                               # %bb.clobbers
    lgr	%r0, %r8
    aghi	%r0, -7
    lghi	%r1, -3
    clgrjl	%r0, %r1, .LBB4_22
# %bb.21:                               # %next.641
    lgrl	%r3, sparc_call_void_clobber@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
.LBB4_22:                               # %bb.finish
    lg	%r12, 160(%r15)                 # 8-byte Reload
    lgrl	%r3, sparc_call_clobbers@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r13
    brasl	%r14, asmx_sparc_float_clobbers@PLT
    cgijlh	%r12, 4, .LBB4_26
# %bb.23:                               # %next.666
    lghi	%r5, 32
    cgije	%r8, 4, .LBB4_25
# %bb.24:                               # %next.666
    lghi	%r5, 64
.LBB4_25:                               # %next.666
    lgrl	%r6, sparc_call_result@GOT
    lghi	%r4, 0
    lgr	%r3, %r13
    brasl	%r14, asmx_sparc_float_write@PLT
.LBB4_26:                               # %bb.saved
    lg	%r1, 168(%r15)                  # 8-byte Reload
    mvi	0(%r1), 0
    lghi	%r10, 6
.LBB4_27:                               # %common.ret
    lgr	%r2, %r10
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end4:
    .size	sparc_direct_call, .Lfunc_end4-sparc_direct_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_metadata             # -- Begin function asmx_sparc_metadata
    .p2align	1
    .type	asmx_sparc_metadata,@function
asmx_sparc_metadata:                    # @asmx_sparc_metadata
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r3, sparc_register_directive@GOT
    lgr	%r13, %r2
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_2
# %bb.1:                                # %bb.known
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB5_2:                                # %next.694
    lgrl	%r3, sparc_window_directive@GOT
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_streq@PLT
.Lfunc_end5:
    .size	asmx_sparc_metadata, .Lfunc_end5-asmx_sparc_metadata
    .cfi_endproc
                                        # -- End function
    .globl	sparc_stack_register            # -- Begin function sparc_stack_register
    .p2align	1
    .type	sparc_stack_register,@function
sparc_stack_register:                   # @sparc_stack_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r3, sparc_sp@GOT
    lgr	%r13, %r2
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_2
# %bb.1:                                # %bb.known
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB6_2:                                # %next.711
    lgrl	%r3, sparc_o6@GOT
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_streq@PLT
.Lfunc_end6:
    .size	sparc_stack_register, .Lfunc_end6-sparc_stack_register
    .cfi_endproc
                                        # -- End function
    .globl	sparc_save_window               # -- Begin function sparc_save_window
    .p2align	1
    .type	sparc_save_window,@function
sparc_save_window:                      # @sparc_save_window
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
    lg	%r0, 320(%r15)
    cghi	%r6, 6
    ipm	%r1
    afi	%r1, 1879048192
    rosbg	%r0, %r1, 63, 63, 33
    lghi	%r13, 0
    cgije	%r0, 0, .LBB7_2
.LBB7_1:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB7_2:                                # %next.732
    lgr	%r11, %r4
    lgr	%r12, %r3
    lgr	%r9, %r2
    lgr	%r8, %r5
    lrvg	%r10, 8(%r4)
    lgrl	%r3, sparc_sp@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB7_4
# %bb.3:                                # %sparc_stack_register.exit
    lgrl	%r3, sparc_o6@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_1
.LBB7_4:                                # %next.739
    lrvg	%r10, 40(%r11)
    lgrl	%r3, sparc_sp@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB7_6
# %bb.5:                                # %sparc_stack_register.exit17
    lgrl	%r3, sparc_o6@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB7_1
.LBB7_6:                                # %next.746
    lrvg	%r2, 24(%r11)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB7_1
# %bb.7:                                # %next.755
    llgc	%r0, 0(%r12)
    llgc	%r1, 1(%r12)
    llgc	%r2, 4(%r12)
    llgc	%r3, 2(%r12)
    llgc	%r4, 3(%r12)
    lgb	%r5, 7(%r12)
    sllg	%r2, %r2, 32
    llgc	%r14, 6(%r12)
    llgc	%r12, 5(%r12)
    sllg	%r5, %r5, 56
    risbg	%r11, %r0, 60, 191, 0
    lr	%r5, %r0
    rosbg	%r5, %r14, 0, 15, 48
    rosbg	%r5, %r4, 0, 39, 24
    rosbg	%r5, %r3, 0, 47, 16
    rosbg	%r5, %r1, 0, 55, 8
    rosbg	%r5, %r12, 0, 23, 40
    la	%r0, 175(%r2,%r5)
    lghi	%r1, -3921
    clgr	%r0, %r1
    ipm	%r0
    rosbg	%r11, %r0, 63, 63, 36
    cgijlh	%r11, 0, .LBB7_1
# %bb.8:                                # %next.771
    llihh	%r0, 256
    stg	%r0, 160(%r8)
    mvi	0(%r9), 0
    lghi	%r13, 1
    j	.LBB7_1
.Lfunc_end7:
    .size	sparc_save_window, .Lfunc_end7-sparc_save_window
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_restore              # -- Begin function asmx_sparc_restore
    .p2align	1
    .type	asmx_sparc_restore,@function
asmx_sparc_restore:                     # @asmx_sparc_restore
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
    lgr	%r10, %r4
    lrvg	%r0, 0(%r4)
    lgrl	%r1, sparc_restore@GOT
    lgr	%r11, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r2, %r0
    lgr	%r3, %r1
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB8_5
# %bb.1:                                # %next.792
    mvi	0(%r12), 0
    cgije	%r11, 1, .LBB8_4
# %bb.2:                                # %next.792
    cgijlh	%r11, 6, .LBB8_5
# %bb.3:                                # %next.802
    lrvg	%r11, 40(%r10)
    lgrl	%r3, sparc_g0_name@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_6
.LBB8_4:                                # %bb.restored
    mvghi	160(%r6), 0
    lghi	%r2, 1
.LBB8_5:                                # %common.ret
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB8_6:                                # %next.812
    lgrl	%r3, sparc_o0@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_15
# %bb.7:                                # %next.820
    lrvg	%r11, 8(%r10)
    cli	0(%r11), 37
    jlh	.LBB8_16
# %bb.8:                                # %next.7.i.i
    cli	3(%r11), 0
    lghi	%r2, 0
    jlh	.LBB8_5
# %bb.9:                                # %next.15.i.i
    lb	%r1, 2(%r11)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijh	%r0, 7, .LBB8_5
# %bb.10:                               # %next.21.i.i
    lb	%r3, 1(%r11)
    llcr	%r3, %r3
    ahi	%r3, -103
    clijh	%r3, 8, .LBB8_5
# %bb.11:                               # %next.21.i.i
    llgfr	%r3, %r3
    sllg	%r3, %r3, 2
    larl	%r4, .LJTI8_0
    agf	%r4, 0(%r3,%r4)
    lgrl	%r3, sparc_local@GOT
    br	%r4
.LBB8_12:                               # %bb.global.i.i
    cgije	%r0, 1, .LBB8_34
# %bb.13:                               # %bb.global.i.i
    cgijlh	%r0, 0, .LBB8_5
# %bb.14:                               # %bb.zero.i.i
    lgrl	%r11, sparc_zero@GOT
    j	.LBB8_18
.LBB8_15:
    lghi	%r2, 0
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB8_16:                               # %next.71.i
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB8_5
# %bb.17:                               # %sparc_operand.exit
    cgije	%r11, 0, .LBB8_5
.LBB8_18:                               # %next.830
    lrvg	%r10, 24(%r10)
    cli	0(%r10), 37
    jlh	.LBB8_26
# %bb.19:                               # %next.7.i.i27
    cli	3(%r10), 0
    jlh	.LBB8_5
# %bb.20:                               # %next.15.i.i38
    lb	%r1, 2(%r10)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijh	%r0, 7, .LBB8_5
# %bb.21:                               # %next.21.i.i46
    lb	%r3, 1(%r10)
    llcr	%r3, %r3
    ahi	%r3, -103
    clijh	%r3, 8, .LBB8_5
# %bb.22:                               # %next.21.i.i46
    llgfr	%r3, %r3
    sllg	%r3, %r3, 2
    larl	%r4, .LJTI8_1
    agf	%r4, 0(%r3,%r4)
    lgrl	%r3, sparc_local@GOT
    br	%r4
.LBB8_23:                               # %bb.global.i.i57
    cgije	%r0, 1, .LBB8_40
# %bb.24:                               # %bb.global.i.i57
    cgijlh	%r0, 0, .LBB8_5
# %bb.25:                               # %bb.zero.i.i58
    lgrl	%r10, sparc_zero@GOT
    j	.LBB8_28
.LBB8_26:                               # %next.71.i22
    lgr	%r2, %r10
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB8_5
# %bb.27:                               # %sparc_operand.exit59
    cgije	%r10, 0, .LBB8_5
.LBB8_28:                               # %next.840
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stc	%r11, 16(%r13)
    srl	%r11, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r11, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 24(%r13)
    srl	%r10, 24
    stc	%r5, 31(%r13)
    stc	%r4, 30(%r13)
    stc	%r3, 29(%r13)
    stc	%r2, 28(%r13)
    lgrl	%r3, sparc_restore_add@GOT
    stc	%r10, 27(%r13)
    stc	%r1, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    j	.LBB8_4
.LBB8_29:                               # %bb.incoming.i.i
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB8_5
# %bb.30:
    lgrl	%r3, sparc_out@GOT
    j	.LBB8_33
.LBB8_31:                               # %bb.outgoing.i.i
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB8_5
# %bb.32:
    lgrl	%r3, sparc_window_out@GOT
.LBB8_33:                               # %bb.selected.i.i
    sllg	%r11, %r0, 3
    algr	%r11, %r3
    jnhe	.LBB8_18
    j	.LBB8_5
.LBB8_34:
    lgrl	%r11, sparc_g1@GOT
    j	.LBB8_18
.LBB8_35:                               # %bb.incoming.i.i55
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB8_5
# %bb.36:
    lgrl	%r3, sparc_out@GOT
    j	.LBB8_39
.LBB8_37:                               # %bb.outgoing.i.i48
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB8_5
# %bb.38:
    lgrl	%r3, sparc_window_out@GOT
.LBB8_39:                               # %bb.selected.i.i51
    sllg	%r10, %r0, 3
    algr	%r10, %r3
    jnhe	.LBB8_28
    j	.LBB8_5
.LBB8_40:
    lgrl	%r10, sparc_g1@GOT
    j	.LBB8_28
.Lfunc_end8:
    .size	asmx_sparc_restore, .Lfunc_end8-asmx_sparc_restore
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI8_0:
    .long	.LBB8_12-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_29-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_33-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_31-.LJTI8_0
.LJTI8_1:
    .long	.LBB8_23-.LJTI8_1
    .long	.LBB8_5-.LJTI8_1
    .long	.LBB8_35-.LJTI8_1
    .long	.LBB8_5-.LJTI8_1
    .long	.LBB8_5-.LJTI8_1
    .long	.LBB8_39-.LJTI8_1
    .long	.LBB8_5-.LJTI8_1
    .long	.LBB8_5-.LJTI8_1
    .long	.LBB8_37-.LJTI8_1
                                        # -- End function
    .text
    .globl	sparc_branch_operands           # -- Begin function sparc_branch_operands
    .p2align	1
    .type	sparc_branch_operands,@function
sparc_branch_operands:                  # @sparc_branch_operands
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
    lgr	%r11, %r4
    lrvg	%r9, 0(%r4)
    lgr	%r10, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
    cgijlh	%r5, 2, .LBB9_6
# %bb.1:                                # %bb.jump
    lgrl	%r3, sparc_ba@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_3
# %bb.2:                                # %next.1036
    lgrl	%r3, sparc_b@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_6
.LBB9_3:                                # %bb.jump_target
    lrvg	%r2, 8(%r11)
    lgrl	%r11, sparc_jump@GOT
    mvi	0(%r12), 0
.LBB9_4:                                # %bb.label
    brasl	%r14, asmx_native_label@PLT
    cgije	%r2, 0, .LBB9_17
# %bb.5:                                # %next.1054
    lgr	%r5, %r2
    lg	%r2, 328(%r15)
    lgr	%r3, %r11
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 5
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB9_6:                                # %bb.conditional
    lgrl	%r3, sparc_branches@GOT
    lghi	%r4, 17
    lgr	%r2, %r9
    brasl	%r14, asmx_x86_find@PLT
    ltgr	%r1, %r2
    lghi	%r2, 0
    je	.LBB9_49
# %bb.7:                                # %next.881
    llgc	%r8, 16(%r1)
    clgijl	%r10, 4, .LBB9_12
# %bb.8:                                # %next.893
    lrvg	%r3, 8(%r11)
    cli	0(%r3), 44
    jlh	.LBB9_12
# %bb.9:                                # %next.901
    lgr	%r7, %r1
    lrvg	%r9, 16(%r11)
    lgrl	%r3, sparc_taken@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB9_11
# %bb.10:                               # %next.911
    lgrl	%r3, sparc_not_taken@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_17
.LBB9_11:                               # %bb.skip_hint
    la	%r11, 16(%r11)
    aghi	%r10, -2
    lghi	%r2, 0
    lgr	%r1, %r7
.LBB9_12:                               # %bb.compare_register
    tmll	%r8, 2
    jne	.LBB9_18
# %bb.13:                               # %bb.compare_flags
    cli	40(%r6), 0
    je	.LBB9_49
# %bb.14:                               # %next.943
    cgijlh	%r10, 2, .LBB9_27
.LBB9_15:                               # %bb.narrow_compare
    lgr	%r9, %r1
    tmll	%r8, 1
    jne	.LBB9_30
# %bb.16:
    lgrl	%r3, sparc_narrow_unsigned@GOT
    j	.LBB9_31
.LBB9_17:
    lghi	%r2, 0
    j	.LBB9_49
.LBB9_18:                               # %next.925
    cgijlh	%r10, 4, .LBB9_49
# %bb.19:                               # %next.929
    lrvg	%r4, 8(%r11)
    cli	0(%r4), 37
    jlh	.LBB9_49
# %bb.20:                               # %next.7.i
    cli	3(%r4), 0
    jlh	.LBB9_49
# %bb.21:                               # %next.15.i
    lb	%r3, 2(%r4)
    llgcr	%r0, %r3
    aghi	%r0, -48
    clgijh	%r0, 7, .LBB9_49
# %bb.22:                               # %next.21.i
    lb	%r4, 1(%r4)
    llcr	%r4, %r4
    ahi	%r4, -103
    clijh	%r4, 8, .LBB9_49
# %bb.23:                               # %next.21.i
    llgfr	%r4, %r4
    sllg	%r4, %r4, 2
    larl	%r5, .LJTI9_0
    agf	%r5, 0(%r4,%r5)
    lg	%r4, 320(%r15)
    br	%r5
.LBB9_24:                               # %bb.global.i
    cgije	%r0, 1, .LBB9_45
# %bb.25:                               # %bb.global.i
    cgijlh	%r0, 0, .LBB9_49
# %bb.26:                               # %bb.zero.i
    lgrl	%r0, sparc_zero@GOT
    lgr	%r3, %r0
    j	.LBB9_34
.LBB9_27:                               # %next.949
    cgijlh	%r10, 4, .LBB9_49
# %bb.28:                               # %next.953
    lgr	%r7, %r1
    lrvg	%r9, 8(%r11)
    lgrl	%r3, sparc_xcc@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_37
# %bb.29:
    lgrl	%r3, sparc_cmp_left@GOT
    lgrl	%r0, sparc_cmp_right@GOT
    lghi	%r2, 0
    lgr	%r1, %r7
    j	.LBB9_34
.LBB9_30:                               # %bb.narrow_compare
    lgrl	%r3, sparc_narrow_signed@GOT
.LBB9_31:                               # %bb.narrow_compare
    lgrl	%r0, sparc_cmp_left@GOT
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r8, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r8, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    lgrl	%r5, sparc_cmp_right@GOT
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r2, 18(%r13)
    stc	%r1, 17(%r13)
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r1, %r5
    srl	%r1, 16
    srlg	%r2, %r5, 32
    srlg	%r4, %r5, 40
    srlg	%r14, %r5, 48
    srlg	%r8, %r5, 56
    stc	%r5, 24(%r13)
    srl	%r5, 24
    stc	%r8, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r2, 28(%r13)
    stc	%r5, 27(%r13)
    stc	%r1, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r12, %r2
    cgijlh	%r10, 2, .LBB9_33
# %bb.32:                               # %bb.default_target
    lrvg	%r10, 8(%r11)
    lgrl	%r3, sparc_narrow_left@GOT
    lgrl	%r0, sparc_narrow_right@GOT
    lgr	%r1, %r9
    j	.LBB9_36
.LBB9_33:
    lgrl	%r3, sparc_narrow_left@GOT
    lgrl	%r0, sparc_narrow_right@GOT
    lghi	%r2, 0
    lgr	%r1, %r9
.LBB9_34:                               # %bb.explicit_target
    lrvg	%r4, 16(%r11)
    cli	0(%r4), 44
    jlh	.LBB9_49
# %bb.35:                               # %next.1003
    lrvg	%r10, 24(%r11)
.LBB9_36:                               # %bb.condition
    la	%r1, 8(%r1)
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r5, %r1, 32
    srlg	%r14, %r1, 40
    srlg	%r11, %r1, 48
    srlg	%r9, %r1, 56
    stc	%r1, 0(%r13)
    srl	%r1, 24
    stc	%r9, 7(%r13)
    stc	%r11, 6(%r13)
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r1, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r2, 1(%r13)
    lr	%r1, %r3
    srl	%r1, 8
    lr	%r2, %r3
    srl	%r2, 16
    srlg	%r4, %r3, 32
    srlg	%r5, %r3, 40
    srlg	%r14, %r3, 48
    srlg	%r11, %r3, 56
    stc	%r3, 16(%r13)
    srl	%r3, 24
    stc	%r11, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r2, 18(%r13)
    stc	%r1, 17(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 24(%r13)
    srl	%r0, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    lgrl	%r3, sparc_branch_condition@GOT
    stc	%r0, 27(%r13)
    stc	%r2, 26(%r13)
    lghi	%r5, 0
    stc	%r1, 25(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r11, sparc_branch@GOT
    lgr	%r2, %r10
    j	.LBB9_4
.LBB9_37:                               # %next.963
    lgrl	%r3, sparc_icc@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    lgr	%r1, %r7
    jlh	.LBB9_15
    j	.LBB9_49
.LBB9_38:                               # %bb.local.i
    cgije	%r4, 0, .LBB9_49
# %bb.39:
    lgrl	%r4, sparc_local@GOT
    j	.LBB9_47
.LBB9_40:                               # %bb.incoming.i
    cgije	%r4, 0, .LBB9_49
# %bb.41:                               # %bb.incoming.i
    llcr	%r3, %r3
    cijle	%r3, 53, .LBB9_44
    j	.LBB9_49
.LBB9_42:                               # %bb.outgoing.i
    llcr	%r3, %r3
    cijh	%r3, 53, .LBB9_49
# %bb.43:                               # %next.50.i
    cgijlh	%r4, 0, .LBB9_46
.LBB9_44:
    lgrl	%r4, sparc_out@GOT
    j	.LBB9_47
.LBB9_45:
    lgrl	%r3, sparc_g1@GOT
    lgrl	%r0, sparc_zero@GOT
    j	.LBB9_34
.LBB9_46:                               # %next.50.i
    lgrl	%r4, sparc_window_out@GOT
.LBB9_47:                               # %sparc_register.exit
    sllg	%r3, %r0, 3
    algr	%r3, %r4
    jhe	.LBB9_49
# %bb.48:
    lgrl	%r0, sparc_zero@GOT
    j	.LBB9_34
.LBB9_49:                               # %common.ret
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end9:
    .size	sparc_branch_operands, .Lfunc_end9-sparc_branch_operands
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI9_0:
    .long	.LBB9_24-.LJTI9_0
    .long	.LBB9_49-.LJTI9_0
    .long	.LBB9_40-.LJTI9_0
    .long	.LBB9_49-.LJTI9_0
    .long	.LBB9_49-.LJTI9_0
    .long	.LBB9_38-.LJTI9_0
    .long	.LBB9_49-.LJTI9_0
    .long	.LBB9_49-.LJTI9_0
    .long	.LBB9_42-.LJTI9_0
                                        # -- End function
    .text
    .globl	asmx_lower_sparc                # -- Begin function asmx_lower_sparc
    .p2align	1
    .type	asmx_lower_sparc,@function
asmx_lower_sparc:                       # @asmx_lower_sparc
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
    aghi	%r15, -184
    .cfi_def_cfa_offset 344
    lgr	%r9, %r4
    lrvg	%r7, 0(%r4)
    cghsi	344(%r15), 0
    lrvg	%r10, 160(%r6)
    lgr	%r8, %r5
    lgr	%r13, %r3
    lgr	%r12, %r2
    je	.LBB10_4
.LBB10_1:                               # %bb.ordinary
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r8
    brasl	%r14, asmx_lower_sparc_float@PLT
    cgijlh	%r2, 0, .LBB10_3
# %bb.2:                                # %next.1197
    lgr	%r11, %r6
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r8
    lgr	%r6, %r10
    brasl	%r14, sparc_memory@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    je	.LBB10_10
.LBB10_3:                               # %common.ret
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB10_4:                               # %next.1078
    lgrl	%r3, sparc_save@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_6
# %bb.5:                                # %bb.save
    stg	%r10, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r6
    lgr	%r6, %r8
    brasl	%r14, sparc_save_window@PLT
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB10_6:                               # %next.1086
    cgijlh	%r8, 1, .LBB10_19
# %bb.7:                                # %next.1090
    lgrl	%r3, sparc_retl@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_29
# %bb.8:                                # %bb.leaf_return
    cgijlh	%r10, 0, .LBB10_31
# %bb.9:
    lghi	%r2, 3
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB10_10:                              # %next.1210
    clgijh	%r8, 6, .LBB10_31
# %bb.11:                               # %next.1210
    lghi	%r0, 1
    sllg	%r0, %r0, 0(%r8)
    tmll	%r0, 84
    je	.LBB10_31
# %bb.12:                               # %next.1224
    cgijlh	%r8, 4, .LBB10_21
# %bb.13:                               # %next.1226
    lgrl	%r3, sparc_cmp@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_21
# %bb.14:                               # %bb.capture_compare
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB10_31
# %bb.15:                               # %next.1448
    lrvg	%r2, 8(%r9)
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, sparc_operand@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.16:                               # %next.1459
    lgr	%r8, %r2
    lrvg	%r2, 24(%r9)
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, sparc_operand@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.17:                               # %next.1470
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 16(%r13)
    srl	%r8, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r8, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 24(%r13)
    srl	%r2, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    lgrl	%r3, sparc_cmp_capture@GOT
    stc	%r2, 27(%r13)
    stc	%r1, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    mvi	40(%r11), 1
.LBB10_18:                              # %bb.skip
    lghi	%r2, 1
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB10_19:                              # %bb.branch
    lgrl	%r3, sparc_call@GOT
    lg	%r11, 352(%r15)
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_32
# %bb.20:                               # %bb.direct_call
    stg	%r11, 168(%r15)
    stg	%r10, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r8
    brasl	%r14, sparc_direct_call@PLT
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB10_21:                              # %bb.result_operand
    sllg	%r1, %r8, 3
    lrvg	%r2, -8(%r1,%r9)
    cli	0(%r2), 37
    jlh	.LBB10_31
# %bb.22:                               # %next.7.i
    cli	3(%r2), 0
    jlh	.LBB10_31
# %bb.23:                               # %next.15.i
    lb	%r1, 2(%r2)
    llgcr	%r0, %r1
    aghi	%r0, -48
    clgijh	%r0, 7, .LBB10_31
# %bb.24:                               # %next.21.i
    lb	%r2, 1(%r2)
    llcr	%r2, %r2
    ahi	%r2, -103
    clijh	%r2, 8, .LBB10_31
# %bb.25:                               # %next.21.i
    llgfr	%r2, %r2
    sllg	%r2, %r2, 2
    larl	%r3, .LJTI10_0
    agf	%r3, 0(%r2,%r3)
    br	%r3
.LBB10_26:                              # %bb.global.i
    cgije	%r0, 1, .LBB10_42
# %bb.27:                               # %bb.global.i
    cgijlh	%r0, 0, .LBB10_31
# %bb.28:                               # %bb.zero.i
    lgrl	%r11, sparc_zero@GOT
    j	.LBB10_45
.LBB10_29:                              # %next.1098
    lgrl	%r3, sparc_ret@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.30:                               # %next.1098
    lghi	%r2, 4
    cgijlh	%r10, 0, .LBB10_3
.LBB10_31:                              # %bb.invalid
    lghi	%r2, 0
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB10_32:                              # %next.1135
    stg	%r6, 176(%r15)                  # 8-byte Spill
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r8
    lgr	%r6, %r11
    brasl	%r14, asmx_sparc_float_branch@PLT
    cgijlh	%r2, 0, .LBB10_3
# %bb.33:                               # %next.1148
    stg	%r11, 168(%r15)
    stg	%r10, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r8
    lg	%r6, 176(%r15)                  # 8-byte Reload
    brasl	%r14, sparc_branch_operands@PLT
    cgijlh	%r2, 0, .LBB10_3
# %bb.34:                               # %next.1165
    lrvg	%r7, 0(%r9)
    lg	%r6, 176(%r15)                  # 8-byte Reload
    j	.LBB10_1
.LBB10_35:                              # %bb.local.i
    cgije	%r10, 0, .LBB10_31
# %bb.36:
    lgrl	%r1, sparc_local@GOT
    j	.LBB10_44
.LBB10_37:                              # %bb.incoming.i
    cgije	%r10, 0, .LBB10_31
# %bb.38:                               # %bb.incoming.i
    llcr	%r1, %r1
    cijle	%r1, 53, .LBB10_41
    j	.LBB10_31
.LBB10_39:                              # %bb.outgoing.i
    llcr	%r1, %r1
    cijh	%r1, 53, .LBB10_31
# %bb.40:                               # %next.50.i
    cgijlh	%r10, 0, .LBB10_43
.LBB10_41:
    lgrl	%r1, sparc_out@GOT
    j	.LBB10_44
.LBB10_42:
    lgrl	%r11, sparc_g1@GOT
    j	.LBB10_45
.LBB10_43:                              # %next.50.i
    lgrl	%r1, sparc_window_out@GOT
.LBB10_44:                              # %sparc_register.exit
    sllg	%r11, %r0, 3
    algr	%r11, %r1
    jhe	.LBB10_31
.LBB10_45:                              # %next.1248
    lb	%r6, 0(%r11)
    cgijlh	%r8, 2, .LBB10_50
# %bb.46:                               # %bb.clear
    lgrl	%r3, sparc_clr@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.47:
    lgrl	%r2, sparc_zero@GOT
.LBB10_48:                              # %bb.move
    llcr	%r0, %r6
    cijlh	%r0, 48, .LBB10_56
.LBB10_49:                              # %bb.skip
    mvi	0(%r12), 0
    j	.LBB10_18
.LBB10_50:                              # %next.1254
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB10_31
# %bb.51:                               # %next.1262
    cgijlh	%r8, 4, .LBB10_59
# %bb.52:                               # %bb.two_operands
    lgrl	%r3, sparc_sethi@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_66
# %bb.53:                               # %bb.sethi
    lrvg	%r2, 8(%r9)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.54:                               # %next.1415
    llcr	%r0, %r6
    cije	%r0, 48, .LBB10_49
# %bb.55:                               # %next.1417
    llgc	%r0, 1(%r13)
    lb	%r1, 2(%r13)
    lb	%r2, 0(%r13)
    sllg	%r0, %r0, 8
    lgr	%r4, %r0
    rosbg	%r4, %r1, 32, 47, 16
    rosbg	%r0, %r2, 56, 57, 0
    sll	%r2, 2
    srl	%r0, 6
    srl	%r4, 14
    stc	%r2, 1(%r13)
    lgrl	%r3, sparc_high_value@GOT
    stc	%r4, 3(%r13)
    stc	%r0, 2(%r13)
    mvhi	4(%r13), 0
    mvi	0(%r13), 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    lgr	%r5, %r11
    j	.LBB10_58
.LBB10_56:                              # %next.1390
    lgrl	%r3, sparc_unary@GOT
    la	%r4, 8(%r13)
    lghi	%r1, 16
    lgr	%r0, %r11
    lgr	%r11, %r2
.LBB10_57:                              # %bb.emit
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r5, %r0
    srl	%r5, 16
    srlg	%r14, %r0, 32
    srlg	%r10, %r0, 40
    srlg	%r9, %r0, 48
    srlg	%r8, %r0, 56
    stc	%r0, 0(%r4)
    srl	%r0, 24
    stc	%r8, 7(%r4)
    stc	%r9, 6(%r4)
    stc	%r10, 5(%r4)
    stc	%r14, 4(%r4)
    stc	%r0, 3(%r4)
    stc	%r5, 2(%r4)
    stc	%r2, 1(%r4)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r2, %r11
    srl	%r2, 16
    lr	%r4, %r11
    srl	%r4, 24
    srlg	%r5, %r11, 32
    srlg	%r14, %r11, 40
    srlg	%r10, %r11, 48
    srlg	%r9, %r11, 56
    stc	%r9, 7(%r1,%r13)
    stc	%r10, 6(%r1,%r13)
    stc	%r14, 5(%r1,%r13)
    stc	%r5, 4(%r1,%r13)
    stc	%r4, 3(%r1,%r13)
    stc	%r2, 2(%r1,%r13)
    stc	%r0, 1(%r1,%r13)
    lghi	%r5, 0
    stc	%r11, 0(%r1,%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
.LBB10_58:                              # %common.ret
    brasl	%r14, asmx_render@PLT
    j	.LBB10_18
.LBB10_59:                              # %next.1264
    lgrl	%r3, sparc_operations@GOT
    lghi	%r4, 17
    lgr	%r2, %r7
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.60:                               # %next.1273
    lrvg	%r1, 32(%r9)
    cli	0(%r1), 44
    jlh	.LBB10_31
# %bb.61:                               # %next.1281
    lgr	%r8, %r2
    lrvg	%r2, 8(%r9)
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, sparc_operand@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.62:                               # %next.1292
    lgr	%r7, %r2
    lrvg	%r2, 24(%r9)
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, sparc_operand@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.63:                               # %next.1303
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r3, %r7, 32
    srlg	%r4, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    stc	%r7, 16(%r13)
    srl	%r7, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r7, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 24(%r13)
    srl	%r2, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    stc	%r2, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    llc	%r0, 16(%r8)
    cije	%r0, 0, .LBB10_69
# %bb.64:                               # %next.1303
    cijlh	%r0, 2, .LBB10_68
# %bb.65:                               # %bb.divide
    lgrl	%r3, sparc_div_guard@GOT
    lghi	%r5, 0
    llcr	%r10, %r6
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r12, %r2
    lghi	%r2, 1
    cije	%r10, 48, .LBB10_3
    j	.LBB10_70
.LBB10_66:                              # %next.1369
    lgrl	%r3, sparc_mov@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_31
# %bb.67:                               # %next.1377
    lrvg	%r2, 8(%r9)
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, sparc_operand@PLT
    cgijlh	%r2, 0, .LBB10_48
    j	.LBB10_31
.LBB10_68:                              # %next.1317
    lgrl	%r3, sparc_negate_rhs@GOT
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r0, sparc_inverted@GOT
    lgr	%r12, %r2
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 24(%r13)
    srl	%r0, 24
    stc	%r14, 31(%r13)
    stc	%r5, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    stc	%r0, 27(%r13)
    stc	%r2, 26(%r13)
    stc	%r1, 25(%r13)
.LBB10_69:                              # %bb.binary
    llcr	%r0, %r6
    cije	%r0, 48, .LBB10_49
.LBB10_70:                              # %next.1343
    lgrl	%r3, sparc_binary@GOT
    la	%r0, 8(%r8)
    lghi	%r1, 8
    lgr	%r4, %r13
    j	.LBB10_57
.Lfunc_end10:
    .size	asmx_lower_sparc, .Lfunc_end10-asmx_lower_sparc
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI10_0:
    .long	.LBB10_26-.LJTI10_0
    .long	.LBB10_31-.LJTI10_0
    .long	.LBB10_37-.LJTI10_0
    .long	.LBB10_31-.LJTI10_0
    .long	.LBB10_31-.LJTI10_0
    .long	.LBB10_35-.LJTI10_0
    .long	.LBB10_31-.LJTI10_0
    .long	.LBB10_31-.LJTI10_0
    .long	.LBB10_39-.LJTI10_0
                                        # -- End function
    .type	sparc_operations,@object        # @sparc_operations
    .globl	sparc_operations
sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"
    .size	sparc_operations, 290

    .type	sparc_out,@object               # @sparc_out
    .globl	sparc_out
sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"
    .size	sparc_out, 64

    .type	sparc_window_out,@object        # @sparc_window_out
    .globl	sparc_window_out
sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"
    .size	sparc_window_out, 64

    .type	sparc_local,@object             # @sparc_local
    .globl	sparc_local
sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"
    .size	sparc_local, 64

    .type	sparc_g1,@object                # @sparc_g1
    .globl	sparc_g1
sparc_g1:
    .asciz	"g1"
    .size	sparc_g1, 3

    .type	sparc_zero,@object              # @sparc_zero
    .globl	sparc_zero
sparc_zero:
    .asciz	"0"
    .size	sparc_zero, 2

    .type	sparc_sp,@object                # @sparc_sp
    .globl	sparc_sp
sparc_sp:
    .asciz	"%sp"
    .size	sparc_sp, 4

    .type	sparc_o6,@object                # @sparc_o6
    .globl	sparc_o6
sparc_o6:
    .asciz	"%o6"
    .size	sparc_o6, 4

    .type	sparc_o0,@object                # @sparc_o0
    .globl	sparc_o0
sparc_o0:
    .asciz	"%o0"
    .size	sparc_o0, 4

    .type	sparc_g0_name,@object           # @sparc_g0_name
    .globl	sparc_g0_name
sparc_g0_name:
    .asciz	"%g0"
    .size	sparc_g0_name, 4

    .type	sparc_save,@object              # @sparc_save
    .globl	sparc_save
sparc_save:
    .asciz	"save"
    .size	sparc_save, 5

    .type	sparc_restore,@object           # @sparc_restore
    .globl	sparc_restore
sparc_restore:
    .asciz	"restore"
    .size	sparc_restore, 8

    .type	sparc_retl,@object              # @sparc_retl
    .globl	sparc_retl
sparc_retl:
    .asciz	"retl"
    .size	sparc_retl, 5

    .type	sparc_ret,@object               # @sparc_ret
    .globl	sparc_ret
sparc_ret:
    .asciz	"ret"
    .size	sparc_ret, 4

    .type	sparc_mov,@object               # @sparc_mov
    .globl	sparc_mov
sparc_mov:
    .asciz	"mov"
    .size	sparc_mov, 4

    .type	sparc_clr,@object               # @sparc_clr
    .globl	sparc_clr
sparc_clr:
    .asciz	"clr"
    .size	sparc_clr, 4

    .type	sparc_sethi,@object             # @sparc_sethi
    .globl	sparc_sethi
sparc_sethi:
    .asciz	"sethi"
    .size	sparc_sethi, 6

    .type	sparc_register_directive,@object # @sparc_register_directive
    .globl	sparc_register_directive
sparc_register_directive:
    .asciz	".register"
    .size	sparc_register_directive, 10

    .type	sparc_window_directive,@object  # @sparc_window_directive
    .globl	sparc_window_directive
sparc_window_directive:
    .asciz	".cfi_window_save"
    .size	sparc_window_directive, 17

    .type	sparc_binary,@object            # @sparc_binary
    .globl	sparc_binary
sparc_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	sparc_binary, 19

    .type	sparc_unary,@object             # @sparc_unary
    .globl	sparc_unary
sparc_unary:
    .asciz	"    mov #b, #c\n"
    .size	sparc_unary, 16

    .type	sparc_high_value,@object        # @sparc_high_value
    .globl	sparc_high_value
sparc_high_value:
    .asciz	"    mov #s, #0\n"
    .size	sparc_high_value, 16

    .type	sparc_negate_rhs,@object        # @sparc_negate_rhs
    .globl	sparc_negate_rhs
sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"
    .size	sparc_negate_rhs, 34

    .type	sparc_inverted,@object          # @sparc_inverted
    .globl	sparc_inverted
sparc_inverted:
    .asciz	"__asmx_sparc_not"
    .size	sparc_inverted, 17

    .type	sparc_div_guard,@object         # @sparc_div_guard
    .globl	sparc_div_guard
sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"
    .size	sparc_div_guard, 77

    .type	sparc_restore_add,@object       # @sparc_restore_add
    .globl	sparc_restore_add
sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"
    .size	sparc_restore_add, 20

    .type	sparc_cmp,@object               # @sparc_cmp
    .globl	sparc_cmp
sparc_cmp:
    .asciz	"cmp"
    .size	sparc_cmp, 4

    .type	sparc_icc,@object               # @sparc_icc
    .globl	sparc_icc
sparc_icc:
    .asciz	"%icc"
    .size	sparc_icc, 5

    .type	sparc_xcc,@object               # @sparc_xcc
    .globl	sparc_xcc
sparc_xcc:
    .asciz	"%xcc"
    .size	sparc_xcc, 5

    .type	sparc_ba,@object                # @sparc_ba
    .globl	sparc_ba
sparc_ba:
    .asciz	"ba"
    .size	sparc_ba, 3

    .type	sparc_b,@object                 # @sparc_b
    .globl	sparc_b
sparc_b:
    .asciz	"b"
    .size	sparc_b, 2

    .type	sparc_taken,@object             # @sparc_taken
    .globl	sparc_taken
sparc_taken:
    .asciz	"pt"
    .size	sparc_taken, 3

    .type	sparc_not_taken,@object         # @sparc_not_taken
    .globl	sparc_not_taken
sparc_not_taken:
    .asciz	"pn"
    .size	sparc_not_taken, 3

    .type	sparc_cmp_left,@object          # @sparc_cmp_left
    .globl	sparc_cmp_left
sparc_cmp_left:
    .asciz	"__asmx_sparc_left"
    .size	sparc_cmp_left, 18

    .type	sparc_cmp_right,@object         # @sparc_cmp_right
    .globl	sparc_cmp_right
sparc_cmp_right:
    .asciz	"__asmx_sparc_right"
    .size	sparc_cmp_right, 19

    .type	sparc_cmp_capture,@object       # @sparc_cmp_capture
    .globl	sparc_cmp_capture
sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"
    .size	sparc_cmp_capture, 62

    .type	sparc_narrow_signed,@object     # @sparc_narrow_signed
    .globl	sparc_narrow_signed
sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_signed, 67

    .type	sparc_narrow_unsigned,@object   # @sparc_narrow_unsigned
    .globl	sparc_narrow_unsigned
sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_unsigned, 65

    .type	sparc_narrow_left,@object       # @sparc_narrow_left
    .globl	sparc_narrow_left
sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"
    .size	sparc_narrow_left, 18

    .type	sparc_narrow_right,@object      # @sparc_narrow_right
    .globl	sparc_narrow_right
sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"
    .size	sparc_narrow_right, 18

    .type	sparc_branch_condition,@object  # @sparc_branch_condition
    .globl	sparc_branch_condition
sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"
    .size	sparc_branch_condition, 36

    .type	sparc_branch,@object            # @sparc_branch
    .globl	sparc_branch
sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"
    .size	sparc_branch, 40

    .type	sparc_jump,@object              # @sparc_jump
    .globl	sparc_jump
sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_jump, 20

    .type	sparc_branches,@object          # @sparc_branches
    .globl	sparc_branches
sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"
    .size	sparc_branches, 341

    .type	sparc_memory_ops,@object        # @sparc_memory_ops
    .globl	sparc_memory_ops
sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"
    .size	sparc_memory_ops, 92

    .type	sparc_access_load,@object       # @sparc_access_load
    .globl	sparc_access_load
sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"
    .size	sparc_access_load, 40

    .type	sparc_access_store,@object      # @sparc_access_store
    .globl	sparc_access_store
sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"
    .size	sparc_access_store, 24

    .type	sparc_access_load_immediate,@object # @sparc_access_load_immediate
    .globl	sparc_access_load_immediate
sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"
    .size	sparc_access_load_immediate, 40

    .type	sparc_access_store_immediate,@object # @sparc_access_store_immediate
    .globl	sparc_access_store_immediate
sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"
    .size	sparc_access_store_immediate, 24

    .type	sparc_memory_value,@object      # @sparc_memory_value
    .globl	sparc_memory_value
sparc_memory_value:
    .asciz	"__asmx_sparc_memory"
    .size	sparc_memory_value, 20

    .type	sparc_endian_value,@object      # @sparc_endian_value
    .globl	sparc_endian_value
sparc_endian_value:
    .asciz	"__asmx_endian_value"
    .size	sparc_endian_value, 20

    .type	sparc_memory_extend,@object     # @sparc_memory_extend
    .globl	sparc_memory_extend
sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"
    .size	sparc_memory_extend, 40

    .type	sparc_memory_move,@object       # @sparc_memory_move
    .globl	sparc_memory_move
sparc_memory_move:
    .asciz	"    mov #a, #s\n"
    .size	sparc_memory_move, 16

    .type	sparc_float_memory_value,@object # @sparc_float_memory_value
    .globl	sparc_float_memory_value
sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"
    .size	sparc_float_memory_value, 23

    .type	sparc_ld,@object                # @sparc_ld
    .globl	sparc_ld
sparc_ld:
    .asciz	"ld"
    .size	sparc_ld, 3

    .type	sparc_ldd,@object               # @sparc_ldd
    .globl	sparc_ldd
sparc_ldd:
    .asciz	"ldd"
    .size	sparc_ldd, 4

    .type	sparc_st,@object                # @sparc_st
    .globl	sparc_st
sparc_st:
    .asciz	"st"
    .size	sparc_st, 3

    .type	sparc_std,@object               # @sparc_std
    .globl	sparc_std
sparc_std:
    .asciz	"std"
    .size	sparc_std, 4

    .type	sparc_call,@object              # @sparc_call
    .globl	sparc_call
sparc_call:
    .asciz	"call"
    .size	sparc_call, 5

    .type	sparc_call_value,@object        # @sparc_call_value
    .globl	sparc_call_value
sparc_call_value:
    .asciz	"    call out0, #s"
    .size	sparc_call_value, 18

    .type	sparc_call_void,@object         # @sparc_call_void
    .globl	sparc_call_void
sparc_call_void:
    .asciz	"    call_void #s"
    .size	sparc_call_void, 17

    .type	sparc_call_float,@object        # @sparc_call_float
    .globl	sparc_call_float
sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"
    .size	sparc_call_float, 37

    .type	sparc_call_result,@object       # @sparc_call_result
    .globl	sparc_call_result
sparc_call_result:
    .asciz	"__asmx_sparc_call_value"
    .size	sparc_call_result, 24

    .type	sparc_call_argument,@object     # @sparc_call_argument
    .globl	sparc_call_argument
sparc_call_argument:
    .asciz	", #s"
    .size	sparc_call_argument, 5

    .type	sparc_call_void_clobber,@object # @sparc_call_void_clobber
    .globl	sparc_call_void_clobber
sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"
    .size	sparc_call_void_clobber, 21

    .type	sparc_call_clobbers,@object     # @sparc_call_clobbers
    .globl	sparc_call_clobbers
sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"
    .size	sparc_call_clobbers, 120

    .section	".note.GNU-stack","",@progbits
