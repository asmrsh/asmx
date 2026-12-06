    .file	"<stdin>"
    .text
    .globl	symbol_hash                     # -- Begin function symbol_hash
    .p2align	1
    .type	symbol_hash,@function
symbol_hash:                            # @symbol_hash
# %bb.0:                                # %entry
    lgr	%r1, %r2
    llc	%r3, 0(%r2)
    llihf	%r2, 3421674724
    oilf	%r2, 2216829733
    cibe	%r3, 0, 0(%r14)
.LBB0_1:                                # %next.4.preheader
    llihl	%r0, 256
    oill	%r0, 435
    la	%r1, 4(%r1)
.LBB0_2:                                # %next.4
                                        # =>This Inner Loop Header: Depth=1
    llc	%r4, -3(%r1)
    rxsbg	%r2, %r3, 56, 63, 0
    msgr	%r2, %r0
    cije	%r4, 0, .LBB0_6
# %bb.3:                                # %next.4.1
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r3, -2(%r1)
    rxsbg	%r2, %r4, 32, 63, 0
    msgr	%r2, %r0
    cije	%r3, 0, .LBB0_6
# %bb.4:                                # %next.4.2
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r4, -1(%r1)
    rxsbg	%r2, %r3, 32, 63, 0
    msgr	%r2, %r0
    cije	%r4, 0, .LBB0_6
# %bb.5:                                # %next.4.3
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r3, 0(%r1)
    rxsbg	%r2, %r4, 32, 63, 0
    msgr	%r2, %r0
    la	%r1, 4(%r1)
    cijlh	%r3, 0, .LBB0_2
.LBB0_6:                                # %bb.done
    br	%r14
.Lfunc_end0:
    .size	symbol_hash, .Lfunc_end0-symbol_hash
                                        # -- End function
    .globl	symbol_bucket                   # -- Begin function symbol_bucket
    .p2align	1
    .type	symbol_bucket,@function
symbol_bucket:                          # @symbol_bucket
# %bb.0:                                # %entry
    lrvg	%r0, 8(%r2)
    lrvg	%r1, 0(%r2)
    ngr	%r0, %r3
    sllg	%r2, %r0, 3
    agr	%r2, %r1
    br	%r14
.Lfunc_end1:
    .size	symbol_bucket, .Lfunc_end1-symbol_bucket
                                        # -- End function
    .globl	symbol_link                     # -- Begin function symbol_link
    .p2align	1
    .type	symbol_link,@function
symbol_link:                            # @symbol_link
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
    lrvg	%r0, 8(%r3)
    lrvg	%r1, 0(%r3)
    lgr	%r13, %r4
    lgr	%r12, %r2
    ngr	%r0, %r4
    sllg	%r11, %r0, 3
    agr	%r11, %r1
    j	.LBB2_2
.LBB2_1:                                # %bb.advance
                                        #   in Loop: Header=BB2_2 Depth=1
    la	%r11, 8(%r10)
.LBB2_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r10, 0(%r11)
    cgije	%r10, 0, .LBB2_5
# %bb.3:                                # %next.41
                                        #   in Loop: Header=BB2_2 Depth=1
    lrvg	%r0, 16(%r10)
    cgrjlh	%r0, %r13, .LBB2_1
# %bb.4:                                # %next.48
                                        #   in Loop: Header=BB2_2 Depth=1
    lrvg	%r2, 0(%r10)
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_1
.LBB2_5:                                # %bb.found
    lgr	%r2, %r11
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end2:
    .size	symbol_link, .Lfunc_end2-symbol_link
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_find               # -- Begin function asmx_symbols_find
    .p2align	1
    .type	asmx_symbols_find,@function
asmx_symbols_find:                      # @asmx_symbols_find
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lrvg	%r3, 0(%r3)
    cgije	%r3, 0, .LBB3_8
# %bb.1:                                # %next.67
    llc	%r5, 0(%r2)
    llihf	%r4, 3421674724
    oilf	%r4, 2216829733
    cije	%r5, 0, .LBB3_7
# %bb.2:                                # %next.4.i.preheader
    llihl	%r0, 256
    oill	%r0, 435
    la	%r1, 4(%r2)
