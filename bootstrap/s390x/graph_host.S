    .file	"<stdin>"
    .text
    .globl	asmx_host_graph_block           # -- Begin function asmx_host_graph_block
    .p2align	1
    .type	asmx_host_graph_block,@function
asmx_host_graph_block:                  # @asmx_host_graph_block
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
    lgr	%r13, %r2
    lghi	%r2, 1
    lghi	%r3, 56
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB0_2
# %bb.1:                                # %next.5
    lb	%r0, 12(%r13)
    lg	%r1, 16(%r13)
    lb	%r3, 13(%r13)
    lrv	%r4, 8(%r13)
    risbg	%r5, %r0, 24, 159, 32
    llgc	%r14, 14(%r13)
    lgb	%r12, 15(%r13)
    rosbg	%r5, %r3, 16, 23, 40
    l	%r11, 8(%r13)
    lr	%r5, %r4
    sllg	%r4, %r14, 48
    rosbg	%r4, %r12, 0, 7, 56
    ogr	%r4, %r5
    stg	%r1, 0(%r2)
    stc	%r3, 13(%r2)
    stc	%r0, 12(%r2)
    st	%r11, 8(%r2)
    stc	%r12, 15(%r2)
    la	%r0, 1(%r4)
    stc	%r14, 14(%r2)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 8(%r13)
    srl	%r0, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r0, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    stc	%r4, 12(%r13)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    lr	%r3, %r2
    srl	%r3, 24
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r12, %r2, 56
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r2, 16(%r13)
    stc	%r0, 17(%r13)
.LBB0_2:                                # %bb.done
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_host_graph_block, .Lfunc_end0-asmx_host_graph_block
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_item            # -- Begin function asmx_host_graph_item
    .p2align	1
    .type	asmx_host_graph_item,@function
asmx_host_graph_item:                   # @asmx_host_graph_item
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
    lgr	%r12, %r2
    lghi	%r2, 16
    lgr	%r11, %r4
    lgr	%r13, %r3
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB1_2
# %bb.1:                                # %next.32
    lrvg	%r1, 32(%r11)
    lg	%r0, 0(%r13,%r1)
    stg	%r0, 0(%r2)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r3, %r12
    srl	%r3, 16
    lr	%r4, %r12
    srl	%r4, 24
    srlg	%r5, %r12, 32
    srlg	%r14, %r12, 40
    srlg	%r11, %r12, 48
    srlg	%r10, %r12, 56
    stc	%r10, 15(%r2)
    stc	%r11, 14(%r2)
    stc	%r14, 13(%r2)
    stc	%r5, 12(%r2)
    stc	%r4, 11(%r2)
    stc	%r3, 10(%r2)
    stc	%r0, 9(%r2)
    stc	%r12, 8(%r2)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r3, %r2
    srl	%r3, 16
    lr	%r4, %r2
    srl	%r4, 24
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r12, %r2, 48
    srlg	%r11, %r2, 56
    stc	%r11, 7(%r13,%r1)
    stc	%r12, 6(%r13,%r1)
    stc	%r14, 5(%r13,%r1)
    stc	%r5, 4(%r13,%r1)
    stc	%r4, 3(%r13,%r1)
    stc	%r3, 2(%r13,%r1)
    stc	%r0, 1(%r13,%r1)
    stc	%r2, 0(%r13,%r1)
.LBB1_2:                                # %bb.done
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_host_graph_item, .Lfunc_end1-asmx_host_graph_item
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_read            # -- Begin function asmx_host_graph_read
    .p2align	1
    .type	asmx_host_graph_read,@function
