    .file	"<stdin>"
    .text
    .globl	asmx_append_integer             # -- Begin function asmx_append_integer
    .p2align	1
    .type	asmx_append_integer,@function
asmx_append_integer:                    # @asmx_append_integer
# %bb.0:                                # %entry
    lgr	%r1, %r2
    j	.LBB0_2
.LBB0_1:                                # %bb.digit.1
                                        #   in Loop: Header=BB0_2 Depth=1
    risbg	%r5, %r5, 63, 191, 35
    agr	%r3, %r5
    agr	%r0, %r4
    ahi	%r0, 48
    stc	%r0, 1(%r2)
    la	%r2, 2(%r2)
    cgije	%r3, 0, .LBB0_8
.LBB0_2:                                # %bb.digit
                                        # =>This Inner Loop Header: Depth=1
    srlg	%r0, %r3, 1
    srlg	%r4, %r3, 2
    agr	%r4, %r0
    srlg	%r0, %r4, 4
    agr	%r0, %r4
    srlg	%r4, %r0, 8
    agr	%r4, %r0
    srlg	%r0, %r4, 16
    agr	%r0, %r4
    srlg	%r4, %r0, 32
    agr	%r4, %r0
    srlg	%r0, %r4, 3
    lgr	%r4, %r0
    mghi	%r4, -10
    agr	%r4, %r3
    clgfi	%r4, 9
    ipm	%r5
    lghi	%r3, 246
    jh	.LBB0_4
# %bb.3:                                # %bb.digit
                                        #   in Loop: Header=BB0_2 Depth=1
    lghi	%r3, 0
.LBB0_4:                                # %bb.digit
                                        #   in Loop: Header=BB0_2 Depth=1
    risbg	%r5, %r5, 63, 191, 35
    agr	%r0, %r5
    agr	%r3, %r4
    ahi	%r3, 48
    stc	%r3, 0(%r2)
    cgije	%r0, 0, .LBB0_7
# %bb.5:                                # %bb.digit.1
                                        #   in Loop: Header=BB0_2 Depth=1
    srlg	%r3, %r0, 1
    srlg	%r4, %r0, 2
    agr	%r4, %r3
    srlg	%r3, %r4, 4
    agr	%r3, %r4
    srlg	%r4, %r3, 8
    agr	%r4, %r3
    srlg	%r3, %r4, 16
    agr	%r3, %r4
    srlg	%r4, %r3, 32
    agr	%r4, %r3
    srlg	%r3, %r4, 3
    lgr	%r4, %r3
    mghi	%r4, -10
    agr	%r4, %r0
    clgfi	%r4, 9
    ipm	%r5
    lghi	%r0, 246
    jh	.LBB0_1
# %bb.6:                                # %bb.digit.1
                                        #   in Loop: Header=BB0_2 Depth=1
    lghi	%r0, 0
    j	.LBB0_1
.LBB0_7:                                # %bb.reverse.preheadersplit
    la	%r0, 1(%r2)
    lgr	%r3, %r2
    lgr	%r2, %r0
    j	.LBB0_9
.LBB0_8:                                # %bb.digit.1.bb.reverse.preheader_crit_edge
    lgr	%r3, %r2
    aghi	%r3, -1
.LBB0_9:                                # %bb.reverse.preheader
    clgrbhe	%r1, %r3, 0(%r14)
.LBB0_10:                               # %next.63
                                        # =>This Inner Loop Header: Depth=1
    lb	%r0, 0(%r3)
    lb	%r5, 0(%r1)
    stc	%r0, 0(%r1)
    lay	%r4, -1(%r3)
    la	%r1, 1(%r1)
    stc	%r5, 0(%r3)
    clgrjhe	%r1, %r4, .LBB0_14
# %bb.11:                               # %next.63.1
                                        #   in Loop: Header=BB0_10 Depth=1
    lb	%r0, 0(%r4)
    lb	%r5, 0(%r1)
    stc	%r0, 0(%r1)
    la	%r3, 1(%r1)
    lay	%r1, -1(%r4)
    stc	%r5, 0(%r4)
    clgrjhe	%r3, %r1, .LBB0_14
