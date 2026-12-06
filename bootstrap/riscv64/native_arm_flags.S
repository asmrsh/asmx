    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	flag_operand_width              # -- Begin function flag_operand_width
    .p2align	1
    .type	flag_operand_width,@function
flag_operand_width:                     # @flag_operand_width
# %bb.0:                                # %entry
    lbu	a0, 0(a0)
    addi	a1, a0, -119
    zext.b	a1, a1
    sltiu	a1, a1, 2
    neg	a1, a1
    and	a0, a0, a1
    zext.b	a0, a0
    ret
.Lfunc_end0:
    .size	flag_operand_width, .Lfunc_end0-flag_operand_width
                                        # -- End function
    .globl	flag_arithmetic_ir              # -- Begin function flag_arithmetic_ir
    .p2align	1
    .type	flag_arithmetic_ir,@function
flag_arithmetic_ir:                     # @flag_arithmetic_ir
    .cfi_startproc
# %bb.0:                                # %entry
    slli	a6, a5, 1
    addi	a6, a6, 4
    bne	a3, a6, .LBB1_10
# %bb.1:                                # %next.29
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
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_remember_state
    lbu	a3, 9(a2)
    lbu	a6, 8(a2)
    lbu	a7, 13(a2)
    lbu	t0, 14(a2)
    lbu	t1, 15(a2)
    lbu	t2, 12(a2)
    lbu	t3, 10(a2)
    lbu	t4, 11(a2)
    slli	a3, a3, 8
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a3, t0, a3
    slli	a6, a6, 32
    or	s2, a6, a3
    lbu	a3, 0(s2)
    addi	a6, a3, -119
    zext.b	a6, a6
    sltiu	a6, a6, 2
    neg	a6, a6
    and	a3, a6, a3
    zext.b	s0, a3
    beqz	s0, .LBB1_8
# %bb.2:                                # %next.40
    lbu	a3, 17(a2)
    lbu	a6, 16(a2)
    lbu	a7, 21(a2)
    lbu	t0, 22(a2)
    lbu	t1, 23(a2)
    lbu	t2, 20(a2)
    lbu	t3, 18(a2)
    lbu	t4, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a3, t0, a3
    slli	a6, a6, 32
    or	a3, a6, a3
    lbu	a6, 0(a3)
    li	a3, 44
    bne	a6, a3, .LBB1_8
# %bb.3:                                # %next.48
    slli	s4, a5, 4
    add	s4, s4, a2
    lbu	a2, 17(s4)
    lbu	a6, 16(s4)
    lbu	a7, 21(s4)
    lbu	t0, 22(s4)
    lbu	t1, 23(s4)
    lbu	t2, 20(s4)
    lbu	t3, 18(s4)
    lbu	t4, 19(s4)
    slli	a2, a2, 8
    or	a2, a2, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a2, t0, a2
    slli	a6, a6, 32
    or	a2, a6, a2
    lbu	a2, 0(a2)
    bne	a2, a3, .LBB1_8
# %bb.4:                                # %next.59
    mv	s7, a0
    mv	s6, a4
    mv	s5, a5
    lbu	a0, 9(s4)
    lbu	a2, 8(s4)
    lbu	a3, 13(s4)
    lbu	a4, 14(s4)
    lbu	a5, 15(s4)
    lbu	a6, 12(s4)
    lbu	a7, 10(s4)
    lbu	t0, 11(s4)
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
    li	a3, 2
    mv	a2, a1
    mv	a1, s0
    mv	s1, a2
    call	asmx_risc_operand
    beqz	a0, .LBB1_9
# %bb.5:                                # %next.72
    mv	s3, a0
    lbu	a0, 25(s4)
    lbu	a1, 24(s4)
    lbu	a2, 29(s4)
    lbu	a3, 30(s4)
    lbu	a4, 31(s4)
    lbu	a5, 28(s4)
    lbu	a6, 26(s4)
    lbu	a7, 27(s4)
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
    or	a0, a0, a2
    li	a3, 2
    mv	a1, s0
    mv	a2, s1
    call	asmx_risc_operand
    beqz	a0, .LBB1_9
