    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	scalar_instruction              # -- Begin function scalar_instruction
    .p2align	1
    .type	scalar_instruction,@function
scalar_instruction:                     # @scalar_instruction
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    sd	s8, 0(sp)                       # 8-byte Folded Spill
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
    .cfi_remember_state
    mv	s0, a1
    mv	s2, a0
    li	s7, 0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(scalar_operations)
    ld	s5, %pcrel_lo(.Lpcrel_hi0)(a0)
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(scalar_narrow)
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(scalar_narrow_signed)
    ld	s3, %pcrel_lo(.Lpcrel_hi1)(a0)
    ld	s4, %pcrel_lo(.Lpcrel_hi2)(a1)
    li	s8, 8
    mv	s1, s5
    j	.LBB0_2
.LBB0_1:                                # %bb.next
                                        #   in Loop: Header=BB0_2 Depth=1
    lbu	a0, 8(s1)
    addi	s5, s1, 8
    addi	s7, s7, 1
    mv	s1, s5
    beqz	a0, .LBB0_11
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_8
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    bltu	s8, s7, .LBB0_1
# %bb.4:                                # %next.17
                                        #   in Loop: Header=BB0_2 Depth=1
    mv	a0, s5
    call	strlen
    mv	s6, a0
    mv	a0, s2
    mv	a1, s5
    mv	a2, s6
    call	strncmp
    bnez	a0, .LBB0_1
# %bb.5:                                # %next.29
                                        #   in Loop: Header=BB0_2 Depth=1
    add	s5, s2, s6
    mv	a0, s5
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB0_18
# %bb.6:                                # %next.40
                                        #   in Loop: Header=BB0_2 Depth=1
    mv	a0, s5
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB0_1
# %bb.7:                                # %bb.narrow_signed
    sltiu	a0, s7, 6
    xori	a0, a0, 1
    addiw	s3, a0, 768
    j	.LBB0_9
.LBB0_8:                                # %bb.plain
    sltiu	a0, s7, 6
    sltiu	a1, s7, 9
    xori	s3, a0, 1
    xori	a0, a1, 1
    add	s3, s3, a0
.LBB0_9:                                # %bb.found
    srli	a0, s1, 8
    srli	a1, s1, 16
    srli	a2, s1, 24
    srli	a3, s1, 32
    srli	a4, s1, 40
    srli	a5, s1, 48
    srli	a6, s1, 56
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s1, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a2, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    sb	a3, 12(s0)
    sb	a4, 13(s0)
    sb	a5, 14(s0)
    sb	a6, 15(s0)
    sb	s3, 8(s0)
    sb	a0, 9(s0)
    sb	a1, 10(s0)
    sb	a2, 11(s0)
    li	a0, 1
.LBB0_10:                               # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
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
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB0_11:                               # %next.72.preheader
    .cfi_restore_state
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(scalar_wide_arithmetic)
    ld	s1, %pcrel_lo(.Lpcrel_hi3)(a0)
    li	s3, 3
.LBB0_12:                               # %next.72
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_9
# %bb.13:                               # %next.79
                                        #   in Loop: Header=BB0_12 Depth=1
    lbu	a0, 8(s1)
    addi	s1, s1, 8
    addi	s3, s3, 1
    bnez	a0, .LBB0_12
# %bb.14:                               # %next.88.preheader
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(scalar_memory_operations)
    ld	s1, %pcrel_lo(.Lpcrel_hi4)(a0)
.LBB0_15:                               # %next.88
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_17
# %bb.16:                               # %next.95
                                        #   in Loop: Header=BB0_15 Depth=1
    lbu	a0, 9(s1)
    addi	s1, s1, 9
    bnez	a0, .LBB0_15
    j	.LBB0_10
.LBB0_17:                               # %bb.memory_found
    lbu	s3, 8(s1)
    j	.LBB0_9
.LBB0_18:                               # %bb.narrow_unsigned
    sltiu	a0, s7, 6
    xori	a0, a0, 1
    addiw	s3, a0, 256
    j	.LBB0_9
.Lfunc_end0:
    .size	scalar_instruction, .Lfunc_end0-scalar_instruction
    .cfi_endproc
                                        # -- End function
    .globl	scalar_has_wide_words           # -- Begin function scalar_has_wide_words
    .p2align	1
    .type	scalar_has_wide_words,@function
scalar_has_wide_words:                  # @scalar_has_wide_words
    .cfi_startproc
# %bb.0:                                # %entry
    beqz	a0, .LBB1_7
# %bb.1:                                # %bb.next.preheader
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    mv	s0, a0
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(scalar_wide_targets)
    ld	s1, %pcrel_lo(.Lpcrel_hi5)(a0)
    li	s3, 45
    j	.LBB1_3
.LBB1_2:                                # %bb.advance
                                        #   in Loop: Header=BB1_3 Depth=1
    add	s1, s1, s2
    lbu	a0, 1(s1)
    addi	s1, s1, 1
    beqz	a0, .LBB1_6
.LBB1_3:                                # %next.115
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    call	strlen
    mv	s2, a0
    mv	a0, s0
    mv	a1, s1
    mv	a2, s2
    call	strncmp
    bnez	a0, .LBB1_2
# %bb.4:                                # %next.127
                                        #   in Loop: Header=BB1_3 Depth=1
    add	a0, s0, s2
    lbu	a0, 0(a0)
    bne	a0, s3, .LBB1_2
# %bb.5:
    li	a0, 1
.LBB1_6:
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
.LBB1_7:                                # %common.ret
    ret
.Lfunc_end1:
    .size	scalar_has_wide_words, .Lfunc_end1-scalar_has_wide_words
    .cfi_endproc
                                        # -- End function
    .globl	scalar_soft_divide              # -- Begin function scalar_soft_divide
    .p2align	1
    .type	scalar_soft_divide,@function
scalar_soft_divide:                     # @scalar_soft_divide
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    mv	s1, a2
    mv	s0, a1
    andi	s2, a2, 1
    beqz	s2, .LBB2_2
# %bb.1:                                # %entry
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(ir_div_unsigned_inputs)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    j	.LBB2_3
.LBB2_2:
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(ir_div_signed_inputs)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
.LBB2_3:                                # %entry
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(ir_div_software)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(ir_div_soft_magnitude)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 4
    bltu	a1, s1, .LBB2_5
# %bb.4:                                # %entry
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(ir_div_soft_quotient)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    j	.LBB2_6
.LBB2_5:
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(ir_div_soft_remainder)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
.LBB2_6:                                # %entry
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    bnez	s2, .LBB2_9
# %bb.7:                                # %bb.apply_sign
    li	a1, 4
    bltu	a1, s1, .LBB2_10