# %bb.12:                               # %next.63.2
                                        #   in Loop: Header=BB0_10 Depth=1
    lb	%r0, 0(%r1)
    lb	%r5, 0(%r3)
    stc	%r0, 0(%r3)
    la	%r3, 1(%r3)
    lay	%r4, -1(%r1)
    stc	%r5, 0(%r1)
    clgrjhe	%r3, %r4, .LBB0_14
# %bb.13:                               # %next.63.3
                                        #   in Loop: Header=BB0_10 Depth=1
    lb	%r0, 0(%r4)
    lb	%r5, 0(%r3)
    stc	%r0, 0(%r3)
    la	%r1, 1(%r3)
    lay	%r3, -1(%r4)
    stc	%r5, 0(%r4)
    clgrjl	%r1, %r3, .LBB0_10
.LBB0_14:                               # %bb.done
    br	%r14
.Lfunc_end0:
    .size	asmx_append_integer, .Lfunc_end0-asmx_append_integer
                                        # -- End function
    .globl	asmx_render                     # -- Begin function asmx_render
    .p2align	1
    .type	asmx_render,@function
asmx_render:                            # @asmx_render
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    llc	%r0, 0(%r3)
    cijlh	%r0, 0, .LBB1_5
# %bb.1:
    lgr	%r1, %r2
.LBB1_2:                                # %bb.finish
    mvi	0(%r1), 0
    lgr	%r2, %r1
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.LBB1_3:                                # %bb.emit_byte
                                        #   in Loop: Header=BB1_5 Depth=1
    stc	%r0, 0(%r2)
    la	%r1, 1(%r2)
.LBB1_4:                                # %bb.next.backedge
                                        #   in Loop: Header=BB1_5 Depth=1
    llc	%r0, 0(%r14)
    lgr	%r2, %r1
    lgr	%r3, %r14
    cije	%r0, 0, .LBB1_2
.LBB1_5:                                # %next.88
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_20 Depth 2
                                        #     Child Loop BB1_30 Depth 2
                                        #     Child Loop BB1_11 Depth 2
    llcr	%r1, %r0
    la	%r14, 1(%r3)
    cijlh	%r1, 35, .LBB1_3
# %bb.6:                                # %next.94
                                        #   in Loop: Header=BB1_5 Depth=1
    llc	%r13, 0(%r14)
    lgr	%r1, %r5
    cije	%r13, 115, .LBB1_9
# %bb.7:                                # %next.100
                                        #   in Loop: Header=BB1_5 Depth=1
    llgfr	%r1, %r13
    lgr	%r13, %r1
    aghi	%r13, -97
    clgijhe	%r13, 4, .LBB1_17
# %bb.8:                                # %bb.text_argument
                                        #   in Loop: Header=BB1_5 Depth=1
    sllg	%r1, %r13, 3
    lrvg	%r1, 0(%r4,%r1)
.LBB1_9:                                # %bb.text_consumed
                                        #   in Loop: Header=BB1_5 Depth=1
    llc	%r0, 0(%r1)
    la	%r14, 2(%r3)
    cije	%r0, 0, .LBB1_16
# %bb.10:                               # %next.136.preheader
                                        #   in Loop: Header=BB1_5 Depth=1
    lghi	%r3, 0
.LBB1_11:                               # %next.136
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    stc	%r0, 0(%r3,%r2)
    llc	%r0, 1(%r3,%r1)
    cije	%r0, 0, .LBB1_25
# %bb.12:                               # %next.136.1
                                        #   in Loop: Header=BB1_11 Depth=2
    stc	%r0, 1(%r3,%r2)
    llc	%r0, 2(%r3,%r1)
    cije	%r0, 0, .LBB1_26
# %bb.13:                               # %next.136.2
                                        #   in Loop: Header=BB1_11 Depth=2
    stc	%r0, 2(%r3,%r2)
    llc	%r0, 3(%r3,%r1)
    cije	%r0, 0, .LBB1_27
# %bb.14:                               # %next.136.3
                                        #   in Loop: Header=BB1_11 Depth=2
    stc	%r0, 3(%r3,%r2)
    llc	%r0, 4(%r3,%r1)
    la	%r3, 4(%r3)
    cijlh	%r0, 0, .LBB1_11
