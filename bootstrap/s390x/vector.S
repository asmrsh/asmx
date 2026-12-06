    .file	"<stdin>"
    .text
    .globl	asmx_vector_table               # -- Begin function asmx_vector_table
    .p2align	1
    .type	asmx_vector_table,@function
asmx_vector_table:                      # @asmx_vector_table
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
    cli	0(%r2), 0
    lghi	%r13, 0
    je	.LBB0_5
# %bb.1:                                # %next.6.preheader
    lgr	%r12, %r2
    lgr	%r11, %r4
    lgr	%r10, %r3
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r10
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
    .size	asmx_vector_table, .Lfunc_end0-asmx_vector_table
    .cfi_endproc
                                        # -- End function
    .globl	asmx_vector_short               # -- Begin function asmx_vector_short
    .p2align	1
    .type	asmx_vector_short,@function
asmx_vector_short:                      # @asmx_vector_short
# %bb.0:                                # %entry
    lghi	%r1, 96
    lghi	%r0, 1
    cli	0(%r2), 0
    je	.LBB1_6
.LBB1_1:                                # %next.25
                                        # =>This Inner Loop Header: Depth=1
    cgije	%r1, 0, .LBB1_7
# %bb.2:                                # %bb.next.1
                                        #   in Loop: Header=BB1_1 Depth=1
    cli	1(%r2), 0
    je	.LBB1_6
# %bb.3:                                # %next.25.1
                                        #   in Loop: Header=BB1_1 Depth=1
    cli	2(%r2), 0
    je	.LBB1_6
# %bb.4:                                # %next.25.2
                                        #   in Loop: Header=BB1_1 Depth=1
    cli	3(%r2), 0
    je	.LBB1_6
# %bb.5:                                # %next.25.3
                                        #   in Loop: Header=BB1_1 Depth=1
    la	%r2, 4(%r2)
    aghi	%r1, -4
    cli	0(%r2), 0
    jlh	.LBB1_1
.LBB1_6:                                # %common.ret
    lgr	%r2, %r0
    br	%r14
.LBB1_7:
    lghi	%r0, 0
    lgr	%r2, %r0
    br	%r14
.Lfunc_end1:
    .size	asmx_vector_short, .Lfunc_end1-asmx_vector_short
                                        # -- End function
    .globl	asmx_expand_native_vector       # -- Begin function asmx_expand_native_vector
    .p2align	1
    .type	asmx_expand_native_vector,@function
asmx_expand_native_vector:              # @asmx_expand_native_vector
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
    lgr	%r11, %r3
    lgr	%r13, %r2
    lg	%r10, 328(%r15)
    lg	%r9, 320(%r15)
    la	%r8, 144(%r3)
    la	%r12, 80(%r3)
    lr	%r0, %r4
    srl	%r0, 8
    lr	%r1, %r4
    srl	%r1, 16
    srlg	%r2, %r4, 32
    srlg	%r3, %r4, 40
    srlg	%r14, %r4, 48
    srlg	%r7, %r4, 56
    stc	%r4, 0(%r11)
    srl	%r4, 24
    stc	%r7, 7(%r11)
    stc	%r14, 6(%r11)
    stc	%r3, 5(%r11)
    stc	%r2, 4(%r11)
    lgrl	%r3, vector_native_token@GOT
    stc	%r4, 3(%r11)
    stc	%r1, 2(%r11)
    la	%r2, 144(%r11)
    stc	%r0, 1(%r11)
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r11
    la	%r0, 144(%r11)
    srl	%r0, 8
    la	%r1, 144(%r11)
    srl	%r1, 16
    la	%r2, 144(%r11)
    srl	%r2, 24
    srlg	%r4, %r8, 32
    srlg	%r5, %r8, 40
    srlg	%r14, %r8, 48
    srlg	%r11, %r8, 56
    stc	%r11, 87(%r3)
    stc	%r14, 86(%r3)
    stc	%r5, 85(%r3)
    stc	%r4, 84(%r3)
    stc	%r2, 83(%r3)
    stc	%r1, 82(%r3)
    stc	%r0, 81(%r3)
    stc	%r8, 80(%r3)
    lr	%r1, %r6
    srl	%r1, 8
    lr	%r2, %r6
    srl	%r2, 16
    lr	%r0, %r6
    srl	%r0, 24
    srlg	%r4, %r6, 32
    srlg	%r5, %r6, 40
    srlg	%r14, %r6, 48
    srlg	%r11, %r6, 56
    stc	%r11, 95(%r3)
    stc	%r14, 94(%r3)
    stc	%r5, 93(%r3)
    stc	%r4, 92(%r3)
    stc	%r0, 91(%r3)
    lgrl	%r0, vector_native_comma@GOT
    stc	%r2, 90(%r3)
    stc	%r1, 89(%r3)
    stc	%r6, 88(%r3)
    srlg	%r1, %r0, 8
    srlg	%r2, %r0, 16
    srlg	%r4, %r0, 24
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r11, %r0, 48
    srlg	%r8, %r0, 56
    stc	%r8, 103(%r3)
    stc	%r11, 102(%r3)
    stc	%r14, 101(%r3)
    stc	%r5, 100(%r3)
    stc	%r4, 99(%r3)
    stc	%r2, 98(%r3)
    stc	%r1, 97(%r3)
    stc	%r0, 96(%r3)
    srlg	%r7, %r9, 56
    stc	%r7, 111(%r3)
    srlg	%r7, %r9, 48
    stc	%r7, 110(%r3)
    srlg	%r7, %r9, 40
    stc	%r7, 109(%r3)
    srlg	%r7, %r9, 32
    stc	%r7, 108(%r3)
    lr	%r7, %r9
    lr	%r6, %r9
    stc	%r9, 104(%r3)
                                        # kill: def $r9l killed $r9l killed $r9d
    srl	%r9, 24
    stc	%r9, 107(%r3)
    srl	%r6, 16
    stc	%r6, 106(%r3)
    srl	%r7, 8
    stc	%r7, 105(%r3)
    stc	%r8, 119(%r3)
    stc	%r11, 118(%r3)
    stc	%r14, 117(%r3)
    stc	%r5, 116(%r3)
    stc	%r4, 115(%r3)
    stc	%r2, 114(%r3)
    stc	%r1, 113(%r3)
    stc	%r0, 112(%r3)
    srlg	%r0, %r10, 56
    stc	%r0, 127(%r3)
    srlg	%r0, %r10, 48
    stc	%r0, 126(%r3)
    srlg	%r0, %r10, 40
    stc	%r0, 125(%r3)
    srlg	%r0, %r10, 32
    stc	%r0, 124(%r3)
    lr	%r0, %r10
    srl	%r0, 24
    stc	%r0, 123(%r3)
    lr	%r0, %r10
    srl	%r0, 16
    stc	%r0, 122(%r3)
    lr	%r0, %r10
    cghsi	336(%r15), 0
    srl	%r0, 8
    stc	%r0, 121(%r3)
    stc	%r10, 120(%r3)
    lghi	%r5, 6
    je	.LBB2_2
# %bb.1:                                # %entry
    lghi	%r5, 4
.LBB2_2:                                # %entry
    lgr	%r2, %r13
    lgr	%r4, %r12
    lmg	%r6, %r15, 208(%r15)
    jg	asmx_vector_expand@PLT
.Lfunc_end2:
    .size	asmx_expand_native_vector, .Lfunc_end2-asmx_expand_native_vector
    .cfi_endproc
                                        # -- End function
    .globl	asmx_vector_expand              # -- Begin function asmx_vector_expand
    .p2align	1
    .type	asmx_vector_expand,@function
asmx_vector_expand:                     # @asmx_vector_expand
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
    aghi	%r15, -856
    .cfi_def_cfa_offset 1016
    lrvg	%r11, 0(%r4)
    cli	0(%r11), 118
    lghi	%r8, 0
    jlh	.LBB3_207
# %bb.1:                                # %next.102
    lgr	%r10, %r5
    clgijl	%r5, 4, .LBB3_207
# %bb.2:                                # %next.117.preheader
    lgr	%r7, %r4
    lb	%r0, 15(%r4)
    lb	%r1, 14(%r4)
    lb	%r14, 13(%r4)
    lb	%r4, 12(%r4)
    lb	%r5, 9(%r7)
    lb	%r12, 8(%r7)
    lb	%r13, 11(%r7)
    lb	%r9, 10(%r7)
    stg	%r5, 760(%r15)                  # 8-byte Spill
    risbg	%r5, %r5, 48, 183, 8
    stg	%r12, 752(%r15)                 # 8-byte Spill
    llgcr	%r12, %r12
    stg	%r5, 816(%r15)                  # 8-byte Spill
    stg	%r12, 824(%r15)                 # 8-byte Spill
    ogr	%r5, %r12
    risbg	%r12, %r9, 40, 175, 16
    stg	%r13, 776(%r15)                 # 8-byte Spill
    risbg	%r13, %r13, 32, 167, 24
    stg	%r13, 800(%r15)                 # 8-byte Spill
    ogr	%r5, %r13
    stg	%r12, 808(%r15)                 # 8-byte Spill
    ogr	%r5, %r12
    risbg	%r4, %r4, 24, 159, 32
    risbg	%r14, %r14, 16, 151, 40
    stg	%r4, 792(%r15)                  # 8-byte Spill
    stg	%r14, 784(%r15)                 # 8-byte Spill
    ogr	%r4, %r14
    lr	%r4, %r5
    risbg	%r13, %r1, 8, 143, 48
    sllg	%r6, %r0, 56
    lgr	%r0, %r13
    ogr	%r0, %r6
    stg	%r4, 744(%r15)                  # 8-byte Spill
    ogr	%r0, %r4
    stg	%r0, 840(%r15)                  # 8-byte Spill
    lghi	%r4, 0
    stg	%r2, 832(%r15)                  # 8-byte Spill
    stg	%r3, 848(%r15)                  # 8-byte Spill
    stg	%r9, 768(%r15)                  # 8-byte Spill
    lghi	%r12, 2
    lhi	%r8, 1
.LBB3_3:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 1(%r4,%r11)
    cije	%r0, 0, .LBB3_12
# %bb.4:                                # %next.117
                                        #   in Loop: Header=BB3_3 Depth=1
    lgr	%r1, %r4
    cije	%r0, 46, .LBB3_13