# %bb.6:                                # %next.87
    mv	s4, a0
    beqz	s5, .LBB1_11
# %bb.7:                                # %next.89
    mv	a0, s2
    mv	a1, s0
    mv	a2, s1
    call	asmx_arm_register
    mv	s2, a0
    mv	a0, s7
    bnez	s2, .LBB1_12
.LBB1_8:
    li	a0, 0
.LBB1_9:
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB1_10:
    li	a0, 0
    ret
.LBB1_11:
    .cfi_restore_state
    li	s2, 0
    mv	a0, s7
.LBB1_12:                               # %bb.inputs
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    sb	a4, 12(s1)
    sb	a5, 13(s1)
    sb	a6, 14(s1)
    sb	a7, 15(s1)
    sb	s3, 8(s1)
    sb	a1, 9(s1)
    sb	a2, 10(s1)
    sb	a3, 11(s1)
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 20(s1)
    sb	a5, 21(s1)
    sb	a6, 22(s1)
    sb	a7, 23(s1)
    li	s3, 119
    sb	s4, 16(s1)
    sb	a1, 17(s1)
    sb	a2, 18(s1)
    sb	a3, 19(s1)
    beq	s0, s3, .LBB1_14
# %bb.13:                               # %bb.inputs
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(flag_inputs64)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    j	.LBB1_15
.LBB1_14:
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(flag_inputs32)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
.LBB1_15:                               # %bb.inputs
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a1, 1
    mv	a3, s6
    beq	s6, a1, .LBB1_17
# %bb.16:                               # %bb.inputs
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(flag_sub)
    ld	a2, %pcrel_lo(.Lpcrel_hi3)(a1)
    j	.LBB1_18
.LBB1_17:
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(flag_add)
    ld	a2, %pcrel_lo(.Lpcrel_hi2)(a1)
.LBB1_18:                               # %bb.inputs
    li	s4, 2
    mv	a1, s1
    bne	a3, s4, .LBB1_20
# %bb.19:
.Lpcrel_hi4:
    auipc	a2, %got_pcrel_hi(flag_and)
    ld	a2, %pcrel_lo(.Lpcrel_hi4)(a2)
.LBB1_20:                               # %bb.inputs
    srli	a3, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t1, a2, 56
    sb	a6, 4(a1)
    sb	a7, 5(a1)
    sb	t0, 6(a1)
    sb	t1, 7(a1)
    sb	a2, 0(a1)
    sb	a3, 1(a1)
    sb	a4, 2(a1)
    sb	a5, 3(a1)
    beq	s0, s3, .LBB1_22
# %bb.21:                               # %bb.inputs
    li	a2, 63
    j	.LBB1_23
.LBB1_22:
    li	a2, 31
.LBB1_23:                               # %bb.inputs
    sb	zero, 28(a1)
    sb	zero, 29(a1)
    sb	zero, 30(a1)
    sb	zero, 31(a1)
    sb	a2, 24(a1)
    sb	zero, 25(a1)
    sb	zero, 26(a1)
    sb	zero, 27(a1)
    beq	s0, s3, .LBB1_25
# %bb.24:                               # %bb.inputs
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(flag_width64)
    ld	a3, %pcrel_lo(.Lpcrel_hi6)(a1)
    j	.LBB1_26
.LBB1_25:
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(flag_width32)
    ld	a3, %pcrel_lo(.Lpcrel_hi5)(a1)
.LBB1_26:                               # %bb.inputs
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(flag_calculate)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    mv	a2, s1
    call	asmx_render
    bne	s6, s4, .LBB1_28
# %bb.27:                               # %bb.logical_flags
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(flag_no_overflow)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    j	.LBB1_32
.LBB1_28:                               # %next.161
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(flag_arithmetic)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a1, 1
    beq	s6, a1, .LBB1_30