# %bb.15:                               # %next.136.3.bb.next.backedge.loopexit_crit_edge
                                        #   in Loop: Header=BB1_5 Depth=1
    agr	%r2, %r3
.LBB1_16:                               # %bb.next.backedge
                                        #   in Loop: Header=BB1_5 Depth=1
    lgr	%r1, %r2
    j	.LBB1_4
.LBB1_17:                               # %next.106
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r1, -48
    clgijh	%r1, 3, .LBB1_3
# %bb.18:                               # %next.112
                                        #   in Loop: Header=BB1_5 Depth=1
    sllg	%r1, %r1, 3
    lrvg	%r0, 0(%r4,%r1)
    lgr	%r1, %r2
    j	.LBB1_20
.LBB1_19:                               # %bb.digit.i.1
                                        #   in Loop: Header=BB1_20 Depth=2
    risbg	%r12, %r12, 63, 191, 35
    agr	%r0, %r12
    agr	%r14, %r13
    ahi	%r14, 48
    stc	%r14, 1(%r1)
    la	%r1, 2(%r1)
    cgije	%r0, 0, .LBB1_29
.LBB1_20:                               # %bb.digit.i
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srlg	%r14, %r0, 1
    srlg	%r13, %r0, 2
    agr	%r13, %r14
    srlg	%r14, %r13, 4
    agr	%r14, %r13
    srlg	%r13, %r14, 8
    agr	%r13, %r14
    srlg	%r14, %r13, 16
    agr	%r14, %r13
    srlg	%r13, %r14, 32
    agr	%r13, %r14
    srlg	%r14, %r13, 3
    lgr	%r13, %r14
    mghi	%r13, -10
    agr	%r13, %r0
    clgfi	%r13, 9
    ipm	%r12
    lghi	%r0, 246
    jh	.LBB1_22
# %bb.21:                               # %bb.digit.i
                                        #   in Loop: Header=BB1_20 Depth=2
    lghi	%r0, 0
.LBB1_22:                               # %bb.digit.i
                                        #   in Loop: Header=BB1_20 Depth=2
    risbg	%r12, %r12, 63, 191, 35
    agr	%r14, %r12
    agr	%r0, %r13
    ahi	%r0, 48
    stc	%r0, 0(%r1)
    cgije	%r14, 0, .LBB1_28
# %bb.23:                               # %bb.digit.i.1
                                        #   in Loop: Header=BB1_20 Depth=2
    srlg	%r0, %r14, 1
    srlg	%r13, %r14, 2
    agr	%r13, %r0
    srlg	%r0, %r13, 4
    agr	%r0, %r13
    srlg	%r13, %r0, 8
    agr	%r13, %r0
    srlg	%r0, %r13, 16
    agr	%r0, %r13
    srlg	%r13, %r0, 32
    agr	%r13, %r0
    srlg	%r0, %r13, 3
    lgr	%r13, %r0
    mghi	%r13, -10
    agr	%r13, %r14
    clgfi	%r13, 9
    ipm	%r12
    lghi	%r14, 246
    jh	.LBB1_19
# %bb.24:                               # %bb.digit.i.1
                                        #   in Loop: Header=BB1_20 Depth=2
    lghi	%r14, 0
    j	.LBB1_19
.LBB1_25:                               # %bb.next.backedge.loopexitsplitsplitsplit
                                        #   in Loop: Header=BB1_5 Depth=1
    la	%r1, 1(%r3,%r2)
    j	.LBB1_4
.LBB1_26:                               # %next.136.1.bb.next.backedge.loopexitsplitsplit_crit_edge
                                        #   in Loop: Header=BB1_5 Depth=1
    la	%r1, 2(%r3,%r2)
    j	.LBB1_4
.LBB1_27:                               # %next.136.2.bb.next.backedge.loopexitsplit_crit_edge
                                        #   in Loop: Header=BB1_5 Depth=1
    la	%r1, 3(%r3,%r2)
    j	.LBB1_4