# %bb.8:                                # %bb.apply_sign
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(ir_div_soft_quot_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    j	.LBB2_11
.LBB2_9:                                # %next.196
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(ir_div_soft_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    j	.LBB2_12
.LBB2_10:
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(ir_div_soft_rem_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
.LBB2_11:                               # %bb.apply_sign
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(ir_div_soft_sign_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
.LBB2_12:                               # %next.196
    mv	a2, s0
    li	a3, 0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end2:
    .size	scalar_soft_divide, .Lfunc_end2-scalar_soft_divide
    .cfi_endproc
                                        # -- End function
    .globl	scalar_soft_mulhi               # -- Begin function scalar_soft_mulhi
    .p2align	1
    .type	scalar_soft_mulhi,@function
scalar_soft_mulhi:                      # @scalar_soft_mulhi
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    mv	s1, a2
    mv	s0, a1
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(ir_mulhi_software)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 7
    beq	s1, a1, .LBB3_2
# %bb.1:                                # %entry
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(ir_mulhi_lsign)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    j	.LBB3_3
.LBB3_2:
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(ir_mulhi_lzero)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
.LBB3_3:                                # %entry
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 8
    beq	s1, a1, .LBB3_5
# %bb.4:                                # %entry
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(ir_mulhi_rzero)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
    j	.LBB3_6
.LBB3_5:
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(ir_mulhi_rsign)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
.LBB3_6:                                # %entry
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi21:
    auipc	a1, %got_pcrel_hi(ir_mulhi_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a1)
    mv	a2, s0
    li	a3, 0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end3:
    .size	scalar_soft_mulhi, .Lfunc_end3-scalar_soft_mulhi
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_scalar                # -- Begin function asmx_emit_scalar
    .p2align	1
    .type	asmx_emit_scalar,@function
asmx_emit_scalar:                       # @asmx_emit_scalar
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a6, a0
    li	a7, 4
    li	a0, 1
    bltu	a1, a7, .LBB4_43
# %bb.1:                                # %next.297
    addi	sp, sp, -240
    .cfi_def_cfa_offset 240
    sd	ra, 232(sp)                     # 8-byte Folded Spill
    sd	s0, 224(sp)                     # 8-byte Folded Spill
    sd	s1, 216(sp)                     # 8-byte Folded Spill
    sd	s2, 208(sp)                     # 8-byte Folded Spill
    sd	s3, 200(sp)                     # 8-byte Folded Spill
    sd	s4, 192(sp)                     # 8-byte Folded Spill
    sd	s5, 184(sp)                     # 8-byte Folded Spill
    sd	s6, 176(sp)                     # 8-byte Folded Spill
    sd	s7, 168(sp)                     # 8-byte Folded Spill
    sd	s8, 160(sp)                     # 8-byte Folded Spill
    sd	s9, 152(sp)                     # 8-byte Folded Spill
    sd	s10, 144(sp)                    # 8-byte Folded Spill
    sd	s11, 136(sp)                    # 8-byte Folded Spill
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
    lbu	a7, 17(a6)
    lbu	t0, 16(a6)
    lbu	t1, 21(a6)
    lbu	t2, 22(a6)
    lbu	t3, 23(a6)
    lbu	t4, 20(a6)
    lbu	t5, 18(a6)
    lbu	t6, 19(a6)
    slli	a7, a7, 8
    or	a7, a7, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t6, t5
    or	t0, t1, t0
    or	a7, t2, a7
    slli	t0, t0, 32
    or	a7, t0, a7
    lbu	a7, 0(a7)
    li	t0, 44
    bne	a7, t0, .LBB4_42
# %bb.2:                                # %next.305
    lbu	s8, 8(a2)
    lbu	t6, 9(a2)
    lbu	s6, 10(a2)
    lbu	s5, 11(a2)
    lbu	s7, 12(a2)
    lbu	s4, 13(a2)
    lbu	s9, 14(a2)
    lbu	s10, 15(a2)
    li	a7, 4
    addi	s1, a3, 96
    addi	s0, a3, 128
    beq	a1, a7, .LBB4_18
# %bb.3:                                # %next.305
    li	a7, 8
    addi	s2, a3, 32
    beq	a1, a7, .LBB4_9
# %bb.4:                                # %next.305
    li	a7, 6
    bne	a1, a7, .LBB4_42
# %bb.5:                                # %bb.binary
    lbu	a1, 33(a6)
    lbu	a7, 32(a6)
    lbu	t0, 37(a6)
    lbu	t1, 38(a6)
    lbu	t2, 39(a6)
    lbu	t3, 36(a6)
    lbu	t4, 34(a6)
    lbu	t5, 35(a6)
    slli	a1, a1, 8
    or	a1, a1, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a1, t1, a1
    slli	a7, a7, 32
    or	a1, a7, a1
    lbu	a1, 0(a1)
    li	a7, 44
    bne	a1, a7, .LBB4_42
# %bb.6:                                # %next.323
    sd	s2, 104(sp)                     # 8-byte Folded Spill
    sd	t6, 120(sp)                     # 8-byte Folded Spill
    sd	a5, 40(sp)                      # 8-byte Folded Spill
    sd	a3, 80(sp)                      # 8-byte Folded Spill
    mv	s3, a2
    sd	a4, 128(sp)                     # 8-byte Folded Spill
    lbu	a0, 1(a6)
    lbu	a1, 0(a6)
    lbu	a2, 5(a6)
    lbu	a3, 6(a6)
    lbu	a4, 7(a6)
    lbu	a5, 4(a6)
    lbu	a7, 2(a6)
    mv	s11, a6
    lbu	a6, 3(a6)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a7, a7, 16
    slli	a6, a6, 24
    or	a1, a6, a7
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	a1, s1
    call	scalar_instruction
    beqz	a0, .LBB4_41
# %bb.7:                                # %next.332
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    lbu	a0, 105(a1)
    lbu	a2, 104(a1)
    lbu	a3, 109(a1)
    lbu	a4, 110(a1)
    lbu	a5, 111(a1)
    lbu	a6, 108(a1)
    lbu	a7, 106(a1)
    lbu	t0, 107(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    andi	a0, a0, 64
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    sd	s7, 72(sp)                      # 8-byte Folded Spill
    sd	s8, 64(sp)                      # 8-byte Folded Spill
    sd	s9, 56(sp)                      # 8-byte Folded Spill
    sd	s10, 48(sp)                     # 8-byte Folded Spill
    sd	s4, 96(sp)                      # 8-byte Folded Spill
    sd	s6, 88(sp)                      # 8-byte Folded Spill
    sd	s5, 112(sp)                     # 8-byte Folded Spill
    beqz	a0, .LBB4_27
# %bb.8:                                # %next.332
    li	a0, 8
    j	.LBB4_28
.LBB4_9:                                # %bb.selection
    sd	s2, 104(sp)                     # 8-byte Folded Spill
    sd	t6, 120(sp)                     # 8-byte Folded Spill
    sd	s5, 112(sp)                     # 8-byte Folded Spill
    mv	s5, a3
    mv	s3, a2
    sd	a4, 128(sp)                     # 8-byte Folded Spill
    lbu	a0, 1(a6)
    lbu	a1, 0(a6)
    lbu	a2, 5(a6)
    lbu	a3, 6(a6)
    lbu	a4, 7(a6)
    lbu	a5, 4(a6)
    lbu	a7, 2(a6)
    mv	s11, a6
    lbu	a6, 3(a6)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a7, a7, 16
    slli	a6, a6, 24
    or	a1, a6, a7
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi52:
    auipc	a1, %got_pcrel_hi(scalar_select)
    ld	a1, %pcrel_lo(.Lpcrel_hi52)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_41
# %bb.10:                               # %next.756
    lbu	a0, 33(s11)
    lbu	a2, 32(s11)
    lbu	a3, 37(s11)
    lbu	a4, 38(s11)
    lbu	a5, 39(s11)
    lbu	a6, 36(s11)
    lbu	a7, 34(s11)
    lbu	t0, 35(s11)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a4, 0(a0)
    li	a3, 44
    li	a0, 1
    bne	a4, a3, .LBB4_42
# %bb.11:                               # %next.764
    mv	a1, s11
    lbu	a4, 49(s11)
    lbu	a5, 48(s11)
    lbu	a6, 53(s11)
    lbu	a7, 54(s11)
    lbu	t0, 55(s11)
    lbu	t1, 52(s11)
    lbu	t2, 50(s11)
    lbu	t3, 51(s11)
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
    bne	a4, a3, .LBB4_42
# %bb.12:                               # %next.772
    mv	a2, s3
    lbu	a0, 25(a1)
    lbu	a3, 24(a1)
    lbu	a4, 29(a1)
    lbu	a5, 30(a1)
    lbu	a6, 31(a1)
    lbu	a7, 28(a1)
    lbu	t0, 26(a1)
    lbu	a1, 27(a1)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
    mv	a1, s5
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB4_41
# %bb.13:                               # %next.785
    lbu	a1, 41(s11)
    lbu	a2, 40(s11)
    lbu	a3, 45(s11)
    lbu	a4, 46(s11)
    lbu	a5, 47(s11)
    lbu	a6, 44(s11)
    lbu	a7, 42(s11)
    lbu	a0, 43(s11)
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
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    mv	a2, s3
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB4_41
# %bb.14:                               # %next.798
    lbu	a1, 57(s11)
    lbu	a2, 56(s11)
    lbu	a3, 61(s11)
    lbu	a4, 62(s11)
    lbu	a5, 63(s11)
    lbu	a6, 60(s11)
    lbu	a7, 58(s11)
    lbu	a0, 59(s11)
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
    addi	a1, s5, 64
    or	a0, a0, a2
    sd	a1, 40(sp)                      # 8-byte Folded Spill
    mv	a2, s3
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB4_41
# %bb.15:                               # %next.813
    sd	s6, 88(sp)                      # 8-byte Folded Spill
    sd	s4, 96(sp)                      # 8-byte Folded Spill
    srli	a0, s5, 8
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    srli	a0, s5, 16
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, s5, 24
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    lbu	a7, 16(s3)
    lbu	s2, 17(s3)
    lbu	a5, 18(s3)
    lbu	a6, 19(s3)
    lbu	t1, 20(s3)
    lbu	t2, 21(s3)
    lbu	t3, 22(s3)
    lbu	t4, 23(s3)
    srli	a1, s5, 32
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    slli	t5, s2, 8
    or	t5, t5, a7
    slli	t6, a5, 16
    sd	s0, 80(sp)                      # 8-byte Folded Spill
    slli	s0, a6, 24
    slli	s4, t2, 8
    mv	a3, s7
    slli	s7, t3, 16
    mv	a4, s8
    slli	s8, t4, 24
    or	s4, s4, t1
    or	s7, s8, s7
    or	t6, s0, t6
    or	s0, s7, s4
    or	t5, t6, t5
    slli	s0, s0, 32
    srli	t6, s5, 40
    or	t5, s0, t5
    srli	s0, s5, 48
    addi	t5, t5, 1
    srli	s4, s5, 56
    srli	s7, t5, 32
    srli	s8, t5, 8
    mv	a2, s9
    srli	s9, t5, 24
    mv	a1, s10
    srli	s10, t5, 16
    srli	ra, t5, 40
    srli	a0, t5, 56
    srli	s6, t5, 48
    sb	s7, 20(s3)
    mv	s7, a3
    sb	ra, 21(s3)
    sb	s6, 22(s3)
    sb	a0, 23(s3)
    sb	t5, 16(s3)
    sb	s8, 17(s3)
    mv	s8, a4
    sb	s10, 18(s3)
    mv	s10, a1
    sb	s9, 19(s3)
    mv	s9, a2
    sb	t1, 100(s5)
    sb	t2, 101(s5)
    sb	t3, 102(s5)
    sb	t4, 103(s5)
    sb	a7, 96(s5)
    sb	s2, 97(s5)
    sb	a5, 98(s5)
    sb	a6, 99(s5)
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    sb	a0, 108(s5)
    sb	t6, 109(s5)
    sb	s0, 110(s5)
    ld	s0, 80(sp)                      # 8-byte Folded Reload
    sb	s4, 111(s5)
    sb	s5, 104(s5)
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    sb	a0, 105(s5)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    sb	a0, 106(s5)
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    sb	a0, 107(s5)
    ld	a7, 104(sp)                     # 8-byte Folded Reload
    srli	a0, a7, 8
    srli	a1, a7, 16
    srli	a2, a7, 24
    srli	a3, a7, 32
    srli	a4, a7, 40
    srli	a5, a7, 48
    srli	a6, a7, 56
    sb	a3, 116(s5)
    sb	a4, 117(s5)
    sb	a5, 118(s5)
    sb	a6, 119(s5)
    sb	a7, 112(s5)
    sb	a0, 113(s5)
    sb	a1, 114(s5)
    sb	a2, 115(s5)
    ld	a7, 40(sp)                      # 8-byte Folded Reload
    srli	a0, a7, 8
    srli	a1, a7, 16
    srli	a2, a7, 24
    srli	a3, a7, 32
    srli	a4, a7, 40
    srli	a5, a7, 48
    srli	a6, a7, 56
    sb	a3, 124(s5)
    sb	a4, 125(s5)
    sb	a5, 126(s5)
    sb	a6, 127(s5)
    sb	a7, 120(s5)
    sb	a0, 121(s5)
    sb	a1, 122(s5)
    sb	a2, 123(s5)
.Lpcrel_hi53:
    auipc	a0, %got_pcrel_hi(ir_scalar_select)
    ld	a1, %pcrel_lo(.Lpcrel_hi53)(a0)
.LBB4_16:                               # %bb.assign
    mv	a0, s0
.LBB4_17:                               # %bb.assign
    mv	a2, s1
    li	a3, 0
    j	.LBB4_34
.LBB4_18:                               # %bb.move
    sd	t6, 120(sp)                     # 8-byte Folded Spill
    sd	s6, 88(sp)                      # 8-byte Folded Spill
    sd	s4, 96(sp)                      # 8-byte Folded Spill
    mv	s4, a3
    mv	s3, a2
    sd	a4, 128(sp)                     # 8-byte Folded Spill
    lbu	a0, 1(a6)
    lbu	a1, 0(a6)
    lbu	a2, 5(a6)
    lbu	a3, 6(a6)
    lbu	a4, 7(a6)
    lbu	a5, 4(a6)
    lbu	a7, 2(a6)
    mv	s11, a6
    lbu	a6, 3(a6)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a7, a7, 16
    slli	a6, a6, 24
    or	a1, a6, a7
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s6, a2, a0
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(scalar_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB4_22
# %bb.19:                               # %bb.direct_move
    lbu	a1, 25(s11)
    lbu	a2, 24(s11)
    lbu	a3, 29(s11)
    lbu	a4, 30(s11)
    lbu	a5, 31(s11)
    lbu	a6, 28(s11)
    lbu	a7, 26(s11)
    lbu	a0, 27(s11)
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
    mv	a1, s4
    mv	a2, s3
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB4_41
# %bb.20:                               # %next.722
    sd	s5, 112(sp)                     # 8-byte Folded Spill
    lbu	a0, 9(s11)
    lbu	a1, 8(s11)
    lbu	a2, 13(s11)
    lbu	a3, 14(s11)
    lbu	a4, 15(s11)
    lbu	a5, 12(s11)
    lbu	a6, 10(s11)
    lbu	a7, 11(s11)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s5, a2, a0
    mv	a0, s5
    mv	a1, s3
    ld	a2, 128(sp)                     # 8-byte Folded Reload
    call	asmx_write_register
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB4_42
# %bb.21:                               # %next.733
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 108(s4)
    sb	a4, 109(s4)
    sb	a5, 110(s4)
    sb	a6, 111(s4)
    sb	s4, 104(s4)
    sb	a0, 105(s4)
    sb	a1, 106(s4)
    sb	a2, 107(s4)
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(ir_scalar_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
    mv	a0, s0
    j	.LBB4_37
.LBB4_22:                               # %next.651
    sd	s5, 112(sp)                     # 8-byte Folded Spill
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(scalar_move32)
    ld	a1, %pcrel_lo(.Lpcrel_hi46)(a0)
    mv	a0, s6
    call	asmx_streq
    mv	s5, a0
    bnez	a0, .LBB4_24
# %bb.23:                               # %next.659
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(scalar_move32s)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB4_41
.LBB4_24:                               # %bb.narrow_move
    lbu	a1, 25(s11)
    lbu	a2, 24(s11)
    lbu	a3, 29(s11)
    lbu	a4, 30(s11)
    lbu	a5, 31(s11)
    lbu	a6, 28(s11)
    lbu	a7, 26(s11)
    lbu	a0, 27(s11)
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
    mv	a1, s4
    mv	a2, s3
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB4_41
# %bb.25:                               # %next.680
    sd	s10, 48(sp)                     # 8-byte Folded Spill
    sd	s9, 56(sp)                      # 8-byte Folded Spill
    sd	s8, 64(sp)                      # 8-byte Folded Spill
    sd	s7, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 80(sp)                      # 8-byte Folded Spill
    srli	s2, s4, 8
    srli	a0, s4, 16
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    srli	a2, s4, 24
    lbu	a3, 16(s3)
    lbu	a4, 17(s3)
    lbu	a5, 18(s3)
    lbu	a6, 19(s3)
    lbu	t1, 20(s3)
    lbu	t2, 21(s3)
    lbu	t3, 22(s3)
    lbu	t4, 23(s3)
    srli	a7, s4, 32
    slli	t5, a4, 8
    or	t5, t5, a3
    slli	t6, a5, 16
    slli	s6, a6, 24
    slli	s7, t2, 8
    slli	s8, t3, 16
    slli	s9, t4, 24
    or	s7, s7, t1
    or	s8, s9, s8
    or	t6, s6, t6
    or	s6, s8, s7
    or	t5, t6, t5
    slli	s6, s6, 32
    srli	t6, s4, 40
    or	t5, s6, t5
    srli	s6, s4, 48
    addi	t5, t5, 1
    srli	s7, s4, 56
    srli	s8, t5, 32
    srli	s9, t5, 8
    srli	s10, t5, 24
    srli	ra, t5, 16
    srli	a0, t5, 40
    srli	a1, t5, 56
    srli	s0, t5, 48
    sb	s8, 20(s3)
    sb	a0, 21(s3)
    sb	s0, 22(s3)
    sb	a1, 23(s3)
    sb	t5, 16(s3)
    sb	s9, 17(s3)
    sb	ra, 18(s3)
    sb	s10, 19(s3)
    sb	t1, 100(s4)
    sb	t2, 101(s4)
    sb	t3, 102(s4)
    sb	t4, 103(s4)
    sb	a3, 96(s4)
    sb	a4, 97(s4)
    sb	a5, 98(s4)
    sb	a6, 99(s4)
    sb	a7, 108(s4)
    sb	t6, 109(s4)
    sb	s6, 110(s4)
    sb	s7, 111(s4)
    sb	s4, 104(s4)
    sb	s2, 105(s4)
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    sb	a0, 106(s4)
    sb	a2, 107(s4)
    beqz	s5, .LBB4_31
# %bb.26:                               # %next.680
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(ir_zero_extend)
    ld	a3, %pcrel_lo(.Lpcrel_hi49)(a0)
    j	.LBB4_32
.LBB4_27:
    li	a0, 24
.LBB4_28:                               # %next.332
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    mv	a2, s3
    add	a0, a0, s11
    lbu	a4, 0(a0)
    lbu	a5, 1(a0)
    lbu	a6, 4(a0)
    lbu	a7, 5(a0)
    lbu	t0, 6(a0)
    lbu	t1, 7(a0)
    lbu	s2, 100(a1)
    lbu	s4, 101(a1)
    lbu	s7, 102(a1)
    lbu	s8, 103(a1)
    lbu	t2, 2(a0)
    lbu	a0, 3(a0)
    slli	a5, a5, 8
    or	a4, a4, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, a7, a6
    or	a6, t1, t0
    lbu	s5, 96(a1)
    lbu	s9, 97(a1)
    lbu	s6, 98(a1)
    lbu	s10, 99(a1)
    slli	t2, t2, 16
    slli	a0, a0, 24
    or	a0, a0, t2
    or	a5, a6, a5
    or	a0, a0, a4
    slli	a5, a5, 32
    or	a0, a0, a5
    call	asmx_read_operand
    bnez	a0, .LBB4_41
# %bb.29:                               # %next.354
    sd	s2, 8(sp)                       # 8-byte Folded Spill
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    sd	s5, 16(sp)                      # 8-byte Folded Spill
    beqz	a0, .LBB4_39
# %bb.30:                               # %next.354
    li	a0, 24
    j	.LBB4_40
.LBB4_31:
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(ir_sign_extend)
    ld	a3, %pcrel_lo(.Lpcrel_hi48)(a0)
.LBB4_32:                               # %next.680
    ld	s0, 80(sp)                      # 8-byte Folded Reload
    ld	s7, 72(sp)                      # 8-byte Folded Reload
    ld	s8, 64(sp)                      # 8-byte Folded Reload
    ld	s9, 56(sp)                      # 8-byte Folded Reload
    ld	s10, 48(sp)                     # 8-byte Folded Reload
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(ir_narrow_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a0)
    mv	a0, s0
.LBB4_33:                               # %bb.assign
    mv	a2, s1
.LBB4_34:                               # %bb.assign
    call	asmx_render
.LBB4_35:                               # %bb.assign
    mv	s4, a0
    lbu	a0, 9(s11)
    lbu	a1, 8(s11)
    lbu	a2, 13(s11)
    lbu	a3, 14(s11)
    lbu	a4, 15(s11)
    lbu	a5, 12(s11)
    lbu	a6, 10(s11)
    lbu	a7, 11(s11)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s5, a2, a0
    mv	a0, s5
    mv	a1, s3
    ld	a2, 128(sp)                     # 8-byte Folded Reload
    call	asmx_write_register
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB4_42
# %bb.36:                               # %next.852
.Lpcrel_hi54:
    auipc	a0, %got_pcrel_hi(ir_scalar_assign)
    ld	a1, %pcrel_lo(.Lpcrel_hi54)(a0)
    mv	a0, s4
.LBB4_37:                               # %bb.write
    mv	a2, s1
    mv	a3, s5
    call	asmx_render
.LBB4_38:                               # %bb.write
    ld	a0, 120(sp)                     # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 88(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 112(sp)                     # 8-byte Folded Reload
    slli	a2, a2, 24
    or	a0, a0, s8
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    slli	a4, s9, 16
    slli	a5, s10, 24
    or	a3, a3, s7
    or	a4, a4, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a1, a3, 32
    or	a1, a1, a0
    mv	a0, s0
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    j	.LBB4_42
.LBB4_39:
    li	a0, 40
.LBB4_40:                               # %next.354
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    mv	a2, s3
    add	a0, a0, s11
    lbu	a1, 1(a0)
    lbu	a4, 0(a0)
    lbu	a5, 5(a0)
    lbu	a6, 6(a0)
    lbu	a7, 7(a0)
    lbu	t0, 4(a0)
    lbu	t1, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a0, a0, 24
    or	a0, a0, t1
    or	a4, a4, a5
    or	a0, a0, a1
    slli	a4, a4, 32
    or	a0, a0, a4
    ld	s5, 104(sp)                     # 8-byte Folded Reload
    mv	a1, s5
    call	asmx_read_operand
    beqz	a0, .LBB4_44
.LBB4_41:
    li	a0, 1
.LBB4_42:
    ld	ra, 232(sp)                     # 8-byte Folded Reload
    ld	s0, 224(sp)                     # 8-byte Folded Reload
    ld	s1, 216(sp)                     # 8-byte Folded Reload
    ld	s2, 208(sp)                     # 8-byte Folded Reload
    ld	s3, 200(sp)                     # 8-byte Folded Reload
    ld	s4, 192(sp)                     # 8-byte Folded Reload
    ld	s5, 184(sp)                     # 8-byte Folded Reload
    ld	s6, 176(sp)                     # 8-byte Folded Reload
    ld	s7, 168(sp)                     # 8-byte Folded Reload
    ld	s8, 160(sp)                     # 8-byte Folded Reload
    ld	s9, 152(sp)                     # 8-byte Folded Reload
    ld	s10, 144(sp)                    # 8-byte Folded Reload
    ld	s11, 136(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 240
    .cfi_def_cfa_offset 0
.LBB4_43:                               # %common.ret
    ret
.LBB4_44:                               # %next.368
    .cfi_restore_state
    slli	s4, s4, 8
    slli	s7, s7, 16
    slli	s8, s8, 24
    slli	s9, s9, 8
    slli	s6, s6, 16
    slli	s10, s10, 24
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    or	a0, s4, a0
    or	t0, s8, s7
    lbu	a2, 16(s3)
    lbu	a3, 17(s3)
    lbu	a4, 18(s3)
    lbu	a5, 19(s3)
    lbu	a6, 20(s3)
    lbu	a7, 21(s3)
    lbu	t1, 22(s3)
    lbu	t2, 23(s3)
    ld	t3, 16(sp)                      # 8-byte Folded Reload
    or	t3, s9, t3
    or	t4, s10, s6
    slli	t5, a4, 16
    slli	t6, a5, 24
    or	a0, t0, a0
    or	t0, t6, t5
    slli	t5, t1, 16
    slli	t6, t2, 24
    slli	s4, a7, 8
    or	t5, t6, t5
    slli	t6, a3, 8
    or	s4, s4, a6
    or	t5, t5, s4
    or	t6, t6, a2
    or	t0, t0, t6
    slli	t5, t5, 32
    or	t3, t4, t3
    or	t5, t5, t0
    slli	a0, a0, 32
    addi	t0, t5, 1
    or	a0, a0, t3
    srli	t3, t0, 32
    srli	t4, t0, 40
    sb	t3, 20(s3)
    srli	t3, t0, 48
    sb	t4, 21(s3)
    srli	t4, t0, 56
    sb	t3, 22(s3)
    srli	t3, t0, 8
    sb	t4, 23(s3)
    srli	t4, t0, 16
    sb	t3, 17(s3)
    sb	t0, 16(s3)
    srli	t0, t0, 24
    sb	t4, 18(s3)
    sb	t0, 19(s3)
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    sb	a6, 100(a1)
    sb	a7, 101(a1)
    sb	t1, 102(a1)
    sb	t2, 103(a1)
    sb	a2, 96(a1)
    sb	a3, 97(a1)
    srli	a3, a1, 8
    sb	a4, 98(a1)
    srli	a2, a1, 32
    sb	a5, 99(a1)
    srli	a4, a1, 40
    sb	a2, 108(a1)
    srli	a2, a1, 48
    sb	a4, 109(a1)
    srli	a4, a1, 56
    sb	a2, 110(a1)
    srli	a5, a1, 16
    sb	a4, 111(a1)
    srli	a2, a1, 24
    sb	a3, 105(a1)
    sb	a5, 106(a1)
    srli	a3, s5, 32
    srli	a4, s5, 40
    sb	a3, 116(a1)
    srli	a3, s5, 48
    sb	a4, 117(a1)
    srli	a4, s5, 56
    sb	a3, 118(a1)
    srli	a3, s5, 8
    sb	a4, 119(a1)
    srli	a4, s5, 16
    sb	a3, 113(a1)
    sb	s5, 112(a1)
    srli	a3, s5, 24
    sb	a4, 114(a1)
    sb	a3, 115(a1)
    srli	a3, a0, 32
    srli	a4, a0, 40
    sb	a3, 124(a1)
    srli	a3, a0, 48
    sb	a4, 125(a1)
    srli	a4, a0, 56
    sb	a3, 126(a1)
    srli	a3, a0, 8
    sb	a4, 127(a1)
    srli	a4, a0, 16
    sb	a3, 121(a1)
    sb	a0, 120(a1)
    srli	a0, a0, 24
    sb	a4, 122(a1)
    sb	a0, 123(a1)
    ld	s6, 24(sp)                      # 8-byte Folded Reload
    andi	a0, s6, 80
    sb	a2, 107(a1)
    sb	a1, 104(a1)
    beqz	a0, .LBB4_47
# %bb.45:                               # %bb.address
    mv	s5, t5
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(ir_scalar_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a0)
    mv	a0, s0
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    andi	s4, s6, 15
    ld	s7, 72(sp)                      # 8-byte Folded Reload
    ld	s8, 64(sp)                      # 8-byte Folded Reload
    ld	s9, 56(sp)                      # 8-byte Folded Reload
    ld	s10, 48(sp)                     # 8-byte Folded Reload
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    bnez	a1, .LBB4_55
# %bb.46:                               # %next.602
    andi	a3, s6, 32
    mv	a1, s1
    mv	a2, s4
    mv	a4, s5
    call	asmx_render_load
    j	.LBB4_35
.LBB4_47:                               # %next.391
    andi	a0, s6, 256
    ld	s7, 72(sp)                      # 8-byte Folded Reload
    ld	s8, 64(sp)                      # 8-byte Folded Reload
    ld	s9, 56(sp)                      # 8-byte Folded Reload
    ld	s10, 48(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB4_57
# %bb.48:                               # %next.395
    li	a0, 6
    bgeu	a0, s6, .LBB4_59
# %bb.49:                               # %bb.mulhi
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    call	scalar_has_wide_words
    beqz	a0, .LBB4_71
# %bb.50:                               # %next.505
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(ir_zero_extend)
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(ir_sign_extend)
    ld	s5, %pcrel_lo(.Lpcrel_hi35)(a0)
    ld	s4, %pcrel_lo(.Lpcrel_hi34)(a1)
    li	a0, 7
    mv	a3, s5
    beq	s6, a0, .LBB4_52
# %bb.51:                               # %next.505
    mv	a3, s4
.LBB4_52:                               # %next.505
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(ir_mulhi_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a0)
    mv	a0, s0
    mv	a2, s1
    call	asmx_render
    li	a1, 8
    beq	s6, a1, .LBB4_54
# %bb.53:                               # %next.505
    mv	s4, s5
.LBB4_54:                               # %next.505
.Lpcrel_hi37:
    auipc	a1, %got_pcrel_hi(ir_mulhi_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a1)
    mv	a2, s1
    mv	a3, s4
    j	.LBB4_34
.LBB4_55:                               # %bb.write_memory
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    lbu	a0, 41(s11)
    lbu	a1, 40(s11)
    lbu	a2, 45(s11)
    lbu	a3, 46(s11)
    lbu	a4, 47(s11)
    lbu	a5, 44(s11)
    lbu	a6, 42(s11)
    lbu	a7, 43(s11)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a1, a1, a0
    slli	a2, a2, 32
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    addi	s6, a0, 64
    or	a0, a2, a1
    mv	a1, s6
    mv	a2, s3
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB4_42
# %bb.56:                               # %next.630
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    mv	a1, s1
    mv	a2, s4
    mv	a3, s5
    mv	a4, s6
    call	asmx_render_store
    j	.LBB4_38
.LBB4_57:                               # %bb.narrow_alu
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(ir_narrow_inputs)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a0)
    mv	a0, s0
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    andi	a1, s6, 1
    beqz	a1, .LBB4_63
# %bb.58:                               # %bb.narrow_alu
.Lpcrel_hi40:
    auipc	a1, %got_pcrel_hi(ir_narrow_shift)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a1)
    j	.LBB4_64
.LBB4_59:                               # %next.399
    li	a0, 2
    bgeu	a0, s6, .LBB4_68
# %bb.60:                               # %bb.divide
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(ir_div_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s0
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    mv	s4, a0
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    call	scalar_has_wide_words
    beqz	a0, .LBB4_72
# %bb.61:                               # %next.429
    andi	a0, s6, 1
    beqz	a0, .LBB4_76
# %bb.62:                               # %next.429
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(ir_div_unsigned)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
    j	.LBB4_77
.LBB4_63:
.Lpcrel_hi39:
    auipc	a1, %got_pcrel_hi(ir_narrow_plain)
    ld	a1, %pcrel_lo(.Lpcrel_hi39)(a1)
.LBB4_64:                               # %bb.narrow_alu
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    andi	a1, s6, 512
    beqz	a1, .LBB4_66
# %bb.65:                               # %bb.narrow_alu
.Lpcrel_hi42:
    auipc	a1, %got_pcrel_hi(ir_sign_extend)
    ld	a3, %pcrel_lo(.Lpcrel_hi42)(a1)
    j	.LBB4_67
.LBB4_66:
.Lpcrel_hi41:
    auipc	a1, %got_pcrel_hi(ir_zero_extend)
    ld	a3, %pcrel_lo(.Lpcrel_hi41)(a1)
.LBB4_67:                               # %bb.narrow_alu
.Lpcrel_hi43:
    auipc	a1, %got_pcrel_hi(ir_narrow_extend)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a1)
    j	.LBB4_33
.LBB4_68:                               # %next.403
    beqz	s6, .LBB4_74
# %bb.69:                               # %next.403
    li	a0, 2
    bne	s6, a0, .LBB4_75
# %bb.70:                               # %bb.compare
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(ir_compare)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    j	.LBB4_16
.LBB4_71:                               # %bb.soft_mulhi
    mv	a0, s0
    mv	a1, s1
    mv	a2, s6
    call	scalar_soft_mulhi
    j	.LBB4_35
.LBB4_72:                               # %bb.soft_divide
    mv	a0, s4
    mv	a1, s1
    mv	a2, s6
    call	scalar_soft_divide
    li	a1, 4
    bltu	a1, s6, .LBB4_82
# %bb.73:                               # %bb.soft_divide
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(ir_div_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    j	.LBB4_17
.LBB4_74:
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(ir_scalar)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    j	.LBB4_16
.LBB4_75:                               # %next.403
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(ir_shift)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a0)
    j	.LBB4_16
.LBB4_76:
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(ir_div_signed)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
.LBB4_77:                               # %next.429
    mv	a0, s4
    mv	a2, s1
    li	a3, 0
    call	asmx_render
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(ir_div_operation)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a2, 4
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    beq	a1, a2, .LBB4_79
# %bb.78:                               # %next.429
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(ir_div_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a1)
    j	.LBB4_80
.LBB4_79:
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(ir_div_negate)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
.LBB4_80:                               # %next.429
    ld	a3, 24(sp)                      # 8-byte Folded Reload
    bgeu	a2, a3, .LBB4_17
# %bb.81:
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(ir_div_remainder)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
    j	.LBB4_17
.LBB4_82:
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(ir_div_remainder)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
    j	.LBB4_17
.Lfunc_end4:
    .size	asmx_emit_scalar, .Lfunc_end4-asmx_emit_scalar
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_address               # -- Begin function asmx_emit_address
    .p2align	1
    .type	asmx_emit_address,@function
asmx_emit_address:                      # @asmx_emit_address
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -96
    .cfi_def_cfa_offset 96
    sd	ra, 88(sp)                      # 8-byte Folded Spill
    sd	s0, 80(sp)                      # 8-byte Folded Spill
    sd	s1, 72(sp)                      # 8-byte Folded Spill
    sd	s2, 64(sp)                      # 8-byte Folded Spill
    sd	s3, 56(sp)                      # 8-byte Folded Spill
    sd	s4, 48(sp)                      # 8-byte Folded Spill
    sd	s5, 40(sp)                      # 8-byte Folded Spill
    sd	s6, 32(sp)                      # 8-byte Folded Spill
    sd	s7, 24(sp)                      # 8-byte Folded Spill
    sd	s8, 16(sp)                      # 8-byte Folded Spill
    sd	s9, 8(sp)                       # 8-byte Folded Spill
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
    mv	s2, a5
    mv	s0, a2
    mv	a2, a0
    ori	a5, a1, 2
    li	a6, 6
    li	a0, 1
    bne	a5, a6, .LBB5_21
# %bb.1:                                # %next.887
    lbu	a5, 17(a2)
    lbu	a6, 16(a2)
    lbu	a7, 21(a2)
    lbu	t0, 22(a2)
    lbu	t1, 23(a2)
    lbu	t2, 20(a2)
    lbu	t3, 18(a2)
    lbu	t4, 19(a2)
    slli	a5, a5, 8
    or	a5, a5, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a5, t0, a5
    slli	a6, a6, 32
    or	a5, a6, a5
    lbu	a5, 0(a5)
    li	a6, 44
    bne	a5, a6, .LBB5_21
# %bb.2:                                # %next.895
    mv	s5, a1
    mv	s4, a3
    mv	s1, a4
    lbu	a0, 25(a2)
    lbu	a1, 24(a2)
    lbu	a3, 29(a2)
    lbu	a4, 30(a2)
    lbu	a5, 31(a2)
    lbu	a6, 28(a2)
    lbu	a7, 26(a2)
    mv	s6, a2
    lbu	a2, 27(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a2, a2, 24
    or	a2, a2, a7
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a2, a1, 32
    addi	a1, s0, 104
    or	s3, a2, a0
    mv	a0, s3
    call	asmx_symbols_find
    beqz	a0, .LBB5_12
# %bb.3:                                # %bb.known
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	a0, 3(a0)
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
    lbu	a1, -7(a0)
    lbu	a2, -8(a0)
    lbu	a3, -6(a0)
    lbu	a0, -5(a0)
    slli	a1, a1, 8
    slli	a3, a3, 16
    or	a1, a1, a2
    slli	a0, a0, 24
    slli	a1, a1, 48
    or	a0, a0, a3
    srli	a1, a1, 48
    or	a1, a1, a0
    li	a0, 1
    slli	a1, a1, 32
    slli	a2, a0, 32
    srli	a1, a1, 32
    addi	a2, a2, -2
    xor	a2, a2, a1
    seqz	a2, a2
    bne	s2, a2, .LBB5_21
# %bb.4:                                # %next.932
    li	a0, 6
    bne	s5, a0, .LBB5_14
# %bb.5:                                # %next.934
    li	a0, 1
    slli	a2, a0, 32
    addi	a3, a2, -2
    bltu	a1, a3, .LBB5_21
# %bb.6:                                # %next.938
    mv	a2, s6
    lbu	a1, 33(s6)
    lbu	a3, 32(s6)
    lbu	a4, 37(s6)
    lbu	a5, 38(s6)
    lbu	a6, 39(s6)
    lbu	a7, 36(s6)
    lbu	t0, 34(s6)
    lbu	t1, 35(s6)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a1, a1, a5
    slli	a3, a3, 32
    or	a3, a3, a1
    lbu	s5, 0(a3)
    li	a4, 45
    mv	a1, s4
    beq	s5, a4, .LBB5_8
# %bb.7:                                # %next.938
    li	a4, 43
    bne	s5, a4, .LBB5_21
.LBB5_8:                                # %next.951
    lbu	a3, 1(a3)
    bnez	a3, .LBB5_21
# %bb.9:                                # %next.955
    lbu	a0, 41(a2)
    lbu	a3, 40(a2)
    lbu	a4, 45(a2)
    lbu	a5, 46(a2)
    lbu	a6, 47(a2)
    lbu	a7, 44(a2)
    lbu	t0, 42(a2)
    lbu	a2, 43(a2)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a2, a2, 24
    or	a2, a2, t0
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    call	asmx_literal
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB5_21
# %bb.10:                               # %next.964
    mv	a0, s4
    lbu	a1, 1(s4)
    lbu	a2, 0(s4)
    lbu	a3, 2(s4)
    lbu	a4, 3(s4)
    slli	a1, a1, 8
    lbu	a5, 5(s4)
    lbu	a6, 6(s4)
    lbu	a7, 7(s4)
    lbu	t0, 4(s4)
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a5, t0
    or	a4, a7, a6
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a2, a2, 32
    li	a3, 45
    or	a1, a1, a2
    bne	s5, a3, .LBB5_15
# %bb.11:
    neg	a1, a1
    j	.LBB5_15
.LBB5_12:                               # %next.906
    addi	s5, s5, -6
    seqz	a0, s5
    snez	a1, s2
    or	a0, a0, a1
    bnez	a0, .LBB5_17
# %bb.13:                               # %next.910
    addi	a1, s0, 112
    mv	a0, s3
    call	asmx_find_contract
    beqz	a0, .LBB5_17
.LBB5_14:
    li	a1, 0
    mv	a0, s4
.LBB5_15:                               # %bb.emit
    lbu	a2, 17(s0)
    lbu	a3, 18(s0)
    lbu	a4, 19(s0)
    lbu	a5, 16(s0)
    lbu	a6, 21(s0)
    lbu	a7, 22(s0)
    lbu	t0, 23(s0)
    lbu	t1, 20(s0)
    slli	t2, a2, 8
    slli	t3, a3, 16
    slli	t4, a4, 24
    or	t2, t2, a5
    slli	t5, a6, 8
    slli	t6, a7, 16
    slli	s4, t0, 24
    or	t5, t5, t1
    or	t6, s4, t6
    or	t3, t4, t3
    or	t4, t6, t5
    or	t2, t3, t2
    slli	t4, t4, 32
    addi	s5, a0, 96
    or	t2, t4, t2
    addi	s4, a0, 128
    addi	t2, t2, 1
    srli	t3, t2, 32
    srli	t4, t2, 8
    srli	t5, t2, 24
    srli	t6, t2, 16
    srli	s7, t2, 40
    srli	s8, t2, 56
    srli	s9, t2, 48
    sb	t3, 20(s0)
    sb	s7, 21(s0)
    sb	s9, 22(s0)
    sb	s8, 23(s0)
    sb	t2, 16(s0)
    sb	t4, 17(s0)
    sb	t6, 18(s0)
    sb	t5, 19(s0)
    sb	t1, 100(a0)
    sb	a6, 101(a0)
    sb	a7, 102(a0)
    sb	t0, 103(a0)
    sb	a5, 96(a0)
    sb	a2, 97(a0)
    sb	a3, 98(a0)
    sb	a4, 99(a0)
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 108(a0)
    sb	a6, 109(a0)
    sb	a7, 110(a0)
    sb	t0, 111(a0)
    sb	a1, 104(a0)
    sb	a2, 105(a0)
    sb	a3, 106(a0)
    sb	a4, 107(a0)
    beqz	s2, .LBB5_18
# %bb.16:                               # %bb.emit
.Lpcrel_hi56:
    auipc	a0, %got_pcrel_hi(ir_tls_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi56)(a0)
    j	.LBB5_19
.LBB5_17:
    li	a0, 1
    j	.LBB5_21
.LBB5_18:
.Lpcrel_hi55:
    auipc	a0, %got_pcrel_hi(ir_symbol_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi55)(a0)
.LBB5_19:                               # %bb.emit
    mv	a0, s4
    mv	a2, s5
    mv	a3, s3
    call	asmx_render
    mv	s2, a0
    lbu	a0, 9(s6)
    lbu	a1, 8(s6)
    lbu	a2, 13(s6)
    lbu	a3, 14(s6)
    lbu	a4, 15(s6)
    lbu	a5, 12(s6)
    lbu	a6, 10(s6)
    lbu	a7, 11(s6)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s3, a2, a0
    mv	a0, s3
    mv	a1, s0
    mv	a2, s1
    call	asmx_write_register
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB5_21
# %bb.20:                               # %next.1015
.Lpcrel_hi57:
    auipc	a0, %got_pcrel_hi(ir_scalar_assign)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a0)
    mv	a0, s2
    mv	a2, s5
    mv	a3, s3
    call	asmx_render
    lbu	a0, 9(s0)
    lbu	a1, 8(s0)
    lbu	a2, 13(s0)
    lbu	a3, 14(s0)
    lbu	a4, 15(s0)
    lbu	a5, 12(s0)
    lbu	a6, 10(s0)
    lbu	a7, 11(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s4
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
.LBB5_21:                               # %common.ret
    ld	ra, 88(sp)                      # 8-byte Folded Reload
    ld	s0, 80(sp)                      # 8-byte Folded Reload
    ld	s1, 72(sp)                      # 8-byte Folded Reload
    ld	s2, 64(sp)                      # 8-byte Folded Reload
    ld	s3, 56(sp)                      # 8-byte Folded Reload
    ld	s4, 48(sp)                      # 8-byte Folded Reload
    ld	s5, 40(sp)                      # 8-byte Folded Reload
    ld	s6, 32(sp)                      # 8-byte Folded Reload
    ld	s7, 24(sp)                      # 8-byte Folded Reload
    ld	s8, 16(sp)                      # 8-byte Folded Reload
    ld	s9, 8(sp)                       # 8-byte Folded Reload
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end5:
    .size	asmx_emit_address, .Lfunc_end5-asmx_emit_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_scalar_return         # -- Begin function asmx_emit_scalar_return
    .p2align	1
    .type	asmx_emit_scalar_return,@function
asmx_emit_scalar_return:                # @asmx_emit_scalar_return
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -112
    .cfi_def_cfa_offset 112
    sd	ra, 104(sp)                     # 8-byte Folded Spill
    sd	s0, 96(sp)                      # 8-byte Folded Spill
    sd	s1, 88(sp)                      # 8-byte Folded Spill
    sd	s2, 80(sp)                      # 8-byte Folded Spill
    sd	s3, 72(sp)                      # 8-byte Folded Spill
    sd	s4, 64(sp)                      # 8-byte Folded Spill
    sd	s5, 56(sp)                      # 8-byte Folded Spill
    sd	s6, 48(sp)                      # 8-byte Folded Spill
    sd	s7, 40(sp)                      # 8-byte Folded Spill
    sd	s8, 32(sp)                      # 8-byte Folded Spill
    sd	s9, 24(sp)                      # 8-byte Folded Spill
    sd	s10, 16(sp)                     # 8-byte Folded Spill
    sd	s11, 8(sp)                      # 8-byte Folded Spill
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
    lbu	s4, 8(a3)
    lbu	s10, 9(a3)
    lbu	s8, 10(a3)
    lbu	s9, 11(a3)
    lbu	s3, 12(a3)
    lbu	s7, 13(a3)
    lbu	s5, 14(a3)
    lbu	s6, 15(a3)
    li	a6, 6
    bne	a2, a6, .LBB6_4
# %bb.1:                                # %bb.void_value
    li	a6, 1
    bne	a1, a6, .LBB6_6
# %bb.2:
.Lpcrel_hi59:
    auipc	a0, %got_pcrel_hi(ir_return_void)
    ld	a0, %pcrel_lo(.Lpcrel_hi59)(a0)
.LBB6_3:                                # %bb.write_return
    slli	s10, s10, 8
    slli	s8, s8, 16
    slli	s9, s9, 24
    or	a1, s10, s4
    slli	s7, s7, 8
    slli	s5, s5, 16
    slli	s6, s6, 24
    or	a2, s7, s3
    or	a3, s6, s5
    or	a4, s9, s8
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a2, a2, 32
    or	a1, a1, a2
    call	fputs
    addi	a0, a0, 1
    seqz	a6, a0
    j	.LBB6_6
.LBB6_4:                                # %next.1049
    li	a7, 2
    li	a6, 1
    bne	a1, a7, .LBB6_6
# %bb.5:                                # %next.1053
    mv	s0, a2
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a6, 13(a0)
    lbu	a7, 14(a0)
    lbu	t0, 15(a0)
    lbu	t1, 12(a0)
    lbu	t2, 10(a0)
    lbu	a0, 11(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	a0, a0, 24
    or	a0, a0, t2
    or	a2, a6, a2
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	s1, a4
    mv	a1, a4
    mv	s2, a3
    mv	a2, a3
    mv	a3, a5
    call	asmx_read_operand
    li	a6, 1
    beqz	a0, .LBB6_7
.LBB6_6:                                # %common.ret
    mv	a0, a6
    ld	ra, 104(sp)                     # 8-byte Folded Reload
    ld	s0, 96(sp)                      # 8-byte Folded Reload
    ld	s1, 88(sp)                      # 8-byte Folded Reload
    ld	s2, 80(sp)                      # 8-byte Folded Reload
    ld	s3, 72(sp)                      # 8-byte Folded Reload
    ld	s4, 64(sp)                      # 8-byte Folded Reload
    ld	s5, 56(sp)                      # 8-byte Folded Reload
    ld	s6, 48(sp)                      # 8-byte Folded Reload
    ld	s7, 40(sp)                      # 8-byte Folded Reload
    ld	s8, 32(sp)                      # 8-byte Folded Reload
    ld	s9, 24(sp)                      # 8-byte Folded Reload
    ld	s10, 16(sp)                     # 8-byte Folded Reload
    ld	s11, 8(sp)                      # 8-byte Folded Reload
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
    addi	sp, sp, 112
    .cfi_def_cfa_offset 0
    ret
.LBB6_7:                                # %next.1066
    .cfi_restore_state
    lbu	a0, 17(s2)
    lbu	a1, 18(s2)
    lbu	a2, 19(s2)
    lbu	a3, 16(s2)
    lbu	a4, 21(s2)
    lbu	a5, 22(s2)
    lbu	a6, 23(s2)
    lbu	a7, 20(s2)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a4, a3, a0
    addi	a0, a4, 1
    srli	a1, a0, 32
    srli	a2, a0, 8
    srli	a3, a0, 24
    srli	a5, a0, 16
    srli	a6, a0, 40
    srli	a7, a0, 56
    srli	t0, a0, 48
    sb	a1, 20(s2)
    sb	a6, 21(s2)
    sb	t0, 22(s2)
    sb	a7, 23(s2)
    sb	a0, 16(s2)
    sb	a2, 17(s2)
    sb	a5, 18(s2)
    sb	a3, 19(s2)
    mv	a3, s1
    addi	s1, s1, 96
    addi	a0, a3, 128
    li	a5, 1
    mv	s11, a0
    mv	a1, s1
    mv	a2, s0
    call	asmx_render_cast
    li	a6, 1
    beqz	a0, .LBB6_6
# %bb.8:                                # %next.1091
    mv	s2, a0
    mv	a0, s0
    call	asmx_llvm_type
    mv	a3, a0
.Lpcrel_hi58:
    auipc	a0, %got_pcrel_hi(ir_return_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi58)(a0)
    mv	a0, s2
    mv	a2, s1
    call	asmx_render
    mv	a0, s11
    j	.LBB6_3
.Lfunc_end6:
    .size	asmx_emit_scalar_return, .Lfunc_end6-asmx_emit_scalar_return
    .cfi_endproc
                                        # -- End function
    .type	scalar_operations,@object       # @scalar_operations
    .section	.rodata,"a",@progbits
    .globl	scalar_operations
scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"
    .size	scalar_operations, 153

    .type	scalar_memory_operations,@object # @scalar_memory_operations
    .globl	scalar_memory_operations
scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"
    .size	scalar_memory_operations, 100

    .type	scalar_narrow,@object           # @scalar_narrow
    .globl	scalar_narrow
scalar_narrow:
    .asciz	"32"
    .size	scalar_narrow, 3

    .type	scalar_narrow_signed,@object    # @scalar_narrow_signed
    .globl	scalar_narrow_signed
scalar_narrow_signed:
    .asciz	"32s"
    .size	scalar_narrow_signed, 4

    .type	scalar_wide_arithmetic,@object  # @scalar_wide_arithmetic
    .globl	scalar_wide_arithmetic
scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"
    .size	scalar_wide_arithmetic, 57

    .type	scalar_wide_targets,@object     # @scalar_wide_targets
    .globl	scalar_wide_targets
scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"
    .size	scalar_wide_targets, 97

    .type	ir_zero_extend,@object          # @ir_zero_extend
    .globl	ir_zero_extend
ir_zero_extend:
    .asciz	"zext"
    .size	ir_zero_extend, 5

    .type	ir_sign_extend,@object          # @ir_sign_extend
    .globl	ir_sign_extend
ir_sign_extend:
    .asciz	"sext"
    .size	ir_sign_extend, 5

    .type	ir_scalar,@object               # @ir_scalar
    .globl	ir_scalar
ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"
    .size	ir_scalar, 25

    .type	ir_shift,@object                # @ir_shift
    .globl	ir_shift
ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"
    .size	ir_shift, 53

    .type	ir_compare,@object              # @ir_compare
    .globl	ir_compare
ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"
    .size	ir_compare, 61

    .type	ir_narrow_inputs,@object        # @ir_narrow_inputs
    .globl	ir_narrow_inputs
ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"
    .size	ir_narrow_inputs, 68

    .type	ir_narrow_plain,@object         # @ir_narrow_plain
    .globl	ir_narrow_plain
ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"
    .size	ir_narrow_plain, 43

    .type	ir_narrow_shift,@object         # @ir_narrow_shift
    .globl	ir_narrow_shift
ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"
    .size	ir_narrow_shift, 81

    .type	ir_narrow_extend,@object        # @ir_narrow_extend
    .globl	ir_narrow_extend
ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"
    .size	ir_narrow_extend, 36

    .type	ir_scalar_address,@object       # @ir_scalar_address
    .globl	ir_scalar_address
ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"
    .size	ir_scalar_address, 70

    .type	ir_scalar_assign,@object        # @ir_scalar_assign
    .globl	ir_scalar_assign
ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	ir_scalar_assign, 30

    .type	ir_div_zero,@object             # @ir_div_zero
    .globl	ir_div_zero
ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"
    .size	ir_div_zero, 35

    .type	ir_div_signed,@object           # @ir_div_signed
    .globl	ir_div_signed
ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"
    .size	ir_div_signed, 138

    .type	ir_div_unsigned,@object         # @ir_div_unsigned
    .globl	ir_div_unsigned
ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"
    .size	ir_div_unsigned, 54

    .type	ir_div_operation,@object        # @ir_div_operation
    .globl	ir_div_operation
ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"
    .size	ir_div_operation, 39

    .type	ir_div_negate,@object           # @ir_div_negate
    .globl	ir_div_negate
ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"
    .size	ir_div_negate, 172

    .type	ir_div_word,@object             # @ir_div_word
    .globl	ir_div_word
ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"
    .size	ir_div_word, 57

    .type	ir_div_remainder,@object        # @ir_div_remainder
    .globl	ir_div_remainder
ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"
    .size	ir_div_remainder, 57

    .type	ir_mulhi_left,@object           # @ir_mulhi_left
    .globl	ir_mulhi_left
ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"
    .size	ir_mulhi_left, 35

    .type	ir_mulhi_right,@object          # @ir_mulhi_right
    .globl	ir_mulhi_right
ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"
    .size	ir_mulhi_right, 165

    .type	ir_div_unsigned_inputs,@object  # @ir_div_unsigned_inputs
    .globl	ir_div_unsigned_inputs
ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"
    .size	ir_div_unsigned_inputs, 62

    .type	ir_div_signed_inputs,@object    # @ir_div_signed_inputs
    .globl	ir_div_signed_inputs
ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"
    .size	ir_div_signed_inputs, 224

    .type	ir_div_software,@object         # @ir_div_software
    .globl	ir_div_software
ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"
    .size	ir_div_software, 968

    .type	ir_div_soft_quot_sign,@object   # @ir_div_soft_quot_sign
    .globl	ir_div_soft_quot_sign
ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"
    .size	ir_div_soft_quot_sign, 51

    .type	ir_div_soft_rem_sign,@object    # @ir_div_soft_rem_sign
    .globl	ir_div_soft_rem_sign
ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"
    .size	ir_div_soft_rem_sign, 43

    .type	ir_div_soft_quotient,@object    # @ir_div_soft_quotient
    .globl	ir_div_soft_quotient
ir_div_soft_quotient:
    .asciz	"%quot_out.#0"
    .size	ir_div_soft_quotient, 13

    .type	ir_div_soft_remainder,@object   # @ir_div_soft_remainder
    .globl	ir_div_soft_remainder
ir_div_soft_remainder:
    .asciz	"%rem_out.#0"
    .size	ir_div_soft_remainder, 12

    .type	ir_div_soft_sign_result,@object # @ir_div_soft_sign_result
    .globl	ir_div_soft_sign_result
ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"
    .size	ir_div_soft_sign_result, 115

    .type	ir_div_soft_result,@object      # @ir_div_soft_result
    .globl	ir_div_soft_result
ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"
    .size	ir_div_soft_result, 45

    .type	ir_div_soft_magnitude,@object   # @ir_div_soft_magnitude
    .globl	ir_div_soft_magnitude
ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "
    .size	ir_div_soft_magnitude, 33

    .type	ir_mulhi_software,@object       # @ir_mulhi_software
    .globl	ir_mulhi_software
ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"
    .size	ir_mulhi_software, 658

    .type	ir_mulhi_lsign,@object          # @ir_mulhi_lsign
    .globl	ir_mulhi_lsign
ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"
    .size	ir_mulhi_lsign, 82

    .type	ir_mulhi_lzero,@object          # @ir_mulhi_lzero
    .globl	ir_mulhi_lzero
ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_lzero, 35

    .type	ir_mulhi_rsign,@object          # @ir_mulhi_rsign
    .globl	ir_mulhi_rsign
ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"
    .size	ir_mulhi_rsign, 82

    .type	ir_mulhi_rzero,@object          # @ir_mulhi_rzero
    .globl	ir_mulhi_rzero
ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_rzero, 35

    .type	ir_mulhi_result,@object         # @ir_mulhi_result
    .globl	ir_mulhi_result
ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"
    .size	ir_mulhi_result, 116

    .type	scalar_move,@object             # @scalar_move
    .globl	scalar_move
scalar_move:
    .asciz	"mov"
    .size	scalar_move, 4

    .type	scalar_move32,@object           # @scalar_move32
    .globl	scalar_move32
scalar_move32:
    .asciz	"mov32"
    .size	scalar_move32, 6

    .type	scalar_move32s,@object          # @scalar_move32s
    .globl	scalar_move32s
scalar_move32s:
    .asciz	"mov32s"
    .size	scalar_move32s, 7

    .type	scalar_select,@object           # @scalar_select
    .globl	scalar_select
scalar_select:
    .asciz	"select"
    .size	scalar_select, 7

    .type	ir_scalar_move,@object          # @ir_scalar_move
    .globl	ir_scalar_move
ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"
    .size	ir_scalar_move, 27

    .type	ir_narrow_move,@object          # @ir_narrow_move
    .globl	ir_narrow_move
ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"
    .size	ir_narrow_move, 67

    .type	ir_scalar_select,@object        # @ir_scalar_select
    .globl	ir_scalar_select
ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"
    .size	ir_scalar_select, 77

    .type	ir_symbol_address,@object       # @ir_symbol_address
    .globl	ir_symbol_address
ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_symbol_address, 69

    .type	ir_tls_address,@object          # @ir_tls_address
    .globl	ir_tls_address
ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_tls_address, 132

    .type	ir_return_value,@object         # @ir_return_value
    .globl	ir_return_value
ir_return_value:
    .asciz	"  ret #s %out.#0\n"
    .size	ir_return_value, 18

    .type	ir_return_void,@object          # @ir_return_void
    .globl	ir_return_void
ir_return_void:
    .asciz	"  ret void\n"
    .size	ir_return_void, 12

    .section	".note.GNU-stack","",@progbits
