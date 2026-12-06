    .file	"<stdin>"
    .text
    .globl	asmx_arm_vector_low             # -- Begin function asmx_arm_vector_low
    .p2align	1
    .type	asmx_arm_vector_low,@function
asmx_arm_vector_low:                    # @asmx_arm_vector_low
    .cfi_startproc
# %bb.0:                                # %entry
    lgr	%r0, %r4
    lgr	%r4, %r3
    cgijlh	%r5, 1, .LBB0_2
# %bb.1:
    lgrl	%r3, arm_float_unpack_low@GOT
    cgije	%r5, 0, .LBB0_3
    j	.LBB0_4
.LBB0_2:                                # %entry
    lgrl	%r3, arm_float_clear_upper@GOT
    cgijlh	%r5, 0, .LBB0_4
.LBB0_3:
    lgrl	%r3, arm_float_pack_low@GOT
.LBB0_4:                                # %entry
    lgr	%r5, %r0
    jg	asmx_render@PLT
.Lfunc_end0:
    .size	asmx_arm_vector_low, .Lfunc_end0-asmx_arm_vector_low
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_fp_name                # -- Begin function asmx_arm_fp_name
    .p2align	1
    .type	asmx_arm_fp_name,@function
asmx_arm_fp_name:                       # @asmx_arm_fp_name
# %bb.0:                                # %entry
    lgr	%r0, %r2
    clgfi	%r2, 31
    lghi	%r2, 0
    bhr	%r14
.LBB1_1:                                # %entry
    sllg	%r2, %r0, 2
    larl	%r1, arm_float_registers@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end1:
    .size	asmx_arm_fp_name, .Lfunc_end1-asmx_arm_fp_name
                                        # -- End function
    .globl	arm_float_precision             # -- Begin function arm_float_precision
    .p2align	1
    .type	arm_float_precision,@function
arm_float_precision:                    # @arm_float_precision
# %bb.0:                                # %entry
    llc	%r1, 0(%r2)
    lghi	%r0, 5
    cije	%r1, 100, .LBB2_2
# %bb.1:                                # %entry
    lghi	%r0, 0
.LBB2_2:                                # %entry
    lghi	%r2, 4
    cibe	%r1, 115, 0(%r14)
.LBB2_3:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end2:
    .size	arm_float_precision, .Lfunc_end2-arm_float_precision
                                        # -- End function
    .globl	asmx_arm_float_register         # -- Begin function asmx_arm_float_register
    .p2align	1
    .type	asmx_arm_float_register,@function
asmx_arm_float_register:                # @asmx_arm_float_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    llc	%r0, 0(%r2)
    lgr	%r12, %r4
    lghi	%r13, 0
    lghi	%r1, 5
    cije	%r0, 100, .LBB3_2
# %bb.1:                                # %entry
    lghi	%r1, 0
.LBB3_2:                                # %entry
    chi	%r0, 115
    lghi	%r0, 4
    je	.LBB3_4
# %bb.3:                                # %entry
    lgr	%r0, %r1
.LBB3_4:                                # %entry
    cgrjlh	%r0, %r3, .LBB3_9
# %bb.5:                                # %entry
    cgije	%r0, 0, .LBB3_9
# %bb.6:                                # %next.70
    la	%r2, 1(%r2)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_9
# %bb.7:                                # %next.79
    lrvg	%r0, 0(%r12)
    clgijh	%r0, 31, .LBB3_9
# %bb.8:                                # %next.79
    sllg	%r13, %r0, 2
    larl	%r1, arm_float_registers@GOT
    ag	%r13, 0(%r1)
.LBB3_9:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_arm_float_register, .Lfunc_end3-asmx_arm_float_register
    .cfi_endproc
                                        # -- End function
    .globl	arm_float_gp                    # -- Begin function arm_float_gp
    .p2align	1
    .type	arm_float_gp,@function
arm_float_gp:                           # @arm_float_gp
    .cfi_startproc
# %bb.0:                                # %entry
    cghi	%r3, 4
    lghi	%r3, 119
    jge	asmx_arm_register@PLT