.LBB1_28:                               # %bb.reverse.preheader.isplit
                                        #   in Loop: Header=BB1_5 Depth=1
    la	%r0, 1(%r1)
    lgr	%r14, %r1
    lgr	%r1, %r0
    clgrjl	%r2, %r14, .LBB1_30
    j	.LBB1_34
.LBB1_29:                               # %bb.digit.i.1.bb.reverse.preheader.i_crit_edge
                                        #   in Loop: Header=BB1_5 Depth=1
    lgr	%r14, %r1
    aghi	%r14, -1
    clgrjhe	%r2, %r14, .LBB1_34
.LBB1_30:                               # %next.63.i
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lb	%r0, 0(%r14)
    lb	%r12, 0(%r2)
    stc	%r0, 0(%r2)
    lay	%r13, -1(%r14)
    la	%r2, 1(%r2)
    stc	%r12, 0(%r14)
    clgrjhe	%r2, %r13, .LBB1_34
# %bb.31:                               # %next.63.i.1
                                        #   in Loop: Header=BB1_30 Depth=2
    lb	%r0, 0(%r13)
    lb	%r12, 0(%r2)
    stc	%r0, 0(%r2)
    la	%r14, 1(%r2)
    lay	%r2, -1(%r13)
    stc	%r12, 0(%r13)
    clgrjhe	%r14, %r2, .LBB1_34
# %bb.32:                               # %next.63.i.2
                                        #   in Loop: Header=BB1_30 Depth=2
    lb	%r0, 0(%r2)
    lb	%r12, 0(%r14)
    stc	%r0, 0(%r14)
    la	%r14, 1(%r14)
    lay	%r13, -1(%r2)
    stc	%r12, 0(%r2)
    clgrjhe	%r14, %r13, .LBB1_34
# %bb.33:                               # %next.63.i.3
                                        #   in Loop: Header=BB1_30 Depth=2
    lb	%r0, 0(%r13)
    lb	%r12, 0(%r14)
    stc	%r0, 0(%r14)
    la	%r2, 1(%r14)
    lay	%r14, -1(%r13)
    stc	%r12, 0(%r13)
    clgrjl	%r2, %r14, .LBB1_30
.LBB1_34:                               # %asmx_append_integer.exit
                                        #   in Loop: Header=BB1_5 Depth=1
    la	%r14, 2(%r3)
    j	.LBB1_4
.Lfunc_end1:
    .size	asmx_render, .Lfunc_end1-asmx_render
                                        # -- End function
    .globl	asmx_render_cast                # -- Begin function asmx_render_cast
    .p2align	1
    .type	asmx_render_cast,@function
asmx_render_cast:                       # @asmx_render_cast
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    cghsi	160(%r15), 0
    lgr	%r1, %r3
    je	.LBB2_4
# %bb.1:                                # %bb.from_word
    aghi	%r4, -1
    clgijh	%r4, 4, .LBB2_7
# %bb.2:                                # %bb.from_word
    sllg	%r3, %r4, 2
    larl	%r4, .LJTI2_0
    agf	%r4, 0(%r3,%r4)
    lgrl	%r3, cast_out_u64@GOT
    br	%r4
.LBB2_3:                                # %bb.out_u32
    lgrl	%r3, cast_out_u32@GOT
    j	.LBB2_14
.LBB2_4:                                # %next.160
    aghi	%r4, -1
    clgijh	%r4, 4, .LBB2_7
# %bb.5:                                # %next.160
    sllg	%r3, %r4, 2
    larl	%r4, .LJTI2_1
    agf	%r4, 0(%r3,%r4)
    lgrl	%r3, cast_in_u64@GOT
    br	%r4
.LBB2_6:                                # %bb.in_u32
    lgrl	%r3, cast_in_u32@GOT
    j	.LBB2_14
.LBB2_7:                                # %common.ret
    lghi	%r2, 0
    lmg	%r6, %r15, 48(%r15)
    br	%r14
.LBB2_8:                                # %bb.out_f64
    lgrl	%r3, cast_out_f64@GOT
    j	.LBB2_14
.LBB2_9:                                # %bb.out_ptr
    lgrl	%r3, cast_out_ptr@GOT
    j	.LBB2_14
.LBB2_10:                               # %bb.out_f32
    lgrl	%r3, cast_out_f32@GOT
    j	.LBB2_14
