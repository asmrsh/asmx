    .file	"<stdin>"
    .text
    .globl	asmx_type                       # -- Begin function asmx_type
    .p2align	1
    .type	asmx_type,@function
asmx_type:                              # @asmx_type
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
    lgrl	%r11, signature_types@GOT
    lgr	%r12, %r2
    lghi	%r13, 1
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_4
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    cli	8(%r11), 0
    la	%r11, 8(%r11)
    la	%r13, 1(%r13)
    jlh	.LBB0_1
# %bb.3:
    lghi	%r13, 0
.LBB0_4:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_type, .Lfunc_end0-asmx_type
    .cfi_endproc
                                        # -- End function
    .globl	asmx_type_name                  # -- Begin function asmx_type_name
    .p2align	1
    .type	asmx_type_name,@function
asmx_type_name:                         # @asmx_type_name
# %bb.0:                                # %entry
    lgr	%r0, %r2
    aghi	%r0, -1
    lghi	%r2, 0
    clgibh	%r0, 17, 0(%r14)
.LBB1_1:                                # %entry
    sllg	%r2, %r0, 3
    larl	%r1, signature_types@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end1:
    .size	asmx_type_name, .Lfunc_end1-asmx_type_name
                                        # -- End function
    .globl	asmx_is_identifier              # -- Begin function asmx_is_identifier
    .p2align	1
    .type	asmx_is_identifier,@function
asmx_is_identifier:                     # @asmx_is_identifier
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    llgc	%r2, 0(%r2)
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 2
    lghi	%r2, 0
    je	.LBB2_5
# %bb.1:                                # %bb.scan.preheader
    la	%r13, 1(%r13)
.LBB2_2:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r13)
    cije	%r0, 0, .LBB2_6
# %bb.3:                                # %next.51
                                        #   in Loop: Header=BB2_2 Depth=1
    llgfr	%r2, %r0
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    la	%r13, 1(%r13)
    jne	.LBB2_2
# %bb.4:
    lghi	%r2, 0
.LBB2_5:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB2_6:
    lghi	%r2, 1
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_is_identifier, .Lfunc_end2-asmx_is_identifier
    .cfi_endproc
                                        # -- End function
    .globl	native_signature_skip           # -- Begin function native_signature_skip
    .p2align	1
    .type	native_signature_skip,@function
native_signature_skip:                  # @native_signature_skip
# %bb.0:                                # %entry
    j	.LBB3_2
.LBB3_1:                                # %next.74.3
                                        #   in Loop: Header=BB3_2 Depth=1
    la	%r2, 4(%r2)