# %bb.5:                                # %next.117.1
                                        #   in Loop: Header=BB3_3 Depth=1
    llc	%r0, 2(%r1,%r11)
    cije	%r0, 0, .LBB3_12
# %bb.6:                                # %next.117.1
                                        #   in Loop: Header=BB3_3 Depth=1
    cije	%r0, 46, .LBB3_14
# %bb.7:                                # %next.117.2
                                        #   in Loop: Header=BB3_3 Depth=1
    llc	%r0, 3(%r1,%r11)
    cije	%r0, 0, .LBB3_12
# %bb.8:                                # %next.117.2
                                        #   in Loop: Header=BB3_3 Depth=1
    cije	%r0, 46, .LBB3_15
# %bb.9:                                # %next.117.3
                                        #   in Loop: Header=BB3_3 Depth=1
    llc	%r0, 4(%r11,%r1)
    cije	%r0, 0, .LBB3_12
# %bb.10:                               # %next.117.3
                                        #   in Loop: Header=BB3_3 Depth=1
    la	%r4, 4(%r1)
    cijlh	%r0, 46, .LBB3_3
# %bb.11:                               # %next.117.3.bb.get_shapesplit_crit_edge
    la	%r2, 4(%r11,%r1)
    lay	%r1, -1(%r4,%r11)
    j	.LBB3_16
.LBB3_12:
    mvghi	184(%r15), 0                    # 8-byte Folded Spill
    mvghi	200(%r15), 0                    # 8-byte Folded Spill
    mvghi	216(%r15), 0                    # 8-byte Folded Spill
    mvghi	192(%r15), 0                    # 8-byte Folded Spill
    j	.LBB3_21
.LBB3_13:                               # %next.117.bb.get_shape_crit_edge
    la	%r2, 1(%r1,%r11)
    agr	%r1, %r11
    j	.LBB3_16
.LBB3_14:                               # %bb.get_shapesplitsplitsplit
    la	%r2, 2(%r1,%r11)
    la	%r1, 1(%r1,%r11)
    j	.LBB3_16
.LBB3_15:                               # %next.117.2.bb.get_shapesplitsplit_crit_edge
    la	%r2, 3(%r1,%r11)
    la	%r1, 2(%r1,%r11)
.LBB3_16:                               # %bb.get_shape
    larl	%r3, vector_shapes@GOT
    lghi	%r12, 8
    ag	%r12, 0(%r3)
    mvi	0(%r2), 0
    la	%r9, 2(%r1)
.LBB3_17:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    aghi	%r2, -8
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_19
# %bb.18:                               # %next.13.i
                                        #   in Loop: Header=BB3_17 Depth=1
    cli	4(%r12), 0
    la	%r12, 12(%r12)
    jlh	.LBB3_17
    j	.LBB3_206
.LBB3_19:                               # %asmx_vector_table.exit
    lghi	%r8, 0
    cgije	%r12, 8, .LBB3_207
# %bb.20:                               # %next.132
    cli	2(%r12), 102
    llgc	%r2, 1(%r12)
    llgc	%r1, 0(%r12)
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    stg	%r0, 184(%r15)                  # 8-byte Spill
    stg	%r2, 216(%r15)                  # 8-byte Spill
    lgr	%r0, %r2
    stg	%r1, 192(%r15)                  # 8-byte Spill
    msgr	%r0, %r1
    srlg	%r12, %r0, 6
    lhi	%r8, 0
    stg	%r12, 200(%r15)                 # 8-byte Spill
.LBB3_21:                               # %bb.get_operation
    lgrl	%r9, vector_operations@GOT
.LBB3_22:                               # %next.6.i425
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_24
# %bb.23:                               # %next.13.i430
                                        #   in Loop: Header=BB3_22 Depth=1
    cli	48(%r9), 0
    la	%r9, 48(%r9)
    jlh	.LBB3_22
    j	.LBB3_25
.LBB3_24:                               # %asmx_vector_table.exit436
    cgijlh	%r9, 0, .LBB3_33
.LBB3_25:                               # %next.6.i437.preheader
    lgrl	%r9, vector_extended@GOT
.LBB3_26:                               # %next.6.i437
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_28
# %bb.27:                               # %next.13.i442
                                        #   in Loop: Header=BB3_26 Depth=1
    cli	48(%r9), 0
    la	%r9, 48(%r9)
    jlh	.LBB3_26
    j	.LBB3_29
.LBB3_28:                               # %asmx_vector_table.exit448
    cgijlh	%r9, 0, .LBB3_33
.LBB3_29:                               # %next.6.i449.preheader
    lgrl	%r9, vector_arithmetic@GOT
.LBB3_30:                               # %next.6.i449
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB3_32
# %bb.31:                               # %next.13.i454
                                        #   in Loop: Header=BB3_30 Depth=1
    cli	48(%r9), 0
    la	%r9, 48(%r9)
    jlh	.LBB3_30
    j	.LBB3_206
.LBB3_32:                               # %asmx_vector_table.exit460
    cgije	%r9, 0, .LBB3_206
.LBB3_33:                               # %bb.classify
    llc	%r2, 44(%r9)
    cije	%r2, 108, .LBB3_35
# %bb.34:                               # %bb.classify
    cijlh	%r2, 115, .LBB3_40
.LBB3_35:                               # %bb.memory
    lghi	%r8, 0
    cgijlh	%r10, 6, .LBB3_207
# %bb.36:                               # %next.1019
    lrvg	%r1, 16(%r7)
    cli	0(%r1), 44
    jlh	.LBB3_207
# %bb.37:                               # %next.1027
    lrvg	%r1, 32(%r7)
    cli	0(%r1), 44
    jlh	.LBB3_207
# %bb.38:                               # %next.1035
    lrvg	%r0, 24(%r7)
    lrvg	%r13, 40(%r7)
    lr	%r9, %r2
    cijlh	%r2, 108, .LBB3_57
# %bb.39:
    lg	%r7, 840(%r15)                  # 8-byte Reload
    stg	%r0, 840(%r15)                  # 8-byte Spill
    j	.LBB3_58
.LBB3_40:                               # %next.182
    chi	%r8, 0
    lghi	%r8, 0
    jlh	.LBB3_207