.LBB4_1:                                # %entry
    lghi	%r3, 120
    jg	asmx_arm_register@PLT
.Lfunc_end4:
    .size	arm_float_gp, .Lfunc_end4-arm_float_gp
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_float            # -- Begin function asmx_lower_arm_float
    .p2align	1
    .type	asmx_lower_arm_float,@function
asmx_lower_arm_float:                   # @asmx_lower_arm_float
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
    aghi	%r15, -232
    .cfi_def_cfa_offset 392
    lgr	%r0, %r2
    lay	%r1, -4(%r5)
    lghi	%r2, 0
    clgijh	%r1, 4, .LBB5_21
# %bb.1:                                # %entry
    risbg	%r1, %r5, 63, 191, 0
    jlh	.LBB5_21
# %bb.2:                                # %next.117
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB5_21
# %bb.3:                                # %next.129
    lrvg	%r7, 8(%r4)
    llc	%r12, 0(%r7)
    lrvg	%r13, 24(%r4)
    lghi	%r14, 0
    lghi	%r2, 5
    lghi	%r1, 5
    cije	%r12, 100, .LBB5_5
# %bb.4:                                # %next.129
    lghi	%r1, 0
.LBB5_5:                                # %next.129
    stg	%r13, 224(%r15)                 # 8-byte Spill
    llc	%r10, 0(%r13)
    chi	%r12, 115
    ipm	%r9
    cije	%r10, 100, .LBB5_7
# %bb.6:                                # %next.129
    lghi	%r2, 0
.LBB5_7:                                # %next.129
    chi	%r10, 115
    ipm	%r11
    lghi	%r8, 4
    lghi	%r13, 4
    je	.LBB5_9
# %bb.8:                                # %next.129
    lgr	%r13, %r2
.LBB5_9:                                # %next.129
    afi	%r9, -268435456
    st	%r9, 180(%r15)                  # 4-byte Spill
    afi	%r11, -268435456
    chi	%r12, 115
    je	.LBB5_11
# %bb.10:                               # %next.129
    lgr	%r8, %r1
.LBB5_11:                               # %next.129
    stg	%r8, 216(%r15)                  # 8-byte Spill
    lrvg	%r6, 0(%r4)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    stg	%r4, 200(%r15)                  # 8-byte Spill
    je	.LBB5_13
# %bb.12:                               # %next.129
    cijlh	%r12, 100, .LBB5_16
.LBB5_13:                               # %next.70.i
    lr	%r9, %r10
    lgr	%r10, %r13
    lgr	%r13, %r6
    lgr	%r8, %r5
    lgr	%r6, %r7
    la	%r2, 1(%r7)
    lgr	%r7, %r3
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB5_21
# %bb.14:                               # %next.79.i
    lrvg	%r0, 0(%r7)
    clgijh	%r0, 31, .LBB5_21
# %bb.15:                               # %next.79.i
    lgr	%r3, %r7
    sllg	%r14, %r0, 2
    larl	%r1, arm_float_registers@GOT
    alg	%r14, 0(%r1)
    lgr	%r5, %r8
    lgr	%r7, %r6
    lgr	%r6, %r13
    lgr	%r13, %r10
    lr	%r10, %r9
    jhe	.LBB5_21
.LBB5_16:                               # %bb.describe_input
    cgije	%r13, 0, .LBB5_22
# %bb.17:                               # %next.151
    lg	%r8, 224(%r15)                  # 8-byte Reload
    llc	%r1, 0(%r8)
    chi	%r10, 115
    ipm	%r0
    lghi	%r2, 0
    lghi	%r4, 5
    cije	%r1, 100, .LBB5_19
# %bb.18:                               # %next.151
    lghi	%r4, 0
.LBB5_19:                               # %next.151
    cgr	%r4, %r13
    ipm	%r4
    cijlh	%r1, 115, .LBB5_23
# %bb.20:
    afi	%r0, -268435456
    srl	%r0, 31
    cije	%r0, 1, .LBB5_24