.LBB3_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r14, -3(%r1)
    rxsbg	%r4, %r5, 56, 63, 0
    msgr	%r4, %r0
    cije	%r14, 0, .LBB3_7
# %bb.4:                                # %next.4.i.1
                                        #   in Loop: Header=BB3_3 Depth=1
    llc	%r5, -2(%r1)
    rxsbg	%r4, %r14, 32, 63, 0
    msgr	%r4, %r0
    cije	%r5, 0, .LBB3_7
# %bb.5:                                # %next.4.i.2
                                        #   in Loop: Header=BB3_3 Depth=1
    llc	%r14, -1(%r1)
    rxsbg	%r4, %r5, 32, 63, 0
    msgr	%r4, %r0
    cije	%r14, 0, .LBB3_7
# %bb.6:                                # %next.4.i.3
                                        #   in Loop: Header=BB3_3 Depth=1
    llc	%r5, 0(%r1)
    rxsbg	%r4, %r14, 32, 63, 0
    msgr	%r4, %r0
    la	%r1, 4(%r1)
    cijlh	%r5, 0, .LBB3_3
.LBB3_7:                                # %symbol_hash.exit
    brasl	%r14, symbol_link@PLT
    lrvg	%r2, 0(%r2)
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.LBB3_8:
    lghi	%r2, 0
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_symbols_find, .Lfunc_end3-asmx_symbols_find
    .cfi_endproc
                                        # -- End function
    .globl	symbol_table                    # -- Begin function symbol_table
    .p2align	1
    .type	symbol_table,@function
symbol_table:                           # @symbol_table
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
    lghi	%r3, 24
    brasl	%r14, calloc@PLT
    lghi	%r11, 0
    cgije	%r2, 0, .LBB4_4
# %bb.1:                                # %next.88
    lgr	%r12, %r2
    lghi	%r2, 8
    lghi	%r3, 8
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB4_3
# %bb.2:                                # %next.93
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 0(%r12)
    srl	%r2, 24
    stc	%r14, 7(%r12)
    stc	%r5, 6(%r12)
    stc	%r4, 5(%r12)
    stc	%r3, 4(%r12)
    stc	%r2, 3(%r12)
    stc	%r1, 2(%r12)
    stc	%r0, 1(%r12)
    llihh	%r0, 1792
    stg	%r0, 8(%r12)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    lr	%r2, %r12
    srl	%r2, 24
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r2, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    stc	%r12, 0(%r13)
    lgr	%r11, %r12
    j	.LBB4_4
.LBB4_3:                                # %bb.release
    lgr	%r2, %r12
    brasl	%r14, free@PLT
.LBB4_4:                                # %common.ret
    lgr	%r2, %r11
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end4:
    .size	symbol_table, .Lfunc_end4-symbol_table
    .cfi_endproc
                                        # -- End function
    .globl	symbol_grow                     # -- Begin function symbol_grow
    .p2align	1
    .type	symbol_grow,@function
symbol_grow:                            # @symbol_grow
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
    clgfi	%r3, 536870910
    jh	.LBB5_6
# %bb.1:                                # %next.112
    lgr	%r13, %r3
    lgr	%r12, %r2
    sllg	%r11, %r3, 1
    la	%r2, 2(%r11)
    lghi	%r3, 8
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB5_6
# %bb.2:                                # %next.122
    lgr	%r0, %r2
    lrvg	%r2, 0(%r12)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 0(%r12)
    srl	%r0, 24
    stc	%r10, 7(%r12)
    stc	%r14, 6(%r12)
    stc	%r5, 5(%r12)
    stc	%r4, 4(%r12)
    stc	%r0, 3(%r12)
    stc	%r3, 2(%r12)
    stc	%r1, 1(%r12)
    oill	%r11, 1
    lr	%r0, %r13
    srl	%r0, 7
    lr	%r1, %r13
    srl	%r1, 15
    lr	%r3, %r13
    srl	%r3, 23
    stc	%r3, 11(%r12)
    stc	%r1, 10(%r12)
    stc	%r0, 9(%r12)
    stc	%r11, 8(%r12)
    mvhi	12(%r12), 0
    lghi	%r1, 0
    j	.LBB5_4
