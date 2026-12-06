    .file	"<stdin>"
    .text
    .globl	asmx_arm_register               # -- Begin function asmx_arm_register
    .p2align	1
    .type	asmx_arm_register,@function
asmx_arm_register:                      # @asmx_arm_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r1, %r2
    llgc	%r0, 0(%r2)
    lghi	%r2, 0
    cgrjlh	%r3, %r0, .LBB0_7
# %bb.1:                                # %next.9
    lgr	%r13, %r4
    lgrl	%r3, risc_zr@GOT
    la	%r12, 1(%r1)
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_3
# %bb.2:
    lgrl	%r2, risc_zero@GOT
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB0_3:                                # %next.19
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_8
# %bb.4:                                # %next.26
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    sllg	%r0, %r0, 32
    llgc	%r2, 5(%r13)
    llgc	%r3, 6(%r13)
    lr	%r0, %r1
    lgb	%r4, 7(%r13)
    rosbg	%r0, %r2, 0, 23, 40
    rosbg	%r0, %r3, 0, 15, 48
    lgr	%r1, %r0
    rosbg	%r1, %r4, 0, 7, 56
    lghi	%r2, 0
    clgijh	%r1, 29, .LBB0_7
# %bb.5:                                # %next.26
    cgije	%r1, 18, .LBB0_7
# %bb.6:                                # %next.37
    sllg	%r2, %r0, 2
    larl	%r1, risc_register_names@GOT
    ag	%r2, 0(%r1)
.LBB0_7:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB0_8:
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_arm_register, .Lfunc_end0-asmx_arm_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_preserved_index        # -- Begin function asmx_arm_preserved_index
    .p2align	1
    .type	asmx_arm_preserved_index,@function
asmx_arm_preserved_index:               # @asmx_arm_preserved_index
# %bb.0:                                # %entry
    larl	%r1, risc_register_names@GOT
    sg	%r2, 0(%r1)
    aghi	%r2, -76
    lghi	%r0, -1
    clgijh	%r2, 40, .LBB1_2
# %bb.1:                                # %entry
    srlg	%r0, %r2, 2
.LBB1_2:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end1:
    .size	asmx_arm_preserved_index, .Lfunc_end1-asmx_arm_preserved_index
                                        # -- End function
    .globl	asmx_rv_register                # -- Begin function asmx_rv_register
    .p2align	1
    .type	asmx_rv_register,@function
asmx_rv_register:                       # @asmx_rv_register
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
    lgrl	%r13, risc_register_names@GOT
    lgr	%r12, %r2
    lghi	%r11, 0
    larl	%r10, rv_register_aliases@GOT
    j	.LBB2_2
.LBB2_1:                                # %bb.advance
                                        #   in Loop: Header=BB2_2 Depth=1
    la	%r11, 5(%r11)
    cghi	%r11, 160
    la	%r13, 4(%r13)
    je	.LBB2_7
.LBB2_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    ag	%r2, 0(%r10)
    cli	0(%r2), 0
    je	.LBB2_1
# %bb.3:                                # %next.72
                                        #   in Loop: Header=BB2_2 Depth=1
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_5
# %bb.4:                                # %next.79
                                        #   in Loop: Header=BB2_2 Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_1
.LBB2_5:                                # %bb.known
    cgijlh	%r11, 0, .LBB2_8
# %bb.6:
    lgrl	%r13, risc_zero@GOT
    j	.LBB2_8
.LBB2_7:
    lghi	%r13, 0
.LBB2_8:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_rv_register, .Lfunc_end2-asmx_rv_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_preserved_index         # -- Begin function asmx_rv_preserved_index
    .p2align	1
    .type	asmx_rv_preserved_index,@function
asmx_rv_preserved_index:                # @asmx_rv_preserved_index
# %bb.0:                                # %entry
    larl	%r1, risc_register_names@GOT
    sg	%r2, 0(%r1)
    srlg	%r1, %r2, 2
    lay	%r2, -8(%r1)
    lay	%r0, -28(%r1)
    lghi	%r3, -10
    clgr	%r0, %r3
    lghi	%r0, -1
    jl	.LBB3_2
# %bb.1:                                # %entry
    lay	%r0, -16(%r1)
.LBB3_2:                                # %entry
    clgibl	%r2, 2, 0(%r14)
.LBB3_3:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end3:
    .size	asmx_rv_preserved_index, .Lfunc_end3-asmx_rv_preserved_index
                                        # -- End function
    .globl	asmx_risc_operand               # -- Begin function asmx_risc_operand
    .p2align	1
    .type	asmx_risc_operand,@function