# %bb.29:                               # %next.161
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(flag_subtraction)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    j	.LBB1_31
.LBB1_30:
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(flag_addition)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
.LBB1_31:                               # %next.161
    mv	a2, s1
    li	a3, 0
    call	asmx_render
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(flag_overflow)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
.LBB1_32:                               # %bb.write_register
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    beqz	s5, .LBB1_9
# %bb.33:                               # %next.204
    lbu	a1, 0(s2)
    li	a3, 48
    beq	a1, a3, .LBB1_9
# %bb.34:                               # %next.210
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(flag_assign)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, a2
    mv	a2, s1
    mv	a3, s2
    call	asmx_render
    li	a0, 1
    j	.LBB1_9
.Lfunc_end1:
    .size	flag_arithmetic_ir, .Lfunc_end1-flag_arithmetic_ir
    .cfi_endproc
                                        # -- End function
    .globl	flag_fp_ir                      # -- Begin function flag_fp_ir
    .p2align	1
    .type	flag_fp_ir,@function
flag_fp_ir:                             # @flag_fp_ir
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -64
    .cfi_def_cfa_offset 64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_remember_state
    mv	s0, a1
    li	a1, 4
    bne	a3, a1, .LBB2_5
# %bb.1:                                # %next.230
    mv	s1, a2
    mv	s3, a0
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a2, 13(a2)
    lbu	a3, 14(s1)
    lbu	a4, 15(s1)
    lbu	a5, 12(s1)
    lbu	a6, 10(s1)
    lbu	a7, 11(s1)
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
    or	a0, a0, a2
    lbu	s4, 0(a0)
    addi	a1, s4, -115
    seqz	a1, a1
    xori	s2, a1, 5
    mv	a1, s2
    mv	a2, s0
    call	asmx_arm_float_register
    beqz	a0, .LBB2_6
# %bb.2:                                # %next.247
    lbu	a1, 17(s1)
    lbu	a2, 16(s1)
    lbu	a3, 21(s1)
    lbu	a4, 22(s1)
    lbu	a5, 23(s1)
    lbu	a6, 20(s1)
    lbu	a7, 18(s1)
    lbu	t0, 19(s1)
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
    bne	a1, a2, .LBB2_5
# %bb.3:                                # %next.255
    mv	s5, a0
    lbu	a0, 25(s1)
    lbu	a1, 24(s1)
    lbu	a2, 29(s1)
    lbu	a3, 30(s1)
    lbu	a4, 31(s1)
    lbu	a5, 28(s1)
    lbu	a6, 26(s1)
    lbu	a7, 27(s1)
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
    or	s1, a2, a0
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(flag_zero_float)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB2_7
# %bb.4:
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(flag_zero_bits)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    j	.LBB2_8
.LBB2_5:
    li	a0, 0
.LBB2_6:                                # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.LBB2_7:                                # %next.265
    .cfi_restore_state
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_arm_float_register
    beqz	a0, .LBB2_6
.LBB2_8:                                # %bb.emit
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s5, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    li	a4, 115
    sb	a0, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    beq	s4, a4, .LBB2_10
# %bb.9:                                # %bb.emit
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(flag_float64)
    ld	a3, %pcrel_lo(.Lpcrel_hi17)(a0)
    j	.LBB2_11
.LBB2_10:
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(flag_float32)
    ld	a3, %pcrel_lo(.Lpcrel_hi16)(a0)
.LBB2_11:                               # %bb.emit
    mv	a0, s3
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(flag_fp_compare)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    mv	a2, s0
    call	asmx_render
    li	a0, 1
    j	.LBB2_6
.Lfunc_end2:
    .size	flag_fp_ir, .Lfunc_end2-flag_fp_ir
    .cfi_endproc
                                        # -- End function
    .globl	flag_condition                  # -- Begin function flag_condition
    .p2align	1
    .type	flag_condition,@function