.LBB5_3:                                # %bb.advance
                                        #   in Loop: Header=BB5_4 Depth=1
    cgr	%r1, %r13
    la	%r1, 1(%r1)
    je	.LBB5_7
.LBB5_4:                                # %next.137
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_5 Depth 2
    sllg	%r3, %r1, 3
    lrvg	%r3, 0(%r2,%r3)
    cgije	%r3, 0, .LBB5_3
.LBB5_5:                                # %next.144
                                        #   Parent Loop BB5_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r0, 16(%r3)
    lrvg	%r5, 8(%r12)
    lrvg	%r4, 0(%r12)
    ngr	%r5, %r0
    sllg	%r5, %r5, 3
    lg	%r14, 0(%r4,%r5)
    lrvg	%r0, 8(%r3)
    stg	%r14, 8(%r3)
    lr	%r14, %r3
    lr	%r11, %r3
    srlg	%r10, %r3, 32
    srlg	%r9, %r3, 40
    srlg	%r8, %r3, 48
    srlg	%r7, %r3, 56
    stc	%r3, 0(%r4,%r5)
                                        # kill: def $r3l killed $r3l killed $r3d
    srl	%r3, 8
    srl	%r14, 16
    srl	%r11, 24
    stc	%r7, 7(%r4,%r5)
    stc	%r8, 6(%r4,%r5)
    stc	%r9, 5(%r4,%r5)
    stc	%r10, 4(%r4,%r5)
    stc	%r11, 3(%r4,%r5)
    stc	%r14, 2(%r4,%r5)
    stc	%r3, 1(%r4,%r5)
    ltgr	%r3, %r0
    jlh	.LBB5_5
    j	.LBB5_3
.LBB5_6:                                # %bb.done
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB5_7:                                # %bb.release
    lmg	%r7, %r15, 216(%r15)
    jg	free@PLT
.Lfunc_end5:
    .size	symbol_grow, .Lfunc_end5-symbol_grow
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_insert             # -- Begin function asmx_symbols_insert
    .p2align	1
    .type	asmx_symbols_insert,@function
asmx_symbols_insert:                    # @asmx_symbols_insert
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
    lrvg	%r13, 0(%r3)
    lgr	%r12, %r2
    cgije	%r13, 0, .LBB6_9
.LBB6_1:                                # %bb.search
    llc	%r2, 0(%r12)
    llihf	%r11, 3421674724
    oilf	%r11, 2216829733
    cije	%r2, 0, .LBB6_7
# %bb.2:                                # %next.4.i.preheader
    llihl	%r0, 256
    oill	%r0, 435
    la	%r1, 4(%r12)
.LBB6_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r3, -3(%r1)
    rxsbg	%r11, %r2, 56, 63, 0
    msgr	%r11, %r0
    cije	%r3, 0, .LBB6_7
# %bb.4:                                # %next.4.i.1
                                        #   in Loop: Header=BB6_3 Depth=1
    llc	%r2, -2(%r1)
    rxsbg	%r11, %r3, 32, 63, 0
    msgr	%r11, %r0
    cije	%r2, 0, .LBB6_7
# %bb.5:                                # %next.4.i.2
                                        #   in Loop: Header=BB6_3 Depth=1
    llc	%r3, -1(%r1)
    rxsbg	%r11, %r2, 32, 63, 0
    msgr	%r11, %r0
    cije	%r3, 0, .LBB6_7
# %bb.6:                                # %next.4.i.3
                                        #   in Loop: Header=BB6_3 Depth=1
    llc	%r2, 0(%r1)
    rxsbg	%r11, %r3, 32, 63, 0
    msgr	%r11, %r0
    la	%r1, 4(%r1)
    cijlh	%r2, 0, .LBB6_3
.LBB6_7:                                # %symbol_hash.exit
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r11
    brasl	%r14, symbol_link@PLT
    lrvg	%r2, 0(%r2)
    cgije	%r2, 0, .LBB6_12
.LBB6_8:                                # %common.ret
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB6_9:                                # %next.172
    lgr	%r11, %r3
    lghi	%r2, 1
    lghi	%r3, 24
    brasl	%r14, calloc@PLT
    ltgr	%r13, %r2
    lghi	%r2, 0
    je	.LBB6_8