asmx_risc_operand:                      # @asmx_risc_operand
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r12, %r4
    lgr	%r13, %r2
    cgijlh	%r5, 2, .LBB4_3
# %bb.1:                                # %next.138
    llc	%r0, 0(%r13)
    cijlh	%r0, 35, .LBB4_9
# %bb.2:                                # %next.144
    la	%r13, 1(%r13)
    j	.LBB4_16
.LBB4_3:                                # %bb.next.i.preheader
    lgrl	%r11, risc_register_names@GOT
    lghi	%r10, 0
    larl	%r9, rv_register_aliases@GOT
    j	.LBB4_5
.LBB4_4:                                # %bb.advance.i
                                        #   in Loop: Header=BB4_5 Depth=1
    la	%r10, 5(%r10)
    cghi	%r10, 160
    la	%r11, 4(%r11)
    je	.LBB4_16
.LBB4_5:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    ag	%r2, 0(%r9)
    cli	0(%r2), 0
    je	.LBB4_4
# %bb.6:                                # %next.72.i
                                        #   in Loop: Header=BB4_5 Depth=1
    lgr	%r3, %r13
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_8
# %bb.7:                                # %next.79.i
                                        #   in Loop: Header=BB4_5 Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_4
.LBB4_8:                                # %bb.known.i
    cgije	%r10, 0, .LBB4_11
    j	.LBB4_18
.LBB4_9:                                # %bb.arm_register
    clgfr	%r3, %r0
    jlh	.LBB4_16
# %bb.10:                               # %next.9.i
    lgrl	%r3, risc_zr@GOT
    la	%r2, 1(%r13)
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_12
.LBB4_11:
    lgrl	%r11, risc_zero@GOT
    j	.LBB4_18
.LBB4_12:                               # %next.19.i
    la	%r2, 1(%r13)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB4_16
# %bb.13:                               # %next.26.i
    llgc	%r0, 4(%r12)
    lrv	%r1, 0(%r12)
    sllg	%r0, %r0, 32
    llgc	%r2, 5(%r12)
    llgc	%r3, 6(%r12)
    lr	%r0, %r1
    lgb	%r4, 7(%r12)
    rosbg	%r0, %r2, 0, 23, 40
    rosbg	%r0, %r3, 0, 15, 48
    lgr	%r1, %r0
    rosbg	%r1, %r4, 0, 7, 56
    clgijh	%r1, 29, .LBB4_16
# %bb.14:                               # %next.26.i
    cgije	%r1, 18, .LBB4_16
# %bb.15:                               # %asmx_arm_register.exit
    sllg	%r11, %r0, 2
    larl	%r1, risc_register_names@GOT
    alg	%r11, 0(%r1)
    jnhe	.LBB4_18
.LBB4_16:                               # %bb.number
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    lghi	%r11, 0
    cgije	%r2, 0, .LBB4_18
# %bb.17:                               # %bb.number
    lgr	%r11, %r13
.LBB4_18:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_risc_operand, .Lfunc_end4-asmx_risc_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc                 # -- Begin function asmx_lower_risc
    .p2align	1
    .type	asmx_lower_risc,@function
asmx_lower_risc:                        # @asmx_lower_risc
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
    aghi	%r15, -192
    .cfi_def_cfa_offset 352
    lrvg	%r10, 0(%r4)
    lgr	%r13, %r3
    cgijlh	%r5, 1, .LBB5_4
# %bb.1:                                # %bb.possible_return
    lgr	%r12, %r2
    lgrl	%r3, risc_ret@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_46
# %bb.2:                                # %next.346
    cgijlh	%r6, 2, .LBB5_8
# %bb.3:
    lgrl	%r3, arm_return_text@GOT
    j	.LBB5_9
.LBB5_4:                                # %next.185
    lgr	%r0, %r5
    oill	%r0, 2
    lghi	%r11, 0
    cgijlh	%r0, 6, .LBB5_47
# %bb.5:                                # %next.194
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB5_47
# %bb.6:                                # %next.202
    cgijlh	%r6, 11, .LBB5_11
# %bb.7:
    lgrl	%r12, rv32_opcodes@GOT
    j	.LBB5_12
.LBB5_8:                                # %next.346
    lgrl	%r3, rv_return_text@GOT
.LBB5_9:                                # %next.346
    lgr	%r2, %r12
    lghi	%r11, 2
