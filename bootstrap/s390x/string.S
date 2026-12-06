    .file	"<stdin>"
    .text
    .globl	asmx_hex_word                   # -- Begin function asmx_hex_word
    .p2align	1
    .type	asmx_hex_word,@function
asmx_hex_word:                          # @asmx_hex_word
# %bb.0:                                # %entry
    llgc	%r3, 0(%r2)
    lay	%r1, -48(%r3)
    clgijl	%r1, 10, .LBB0_3
# %bb.1:                                # %next.9
    oill	%r3, 32
    lay	%r0, -103(%r3)
    lghi	%r1, -6
    clgr	%r0, %r1
    llilh	%r0, 1
    jl	.LBB0_13
# %bb.2:                                # %next.17
    aghi	%r3, -87
    lgr	%r1, %r3
.LBB0_3:                                # %bb.combine
    llgc	%r4, 1(%r2)
    lay	%r3, -48(%r4)
    clgijl	%r3, 10, .LBB0_6
# %bb.4:                                # %next.9.1
    oill	%r4, 32
    lay	%r0, -103(%r4)
    lghi	%r3, -6
    clgr	%r0, %r3
    llilh	%r0, 1
    jl	.LBB0_13
# %bb.5:                                # %next.17.1
    aghi	%r4, -87
    lgr	%r3, %r4
.LBB0_6:                                # %bb.combine.1
    llgc	%r5, 2(%r2)
    lay	%r4, -48(%r5)
    clgijl	%r4, 10, .LBB0_9
# %bb.7:                                # %next.9.2
    oill	%r5, 32
    lay	%r0, -103(%r5)
    lghi	%r4, -6
    clgr	%r0, %r4
    llilh	%r0, 1
    jl	.LBB0_13
# %bb.8:                                # %next.17.2
    aghi	%r5, -87
    lgr	%r4, %r5
.LBB0_9:                                # %bb.combine.2
    llgc	%r2, 3(%r2)
    lay	%r0, -48(%r2)
    clgijl	%r0, 10, .LBB0_12
# %bb.10:                               # %next.9.3
    oill	%r2, 32
    lay	%r0, -103(%r2)
    lghi	%r5, -6
    clgr	%r0, %r5
    llilh	%r0, 1
    jl	.LBB0_13
# %bb.11:                               # %next.17.3
    aghi	%r2, -87
    lgr	%r0, %r2
.LBB0_12:                               # %bb.combine.3
    sllg	%r1, %r1, 8
    rosbg	%r1, %r3, 0, 59, 4
    ogr	%r4, %r1
    rosbg	%r0, %r4, 0, 59, 4
.LBB0_13:                               # %common.ret
    lgr	%r2, %r0
    br	%r14
.Lfunc_end0:
    .size	asmx_hex_word, .Lfunc_end0-asmx_hex_word
                                        # -- End function
    .globl	asmx_decode_string              # -- Begin function asmx_decode_string
    .p2align	1
    .type	asmx_decode_string,@function
asmx_decode_string:                     # @asmx_decode_string
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    cli	0(%r2), 34
    jlh	.LBB1_2
# %bb.1:                                # %bb.scan.preheader
    llc	%r4, 1(%r2)
    cijhe	%r4, 32, .LBB1_4
.LBB1_2:                                # %bb.invalid
    lghi	%r1, -1
.LBB1_3:                                # %common.ret
    lgr	%r2, %r1
    lmg	%r6, %r15, 48(%r15)
    br	%r14
.LBB1_4:                                # %next.51.lr.ph
    lghi	%r13, 0
    lghi	%r12, 1
    llihf	%r0, 2863311530
    oilf	%r0, 2863311531
    lghi	%r1, 0
.LBB1_5:                                # %next.51
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_18 Depth 2
                                        #     Child Loop BB1_74 Depth 2
                                        #     Child Loop BB1_77 Depth 2
    llcr	%r5, %r4
    cije	%r5, 92, .LBB1_9
# %bb.6:                                # %next.51
                                        #   in Loop: Header=BB1_5 Depth=1
    cije	%r5, 34, .LBB1_78
# %bb.7:                                # %next.59
                                        #   in Loop: Header=BB1_5 Depth=1
    lbr	%r14, %r4
    cijl	%r14, 0, .LBB1_12