# %bb.10:                               # %next.88.i
    lghi	%r2, 8
    lghi	%r3, 8
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB6_16
# %bb.11:                               # %symbol_table.exit
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 0(%r13)
    srl	%r2, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r2, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    llihh	%r0, 1792
    stg	%r0, 8(%r13)
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    lr	%r2, %r13
    srl	%r2, 24
    srlg	%r3, %r13, 32
    srlg	%r4, %r13, 40
    srlg	%r5, %r13, 48
    srlg	%r14, %r13, 56
    stc	%r14, 7(%r11)
    stc	%r5, 6(%r11)
    stc	%r4, 5(%r11)
    stc	%r3, 4(%r11)
    stc	%r2, 3(%r11)
    stc	%r1, 2(%r11)
    stc	%r0, 1(%r11)
    stc	%r13, 0(%r11)
    j	.LBB6_1
.LBB6_12:                               # %next.191
    lghi	%r2, 24
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB6_17
# %bb.13:                               # %next.195
    lrvg	%r3, 8(%r13)
    lrvg	%r10, 16(%r13)
    clgrjle	%r10, %r3, .LBB6_15
# %bb.14:                               # %next.204
    lgr	%r9, %r2
    lgr	%r2, %r13
    brasl	%r14, symbol_grow@PLT
    lgr	%r2, %r9
    lrvg	%r3, 8(%r13)
.LBB6_15:                               # %bb.place
    lrvg	%r1, 0(%r13)
    ngr	%r3, %r11
    sllg	%r3, %r3, 3
    lg	%r0, 0(%r1,%r3)
    lr	%r4, %r12
    srl	%r4, 8
    lr	%r5, %r12
    srl	%r5, 16
    lr	%r14, %r12
    srl	%r14, 24
    srlg	%r9, %r12, 32
    srlg	%r8, %r12, 40
    srlg	%r7, %r12, 48
    srlg	%r6, %r12, 56
    stc	%r6, 7(%r2)
    stc	%r7, 6(%r2)
    stc	%r8, 5(%r2)
    stc	%r9, 4(%r2)
    stc	%r14, 3(%r2)
    stc	%r5, 2(%r2)
    stc	%r4, 1(%r2)
    stc	%r12, 0(%r2)
    stg	%r0, 8(%r2)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r4, %r11
    srl	%r4, 16
    lr	%r5, %r11
    srl	%r5, 24
    srlg	%r14, %r11, 32
    srlg	%r12, %r11, 40
    srlg	%r9, %r11, 48
    srlg	%r8, %r11, 56
    stc	%r8, 23(%r2)
    stc	%r9, 22(%r2)
    stc	%r12, 21(%r2)
    stc	%r14, 20(%r2)
    stc	%r5, 19(%r2)
    stc	%r4, 18(%r2)
    stc	%r0, 17(%r2)
    stc	%r11, 16(%r2)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r4, %r2
    srl	%r4, 16
    lr	%r5, %r2
    srl	%r5, 24
    srlg	%r14, %r2, 32
    srlg	%r12, %r2, 40
    srlg	%r11, %r2, 48
    srlg	%r9, %r2, 56
    stc	%r9, 7(%r1,%r3)
    stc	%r11, 6(%r1,%r3)
    stc	%r12, 5(%r1,%r3)
    stc	%r14, 4(%r1,%r3)
    stc	%r4, 2(%r1,%r3)
    stc	%r0, 1(%r1,%r3)
    stc	%r2, 0(%r1,%r3)
    la	%r0, 1(%r10)
    stc	%r5, 3(%r1,%r3)
    lr	%r1, %r0
    lr	%r3, %r0
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 16(%r13)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 8
    srl	%r1, 16
    srl	%r3, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB6_16:                               # %bb.release.i
    lgr	%r2, %r13
    brasl	%r14, free@PLT
.LBB6_17:
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_symbols_insert, .Lfunc_end6-asmx_symbols_insert
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_remove             # -- Begin function asmx_symbols_remove
    .p2align	1
    .type	asmx_symbols_remove,@function
asmx_symbols_remove:                    # @asmx_symbols_remove
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lrvg	%r13, 0(%r3)
    cgije	%r13, 0, .LBB7_9
# %bb.1:                                # %next.241
    llc	%r3, 0(%r2)
    llihf	%r4, 3421674724
    oilf	%r4, 2216829733
    cije	%r3, 0, .LBB7_7