.LBB5_21:                               # %common.ret
    lmg	%r6, %r15, 280(%r15)
    br	%r14
.LBB5_22:
    mvghi	160(%r15), 0                    # 8-byte Folded Spill
    j	.LBB5_27
.LBB5_23:                               # %next.151
    afi	%r4, -268435456
    srl	%r4, 31
    lr	%r0, %r4
    cijlh	%r0, 1, .LBB5_21
.LBB5_24:                               # %next.70.i161
    lr	%r9, %r10
    lgr	%r10, %r13
    lgr	%r13, %r6
    lgr	%r6, %r7
    stg	%r14, 168(%r15)                 # 8-byte Spill
    lgr	%r1, %r8
    lgr	%r8, %r5
    la	%r2, 1(%r1)
    lgr	%r7, %r3
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_79
# %bb.25:                               # %next.79.i165
    lrvg	%r0, 0(%r7)
    lghi	%r2, 0
    clgijh	%r0, 31, .LBB5_21
# %bb.26:                               # %next.79.i165
    lgr	%r3, %r7
    sllg	%r0, %r0, 2
    larl	%r1, arm_float_registers@GOT
    alg	%r0, 0(%r1)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lgr	%r5, %r8
    lg	%r14, 168(%r15)                 # 8-byte Reload
    lgr	%r7, %r6
    lgr	%r6, %r13
    lgr	%r13, %r10
    lr	%r10, %r9
    jhe	.LBB5_21
.LBB5_27:                               # %bb.classify
    lgr	%r8, %r7
    cijlh	%r12, 115, .LBB5_29
# %bb.28:
    lgrl	%r7, arm_float_f32@GOT
    cgije	%r5, 4, .LBB5_30
    j	.LBB5_73
.LBB5_29:                               # %bb.classify
    lgrl	%r7, arm_float_f64@GOT
    cgijlh	%r5, 4, .LBB5_73
.LBB5_30:                               # %next.172
    stg	%r14, 168(%r15)                 # 8-byte Spill
    stg	%r5, 184(%r15)                  # 8-byte Spill
    stg	%r3, 192(%r15)                  # 8-byte Spill
    lgrl	%r3, arm_float_fmov@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_34
# %bb.31:                               # %bb.move
    ltg	%r9, 168(%r15)                  # 8-byte Folded Reload
    je	.LBB5_40
# %bb.32:                               # %bb.move_into_float
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    l	%r11, 180(%r15)                 # 4-byte Reload
    srl	%r11, 31
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lg	%r0, 208(%r15)                  # 8-byte Reload
    je	.LBB5_45
# %bb.33:                               # %bb.move_same
    cg	%r13, 216(%r15)                 # 8-byte Folded Reload
    lghi	%r2, 0
    jlh	.LBB5_21
    j	.LBB5_49
.LBB5_34:                               # %next.180
    lgrl	%r3, arm_float_fcvt@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_52
# %bb.35:                               # %bb.convert
    ltg	%r9, 168(%r15)                  # 8-byte Folded Reload
    lghi	%r2, 0
    je	.LBB5_21
# %bb.36:                               # %bb.convert
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    je	.LBB5_21
# %bb.37:                               # %bb.convert
    cg	%r13, 216(%r15)                 # 8-byte Folded Reload
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lg	%r0, 208(%r15)                  # 8-byte Reload
    je	.LBB5_21
# %bb.38:                               # %next.400
    cijlh	%r12, 115, .LBB5_62
# %bb.39:
    lgrl	%r3, arm_float_truncate@GOT
    j	.LBB5_97
.LBB5_40:                               # %next.355
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    lghi	%r2, 0
    je	.LBB5_21
# %bb.41:                               # %next.357
    lghi	%r3, 119
    cije	%r10, 115, .LBB5_43
# %bb.42:                               # %next.357
    lghi	%r3, 120
.LBB5_43:                               # %next.357
    lgr	%r2, %r8
    lg	%r13, 192(%r15)                 # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    ltgr	%r9, %r2
    lg	%r0, 208(%r15)                  # 8-byte Reload
    lghi	%r2, 0
    je	.LBB5_21