flag_condition:                         # @flag_condition
    .cfi_startproc
# %bb.0:                                # %entry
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
    .cfi_remember_state
    mv	s2, a2
    mv	s0, a1
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(arm_conditions)
    ld	s3, %pcrel_lo(.Lpcrel_hi19)(a1)
    mv	s1, a0
.LBB3_1:                                # %next.307
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB3_3
# %bb.2:                                # %next.314
                                        #   in Loop: Header=BB3_1 Depth=1
    lbu	a0, 4(s3)
    addi	s3, s3, 4
    bnez	a0, .LBB3_1
    j	.LBB3_13
.LBB3_3:                                # %bb.found
    lbu	a0, 3(s3)
    addi	a0, a0, -1
    srli	a1, a0, 1
    li	a2, 6
    bltu	a2, a1, .LBB3_9
# %bb.4:                                # %bb.found
.Lpcrel_hi21:
    auipc	a2, %pcrel_hi(.LJTI3_0)
    slli	a1, a1, 2
    addi	a2, a2, %pcrel_lo(.Lpcrel_hi21)
    add	a1, a1, a2
    lw	a3, 0(a1)
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(flag_condition_z)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
    add	a2, a2, a3
    andi	s2, a0, 1
    jr	a2
.LBB3_5:                                # %bb.c
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(flag_condition_c)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    j	.LBB3_12
.LBB3_6:                                # %bb.hi
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(flag_condition_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    j	.LBB3_12
.LBB3_7:                                # %bb.n
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(flag_condition_n)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a0)
    j	.LBB3_12
.LBB3_8:                                # %bb.v
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(flag_condition_v)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    j	.LBB3_12
.LBB3_9:
    li	a0, 0
    j	.LBB3_13
.LBB3_10:                               # %bb.ge
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(flag_condition_ge)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    j	.LBB3_12
.LBB3_11:                               # %bb.gt
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(flag_condition_gt)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
.LBB3_12:                               # %bb.emit
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    bnez	s2, .LBB3_14
.LBB3_13:                               # %common.ret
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
    ret
.LBB3_14:                               # %next.342
    .cfi_restore_state
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(flag_condition_invert)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s0
    li	a3, 0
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
    tail	asmx_render
.Lfunc_end3:
    .size	flag_condition, .Lfunc_end3-flag_condition
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .word	.LBB3_12-.LJTI3_0
    .word	.LBB3_5-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_8-.LJTI3_0
    .word	.LBB3_6-.LJTI3_0
    .word	.LBB3_10-.LJTI3_0
    .word	.LBB3_11-.LJTI3_0
                                        # -- End function
    .text
    .globl	asmx_lower_arm_flags            # -- Begin function asmx_lower_arm_flags
    .p2align	1
    .type	asmx_lower_arm_flags,@function
asmx_lower_arm_flags:                   # @asmx_lower_arm_flags
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -64
    .cfi_def_cfa_offset 64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    sd	s6, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_remember_state
    mv	s3, a3
    mv	s2, a2
    mv	s0, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
    lbu	a3, 6(s2)
    lbu	a4, 7(s2)
    lbu	a5, 4(s2)
    lbu	a6, 2(s2)
    lbu	a7, 3(s2)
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
    or	s4, a2, a0
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(flag_cmp)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB4_2
# %bb.1:
    li	a5, 0
    li	a4, 0
    j	.LBB4_11
.LBB4_2:                                # %next.368
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(flag_subs)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB4_4
# %bb.3:
    li	a4, 0
    li	a5, 1
    j	.LBB4_11
.LBB4_4:                                # %next.376
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(flag_cmn)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB4_6
# %bb.5:
    li	a5, 0
    li	a4, 1
    j	.LBB4_11
.LBB4_6:                                # %next.384
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(flag_adds)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    mv	a0, s4
    call	asmx_streq
    li	a5, 1
    beqz	a0, .LBB4_8