# %bb.8:                                #   in Loop: Header=BB1_5 Depth=1
    lgr	%r5, %r12
    j	.LBB1_66
.LBB1_9:                                # %bb.escaped
                                        #   in Loop: Header=BB1_5 Depth=1
    llc	%r4, 2(%r2,%r13)
    lr	%r5, %r4
    ahi	%r5, -34
    clijh	%r5, 83, .LBB1_2
# %bb.10:                               # %bb.escaped
                                        #   in Loop: Header=BB1_5 Depth=1
    llgfr	%r5, %r5
    sllg	%r5, %r5, 2
    larl	%r14, .LJTI1_0
    agf	%r14, 0(%r5,%r14)
    la	%r5, 2(%r13)
    br	%r14
.LBB1_11:                               # %bb.escape_b
                                        #   in Loop: Header=BB1_5 Depth=1
    lhi	%r4, 8
    j	.LBB1_66
.LBB1_12:                               # %bb.utf8
                                        #   in Loop: Header=BB1_5 Depth=1
    lr	%r14, %r4
    ahi	%r14, 11
    llcr	%r14, %r14
    chi	%r14, 205
    jl	.LBB1_2
# %bb.13:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    chi	%r5, 240
    jhe	.LBB1_15
# %bb.14:                               #   in Loop: Header=BB1_5 Depth=1
    lghi	%r10, 15
    lghi	%r13, 2048
    lghi	%r11, 2
    chi	%r5, 224
    jl	.LBB1_16
    j	.LBB1_17
.LBB1_15:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    lghi	%r10, 7
    llilh	%r13, 1
    lghi	%r11, 3
    chi	%r5, 224
    jhe	.LBB1_17
.LBB1_16:                               #   in Loop: Header=BB1_5 Depth=1
    lghi	%r10, 31
    lghi	%r13, 128
    lghi	%r11, 1
.LBB1_17:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    llgcr	%r14, %r4
    ngr	%r14, %r10
    la	%r5, 0(%r12,%r11)
    lay	%r9, -3(%r11)
    lay	%r8, -2(%r11)
    lay	%r7, -1(%r11)
    agr	%r12, %r2
    lghi	%r6, 0
.LBB1_18:                               # %bb.utf8_more
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    llgc	%r10, 1(%r6,%r12)
    aghi	%r10, -128
    clgijh	%r10, 63, .LBB1_2
# %bb.19:                               # %next.208
                                        #   in Loop: Header=BB1_18 Depth=2
    rosbg	%r10, %r14, 0, 57, 6
    cgrje	%r7, %r6, .LBB1_60
# %bb.20:                               # %bb.utf8_more.1
                                        #   in Loop: Header=BB1_18 Depth=2
    llgc	%r14, 2(%r6,%r12)
    aghi	%r14, -128
    clgijh	%r14, 63, .LBB1_2
# %bb.21:                               # %next.208.1
                                        #   in Loop: Header=BB1_18 Depth=2
    rosbg	%r14, %r10, 0, 57, 6
    cgrje	%r8, %r6, .LBB1_62
# %bb.22:                               # %bb.utf8_more.2
                                        #   in Loop: Header=BB1_18 Depth=2
    llgc	%r10, 3(%r6,%r12)
    aghi	%r10, -128
    clgijh	%r10, 63, .LBB1_2
# %bb.23:                               # %next.208.2
                                        #   in Loop: Header=BB1_18 Depth=2
    rosbg	%r10, %r14, 0, 57, 6
    cgrje	%r9, %r6, .LBB1_60
# %bb.24:                               # %bb.utf8_more.3
                                        #   in Loop: Header=BB1_18 Depth=2
    llgc	%r14, 4(%r6,%r12)
    aghi	%r14, -128
    clgijh	%r14, 63, .LBB1_2
# %bb.25:                               # %next.208.3
                                        #   in Loop: Header=BB1_18 Depth=2
    rosbg	%r14, %r10, 0, 57, 6
    la	%r6, 4(%r6)
    lgr	%r4, %r14
    cgrjlh	%r11, %r6, .LBB1_18
    j	.LBB1_61
.LBB1_26:                               # %bb.escape_f
                                        #   in Loop: Header=BB1_5 Depth=1
    lhi	%r4, 12
    j	.LBB1_66