.LBB5_10:                               # %common.ret.sink.split
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    j	.LBB5_47
.LBB5_11:                               # %next.202
    lgrl	%r12, rv_opcodes@GOT
.LBB5_12:                               # %next.202
    lghi	%r8, 24
    cgijlh	%r6, 2, .LBB5_14
# %bb.13:
    lgrl	%r12, arm_opcodes@GOT
    lghi	%r9, 32
    cli	0(%r12), 0
    jlh	.LBB5_15
    j	.LBB5_47
.LBB5_14:                               # %next.202
    lghi	%r8, 16
    lghi	%r9, 24
    cli	0(%r12), 0
    je	.LBB5_47
.LBB5_15:                               # %next.215.preheader
    stg	%r5, 160(%r15)                  # 8-byte Spill
    stg	%r4, 184(%r15)                  # 8-byte Spill
    stg	%r2, 176(%r15)                  # 8-byte Spill
.LBB5_16:                               # %next.215
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_18
# %bb.17:                               # %next.222
                                        #   in Loop: Header=BB5_16 Depth=1
    agr	%r12, %r9
    cli	0(%r12), 0
    jlh	.LBB5_16
    j	.LBB5_47
.LBB5_18:                               # %bb.destination
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lrvg	%r9, 8(%r1)
    cgijlh	%r6, 2, .LBB5_22
# %bb.19:                               # %next.229
    lb	%r7, 0(%r9)
    lr	%r0, %r7
    ahi	%r0, -121
    llcr	%r0, %r0
    chi	%r0, 254
    jl	.LBB5_46
# %bb.20:                               # %next.9.i
    lgrl	%r3, risc_zr@GOT
    la	%r11, 1(%r9)
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_35
# %bb.21:
    lgrl	%r10, risc_zero@GOT
    lg	%r1, 184(%r15)                  # 8-byte Reload
    j	.LBB5_30
.LBB5_22:                               # %bb.next.i.preheader
    stg	%r8, 168(%r15)                  # 8-byte Spill
    lgrl	%r10, risc_register_names@GOT
    lghi	%r8, 0
    larl	%r7, rv_register_aliases@GOT
    lghi	%r11, 0
    j	.LBB5_24
.LBB5_23:                               # %bb.advance.i
                                        #   in Loop: Header=BB5_24 Depth=1
    la	%r10, 4(%r10)
    la	%r8, 5(%r8)
    cghi	%r8, 160
    je	.LBB5_47
.LBB5_24:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r8
    ag	%r2, 0(%r7)
    cli	0(%r2), 0
    je	.LBB5_23
# %bb.25:                               # %next.72.i
                                        #   in Loop: Header=BB5_24 Depth=1
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_27
# %bb.26:                               # %next.79.i
                                        #   in Loop: Header=BB5_24 Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_23
.LBB5_27:                               # %bb.known.i
    cgijlh	%r8, 0, .LBB5_29
# %bb.28:
    lgrl	%r10, risc_zero@GOT
.LBB5_29:                               # %bb.known.i
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lg	%r8, 168(%r15)                  # 8-byte Reload
    lhi	%r7, 0
.LBB5_30:                               # %next.252
    cli	0(%r10), 48
    je	.LBB5_46
# %bb.31:                               # %next.258
    lrvg	%r2, 24(%r1)
    llgcr	%r9, %r7
    lgr	%r3, %r9
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_risc_operand@PLT
    cgije	%r2, 0, .LBB5_46
# %bb.32:                               # %next.271
    agr	%r8, %r12
    cli	0(%r8), 109
    jlh	.LBB5_39
# %bb.33:                               # %bb.move_shape
    lgr	%r8, %r2
    cghsi	160(%r15), 4                    # 8-byte Folded Reload
    lghi	%r11, 0
    lg	%r2, 176(%r15)                  # 8-byte Reload
    jlh	.LBB5_47
# %bb.34:
    lgrl	%r3, risc_move_text@GOT
    j	.LBB5_43
.LBB5_35:                               # %next.19.i
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_46
# %bb.36:                               # %next.26.i
    llgc	%r0, 4(%r13)
    lrv	%r1, 0(%r13)
    sllg	%r0, %r0, 32
    llgc	%r2, 5(%r13)
    llgc	%r3, 6(%r13)
    lr	%r0, %r1
    lgb	%r4, 7(%r13)
    rosbg	%r0, %r2, 0, 23, 40
    rosbg	%r0, %r3, 0, 15, 48
    lgr	%r1, %r0
    rosbg	%r1, %r4, 0, 7, 56
    clgijh	%r1, 29, .LBB5_46