# %bb.7:
    li	a4, 1
    j	.LBB4_11
.LBB4_8:                                # %next.392
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(flag_tst)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a0)
    mv	a0, s4
    call	asmx_streq
    li	a4, 2
    beqz	a0, .LBB4_10
# %bb.9:
    li	a5, 0
    j	.LBB4_11
.LBB4_10:                               # %next.400
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(flag_ands)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    mv	a0, s4
    call	asmx_streq
    li	a4, 2
    li	a5, 1
    beqz	a0, .LBB4_12
.LBB4_11:                               # %bb.arithmetic
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s3
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    tail	flag_arithmetic_ir
.LBB4_12:                               # %next.408
    .cfi_restore_state
    .cfi_remember_state
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(flag_fcmp)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a0)
    mv	a0, s4
    call	asmx_streq
    bnez	a0, .LBB4_14
# %bb.13:                               # %next.416
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(flag_fcmpe)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB4_15
.LBB4_14:                               # %bb.fp_compare
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s3
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    tail	flag_fp_ir
.LBB4_15:                               # %next.424
    .cfi_restore_state
    .cfi_remember_state
    lbu	a0, 1(s4)
    lbu	a1, 0(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a0, a0, 48
    lui	a1, 3
    srli	a0, a0, 48
    addi	a1, a1, -414
    bne	a0, a1, .LBB4_21
# %bb.16:                               # %bb.branch_on_condition
    li	a0, 2
    bne	s3, a0, .LBB4_41
# %bb.17:                               # %next.484
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    or	a0, a0, a2
    call	asmx_native_label
    beqz	a0, .LBB4_42
# %bb.18:                               # %next.491
    mv	s2, a0
    addi	a2, s4, 2
    mv	a0, s1
    mv	a1, s0
    call	flag_condition
    beqz	a0, .LBB4_42
# %bb.19:                               # %next.502
.Lpcrel_hi40:
    auipc	a1, %got_pcrel_hi(flag_ir_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a1)
    mv	a2, s0
    mv	a3, s2
.LBB4_20:                               # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB4_42
.LBB4_21:                               # %next.430
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(flag_cset)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a0)
    mv	a0, s4
    call	asmx_streq
    bnez	a0, .LBB4_23
# %bb.22:                               # %next.438
.Lpcrel_hi38:
    auipc	a1, %got_pcrel_hi(flag_csetm)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a1)
    mv	s5, a0
    mv	a0, s4
    call	asmx_streq
    mv	a1, a0
    mv	a0, s5
    beqz	a1, .LBB4_30
.LBB4_23:                               # %bb.set
    li	a1, 4
    bne	s3, a1, .LBB4_41
# %bb.24:                               # %next.517
    mv	s5, a0
    lbu	a0, 17(s2)
    lbu	a1, 16(s2)
    lbu	a2, 21(s2)
    lbu	a3, 22(s2)
    lbu	a4, 23(s2)
    lbu	a5, 20(s2)
    lbu	a6, 18(s2)
    lbu	a7, 19(s2)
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
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB4_41
# %bb.25:                               # %next.525
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a2, a1, -121
    zext.b	a2, a2
    li	a3, 254
    bltu	a2, a3, .LBB4_41
# %bb.26:                               # %next.532
    zext.b	s4, a1
    mv	a1, s4
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB4_42
# %bb.27:                               # %next.541
    mv	s3, a0
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
    or	a2, a2, a0
    mv	a0, s1
    mv	a1, s0
    call	flag_condition
    beqz	a0, .LBB4_42
# %bb.28:                               # %next.552
    beqz	s5, .LBB4_43
# %bb.29:                               # %bb.set_bit
.Lpcrel_hi44:
    auipc	a1, %got_pcrel_hi(flag_ir_set)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a1)
    mv	a2, s0
    mv	a3, s3
    j	.LBB4_20