.LBB2_11:                               # %bb.in_f64
    lgrl	%r3, cast_in_f64@GOT
    j	.LBB2_14
.LBB2_12:                               # %bb.in_ptr
    lgrl	%r3, cast_in_ptr@GOT
    j	.LBB2_14
.LBB2_13:                               # %bb.in_f32
    lgrl	%r3, cast_in_f32@GOT
.LBB2_14:                               # %bb.emit
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r4, %r6
    srl	%r4, 16
    srlg	%r14, %r6, 32
    srlg	%r13, %r6, 40
    srlg	%r12, %r6, 48
    srlg	%r11, %r6, 56
    stc	%r6, 0(%r1)
    srl	%r6, 24
    stc	%r11, 7(%r1)
    stc	%r12, 6(%r1)
    stc	%r13, 5(%r1)
    stc	%r14, 4(%r1)
    stc	%r6, 3(%r1)
    stc	%r4, 2(%r1)
    stc	%r0, 1(%r1)
    lgr	%r4, %r1
    lmg	%r6, %r15, 48(%r15)
    jg	asmx_render@PLT
.Lfunc_end2:
    .size	asmx_render_cast, .Lfunc_end2-asmx_render_cast
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_14-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_9-.LJTI2_0
    .long	.LBB2_10-.LJTI2_0
    .long	.LBB2_8-.LJTI2_0
.LJTI2_1:
    .long	.LBB2_14-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_12-.LJTI2_1
    .long	.LBB2_13-.LJTI2_1
    .long	.LBB2_11-.LJTI2_1
                                        # -- End function
    .text
    .globl	asmx_render_load                # -- Begin function asmx_render_load
    .p2align	1
    .type	asmx_render_load,@function