# %bb.37:                               # %next.26.i
    cgije	%r1, 18, .LBB5_46
# %bb.38:                               # %bb.check_destination
    sllg	%r10, %r0, 2
    larl	%r1, risc_register_names@GOT
    alg	%r10, 0(%r1)
    lg	%r1, 184(%r15)                  # 8-byte Reload
    jnhe	.LBB5_30
    j	.LBB5_46
.LBB5_39:                               # %next.278
    cghsi	160(%r15), 6                    # 8-byte Folded Reload
    jlh	.LBB5_46
# %bb.40:                               # %next.282
    lg	%r1, 184(%r15)                  # 8-byte Reload
    lrvg	%r3, 32(%r1)
    cli	0(%r3), 44
    jlh	.LBB5_46
# %bb.41:                               # %next.290
    lgr	%r8, %r2
    lrvg	%r2, 40(%r1)
    lgr	%r3, %r9
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_risc_operand@PLT
    lghi	%r11, 0
    cgije	%r2, 0, .LBB5_47
# %bb.42:
    lgrl	%r3, risc_binary_text@GOT
    lgr	%r11, %r2
    lg	%r2, 176(%r15)                  # 8-byte Reload
.LBB5_43:                               # %bb.render
    lghi	%r0, 16
    cije	%r9, 119, .LBB5_45
# %bb.44:                               # %bb.render
    lghi	%r0, 8
.LBB5_45:                               # %bb.render
    agr	%r0, %r12
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r9, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r9, 7(%r13)
    stc	%r12, 6(%r13)
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r1, 1(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r4, %r10, 32
    srlg	%r5, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r12, %r10, 56
    stc	%r10, 8(%r13)
    srl	%r10, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r10, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r4, %r8, 32
    srlg	%r5, %r8, 40
    srlg	%r14, %r8, 48
    srlg	%r12, %r8, 56
    stc	%r8, 16(%r13)
    srl	%r8, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r8, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r4, %r11, 32
    srlg	%r5, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r12, %r11, 56
    stc	%r11, 24(%r13)
    srl	%r11, 24
    stc	%r12, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r11, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    lghi	%r11, 1
    j	.LBB5_10
.LBB5_46:
    lghi	%r11, 0
.LBB5_47:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r7, %r15, 248(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_lower_risc, .Lfunc_end5-asmx_lower_risc
    .cfi_endproc
                                        # -- End function
    .type	arm_opcodes,@object             # @arm_opcodes
    .section	.rodata,"a",@progbits
    .globl	arm_opcodes
arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_opcodes, 352

    .type	rv_opcodes,@object              # @rv_opcodes
    .globl	rv_opcodes
rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_opcodes, 720

    .type	rv32_opcodes,@object            # @rv32_opcodes
    .globl	rv32_opcodes
rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv32_opcodes, 456

    .type	risc_register_names,@object     # @risc_register_names
    .globl	risc_register_names
risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"
    .size	risc_register_names, 128

    .type	rv_register_aliases,@object     # @rv_register_aliases
    .globl	rv_register_aliases
rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"
    .size	rv_register_aliases, 160

    .type	risc_zero,@object               # @risc_zero
    .globl	risc_zero
risc_zero:
    .asciz	"0"
    .size	risc_zero, 2

    .type	risc_zr,@object                 # @risc_zr
    .globl	risc_zr
risc_zr:
    .asciz	"zr"
    .size	risc_zr, 3

    .type	risc_ret,@object                # @risc_ret
    .globl	risc_ret
risc_ret:
    .asciz	"ret"
    .size	risc_ret, 4

    .type	arm_return_text,@object         # @arm_return_text
    .globl	arm_return_text
arm_return_text:
    .asciz	"    ret x0\n"
    .size	arm_return_text, 12

    .type	rv_return_text,@object          # @rv_return_text
    .globl	rv_return_text
rv_return_text:
    .asciz	"    ret x10\n"
    .size	rv_return_text, 13

    .type	risc_move_text,@object          # @risc_move_text
    .globl	risc_move_text
risc_move_text:
    .asciz	"    #a #b, #c\n"
    .size	risc_move_text, 15

    .type	risc_binary_text,@object        # @risc_binary_text
    .globl	risc_binary_text
risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"
    .size	risc_binary_text, 19

    .section	".note.GNU-stack","",@progbits