.LBB4_30:                               # %next.446
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(flag_csel)
    ld	a1, %pcrel_lo(.Lpcrel_hi39)(a0)
    mv	a0, s4
    call	asmx_streq
    addi	s3, s3, -8
    snez	a0, a0
    seqz	a1, s3
    and	a0, a0, a1
    beqz	a0, .LBB4_42
# %bb.31:                               # %next.591
    lbu	a0, 17(s2)
    lbu	a1, 16(s2)
    lbu	a2, 21(s2)
    lbu	a3, 22(s2)
    lbu	a4, 23(s2)
    lbu	a5, 20(s2)
    lbu	a6, 18(s2)
    lbu	a7, 19(s2)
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
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB4_41
# %bb.32:                               # %next.607
    lbu	a0, 33(s2)
    lbu	a2, 32(s2)
    lbu	a3, 37(s2)
    lbu	a4, 38(s2)
    lbu	a5, 39(s2)
    lbu	a6, 36(s2)
    lbu	a7, 34(s2)
    lbu	t0, 35(s2)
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
    lbu	a2, 0(a0)
    li	a0, 0
    bne	a2, a1, .LBB4_42
# %bb.33:                               # %next.607
    lbu	a1, 49(s2)
    lbu	a2, 48(s2)
    lbu	a3, 53(s2)
    lbu	a4, 54(s2)
    lbu	a5, 55(s2)
    lbu	a6, 52(s2)
    lbu	a7, 50(s2)
    lbu	t0, 51(s2)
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
    zext.b	a1, a1
    li	a2, 44
    bne	a1, a2, .LBB4_42
# %bb.34:                               # %next.615
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a2, a1, -119
    zext.b	a2, a2
    sltiu	a2, a2, 2
    neg	a2, a2
    and	a1, a1, a2
    zext.b	s3, a1
    beqz	s3, .LBB4_41
# %bb.35:                               # %next.622
    mv	a1, s3
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB4_42
# %bb.36:                               # %next.631
    mv	s4, a0
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
    or	a0, a0, a2
    li	a3, 2
    mv	a1, s3
    mv	a2, s0
    call	asmx_risc_operand
    beqz	a0, .LBB4_42
# %bb.37:                               # %next.643
    mv	s5, a0
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    or	a0, a0, a2
    li	a3, 2
    mv	a1, s3
    mv	a2, s0
    call	asmx_risc_operand
    beqz	a0, .LBB4_42
# %bb.38:                               # %next.655
    mv	s6, a0
    lbu	a0, 57(s2)
    lbu	a1, 56(s2)
    lbu	a2, 61(s2)
    lbu	a3, 62(s2)
    lbu	a4, 63(s2)
    lbu	a5, 60(s2)
    lbu	a6, 58(s2)
    lbu	a7, 59(s2)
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
    or	a2, a2, a0
    mv	a0, s1
    mv	a1, s0
    call	flag_condition
    beqz	a0, .LBB4_42
# %bb.39:                               # %next.666
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s4, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s5, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    srli	a1, s6, 8
    srli	a2, s6, 16
    srli	a3, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a6, s6, 48
    srli	a7, s6, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	s6, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
.Lpcrel_hi45:
    auipc	a1, %got_pcrel_hi(flag_ir_select)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 119
    bne	s3, a1, .LBB4_47
# %bb.40:                               # %next.688
.Lpcrel_hi46:
    auipc	a1, %got_pcrel_hi(flag_ir_narrow)
    ld	a1, %pcrel_lo(.Lpcrel_hi46)(a1)
    mv	a2, s0
    mv	a3, s4
    j	.LBB4_20
.LBB4_41:
    li	a0, 0
.LBB4_42:                               # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.LBB4_43:                               # %next.554
    .cfi_restore_state
    li	a1, 119
    beq	s4, a1, .LBB4_45
