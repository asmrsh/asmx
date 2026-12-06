    .file	"<stdin>"
    .text
    .globl	asmx_graph_facts                # -- Begin function asmx_graph_facts
    .p2align	1
    .type	asmx_graph_facts,@function
asmx_graph_facts:                       # @asmx_graph_facts
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    cgije	%r3, 0, .LBB0_3
# %bb.1:                                # %next.3.preheader
    lghi	%r0, 1
.LBB0_2:                                # %next.3
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r4, 9(%r3)
    llc	%r1, 8(%r3)
    llgc	%r5, 10(%r3)
    sllg	%r4, %r4, 8
    llgc	%r14, 11(%r3)
    rosbg	%r4, %r1, 56, 60, 0
    sllg	%r5, %r5, 16
    llgc	%r13, 12(%r3)
    rosbg	%r5, %r14, 0, 39, 24
    ogr	%r5, %r4
    llgc	%r4, 13(%r3)
    sllg	%r14, %r13, 32
    llgc	%r13, 14(%r3)
    lgb	%r12, 15(%r3)
    rosbg	%r14, %r4, 0, 23, 40
    lr	%r14, %r5
    sllg	%r4, %r13, 48
    rosbg	%r4, %r12, 0, 7, 56
    ogr	%r4, %r14
    risbg	%r4, %r4, 3, 188, 61
    llgc	%r5, 4(%r2,%r4)
    lrv	%r14, 0(%r2,%r4)
    sllg	%r5, %r5, 32
    llgc	%r13, 5(%r2,%r4)
    lgb	%r12, 7(%r2,%r4)
    llgc	%r11, 6(%r2,%r4)
    sllg	%r1, %r0, 0(%r1)
    lr	%r5, %r14
    rosbg	%r5, %r13, 0, 23, 40
    sllg	%r14, %r12, 56
    rosbg	%r14, %r11, 0, 15, 48
    ogr	%r14, %r1
    ogr	%r5, %r14
    lr	%r1, %r5
    srl	%r1, 8
    lr	%r13, %r5
    srl	%r13, 16
    srlg	%r12, %r5, 32
    srlg	%r11, %r5, 40
    srlg	%r10, %r14, 48
    srlg	%r14, %r14, 56
    stc	%r14, 7(%r2,%r4)
    stc	%r10, 6(%r2,%r4)
    stc	%r5, 0(%r2,%r4)
    srl	%r5, 24
    stc	%r11, 5(%r2,%r4)
    stc	%r12, 4(%r2,%r4)
    stc	%r13, 2(%r2,%r4)
    stc	%r1, 1(%r2,%r4)
    stc	%r5, 3(%r2,%r4)
    lrvg	%r3, 0(%r3)
    cgijlh	%r3, 0, .LBB0_2