# %bb.44:
    lgr	%r4, %r13
    srl	%r11, 31
    j	.LBB5_49
.LBB5_45:                               # %next.369
    lghi	%r3, 119
    cije	%r12, 115, .LBB5_47
# %bb.46:                               # %next.369
    lghi	%r3, 120
.LBB5_47:                               # %next.369
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lg	%r4, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_register@PLT
    stg	%r2, 160(%r15)                  # 8-byte Spill
    cgije	%r2, 0, .LBB5_79
# %bb.48:
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lg	%r0, 208(%r15)                  # 8-byte Reload
    lg	%r9, 168(%r15)                  # 8-byte Reload
.LBB5_49:                               # %bb.move_bits
    cije	%r11, 0, .LBB5_51
# %bb.50:
    lgrl	%r3, arm_float_move_word@GOT
    j	.LBB5_97
.LBB5_51:                               # %bb.move_bits
    lgrl	%r3, arm_float_move@GOT
    j	.LBB5_97
.LBB5_52:                               # %next.188
    lgrl	%r3, arm_float_scvtf@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    ltgr	%r11, %r2
    jlh	.LBB5_54
# %bb.53:                               # %next.196
    lgrl	%r3, arm_float_ucvtf@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_63
.LBB5_54:                               # %bb.from_int
    lghi	%r2, 0
    cgijlh	%r13, 0, .LBB5_21
# %bb.55:                               # %bb.from_int
    cghsi	168(%r15), 0                    # 8-byte Folded Reload
    je	.LBB5_21
# %bb.56:                               # %bb.gp_input
    lg	%r2, 224(%r15)                  # 8-byte Reload
    llc	%r13, 0(%r2)
    lghi	%r3, 119
    cije	%r13, 119, .LBB5_58
# %bb.57:                               # %bb.gp_input
    lghi	%r3, 120
.LBB5_58:                               # %bb.gp_input
    lg	%r10, 192(%r15)                 # 8-byte Reload
    lgr	%r4, %r10
    brasl	%r14, asmx_arm_register@PLT
    stg	%r2, 160(%r15)                  # 8-byte Spill
    cghi	%r2, 0
    lg	%r0, 208(%r15)                  # 8-byte Reload
    lghi	%r2, 0
    lg	%r9, 168(%r15)                  # 8-byte Reload
    je	.LBB5_21
# %bb.59:                               # %next.425
    lgr	%r4, %r10
    cijlh	%r13, 119, .LBB5_94
# %bb.60:                               # %next.427
    lg	%r12, 160(%r15)                 # 8-byte Reload
    lr	%r1, %r12
    srl	%r1, 8
    lr	%r2, %r12
    srl	%r2, 16
    srlg	%r3, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r13, %r12, 56
    stc	%r12, 16(%r4)
    srl	%r12, 24
    stc	%r13, 23(%r4)
    stc	%r14, 22(%r4)
    stc	%r5, 21(%r4)
    stc	%r3, 20(%r4)
    stc	%r12, 19(%r4)
    stc	%r2, 18(%r4)
    stc	%r1, 17(%r4)
    cgijlh	%r11, 0, .LBB5_92
# %bb.61:
    lgrl	%r3, arm_float_zero_word@GOT
    j	.LBB5_93
.LBB5_62:                               # %next.400
    lgrl	%r3, arm_float_extend@GOT
    j	.LBB5_97
.LBB5_63:                               # %next.204
    lgrl	%r3, arm_float_fcvtzs@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    ltgr	%r11, %r2
    jlh	.LBB5_65