asmx_host_graph_read:                   # @asmx_host_graph_read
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
    lgr	%r12, %r2
    lghi	%r2, 24
    lgr	%r11, %r4
    lgr	%r13, %r3
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB2_2
# %bb.1:                                # %next.56
    lrvg	%r1, 32(%r11)
    lg	%r0, 32(%r1)
    stg	%r0, 0(%r2)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r3, %r12
    srl	%r3, 16
    lr	%r4, %r12
    srl	%r4, 24
    srlg	%r5, %r12, 32
    srlg	%r14, %r12, 40
    srlg	%r11, %r12, 48
    srlg	%r10, %r12, 56
    stc	%r10, 15(%r2)
    stc	%r11, 14(%r2)
    stc	%r14, 13(%r2)
    stc	%r5, 12(%r2)
    stc	%r4, 11(%r2)
    stc	%r3, 10(%r2)
    stc	%r0, 9(%r2)
    stc	%r12, 8(%r2)
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r3, %r13
    srl	%r3, 16
    lr	%r4, %r13
    srl	%r4, 24
    srlg	%r5, %r13, 32
    srlg	%r14, %r13, 40
    srlg	%r12, %r13, 48
    srlg	%r11, %r13, 56
    stc	%r11, 23(%r2)
    stc	%r12, 22(%r2)
    stc	%r14, 21(%r2)
    stc	%r5, 20(%r2)
    stc	%r4, 19(%r2)
    stc	%r3, 18(%r2)
    stc	%r0, 17(%r2)
    stc	%r13, 16(%r2)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r3, %r2
    srl	%r3, 16
    lr	%r4, %r2
    srl	%r4, 24
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r13, %r2, 48
    srlg	%r12, %r2, 56
    stc	%r12, 39(%r1)
    stc	%r13, 38(%r1)
    stc	%r14, 37(%r1)
    stc	%r5, 36(%r1)
    stc	%r4, 35(%r1)
    stc	%r3, 34(%r1)
    stc	%r2, 32(%r1)
    stc	%r0, 33(%r1)
.LBB2_2:                                # %bb.done
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_host_graph_read, .Lfunc_end2-asmx_host_graph_read
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_effect          # -- Begin function asmx_host_graph_effect
    .p2align	1
    .type	asmx_host_graph_effect,@function
asmx_host_graph_effect:                 # @asmx_host_graph_effect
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
    lgr	%r12, %r2
    lghi	%r2, 24
    lgr	%r11, %r4
    lgr	%r13, %r3
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB3_2
# %bb.1:                                # %next.81
    lrvg	%r1, 32(%r11)
    lg	%r0, 24(%r1)
    stg	%r0, 0(%r2)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r3, %r12
    srl	%r3, 16
    lr	%r4, %r12
    srl	%r4, 24
    srlg	%r5, %r12, 32
    srlg	%r14, %r12, 40
    srlg	%r11, %r12, 48
    srlg	%r10, %r12, 56
    stc	%r10, 15(%r2)
    stc	%r11, 14(%r2)
    stc	%r14, 13(%r2)
    stc	%r5, 12(%r2)
    stc	%r4, 11(%r2)
    stc	%r3, 10(%r2)
    stc	%r0, 9(%r2)
    stc	%r12, 8(%r2)
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r3, %r13
    srl	%r3, 16
    lr	%r4, %r13
    srl	%r4, 24
    srlg	%r5, %r13, 32
    srlg	%r14, %r13, 40
    srlg	%r12, %r13, 48
    srlg	%r11, %r13, 56
    stc	%r11, 23(%r2)
    stc	%r12, 22(%r2)
    stc	%r14, 21(%r2)
    stc	%r5, 20(%r2)
    stc	%r4, 19(%r2)
    stc	%r3, 18(%r2)
    stc	%r0, 17(%r2)
    stc	%r13, 16(%r2)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r3, %r2
    srl	%r3, 16
    lr	%r4, %r2
    srl	%r4, 24
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r13, %r2, 48
    srlg	%r12, %r2, 56
    stc	%r12, 31(%r1)
    stc	%r13, 30(%r1)
    stc	%r14, 29(%r1)
    stc	%r5, 28(%r1)
    stc	%r4, 27(%r1)
    stc	%r3, 26(%r1)
    stc	%r2, 24(%r1)
    stc	%r0, 25(%r1)
.LBB3_2:                                # %bb.done
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_host_graph_effect, .Lfunc_end3-asmx_host_graph_effect
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_validate        # -- Begin function asmx_host_graph_validate
    .p2align	1
    .type	asmx_host_graph_validate,@function
asmx_host_graph_validate:               # @asmx_host_graph_validate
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
    lgr	%r13, %r2
    lrvg	%r1, 0(%r2)
    la	%r0, 63(%r1)
    srlg	%r12, %r0, 6
    cgijh	%r12, 1, .LBB4_2