.LBB1_27:                               # %bb.escape_u
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r4, 1(%r2,%r5)
    lay	%r12, -48(%r4)
    clgijl	%r12, 10, .LBB1_30
# %bb.28:                               # %next.9.i
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r4, 32
    lay	%r14, -103(%r4)
    lghi	%r12, -6
    clgrjl	%r14, %r12, .LBB1_2
# %bb.29:                               # %next.17.i
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r4, -87
    lgr	%r12, %r4
.LBB1_30:                               # %bb.combine.i
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r4, 2(%r2,%r5)
    lay	%r11, -48(%r4)
    clgijl	%r11, 10, .LBB1_33
# %bb.31:                               # %next.9.1.i
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r4, 32
    lay	%r14, -103(%r4)
    lghi	%r11, -6
    clgrjl	%r14, %r11, .LBB1_2
# %bb.32:                               # %next.17.1.i
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r4, -87
    lgr	%r11, %r4
.LBB1_33:                               # %bb.combine.1.i
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r4, 3(%r2,%r5)
    lay	%r14, -48(%r4)
    clgijl	%r14, 10, .LBB1_36
# %bb.34:                               # %next.9.2.i
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r4, 32
    lay	%r14, -103(%r4)
    lghi	%r10, -6
    clgrjl	%r14, %r10, .LBB1_2
# %bb.35:                               # %next.17.2.i
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r4, -87
    lgr	%r14, %r4
.LBB1_36:                               # %bb.combine.2.i
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r5, 4(%r2,%r5)
    lay	%r4, -48(%r5)
    clgijl	%r4, 10, .LBB1_39
# %bb.37:                               # %next.9.3.i
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r5, 32
    lay	%r4, -103(%r5)
    lghi	%r10, -6
    clgrjl	%r4, %r10, .LBB1_2
# %bb.38:                               # %next.17.3.i
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r5, -87
    lgr	%r4, %r5
.LBB1_39:                               # %asmx_hex_word.exit
                                        #   in Loop: Header=BB1_5 Depth=1
    sllg	%r5, %r11, 4
    rosbg	%r5, %r12, 0, 55, 8
    ogr	%r5, %r14
    rosbg	%r4, %r5, 0, 59, 4
    lay	%r12, -55296(%r4)
    clgfi	%r12, 2047
    la	%r5, 6(%r13)
    jh	.LBB1_65
# %bb.40:                               # %next.130
                                        #   in Loop: Header=BB1_5 Depth=1
    clgfi	%r4, 56319
    jh	.LBB1_2
# %bb.41:                               # %next.134
                                        #   in Loop: Header=BB1_5 Depth=1
    lgr	%r4, %r2
    agr	%r4, %r13
    cli	7(%r4), 92
    jlh	.LBB1_2
# %bb.42:                               # %next.143
                                        #   in Loop: Header=BB1_5 Depth=1
    cli	8(%r4), 117
    jlh	.LBB1_2
# %bb.43:                               # %next.152
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r4, 9(%r13,%r2)
    lay	%r5, -48(%r4)
    clgijl	%r5, 10, .LBB1_46
# %bb.44:                               # %next.9.i101
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r4, 32
    lay	%r5, -103(%r4)
    lghi	%r14, -6
    clgrjl	%r5, %r14, .LBB1_2
# %bb.45:                               # %next.17.i104
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r4, -87
    lgr	%r5, %r4
.LBB1_46:                               # %bb.combine.i106
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r4, 10(%r13,%r2)
    lay	%r14, -48(%r4)
    clgijl	%r14, 10, .LBB1_49
# %bb.47:                               # %next.9.1.i115
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r4, 32
    lay	%r14, -103(%r4)
    lghi	%r11, -6
    clgrjl	%r14, %r11, .LBB1_2
# %bb.48:                               # %next.17.1.i118
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r4, -87
    lgr	%r14, %r4
.LBB1_49:                               # %bb.combine.1.i120
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r11, 11(%r13,%r2)
    lay	%r4, -48(%r11)
    clgijl	%r4, 10, .LBB1_52
# %bb.50:                               # %next.9.2.i129
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r11, 32
    lay	%r4, -103(%r11)
    lghi	%r10, -6
    clgrjl	%r4, %r10, .LBB1_2
