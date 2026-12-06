    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_arm_vector_low             # -- Begin function asmx_arm_vector_low
    .p2align	1
    .type	asmx_arm_vector_low,@function
asmx_arm_vector_low:                    # @asmx_arm_vector_low
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a4, a2
    mv	a2, a1
    li	a1, 1
    beq	a3, a1, .LBB0_2
# %bb.1:                                # %entry
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(arm_float_clear_upper)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    beqz	a3, .LBB0_3
    j	.LBB0_4
.LBB0_2:
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(arm_float_unpack_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    bnez	a3, .LBB0_4
.LBB0_3:
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(arm_float_pack_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
.LBB0_4:                                # %entry
    mv	a3, a4
    tail	asmx_render
.Lfunc_end0:
    .size	asmx_arm_vector_low, .Lfunc_end0-asmx_arm_vector_low
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_fp_name                # -- Begin function asmx_arm_fp_name
    .p2align	1
    .type	asmx_arm_fp_name,@function
asmx_arm_fp_name:                       # @asmx_arm_fp_name
# %bb.0:                                # %entry
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(arm_float_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    sltiu	a2, a0, 32
    slli	a0, a0, 2
    add	a0, a0, a1
    neg	a1, a2
    and	a0, a0, a1
    ret
.Lfunc_end1:
    .size	asmx_arm_fp_name, .Lfunc_end1-asmx_arm_fp_name
                                        # -- End function
    .globl	arm_float_precision             # -- Begin function arm_float_precision
    .p2align	1
    .type	arm_float_precision,@function
arm_float_precision:                    # @arm_float_precision
# %bb.0:                                # %entry
    lbu	a0, 0(a0)
    li	a1, 115
    bne	a0, a1, .LBB2_2
# %bb.1:                                # %entry
    li	a0, 4
    ret
.LBB2_2:
    addi	a0, a0, -100
    snez	a0, a0
    addi	a0, a0, -1
    andi	a0, a0, 5
    ret
.Lfunc_end2:
    .size	arm_float_precision, .Lfunc_end2-arm_float_precision
                                        # -- End function
    .globl	asmx_arm_float_register         # -- Begin function asmx_arm_float_register
    .p2align	1
    .type	asmx_arm_float_register,@function
asmx_arm_float_register:                # @asmx_arm_float_register
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a2
    lbu	a2, 0(a0)
    li	a3, 115
    bne	a2, a3, .LBB3_2
# %bb.1:                                # %entry
    li	a2, 4
    j	.LBB3_3
.LBB3_2:
    addi	a2, a2, -100
    snez	a2, a2
    addi	a2, a2, -1
    andi	a2, a2, 5
.LBB3_3:                                # %entry
    xor	a1, a1, a2
    snez	a1, a1
    seqz	a2, a2
    or	a1, a1, a2
    beqz	a1, .LBB3_5
# %bb.4:
    li	a0, 0
    j	.LBB3_7
.LBB3_5:                                # %next.70
    addi	a0, a0, 1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB3_7
# %bb.6:                                # %next.79
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    lbu	a4, 5(s0)
    lbu	a5, 4(s0)
    lbu	a6, 6(s0)
    lbu	a7, 7(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    or	a2, a2, a3
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
.Lpcrel_hi4:
    auipc	a3, %got_pcrel_hi(arm_float_registers)
    or	a1, a1, a4
    ld	a3, %pcrel_lo(.Lpcrel_hi4)(a3)
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    sltiu	a1, a0, 32
    slli	a0, a0, 2
    add	a0, a0, a3
    neg	a1, a1
    and	a0, a0, a1
.LBB3_7:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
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
    addi	a1, a1, -4
    snez	a1, a1
    addi	a1, a1, 119
    tail	asmx_arm_register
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
    addi	a4, a3, -4
    sltiu	a4, a4, 5
    not	a4, a4
    or	a4, a4, a3
    andi	a4, a4, 1
    bnez	a4, .LBB5_4
# %bb.1:                                # %next.117
    addi	sp, sp, -176
    .cfi_def_cfa_offset 176
    sd	ra, 168(sp)                     # 8-byte Folded Spill
    sd	s0, 160(sp)                     # 8-byte Folded Spill
    sd	s1, 152(sp)                     # 8-byte Folded Spill
    sd	s2, 144(sp)                     # 8-byte Folded Spill
    sd	s3, 136(sp)                     # 8-byte Folded Spill
    sd	s4, 128(sp)                     # 8-byte Folded Spill
    sd	s5, 120(sp)                     # 8-byte Folded Spill
    sd	s6, 112(sp)                     # 8-byte Folded Spill
    sd	s7, 104(sp)                     # 8-byte Folded Spill
    sd	s8, 96(sp)                      # 8-byte Folded Spill
    sd	s9, 88(sp)                      # 8-byte Folded Spill
    sd	s10, 80(sp)                     # 8-byte Folded Spill
    sd	s11, 72(sp)                     # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_offset s8, -80
    .cfi_offset s9, -88
    .cfi_offset s10, -96
    .cfi_offset s11, -104
    .cfi_remember_state
    lbu	a4, 17(a2)
    lbu	a5, 16(a2)
    lbu	a6, 21(a2)
    lbu	a7, 22(a2)
    lbu	t0, 23(a2)
    lbu	t1, 20(a2)
    lbu	t2, 18(a2)
    lbu	t3, 19(a2)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a4, a7, a4
    slli	a5, a5, 32
    or	a4, a4, a5
    lbu	a4, 0(a4)
    li	a5, 44
    bne	a4, a5, .LBB5_83
# %bb.2:                                # %next.129
    lbu	a4, 9(a2)
    lbu	a5, 10(a2)
    lbu	a6, 11(a2)
    lbu	a7, 8(a2)
    lbu	t0, 13(a2)
    lbu	t1, 12(a2)
    lbu	t2, 14(a2)
    lbu	t3, 15(a2)
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a4, a7
    slli	t0, t0, 8
    or	a5, a6, a5
    or	a6, t0, t1
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    lbu	t0, 25(a2)
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a5, a5, 32
    lbu	a6, 24(a2)
    lbu	a7, 26(a2)
    lbu	t1, 27(a2)
    or	s5, a5, a4
    slli	t0, t0, 8
    lbu	a4, 29(a2)
    lbu	a5, 30(a2)
    lbu	t2, 28(a2)
    lbu	t3, 31(a2)
    slli	a7, a7, 16
    slli	t1, t1, 24
    or	a6, t0, a6
    or	a7, t1, a7
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	t3, t3, 24
    lbu	s10, 0(s5)
    or	a4, a4, t2
    or	a5, t3, a5
    or	a6, a7, a6
    or	a4, a4, a5
    slli	a5, a4, 32
    li	a4, 115
    or	s6, a5, a6
    li	s11, 4
    bne	s10, a4, .LBB5_5
# %bb.3:                                # %next.129
    li	a5, 4
    j	.LBB5_6
.LBB5_4:
    li	a0, 0
    ret
.LBB5_5:
    .cfi_restore_state
    .cfi_remember_state
    addi	a5, s10, -100
    snez	a5, a5
    addi	a5, a5, -1
    andi	a5, a5, 5
.LBB5_6:                                # %next.129
    sd	a5, 32(sp)                      # 8-byte Folded Spill
    lbu	s8, 0(s6)
    beq	s8, a4, .LBB5_8
# %bb.7:
    addi	a5, s8, -100
    snez	a5, a5
    addi	a5, a5, -1
    andi	s11, a5, 5
.LBB5_8:                                # %next.129
    lbu	a5, 4(a2)
    sd	a5, 64(sp)                      # 8-byte Folded Spill
    lbu	s7, 5(a2)
    lbu	a5, 6(a2)
    sd	a5, 48(sp)                      # 8-byte Folded Spill
    lbu	a5, 7(a2)
    sd	a5, 40(sp)                      # 8-byte Folded Spill
    lbu	a5, 0(a2)
    sd	a5, 56(sp)                      # 8-byte Folded Spill
    lbu	s0, 1(a2)
    lbu	s9, 2(a2)
    lbu	s1, 3(a2)
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    beq	s10, a4, .LBB5_10
# %bb.9:                                # %next.129
    li	a2, 100
    bne	s10, a2, .LBB5_15
.LBB5_10:                               # %next.70.i
    mv	s2, a3
    mv	s3, a0
    addi	a0, s5, 1
    mv	s4, a1
    call	asmx_literal
    beqz	a0, .LBB5_84
# %bb.11:                               # %next.79.i
    mv	a1, s4
    lbu	a0, 1(s4)
    lbu	a2, 0(s4)
    lbu	a3, 2(s4)
    lbu	a4, 3(s4)
    lbu	a5, 5(s4)
    lbu	a6, 4(s4)
    lbu	a7, 6(s4)
    lbu	t0, 7(s4)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a2, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
.Lpcrel_hi5:
    auipc	a5, %got_pcrel_hi(arm_float_registers)
    or	a2, a2, a4
    ld	a4, %pcrel_lo(.Lpcrel_hi5)(a5)
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    slli	a2, a0, 2
    add	s4, a2, a4
    sltiu	a0, a0, 32
    snez	a2, s4
    and	a2, a2, a0
    mv	a0, s3
    mv	a3, s2
    beqz	a2, .LBB5_83
# %bb.12:                               # %bb.describe_input
    addi	a5, s8, -115
    beqz	s11, .LBB5_16
.LBB5_13:                               # %next.151
    lbu	a2, 0(s6)
    li	a4, 115
    beq	a2, a4, .LBB5_17
# %bb.14:                               # %next.151
    addi	a2, a2, -100
    snez	a2, a2
    addi	a2, a2, -1
    andi	a2, a2, 5
    xor	a2, a2, s11
    seqz	a2, a2
    beqz	a2, .LBB5_83
    j	.LBB5_18
.LBB5_15:
    li	s4, 0
    addi	a5, s8, -115
    bnez	s11, .LBB5_13
.LBB5_16:
    sd	a5, 16(sp)                      # 8-byte Folded Spill
    li	s3, 0
    j	.LBB5_20
.LBB5_17:
    seqz	a2, a5
    beqz	a2, .LBB5_83
.LBB5_18:                               # %next.70.i177
    sd	a5, 16(sp)                      # 8-byte Folded Spill
    sd	s4, 8(sp)                       # 8-byte Folded Spill
    mv	s2, a3
    mv	s3, a0
    addi	a0, s6, 1
    mv	s4, a1
    call	asmx_literal
    beqz	a0, .LBB5_84
# %bb.19:                               # %next.79.i181
    mv	a1, s4
    lbu	a0, 1(s4)
    lbu	a2, 0(s4)
    lbu	a3, 2(s4)
    lbu	a4, 3(s4)
    lbu	a5, 5(s4)
    lbu	a6, 4(s4)
    lbu	a7, 6(s4)
    lbu	t0, 7(s4)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a2, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
.Lpcrel_hi6:
    auipc	a5, %got_pcrel_hi(arm_float_registers)
    or	a2, a2, a4
    ld	a4, %pcrel_lo(.Lpcrel_hi6)(a5)
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    slli	a2, a0, 2
    add	a4, a4, a2
    sltiu	a0, a0, 32
    snez	a2, a4
    and	a2, a2, a0
    mv	a0, s3
    mv	s3, a4
    mv	a3, s2
    ld	s4, 8(sp)                       # 8-byte Folded Reload
    beqz	a2, .LBB5_83
.LBB5_20:                               # %bb.classify
    slli	s7, s7, 8
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 16
    ld	a4, 40(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 24
    slli	s0, s0, 8
    slli	s9, s9, 16
    slli	s1, s1, 24
    ld	a5, 64(sp)                      # 8-byte Folded Reload
    or	a5, s7, a5
    or	a2, a2, a4
    ld	a4, 56(sp)                      # 8-byte Folded Reload
    or	a4, a4, s0
    or	a6, s1, s9
    or	a5, a5, a2
    li	a7, 115
    or	a2, a6, a4
    slli	a4, a5, 32
    beq	s10, a7, .LBB5_22
# %bb.21:                               # %bb.classify
.Lpcrel_hi8:
    auipc	a5, %got_pcrel_hi(arm_float_f64)
    ld	s9, %pcrel_lo(.Lpcrel_hi8)(a5)
    j	.LBB5_23
.LBB5_22:
.Lpcrel_hi7:
    auipc	a5, %got_pcrel_hi(arm_float_f32)
    ld	s9, %pcrel_lo(.Lpcrel_hi7)(a5)
.LBB5_23:                               # %bb.classify
    li	a5, 4
    or	s7, a4, a2
    bne	a3, a5, .LBB5_63
# %bb.24:                               # %next.172
    mv	s0, a3
    mv	s2, a0
    mv	s1, a1
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(arm_float_fmov)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB5_28
# %bb.25:                               # %bb.move
    beqz	s4, .LBB5_34
# %bb.26:                               # %bb.move_into_float
    addi	a0, s10, -115
    seqz	s0, a0
    beqz	s3, .LBB5_37
# %bb.27:                               # %bb.move_same
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    bne	s11, a0, .LBB5_83
    j	.LBB5_39
.LBB5_28:                               # %next.180
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(arm_float_fcvt)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB5_42
# %bb.29:                               # %bb.convert
    li	a0, 0
    beqz	s4, .LBB5_84
# %bb.30:                               # %bb.convert
    beqz	s3, .LBB5_84
# %bb.31:                               # %bb.convert
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    beq	s11, a1, .LBB5_84
# %bb.32:                               # %next.400
    li	a0, 115
    beq	s10, a0, .LBB5_50
# %bb.33:                               # %next.400
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(arm_float_extend)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    j	.LBB5_51
.LBB5_34:                               # %next.355
    beqz	s3, .LBB5_83
# %bb.35:                               # %next.357
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    snez	a0, s0
    addi	a1, a0, 119
    mv	a0, s5
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB5_84
# %bb.36:
    mv	s4, a0
    seqz	s0, s0
    j	.LBB5_39
.LBB5_37:                               # %next.369
    snez	a0, a0
    addi	a1, a0, 119
    mv	a0, s6
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB5_84
# %bb.38:
    mv	s3, a0
.LBB5_39:                               # %bb.move_bits
    bnez	s0, .LBB5_41
# %bb.40:                               # %bb.move_bits
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(arm_float_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    j	.LBB5_51
.LBB5_41:
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(arm_float_move_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    j	.LBB5_51
.LBB5_42:                               # %next.188
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(arm_float_scvtf)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    mv	a0, s7
    call	asmx_streq
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    bnez	a0, .LBB5_44
# %bb.43:                               # %next.196
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(arm_float_ucvtf)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB5_55
.LBB5_44:                               # %bb.from_int
    li	a0, 0
    bnez	s11, .LBB5_84
# %bb.45:                               # %bb.from_int
    beqz	s4, .LBB5_84
# %bb.46:                               # %bb.gp_input
    lbu	s0, 0(s6)
    addi	a0, s0, -119
    snez	a0, a0
    addi	a1, a0, 119
    mv	a0, s6
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB5_84
# %bb.47:                               # %next.425
    mv	s3, a0
    li	a0, 119
    bne	s0, a0, .LBB5_85
# %bb.48:                               # %next.427
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a2, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    sb	a3, 20(s1)
    sb	a4, 21(s1)
    sb	a5, 22(s1)
    sb	a6, 23(s1)
    sb	s3, 16(s1)
    sb	a0, 17(s1)
    sb	a1, 18(s1)
    sb	a2, 19(s1)
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    beqz	s0, .LBB5_87
# %bb.49:                               # %next.427
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(arm_float_sign_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    j	.LBB5_88
.LBB5_50:
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(arm_float_truncate)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a0)
.LBB5_51:                               # %next.470
    mv	a2, s1
    mv	a0, s2
.LBB5_52:                               # %bb.single_operation
    srli	a3, s4, 8
    srli	a4, s4, 16
    srli	a5, s4, 24
    srli	a6, s4, 32
    srli	a7, s4, 40
    srli	t0, s4, 48
    srli	t1, s4, 56
    sb	a6, 12(a2)
    sb	a7, 13(a2)
    sb	t0, 14(a2)
    sb	t1, 15(a2)
    sb	s4, 8(a2)
    sb	a3, 9(a2)
    sb	a4, 10(a2)
    sb	a5, 11(a2)
    srli	a3, s3, 8
    srli	a4, s3, 16
    srli	a5, s3, 24
    srli	a6, s3, 32
    srli	a7, s3, 40
    srli	t0, s3, 48
    srli	t1, s3, 56
    sb	a6, 20(a2)
    sb	a7, 21(a2)
    sb	t0, 22(a2)
    sb	t1, 23(a2)
    sb	s3, 16(a2)
    sb	a3, 17(a2)
    sb	a4, 18(a2)
    sb	a5, 19(a2)
    mv	a3, s9
    call	asmx_render
    mv	a2, a0
.LBB5_53:                               # %bb.success
    lbu	a1, 0(s4)
    li	a3, 118
    li	a0, 1
    bne	a1, a3, .LBB5_84
# %bb.54:                               # %next.344
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(arm_float_clear_upper)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, a2
    mv	a2, s1
    mv	a3, s4
    call	asmx_render
    li	a0, 1
    j	.LBB5_84
.LBB5_55:                               # %next.204
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(arm_float_fcvtzs)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	s6, a0
    bnez	a0, .LBB5_57
# %bb.56:                               # %next.212
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(arm_float_fcvtzu)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	a3, s0
    mv	a1, s1
    mv	a2, a0
    mv	a0, s2
    beqz	a2, .LBB5_63
.LBB5_57:                               # %bb.to_int
    beqz	s3, .LBB5_83
# %bb.58:                               # %switch.early.test
    li	a1, 100
    li	a0, 0
    beq	s10, a1, .LBB5_84
# %bb.59:                               # %switch.early.test
    li	a1, 115
    beq	s10, a1, .LBB5_84
# %bb.60:                               # %next.455
    lbu	s0, 0(s5)
    addi	a0, s0, -119
    snez	a0, a0
    addi	a1, a0, 119
    mv	a0, s5
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB5_84
# %bb.61:                               # %next.470
    mv	s4, a0
    li	a0, 115
    beq	s8, a0, .LBB5_92
# %bb.62:                               # %next.470
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(arm_float_f64)
    ld	s9, %pcrel_lo(.Lpcrel_hi31)(a0)
    j	.LBB5_93
.LBB5_63:                               # %bb.common
    li	a2, 0
    beqz	s4, .LBB5_76
# %bb.64:                               # %bb.common
    beqz	s3, .LBB5_76
# %bb.65:                               # %bb.common
    mv	s5, a0
    mv	a0, a2
    ld	s8, 32(sp)                      # 8-byte Folded Reload
    bne	s8, s11, .LBB5_84
# %bb.66:                               # %next.234.preheader
    mv	s2, a3
    mv	s1, a1
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(arm_float_operations)
    ld	s6, %pcrel_lo(.Lpcrel_hi15)(a0)
.LBB5_67:                               # %next.234
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s7
    mv	a1, s6
    call	asmx_streq
    bnez	a0, .LBB5_69
# %bb.68:                               # %next.241
                                        #   in Loop: Header=BB5_67 Depth=1
    lbu	a1, 17(s6)
    addi	s6, s6, 17
    bnez	a1, .LBB5_67
    j	.LBB5_84
.LBB5_69:                               # %bb.operands
    lbu	s0, 16(s6)
    slli	a0, s0, 1
    addi	a0, a0, 2
    bne	s2, a0, .LBB5_83
# %bb.70:                               # %next.254
    li	a0, 1
    bne	s0, a0, .LBB5_77
# %bb.71:
    mv	s7, s3
    mv	s3, s4
    li	s4, 0
    li	a0, 0
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(arm_float_unary)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB5_72:                               # %bb.render
    li	s0, 0
.LBB5_73:                               # %bb.render
    addi	s6, s6, 8
    srli	a3, s6, 8
    srli	a4, s6, 16
    srli	a5, s6, 24
    srli	a6, s6, 32
    srli	a7, s6, 40
    srli	t0, s6, 48
    srli	t1, s6, 56
    mv	a2, s1
    sb	a6, 4(s1)
    sb	a7, 5(s1)
    sb	t0, 6(s1)
    sb	t1, 7(s1)
    sb	s6, 0(s1)
    sb	a3, 1(s1)
    sb	a4, 2(s1)
    sb	a5, 3(s1)
    srli	a3, s3, 8
    srli	a4, s3, 16
    srli	a5, s3, 24
    srli	a6, s3, 32
    srli	a7, s3, 40
    srli	t0, s3, 48
    srli	t1, s3, 56
    sb	a6, 12(s1)
    sb	a7, 13(s1)
    sb	t0, 14(s1)
    sb	t1, 15(s1)
    mv	s2, s3
    sb	s3, 8(s1)
    sb	a3, 9(s1)
    sb	a4, 10(s1)
    sb	a5, 11(s1)
    srli	a3, s7, 8
    srli	a4, s7, 16
    srli	a5, s7, 24
    srli	a6, s7, 32
    srli	a7, s7, 40
    srli	t0, s7, 48
    srli	t1, s7, 56
    sb	a6, 20(s1)
    sb	a7, 21(s1)
    sb	t0, 22(s1)
    sb	t1, 23(s1)
    sb	s7, 16(s1)
    sb	a3, 17(s1)
    sb	a4, 18(s1)
    sb	a5, 19(s1)
    srli	a3, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    srli	t1, a0, 56
    sb	a6, 28(s1)
    sb	a7, 29(s1)
    sb	t0, 30(s1)
    sb	t1, 31(s1)
    sb	a0, 24(s1)
    sb	a3, 25(s1)
    sb	a4, 26(s1)
    sb	a5, 27(s1)
    mv	a0, s5
    mv	a3, s9
    call	asmx_render
    mv	a2, a0
    beqz	s0, .LBB5_75
# %bb.74:                               # %next.328
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(arm_float_fused_tail)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, a2
    mv	a2, s1
    mv	a3, s4
    call	asmx_render
    mv	a2, a0
.LBB5_75:                               # %bb.success
    mv	s4, s2
    j	.LBB5_53
.LBB5_76:
    mv	a0, a2
    j	.LBB5_84
.LBB5_77:                               # %next.260
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    lbu	a1, 33(a0)
    lbu	a2, 32(a0)
    lbu	a3, 37(a0)
    lbu	a4, 38(a0)
    lbu	a5, 39(a0)
    lbu	a6, 36(a0)
    lbu	a7, 34(a0)
    lbu	t0, 35(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB5_83
# %bb.78:                               # %next.268
    lbu	a1, 41(a0)
    lbu	a2, 40(a0)
    lbu	a3, 45(a0)
    lbu	a4, 46(a0)
    lbu	a5, 47(a0)
    lbu	a6, 44(a0)
    lbu	a7, 42(a0)
    lbu	a0, 43(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	a1, s8
    mv	a2, s1
    call	asmx_arm_float_register
    beqz	a0, .LBB5_84
# %bb.79:                               # %next.279
    li	a1, 3
    bne	s0, a1, .LBB5_86
# %bb.80:                               # %bb.fused_operand
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    lbu	a2, 49(a1)
    lbu	a3, 48(a1)
    lbu	a4, 53(a1)
    lbu	a5, 54(a1)
    lbu	a6, 55(a1)
    lbu	a7, 52(a1)
    lbu	t0, 50(a1)
    lbu	t1, 51(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    lbu	a2, 0(a2)
    li	a3, 44
    bne	a2, a3, .LBB5_83
# %bb.81:                               # %next.292
    mv	s7, s3
    mv	s3, s4
    mv	s2, a0
    lbu	a0, 57(a1)
    lbu	a2, 56(a1)
    lbu	a3, 61(a1)
    lbu	a4, 62(a1)
    lbu	a5, 63(a1)
    lbu	a6, 60(a1)
    lbu	a7, 58(a1)
    lbu	a1, 59(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a1, a1, 24
    or	a1, a1, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	a1, s8
    mv	a2, s1
    call	asmx_arm_float_register
    beqz	a0, .LBB5_84
# %bb.82:
    mv	s4, a0
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(arm_float_fused_head)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
    li	s0, 1
    mv	a0, s2
    j	.LBB5_73
.LBB5_83:
    li	a0, 0
.LBB5_84:
    ld	ra, 168(sp)                     # 8-byte Folded Reload
    ld	s0, 160(sp)                     # 8-byte Folded Reload
    ld	s1, 152(sp)                     # 8-byte Folded Reload
    ld	s2, 144(sp)                     # 8-byte Folded Reload
    ld	s3, 136(sp)                     # 8-byte Folded Reload
    ld	s4, 128(sp)                     # 8-byte Folded Reload
    ld	s5, 120(sp)                     # 8-byte Folded Reload
    ld	s6, 112(sp)                     # 8-byte Folded Reload
    ld	s7, 104(sp)                     # 8-byte Folded Reload
    ld	s8, 96(sp)                      # 8-byte Folded Reload
    ld	s9, 88(sp)                      # 8-byte Folded Reload
    ld	s10, 80(sp)                     # 8-byte Folded Reload
    ld	s11, 72(sp)                     # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    .cfi_restore s8
    .cfi_restore s9
    .cfi_restore s10
    .cfi_restore s11
    addi	sp, sp, 176
    .cfi_def_cfa_offset 0
    ret
.LBB5_85:
    .cfi_restore_state
    mv	a0, s2
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    j	.LBB5_89
.LBB5_86:
    mv	s7, s3
    mv	s3, s4
    li	s4, 0
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(arm_float_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB5_72
.LBB5_87:
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(arm_float_zero_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
.LBB5_88:                               # %next.427
    mv	a0, s2
    mv	a2, s1
    li	a3, 0
    call	asmx_render
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(arm_float_integer)
    ld	s3, %pcrel_lo(.Lpcrel_hi27)(a1)
.LBB5_89:                               # %bb.from_int_cast
    beqz	s0, .LBB5_91
# %bb.90:                               # %bb.from_int_cast
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(arm_float_int_signed)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    mv	a2, s1
    j	.LBB5_52
.LBB5_91:
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(arm_float_int_unsigned)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s1
    j	.LBB5_52
.LBB5_92:
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(arm_float_f32)
    ld	s9, %pcrel_lo(.Lpcrel_hi30)(a0)
.LBB5_93:                               # %next.470
    li	a1, 119
    beq	s0, a1, .LBB5_95
# %bb.94:                               # %next.470
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(arm_float_to_signed)
    ld	a0, %pcrel_lo(.Lpcrel_hi33)(a0)
    j	.LBB5_96
.LBB5_95:
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(arm_float_to_signed32)
    ld	a0, %pcrel_lo(.Lpcrel_hi32)(a0)
.LBB5_96:                               # %next.470
    beq	s0, a1, .LBB5_98
# %bb.97:                               # %next.470
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(arm_float_to_unsigned)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
    j	.LBB5_99
.LBB5_98:
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(arm_float_to_unsigned32)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a1)
.LBB5_99:                               # %next.470
    beqz	s6, .LBB5_51
# %bb.100:                              # %next.470
    mv	a1, a0
    j	.LBB5_51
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