# %bb.1:                                # %entry
    lghi	%r12, 1
.LBB4_2:                                # %entry
    lrvg	%r2, 8(%r13)
    sllg	%r3, %r12, 5
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB4_4
# %bb.3:                                # %next.122
    lgr	%r11, %r2
    lrvg	%r3, 16(%r13)
    lrvg	%r2, 24(%r13)
    lgr	%r4, %r12
    lgr	%r5, %r11
    brasl	%r14, asmx_graph_validate@PLT
    lgr	%r13, %r2
    lgr	%r2, %r11
    brasl	%r14, free@PLT
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB4_4:                                # %common.ret
    lghi	%r2, 0
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_host_graph_validate, .Lfunc_end4-asmx_host_graph_validate
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_free_list       # -- Begin function asmx_host_graph_free_list
    .p2align	1
    .type	asmx_host_graph_free_list,@function
asmx_host_graph_free_list:              # @asmx_host_graph_free_list
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    aghi	%r15, -160
    cgije	%r2, 0, .LBB5_2
.LBB5_1:                                # %next.143
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r13, 0(%r2)
    brasl	%r14, free@PLT
    ltgr	%r2, %r13
    jlh	.LBB5_1
.LBB5_2:                                # %bb.done
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_host_graph_free_list, .Lfunc_end5-asmx_host_graph_free_list
                                        # -- End function
    .globl	asmx_host_graph_discard         # -- Begin function asmx_host_graph_discard
    .p2align	1
    .type	asmx_host_graph_discard,@function
asmx_host_graph_discard:                # @asmx_host_graph_discard
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
    aghi	%r15, -160
    lgr	%r13, %r2
    lrvg	%r12, 16(%r2)
    cgijlh	%r12, 0, .LBB6_3
.LBB6_1:                                # %bb.done
    mvghi	0(%r13), 0
    mvghi	8(%r13), 0
    mvghi	16(%r13), 0
    mvghi	24(%r13), 0
    mvghi	32(%r13), 0
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB6_2:                                # %asmx_host_graph_free_list.exit86
                                        #   in Loop: Header=BB6_3 Depth=1
    lgr	%r2, %r12
    brasl	%r14, free@PLT
    ltgr	%r12, %r11
    je	.LBB6_1
.LBB6_3:                                # %next.153
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_4 Depth 2
                                        #     Child Loop BB6_7 Depth 2
                                        #     Child Loop BB6_10 Depth 2
    lrvg	%r11, 0(%r12)
    lrvg	%r2, 16(%r12)
    lrvg	%r9, 24(%r12)
    lrvg	%r10, 32(%r12)
    cgije	%r2, 0, .LBB6_5
.LBB6_4:                                # %next.143.i
                                        #   Parent Loop BB6_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r8, 0(%r2)
    brasl	%r14, free@PLT
    ltgr	%r2, %r8
    jlh	.LBB6_4
.LBB6_5:                                # %asmx_host_graph_free_list.exit
                                        #   in Loop: Header=BB6_3 Depth=1
    cgije	%r9, 0, .LBB6_8
# %bb.6:                                # %next.143.i13.preheader
                                        #   in Loop: Header=BB6_3 Depth=1
    lgr	%r2, %r9
.LBB6_7:                                # %next.143.i13
                                        #   Parent Loop BB6_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r9, 0(%r2)
    brasl	%r14, free@PLT
    ltgr	%r2, %r9
    jlh	.LBB6_7
.LBB6_8:                                # %asmx_host_graph_free_list.exit48
                                        #   in Loop: Header=BB6_3 Depth=1
    cgije	%r10, 0, .LBB6_2
# %bb.9:                                # %next.143.i51.preheader
                                        #   in Loop: Header=BB6_3 Depth=1
    lgr	%r2, %r10
.LBB6_10:                               # %next.143.i51
                                        #   Parent Loop BB6_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r10, 0(%r2)
    brasl	%r14, free@PLT
    ltgr	%r2, %r10
    jlh	.LBB6_10
    j	.LBB6_2
.Lfunc_end6:
    .size	asmx_host_graph_discard, .Lfunc_end6-asmx_host_graph_discard
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