# %bb.44:                               # %next.554
.Lpcrel_hi42:
    auipc	a1, %got_pcrel_hi(flag_width64)
    ld	a3, %pcrel_lo(.Lpcrel_hi42)(a1)
    j	.LBB4_46
.LBB4_45:
.Lpcrel_hi41:
    auipc	a1, %got_pcrel_hi(flag_width32)
    ld	a3, %pcrel_lo(.Lpcrel_hi41)(a1)
.LBB4_46:                               # %next.554
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s3, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a4, 11(s0)
.Lpcrel_hi43:
    auipc	a1, %got_pcrel_hi(flag_ir_set_mask)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a1)
    mv	a2, s0
    j	.LBB4_20
.LBB4_47:
    li	a0, 1
    j	.LBB4_42
.Lfunc_end4:
    .size	asmx_lower_arm_flags, .Lfunc_end4-asmx_lower_arm_flags
    .cfi_endproc
                                        # -- End function
    .type	arm_conditions,@object          # @arm_conditions
    .section	.rodata,"a",@progbits
    .globl	arm_conditions
arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"
    .size	arm_conditions, 65

    .type	flag_cmp,@object                # @flag_cmp
    .globl	flag_cmp
flag_cmp:
    .asciz	"cmp"
    .size	flag_cmp, 4

    .type	flag_cmn,@object                # @flag_cmn
    .globl	flag_cmn
flag_cmn:
    .asciz	"cmn"
    .size	flag_cmn, 4

    .type	flag_tst,@object                # @flag_tst
    .globl	flag_tst
flag_tst:
    .asciz	"tst"
    .size	flag_tst, 4

    .type	flag_subs,@object               # @flag_subs
    .globl	flag_subs
flag_subs:
    .asciz	"subs"
    .size	flag_subs, 5

    .type	flag_adds,@object               # @flag_adds
    .globl	flag_adds
flag_adds:
    .asciz	"adds"
    .size	flag_adds, 5

    .type	flag_ands,@object               # @flag_ands
    .globl	flag_ands
flag_ands:
    .asciz	"ands"
    .size	flag_ands, 5

    .type	flag_cset,@object               # @flag_cset
    .globl	flag_cset
flag_cset:
    .asciz	"cset"
    .size	flag_cset, 5

    .type	flag_csetm,@object              # @flag_csetm
    .globl	flag_csetm
flag_csetm:
    .asciz	"csetm"
    .size	flag_csetm, 6

    .type	flag_csel,@object               # @flag_csel
    .globl	flag_csel
flag_csel:
    .asciz	"csel"
    .size	flag_csel, 5

    .type	flag_fcmp,@object               # @flag_fcmp
    .globl	flag_fcmp
flag_fcmp:
    .asciz	"fcmp"
    .size	flag_fcmp, 5

    .type	flag_fcmpe,@object              # @flag_fcmpe
    .globl	flag_fcmpe
flag_fcmpe:
    .asciz	"fcmpe"
    .size	flag_fcmpe, 6

    .type	flag_zero_float,@object         # @flag_zero_float
    .globl	flag_zero_float
flag_zero_float:
    .asciz	"#0.0"
    .size	flag_zero_float, 5

    .type	flag_zero_bits,@object          # @flag_zero_bits
    .globl	flag_zero_bits
flag_zero_bits:
    .asciz	"0"
    .size	flag_zero_bits, 2

    .type	flag_float32,@object            # @flag_float32
    .globl	flag_float32
flag_float32:
    .asciz	".f32"
    .size	flag_float32, 5

    .type	flag_float64,@object            # @flag_float64
    .globl	flag_float64
flag_float64:
    .asciz	".f64"
    .size	flag_float64, 5

    .type	flag_inputs64,@object           # @flag_inputs64
    .globl	flag_inputs64
flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"
    .size	flag_inputs64, 51

    .type	flag_inputs32,@object           # @flag_inputs32
    .globl	flag_inputs32
flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"
    .size	flag_inputs32, 55

    .type	flag_sub,@object                # @flag_sub
    .globl	flag_sub