# %bb.41:                               # %next.184
    st	%r2, 212(%r15)                  # 4-byte Spill
    lg	%r2, 840(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_is_identifier@PLT
    cghi	%r2, 0
    lg	%r2, 832(%r15)                  # 8-byte Reload
    lg	%r4, 848(%r15)                  # 8-byte Reload
    je	.LBB3_207
# %bb.42:                               # %bb.next.i.preheader
    agr	%r6, %r13
    ag	%r6, 784(%r15)                  # 8-byte Folded Reload
    ag	%r6, 792(%r15)                  # 8-byte Folded Reload
    ag	%r6, 800(%r15)                  # 8-byte Folded Reload
    ag	%r6, 808(%r15)                  # 8-byte Folded Reload
    ag	%r6, 816(%r15)                  # 8-byte Folded Reload
    ag	%r6, 824(%r15)                  # 8-byte Folded Reload
    lghi	%r1, 0
.LBB3_43:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r6
    agr	%r3, %r1
    cli	0(%r3), 0
    je	.LBB3_49
# %bb.44:                               # %next.25.i
                                        #   in Loop: Header=BB3_43 Depth=1
    cgije	%r1, 96, .LBB3_206
# %bb.45:                               # %bb.next.i.1
                                        #   in Loop: Header=BB3_43 Depth=1
    cli	1(%r3), 0
    je	.LBB3_49
# %bb.46:                               # %next.25.i.1
                                        #   in Loop: Header=BB3_43 Depth=1
    cli	2(%r3), 0
    je	.LBB3_49
# %bb.47:                               # %next.25.i.2
                                        #   in Loop: Header=BB3_43 Depth=1
    cli	3(%r3), 0
    je	.LBB3_49
# %bb.48:                               # %next.25.i.3
                                        #   in Loop: Header=BB3_43 Depth=1
    la	%r1, 4(%r1)
    j	.LBB3_43
.LBB3_49:                               # %next.194
    lrvg	%r1, 16(%r7)
    cli	0(%r1), 44
    lghi	%r8, 0
    jlh	.LBB3_207
# %bb.50:                               # %next.202
    lb	%r0, 30(%r7)
    lb	%r1, 31(%r7)
    lb	%r3, 29(%r7)
    lb	%r14, 28(%r7)
    lb	%r5, 24(%r7)
    lb	%r11, 25(%r7)
    lb	%r13, 27(%r7)
    lb	%r12, 26(%r7)
    stg	%r5, 704(%r15)                  # 8-byte Spill
    llgcr	%r5, %r5
    stg	%r11, 696(%r15)                 # 8-byte Spill
    rosbg	%r5, %r11, 48, 55, 8
    rosbg	%r5, %r13, 32, 39, 24
    stg	%r12, 712(%r15)                 # 8-byte Spill
    rosbg	%r5, %r12, 40, 47, 16
    risbg	%r11, %r14, 24, 159, 32
    rosbg	%r11, %r3, 16, 23, 40
    lr	%r11, %r5
    sllg	%r12, %r1, 56
    rosbg	%r12, %r0, 8, 15, 48
    ogr	%r12, %r11
    lghi	%r1, 0
.LBB3_51:                               # %bb.next.i462
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r12
    agr	%r3, %r1
    cli	0(%r3), 0
    je	.LBB3_79
# %bb.52:                               # %next.25.i469
                                        #   in Loop: Header=BB3_51 Depth=1
    cgije	%r1, 96, .LBB3_206
# %bb.53:                               # %bb.next.i462.1
                                        #   in Loop: Header=BB3_51 Depth=1
    cli	1(%r3), 0
    je	.LBB3_79
# %bb.54:                               # %next.25.i469.1
                                        #   in Loop: Header=BB3_51 Depth=1
    cli	2(%r3), 0
    je	.LBB3_79
# %bb.55:                               # %next.25.i469.2
                                        #   in Loop: Header=BB3_51 Depth=1
    cli	3(%r3), 0
    je	.LBB3_79
# %bb.56:                               # %next.25.i469.3
                                        #   in Loop: Header=BB3_51 Depth=1
    la	%r1, 4(%r1)
    j	.LBB3_51
.LBB3_57:                               # %next.1035
    lgr	%r7, %r13
    lgr	%r13, %r0
.LBB3_58:                               # %next.1035
    lgr	%r2, %r7
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.59:                               # %bb.next.i522.preheader
    lghi	%r0, 96
    lgr	%r1, %r7
    lg	%r2, 832(%r15)                  # 8-byte Reload
    cli	0(%r1), 0
    je	.LBB3_65
.LBB3_60:                               # %next.25.i529
                                        # =>This Inner Loop Header: Depth=1
    cgije	%r0, 0, .LBB3_207
# %bb.61:                               # %bb.next.i522.1
                                        #   in Loop: Header=BB3_60 Depth=1
    cli	1(%r1), 0
    je	.LBB3_65
# %bb.62:                               # %next.25.i529.1
                                        #   in Loop: Header=BB3_60 Depth=1
    cli	2(%r1), 0
    je	.LBB3_65
# %bb.63:                               # %next.25.i529.2
                                        #   in Loop: Header=BB3_60 Depth=1
    cli	3(%r1), 0
    je	.LBB3_65
# %bb.64:                               # %next.25.i529.3
                                        #   in Loop: Header=BB3_60 Depth=1
    la	%r1, 4(%r1)
    aghi	%r0, -4
    cli	0(%r1), 0
    jlh	.LBB3_60
.LBB3_65:                               # %bb.next.i534.preheader
    lghi	%r0, 96
    lg	%r1, 840(%r15)                  # 8-byte Reload
    cli	0(%r1), 0
    je	.LBB3_71
.LBB3_66:                               # %next.25.i541
                                        # =>This Inner Loop Header: Depth=1
    cgije	%r0, 0, .LBB3_207
# %bb.67:                               # %bb.next.i534.1
                                        #   in Loop: Header=BB3_66 Depth=1
    cli	1(%r1), 0
    je	.LBB3_71
# %bb.68:                               # %next.25.i541.1
                                        #   in Loop: Header=BB3_66 Depth=1
    cli	2(%r1), 0
    je	.LBB3_71
# %bb.69:                               # %next.25.i541.2
                                        #   in Loop: Header=BB3_66 Depth=1
    cli	3(%r1), 0
    je	.LBB3_71
# %bb.70:                               # %next.25.i541.3
                                        #   in Loop: Header=BB3_66 Depth=1
    la	%r1, 4(%r1)
    aghi	%r0, -4
    cli	0(%r1), 0
    jlh	.LBB3_66
.LBB3_71:                               # %bb.next.i546.preheader
    lghi	%r0, 96
    lgr	%r1, %r13
    cli	0(%r1), 0
    je	.LBB3_77
.LBB3_72:                               # %next.25.i553
                                        # =>This Inner Loop Header: Depth=1
    cgije	%r0, 0, .LBB3_207
# %bb.73:                               # %bb.next.i546.1
                                        #   in Loop: Header=BB3_72 Depth=1
    cli	1(%r1), 0
    je	.LBB3_77
# %bb.74:                               # %next.25.i553.1
                                        #   in Loop: Header=BB3_72 Depth=1
    cli	2(%r1), 0
    je	.LBB3_77
# %bb.75:                               # %next.25.i553.2
                                        #   in Loop: Header=BB3_72 Depth=1
    cli	3(%r1), 0
    je	.LBB3_77
# %bb.76:                               # %next.25.i553.3
                                        #   in Loop: Header=BB3_72 Depth=1
    la	%r1, 4(%r1)
    aghi	%r0, -4
    cli	0(%r1), 0
    jlh	.LBB3_72
.LBB3_77:                               # %next.1067
    lg	%r10, 840(%r15)                 # 8-byte Reload
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r3, %r10, 32
    srlg	%r11, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    lg	%r4, 848(%r15)                  # 8-byte Reload
    stc	%r10, 0(%r4)
    srl	%r10, 24
    stc	%r14, 7(%r4)
    stc	%r5, 6(%r4)
    stc	%r11, 5(%r4)
    stc	%r3, 4(%r4)
    stc	%r10, 3(%r4)
    stc	%r1, 2(%r4)
    stc	%r0, 1(%r4)
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    srlg	%r3, %r13, 32
    srlg	%r11, %r13, 40
    srlg	%r5, %r13, 48
    srlg	%r14, %r13, 56
    stc	%r13, 8(%r4)
    srl	%r13, 24
    stc	%r14, 15(%r4)
    stc	%r5, 14(%r4)
    stc	%r11, 13(%r4)
    stc	%r3, 12(%r4)
    lgrl	%r3, vector_pointer@GOT
    stc	%r13, 11(%r4)
    stc	%r1, 10(%r4)
    lghi	%r5, 0
    stc	%r0, 9(%r4)
    brasl	%r14, asmx_render@PLT
    cijlh	%r9, 108, .LBB3_132
# %bb.78:
    lgrl	%r8, vector_load@GOT
    j	.LBB3_133
.LBB3_79:                               # %next.209
    chsi	212(%r15), 112                  # 4-byte Folded Reload
    jlh	.LBB3_124
# %bb.80:                               # %bb.splat
    stg	%r12, 656(%r15)                 # 8-byte Spill
    stg	%r13, 824(%r15)                 # 8-byte Spill
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
    mvghi	168(%r15), 0                    # 8-byte Folded Spill
    lghi	%r9, 0
    mvghi	224(%r15), 0                    # 8-byte Folded Spill
    lghi	%r8, 0
    cgijlh	%r10, 4, .LBB3_207
.LBB3_81:                               # %bb.initialize
    lg	%r8, 192(%r15)                  # 8-byte Reload
    lghi	%r0, -1
    cgije	%r8, 64, .LBB3_83
# %bb.82:                               # %bb.initialize
    sllg	%r0, %r0, 0(%r8)
    lcgr	%r0, %r0
    aghi	%r0, -1
.LBB3_83:                               # %bb.initialize
    ltg	%r12, 200(%r15)                 # 8-byte Folded Reload
    stg	%r0, 816(%r15)                  # 8-byte Spill
    lg	%r6, 216(%r15)                  # 8-byte Reload
    je	.LBB3_86
# %bb.84:                               # %next.566.lr.ph
    lgrl	%r10, vector_init@GOT
    lghi	%r13, 0
.LBB3_85:                               # %next.566
                                        # =>This Inner Loop Header: Depth=1
    stc	%r13, 0(%r4)
    lr	%r0, %r13
    srl	%r0, 8
    stc	%r0, 1(%r4)
    mvhhi	6(%r4), 0
    lghi	%r5, 0
    mvhi	2(%r4), 0
    lgr	%r3, %r10
    brasl	%r14, asmx_render@PLT
    lg	%r4, 848(%r15)                  # 8-byte Reload
    la	%r13, 1(%r13)
    cgrjlh	%r12, %r13, .LBB3_85
.LBB3_86:                               # %bb.lane_loop.preheader
    cgije	%r6, 0, .LBB3_189
# %bb.87:                               # %next.585.lr.ph
    srlg	%r0, %r11, 32
    stg	%r0, 688(%r15)                  # 8-byte Spill
    srlg	%r0, %r11, 40
    stg	%r0, 680(%r15)                  # 8-byte Spill
    lg	%r0, 656(%r15)                  # 8-byte Reload
    srlg	%r1, %r0, 48
    stg	%r1, 672(%r15)                  # 8-byte Spill
    srlg	%r0, %r0, 56
    stg	%r0, 664(%r15)                  # 8-byte Spill
    lg	%r0, 816(%r15)                  # 8-byte Reload
    srlg	%r1, %r0, 8
    stg	%r1, 808(%r15)                  # 8-byte Spill
    srlg	%r1, %r0, 16
    stg	%r1, 800(%r15)                  # 8-byte Spill
    srlg	%r1, %r0, 24
    stg	%r1, 792(%r15)                  # 8-byte Spill
    srlg	%r1, %r0, 32
    stg	%r1, 784(%r15)                  # 8-byte Spill
    srlg	%r1, %r0, 40
    stg	%r1, 736(%r15)                  # 8-byte Spill
    srlg	%r1, %r0, 48
    stg	%r1, 728(%r15)                  # 8-byte Spill
    srlg	%r0, %r0, 56
    stg	%r0, 720(%r15)                  # 8-byte Spill
    lghi	%r3, 64
    sgr	%r3, %r8
    l	%r1, 212(%r15)                  # 4-byte Reload
    chi	%r1, 113
    ipm	%r4
    afi	%r4, 1879048192
    srl	%r4, 31
    cghsi	184(%r15), 0                    # 8-byte Folded Reload
    ipm	%r0
    afi	%r0, 1879048192
    rosbg	%r4, %r0, 63, 63, 33
    stg	%r4, 416(%r15)                  # 8-byte Spill
    lghi	%r0, 1
    sllg	%r4, %r0, -1(%r8)
    la	%r7, 56(%r7)
    srlg	%r0, %r3, 8
    stg	%r0, 528(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 16
    stg	%r0, 520(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 24
    stg	%r0, 512(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 32
    stg	%r0, 504(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 40
    stg	%r0, 496(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 48
    stg	%r0, 488(%r15)                  # 8-byte Spill
    stg	%r3, 536(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 56
    stg	%r0, 480(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 8
    stg	%r0, 648(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 16
    stg	%r0, 640(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 24
    stg	%r0, 632(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 32
    stg	%r0, 624(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 40
    stg	%r0, 616(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 48
    stg	%r0, 608(%r15)                  # 8-byte Spill
    srlg	%r0, %r9, 56
    stg	%r0, 600(%r15)                  # 8-byte Spill
    lg	%r0, 176(%r15)                  # 8-byte Reload
    srlg	%r3, %r0, 8
    stg	%r3, 592(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 16
    stg	%r3, 584(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 24
    stg	%r3, 576(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 32
    stg	%r3, 568(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 40
    stg	%r3, 560(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 48
    stg	%r3, 552(%r15)                  # 8-byte Spill
    srlg	%r0, %r0, 56
    stg	%r0, 544(%r15)                  # 8-byte Spill
    lg	%r3, 224(%r15)                  # 8-byte Reload
    srlg	%r0, %r3, 8
    stg	%r0, 472(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 16
    stg	%r0, 464(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 24
    stg	%r0, 456(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 32
    stg	%r0, 448(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 40
    stg	%r0, 440(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 48
    stg	%r0, 432(%r15)                  # 8-byte Spill
    srlg	%r0, %r3, 56
    stg	%r0, 424(%r15)                  # 8-byte Spill
    lg	%r0, 168(%r15)                  # 8-byte Reload
    srlg	%r3, %r0, 8
    stg	%r3, 408(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 16
    stg	%r3, 400(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 24
    stg	%r3, 392(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 32
    stg	%r3, 384(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 40
    stg	%r3, 376(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 48
    stg	%r3, 368(%r15)                  # 8-byte Spill
    srlg	%r0, %r0, 56
    stg	%r0, 360(%r15)                  # 8-byte Spill
    lay	%r0, -1(%r4)
    srlg	%r3, %r4, 8
    stg	%r3, 336(%r15)                  # 8-byte Spill
    srlg	%r3, %r4, 16
    stg	%r3, 328(%r15)                  # 8-byte Spill
    srlg	%r3, %r4, 24
    stg	%r3, 320(%r15)                  # 8-byte Spill
    srlg	%r3, %r4, 32
    stg	%r3, 312(%r15)                  # 8-byte Spill
    srlg	%r3, %r4, 40
    stg	%r3, 304(%r15)                  # 8-byte Spill
    srlg	%r3, %r4, 48
    stg	%r3, 296(%r15)                  # 8-byte Spill
    stg	%r4, 352(%r15)                  # 8-byte Spill
    srlg	%r3, %r4, 56
    stg	%r3, 288(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 8
    stg	%r3, 280(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 16
    stg	%r3, 272(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 24
    stg	%r3, 264(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 32
    stg	%r3, 256(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 40
    stg	%r3, 248(%r15)                  # 8-byte Spill
    srlg	%r3, %r0, 48
    stg	%r3, 240(%r15)                  # 8-byte Spill
    stg	%r0, 344(%r15)                  # 8-byte Spill
    srlg	%r0, %r0, 56
    stg	%r0, 232(%r15)                  # 8-byte Spill
    sllg	%r0, %r6, 1
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lghi	%r10, 0
    lgr	%r11, %r6
    lg	%r6, 824(%r15)                  # 8-byte Reload
    j	.LBB3_90
.LBB3_88:                               # %next.909
                                        #   in Loop: Header=BB3_90 Depth=1
    sgr	%r0, %r3
    lg	%r8, 192(%r15)                  # 8-byte Reload
    msgr	%r0, %r8
    srlg	%r3, %r1, 56
    stc	%r3, 7(%r13)
    srlg	%r3, %r1, 48
    stc	%r3, 6(%r13)
    srlg	%r3, %r1, 40
    stc	%r3, 5(%r13)
    srlg	%r3, %r1, 32
    stc	%r3, 4(%r13)
    lr	%r3, %r1
    srl	%r3, 8
    lr	%r4, %r1
    srl	%r4, 16
    stc	%r1, 0(%r13)
    srl	%r1, 24
    stc	%r1, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r3, 1(%r13)
    lr	%r1, %r0
    srl	%r1, 6
    lr	%r3, %r0
    srl	%r3, 14
    stc	%r3, 9(%r13)
    stc	%r1, 8(%r13)
    mvhhi	14(%r13), 0
    mvhi	10(%r13), 0
    nilf	%r0, 63
    stc	%r0, 16(%r13)
    mvi	23(%r13), 0
    mvhhi	21(%r13), 0
    mvhi	17(%r13), 0
    lg	%r0, 816(%r15)                  # 8-byte Reload
    stc	%r0, 24(%r13)
    lg	%r0, 808(%r15)                  # 8-byte Reload
    stc	%r0, 25(%r13)
    lg	%r0, 800(%r15)                  # 8-byte Reload
    stc	%r0, 26(%r13)
    lg	%r0, 792(%r15)                  # 8-byte Reload
    stc	%r0, 27(%r13)
    lg	%r0, 784(%r15)                  # 8-byte Reload
    stc	%r0, 28(%r13)
    lg	%r0, 736(%r15)                  # 8-byte Reload
    stc	%r0, 29(%r13)
    lg	%r0, 728(%r15)                  # 8-byte Reload
    stc	%r0, 30(%r13)
    lghi	%r5, 0
    lg	%r0, 720(%r15)                  # 8-byte Reload
    stc	%r0, 31(%r13)
    lgrl	%r3, vector_left@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r5, 0
    lgrl	%r3, vector_shuffle_value@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lg	%r12, 200(%r15)                 # 8-byte Reload
.LBB3_89:                               # %bb.pack
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r0, 816(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r13)
    lg	%r0, 808(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lg	%r0, 800(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 792(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 784(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 736(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 728(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lg	%r0, 720(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lg	%r0, 824(%r15)                  # 8-byte Reload
    stc	%r0, 8(%r13)
    mvi	15(%r13), 0
    mvhhi	13(%r13), 0
    mvhi	9(%r13), 0
    lr	%r0, %r10
    srl	%r0, 14
    lg	%r1, 832(%r15)                  # 8-byte Reload
    stc	%r1, 16(%r13)
    stc	%r0, 17(%r13)
    mvhhi	22(%r13), 0
    lghi	%r5, 0
    mvhi	18(%r13), 0
    lgrl	%r3, vector_pack@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    aghi	%r11, -1
    agr	%r10, %r8
    la	%r7, 16(%r7)
    l	%r1, 212(%r15)                  # 4-byte Reload
    cgije	%r11, 0, .LBB3_189
.LBB3_90:                               # %next.585
                                        # =>This Inner Loop Header: Depth=1
    risbg	%r3, %r10, 58, 191, 0
    srlg	%r13, %r10, 6
    stg	%r13, 832(%r15)                 # 8-byte Spill
    stg	%r3, 824(%r15)                  # 8-byte Spill
    cijlh	%r1, 112, .LBB3_94
# %bb.91:                               # %bb.make_splat
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r13, 848(%r15)                 # 8-byte Reload
    lg	%r0, 704(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r13)
    lg	%r0, 696(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lg	%r0, 712(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    stc	%r6, 3(%r13)
    lg	%r0, 688(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 680(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 672(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lghi	%r5, 0
    lg	%r0, 664(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lgrl	%r3, vector_broadcast@GOT
.LBB3_92:                               # %bb.pack
                                        #   in Loop: Header=BB3_90 Depth=1
    lgr	%r4, %r13
.LBB3_93:                               # %bb.pack
                                        #   in Loop: Header=BB3_90 Depth=1
    brasl	%r14, asmx_render@PLT
    j	.LBB3_89
.LBB3_94:                               # %next.596
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r4, 848(%r15)                  # 8-byte Reload
    cijlh	%r1, 104, .LBB3_100
# %bb.95:                               # %bb.shuffle_lane
                                        #   in Loop: Header=BB3_90 Depth=1
    lrvg	%r1, -8(%r7)
    cli	0(%r1), 44
    lghi	%r8, 0
    jlh	.LBB3_207
# %bb.96:                               # %next.888
                                        #   in Loop: Header=BB3_90 Depth=1
    lgr	%r13, %r2
    lrvg	%r2, 0(%r7)
    lgr	%r3, %r4
    lgr	%r12, %r4
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.97:                               # %next.900
                                        #   in Loop: Header=BB3_90 Depth=1
    lrvg	%r0, 0(%r12)
    clg	%r0, 184(%r15)                  # 8-byte Folded Reload
    jhe	.LBB3_207
# %bb.98:                               # %next.909
                                        #   in Loop: Header=BB3_90 Depth=1
    lgr	%r2, %r13
    lgr	%r13, %r12
    lg	%r4, 216(%r15)                  # 8-byte Reload
    lg	%r1, 656(%r15)                  # 8-byte Reload
    lghi	%r3, 0
    clgrjl	%r0, %r4, .LBB3_88
# %bb.99:                               # %next.909
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r1, 224(%r15)                  # 8-byte Reload
    lgr	%r3, %r4
    j	.LBB3_88
.LBB3_100:                              # %next.600
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r0, 704(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r4)
    lg	%r0, 696(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 712(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    stc	%r6, 3(%r4)
    lg	%r0, 688(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r4)
    lg	%r0, 680(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r4)
    lg	%r0, 672(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r4)
    lg	%r0, 664(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r4)
    lr	%r0, %r10
    srl	%r0, 14
    stc	%r13, 8(%r4)
    stc	%r0, 9(%r4)
    mvhhi	14(%r4), 0
    mvhi	10(%r4), 0
    stc	%r3, 16(%r4)
    mvi	23(%r4), 0
    mvhhi	21(%r4), 0
    mvhi	17(%r4), 0
    lg	%r0, 816(%r15)                  # 8-byte Reload
    stc	%r0, 24(%r4)
    lg	%r0, 808(%r15)                  # 8-byte Reload
    stc	%r0, 25(%r4)
    lg	%r0, 800(%r15)                  # 8-byte Reload
    stc	%r0, 26(%r4)
    lg	%r0, 792(%r15)                  # 8-byte Reload
    stc	%r0, 27(%r4)
    lg	%r0, 784(%r15)                  # 8-byte Reload
    stc	%r0, 28(%r4)
    lg	%r0, 736(%r15)                  # 8-byte Reload
    stc	%r0, 29(%r4)
    lg	%r0, 728(%r15)                  # 8-byte Reload
    stc	%r0, 30(%r4)
    lghi	%r5, 0
    lg	%r0, 720(%r15)                  # 8-byte Reload
    stc	%r0, 31(%r4)
    lgrl	%r3, vector_left@GOT
    brasl	%r14, asmx_render@PLT
    l	%r0, 212(%r15)                  # 4-byte Reload
    cijh	%r0, 81, .LBB3_103
# %bb.101:                              # %next.600
                                        #   in Loop: Header=BB3_90 Depth=1
    cije	%r0, 65, .LBB3_110
# %bb.102:                              # %next.600
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r4, 848(%r15)                  # 8-byte Reload
    cije	%r0, 76, .LBB3_106
    j	.LBB3_108
.LBB3_103:                              # %next.600
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r4, 848(%r15)                  # 8-byte Reload
    cije	%r0, 82, .LBB3_106
# %bb.104:                              # %next.600
                                        #   in Loop: Header=BB3_90 Depth=1
    cijlh	%r0, 117, .LBB3_108
# %bb.105:                              # %bb.unary_lane
                                        #   in Loop: Header=BB3_90 Depth=1
    stc	%r9, 0(%r4)
    lg	%r0, 648(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 640(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    lg	%r0, 632(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r4)
    lg	%r0, 624(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r4)
    lg	%r0, 616(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r4)
    lg	%r0, 608(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r4)
    lghi	%r5, 0
    lg	%r0, 600(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r4)
    lgrl	%r3, vector_unary@GOT
    lgr	%r13, %r4
    j	.LBB3_93
.LBB3_106:                              # %next.783
                                        #   in Loop: Header=BB3_90 Depth=1
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    je	.LBB3_111
# %bb.107:                              # %bb.zero_lane
                                        #   in Loop: Header=BB3_90 Depth=1
    lghi	%r5, 0
    lgrl	%r3, vector_zero_lane@GOT
    lgr	%r13, %r4
    j	.LBB3_93
.LBB3_108:                              # %next.639
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r1, 224(%r15)                  # 8-byte Reload
    stc	%r1, 0(%r4)
    lg	%r0, 472(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 464(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    lg	%r0, 456(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r4)
    lg	%r0, 448(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r4)
    lg	%r0, 440(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r4)
    lg	%r0, 432(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r4)
    lghi	%r5, 0
    lg	%r0, 424(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r4)
    lgrl	%r3, vector_right@GOT
    lgr	%r13, %r4
    brasl	%r14, asmx_render@PLT
    l	%r0, 212(%r15)                  # 4-byte Reload
    cijlh	%r0, 110, .LBB3_112
# %bb.109:                              # %next.697.thread
                                        #   in Loop: Header=BB3_90 Depth=1
    lghi	%r5, 0
    lgrl	%r3, vector_invert_right@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lg	%r0, 648(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    stc	%r9, 0(%r13)
    lg	%r0, 640(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 632(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 624(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 616(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 608(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lghi	%r5, 0
    lg	%r0, 600(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lgrl	%r3, vector_binary@GOT
    j	.LBB3_92
.LBB3_110:                              # %bb.arithmetic_shift
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r13, 848(%r15)                 # 8-byte Reload
    lg	%r0, 536(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r13)
    lg	%r0, 528(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lg	%r0, 520(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 512(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 504(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 496(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 488(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lghi	%r5, 0
    lg	%r0, 480(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lgrl	%r3, vector_extend_left@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r4, %r13
.LBB3_111:                              # %bb.bounded_shift
                                        #   in Loop: Header=BB3_90 Depth=1
    stc	%r9, 0(%r4)
    lg	%r0, 648(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 640(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    lg	%r0, 632(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r4)
    lg	%r0, 624(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r4)
    lg	%r0, 616(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r4)
    lg	%r0, 608(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r4)
    lg	%r0, 600(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r4)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stc	%r0, 8(%r4)
    lg	%r0, 592(%r15)                  # 8-byte Reload
    stc	%r0, 9(%r4)
    lg	%r0, 584(%r15)                  # 8-byte Reload
    stc	%r0, 10(%r4)
    lg	%r0, 576(%r15)                  # 8-byte Reload
    stc	%r0, 11(%r4)
    lg	%r0, 568(%r15)                  # 8-byte Reload
    stc	%r0, 12(%r4)
    lg	%r0, 560(%r15)                  # 8-byte Reload
    stc	%r0, 13(%r4)
    lg	%r0, 552(%r15)                  # 8-byte Reload
    stc	%r0, 14(%r4)
    lghi	%r5, 0
    lg	%r0, 544(%r15)                  # 8-byte Reload
    stc	%r0, 15(%r4)
    lgrl	%r3, vector_shift@GOT
    lgr	%r13, %r4
    j	.LBB3_93
.LBB3_112:                              # %next.655
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r1, 416(%r15)                  # 8-byte Reload
    cije	%r1, 0, .LBB3_115
# %bb.113:                              # %bb.binary_lane
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r4, 848(%r15)                  # 8-byte Reload
    cijlh	%r0, 102, .LBB3_117
# %bb.114:                              # %bb.fused_lane
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r0, 168(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r4)
    lg	%r0, 408(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 400(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    lg	%r0, 392(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r4)
    lg	%r0, 384(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r4)
    lg	%r0, 376(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r4)
    lg	%r0, 368(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r4)
    lghi	%r5, 0
    lg	%r0, 360(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r4)
    lgrl	%r3, vector_third@GOT
    lgr	%r13, %r4
    brasl	%r14, asmx_render@PLT
    lg	%r0, 600(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lg	%r0, 608(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lg	%r0, 616(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 624(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 632(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 640(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 648(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lghi	%r5, 0
    stc	%r9, 0(%r13)
    lgrl	%r3, vector_fma_lane@GOT
    j	.LBB3_92
.LBB3_115:                              # %next.697.thread661
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r13, 848(%r15)                 # 8-byte Reload
    lg	%r0, 536(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r13)
    lg	%r0, 528(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lg	%r0, 520(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 512(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 504(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 496(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 488(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lghi	%r5, 0
    lg	%r0, 480(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lgrl	%r3, vector_extend_left@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r5, 0
    lgrl	%r3, vector_extend_right@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lg	%r0, 600(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lg	%r0, 608(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lg	%r0, 616(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 624(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 632(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 640(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 648(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lghi	%r5, 0
    stc	%r9, 0(%r13)
    lgrl	%r3, vector_binary@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
.LBB3_116:                              # %bb.compare_lane
                                        #   in Loop: Header=BB3_90 Depth=1
    lghi	%r5, 0
    lgrl	%r3, vector_mask_lane@GOT
    j	.LBB3_92
.LBB3_117:                              # %next.697
                                        #   in Loop: Header=BB3_90 Depth=1
    stc	%r9, 0(%r4)
    lg	%r0, 648(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 640(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    lg	%r0, 632(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r4)
    lg	%r0, 624(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r4)
    lg	%r0, 616(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r4)
    lg	%r0, 608(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r4)
    lghi	%r5, 0
    lg	%r0, 600(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r4)
    lgrl	%r3, vector_binary@GOT
    brasl	%r14, asmx_render@PLT
    l	%r0, 212(%r15)                  # 4-byte Reload
    ahi	%r0, -83
    clijh	%r0, 30, .LBB3_123
# %bb.118:                              # %next.697
                                        #   in Loop: Header=BB3_90 Depth=1
    llgfr	%r0, %r0
    sllg	%r1, %r0, 2
    larl	%r4, .LJTI3_1
    agf	%r4, 0(%r1,%r4)
    lgrl	%r3, vector_sadd_delta@GOT
    lg	%r13, 848(%r15)                 # 8-byte Reload
    br	%r4
.LBB3_119:                              # %bb.saturate_ssub
                                        #   in Loop: Header=BB3_90 Depth=1
    lgrl	%r3, vector_ssub_delta@GOT
.LBB3_120:                              # %bb.saturate_signed
                                        #   in Loop: Header=BB3_90 Depth=1
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lg	%r0, 336(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lg	%r1, 352(%r15)                  # 8-byte Reload
    stc	%r1, 0(%r13)
    lg	%r0, 328(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 320(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 312(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 304(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 296(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lg	%r0, 288(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lg	%r0, 280(%r15)                  # 8-byte Reload
    stc	%r0, 9(%r13)
    lg	%r0, 344(%r15)                  # 8-byte Reload
    stc	%r0, 8(%r13)
    lg	%r0, 272(%r15)                  # 8-byte Reload
    stc	%r0, 10(%r13)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stc	%r0, 11(%r13)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stc	%r0, 12(%r13)
    lg	%r0, 248(%r15)                  # 8-byte Reload
    stc	%r0, 13(%r13)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stc	%r0, 14(%r13)
    lghi	%r5, 0
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stc	%r0, 15(%r13)
    lgrl	%r3, vector_signed_sat@GOT
    j	.LBB3_92
.LBB3_121:                              # %bb.saturate_uadd
                                        #   in Loop: Header=BB3_90 Depth=1
    lg	%r0, 816(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r13)
    lg	%r0, 808(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r13)
    lg	%r0, 800(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r13)
    lg	%r0, 792(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r13)
    lg	%r0, 784(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r13)
    lg	%r0, 736(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r13)
    lg	%r0, 728(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r13)
    lghi	%r5, 0
    lg	%r0, 720(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r13)
    lgrl	%r3, vector_uadd_sat@GOT
    j	.LBB3_92
.LBB3_122:                              # %bb.saturate_usub
                                        #   in Loop: Header=BB3_90 Depth=1
    lghi	%r5, 0
    lgrl	%r3, vector_usub_sat@GOT
    j	.LBB3_92
.LBB3_123:                              #   in Loop: Header=BB3_90 Depth=1
    lg	%r13, 848(%r15)                 # 8-byte Reload
    j	.LBB3_89
.LBB3_124:                              # %next.213
    lgr	%r2, %r12
    brasl	%r14, asmx_is_identifier@PLT
    lghi	%r8, 0
    cgije	%r2, 0, .LBB3_207
# %bb.125:                              # %next.218
    stg	%r13, 824(%r15)                 # 8-byte Spill
    l	%r5, 212(%r15)                  # 4-byte Reload
    lg	%r2, 832(%r15)                  # 8-byte Reload
    lg	%r4, 848(%r15)                  # 8-byte Reload
    cijlh	%r5, 117, .LBB3_136
# %bb.126:                              # %bb.unary_shape
    stg	%r12, 656(%r15)                 # 8-byte Spill
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
    mvghi	168(%r15), 0                    # 8-byte Folded Spill
    mvghi	224(%r15), 0                    # 8-byte Folded Spill
    cgijlh	%r10, 4, .LBB3_207
.LBB3_127:                              # %bb.find_operation
    cghsi	192(%r15), 32                   # 8-byte Folded Reload
    lghi	%r0, 20
    je	.LBB3_129
# %bb.128:                              # %bb.find_operation
    lghi	%r0, 32
.LBB3_129:                              # %bb.find_operation
    cghsi	184(%r15), 0                    # 8-byte Folded Reload
    lghi	%r1, 12
    je	.LBB3_131
# %bb.130:                              # %bb.find_operation
    lgr	%r1, %r0
.LBB3_131:                              # %bb.find_operation
    agr	%r9, %r1
    cli	0(%r9), 0
    lghi	%r8, 0
    jlh	.LBB3_81
    j	.LBB3_207
.LBB3_132:                              # %next.1067
    lgrl	%r8, vector_store@GOT
.LBB3_133:                              # %next.1067
    cgije	%r12, 0, .LBB3_197
# %bb.134:                              # %next.1095.lr.ph
    st	%r9, 212(%r15)                  # 4-byte Spill
    srlg	%r0, %r7, 8
    stg	%r0, 840(%r15)                  # 8-byte Spill
    srlg	%r0, %r7, 16
    stg	%r0, 832(%r15)                  # 8-byte Spill
    srlg	%r0, %r7, 24
    stg	%r0, 824(%r15)                  # 8-byte Spill
    srlg	%r0, %r7, 32
    stg	%r0, 816(%r15)                  # 8-byte Spill
    srlg	%r6, %r7, 40
    srlg	%r11, %r7, 48
    srlg	%r10, %r7, 56
    lghi	%r13, 0
    lg	%r9, 848(%r15)                  # 8-byte Reload
.LBB3_135:                              # %next.1095
                                        # =>This Inner Loop Header: Depth=1
    stc	%r7, 0(%r9)
    lg	%r0, 840(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r9)
    lg	%r0, 832(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r9)
    lg	%r0, 824(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r9)
    lg	%r0, 816(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r9)
    stc	%r6, 5(%r9)
    stc	%r11, 6(%r9)
    stc	%r10, 7(%r9)
    lr	%r0, %r13
    srl	%r0, 8
    stc	%r13, 8(%r9)
    stc	%r0, 9(%r9)
    mvhhi	14(%r9), 0
    mvhi	10(%r9), 0
    lr	%r0, %r13
    sll	%r0, 3
    lr	%r1, %r13
    srl	%r1, 5
    stc	%r1, 17(%r9)
    stc	%r0, 16(%r9)
    mvhhi	22(%r9), 0
    lghi	%r5, 0
    mvhi	18(%r9), 0
    lgr	%r3, %r8
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    la	%r13, 1(%r13)
    cgrjlh	%r12, %r13, .LBB3_135
    j	.LBB3_193
.LBB3_136:                              # %next.222
    clgijl	%r10, 6, .LBB3_207
# %bb.137:                              # %next.226
    lrvg	%r1, 32(%r7)
    cli	0(%r1), 44
    jlh	.LBB3_207
# %bb.138:                              # %next.234
    stg	%r12, 656(%r15)                 # 8-byte Spill
    lb	%r0, 47(%r7)
    lb	%r1, 46(%r7)
    lb	%r2, 45(%r7)
    lb	%r3, 44(%r7)
    lb	%r4, 41(%r7)
    lb	%r14, 40(%r7)
    lb	%r12, 43(%r7)
    lb	%r13, 42(%r7)
    stg	%r4, 736(%r15)                  # 8-byte Spill
    risbg	%r4, %r4, 48, 183, 8
    llgcr	%r6, %r14
    stg	%r4, 808(%r15)                  # 8-byte Spill
    stg	%r6, 816(%r15)                  # 8-byte Spill
    ogr	%r4, %r6
    stg	%r13, 728(%r15)                 # 8-byte Spill
    risbg	%r13, %r13, 40, 175, 16
    stg	%r12, 720(%r15)                 # 8-byte Spill
    risbg	%r12, %r12, 32, 167, 24
    stg	%r12, 792(%r15)                 # 8-byte Spill
    ogr	%r4, %r12
    stg	%r13, 800(%r15)                 # 8-byte Spill
    ogr	%r4, %r13
    risbg	%r3, %r3, 24, 159, 32
    risbg	%r2, %r2, 16, 151, 40
    lgr	%r13, %r3
    stg	%r2, 784(%r15)                  # 8-byte Spill
    ogr	%r13, %r2
    lr	%r13, %r4
    risbg	%r6, %r1, 8, 143, 48
    sllg	%r12, %r0, 56
    lgr	%r1, %r6
    ogr	%r1, %r12
    ogr	%r1, %r13
    stg	%r1, 224(%r15)                  # 8-byte Spill
    lr	%r0, %r5
    ahi	%r0, -101
    clijh	%r0, 4, .LBB3_171
# %bb.139:                              # %next.234
    llgfr	%r0, %r0
    sllg	%r1, %r0, 2
    larl	%r2, .LJTI3_0
    agf	%r2, 0(%r1,%r2)
    br	%r2
.LBB3_140:                              # %bb.extract
    cgijlh	%r10, 6, .LBB3_207
# %bb.141:                              # %next.376
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lg	%r3, 848(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.142:                              # %next.383
    lg	%r4, 848(%r15)                  # 8-byte Reload
    lrvg	%r0, 0(%r4)
    clg	%r0, 216(%r15)                  # 8-byte Folded Reload
    lg	%r2, 832(%r15)                  # 8-byte Reload
    jhe	.LBB3_207
# %bb.143:                              # %next.390
    lg	%r1, 752(%r15)                  # 8-byte Reload
    stc	%r1, 0(%r4)
    lg	%r1, 760(%r15)                  # 8-byte Reload
    stc	%r1, 1(%r4)
    lg	%r3, 840(%r15)                  # 8-byte Reload
    srlg	%r1, %r3, 56
    stc	%r1, 7(%r4)
    srlg	%r1, %r3, 48
    stc	%r1, 6(%r4)
    lg	%r3, 744(%r15)                  # 8-byte Reload
    srlg	%r1, %r3, 40
    stc	%r1, 5(%r4)
    srlg	%r1, %r3, 32
    stc	%r1, 4(%r4)
    lg	%r1, 768(%r15)                  # 8-byte Reload
    stc	%r1, 2(%r4)
    lg	%r1, 776(%r15)                  # 8-byte Reload
    stc	%r1, 3(%r4)
    lg	%r1, 704(%r15)                  # 8-byte Reload
    stc	%r1, 8(%r4)
    lg	%r1, 696(%r15)                  # 8-byte Reload
    stc	%r1, 9(%r4)
    lg	%r3, 656(%r15)                  # 8-byte Reload
    srlg	%r1, %r3, 56
    stc	%r1, 15(%r4)
    srlg	%r1, %r3, 48
    stc	%r1, 14(%r4)
    srlg	%r1, %r11, 40
    stc	%r1, 13(%r4)
    srlg	%r1, %r11, 32
    stc	%r1, 12(%r4)
    lg	%r13, 192(%r15)                 # 8-byte Reload
    msgr	%r0, %r13
    lg	%r1, 712(%r15)                  # 8-byte Reload
    stc	%r1, 10(%r4)
    lg	%r1, 824(%r15)                  # 8-byte Reload
    stc	%r1, 11(%r4)
    lr	%r1, %r0
    srl	%r1, 6
    lr	%r3, %r0
    srl	%r3, 14
    stc	%r3, 17(%r4)
    stc	%r1, 16(%r4)
    mvhhi	22(%r4), 0
    mvhi	18(%r4), 0
    nilf	%r0, 63
    stc	%r0, 24(%r4)
    lgrl	%r3, vector_extract@GOT
    mvi	31(%r4), 0
    mvhhi	29(%r4), 0
    lghi	%r5, 0
    mvhi	25(%r4), 0
    brasl	%r14, asmx_render@PLT
    lghi	%r8, 1
    cgije	%r13, 64, .LBB3_207
# %bb.144:                              # %next.422
    lghi	%r0, -1
    lg	%r1, 192(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 0(%r1)
    lcgr	%r0, %r0
    aghi	%r0, -1
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r12, %r0
    srl	%r12, 16
    srlg	%r3, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    lg	%r4, 848(%r15)                  # 8-byte Reload
    stc	%r0, 8(%r4)
    srl	%r0, 24
    stc	%r13, 15(%r4)
    stc	%r14, 14(%r4)
    stc	%r5, 13(%r4)
    stc	%r3, 12(%r4)
    lgrl	%r3, vector_extract_mask@GOT
    stc	%r0, 11(%r4)
    stc	%r12, 10(%r4)
    lghi	%r5, 0
    stc	%r1, 9(%r4)
    j	.LBB3_196
.LBB3_145:                              # %bb.shuffle
    lg	%r0, 216(%r15)                  # 8-byte Reload
    sllg	%r1, %r0, 1
    la	%r0, 6(%r1)
    cgrjlh	%r10, %r0, .LBB3_207
# %bb.146:                              # %next.362
    lgr	%r13, %r3
    lg	%r2, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.147:                              # %bb.next.i498.preheader
    agr	%r12, %r6
    ag	%r12, 784(%r15)                 # 8-byte Folded Reload
    agr	%r12, %r13
    ag	%r12, 792(%r15)                 # 8-byte Folded Reload
    ag	%r12, 800(%r15)                 # 8-byte Folded Reload
    ag	%r12, 808(%r15)                 # 8-byte Folded Reload
    ag	%r12, 816(%r15)                 # 8-byte Folded Reload
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    lghi	%r1, 0
.LBB3_148:                              # %bb.next.i498
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    agr	%r2, %r1
    cli	0(%r2), 0
    je	.LBB3_210
# %bb.149:                              # %next.25.i505
                                        #   in Loop: Header=BB3_148 Depth=1
    cgije	%r1, 96, .LBB3_206
# %bb.150:                              # %bb.next.i498.1
                                        #   in Loop: Header=BB3_148 Depth=1
    cli	1(%r2), 0
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
    je	.LBB3_208
# %bb.151:                              # %next.25.i505.1
                                        #   in Loop: Header=BB3_148 Depth=1
    cli	2(%r2), 0
    je	.LBB3_208
# %bb.152:                              # %next.25.i505.2
                                        #   in Loop: Header=BB3_148 Depth=1
    cli	3(%r2), 0
    je	.LBB3_208
# %bb.153:                              # %next.25.i505.3
                                        #   in Loop: Header=BB3_148 Depth=1
    la	%r1, 4(%r1)
    j	.LBB3_148
.LBB3_154:                              # %bb.fma_shape
    cgijlh	%r10, 8, .LBB3_207
# %bb.155:                              # %next.278
    lrvg	%r1, 48(%r7)
    cli	0(%r1), 44
    jlh	.LBB3_207
# %bb.156:                              # %next.286
    lgr	%r13, %r3
    lrvg	%r2, 56(%r7)
    stg	%r2, 168(%r15)                  # 8-byte Spill
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.157:                              # %bb.next.i474.preheader
    lghi	%r0, 96
    lg	%r1, 168(%r15)                  # 8-byte Reload
    cli	0(%r1), 0
    je	.LBB3_198
.LBB3_158:                              # %next.25.i481
                                        # =>This Inner Loop Header: Depth=1
    cgije	%r0, 0, .LBB3_207
# %bb.159:                              # %bb.next.i474.1
                                        #   in Loop: Header=BB3_158 Depth=1
    cli	1(%r1), 0
    je	.LBB3_198
# %bb.160:                              # %next.25.i481.1
                                        #   in Loop: Header=BB3_158 Depth=1
    cli	2(%r1), 0
    je	.LBB3_198
# %bb.161:                              # %next.25.i481.2
                                        #   in Loop: Header=BB3_158 Depth=1
    cli	3(%r1), 0
    je	.LBB3_198
# %bb.162:                              # %next.25.i481.3
                                        #   in Loop: Header=BB3_158 Depth=1
    la	%r1, 4(%r1)
    aghi	%r0, -4
    cli	0(%r1), 0
    jlh	.LBB3_158
    j	.LBB3_198
.LBB3_163:                              # %bb.insert
    stg	%r14, 184(%r15)                 # 8-byte Spill
    cgijlh	%r10, 8, .LBB3_207
# %bb.164:                              # %bb.next.i510.preheader
    agr	%r12, %r6
    ag	%r12, 784(%r15)                 # 8-byte Folded Reload
    agr	%r12, %r3
    ag	%r12, 792(%r15)                 # 8-byte Folded Reload
    ag	%r12, 800(%r15)                 # 8-byte Folded Reload
    ag	%r12, 808(%r15)                 # 8-byte Folded Reload
    ag	%r12, 816(%r15)                 # 8-byte Folded Reload
    lghi	%r1, 0
.LBB3_165:                              # %bb.next.i510
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    agr	%r2, %r1
    cli	0(%r2), 0
    je	.LBB3_180
# %bb.166:                              # %next.25.i517
                                        #   in Loop: Header=BB3_165 Depth=1
    cgije	%r1, 96, .LBB3_206
# %bb.167:                              # %bb.next.i510.1
                                        #   in Loop: Header=BB3_165 Depth=1
    cli	1(%r2), 0
    je	.LBB3_180
# %bb.168:                              # %next.25.i517.1
                                        #   in Loop: Header=BB3_165 Depth=1
    cli	2(%r2), 0
    je	.LBB3_180
# %bb.169:                              # %next.25.i517.2
                                        #   in Loop: Header=BB3_165 Depth=1
    cli	3(%r2), 0
    je	.LBB3_180
# %bb.170:                              # %next.25.i517.3
                                        #   in Loop: Header=BB3_165 Depth=1
    la	%r1, 4(%r1)
    j	.LBB3_165
.LBB3_171:                              # %next.252
    cgijlh	%r10, 6, .LBB3_207
# %bb.172:                              # %next.256
    lgr	%r13, %r3
    l	%r1, 212(%r15)                  # 4-byte Reload
    ahi	%r1, -65
    mvghi	168(%r15), 0                    # 8-byte Folded Spill
    clijh	%r1, 17, .LBB3_198
# %bb.173:                              # %next.256
    lhi	%r0, 1
    sll	%r0, 0(%r1)
    nilf	%r0, 133121
    je	.LBB3_198
# %bb.174:                              # %bb.shift_shape
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lg	%r3, 848(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.175:                              # %next.315
    lg	%r1, 224(%r15)                  # 8-byte Reload
    cli	0(%r1), 45
    lg	%r1, 848(%r15)                  # 8-byte Reload
    lrvg	%r0, 0(%r1)
    jlh	.LBB3_177
# %bb.176:                              # %next.315
    cgijlh	%r0, 0, .LBB3_207
.LBB3_177:                              # %next.328
    lg	%r2, 192(%r15)                  # 8-byte Reload
    clgr	%r0, %r2
    ipm	%r1
    lay	%r2, -1(%r2)
    stg	%r2, 176(%r15)                  # 8-byte Spill
    jhe	.LBB3_179
# %bb.178:                              # %next.328
    stg	%r0, 176(%r15)                  # 8-byte Spill
.LBB3_179:                              # %next.328
    xilf	%r1, 4294967295
    risbg	%r0, %r1, 63, 191, 36
    stg	%r0, 160(%r15)                  # 8-byte Spill
    mvghi	168(%r15), 0                    # 8-byte Folded Spill
    j	.LBB3_213
.LBB3_180:                              # %next.447
    lrvg	%r1, 48(%r7)
    cli	0(%r1), 44
    lghi	%r8, 0
    jlh	.LBB3_207
# %bb.181:                              # %next.455
    lrvg	%r2, 56(%r7)
    lg	%r3, 848(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.182:                              # %next.464
    lg	%r1, 848(%r15)                  # 8-byte Reload
    lrvg	%r9, 0(%r1)
    clg	%r9, 216(%r15)                  # 8-byte Folded Reload
    jhe	.LBB3_207
# %bb.183:                              # %bb.insert_copy.preheader
    cghsi	200(%r15), 0                    # 8-byte Folded Reload
    je	.LBB3_186
# %bb.184:                              # %next.476.lr.ph
    srlg	%r12, %r11, 32
    srlg	%r11, %r11, 40
    lgrl	%r10, vector_insert_copy@GOT
    lg	%r0, 656(%r15)                  # 8-byte Reload
    srlg	%r8, %r0, 48
    srlg	%r7, %r0, 56
    lghi	%r6, 0
.LBB3_185:                              # %next.476
                                        # =>This Inner Loop Header: Depth=1
    lg	%r4, 848(%r15)                  # 8-byte Reload
    lg	%r0, 704(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r4)
    lg	%r0, 696(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r4)
    lg	%r0, 712(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r4)
    lg	%r0, 824(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r4)
    stc	%r12, 4(%r4)
    stc	%r11, 5(%r4)
    stc	%r8, 6(%r4)
    stc	%r7, 7(%r4)
    stc	%r6, 8(%r4)
    lr	%r0, %r6
    srl	%r0, 8
    stc	%r0, 9(%r4)
    mvhhi	14(%r4), 0
    lghi	%r5, 0
    mvhi	10(%r4), 0
    lg	%r2, 832(%r15)                  # 8-byte Reload
    lgr	%r3, %r10
    brasl	%r14, asmx_render@PLT
    la	%r6, 1(%r6)
    cg	%r6, 200(%r15)                  # 8-byte Folded Reload
    stg	%r2, 832(%r15)                  # 8-byte Spill
    jlh	.LBB3_185
.LBB3_186:                              # %bb.insert_lane
    cghsi	192(%r15), 64                   # 8-byte Folded Reload
    lghi	%r12, -1
    je	.LBB3_188
# %bb.187:                              # %bb.insert_lane
    lg	%r1, 192(%r15)                  # 8-byte Reload
    sllg	%r0, %r12, 0(%r1)
    lcgr	%r12, %r0
    aghi	%r12, -1
.LBB3_188:                              # %bb.insert_lane
    msg	%r9, 192(%r15)                  # 8-byte Folded Reload
    srlg	%r11, %r9, 6
    sllg	%r0, %r12, 0(%r9)
    lr	%r10, %r9
    nilf	%r10, 63
    lcgr	%r0, %r0
    aghi	%r0, -1
    srlg	%r9, %r9, 14
    lg	%r8, 848(%r15)                  # 8-byte Reload
    stc	%r9, 1(%r8)
    stc	%r11, 0(%r8)
    mvhhi	6(%r8), 0
    mvhi	2(%r8), 0
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 8(%r8)
    srl	%r0, 24
    stc	%r14, 15(%r8)
    stc	%r5, 14(%r8)
    stc	%r4, 13(%r8)
    stc	%r3, 12(%r8)
    lgrl	%r3, vector_insert_clear@GOT
    stc	%r0, 11(%r8)
    stc	%r2, 10(%r8)
    lghi	%r5, 0
    stc	%r1, 9(%r8)
    lg	%r2, 832(%r15)                  # 8-byte Reload
    lgr	%r4, %r8
    brasl	%r14, asmx_render@PLT
    srlg	%r0, %r13, 32
    srlg	%r1, %r13, 40
    lg	%r4, 224(%r15)                  # 8-byte Reload
    srlg	%r3, %r4, 48
    srlg	%r4, %r4, 56
    stc	%r4, 7(%r8)
    stc	%r3, 6(%r8)
    stc	%r1, 5(%r8)
    stc	%r0, 4(%r8)
    lg	%r0, 720(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r8)
    lg	%r0, 728(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r8)
    lg	%r0, 736(%r15)                  # 8-byte Reload
    stc	%r0, 1(%r8)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r8)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    lr	%r3, %r12
    srl	%r3, 24
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r13, %r12, 56
    stc	%r13, 15(%r8)
    stc	%r14, 14(%r8)
    stc	%r5, 13(%r8)
    stc	%r4, 12(%r8)
    stc	%r3, 11(%r8)
    stc	%r1, 10(%r8)
    stc	%r0, 9(%r8)
    stc	%r12, 8(%r8)
    stc	%r10, 16(%r8)
    mvi	23(%r8), 0
    mvhhi	21(%r8), 0
    mvhi	17(%r8), 0
    stc	%r9, 25(%r8)
    lgrl	%r3, vector_insert_value@GOT
    stc	%r11, 24(%r8)
    mvhhi	30(%r8), 0
    lghi	%r5, 0
    mvhi	26(%r8), 0
    lgr	%r4, %r8
    brasl	%r14, asmx_render@PLT
    lg	%r12, 200(%r15)                 # 8-byte Reload
.LBB3_189:                              # %bb.result_start
    cgije	%r12, 0, .LBB3_197
# %bb.190:                              # %next.998.lr.ph
    lg	%r0, 744(%r15)                  # 8-byte Reload
    srlg	%r1, %r0, 32
    stg	%r1, 832(%r15)                  # 8-byte Spill
    srlg	%r0, %r0, 40
    stg	%r0, 824(%r15)                  # 8-byte Spill
    lg	%r0, 840(%r15)                  # 8-byte Reload
    srlg	%r1, %r0, 48
    stg	%r1, 816(%r15)                  # 8-byte Spill
    srlg	%r9, %r0, 56
    lghi	%r8, 0
    lg	%r7, 848(%r15)                  # 8-byte Reload
    lg	%r6, 768(%r15)                  # 8-byte Reload
    lg	%r11, 760(%r15)                 # 8-byte Reload
    lg	%r13, 752(%r15)                 # 8-byte Reload
    lg	%r10, 776(%r15)                 # 8-byte Reload
.LBB3_191:                              # %next.998
                                        # =>This Inner Loop Header: Depth=1
    stc	%r13, 0(%r7)
    stc	%r11, 1(%r7)
    stc	%r6, 2(%r7)
    stc	%r10, 3(%r7)
    lg	%r0, 832(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r7)
    lg	%r0, 824(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r7)
    lg	%r0, 816(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r7)
    stc	%r9, 7(%r7)
    stc	%r8, 8(%r7)
    lr	%r0, %r8
    srl	%r0, 8
    stc	%r0, 9(%r7)
    mvhhi	14(%r7), 0
    lghi	%r5, 0
    mvhi	10(%r7), 0
    lgrl	%r3, vector_result@GOT
    lgr	%r4, %r7
    brasl	%r14, asmx_render@PLT
    la	%r8, 1(%r8)
    cgrjlh	%r12, %r8, .LBB3_191
# %bb.192:
    lg	%r7, 840(%r15)                  # 8-byte Reload
.LBB3_193:                              # %bb.clear_high
    chsi	212(%r15), 115                  # 4-byte Folded Reload
    lghi	%r8, 1
    je	.LBB3_207
# %bb.194:                              # %bb.clear_high
    cgijlh	%r12, 1, .LBB3_207
# %bb.195:                              # %next.1124
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r3, %r7, 32
    srlg	%r13, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    lg	%r4, 848(%r15)                  # 8-byte Reload
    stc	%r7, 0(%r4)
    srl	%r7, 24
    stc	%r14, 7(%r4)
    stc	%r5, 6(%r4)
    stc	%r13, 5(%r4)
    stc	%r3, 4(%r4)
    lgrl	%r3, vector_clear_high@GOT
    stc	%r7, 3(%r4)
    stc	%r1, 2(%r4)
    lghi	%r5, 0
    stc	%r0, 1(%r4)
.LBB3_196:                              # %common.ret
    brasl	%r14, asmx_render@PLT
    j	.LBB3_207
.LBB3_197:
    lghi	%r8, 1
    j	.LBB3_207
.LBB3_198:                              # %bb.right_register
    lg	%r2, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB3_207
# %bb.199:                              # %bb.next.i486.preheader
    agr	%r12, %r6
    ag	%r12, 784(%r15)                 # 8-byte Folded Reload
    agr	%r12, %r13
    ag	%r12, 792(%r15)                 # 8-byte Folded Reload
    ag	%r12, 800(%r15)                 # 8-byte Folded Reload
    ag	%r12, 808(%r15)                 # 8-byte Folded Reload
    ag	%r12, 816(%r15)                 # 8-byte Folded Reload
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    lghi	%r1, 0
.LBB3_200:                              # %bb.next.i486
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    agr	%r2, %r1
    cli	0(%r2), 0
    je	.LBB3_212
# %bb.201:                              # %next.25.i493
                                        #   in Loop: Header=BB3_200 Depth=1
    cgije	%r1, 96, .LBB3_206
# %bb.202:                              # %bb.next.i486.1
                                        #   in Loop: Header=BB3_200 Depth=1
    cli	1(%r2), 0
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
    je	.LBB3_209
# %bb.203:                              # %next.25.i493.1
                                        #   in Loop: Header=BB3_200 Depth=1
    cli	2(%r2), 0
    je	.LBB3_209
# %bb.204:                              # %next.25.i493.2
                                        #   in Loop: Header=BB3_200 Depth=1
    cli	3(%r2), 0
    je	.LBB3_209
# %bb.205:                              # %next.25.i493.3
                                        #   in Loop: Header=BB3_200 Depth=1
    la	%r1, 4(%r1)
    j	.LBB3_200
.LBB3_206:
    lghi	%r8, 0
.LBB3_207:                              # %common.ret
    lgr	%r2, %r8
    lmg	%r6, %r15, 904(%r15)
    br	%r14
.LBB3_208:
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    j	.LBB3_211
.LBB3_209:
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    j	.LBB3_213
.LBB3_210:
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
.LBB3_211:                              # %bb.initialize
    mvghi	168(%r15), 0                    # 8-byte Folded Spill
    lghi	%r9, 0
    lg	%r2, 832(%r15)                  # 8-byte Reload
    lg	%r4, 848(%r15)                  # 8-byte Reload
    j	.LBB3_81
.LBB3_212:
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
.LBB3_213:                              # %bb.find_operation
    lg	%r2, 832(%r15)                  # 8-byte Reload
    lg	%r4, 848(%r15)                  # 8-byte Reload
    j	.LBB3_127
.Lfunc_end3:
    .size	asmx_vector_expand, .Lfunc_end3-asmx_vector_expand
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_140-.LJTI3_0
    .long	.LBB3_154-.LJTI3_0
    .long	.LBB3_171-.LJTI3_0
    .long	.LBB3_145-.LJTI3_0
    .long	.LBB3_163-.LJTI3_0
.LJTI3_1:
    .long	.LBB3_119-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_120-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_121-.LJTI3_1
    .long	.LBB3_122-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_116-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_89-.LJTI3_1
    .long	.LBB3_116-.LJTI3_1
                                        # -- End function
    .type	vector_shapes,@object           # @vector_shapes
    .globl	vector_shapes
vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_shapes, 228

    .type	vector_operations,@object       # @vector_operations
    .globl	vector_operations
vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_operations, 672

    .type	vector_extended,@object         # @vector_extended
    .globl	vector_extended
vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_extended, 528

    .type	vector_arithmetic,@object       # @vector_arithmetic
    .globl	vector_arithmetic
vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_arithmetic, 432

    .type	vector_pointer,@object          # @vector_pointer
    .globl	vector_pointer
vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"
    .size	vector_pointer, 28

    .type	vector_load,@object             # @vector_load
    .globl	vector_load
vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"
    .size	vector_load, 43

    .type	vector_store,@object            # @vector_store
    .globl	vector_store
vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"
    .size	vector_store, 44

    .type	vector_clear_high,@object       # @vector_clear_high
    .globl	vector_clear_high
vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"
    .size	vector_clear_high, 26

    .type	vector_native_token,@object     # @vector_native_token
    .globl	vector_native_token
vector_native_token:
    .asciz	"#a.#s"
    .size	vector_native_token, 6

    .type	vector_native_comma,@object     # @vector_native_comma
    .globl	vector_native_comma
vector_native_comma:
    .asciz	","
    .size	vector_native_comma, 2

    .type	vector_init,@object             # @vector_init
    .globl	vector_init
vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"
    .size	vector_init, 26

    .type	vector_left,@object             # @vector_left
    .globl	vector_left
vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"
    .size	vector_left, 73

    .type	vector_right,@object            # @vector_right
    .globl	vector_right
vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"
    .size	vector_right, 73

    .type	vector_binary,@object           # @vector_binary
    .globl	vector_binary
vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"
    .size	vector_binary, 42

    .type	vector_broadcast,@object        # @vector_broadcast
    .globl	vector_broadcast
vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"
    .size	vector_broadcast, 25

    .type	vector_pack,@object             # @vector_pack
    .globl	vector_pack
vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"
    .size	vector_pack, 124

    .type	vector_result,@object           # @vector_result
    .globl	vector_result
vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"
    .size	vector_result, 39

    .type	vector_extract,@object          # @vector_extract
    .globl	vector_extract
vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"
    .size	vector_extract, 33

    .type	vector_extract_mask,@object     # @vector_extract_mask
    .globl	vector_extract_mask
vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"
    .size	vector_extract_mask, 20

    .type	vector_insert_copy,@object      # @vector_insert_copy
    .globl	vector_insert_copy
vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"
    .size	vector_insert_copy, 39

    .type	vector_insert_clear,@object     # @vector_insert_clear
    .globl	vector_insert_clear
vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"
    .size	vector_insert_clear, 42

    .type	vector_insert_value,@object     # @vector_insert_value
    .globl	vector_insert_value
vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"
    .size	vector_insert_value, 115

    .type	vector_shuffle_value,@object    # @vector_shuffle_value
    .globl	vector_shuffle_value
vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"
    .size	vector_shuffle_value, 32

    .type	vector_unary,@object            # @vector_unary
    .globl	vector_unary
vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"
    .size	vector_unary, 31

    .type	vector_shift,@object            # @vector_shift
    .globl	vector_shift
vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"
    .size	vector_shift, 35

    .type	vector_zero_lane,@object        # @vector_zero_lane
    .globl	vector_zero_lane
vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"
    .size	vector_zero_lane, 24

    .type	vector_fma_lane,@object         # @vector_fma_lane
    .globl	vector_fma_lane
vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"
    .size	vector_fma_lane, 53

    .type	vector_third,@object            # @vector_third
    .globl	vector_third
vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"
    .size	vector_third, 73

    .type	vector_invert_right,@object     # @vector_invert_right
    .globl	vector_invert_right
vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"
    .size	vector_invert_right, 34

    .type	vector_extend_left,@object      # @vector_extend_left
    .globl	vector_extend_left
vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"
    .size	vector_extend_left, 68

    .type	vector_extend_right,@object     # @vector_extend_right
    .globl	vector_extend_right
vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"
    .size	vector_extend_right, 68

    .type	vector_mask_lane,@object        # @vector_mask_lane
    .globl	vector_mask_lane
vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"
    .size	vector_mask_lane, 37

    .type	vector_uadd_sat,@object         # @vector_uadd_sat
    .globl	vector_uadd_sat
vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"
    .size	vector_uadd_sat, 182

    .type	vector_usub_sat,@object         # @vector_usub_sat
    .globl	vector_usub_sat
vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"
    .size	vector_usub_sat, 95

    .type	vector_sadd_delta,@object       # @vector_sadd_delta
    .globl	vector_sadd_delta
vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"
    .size	vector_sadd_delta, 85

    .type	vector_ssub_delta,@object       # @vector_ssub_delta
    .globl	vector_ssub_delta
vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"
    .size	vector_ssub_delta, 83

    .type	vector_signed_sat,@object       # @vector_signed_sat
    .globl	vector_signed_sat
vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"
    .size	vector_signed_sat, 223

    .section	".note.GNU-stack","",@progbits