asmx_render_load:                       # @asmx_render_load
# %bb.0:                                # %bb.advance.peel
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -216
    stg	%r5, 160(%r15)                  # 8-byte Spill
    lgr	%r11, %r4
    lgr	%r13, %r3
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r3, %r6, 32
    srlg	%r4, %r6, 40
    srlg	%r5, %r6, 48
    srlg	%r14, %r6, 56
    stc	%r6, 0(%r13)
    srl	%r6, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r6, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    srlg	%r9, %r11, 8
    srlg	%r8, %r11, 16
    srlg	%r12, %r11, 24
    srlg	%r0, %r11, 32
    stg	%r0, 192(%r15)                  # 8-byte Spill
    srlg	%r1, %r11, 40
    stg	%r1, 200(%r15)                  # 8-byte Spill
    srlg	%r10, %r11, 48
    srlg	%r6, %r11, 56
    stc	%r11, 16(%r13)
    stc	%r6, 23(%r13)
    stc	%r10, 22(%r13)
    stc	%r1, 21(%r13)
    stc	%r0, 20(%r13)
    stc	%r12, 19(%r13)
    lgrl	%r3, load_vector@GOT
    stc	%r8, 18(%r13)
    stc	%r9, 17(%r13)
    lghi	%r5, 0
    lghi	%r7, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    mvghi	8(%r13), 0
    stg	%r6, 176(%r15)                  # 8-byte Spill
    stc	%r6, 23(%r13)
    lg	%r1, 200(%r15)                  # 8-byte Reload
    stg	%r10, 184(%r15)                 # 8-byte Spill
    stc	%r10, 22(%r13)
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r1, 21(%r13)
    stc	%r0, 20(%r13)
    stc	%r12, 19(%r13)
    lgrl	%r3, load_piece@GOT
    stc	%r8, 18(%r13)
    stc	%r9, 17(%r13)
    lghi	%r5, 0
    stc	%r11, 16(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, load_low@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    clgijl	%r11, 2, .LBB3_3
# %bb.1:                                # %bb.advance.preheader
    lgr	%r0, %r11
    aghi	%r0, -1
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lghi	%r6, 8
.LBB3_2:                                # %bb.advance
                                        # =>This Inner Loop Header: Depth=1
    la	%r10, 1(%r7)
    la	%r0, 1(%r7)
    srl	%r0, 8
    la	%r1, 1(%r7)
    srl	%r1, 16
    srlg	%r3, %r10, 56
    stc	%r3, 15(%r13)
    srlg	%r3, %r10, 48
    stc	%r3, 14(%r13)
    srlg	%r3, %r10, 40
    stc	%r3, 13(%r13)
    srlg	%r3, %r10, 32
    stc	%r10, 8(%r13)
    stc	%r3, 12(%r13)
    la	%r3, 1(%r7)
    srl	%r3, 24
    stc	%r3, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    stc	%r11, 16(%r13)
    stc	%r9, 17(%r13)
    stc	%r8, 18(%r13)
    stc	%r12, 19(%r13)
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r0, 20(%r13)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stc	%r0, 21(%r13)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stc	%r0, 22(%r13)
    lghi	%r5, 0
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stc	%r0, 23(%r13)
    lgrl	%r3, load_piece@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    stg	%r2, 208(%r15)                  # 8-byte Spill
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    lr	%r3, %r6
    srl	%r3, 24
    srlg	%r4, %r6, 32
    srlg	%r5, %r6, 40
    srlg	%r14, %r6, 48
    lgr	%r2, %r12
    lgr	%r12, %r11
    lgr	%r11, %r8
    lgr	%r8, %r9
    srlg	%r9, %r6, 56
    stc	%r9, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    stc	%r6, 16(%r13)
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    lr	%r3, %r7
    srl	%r3, 24
    srlg	%r4, %r7, 32
    srlg	%r5, %r7, 40
    srlg	%r14, %r7, 48
    srlg	%r9, %r7, 56
    stc	%r9, 31(%r13)
    lgr	%r9, %r8
    lgr	%r8, %r11
    lgr	%r11, %r12
    lgr	%r12, %r2
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r3, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    lghi	%r5, 0
    stc	%r7, 24(%r13)
    lg	%r2, 208(%r15)                  # 8-byte Reload
    lgrl	%r3, load_combine@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cg	%r10, 168(%r15)                 # 8-byte Folded Reload
    la	%r6, 8(%r6)
    lgr	%r7, %r10
    jlh	.LBB3_2
.LBB3_3:                                # %next.259
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    je	.LBB3_5
# %bb.4:                                # %bb.sign_extend
    sllg	%r0, %r11, 3
    lghi	%r1, 64
    sgr	%r1, %r0
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r3, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r12, %r1, 56
    stc	%r1, 16(%r13)
    srl	%r1, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r3, 20(%r13)
    lgrl	%r3, load_signed@GOT
    stc	%r1, 19(%r13)
    stc	%r4, 18(%r13)
    stc	%r0, 17(%r13)
    j	.LBB3_6
.LBB3_5:
    lgrl	%r3, load_result@GOT
.LBB3_6:                                # %common.ret
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r6, %r15, 264(%r15)
    jg	asmx_render@PLT
.Lfunc_end3:
    .size	asmx_render_load, .Lfunc_end3-asmx_render_load
                                        # -- End function
    .globl	asmx_render_store               # -- Begin function asmx_render_store
    .p2align	1
    .type	asmx_render_store,@function
asmx_render_store:                      # @asmx_render_store
# %bb.0:                                # %bb.advance.peel
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -216
    lgr	%r11, %r4
    lgr	%r13, %r3
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r1, %r5
    srl	%r1, 16
    srlg	%r3, %r5, 32
    srlg	%r4, %r5, 40
    srlg	%r14, %r5, 48
    srlg	%r12, %r5, 56
    stc	%r5, 0(%r13)
    srl	%r5, 24
    stc	%r12, 7(%r13)
    stc	%r14, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r5, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    srlg	%r9, %r11, 8
    srlg	%r7, %r11, 16
    srlg	%r12, %r11, 24
    srlg	%r0, %r11, 32
    stg	%r0, 200(%r15)                  # 8-byte Spill
    srlg	%r0, %r11, 40
    stg	%r0, 208(%r15)                  # 8-byte Spill
    lgrl	%r3, store_piece@GOT
    srlg	%r10, %r11, 48
    srlg	%r8, %r11, 56
    mvghi	8(%r13), 0
    mvghi	16(%r13), 0
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    stg	%r8, 176(%r15)                  # 8-byte Spill
    stc	%r8, 23(%r13)
    stg	%r10, 184(%r15)                 # 8-byte Spill
    stc	%r10, 22(%r13)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    lg	%r1, 208(%r15)                  # 8-byte Reload
    stc	%r1, 21(%r13)
    stc	%r0, 20(%r13)
    stc	%r12, 19(%r13)
    stc	%r7, 18(%r13)
    lgrl	%r3, store_low@GOT
    stc	%r9, 17(%r13)
    stc	%r11, 16(%r13)
    lghi	%r5, 0
    lghi	%r8, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    stg	%r11, 192(%r15)                 # 8-byte Spill
    clgijl	%r11, 2, .LBB4_3
# %bb.1:                                # %bb.advance.preheader
    lg	%r0, 192(%r15)                  # 8-byte Reload
    aghi	%r0, -1
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lghi	%r11, 8
    stg	%r12, 168(%r15)                 # 8-byte Spill
.LBB4_2:                                # %bb.advance
                                        # =>This Inner Loop Header: Depth=1
    la	%r10, 1(%r8)
    la	%r0, 1(%r8)
    srl	%r0, 8
    la	%r1, 1(%r8)
    srl	%r1, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 8(%r13)
    lgr	%r12, %r7
    lgr	%r7, %r9
    lgr	%r9, %r6
    la	%r6, 1(%r8)
    srl	%r6, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r6, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r3, %r11, 32
    srlg	%r4, %r11, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    stc	%r11, 16(%r13)
    lr	%r6, %r11
    srl	%r6, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r6, 19(%r13)
    lgr	%r6, %r9
    lgr	%r9, %r7
    lgr	%r7, %r12
    lg	%r12, 168(%r15)                 # 8-byte Reload
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lgrl	%r3, store_piece@GOT
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stc	%r0, 22(%r13)
    lg	%r0, 208(%r15)                  # 8-byte Reload
    stc	%r0, 21(%r13)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stc	%r0, 20(%r13)
    stc	%r12, 19(%r13)
    stc	%r7, 18(%r13)
    stc	%r9, 17(%r13)
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r0, 16(%r13)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stc	%r0, 23(%r13)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r3, %r8, 56
    stc	%r3, 31(%r13)
    srlg	%r3, %r8, 48
    stc	%r3, 30(%r13)
    srlg	%r3, %r8, 40
    stc	%r3, 29(%r13)
    srlg	%r3, %r8, 32
    stc	%r3, 28(%r13)
    lr	%r3, %r8
    srl	%r3, 24
    stc	%r3, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    lghi	%r5, 0
    stc	%r8, 24(%r13)
    lgrl	%r3, store_insert@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cg	%r10, 160(%r15)                 # 8-byte Folded Reload
    la	%r11, 8(%r11)
    lgr	%r8, %r10
    jlh	.LBB4_2
.LBB4_3:                                # %next.351
    lgrl	%r3, store_vector@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r6, %r15, 264(%r15)
    jg	asmx_render@PLT
.Lfunc_end4:
    .size	asmx_render_store, .Lfunc_end4-asmx_render_store
                                        # -- End function
    .type	load_vector,@object             # @load_vector
    .section	.rodata,"a",@progbits
    .globl	load_vector
load_vector:
    .asciz	"  %bytes.#0 = load <#2 x i8>, ptr %ptr.#0, align 1\n"
    .size	load_vector, 52

    .type	load_piece,@object              # @load_piece
    .globl	load_piece
load_piece:
    .asciz	"  %piece.#0.#1 = extractelement <#2 x i8> %bytes.#0, i32 #1\n"
    .size	load_piece, 61

    .type	load_low,@object                # @load_low
    .globl	load_low
load_low:
    .asciz	"  %acc.#0.0 = zext i8 %piece.#0.0 to i64\n"
    .size	load_low, 42

    .type	load_combine,@object            # @load_combine
    .globl	load_combine
load_combine:
    .asciz	"  %part.#0.#1 = zext i8 %piece.#0.#1 to i64\n  %shift.#0.#1 = shl i64 %part.#0.#1, #2\n  %acc.#0.#1 = or i64 %acc.#0.#3, %shift.#0.#1\n"
    .size	load_combine, 133

    .type	load_result,@object             # @load_result
    .globl	load_result
load_result:
    .asciz	"  %r.#0 = add i64 %acc.#0.#1, 0\n"
    .size	load_result, 33

    .type	load_signed,@object             # @load_signed
    .globl	load_signed
load_signed:
    .asciz	"  %sign.#0 = shl i64 %acc.#0.#1, #2\n  %r.#0 = ashr i64 %sign.#0, #2\n"
    .size	load_signed, 69

    .type	store_piece,@object             # @store_piece
    .globl	store_piece
store_piece:
    .asciz	"  %shift.#0.#1 = lshr i64 #s, #2\n  %piece.#0.#1 = trunc i64 %shift.#0.#1 to i8\n"
    .size	store_piece, 80

    .type	store_low,@object               # @store_low
    .globl	store_low
store_low:
    .asciz	"  %vec.#0.0 = insertelement <#2 x i8> poison, i8 %piece.#0.0, i32 0\n"
    .size	store_low, 69

    .type	store_insert,@object            # @store_insert
    .globl	store_insert
store_insert:
    .asciz	"  %vec.#0.#1 = insertelement <#2 x i8> %vec.#0.#3, i8 %piece.#0.#1, i32 #1\n"
    .size	store_insert, 76

    .type	store_vector,@object            # @store_vector
    .globl	store_vector
store_vector:
    .asciz	"  store <#2 x i8> %vec.#0.#1, ptr %ptr.#0, align 1\n"
    .size	store_vector, 52

    .type	cast_in_u64,@object             # @cast_in_u64
    .globl	cast_in_u64
cast_in_u64:
    .asciz	"  %r.#0 = add i64 #s, 0\n"
    .size	cast_in_u64, 25

    .type	cast_in_u32,@object             # @cast_in_u32
    .globl	cast_in_u32
cast_in_u32:
    .asciz	"  %r.#0 = zext i32 #s to i64\n"
    .size	cast_in_u32, 30

    .type	cast_in_ptr,@object             # @cast_in_ptr
    .globl	cast_in_ptr
cast_in_ptr:
    .asciz	"  %r.#0 = ptrtoint ptr #s to i64\n"
    .size	cast_in_ptr, 34

    .type	cast_in_f32,@object             # @cast_in_f32
    .globl	cast_in_f32
cast_in_f32:
    .asciz	"  %bits.#0 = bitcast float #s to i32\n  %r.#0 = zext i32 %bits.#0 to i64\n"
    .size	cast_in_f32, 73

    .type	cast_in_f64,@object             # @cast_in_f64
    .globl	cast_in_f64
cast_in_f64:
    .asciz	"  %r.#0 = bitcast double #s to i64\n"
    .size	cast_in_f64, 36

    .type	cast_out_u64,@object            # @cast_out_u64
    .globl	cast_out_u64
cast_out_u64:
    .asciz	"  %out.#0 = add i64 #s, 0\n"
    .size	cast_out_u64, 27

    .type	cast_out_u32,@object            # @cast_out_u32
    .globl	cast_out_u32
cast_out_u32:
    .asciz	"  %out.#0 = trunc i64 #s to i32\n"
    .size	cast_out_u32, 33

    .type	cast_out_ptr,@object            # @cast_out_ptr
    .globl	cast_out_ptr
cast_out_ptr:
    .asciz	"  %out.#0 = inttoptr i64 #s to ptr\n"
    .size	cast_out_ptr, 36

    .type	cast_out_f32,@object            # @cast_out_f32
    .globl	cast_out_f32
cast_out_f32:
    .asciz	"  %outbits.#0 = trunc i64 #s to i32\n  %out.#0 = bitcast i32 %outbits.#0 to float\n"
    .size	cast_out_f32, 82

    .type	cast_out_f64,@object            # @cast_out_f64
    .globl	cast_out_f64
cast_out_f64:
    .asciz	"  %out.#0 = bitcast i64 #s to double\n"
    .size	cast_out_f64, 38

    .section	".note.GNU-stack","",@progbits
