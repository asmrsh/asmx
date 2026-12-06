    .file	"<stdin>"
    .text
    .globl	asmx_literal                    # -- Begin function asmx_literal
    .p2align	1
    .type	asmx_literal,@function
asmx_literal:                           # @asmx_literal
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
    llc	%r0, 0(%r2)
    cijlh	%r0, 45, .LBB0_2
# %bb.1:
    llihf	%r1, 214748364
    oilf	%r1, 3435973836
    lghi	%r4, 8
    j	.LBB0_3
.LBB0_2:                                # %entry
    llihf	%r1, 429496729
    oilf	%r1, 2576980377
    lghi	%r4, 5
.LBB0_3:                                # %entry
    lr	%r5, %r0
    ahi	%r5, -43
    nill	%r5, 65533
    chi	%r5, 0
    ipm	%r5
    afi	%r5, -268435456
    risbg	%r13, %r5, 63, 191, 33
    la	%r12, 0(%r13,%r2)
    cli	0(%r12), 48
    lghi	%r5, 10
    lhi	%r14, 1
    jlh	.LBB0_11
# %bb.4:                                # %next.19
    lghi	%r11, 2
    cijlh	%r13, 0, .LBB0_6
# %bb.5:                                # %next.19
    lghi	%r11, 1
.LBB0_6:                                # %next.19
    llc	%r11, 0(%r2,%r11)
    nill	%r11, 65503
    cijlh	%r11, 88, .LBB0_11
# %bb.7:                                # %next.30
    cijlh	%r0, 45, .LBB0_9
# %bb.8:
    lghi	%r4, 0
    llihh	%r1, 2048
    j	.LBB0_10
.LBB0_9:                                # %next.30
    llihf	%r1, 268435455
    oilf	%r1, 4294967295
    lghi	%r4, 15
.LBB0_10:                               # %next.30
    la	%r12, 2(%r2,%r13)
    la	%r13, 2(%r13)
    lghi	%r5, 16
    lhi	%r14, 0
.LBB0_11:                               # %bb.scan.preheader
    llc	%r8, 0(%r12)
    cije	%r8, 0, .LBB0_30
# %bb.12:                               # %next.39.preheader
    la	%r11, 1(%r2,%r13)
    lghi	%r13, 0
    lghi	%r10, -6
    lghi	%r12, 0
    j	.LBB0_14
.LBB0_13:                               # %next.75.1
                                        #   in Loop: Header=BB0_14 Depth=1
    llc	%r8, 1(%r11)
    msgr	%r9, %r5
    agr	%r13, %r9
    la	%r12, 2(%r12)
    la	%r11, 2(%r11)
    cije	%r8, 0, .LBB0_32
.LBB0_14:                               # %next.39
                                        # =>This Inner Loop Header: Depth=1
    llgcr	%r8, %r8
    lay	%r9, -48(%r8)
    clgijl	%r9, 10, .LBB0_18
# %bb.15:                               # %next.45
                                        #   in Loop: Header=BB0_14 Depth=1
    lghi	%r2, 0
    cijlh	%r14, 0, .LBB0_29
# %bb.16:                               # %next.49
                                        #   in Loop: Header=BB0_14 Depth=1
    oill	%r8, 32
    lay	%r9, -103(%r8)
    clgrjl	%r9, %r10, .LBB0_29
# %bb.17:                               # %next.57
                                        #   in Loop: Header=BB0_14 Depth=1
    aghi	%r8, -87
    lgr	%r9, %r8
.LBB0_18:                               # %bb.accumulate
                                        #   in Loop: Header=BB0_14 Depth=1
    lghi	%r2, 0
    clgrjh	%r13, %r1, .LBB0_29
# %bb.19:                               # %next.64
                                        #   in Loop: Header=BB0_14 Depth=1
    cgrjlh	%r13, %r1, .LBB0_21
# %bb.20:                               # %next.64
                                        #   in Loop: Header=BB0_14 Depth=1
    clgrjh	%r9, %r4, .LBB0_29
.LBB0_21:                               # %next.75
                                        #   in Loop: Header=BB0_14 Depth=1
    llc	%r8, 0(%r11)
    msgr	%r13, %r5
    agr	%r9, %r13
    cije	%r8, 0, .LBB0_31
# %bb.22:                               # %next.39.1
                                        #   in Loop: Header=BB0_14 Depth=1
    llgfr	%r8, %r8
    lay	%r13, -48(%r8)
    clgijl	%r13, 10, .LBB0_26
# %bb.23:                               # %next.45.1
                                        #   in Loop: Header=BB0_14 Depth=1
    cijlh	%r14, 0, .LBB0_29
# %bb.24:                               # %next.49.1
                                        #   in Loop: Header=BB0_14 Depth=1
    oill	%r8, 32
    lay	%r13, -103(%r8)
    clgrjl	%r13, %r10, .LBB0_29
# %bb.25:                               # %next.57.1
                                        #   in Loop: Header=BB0_14 Depth=1
    aghi	%r8, -87
    lgr	%r13, %r8
.LBB0_26:                               # %bb.accumulate.1
                                        #   in Loop: Header=BB0_14 Depth=1
    clgrjh	%r9, %r1, .LBB0_29
# %bb.27:                               # %next.64.1
                                        #   in Loop: Header=BB0_14 Depth=1
    cgrjlh	%r9, %r1, .LBB0_13
# %bb.28:                               # %next.64.1
                                        #   in Loop: Header=BB0_14 Depth=1
    clgrjle	%r13, %r4, .LBB0_13
.LBB0_29:                               # %common.ret
    lmg	%r8, %r15, 64(%r15)
    br	%r14
.LBB0_30:
    lghi	%r2, 0
    lmg	%r8, %r15, 64(%r15)
    br	%r14
.LBB0_31:
    lghi	%r12, 1
    lgr	%r13, %r9
.LBB0_32:                               # %bb.finish
    cgije	%r12, 0, .LBB0_29
# %bb.33:                               # %next.87
    cijlh	%r0, 45, .LBB0_35
# %bb.34:
    lcgr	%r13, %r13
.LBB0_35:                               # %next.87
    stc	%r13, 0(%r3)
    lr	%r0, %r13
    srl	%r0, 8
    stc	%r0, 1(%r3)
    lr	%r0, %r13
    srl	%r0, 16
    stc	%r0, 2(%r3)
    lr	%r0, %r13
    srl	%r0, 24
    stc	%r0, 3(%r3)
    srlg	%r0, %r13, 32
    stc	%r0, 4(%r3)
    srlg	%r0, %r13, 40
    stc	%r0, 5(%r3)
    srlg	%r0, %r13, 48
    stc	%r0, 6(%r3)
    srlg	%r0, %r13, 56
    stc	%r0, 7(%r3)
    lghi	%r2, 1
    lmg	%r8, %r15, 64(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_literal, .Lfunc_end0-asmx_literal
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