# %bb.2:                                # %next.4.i.preheader
    llihl	%r0, 256
    oill	%r0, 435
    la	%r1, 4(%r2)
.LBB7_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r5, -3(%r1)
    rxsbg	%r4, %r3, 56, 63, 0
    msgr	%r4, %r0
    cije	%r5, 0, .LBB7_7
# %bb.4:                                # %next.4.i.1
                                        #   in Loop: Header=BB7_3 Depth=1
    llc	%r3, -2(%r1)
    rxsbg	%r4, %r5, 32, 63, 0
    msgr	%r4, %r0
    cije	%r3, 0, .LBB7_7
# %bb.5:                                # %next.4.i.2
                                        #   in Loop: Header=BB7_3 Depth=1
    llc	%r5, -1(%r1)
    rxsbg	%r4, %r3, 32, 63, 0
    msgr	%r4, %r0
    cije	%r5, 0, .LBB7_7
# %bb.6:                                # %next.4.i.3
                                        #   in Loop: Header=BB7_3 Depth=1
    llc	%r3, 0(%r1)
    rxsbg	%r4, %r5, 32, 63, 0
    msgr	%r4, %r0
    la	%r1, 4(%r1)
    cijlh	%r3, 0, .LBB7_3
.LBB7_7:                                # %symbol_hash.exit
    lgr	%r3, %r13
    brasl	%r14, symbol_link@PLT
    lgr	%r1, %r2
    lrvg	%r2, 0(%r2)
    cgije	%r2, 0, .LBB7_9
# %bb.8:                                # %next.255
    lg	%r0, 8(%r2)
    stg	%r0, 0(%r1)
    lrvg	%r1, 16(%r13)
    lay	%r0, -1(%r1)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 16(%r13)
    srl	%r0, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r0, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
    lmg	%r12, %r15, 256(%r15)
    jg	free@PLT
.LBB7_9:                                # %bb.done
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end7:
    .size	asmx_symbols_remove, .Lfunc_end7-asmx_symbols_remove
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_discard            # -- Begin function asmx_symbols_discard
    .p2align	1
    .type	asmx_symbols_discard,@function
asmx_symbols_discard:                   # @asmx_symbols_discard
# %bb.0:                                # %entry
    stmg	%r7, %r15, 56(%r15)
    aghi	%r15, -160
    lrvg	%r13, 0(%r2)
    cgije	%r13, 0, .LBB8_8
# %bb.1:                                # %next.275
    lgr	%r12, %r3
    mvghi	0(%r2), 0
    lrvg	%r11, 0(%r13)
    lrvg	%r9, 8(%r13)
    lghi	%r8, 0
    j	.LBB8_3
.LBB8_2:                                # %bb.advance
                                        #   in Loop: Header=BB8_3 Depth=1
    la	%r8, 1(%r8)
    clgrjh	%r8, %r9, .LBB8_7
.LBB8_3:                                # %next.288
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_5 Depth 2
    sllg	%r1, %r8, 3
    lrvg	%r10, 0(%r11,%r1)
    cgijlh	%r10, 0, .LBB8_5
    j	.LBB8_2
.LBB8_4:                                # %bb.release_entry
                                        #   in Loop: Header=BB8_5 Depth=2
    lgr	%r2, %r10
    brasl	%r14, free@PLT
    ltgr	%r10, %r7
    je	.LBB8_2
.LBB8_5:                                # %next.295
                                        #   Parent Loop BB8_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r7, 8(%r10)
    cgije	%r12, -1, .LBB8_4
# %bb.6:                                # %next.299
                                        #   in Loop: Header=BB8_5 Depth=2
    lrvg	%r2, 0(%r10)
    sgr	%r2, %r12
    brasl	%r14, free@PLT
    j	.LBB8_4
.LBB8_7:                                # %bb.release
    lgr	%r2, %r11
    brasl	%r14, free@PLT
    lgr	%r2, %r13
    lmg	%r7, %r15, 216(%r15)
    jg	free@PLT
.LBB8_8:                                # %bb.done
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end8:
    .size	asmx_symbols_discard, .Lfunc_end8-asmx_symbols_discard
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