.LBB0_3:                                # %bb.done
    lghi	%r2, 0
    lmg	%r10, %r15, 80(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_graph_facts, .Lfunc_end0-asmx_graph_facts
                                        # -- End function
    .globl	asmx_graph_effects              # -- Begin function asmx_graph_effects
    .p2align	1
    .type	asmx_graph_effects,@function
asmx_graph_effects:                     # @asmx_graph_effects
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    cgije	%r4, 0, .LBB1_7
# %bb.1:                                # %next.31.preheader
    lghi	%r0, 1
    j	.LBB1_4
.LBB1_2:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    ogr	%r1, %r5
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r5, %r1
    srl	%r5, 16
    srlg	%r14, %r1, 32
    srlg	%r13, %r1, 40
    srlg	%r11, %r1, 48
    srlg	%r10, %r1, 56
    stc	%r1, 0(%r12)
    srl	%r1, 24
    stc	%r10, 7(%r12)
    stc	%r11, 6(%r12)
    stc	%r13, 5(%r12)
    stc	%r14, 4(%r12)
    stc	%r1, 3(%r12)
    stc	%r5, 2(%r12)
    stc	%r0, 1(%r12)
    lghi	%r0, 1
.LBB1_3:                                # %bb.advance
                                        #   in Loop: Header=BB1_4 Depth=1
    lrvg	%r4, 0(%r4)
    cgije	%r4, 0, .LBB1_7
.LBB1_4:                                # %next.31
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r1, 9(%r4)
    llc	%r5, 8(%r4)
    llgc	%r14, 10(%r4)
    sllg	%r1, %r1, 8
    llgc	%r13, 11(%r4)
    rosbg	%r1, %r5, 56, 60, 0
    sllg	%r14, %r14, 16
    llgc	%r12, 12(%r4)
    rosbg	%r14, %r13, 0, 39, 24
    ogr	%r14, %r1
    llgc	%r1, 13(%r4)
    sllg	%r13, %r12, 32
    llgc	%r12, 14(%r4)
    lgb	%r11, 15(%r4)
    rosbg	%r13, %r1, 0, 23, 40
    lr	%r13, %r14
    sllg	%r1, %r12, 48
    rosbg	%r1, %r11, 0, 7, 56
    ogr	%r1, %r13
    risbg	%r14, %r1, 3, 188, 61
    lrvg	%r13, 0(%r3,%r14)
    lrvg	%r1, 0(%r2,%r14)
    sllg	%r5, %r0, 0(%r5)
    lgr	%r12, %r13
    ogr	%r12, %r1
    ngr	%r12, %r5
    jl	.LBB1_3
# %bb.5:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    llc	%r12, 23(%r4)
    llc	%r11, 22(%r4)
    llc	%r10, 21(%r4)
    llc	%r9, 16(%r4)
    llc	%r8, 17(%r4)
    llc	%r7, 18(%r4)
    llc	%r6, 19(%r4)
    llc	%r0, 20(%r4)
    or	%r8, %r9
    or	%r8, %r7
    or	%r8, %r6
    or	%r8, %r0
    or	%r8, %r10
    or	%r8, %r11
    or	%r8, %r12
    la	%r12, 0(%r2,%r14)
    je	.LBB1_2
# %bb.6:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    la	%r12, 0(%r3,%r14)
    lgr	%r1, %r13
    j	.LBB1_2
.LBB1_7:                                # %bb.done
    lghi	%r2, 0
    lmg	%r6, %r15, 48(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_graph_effects, .Lfunc_end1-asmx_graph_effects
                                        # -- End function
    .globl	asmx_graph_validate             # -- Begin function asmx_graph_validate
    .p2align	1
    .type	asmx_graph_validate,@function
asmx_graph_validate:                    # @asmx_graph_validate
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -200
    stg	%r5, 184(%r15)                  # 8-byte Spill
    lgr	%r10, %r2
    sllg	%r8, %r4, 3
    stg	%r3, 160(%r15)                  # 8-byte Spill
    stg	%r4, 168(%r15)                  # 8-byte Spill
    sllg	%r13, %r4, 5
    cgije	%r3, 0, .LBB2_3
# %bb.1:                                # %next.87.lr.ph
    lgr	%r6, %r8
    ag	%r6, 184(%r15)                  # 8-byte Folded Reload
    lg	%r12, 160(%r15)                 # 8-byte Reload
.LBB2_2:                                # %next.87
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r2, 8(%r12)
    msgr	%r2, %r13
    lrvg	%r4, 24(%r12)
    agr	%r2, %r6
    la	%r9, 0(%r8,%r2)
    la	%r3, 0(%r8,%r9)
    brasl	%r14, asmx_graph_effects@PLT
    lrvg	%r3, 32(%r12)
    lgr	%r2, %r9
    brasl	%r14, asmx_graph_facts@PLT
    lrvg	%r12, 0(%r12)
    cgijlh	%r12, 0, .LBB2_2
.LBB2_3:                                # %bb.entry_prepare
    stg	%r13, 192(%r15)                 # 8-byte Spill
    llihh	%r0, 256
    stg	%r0, 40(%r10)
    lg	%r12, 160(%r15)                 # 8-byte Reload
    cgije	%r8, 0, .LBB2_11
# %bb.4:                                # %next.137.preheader
    lrvg	%r0, 8(%r10)
    msg	%r0, 192(%r15)                  # 8-byte Folded Reload
    lgr	%r1, %r8
    aghi	%r1, -8
    srlg	%r2, %r1, 3
    la	%r5, 1(%r2)
    risbg	%r2, %r5, 62, 191, 0
    clgfi	%r1, 24
    lghi	%r1, 0
    jl	.LBB2_8
# %bb.5:                                # %next.137.preheader.new
    risbg	%r3, %r5, 2, 189, 0
    lg	%r4, 184(%r15)                  # 8-byte Reload
    agr	%r4, %r0
    risbg	%r1, %r5, 0, 186, 3
.LBB2_6:                                # %next.137
                                        # =>This Inner Loop Header: Depth=1
    mvghi	0(%r4), -1
    mvghi	8(%r4), -1
    mvghi	16(%r4), -1
    mvghi	24(%r4), -1
    aghi	%r3, -4
    la	%r4, 32(%r4)
    jne	.LBB2_6
# %bb.7:                                # %bb.step.preheader.loopexit.unr-lcssa
    cgije	%r2, 0, .LBB2_11
.LBB2_8:                                # %next.137.epil.preheader
    ag	%r1, 184(%r15)                  # 8-byte Folded Reload
    agr	%r1, %r0
    sllg	%r0, %r2, 3
.LBB2_9:                                # %next.137.epil
                                        # =>This Inner Loop Header: Depth=1
    mvghi	0(%r1), -1
    aghi	%r0, -8
    la	%r1, 8(%r1)
    jlh	.LBB2_9
    j	.LBB2_11
.LBB2_10:                               # %bb.next_step
                                        #   in Loop: Header=BB2_11 Depth=1
    lg	%r12, 160(%r15)                 # 8-byte Reload
    cgije	%r0, 0, .LBB2_22
.LBB2_11:                               # %bb.step
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_14 Depth 2
                                        #       Child Loop BB2_18 Depth 3
                                        #         Child Loop BB2_20 Depth 4
    cgije	%r12, 0, .LBB2_28
# %bb.12:                               # %next.145.preheader
                                        #   in Loop: Header=BB2_11 Depth=1
    lghi	%r0, 0
    lgr	%r1, %r12
    j	.LBB2_14
.LBB2_13:                               # %bb.advance
                                        #   in Loop: Header=BB2_14 Depth=2
    lg	%r1, 176(%r15)                  # 8-byte Reload
    lrvg	%r1, 0(%r1)
    cgije	%r1, 0, .LBB2_10
.LBB2_14:                               # %next.145
                                        #   Parent Loop BB2_11 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB2_18 Depth 3
                                        #         Child Loop BB2_20 Depth 4
    llc	%r2, 47(%r1)
    llc	%r3, 46(%r1)
    llc	%r4, 45(%r1)
    llc	%r5, 40(%r1)
    llc	%r14, 41(%r1)
    llc	%r12, 42(%r1)
    llc	%r10, 43(%r1)
    llc	%r9, 44(%r1)
    or	%r14, %r5
    or	%r14, %r12
    or	%r14, %r10
    or	%r14, %r9
    or	%r14, %r4
    or	%r14, %r3
    or	%r14, %r2
    stg	%r1, 176(%r15)                  # 8-byte Spill
    je	.LBB2_13
# %bb.15:                               # %next.149
                                        #   in Loop: Header=BB2_14 Depth=2
    lrvg	%r2, 16(%r1)
    cgije	%r2, 0, .LBB2_13
# %bb.16:                               # %next.169.preheader
                                        #   in Loop: Header=BB2_14 Depth=2
    lrvg	%r4, 8(%r1)
    lgr	%r3, %r4
    msg	%r3, 192(%r15)                  # 8-byte Folded Reload
    lg	%r1, 184(%r15)                  # 8-byte Reload
    agr	%r3, %r1
    sllg	%r5, %r4, 5
    lgr	%r4, %r3
    agr	%r4, %r8
    la	%r5, 24(%r5)
    msg	%r5, 168(%r15)                  # 8-byte Folded Reload
    agr	%r5, %r1
    j	.LBB2_18
.LBB2_17:                               # %bb.advance_edge
                                        #   in Loop: Header=BB2_18 Depth=3
    lrvg	%r2, 0(%r2)
    cgije	%r2, 0, .LBB2_13
.LBB2_18:                               # %next.169
                                        #   Parent Loop BB2_11 Depth=1
                                        #     Parent Loop BB2_14 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB2_20 Depth 4
    lrvg	%r14, 8(%r2)
    lrvg	%r12, 40(%r14)
    cghi	%r12, 1
    ipm	%r12
    afi	%r12, 1879048192
    rosbg	%r0, %r12, 63, 63, 33
    llihh	%r12, 256
    stg	%r12, 40(%r14)
    cgije	%r8, 0, .LBB2_17
# %bb.19:                               # %next.193.preheader
                                        #   in Loop: Header=BB2_18 Depth=3
    lrvg	%r14, 8(%r14)
    msg	%r14, 192(%r15)                 # 8-byte Folded Reload
    ag	%r14, 184(%r15)                 # 8-byte Folded Reload
    lghi	%r10, 0
.LBB2_20:                               # %next.193
                                        #   Parent Loop BB2_11 Depth=1
                                        #     Parent Loop BB2_14 Depth=2
                                        #       Parent Loop BB2_18 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
    lrvg	%r12, 0(%r10,%r4)
    lrvg	%r6, 0(%r10,%r3)
    lrvg	%r9, 0(%r10,%r5)
    lrvg	%r11, 0(%r10,%r14)
    ngr	%r12, %r6
    xgr	%r12, %r6
    ogr	%r9, %r12
    ogr	%r9, %r11
    cgr	%r11, %r9
    ipm	%r12
    afi	%r12, 1879048192
    rosbg	%r0, %r12, 63, 63, 33
    lr	%r12, %r9
    srl	%r12, 8
    lr	%r11, %r9
    srl	%r11, 16
    srlg	%r6, %r9, 32
    srlg	%r7, %r9, 40
    srlg	%r13, %r9, 48
    srlg	%r1, %r9, 56
    stc	%r9, 0(%r10,%r14)
    srl	%r9, 24
    stc	%r1, 7(%r10,%r14)
    stc	%r13, 6(%r10,%r14)
    stc	%r7, 5(%r10,%r14)
    stc	%r6, 4(%r10,%r14)
    stc	%r9, 3(%r10,%r14)
    stc	%r11, 2(%r10,%r14)
    stc	%r12, 1(%r10,%r14)
    la	%r10, 8(%r10)
    clgrjl	%r10, %r8, .LBB2_20
    j	.LBB2_17
.LBB2_21:                               # %bb.check_next
                                        #   in Loop: Header=BB2_22 Depth=1
    lrvg	%r12, 0(%r12)
    cgije	%r12, 0, .LBB2_28
.LBB2_22:                               # %next.237
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_26 Depth 2
    llc	%r0, 47(%r12)
    llc	%r1, 46(%r12)
    llc	%r2, 45(%r12)
    llc	%r3, 40(%r12)
    llc	%r4, 41(%r12)
    llc	%r5, 42(%r12)
    llc	%r14, 43(%r12)
    llc	%r13, 44(%r12)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r13
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    lg	%r0, 192(%r15)                  # 8-byte Reload
    je	.LBB2_21
# %bb.23:                               # %next.241
                                        #   in Loop: Header=BB2_22 Depth=1
    lrvg	%r2, 48(%r12)
    cgijlh	%r2, 0, .LBB2_30
# %bb.24:                               # %next.245
                                        #   in Loop: Header=BB2_22 Depth=1
    cgije	%r8, 0, .LBB2_21
# %bb.25:                               # %next.264.preheader
                                        #   in Loop: Header=BB2_22 Depth=1
    lrvg	%r2, 8(%r12)
    sllg	%r1, %r2, 5
    msgr	%r2, %r0
    lg	%r0, 184(%r15)                  # 8-byte Reload
    agr	%r2, %r0
    la	%r3, 16(%r1)
    msg	%r3, 168(%r15)                  # 8-byte Folded Reload
    agr	%r3, %r0
    lghi	%r1, 0
.LBB2_26:                               # %next.264
                                        #   Parent Loop BB2_22 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r4, 0(%r1,%r2)
    lrvg	%r0, 0(%r1,%r3)
    ngr	%r0, %r4
    jl	.LBB2_29
# %bb.27:                               # %next.275
                                        #   in Loop: Header=BB2_26 Depth=2
    la	%r1, 8(%r1)
    clgrjl	%r1, %r8, .LBB2_26
    j	.LBB2_21
.LBB2_28:
    lghi	%r2, 1
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB2_29:                               # %bb.find_requirement
    lrvg	%r3, 32(%r12)
    lghi	%r2, 0
    cgijlh	%r3, 0, .LBB2_32
.LBB2_30:                               # %common.ret
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB2_31:                               # %bb.next_requirement
                                        #   in Loop: Header=BB2_32 Depth=1
    lrvg	%r3, 0(%r3)
    cgije	%r3, 0, .LBB2_30
.LBB2_32:                               # %next.286
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r5, 9(%r3)
    llgc	%r4, 8(%r3)
    llgc	%r14, 10(%r3)
    sllg	%r5, %r5, 8
    llgc	%r13, 11(%r3)
    ogr	%r5, %r4
    sllg	%r14, %r14, 16
    llgc	%r12, 12(%r3)
    rosbg	%r14, %r13, 0, 39, 24
    ogr	%r14, %r5
    llgc	%r5, 13(%r3)
    sllg	%r13, %r12, 32
    llgc	%r12, 14(%r3)
    lgb	%r11, 15(%r3)
    rosbg	%r13, %r5, 0, 23, 40
    lr	%r13, %r14
    sllg	%r5, %r12, 48
    rosbg	%r5, %r11, 0, 7, 56
    ogr	%r5, %r13
    risbg	%r5, %r5, 3, 188, 61
    cgrjlh	%r5, %r1, .LBB2_31
# %bb.33:                               # %next.297
                                        #   in Loop: Header=BB2_32 Depth=1
    srlg	%r4, %r0, 0(%r4)
    tmll	%r4, 1
    je	.LBB2_31
# %bb.34:                               # %bb.register_name
    lrvg	%r2, 16(%r3)
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_graph_validate, .Lfunc_end2-asmx_graph_validate
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