flag_sub:
    .asciz	"sub"
    .size	flag_sub, 4

    .type	flag_add,@object                # @flag_add
    .globl	flag_add
flag_add:
    .asciz	"add"
    .size	flag_add, 4

    .type	flag_and,@object                # @flag_and
    .globl	flag_and
flag_and:
    .asciz	"and"
    .size	flag_and, 4

    .type	flag_width32,@object            # @flag_width32
    .globl	flag_width32
flag_width32:
    .asciz	"32"
    .size	flag_width32, 3

    .type	flag_width64,@object            # @flag_width64
    .globl	flag_width64
flag_width64:
    .zero	1
    .size	flag_width64, 1

    .type	flag_calculate,@object          # @flag_calculate
    .globl	flag_calculate
flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"
    .size	flag_calculate, 134

    .type	flag_arithmetic,@object         # @flag_arithmetic
    .globl	flag_arithmetic
flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"
    .size	flag_arithmetic, 101

    .type	flag_addition,@object           # @flag_addition
    .globl	flag_addition
flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"
    .size	flag_addition, 91

    .type	flag_subtraction,@object        # @flag_subtraction
    .globl	flag_subtraction
flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"
    .size	flag_subtraction, 50

    .type	flag_overflow,@object           # @flag_overflow
    .globl	flag_overflow
flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"
    .size	flag_overflow, 128

    .type	flag_no_overflow,@object        # @flag_no_overflow
    .globl	flag_no_overflow
flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"
    .size	flag_no_overflow, 49

    .type	flag_assign,@object             # @flag_assign
    .globl	flag_assign
flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"
    .size	flag_assign, 28

    .type	flag_fp_compare,@object         # @flag_fp_compare
    .globl	flag_fp_compare
flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"
    .size	flag_fp_compare, 311

    .type	flag_condition_z,@object        # @flag_condition_z
    .globl	flag_condition_z
flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"
    .size	flag_condition_z, 39

    .type	flag_condition_c,@object        # @flag_condition_c
    .globl	flag_condition_c
flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"
    .size	flag_condition_c, 39

    .type	flag_condition_n,@object        # @flag_condition_n
    .globl	flag_condition_n
flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"
    .size	flag_condition_n, 39

    .type	flag_condition_v,@object        # @flag_condition_v
    .globl	flag_condition_v
flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"
    .size	flag_condition_v, 39

    .type	flag_condition_hi,@object       # @flag_condition_hi
    .globl	flag_condition_hi
flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"
    .size	flag_condition_hi, 99

    .type	flag_condition_ge,@object       # @flag_condition_ge
    .globl	flag_condition_ge
flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"
    .size	flag_condition_ge, 52

    .type	flag_condition_gt,@object       # @flag_condition_gt
    .globl	flag_condition_gt
flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"
    .size	flag_condition_gt, 153

    .type	flag_condition_invert,@object   # @flag_condition_invert
    .globl	flag_condition_invert
flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"
    .size	flag_condition_invert, 45

    .type	flag_ir_jump,@object            # @flag_ir_jump
    .globl	flag_ir_jump
flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"
    .size	flag_ir_jump, 36

    .type	flag_ir_set,@object             # @flag_ir_set
    .globl	flag_ir_set
flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"
    .size	flag_ir_set, 29

    .type	flag_ir_set_mask,@object        # @flag_ir_set_mask
    .globl	flag_ir_set_mask
flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"
    .size	flag_ir_set_mask, 34

    .type	flag_ir_select,@object          # @flag_ir_select
    .globl	flag_ir_select
flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"
    .size	flag_ir_select, 40

    .type	flag_ir_narrow,@object          # @flag_ir_narrow
    .globl	flag_ir_narrow
flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	flag_ir_narrow, 18

    .section	".note.GNU-stack","",@progbits