.LBB3_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB3_7
.LBB3_3:                                # %next.74
                                        #   in Loop: Header=BB3_2 Depth=1
    llc	%r0, 1(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB3_8
.LBB3_4:                                # %next.74.1
                                        #   in Loop: Header=BB3_2 Depth=1
    llc	%r0, 2(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB3_9
.LBB3_5:                                # %next.74.2
                                        #   in Loop: Header=BB3_2 Depth=1
    llc	%r0, 3(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijl	%r1, 5, .LBB3_1
# %bb.6:                                # %next.74.2
                                        #   in Loop: Header=BB3_2 Depth=1
    cije	%r0, 32, .LBB3_1
    j	.LBB3_12
.LBB3_7:                                # %bb.next
                                        #   in Loop: Header=BB3_2 Depth=1
    cije	%r0, 32, .LBB3_3
    j	.LBB3_13
.LBB3_8:                                # %next.74
                                        #   in Loop: Header=BB3_2 Depth=1
    cije	%r0, 32, .LBB3_4
    j	.LBB3_11
.LBB3_9:                                # %next.74.1
                                        #   in Loop: Header=BB3_2 Depth=1
    cije	%r0, 32, .LBB3_5
# %bb.10:                               # %next.74.1.bb.donesplit_crit_edge
    la	%r2, 2(%r2)
    br	%r14
.LBB3_11:                               # %bb.donesplitsplitsplit
    la	%r2, 1(%r2)
    br	%r14
.LBB3_12:                               # %next.74.2.bb.done_crit_edge
    la	%r2, 3(%r2)
.LBB3_13:                               # %bb.done
    br	%r14
.Lfunc_end3:
    .size	native_signature_skip, .Lfunc_end3-native_signature_skip
                                        # -- End function
    .globl	native_signature_word           # -- Begin function native_signature_word
    .p2align	1
    .type	native_signature_word,@function
native_signature_word:                  # @native_signature_word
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
    lb	%r11, 0(%r2)
    llgcr	%r2, %r11
    lgr	%r12, %r3
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_9
# %bb.1:                                # %next.90.preheader
    stc	%r11, 0(%r12)
    lb	%r11, 1(%r13)
    llgcr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_10
# %bb.2:                                # %next.90.1
    stc	%r11, 1(%r12)
    lb	%r11, 2(%r13)
    llgcr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_11
# %bb.3:                                # %next.90.2
    stc	%r11, 2(%r12)
    lb	%r11, 3(%r13)
    llgcr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_12
# %bb.4:                                # %next.90.3
    stc	%r11, 3(%r12)
    lb	%r11, 4(%r13)
    llgcr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_13
# %bb.5:                                # %next.90.4
    stc	%r11, 4(%r12)
    lb	%r11, 5(%r13)
    llgcr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_14
# %bb.6:                                # %next.90.5
    stc	%r11, 5(%r12)
    lb	%r11, 6(%r13)
    llgcr	%r2, %r11
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    je	.LBB4_15
# %bb.7:                                # %next.90.6
    stc	%r11, 6(%r12)
    llgc	%r2, 7(%r13)
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    lghi	%r2, 0
    jne	.LBB4_17
# %bb.8:
    la	%r13, 7(%r13)
    lghi	%r1, 7
    j	.LBB4_16
.LBB4_9:
    lghi	%r1, 0
    j	.LBB4_16
.LBB4_10:
    la	%r13, 1(%r13)
    lghi	%r1, 1
    j	.LBB4_16
.LBB4_11:
    la	%r13, 2(%r13)
    lghi	%r1, 2
    j	.LBB4_16
.LBB4_12:
    la	%r13, 3(%r13)
    lghi	%r1, 3
    j	.LBB4_16
.LBB4_13:
    la	%r13, 4(%r13)
    lghi	%r1, 4
    j	.LBB4_16
.LBB4_14:
    la	%r13, 5(%r13)
    lghi	%r1, 5
    j	.LBB4_16
.LBB4_15:
    la	%r13, 6(%r13)
    lghi	%r1, 6
.LBB4_16:                               # %bb.done
    lhi	%r0, 0
    stc	%r0, 0(%r12,%r1)
    lgr	%r2, %r13
.LBB4_17:                               # %common.ret
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end4:
    .size	native_signature_word, .Lfunc_end4-native_signature_word
    .cfi_endproc
                                        # -- End function
    .globl	asmx_parse_native_contract      # -- Begin function asmx_parse_native_contract
    .p2align	1
    .type	asmx_parse_native_contract,@function
asmx_parse_native_contract:             # @asmx_parse_native_contract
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
    lgr	%r13, %r3
    j	.LBB5_2
.LBB5_1:                                # %next.74.i.3
                                        #   in Loop: Header=BB5_2 Depth=1
    la	%r2, 4(%r2)
.LBB5_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_7
.LBB5_3:                                # %next.74.i
                                        #   in Loop: Header=BB5_2 Depth=1
    llc	%r0, 1(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_8
.LBB5_4:                                # %next.74.i.1
                                        #   in Loop: Header=BB5_2 Depth=1
    llc	%r0, 2(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_9
.LBB5_5:                                # %next.74.i.2
                                        #   in Loop: Header=BB5_2 Depth=1
    llc	%r0, 3(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijl	%r1, 5, .LBB5_1
# %bb.6:                                # %next.74.i.2
                                        #   in Loop: Header=BB5_2 Depth=1
    cije	%r0, 32, .LBB5_1
    j	.LBB5_12
.LBB5_7:                                # %bb.next.i
                                        #   in Loop: Header=BB5_2 Depth=1
    cije	%r0, 32, .LBB5_3
    j	.LBB5_13
.LBB5_8:                                # %next.74.i
                                        #   in Loop: Header=BB5_2 Depth=1
    cije	%r0, 32, .LBB5_4
    j	.LBB5_11
.LBB5_9:                                # %next.74.i.1
                                        #   in Loop: Header=BB5_2 Depth=1
    cije	%r0, 32, .LBB5_5
# %bb.10:                               # %next.74.i.1.native_signature_skip.exitsplit_crit_edge
    la	%r2, 2(%r2)
    j	.LBB5_13
.LBB5_11:                               # %native_signature_skip.exitsplitsplitsplit
    la	%r2, 1(%r2)
    j	.LBB5_13
.LBB5_12:                               # %next.74.i.2.native_signature_skip.exit_crit_edge
    la	%r2, 3(%r2)
.LBB5_13:                               # %native_signature_skip.exit
    lgr	%r3, %r11
    brasl	%r14, native_signature_word@PLT
    lghi	%r12, 0
    cgije	%r2, 0, .LBB5_64
# %bb.14:                               # %next.5.i.preheader
    lgr	%r10, %r2
    lgrl	%r9, signature_types@GOT
    lghi	%r8, 1
.LBB5_15:                               # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_17
# %bb.16:                               # %next.12.i
                                        #   in Loop: Header=BB5_15 Depth=1
    cli	8(%r9), 0
    la	%r9, 8(%r9)
    la	%r8, 1(%r8)
    jlh	.LBB5_15
    j	.LBB5_64
.LBB5_17:                               # %asmx_type.exit
    cgije	%r8, 0, .LBB5_64
# %bb.18:                               # %next.127
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 16(%r13)
    srl	%r8, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r8, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    j	.LBB5_20
.LBB5_19:                               # %next.74.i37.3
                                        #   in Loop: Header=BB5_20 Depth=1
    la	%r10, 4(%r10)
.LBB5_20:                               # %bb.next.i32
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r10)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_25
.LBB5_21:                               # %next.74.i37
                                        #   in Loop: Header=BB5_20 Depth=1
    llc	%r0, 1(%r10)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_26
.LBB5_22:                               # %next.74.i37.1
                                        #   in Loop: Header=BB5_20 Depth=1
    llc	%r0, 2(%r10)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_27
.LBB5_23:                               # %next.74.i37.2
                                        #   in Loop: Header=BB5_20 Depth=1
    llc	%r0, 3(%r10)
    lr	%r1, %r0
    ahi	%r1, -9
    clijl	%r1, 5, .LBB5_19
# %bb.24:                               # %next.74.i37.2
                                        #   in Loop: Header=BB5_20 Depth=1
    cije	%r0, 32, .LBB5_19
    j	.LBB5_33
.LBB5_25:                               # %bb.next.i32
                                        #   in Loop: Header=BB5_20 Depth=1
    cije	%r0, 32, .LBB5_21
    j	.LBB5_30
.LBB5_26:                               # %next.74.i37
                                        #   in Loop: Header=BB5_20 Depth=1
    cije	%r0, 32, .LBB5_22
    j	.LBB5_31
.LBB5_27:                               # %next.74.i37.1
                                        #   in Loop: Header=BB5_20 Depth=1
    cije	%r0, 32, .LBB5_23
# %bb.28:                               # %next.74.i37.1
    cijlh	%r0, 40, .LBB5_64
# %bb.29:                               # %next.74.i37.1.bb.next.i40.preheadersplit_crit_edge
    la	%r10, 2(%r10)
    j	.LBB5_35
.LBB5_30:                               # %bb.next.i32
    cije	%r0, 40, .LBB5_35
    j	.LBB5_64
.LBB5_31:                               # %next.74.i37
    cijlh	%r0, 40, .LBB5_64
# %bb.32:                               # %bb.next.i40.preheadersplitsplitsplit
    la	%r10, 1(%r10)
    j	.LBB5_35
.LBB5_33:                               # %next.74.i37.2
    cijlh	%r0, 40, .LBB5_64
# %bb.34:                               # %next.74.i37.2.bb.next.i40.preheader_crit_edge
    la	%r10, 3(%r10)
.LBB5_35:                               # %bb.next.i40.preheader
    la	%r2, 4(%r10)
    j	.LBB5_37
.LBB5_36:                               # %bb.next.i40.backedge.3
                                        #   in Loop: Header=BB5_37 Depth=1
    la	%r2, 4(%r2)
.LBB5_37:                               # %bb.next.i40
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, -3(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_42
.LBB5_38:                               # %bb.next.i40.backedge
                                        #   in Loop: Header=BB5_37 Depth=1
    llc	%r0, -2(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_43
.LBB5_39:                               # %bb.next.i40.backedge.1
                                        #   in Loop: Header=BB5_37 Depth=1
    llc	%r0, -1(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_44
.LBB5_40:                               # %bb.next.i40.backedge.2
                                        #   in Loop: Header=BB5_37 Depth=1
    llc	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijl	%r1, 5, .LBB5_36
# %bb.41:                               # %bb.next.i40.backedge.2
                                        #   in Loop: Header=BB5_37 Depth=1
    cije	%r0, 32, .LBB5_36
    j	.LBB5_46
.LBB5_42:                               # %bb.next.i40
                                        #   in Loop: Header=BB5_37 Depth=1
    cije	%r0, 32, .LBB5_38
    j	.LBB5_48
.LBB5_43:                               # %bb.next.i40.backedge
                                        #   in Loop: Header=BB5_37 Depth=1
    cije	%r0, 32, .LBB5_39
    j	.LBB5_50
.LBB5_44:                               # %bb.next.i40.backedge.1
                                        #   in Loop: Header=BB5_37 Depth=1
    cije	%r0, 32, .LBB5_40
# %bb.45:                               # %bb.next.i40.backedge.1
    aghi	%r2, -1
.LBB5_46:                               # %bb.next.i40.backedge.1
    cije	%r0, 41, .LBB5_51
# %bb.47:                               # %bb.next.i40.backedge.2.bb.parameter.preheader_crit_edge
    lghi	%r9, 0
    j	.LBB5_66
.LBB5_48:                               # %bb.next.i40
    aghi	%r2, -3
    cije	%r0, 41, .LBB5_51
# %bb.49:                               # %bb.parameter.preheadersplitsplitsplit
    lghi	%r9, 0
    j	.LBB5_66
.LBB5_50:                               # %bb.next.i40.backedge
    aghi	%r2, -2
    cijlh	%r0, 41, .LBB5_65
.LBB5_51:                               # %bb.next.i40.backedge.2.bb.close.loopexit162_crit_edge
    lghi	%r9, 0
.LBB5_52:                               # %bb.close
    la	%r1, 4(%r2)
    j	.LBB5_54
.LBB5_53:                               # %bb.next.i78.backedge.3
                                        #   in Loop: Header=BB5_54 Depth=1
    la	%r1, 4(%r1)
.LBB5_54:                               # %bb.next.i78
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, -3(%r1)
    lr	%r2, %r0
    ahi	%r2, -9
    clijhe	%r2, 5, .LBB5_59
.LBB5_55:                               # %bb.next.i78.backedge
                                        #   in Loop: Header=BB5_54 Depth=1
    llc	%r0, -2(%r1)
    lr	%r2, %r0
    ahi	%r2, -9
    clijhe	%r2, 5, .LBB5_60
.LBB5_56:                               # %bb.next.i78.backedge.1
                                        #   in Loop: Header=BB5_54 Depth=1
    llc	%r0, -1(%r1)
    lr	%r2, %r0
    ahi	%r2, -9
    clijhe	%r2, 5, .LBB5_61
.LBB5_57:                               # %bb.next.i78.backedge.2
                                        #   in Loop: Header=BB5_54 Depth=1
    llc	%r0, 0(%r1)
    lr	%r2, %r0
    ahi	%r2, -9
    clijl	%r2, 5, .LBB5_53
# %bb.58:                               # %bb.next.i78.backedge.2
                                        #   in Loop: Header=BB5_54 Depth=1
    cije	%r0, 32, .LBB5_53
    j	.LBB5_62
.LBB5_59:                               # %bb.next.i78
                                        #   in Loop: Header=BB5_54 Depth=1
    cije	%r0, 32, .LBB5_55
    j	.LBB5_62
.LBB5_60:                               # %bb.next.i78.backedge
                                        #   in Loop: Header=BB5_54 Depth=1
    cije	%r0, 32, .LBB5_56
    j	.LBB5_62
.LBB5_61:                               # %bb.next.i78.backedge.1
                                        #   in Loop: Header=BB5_54 Depth=1
    cije	%r0, 32, .LBB5_57
.LBB5_62:                               # %bb.next.i78
    cijlh	%r0, 0, .LBB5_64
# %bb.63:                               # %next.205
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stc	%r9, 0(%r13)
    srl	%r9, 24
    stc	%r5, 7(%r13)
    stc	%r4, 6(%r13)
    stc	%r3, 5(%r13)
    stc	%r2, 4(%r13)
    stc	%r9, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    lghi	%r12, 1
.LBB5_64:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB5_65:                               # %bb.next.i40.backedge.bb.parameter.preheadersplitsplit_crit_edge
    lghi	%r9, 0
.LBB5_66:                               # %next.154
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_68 Depth 2
                                        #     Child Loop BB5_74 Depth 2
    lgr	%r3, %r11
    brasl	%r14, native_signature_word@PLT
    cgije	%r2, 0, .LBB5_64
# %bb.67:                               # %next.5.i48.preheader
                                        #   in Loop: Header=BB5_66 Depth=1
    lgr	%r8, %r2
    lgrl	%r10, signature_types@GOT
    lghi	%r7, 1
.LBB5_68:                               # %next.5.i48
                                        #   Parent Loop BB5_66 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_70
# %bb.69:                               # %next.12.i54
                                        #   in Loop: Header=BB5_68 Depth=2
    cli	8(%r10), 0
    la	%r10, 8(%r10)
    la	%r7, 1(%r7)
    jlh	.LBB5_68
    j	.LBB5_64
.LBB5_70:                               # %asmx_type.exit61
                                        #   in Loop: Header=BB5_66 Depth=1
    cgije	%r7, 0, .LBB5_64
# %bb.71:                               # %asmx_type.exit61
                                        #   in Loop: Header=BB5_66 Depth=1
    cgije	%r7, 6, .LBB5_64
# %bb.72:                               # %next.170
                                        #   in Loop: Header=BB5_66 Depth=1
    stc	%r7, 24(%r9,%r13)
    la	%r9, 1(%r9)
    lgr	%r2, %r8
    j	.LBB5_74
.LBB5_73:                               # %next.74.i67.3
                                        #   in Loop: Header=BB5_74 Depth=2
    la	%r2, 4(%r2)
.LBB5_74:                               # %bb.next.i62
                                        #   Parent Loop BB5_66 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    llc	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_79
.LBB5_75:                               # %next.74.i67
                                        #   in Loop: Header=BB5_74 Depth=2
    llc	%r0, 1(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_80
.LBB5_76:                               # %next.74.i67.1
                                        #   in Loop: Header=BB5_74 Depth=2
    llc	%r0, 2(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_81
.LBB5_77:                               # %next.74.i67.2
                                        #   in Loop: Header=BB5_74 Depth=2
    llc	%r0, 3(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijl	%r1, 5, .LBB5_73
# %bb.78:                               # %next.74.i67.2
                                        #   in Loop: Header=BB5_74 Depth=2
    cije	%r0, 32, .LBB5_73
    j	.LBB5_90
.LBB5_79:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_74 Depth=2
    cije	%r0, 32, .LBB5_75
    j	.LBB5_85
.LBB5_80:                               # %next.74.i67
                                        #   in Loop: Header=BB5_74 Depth=2
    cije	%r0, 32, .LBB5_76
    j	.LBB5_87
.LBB5_81:                               # %next.74.i67.1
                                        #   in Loop: Header=BB5_74 Depth=2
    cije	%r0, 32, .LBB5_77
# %bb.82:                               # %next.74.i67.1
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 41, .LBB5_107
# %bb.83:                               # %next.74.i67.1
                                        #   in Loop: Header=BB5_66 Depth=1
    cijlh	%r0, 44, .LBB5_64
# %bb.84:                               # %next.74.i67.1.bb.next.i70.preheadersplitsplit_crit_edge
                                        #   in Loop: Header=BB5_66 Depth=1
    la	%r1, 2(%r2)
    la	%r2, 4(%r1)
    j	.LBB5_98
.LBB5_85:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 41, .LBB5_52
# %bb.86:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 44, .LBB5_97
    j	.LBB5_64
.LBB5_87:                               # %next.74.i67
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 41, .LBB5_106
# %bb.88:                               # %next.74.i67
                                        #   in Loop: Header=BB5_66 Depth=1
    cijlh	%r0, 44, .LBB5_64
# %bb.89:                               # %bb.next.i70.preheadersplitsplitsplit
                                        #   in Loop: Header=BB5_66 Depth=1
    la	%r1, 1(%r2)
    la	%r2, 4(%r1)
    j	.LBB5_98
.LBB5_90:                               # %next.74.i67.2
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 41, .LBB5_108
# %bb.91:                               # %next.74.i67.2
                                        #   in Loop: Header=BB5_66 Depth=1
    cijlh	%r0, 44, .LBB5_64
# %bb.92:                               # %next.74.i67.2.bb.next.i70.preheadersplit_crit_edge
                                        #   in Loop: Header=BB5_66 Depth=1
    la	%r1, 3(%r2)
    la	%r2, 4(%r1)
    j	.LBB5_98
.LBB5_93:                               # %bb.parameter.loopexitsplitsplitsplit
                                        #   in Loop: Header=BB5_66 Depth=1
    aghi	%r2, -3
    j	.LBB5_96
.LBB5_94:                               # %bb.next.i70.backedge.bb.parameter.loopexitsplitsplit_crit_edge
                                        #   in Loop: Header=BB5_66 Depth=1
    aghi	%r2, -2
    j	.LBB5_96
.LBB5_95:                               # %bb.next.i70.backedge.1.bb.parameter.loopexitsplit_crit_edge
                                        #   in Loop: Header=BB5_66 Depth=1
    aghi	%r2, -1
.LBB5_96:                               # %bb.parameter.loopexit
                                        #   in Loop: Header=BB5_66 Depth=1
    cgijlh	%r9, 8, .LBB5_66
    j	.LBB5_64
.LBB5_97:                               # %bb.next.i62.bb.next.i70.preheader_crit_edge
                                        #   in Loop: Header=BB5_66 Depth=1
    la	%r2, 4(%r2)
.LBB5_98:                               # %bb.next.i70
                                        #   in Loop: Header=BB5_66 Depth=1
    llc	%r0, -3(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_103
.LBB5_99:                               # %bb.next.i70.backedge
                                        #   in Loop: Header=BB5_66 Depth=1
    llc	%r0, -2(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_104
.LBB5_100:                              # %bb.next.i70.backedge.1
                                        #   in Loop: Header=BB5_66 Depth=1
    llc	%r0, -1(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijhe	%r1, 5, .LBB5_105
.LBB5_101:                              # %bb.next.i70.backedge.2
                                        #   in Loop: Header=BB5_66 Depth=1
    llc	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -9
    clijl	%r1, 5, .LBB5_97
# %bb.102:                              # %bb.next.i70.backedge.2
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 32, .LBB5_97
    j	.LBB5_96
.LBB5_103:                              # %bb.next.i70
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 32, .LBB5_99
    j	.LBB5_93
.LBB5_104:                              # %bb.next.i70.backedge
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 32, .LBB5_100
    j	.LBB5_94
.LBB5_105:                              # %bb.next.i70.backedge.1
                                        #   in Loop: Header=BB5_66 Depth=1
    cije	%r0, 32, .LBB5_101
    j	.LBB5_95
.LBB5_106:                              # %bb.close.loopexitsplitsplitsplit
    la	%r2, 1(%r2)
    j	.LBB5_52
.LBB5_107:                              # %next.74.i67.1.bb.close.loopexitsplitsplit_crit_edge
    la	%r2, 2(%r2)
    j	.LBB5_52
.LBB5_108:                              # %next.74.i67.2.bb.close.loopexitsplit_crit_edge
    la	%r2, 3(%r2)
    j	.LBB5_52
.Lfunc_end5:
    .size	asmx_parse_native_contract, .Lfunc_end5-asmx_parse_native_contract
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_word_contract       # -- Begin function asmx_native_word_contract
    .p2align	1
    .type	asmx_native_word_contract,@function
asmx_native_word_contract:              # @asmx_native_word_contract
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    lrvg	%r4, 16(%r2)
    cgije	%r4, 0, .LBB6_59
# %bb.1:                                # %next.216
    lgr	%r1, %r2
    cgije	%r3, 11, .LBB6_15
# %bb.2:                                # %next.216
    cgijlh	%r3, 16, .LBB6_31
# %bb.3:                                # %bb.sparc_result
    lghi	%r2, 0
    clgijh	%r4, 6, .LBB6_48
# %bb.4:                                # %next.347
    lrvg	%r3, 0(%r1)
    clgijh	%r3, 6, .LBB6_48
# %bb.5:                                # %bb.sparc_parameter.preheader
    cgije	%r3, 0, .LBB6_59
# %bb.6:                                # %next.358.preheader
    lay	%r0, -3(%r3)
    lay	%r4, -2(%r3)
    lay	%r5, -1(%r3)
    lghi	%r14, 0
.LBB6_7:                                # %next.358
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r13, %r1
    agr	%r13, %r14
    cli	24(%r13), 6
    jhe	.LBB6_48
# %bb.8:                                # %bb.sparc_parameter
                                        #   in Loop: Header=BB6_7 Depth=1
    cgrje	%r5, %r14, .LBB6_59
# %bb.9:                                # %next.358.1
                                        #   in Loop: Header=BB6_7 Depth=1
    cli	25(%r13), 5
    jh	.LBB6_48
# %bb.10:                               # %bb.sparc_parameter.1
                                        #   in Loop: Header=BB6_7 Depth=1
    cgrje	%r4, %r14, .LBB6_59
# %bb.11:                               # %next.358.2
                                        #   in Loop: Header=BB6_7 Depth=1
    cli	26(%r13), 5
    jh	.LBB6_48
# %bb.12:                               # %bb.sparc_parameter.2
                                        #   in Loop: Header=BB6_7 Depth=1
    cgrje	%r0, %r14, .LBB6_59
# %bb.13:                               # %next.358.3
                                        #   in Loop: Header=BB6_7 Depth=1
    cli	27(%r13), 5
    jh	.LBB6_48
# %bb.14:                               # %bb.sparc_parameter.3
                                        #   in Loop: Header=BB6_7 Depth=1
    la	%r14, 4(%r14)
    cgrjlh	%r3, %r14, .LBB6_7
    j	.LBB6_59
.LBB6_15:                               # %bb.rv32_result
    lghi	%r2, 0
    clgijh	%r4, 6, .LBB6_48
# %bb.16:                               # %bb.rv32_result
    lghi	%r0, 1
    sllg	%r0, %r0, 0(%r4)
    tmll	%r0, 70
    je	.LBB6_48
# %bb.17:                               # %next.276
    lrvg	%r3, 0(%r1)
    cgije	%r3, 0, .LBB6_59
# %bb.18:                               # %next.283.preheader
    lay	%r0, -3(%r3)
    lay	%r4, -2(%r3)
    lay	%r5, -1(%r3)
    lghi	%r14, 0
    lghi	%r13, 0
.LBB6_19:                               # %next.283
                                        # =>This Inner Loop Header: Depth=1
    llc	%r12, 24(%r14,%r1)
    cijh	%r12, 3, .LBB6_48
# %bb.20:                               # %next.292
                                        #   in Loop: Header=BB6_19 Depth=1
    chi	%r12, 1
    ipm	%r12
    afi	%r12, -268435456
    risbg	%r12, %r12, 63, 191, 33
    la	%r13, 1(%r12,%r13)
    clgijh	%r13, 8, .LBB6_48
# %bb.21:                               # %bb.rv32_parameter
                                        #   in Loop: Header=BB6_19 Depth=1
    cgrje	%r5, %r14, .LBB6_59
# %bb.22:                               # %next.283.1
                                        #   in Loop: Header=BB6_19 Depth=1
    llc	%r12, 25(%r14,%r1)
    cijh	%r12, 3, .LBB6_48
# %bb.23:                               # %next.292.1
                                        #   in Loop: Header=BB6_19 Depth=1
    chi	%r12, 1
    ipm	%r12
    afi	%r12, -268435456
    risbg	%r12, %r12, 63, 191, 33
    la	%r13, 1(%r12,%r13)
    clgijh	%r13, 8, .LBB6_48
# %bb.24:                               # %bb.rv32_parameter.1
                                        #   in Loop: Header=BB6_19 Depth=1
    cgrje	%r4, %r14, .LBB6_59
# %bb.25:                               # %next.283.2
                                        #   in Loop: Header=BB6_19 Depth=1
    llc	%r12, 26(%r14,%r1)
    cijh	%r12, 3, .LBB6_48
# %bb.26:                               # %next.292.2
                                        #   in Loop: Header=BB6_19 Depth=1
    chi	%r12, 1
    ipm	%r12
    afi	%r12, -268435456
    risbg	%r12, %r12, 63, 191, 33
    la	%r13, 1(%r12,%r13)
    clgijh	%r13, 8, .LBB6_48
# %bb.27:                               # %bb.rv32_parameter.2
                                        #   in Loop: Header=BB6_19 Depth=1
    cgrje	%r0, %r14, .LBB6_59
# %bb.28:                               # %next.283.3
                                        #   in Loop: Header=BB6_19 Depth=1
    llc	%r12, 27(%r14,%r1)
    cijh	%r12, 3, .LBB6_48
# %bb.29:                               # %next.292.3
                                        #   in Loop: Header=BB6_19 Depth=1
    chi	%r12, 1
    ipm	%r12
    afi	%r12, -268435456
    risbg	%r12, %r12, 63, 191, 33
    la	%r13, 1(%r12,%r13)
    clgijh	%r13, 8, .LBB6_48
# %bb.30:                               # %bb.rv32_parameter.3
                                        #   in Loop: Header=BB6_19 Depth=1
    la	%r14, 4(%r14)
    cgrjlh	%r3, %r14, .LBB6_19
    j	.LBB6_59
.LBB6_31:                               # %next.224
    risbg	%r0, %r3, 0, 190, 0
    cgijlh	%r0, 14, .LBB6_42
# %bb.32:                               # %bb.o32_result
    nill	%r4, 65531
    lghi	%r2, 0
    cgijlh	%r4, 2, .LBB6_48
# %bb.33:                               # %next.314
    lrvg	%r0, 0(%r1)
    clgijh	%r0, 4, .LBB6_48
# %bb.34:                               # %bb.o32_parameter.preheader
    cgije	%r0, 0, .LBB6_59
# %bb.35:                               # %next.325
    llc	%r3, 24(%r1)
    nilf	%r3, 254
    cijlh	%r3, 2, .LBB6_48
# %bb.36:                               # %bb.o32_parameter
    cgije	%r0, 1, .LBB6_59
# %bb.37:                               # %next.325.1
    llc	%r3, 25(%r1)
    nilf	%r3, 254
    cijlh	%r3, 2, .LBB6_48
# %bb.38:                               # %bb.o32_parameter.1
    cgije	%r0, 2, .LBB6_59
# %bb.39:                               # %next.325.2
    llc	%r3, 26(%r1)
    nilf	%r3, 254
    cijlh	%r3, 2, .LBB6_48
# %bb.40:                               # %bb.o32_parameter.2
    lghi	%r2, 1
    cgije	%r0, 3, .LBB6_48
# %bb.41:                               # %next.325.3
    llc	%r0, 27(%r1)
    nilf	%r0, 254
    chi	%r0, 2
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.LBB6_42:                               # %next.230
    lghi	%r2, 0
    clgijh	%r3, 3, .LBB6_48
# %bb.43:                               # %next.234
    lghi	%r5, 12
    cgije	%r3, 2, .LBB6_45
# %bb.44:                               # %next.234
    lghi	%r5, 6
.LBB6_45:                               # %next.234
    lghi	%r0, 18
    cgije	%r3, 1, .LBB6_47
# %bb.46:                               # %next.234
    lgr	%r0, %r5
.LBB6_47:                               # %next.234
    clgrjle	%r4, %r0, .LBB6_49
.LBB6_48:                               # %common.ret
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.LBB6_49:                               # %next.248
    lrvg	%r3, 0(%r1)
    cgije	%r3, 0, .LBB6_59
# %bb.50:                               # %next.255.preheader
    lay	%r4, -3(%r3)
    lay	%r5, -2(%r3)
    lay	%r14, -1(%r3)
    lghi	%r13, 0
.LBB6_51:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    llc	%r12, 24(%r13,%r1)
    crjh	%r12, %r0, .LBB6_48
# %bb.52:                               # %bb.parameter
                                        #   in Loop: Header=BB6_51 Depth=1
    cgrje	%r14, %r13, .LBB6_59
# %bb.53:                               # %next.255.1
                                        #   in Loop: Header=BB6_51 Depth=1
    llc	%r12, 25(%r13,%r1)
    crjh	%r12, %r0, .LBB6_48
# %bb.54:                               # %bb.parameter.1
                                        #   in Loop: Header=BB6_51 Depth=1
    cgrje	%r5, %r13, .LBB6_59
# %bb.55:                               # %next.255.2
                                        #   in Loop: Header=BB6_51 Depth=1
    llc	%r12, 26(%r13,%r1)
    crjh	%r12, %r0, .LBB6_48
# %bb.56:                               # %bb.parameter.2
                                        #   in Loop: Header=BB6_51 Depth=1
    cgrje	%r4, %r13, .LBB6_59
# %bb.57:                               # %next.255.3
                                        #   in Loop: Header=BB6_51 Depth=1
    llc	%r12, 27(%r13,%r1)
    crjh	%r12, %r0, .LBB6_48
# %bb.58:                               # %bb.parameter.3
                                        #   in Loop: Header=BB6_51 Depth=1
    la	%r13, 4(%r13)
    cgrjlh	%r3, %r13, .LBB6_51
.LBB6_59:
    lghi	%r2, 1
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_native_word_contract, .Lfunc_end6-asmx_native_word_contract
                                        # -- End function
    .globl	asmx_native_extern_line         # -- Begin function asmx_native_extern_line
    .p2align	1
    .type	asmx_native_extern_line,@function
asmx_native_extern_line:                # @asmx_native_extern_line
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
    lgrl	%r0, native_extern_open@GOT
    lgr	%r10, %r4
    la	%r5, 40(%r4)
    lgr	%r13, %r3
    lgr	%r3, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lrvg	%r8, 0(%r10)
    lrvg	%r9, 16(%r10)
    cgije	%r8, 0, .LBB7_5
# %bb.1:                                # %bb.type.peel
    cgije	%r9, 0, .LBB7_3
# %bb.2:                                # %next.409.peel
    llgc	%r0, 24(%r10)
    sllg	%r5, %r0, 3
    aghi	%r5, -8
    j	.LBB7_4
.LBB7_3:
    lghi	%r5, 0
.LBB7_4:                                # %bb.render.peel
    larl	%r1, signature_types@GOT
    ag	%r5, 0(%r1)
    lgrl	%r3, native_extern_parameter@GOT
    mvghi	0(%r13), 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cgijlh	%r8, 1, .LBB7_8
.LBB7_5:                                # %bb.finish
    slgfi	%r9, 1
    lghi	%r0, 0
    jle	.LBB7_7
# %bb.6:                                # %bb.finish
    lgr	%r0, %r9
.LBB7_7:                                # %bb.finish
    sllg	%r5, %r0, 3
    larl	%r1, signature_types@GOT
    ag	%r5, 0(%r1)
    lgrl	%r3, native_extern_end@GOT
    lgr	%r4, %r13
    lmg	%r6, %r15, 208(%r15)
    jg	asmx_render@PLT
.LBB7_8:                                # %bb.type.preheader
    lgrl	%r11, native_extern_parameter@GOT
    la	%r6, 25(%r10)
    lghi	%r7, 1
    j	.LBB7_10
.LBB7_9:                                # %bb.render
                                        #   in Loop: Header=BB7_10 Depth=1
    larl	%r1, signature_types@GOT
    ag	%r10, 0(%r1)
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r3, %r7, 32
    srlg	%r4, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    stc	%r7, 0(%r13)
    lr	%r12, %r7
    srl	%r12, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r12, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    la	%r7, 1(%r7)
    la	%r6, 1(%r6)
    cgrje	%r8, %r7, .LBB7_5
.LBB7_10:                               # %bb.type
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r5, 0
    lghi	%r10, 0
    lgrl	%r3, native_extern_comma@GOT
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cgije	%r9, 0, .LBB7_9
# %bb.11:                               # %next.409
                                        #   in Loop: Header=BB7_10 Depth=1
    llgc	%r0, 0(%r6)
    sllg	%r10, %r0, 3
    aghi	%r10, -8
    j	.LBB7_9
.Lfunc_end7:
    .size	asmx_native_extern_line, .Lfunc_end7-asmx_native_extern_line
    .cfi_endproc
                                        # -- End function
    .globl	asmx_signature                  # -- Begin function asmx_signature
    .p2align	1
    .type	asmx_signature,@function
asmx_signature:                         # @asmx_signature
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
    aghi	%r15, -248
    .cfi_def_cfa_offset 408
    lghi	%r12, 0
    clgijl	%r3, 4, .LBB8_35
# %bb.1:                                # %next.467
    lgr	%r11, %r3
    stg	%r4, 216(%r15)                  # 8-byte Spill
    lb	%r0, 15(%r2)
    lb	%r1, 14(%r2)
    lb	%r3, 13(%r2)
    lb	%r4, 12(%r2)
    lb	%r13, 9(%r2)
    lb	%r12, 8(%r2)
    lb	%r5, 11(%r2)
    stg	%r2, 208(%r15)                  # 8-byte Spill
    lb	%r14, 10(%r2)
    stg	%r13, 184(%r15)                 # 8-byte Spill
    risbg	%r2, %r13, 48, 183, 8
    stg	%r12, 176(%r15)                 # 8-byte Spill
    llgcr	%r13, %r12
    stg	%r2, 232(%r15)                  # 8-byte Spill
    stg	%r13, 240(%r15)                 # 8-byte Spill
    ogr	%r2, %r13
    stg	%r14, 192(%r15)                 # 8-byte Spill
    risbg	%r14, %r14, 40, 175, 16
    stg	%r5, 200(%r15)                  # 8-byte Spill
    risbg	%r7, %r5, 32, 167, 24
    ogr	%r2, %r7
    stg	%r14, 224(%r15)                 # 8-byte Spill
    ogr	%r2, %r14
    risbg	%r6, %r4, 24, 159, 32
    risbg	%r13, %r3, 16, 151, 40
    lgr	%r8, %r6
    ogr	%r8, %r13
    lr	%r8, %r2
    risbg	%r9, %r1, 8, 143, 48
    sllg	%r12, %r0, 56
    lgr	%r10, %r9
    ogr	%r10, %r12
    ogr	%r10, %r8
    llgc	%r2, 0(%r10)
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 2
    jne	.LBB8_3
.LBB8_2:
    lghi	%r12, 0
    j	.LBB8_35
.LBB8_3:                                # %bb.scan.i.preheader
    sllg	%r11, %r11, 3
    agr	%r12, %r9
    agr	%r12, %r13
    agr	%r12, %r6
    agr	%r12, %r7
    ag	%r12, 224(%r15)                 # 8-byte Folded Reload
    ag	%r12, 232(%r15)                 # 8-byte Folded Reload
    lg	%r1, 240(%r15)                  # 8-byte Reload
    la	%r13, 1(%r1,%r12)
    lghi	%r12, 0
.LBB8_4:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r13)
    cije	%r0, 0, .LBB8_6
# %bb.5:                                # %next.51.i
                                        #   in Loop: Header=BB8_4 Depth=1
    llgfr	%r2, %r0
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    la	%r13, 1(%r13)
    jne	.LBB8_4
    j	.LBB8_35
.LBB8_6:                                # %next.476
    srlg	%r0, %r8, 32
    srlg	%r1, %r8, 40
    srlg	%r2, %r10, 48
    srlg	%r3, %r10, 56
    lg	%r8, 216(%r15)                  # 8-byte Reload
    lg	%r4, 176(%r15)                  # 8-byte Reload
    stc	%r4, 16(%r8)
    lg	%r4, 184(%r15)                  # 8-byte Reload
    stc	%r4, 17(%r8)
    stc	%r3, 23(%r8)
    stc	%r2, 22(%r8)
    stc	%r1, 21(%r8)
    stc	%r0, 20(%r8)
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r0, 18(%r8)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stc	%r0, 19(%r8)
    lg	%r1, 208(%r15)                  # 8-byte Reload
    lrvg	%r2, 16(%r1)
    cli	0(%r2), 40
    jlh	.LBB8_35
# %bb.7:                                # %next.487
    lrvg	%r2, 24(%r1)
    cli	0(%r2), 41
    jlh	.LBB8_11
# %bb.8:
    lghi	%r10, 24
    lghi	%r9, 0
.LBB8_9:                                # %bb.result_type
    la	%r3, 8(%r10)
    lghi	%r2, 1
    cgrjlh	%r3, %r11, .LBB8_32
.LBB8_10:                               # %bb.valid
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 0(%r8)
    srl	%r9, 24
    stc	%r14, 7(%r8)
    stc	%r5, 6(%r8)
    stc	%r4, 5(%r8)
    stc	%r3, 4(%r8)
    stc	%r9, 3(%r8)
    stc	%r1, 2(%r8)
    stc	%r0, 1(%r8)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 8(%r8)
    srl	%r2, 24
    stc	%r14, 15(%r8)
    stc	%r5, 14(%r8)
    stc	%r4, 13(%r8)
    stc	%r3, 12(%r8)
    stc	%r2, 11(%r8)
    stc	%r1, 10(%r8)
    stc	%r0, 9(%r8)
    lghi	%r12, 1
    j	.LBB8_35
.LBB8_11:                               # %bb.parameter.preheader
    lghi	%r12, 0
    clgijl	%r11, 25, .LBB8_35
# %bb.12:                               # %next.501.lr.ph
    lghi	%r14, 24
    lghi	%r9, 0
    stg	%r11, 168(%r15)                 # 8-byte Spill
.LBB8_13:                               # %next.501
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_15 Depth 2
                                        #     Child Loop BB8_18 Depth 2
                                        #     Child Loop BB8_24 Depth 2
    stg	%r9, 240(%r15)                  # 8-byte Spill
    lb	%r0, 7(%r1,%r14)
    lb	%r2, 6(%r1,%r14)
    lb	%r3, 5(%r1,%r14)
    lb	%r4, 4(%r1,%r14)
    lb	%r12, 1(%r1,%r14)
    lb	%r13, 0(%r1,%r14)
    lb	%r5, 3(%r1,%r14)
    stg	%r14, 200(%r15)                 # 8-byte Spill
    lb	%r14, 2(%r1,%r14)
    stg	%r12, 160(%r15)                 # 8-byte Spill
    risbg	%r1, %r12, 48, 183, 8
    stg	%r13, 176(%r15)                 # 8-byte Spill
    llgcr	%r13, %r13
    stg	%r1, 224(%r15)                  # 8-byte Spill
    stg	%r13, 232(%r15)                 # 8-byte Spill
    ogr	%r1, %r13
    stg	%r14, 184(%r15)                 # 8-byte Spill
    risbg	%r10, %r14, 40, 175, 16
    stg	%r5, 192(%r15)                  # 8-byte Spill
    risbg	%r9, %r5, 32, 167, 24
    ogr	%r1, %r9
    ogr	%r1, %r10
    risbg	%r8, %r4, 24, 159, 32
    risbg	%r13, %r3, 16, 151, 40
    lgr	%r7, %r8
    ogr	%r7, %r13
    lr	%r7, %r1
    risbg	%r12, %r2, 8, 143, 48
    sllg	%r6, %r0, 56
    lgr	%r11, %r12
    ogr	%r11, %r6
    ogr	%r11, %r7
    llgc	%r2, 0(%r11)
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 2
    je	.LBB8_2
# %bb.14:                               # %bb.scan.i78.preheader
                                        #   in Loop: Header=BB8_13 Depth=1
    agr	%r6, %r12
    agr	%r6, %r13
    agr	%r6, %r8
    agr	%r6, %r9
    agr	%r6, %r10
    ag	%r6, 224(%r15)                  # 8-byte Folded Reload
    lg	%r1, 232(%r15)                  # 8-byte Reload
    la	%r13, 1(%r1,%r6)
    lg	%r8, 216(%r15)                  # 8-byte Reload
    lg	%r9, 240(%r15)                  # 8-byte Reload
.LBB8_15:                               # %bb.scan.i78
                                        #   Parent Loop BB8_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    llc	%r0, 0(%r13)
    cije	%r0, 0, .LBB8_17
# %bb.16:                               # %next.51.i85
                                        #   in Loop: Header=BB8_15 Depth=2
    llgfr	%r2, %r0
    brasl	%r14, asmx_character_classes@PLT
    tmll	%r2, 3
    la	%r13, 1(%r13)
    jne	.LBB8_15
    j	.LBB8_2
.LBB8_17:                               # %bb.duplicate.preheader
                                        #   in Loop: Header=BB8_13 Depth=1
    ltgr	%r13, %r9
    la	%r12, 24(%r8)
    je	.LBB8_20
.LBB8_18:                               # %next.514
                                        #   Parent Loop BB8_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lrvg	%r3, 0(%r12)
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB8_2
# %bb.19:                               # %bb.duplicate
                                        #   in Loop: Header=BB8_18 Depth=2
    la	%r12, 16(%r12)
    brctg	%r13, .LBB8_18
.LBB8_20:                               # %bb.parameter_type
                                        #   in Loop: Header=BB8_13 Depth=1
    lg	%r3, 200(%r15)                  # 8-byte Reload
    la	%r10, 8(%r3)
    clg	%r10, 168(%r15)                 # 8-byte Folded Reload
    jhe	.LBB8_2
# %bb.21:                               # %next.537
                                        #   in Loop: Header=BB8_13 Depth=1
    lg	%r1, 208(%r15)                  # 8-byte Reload
    lrvg	%r2, 0(%r1,%r10)
    llc	%r0, 0(%r2)
    lghi	%r6, 1
    cijlh	%r0, 58, .LBB8_30
# %bb.22:                               # %next.546
                                        #   in Loop: Header=BB8_13 Depth=1
    la	%r2, 16(%r3)
    clg	%r2, 168(%r15)                  # 8-byte Folded Reload
    jhe	.LBB8_2
# %bb.23:                               # %next.553
                                        #   in Loop: Header=BB8_13 Depth=1
    lrvg	%r10, 0(%r1,%r2)
    lgrl	%r9, signature_types@GOT
.LBB8_24:                               # %next.5.i
                                        #   Parent Loop BB8_13 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lgr	%r2, %r10
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB8_26
# %bb.25:                               # %next.12.i
                                        #   in Loop: Header=BB8_24 Depth=2
    cli	8(%r9), 0
    la	%r9, 8(%r9)
    la	%r6, 1(%r6)
    jlh	.LBB8_24
    j	.LBB8_2
.LBB8_26:                               # %asmx_type.exit
                                        #   in Loop: Header=BB8_13 Depth=1
    lg	%r2, 200(%r15)                  # 8-byte Reload
    cgije	%r6, 0, .LBB8_2
# %bb.27:                               # %asmx_type.exit
                                        #   in Loop: Header=BB8_13 Depth=1
    lg	%r1, 208(%r15)                  # 8-byte Reload
    lg	%r9, 240(%r15)                  # 8-byte Reload
    cgije	%r6, 6, .LBB8_2
# %bb.28:                               # %next.565
                                        #   in Loop: Header=BB8_13 Depth=1
    la	%r10, 24(%r2)
    clg	%r10, 168(%r15)                 # 8-byte Folded Reload
    jhe	.LBB8_2
# %bb.29:                               # %next.572
                                        #   in Loop: Header=BB8_13 Depth=1
    lrvg	%r2, 0(%r1,%r10)
    lb	%r0, 0(%r2)
.LBB8_30:                               # %bb.append
                                        #   in Loop: Header=BB8_13 Depth=1
    sllg	%r2, %r9, 4
    srlg	%r3, %r7, 32
    srlg	%r4, %r7, 40
    srlg	%r5, %r11, 48
    srlg	%r14, %r11, 56
    lg	%r13, 160(%r15)                 # 8-byte Reload
    stc	%r13, 25(%r2,%r8)
    lg	%r13, 176(%r15)                 # 8-byte Reload
    stc	%r13, 24(%r2,%r8)
    stc	%r14, 31(%r2,%r8)
    stc	%r5, 30(%r2,%r8)
    stc	%r4, 29(%r2,%r8)
    stc	%r3, 28(%r2,%r8)
    lg	%r3, 184(%r15)                  # 8-byte Reload
    stc	%r3, 26(%r2,%r8)
    lg	%r3, 192(%r15)                  # 8-byte Reload
    stc	%r3, 27(%r2,%r8)
    lr	%r3, %r6
    srl	%r3, 8
    lr	%r4, %r6
    srl	%r4, 16
    srlg	%r5, %r6, 32
    srlg	%r14, %r6, 40
    srlg	%r13, %r6, 48
    srlg	%r12, %r6, 56
    stc	%r6, 32(%r2,%r8)
    srl	%r6, 24
    stc	%r12, 39(%r2,%r8)
    stc	%r13, 38(%r2,%r8)
    stc	%r14, 37(%r2,%r8)
    stc	%r5, 36(%r2,%r8)
    stc	%r6, 35(%r2,%r8)
    stc	%r4, 34(%r2,%r8)
    stc	%r3, 33(%r2,%r8)
    llcr	%r0, %r0
    la	%r9, 1(%r9)
    cijlh	%r0, 44, .LBB8_36
# %bb.31:                               # %next.601
                                        #   in Loop: Header=BB8_13 Depth=1
    la	%r14, 8(%r10)
    lg	%r11, 168(%r15)                 # 8-byte Reload
    clgrjl	%r14, %r11, .LBB8_13
    j	.LBB8_2
.LBB8_32:                               # %next.610
    la	%r0, 24(%r10)
    lghi	%r12, 0
    cgrjlh	%r0, %r11, .LBB8_35
# %bb.33:                               # %next.617
    lrvg	%r2, 0(%r1,%r3)
    lgrl	%r3, signature_arrow@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB8_35
# %bb.34:                               # %next.628
    lg	%r1, 208(%r15)                  # 8-byte Reload
    lrvg	%r2, 16(%r10,%r1)
    brasl	%r14, asmx_type@PLT
    cgijlh	%r2, 0, .LBB8_10
.LBB8_35:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.LBB8_36:                               # %bb.append
    lghi	%r12, 0
    lg	%r11, 168(%r15)                 # 8-byte Reload
    cije	%r0, 41, .LBB8_9
    j	.LBB8_35
.Lfunc_end8:
    .size	asmx_signature, .Lfunc_end8-asmx_signature
    .cfi_endproc
                                        # -- End function
    .type	signature_types,@object         # @signature_types
    .section	.rodata,"a",@progbits
    .globl	signature_types
signature_types:
    .asciz	"u64\000\000\000\000\000u32\000\000\000\000\000ptr\000\000\000\000\000f32\000\000\000\000\000f64\000\000\000\000\000void\000\000\000\000i8x16\000\000\000i16x8\000\000\000i32x4\000\000\000i64x2\000\000\000f32x4\000\000\000f64x2\000\000\000i8x32\000\000\000i16x16\000\000i32x8\000\000\000i64x4\000\000\000f32x8\000\000\000f64x4\000\000\000\000\000\000\000\000\000\000"
    .size	signature_types, 152

    .type	signature_arrow,@object         # @signature_arrow
    .globl	signature_arrow
signature_arrow:
    .asciz	"->"
    .size	signature_arrow, 3

    .type	native_extern_open,@object      # @native_extern_open
    .globl	native_extern_open
native_extern_open:
    .asciz	".extern #s("
    .size	native_extern_open, 12

    .type	native_extern_comma,@object     # @native_extern_comma
    .globl	native_extern_comma
native_extern_comma:
    .asciz	", "
    .size	native_extern_comma, 3

    .type	native_extern_parameter,@object # @native_extern_parameter
    .globl	native_extern_parameter
native_extern_parameter:
    .asciz	"arg#0:#s"
    .size	native_extern_parameter, 9

    .type	native_extern_end,@object       # @native_extern_end
    .globl	native_extern_end
native_extern_end:
    .asciz	") -> #s\n"
    .size	native_extern_end, 9

    .section	".note.GNU-stack","",@progbits