# %bb.51:                               # %next.17.2.i132
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r11, -87
    lgr	%r4, %r11
.LBB1_52:                               # %bb.combine.2.i134
                                        #   in Loop: Header=BB1_5 Depth=1
    llgc	%r11, 12(%r13,%r2)
    lay	%r10, -48(%r11)
    clgijl	%r10, 10, .LBB1_55
# %bb.53:                               # %next.9.3.i145
                                        #   in Loop: Header=BB1_5 Depth=1
    oill	%r11, 32
    lay	%r10, -103(%r11)
    lghi	%r9, -6
    clgrjl	%r10, %r9, .LBB1_2
# %bb.54:                               # %next.17.3.i148
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r11, -87
    lgr	%r10, %r11
.LBB1_55:                               # %asmx_hex_word.exit155
                                        #   in Loop: Header=BB1_5 Depth=1
    sllg	%r14, %r14, 4
    rosbg	%r14, %r5, 0, 55, 8
    ogr	%r14, %r4
    rosbg	%r10, %r14, 0, 59, 4
    lay	%r4, -56320(%r10)
    clgfi	%r4, 1023
    jh	.LBB1_2
# %bb.56:                               # %bb.encode.thread
                                        #   in Loop: Header=BB1_5 Depth=1
    la	%r5, 12(%r13)
    sllg	%r14, %r12, 10
    lay	%r4, 65536(%r4,%r14)
    j	.LBB1_68
.LBB1_57:                               # %bb.escape_r
                                        #   in Loop: Header=BB1_5 Depth=1
    lhi	%r4, 13
    j	.LBB1_66
.LBB1_58:                               # %bb.escape_n
                                        #   in Loop: Header=BB1_5 Depth=1
    lhi	%r4, 10
    j	.LBB1_66
.LBB1_59:                               # %bb.escape_t
                                        #   in Loop: Header=BB1_5 Depth=1
    lhi	%r4, 9
    j	.LBB1_66
.LBB1_60:                               #   in Loop: Header=BB1_5 Depth=1
    lgr	%r4, %r10
    lgr	%r10, %r14
.LBB1_61:                               # %next.217
                                        #   in Loop: Header=BB1_5 Depth=1
    clgrjhe	%r4, %r13, .LBB1_63
    j	.LBB1_2
.LBB1_62:                               #   in Loop: Header=BB1_5 Depth=1
    lgr	%r4, %r14
    clgrjl	%r4, %r13, .LBB1_2
.LBB1_63:                               # %next.217
                                        #   in Loop: Header=BB1_5 Depth=1
    clgfi	%r4, 1114111
    jh	.LBB1_2
# %bb.64:                               # %next.217
                                        #   in Loop: Header=BB1_5 Depth=1
    risbg	%r14, %r10, 49, 186, 0
    cghi	%r14, 864
    je	.LBB1_2
.LBB1_65:                               # %bb.encode
                                        #   in Loop: Header=BB1_5 Depth=1
    clgijhe	%r4, 128, .LBB1_68
.LBB1_66:                               # %bb.emit_byte
                                        #   in Loop: Header=BB1_5 Depth=1
    stc	%r4, 0(%r3,%r1)
    la	%r1, 1(%r1)
.LBB1_67:                               # %bb.scan.backedge
                                        #   in Loop: Header=BB1_5 Depth=1
    llc	%r4, 1(%r2,%r5)
    la	%r12, 1(%r5)
    lgr	%r13, %r5
    cijhe	%r4, 32, .LBB1_5
    j	.LBB1_2
.LBB1_68:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    clgfi	%r4, 65536
    jhe	.LBB1_70
# %bb.69:                               #   in Loop: Header=BB1_5 Depth=1
    lghi	%r14, 224
    lghi	%r13, 12
    clgfi	%r4, 2048
    jl	.LBB1_71
    j	.LBB1_72
.LBB1_70:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    lghi	%r14, 240
    lghi	%r13, 18
    clgfi	%r4, 2048
    jhe	.LBB1_72
.LBB1_71:                               #   in Loop: Header=BB1_5 Depth=1
    lghi	%r14, 192
    lghi	%r13, 6