# %bb.64:                               # %next.212
    lgrl	%r3, arm_float_fcvtzu@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    lg	%r14, 168(%r15)                 # 8-byte Reload
    lg	%r5, 184(%r15)                  # 8-byte Reload
    lg	%r3, 192(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB5_73
.LBB5_65:                               # %bb.to_int
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    lghi	%r2, 0
    je	.LBB5_21
# %bb.66:                               # %switch.early.test
    cije	%r12, 100, .LBB5_21
# %bb.67:                               # %switch.early.test
    cije	%r12, 115, .LBB5_21
# %bb.68:                               # %next.455
    llc	%r13, 0(%r8)
    lghi	%r3, 119
    cije	%r13, 119, .LBB5_70
# %bb.69:                               # %next.455
    lghi	%r3, 120
.LBB5_70:                               # %next.455
    lgr	%r2, %r8
    lg	%r4, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_register@PLT
    ltgr	%r9, %r2
    lghi	%r2, 0
    je	.LBB5_21
# %bb.71:                               # %next.470
    cijlh	%r10, 115, .LBB5_101
# %bb.72:
    lgrl	%r7, arm_float_f32@GOT
    j	.LBB5_102
.LBB5_73:                               # %bb.common
    lghi	%r2, 0
    cgije	%r14, 0, .LBB5_21
# %bb.74:                               # %bb.common
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    je	.LBB5_21
# %bb.75:                               # %bb.common
    cg	%r13, 216(%r15)                 # 8-byte Folded Reload
    jlh	.LBB5_21
# %bb.76:                               # %next.234.preheader
    stg	%r7, 224(%r15)                  # 8-byte Spill
    lgr	%r9, %r14
    lgr	%r13, %r5
    stg	%r3, 192(%r15)                  # 8-byte Spill
    lgrl	%r7, arm_float_operations@GOT
.LBB5_77:                               # %next.234
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r6
    lgr	%r3, %r7
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_80
# %bb.78:                               # %next.241
                                        #   in Loop: Header=BB5_77 Depth=1
    cli	17(%r7), 0
    la	%r7, 17(%r7)
    jlh	.LBB5_77
.LBB5_79:
    lghi	%r2, 0
    lmg	%r6, %r15, 280(%r15)
    br	%r14
.LBB5_80:                               # %bb.operands
    lb	%r3, 16(%r7)
    risbg	%r1, %r3, 55, 190, 1
    la	%r0, 2(%r1)
    cgr	%r13, %r0
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lg	%r0, 208(%r15)                  # 8-byte Reload
    lghi	%r2, 0
    lg	%r1, 200(%r15)                  # 8-byte Reload
    jlh	.LBB5_21
# %bb.81:                               # %next.254
    llcr	%r12, %r3
    lhi	%r13, 0
    cijlh	%r12, 1, .LBB5_85
# %bb.82:
    lgrl	%r3, arm_float_unary@GOT
    lghi	%r6, 0
    lghi	%r8, 0
.LBB5_83:                               # %bb.render
    la	%r1, 8(%r7)
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r5, %r1
    srl	%r5, 16
    srlg	%r14, %r1, 32
    srlg	%r12, %r1, 40
    srlg	%r11, %r1, 48
    srlg	%r10, %r1, 56
    stc	%r1, 0(%r4)
    srl	%r1, 24
    stc	%r10, 7(%r4)
    stc	%r11, 6(%r4)
    stc	%r12, 5(%r4)
    stc	%r14, 4(%r4)
    stc	%r1, 3(%r4)
    stc	%r5, 2(%r4)
    stc	%r2, 1(%r4)
    lgr	%r10, %r9
    lr	%r1, %r10
    srl	%r1, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r5, %r9, 32
    srlg	%r14, %r9, 40
    srlg	%r12, %r9, 48
    srlg	%r11, %r9, 56
    stc	%r10, 8(%r4)
                                        # kill: def $r10l killed $r10l killed $r10d
    srl	%r10, 24
    stc	%r11, 15(%r4)
    stc	%r12, 14(%r4)
    stc	%r14, 13(%r4)
    stc	%r5, 12(%r4)
    stc	%r10, 11(%r4)
    stc	%r2, 10(%r4)
    stc	%r1, 9(%r4)
    lg	%r10, 160(%r15)                 # 8-byte Reload
    lr	%r1, %r10
    srl	%r1, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r5, %r10, 32
    srlg	%r14, %r10, 40
    srlg	%r12, %r10, 48
    srlg	%r11, %r10, 56
    stc	%r10, 16(%r4)
    srl	%r10, 24
    stc	%r11, 23(%r4)
    stc	%r12, 22(%r4)
    stc	%r14, 21(%r4)
    stc	%r5, 20(%r4)
    stc	%r10, 19(%r4)
    stc	%r2, 18(%r4)
    stc	%r1, 17(%r4)
    lr	%r1, %r8
    srl	%r1, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r5, %r8, 32
    srlg	%r14, %r8, 40
    srlg	%r12, %r8, 48
    srlg	%r11, %r8, 56
    stc	%r8, 24(%r4)
    srl	%r8, 24
    stc	%r11, 31(%r4)
    stc	%r12, 30(%r4)
    stc	%r14, 29(%r4)
    stc	%r5, 28(%r4)
    stc	%r8, 27(%r4)
    stc	%r2, 26(%r4)
    stc	%r1, 25(%r4)
    lgr	%r2, %r0
    lg	%r5, 224(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    cije	%r13, 0, .LBB5_99
# %bb.84:                               # %next.328
    lgrl	%r3, arm_float_fused_tail@GOT
    lgr	%r2, %r0
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    j	.LBB5_98
.LBB5_85:                               # %next.260
    lrvg	%r2, 32(%r1)
    cli	0(%r2), 44
    lghi	%r2, 0
    jlh	.LBB5_21
# %bb.86:                               # %next.268
    lrvg	%r2, 40(%r1)
    lg	%r3, 216(%r15)                  # 8-byte Reload
    lg	%r4, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_float_register@PLT
    lg	%r1, 200(%r15)                  # 8-byte Reload
    lg	%r4, 192(%r15)                  # 8-byte Reload
    ltgr	%r8, %r2
    lghi	%r2, 0
    lg	%r0, 208(%r15)                  # 8-byte Reload
    je	.LBB5_21
# %bb.87:                               # %next.279
    cijlh	%r12, 3, .LBB5_91
# %bb.88:                               # %bb.fused_operand
    lrvg	%r2, 48(%r1)
    cli	0(%r2), 44
    lghi	%r2, 0
    jlh	.LBB5_21
# %bb.89:                               # %next.292
    lrvg	%r2, 56(%r1)
    lg	%r3, 216(%r15)                  # 8-byte Reload
    lg	%r4, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_float_register@PLT
    lg	%r4, 192(%r15)                  # 8-byte Reload
    ltgr	%r6, %r2
    lghi	%r2, 0
    lg	%r0, 208(%r15)                  # 8-byte Reload
    je	.LBB5_21
# %bb.90:
    lgrl	%r3, arm_float_fused_head@GOT
    lhi	%r13, 1
    j	.LBB5_83
.LBB5_91:
    lgrl	%r3, arm_float_binary@GOT
    lghi	%r6, 0
    j	.LBB5_83
.LBB5_92:                               # %next.427
    lgrl	%r3, arm_float_sign_word@GOT
.LBB5_93:                               # %next.427
    lghi	%r5, 0
    lgr	%r2, %r0
    lg	%r10, 192(%r15)                 # 8-byte Reload
    lgr	%r4, %r10
    brasl	%r14, asmx_render@PLT
    lgr	%r4, %r10
    lgrl	%r0, arm_float_integer@GOT
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lgr	%r0, %r2
    lg	%r9, 168(%r15)                  # 8-byte Reload
.LBB5_94:                               # %bb.from_int_cast
    cgijlh	%r11, 0, .LBB5_96
# %bb.95:
    lgrl	%r3, arm_float_int_unsigned@GOT
    j	.LBB5_97
.LBB5_96:                               # %bb.from_int_cast
    lgrl	%r3, arm_float_int_signed@GOT
.LBB5_97:                               # %bb.single_operation
    lr	%r1, %r9
    srl	%r1, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r5, %r9, 32
    srlg	%r14, %r9, 40
    srlg	%r13, %r9, 48
    srlg	%r12, %r9, 56
    stc	%r9, 8(%r4)
    lr	%r11, %r9
    srl	%r11, 24
    stc	%r12, 15(%r4)
    stc	%r13, 14(%r4)
    stc	%r14, 13(%r4)
    stc	%r5, 12(%r4)
    stc	%r11, 11(%r4)
    stc	%r2, 10(%r4)
    stc	%r1, 9(%r4)
    lg	%r11, 160(%r15)                 # 8-byte Reload
    lr	%r1, %r11
    srl	%r1, 8
    lr	%r2, %r11
    srl	%r2, 16
    srlg	%r5, %r11, 32
    srlg	%r14, %r11, 40
    srlg	%r13, %r11, 48
    srlg	%r12, %r11, 56
    stc	%r11, 16(%r4)
    srl	%r11, 24
    stc	%r12, 23(%r4)
    stc	%r13, 22(%r4)
    stc	%r14, 21(%r4)
    stc	%r5, 20(%r4)
    stc	%r11, 19(%r4)
    stc	%r2, 18(%r4)
    stc	%r1, 17(%r4)
    lgr	%r2, %r0
    lgr	%r5, %r7
.LBB5_98:                               # %bb.success
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
.LBB5_99:                               # %bb.success
    cli	0(%r9), 118
    lghi	%r2, 1
    jlh	.LBB5_21
# %bb.100:                              # %next.344
    lgrl	%r3, arm_float_clear_upper@GOT
    lgr	%r2, %r0
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r6, %r15, 280(%r15)
    br	%r14
.LBB5_101:                              # %next.470
    lgrl	%r7, arm_float_f64@GOT
.LBB5_102:                              # %next.470
    cijlh	%r13, 119, .LBB5_104
# %bb.103:
    lgrl	%r0, arm_float_to_signed32@GOT
    lgrl	%r3, arm_float_to_unsigned32@GOT
    j	.LBB5_105
.LBB5_104:                              # %next.470
    lgrl	%r0, arm_float_to_signed@GOT
    lgrl	%r3, arm_float_to_unsigned@GOT
.LBB5_105:                              # %next.470
    cgije	%r11, 0, .LBB5_107
# %bb.106:                              # %next.470
    lgr	%r3, %r0
.LBB5_107:                              # %next.470
    lg	%r4, 192(%r15)                  # 8-byte Reload
    lg	%r0, 208(%r15)                  # 8-byte Reload
    j	.LBB5_97
.Lfunc_end5:
    .size	asmx_lower_arm_float, .Lfunc_end5-asmx_lower_arm_float
    .cfi_endproc
                                        # -- End function
    .type	arm_float_registers,@object     # @arm_float_registers
    .section	.rodata,"a",@progbits
    .globl	arm_float_registers
arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"
    .size	arm_float_registers, 128

    .type	arm_float_operations,@object    # @arm_float_operations
    .globl	arm_float_operations
arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"
    .size	arm_float_operations, 137

    .type	arm_float_f32,@object           # @arm_float_f32
    .globl	arm_float_f32
arm_float_f32:
    .asciz	".f32"
    .size	arm_float_f32, 5

    .type	arm_float_f64,@object           # @arm_float_f64
    .globl	arm_float_f64
arm_float_f64:
    .asciz	".f64"
    .size	arm_float_f64, 5

    .type	arm_float_fmov,@object          # @arm_float_fmov
    .globl	arm_float_fmov
arm_float_fmov:
    .asciz	"fmov"
    .size	arm_float_fmov, 5

    .type	arm_float_fcvt,@object          # @arm_float_fcvt
    .globl	arm_float_fcvt
arm_float_fcvt:
    .asciz	"fcvt"
    .size	arm_float_fcvt, 5

    .type	arm_float_scvtf,@object         # @arm_float_scvtf
    .globl	arm_float_scvtf
arm_float_scvtf:
    .asciz	"scvtf"
    .size	arm_float_scvtf, 6

    .type	arm_float_ucvtf,@object         # @arm_float_ucvtf
    .globl	arm_float_ucvtf
arm_float_ucvtf:
    .asciz	"ucvtf"
    .size	arm_float_ucvtf, 6

    .type	arm_float_fcvtzs,@object        # @arm_float_fcvtzs
    .globl	arm_float_fcvtzs
arm_float_fcvtzs:
    .asciz	"fcvtzs"
    .size	arm_float_fcvtzs, 7

    .type	arm_float_fcvtzu,@object        # @arm_float_fcvtzu
    .globl	arm_float_fcvtzu
arm_float_fcvtzu:
    .asciz	"fcvtzu"
    .size	arm_float_fcvtzu, 7

    .type	arm_float_extend,@object        # @arm_float_extend
    .globl	arm_float_extend
arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"
    .size	arm_float_extend, 22

    .type	arm_float_truncate,@object      # @arm_float_truncate
    .globl	arm_float_truncate
arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"
    .size	arm_float_truncate, 24

    .type	arm_float_move,@object          # @arm_float_move
    .globl	arm_float_move
arm_float_move:
    .asciz	"    mov #b, #c\n"
    .size	arm_float_move, 16

    .type	arm_float_move_word,@object     # @arm_float_move_word
    .globl	arm_float_move_word
arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	arm_float_move_word, 18

    .type	arm_float_sign_word,@object     # @arm_float_sign_word
    .globl	arm_float_sign_word
arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"
    .size	arm_float_sign_word, 34

    .type	arm_float_zero_word,@object     # @arm_float_zero_word
    .globl	arm_float_zero_word
arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"
    .size	arm_float_zero_word, 33

    .type	arm_float_integer,@object       # @arm_float_integer
    .globl	arm_float_integer
arm_float_integer:
    .asciz	"__asmx_fp_integer"
    .size	arm_float_integer, 18

    .type	arm_float_int_signed,@object    # @arm_float_int_signed
    .globl	arm_float_int_signed
arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"
    .size	arm_float_int_signed, 21

    .type	arm_float_int_unsigned,@object  # @arm_float_int_unsigned
    .globl	arm_float_int_unsigned
arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"
    .size	arm_float_int_unsigned, 21

    .type	arm_float_to_signed,@object     # @arm_float_to_signed
    .globl	arm_float_to_signed
arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"
    .size	arm_float_to_signed, 21

    .type	arm_float_to_unsigned,@object   # @arm_float_to_unsigned
    .globl	arm_float_to_unsigned
arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"
    .size	arm_float_to_unsigned, 21

    .type	arm_float_to_signed32,@object   # @arm_float_to_signed32
    .globl	arm_float_to_signed32
arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"
    .size	arm_float_to_signed32, 23

    .type	arm_float_to_unsigned32,@object # @arm_float_to_unsigned32
    .globl	arm_float_to_unsigned32
arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"
    .size	arm_float_to_unsigned32, 23

    .type	arm_float_unary,@object         # @arm_float_unary
    .globl	arm_float_unary
arm_float_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	arm_float_unary, 17

    .type	arm_float_binary,@object        # @arm_float_binary
    .globl	arm_float_binary
arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"
    .size	arm_float_binary, 21

    .type	arm_float_fused_head,@object    # @arm_float_fused_head
    .globl	arm_float_fused_head
arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "
    .size	arm_float_fused_head, 22

    .type	arm_float_fused_tail,@object    # @arm_float_fused_tail
    .globl	arm_float_fused_tail
arm_float_fused_tail:
    .asciz	"#s\n"
    .size	arm_float_fused_tail, 4

    .type	arm_float_pack_low,@object      # @arm_float_pack_low
    .globl	arm_float_pack_low
arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"
    .size	arm_float_pack_low, 27

    .type	arm_float_unpack_low,@object    # @arm_float_unpack_low
    .globl	arm_float_unpack_low
arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"
    .size	arm_float_unpack_low, 27

    .type	arm_float_clear_upper,@object   # @arm_float_clear_upper
    .globl	arm_float_clear_upper
arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	arm_float_clear_upper, 26

    .section	".note.GNU-stack","",@progbits