.LBB1_72:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    srlg	%r12, %r4, 0(%r13)
    ogr	%r12, %r14
    stc	%r12, 0(%r3,%r1)
    lgr	%r12, %r13
    msgr	%r12, %r0
    aghi	%r12, -2
    srlg	%r14, %r12, 1
    la	%r14, 1(%r14)
    tmll	%r14, 3
    la	%r1, 1(%r1)
    je	.LBB1_75
# %bb.73:                               # %bb.emit_rest.prol.preheader
                                        #   in Loop: Header=BB1_5 Depth=1
    risbg	%r14, %r14, 62, 191, 0
    mghi	%r14, 6
.LBB1_74:                               # %bb.emit_rest.prol
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    aghi	%r13, -6
    lr	%r11, %r13
    nill	%r11, 62
    srlg	%r11, %r4, 0(%r11)
    nilf	%r11, 63
    oill	%r11, 128
    stc	%r11, 0(%r1,%r3)
    aghi	%r14, -6
    la	%r1, 1(%r1)
    jlh	.LBB1_74
.LBB1_75:                               # %bb.emit_rest.prol.loopexit
                                        #   in Loop: Header=BB1_5 Depth=1
    clgijl	%r12, 6, .LBB1_67
# %bb.76:                               # %bb.emit_rest.preheader
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r13, -24
    lgr	%r12, %r3
    agr	%r12, %r1
.LBB1_77:                               # %bb.emit_rest
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lr	%r14, %r13
    ahi	%r14, 82
    nill	%r14, 62
    srlg	%r14, %r4, 0(%r14)
    nilf	%r14, 63
    oill	%r14, 128
    stc	%r14, 0(%r12)
    lr	%r14, %r13
    ahi	%r14, 76
    nill	%r14, 62
    srlg	%r14, %r4, 0(%r14)
    nilf	%r14, 63
    oill	%r14, 128
    stc	%r14, 1(%r12)
    lr	%r14, %r13
    ahi	%r14, 70
    nill	%r14, 62
    srlg	%r14, %r4, 0(%r14)
    nilf	%r14, 63
    oill	%r14, 128
    stc	%r14, 2(%r12)
    lr	%r14, %r13
    nill	%r14, 62
    srlg	%r14, %r4, 0(%r14)
    nilf	%r14, 63
    oill	%r14, 128
    stc	%r14, 3(%r12)
    la	%r1, 4(%r1)
    lay	%r13, -24(%r13)
    la	%r12, 4(%r12)
    cgijlh	%r13, -24, .LBB1_77
    j	.LBB1_67
.LBB1_78:                               # %bb.finish
    agr	%r2, %r13
    cli	2(%r2), 0
    jlh	.LBB1_2
    j	.LBB1_3
.Lfunc_end1:
    .size	asmx_decode_string, .Lfunc_end1-asmx_decode_string
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_66-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_66-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_66-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_26-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_58-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_57-.LJTI1_0
    .long	.LBB1_2-.LJTI1_0
    .long	.LBB1_59-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
                                        # -- End function
    .text
    .globl	asmx_is_data_name               # -- Begin function asmx_is_data_name
    .p2align	1
    .type	asmx_is_data_name,@function
asmx_is_data_name:                      # @asmx_is_data_name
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
    lgr	%r12, %r2
    llc	%r13, 0(%r2)
    llgfr	%r2, %r13
    brasl	%r14, asmx_character_classes@PLT
    risbg	%r0, %r2, 62, 190, 0
    chi	%r13, 46
    ipm	%r1
    afi	%r1, -268435456
    rosbg	%r0, %r1, 63, 63, 33
    lghi	%r13, 0
    cgije	%r0, 0, .LBB2_5
# %bb.1:                                # %bb.scan.preheader
    la	%r12, 1(%r12)
.LBB2_2:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r11, 0(%r12)
    cije	%r11, 0, .LBB2_4
# %bb.3:                                # %next.305
                                        #   in Loop: Header=BB2_2 Depth=1
    llgfr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    risbg	%r0, %r2, 62, 191, 0
    chi	%r11, 46
    ipm	%r1
    afi	%r1, -268435456
    rosbg	%r0, %r1, 63, 63, 33
    la	%r12, 1(%r12)
    cgijlh	%r0, 0, .LBB2_2
    j	.LBB2_5
.LBB2_4:
    lghi	%r13, 1
.LBB2_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_is_data_name, .Lfunc_end2-asmx_is_data_name
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
