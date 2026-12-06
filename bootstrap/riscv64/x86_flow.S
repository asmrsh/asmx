    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_x86_find                   # -- Begin function asmx_x86_find
    .p2align	1
    .type	asmx_x86_find,@function
asmx_x86_find:                          # @asmx_x86_find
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
    mv	s0, a1
    lbu	a1, 0(a1)
    beqz	a1, .LBB0_4
# %bb.1:                                # %next.6.preheader
    mv	s1, a2
    mv	s2, a0
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    add	s0, s0, s1
    lbu	a0, 0(s0)
    bnez	a0, .LBB0_2
.LBB0_4:
    li	s0, 0
.LBB0_5:                                # %common.ret
    mv	a0, s0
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
    ret
.Lfunc_end0:
    .size	asmx_x86_find, .Lfunc_end0-asmx_x86_find
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_operand                # -- Begin function asmx_x86_operand
    .p2align	1
    .type	asmx_x86_operand,@function
asmx_x86_operand:                       # @asmx_x86_operand
    .cfi_startproc
# %bb.0:                                # %entry
    lbu	a3, 0(a0)
    li	a4, 36
    bne	a3, a4, .LBB1_2
# %bb.1:                                # %bb.constant
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    addi	s0, a0, 1
    mv	a0, s0
    mv	a1, a2
    call	asmx_literal
    seqz	a0, a0
    addi	a0, a0, -1
    and	a0, a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB1_2:                                # %next.28
    tail	asmx_x86_register
.Lfunc_end1:
    .size	asmx_x86_operand, .Lfunc_end1-asmx_x86_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_control                # -- Begin function asmx_x86_control
    .p2align	1
    .type	asmx_x86_control,@function
asmx_x86_control:                       # @asmx_x86_control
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
    mv	s2, a4
    mv	s6, a3
    mv	s4, a2
    mv	s0, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 5(a2)
    lbu	a2, 0(a2)
    lbu	a3, 2(s4)
    lbu	a4, 4(s4)
    lbu	a5, 6(s4)
    lbu	a6, 7(s4)
    lbu	a7, 3(s4)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi0:
    auipc	a4, %got_pcrel_hi(x86_compare_codes)
    slli	a7, a7, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi0)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s5, a1, a0
.LBB2_1:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s5
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB2_3
# %bb.2:                                # %next.13.i
                                        #   in Loop: Header=BB2_1 Depth=1
    lbu	a0, 20(s3)
    addi	s3, s3, 20
    bnez	a0, .LBB2_1
    j	.LBB2_9
.LBB2_3:                                # %asmx_x86_find.exit
    beqz	s3, .LBB2_9
# %bb.4:                                # %next.63
    li	a0, 4
    bne	s6, a0, .LBB2_22
# %bb.5:                                # %next.67
    lbu	a0, 17(s4)
    lbu	a1, 16(s4)
    lbu	a2, 21(s4)
    lbu	a3, 22(s4)
    lbu	a4, 23(s4)
    lbu	a5, 20(s4)
    lbu	a6, 18(s4)
    lbu	a7, 19(s4)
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
    bne	a0, a1, .LBB2_22
# %bb.6:                                # %next.77
    lbu	a0, 29(s4)
    lbu	a1, 25(s4)
    lbu	a2, 24(s4)
    lbu	a3, 28(s4)
    lbu	a4, 30(s4)
    lbu	a5, 31(s4)
    lbu	a6, 26(s4)
    lbu	a7, 27(s4)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	s5, 16(s3)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a0, a0, a1
    mv	a1, s5
    call	asmx_x86_register
    beqz	a0, .LBB2_23
# %bb.7:                                # %next.86
    mv	s6, a0
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    li	a2, 36
    bne	a1, a2, .LBB2_18
# %bb.8:                                # %bb.constant.i
    addi	s4, a0, 1
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    bnez	a0, .LBB2_19
    j	.LBB2_23
.LBB2_9:                                # %bb.branch
    li	a0, 2
    bne	s6, a0, .LBB2_15
# %bb.10:                               # %next.126
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    beqz	a0, .LBB2_23
# %bb.11:                               # %next.133
    mv	s3, a0
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(x86_jmp)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s5
    call	asmx_streq
    bnez	a0, .LBB2_13
# %bb.12:                               # %next.141
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(x86_jmpq)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB2_16
.LBB2_13:                               # %bb.unconditional
    srli	a0, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(x86_branch_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s3, 8(s0)
    sb	a0, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    sb	zero, 0(s2)
.LBB2_14:                               # %bb.emit
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB2_23
.LBB2_15:                               # %bb.conditional_move
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s6
    mv	a4, s2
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
    tail	x86_lift_cmov
.LBB2_16:                               # %next.149
    .cfi_restore_state
    .cfi_remember_state
    mv	a0, s1
    mv	a1, s0
    mv	a2, s5
    mv	a3, s2
    call	x86_read_condition
    beqz	a0, .LBB2_23
# %bb.17:                               # %next.160
    mv	s1, a0
    srli	a0, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(x86_branch)
    srli	a7, s3, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s3, 8(s0)
    sb	a0, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    j	.LBB2_14
.LBB2_18:                               # %next.28.i
    mv	a1, s5
    call	asmx_x86_register
    mv	s4, a0
.LBB2_19:                               # %asmx_x86_operand.exit
    beqz	s4, .LBB2_22
# %bb.20:                               # %next.97
    srli	a0, s6, 8
    srli	a1, s6, 16
    srli	a2, s6, 24
    srli	a3, s6, 32
    srli	a4, s6, 40
    srli	a5, s6, 48
    srli	a6, s6, 56
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s6, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    srli	a0, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a1, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a1, 12(s0)
    sb	a4, 13(s0)
    sb	a5, 14(s0)
    sb	a6, 15(s0)
    li	a1, 52
    sb	s4, 8(s0)
    sb	a0, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    beq	s5, a1, .LBB2_24
# %bb.21:                               # %next.97
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(x86_compare_wide)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    j	.LBB2_25
.LBB2_22:
    li	a0, 0
.LBB2_23:                               # %common.ret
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
.LBB2_24:
    .cfi_restore_state
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(x86_compare_word)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
.LBB2_25:                               # %next.97
    lbu	a2, 8(s3)
    beq	s5, a1, .LBB2_27
# %bb.26:                               # %next.97
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(x86_test_wide)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    j	.LBB2_28
.LBB2_27:
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(x86_test_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
.LBB2_28:                               # %next.97
    li	a3, 116
    beq	a2, a3, .LBB2_30
# %bb.29:                               # %next.97
    mv	a1, a0
.LBB2_30:                               # %next.97
    sb	s5, 0(s2)
    j	.LBB2_14
.Lfunc_end2:
    .size	asmx_x86_control, .Lfunc_end2-asmx_x86_control
    .cfi_endproc
                                        # -- End function
    .globl	x86_read_condition              # -- Begin function x86_read_condition
    .p2align	1
    .type	x86_read_condition,@function
x86_read_condition:                     # @x86_read_condition
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_remember_state
    lbu	s0, 0(a3)
    beqz	s0, .LBB3_9
# %bb.1:                                # %entry
    mv	s3, a2
    li	a2, 1
    bne	s0, a2, .LBB3_3
# %bb.2:                                # %bb.float
    mv	a2, s3
    call	asmx_x86_float_condition
    mv	s0, a0
    j	.LBB3_9
.LBB3_3:                                # %next.6.i.preheader
    mv	s4, a0
    mv	s1, a1
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(x86_branch_codes)
    ld	s2, %pcrel_lo(.Lpcrel_hi9)(a0)
.LBB3_4:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB3_6
# %bb.5:                                # %next.13.i
                                        #   in Loop: Header=BB3_4 Depth=1
    lbu	a0, 20(s2)
    addi	s2, s2, 20
    bnez	a0, .LBB3_4
    j	.LBB3_8
.LBB3_6:                                # %asmx_x86_find.exit
    beqz	s2, .LBB3_8
# %bb.7:                                # %next.214
    lbu	a1, 8(s2)
    li	a2, 106
    bne	a1, a2, .LBB3_10
.LBB3_8:
    li	s0, 0
.LBB3_9:                                # %common.ret
    mv	a0, s0
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.LBB3_10:                               # %next.222
    .cfi_restore_state
    addi	a1, s2, 8
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 4(s1)
    sb	a6, 5(s1)
    sb	a7, 6(s1)
    sb	t0, 7(s1)
    sb	a1, 0(s1)
    sb	a2, 1(s1)
    sb	a3, 2(s1)
    sb	a4, 3(s1)
    lbu	a0, 16(s2)
    xori	a0, a0, 115
    xori	a1, s0, 52
    or	a0, a0, a1
    bnez	a0, .LBB3_12
# %bb.11:                               # %next.222
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(x86_condition_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    j	.LBB3_13
.LBB3_12:
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(x86_condition)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB3_13:                               # %next.222
    mv	a0, s4
    mv	a2, s1
    li	a3, 0
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end3:
    .size	x86_read_condition, .Lfunc_end3-x86_read_condition
    .cfi_endproc
                                        # -- End function
    .globl	x86_condition_name              # -- Begin function x86_condition_name
    .p2align	1
    .type	x86_condition_name,@function
x86_condition_name:                     # @x86_condition_name
# %bb.0:                                # %entry
    li	a2, 106
    sb	a2, 0(a1)
    lbu	a2, 0(a0)
    beqz	a2, .LBB4_5
# %bb.1:                                # %next.266.preheader
    sb	a2, 1(a1)
    lbu	a2, 1(a0)
    beqz	a2, .LBB4_6
# %bb.2:                                # %next.266.1
    sb	a2, 2(a1)
    lbu	a2, 2(a0)
    beqz	a2, .LBB4_7
# %bb.3:                                # %next.266.2
    sb	a2, 3(a1)
    lbu	a2, 3(a0)
    beqz	a2, .LBB4_8
# %bb.4:                                # %next.266.3
    sb	a2, 4(a1)
    lbu	a0, 4(a0)
    beqz	a0, .LBB4_9
.LBB4_5:
    li	a0, 0
    ret
.LBB4_6:
    li	a0, 2
    j	.LBB4_10
.LBB4_7:
    li	a0, 3
    j	.LBB4_10
.LBB4_8:
    li	a0, 4
    j	.LBB4_10
.LBB4_9:
    li	a0, 5
.LBB4_10:                               # %next.282
    add	a1, a1, a0
    sb	zero, 0(a1)
    ret
.Lfunc_end4:
    .size	x86_condition_name, .Lfunc_end4-x86_condition_name
                                        # -- End function
    .globl	x86_lift_cmov                   # -- Begin function x86_lift_cmov
    .p2align	1
    .type	x86_lift_cmov,@function
x86_lift_cmov:                          # @x86_lift_cmov
    .cfi_startproc
# %bb.0:                                # %entry
    li	a5, 4
    bne	a3, a5, .LBB5_8
# %bb.1:                                # %next.297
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
    lbu	a3, 1(a2)
    lbu	a5, 0(a2)
    lbu	a6, 5(a2)
    lbu	a7, 6(a2)
    lbu	t0, 7(a2)
    lbu	t1, 4(a2)
    lbu	t2, 2(a2)
    lbu	t3, 3(a2)
    slli	a3, a3, 8
    or	a3, a3, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a3, a7, a3
    slli	a5, a5, 32
    or	a3, a3, a5
    lbu	a5, 1(a3)
    lbu	a6, 0(a3)
    lbu	a7, 2(a3)
    lbu	t0, 3(a3)
    slli	a5, a5, 8
    or	a5, a6, a5
    slliw	a6, a7, 16
    slliw	a7, t0, 24
    or	a6, a7, a6
    slli	a5, a5, 48
    srli	a5, a5, 48
    lui	a7, 485111
    or	a5, a5, a6
    addi	a6, a7, -669
    bne	a5, a6, .LBB5_48
# %bb.2:                                # %next.305
    li	a5, 106
    sb	a5, 80(a1)
    lbu	a5, 4(a3)
    beqz	a5, .LBB5_48
# %bb.3:                                # %next.266.preheader.i
    sb	a5, 81(a1)
    lbu	a5, 5(a3)
    beqz	a5, .LBB5_9
# %bb.4:                                # %next.266.1.i
    sb	a5, 82(a1)
    lbu	a5, 6(a3)
    beqz	a5, .LBB5_10
# %bb.5:                                # %next.266.2.i
    sb	a5, 83(a1)
    lbu	a5, 7(a3)
    beqz	a5, .LBB5_11
# %bb.6:                                # %next.266.3.i
    sb	a5, 84(a1)
    lbu	a3, 8(a3)
    bnez	a3, .LBB5_48
# %bb.7:
    mv	s3, a0
    mv	s4, a2
    li	s6, 5
    j	.LBB5_12
.LBB5_8:
    li	a0, 0
    ret
.LBB5_9:
    .cfi_restore_state
    .cfi_remember_state
    mv	s3, a0
    mv	s4, a2
    li	s6, 2
    j	.LBB5_12
.LBB5_10:
    mv	s3, a0
    mv	s4, a2
    li	s6, 3
    j	.LBB5_12
.LBB5_11:
    mv	s3, a0
    mv	s4, a2
    li	s6, 4
.LBB5_12:                               # %next.316
    mv	s0, a1
    addi	s2, a1, 80
    add	a0, s6, s2
    sb	zero, 0(a0)
    mv	s5, a4
    lbu	s7, 0(a4)
    beqz	s7, .LBB5_25
# %bb.13:                               # %next.316
    li	a0, 1
    bne	s7, a0, .LBB5_16
# %bb.14:                               # %bb.float.i
    mv	a0, s3
    mv	a1, s0
    mv	a2, s2
    call	asmx_x86_float_condition
    beqz	a0, .LBB5_25
.LBB5_15:
    li	s1, 0
    j	.LBB5_33
.LBB5_16:                               # %next.6.i.i.preheader
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(x86_branch_codes)
    ld	s1, %pcrel_lo(.Lpcrel_hi12)(a0)
.LBB5_17:                               # %next.6.i.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB5_19
# %bb.18:                               # %next.13.i.i
                                        #   in Loop: Header=BB5_17 Depth=1
    lbu	a0, 20(s1)
    addi	s1, s1, 20
    bnez	a0, .LBB5_17
    j	.LBB5_25
.LBB5_19:                               # %asmx_x86_find.exit.i
    beqz	s1, .LBB5_25
# %bb.20:                               # %next.214.i
    lbu	a0, 8(s1)
    li	a1, 106
    beq	a0, a1, .LBB5_25
# %bb.21:                               # %next.222.i
    addi	a0, s1, 8
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 4(s0)
    sb	a5, 5(s0)
    sb	a6, 6(s0)
    sb	a7, 7(s0)
    sb	a0, 0(s0)
    sb	a1, 1(s0)
    sb	a2, 2(s0)
    sb	a3, 3(s0)
    lbu	a0, 16(s1)
    xori	a0, a0, 115
    xori	a1, s7, 52
    or	a0, a0, a1
    bnez	a0, .LBB5_23
# %bb.22:                               # %next.222.i
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(x86_condition_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    j	.LBB5_24
.LBB5_23:
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(x86_condition)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
.LBB5_24:                               # %next.222.i
    mv	a0, s3
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    bnez	a0, .LBB5_15
.LBB5_25:                               # %next.327
    mv	a1, s0
    add	s6, s6, s0
    lbu	a0, 79(s6)
    li	a2, 113
    beq	a0, a2, .LBB5_27
# %bb.26:                               # %next.327
    li	a2, 108
    bne	a0, a2, .LBB5_48
.LBB5_27:                               # %next.341
    li	a2, 108
    beq	a0, a2, .LBB5_29
# %bb.28:                               # %next.341
    li	s1, 56
    j	.LBB5_30
.LBB5_29:
    li	s1, 52
.LBB5_30:                               # %next.341
    sb	zero, 79(s6)
    lbu	s6, 0(s5)
    beqz	s6, .LBB5_42
# %bb.31:                               # %next.341
    li	a2, 1
    bne	s6, a2, .LBB5_43
# %bb.32:                               # %bb.float.i49
    mv	a0, s3
    mv	a2, s2
    call	asmx_x86_float_condition
    beqz	a0, .LBB5_49
.LBB5_33:                               # %bb.operands
    lbu	a1, 17(s4)
    lbu	a2, 16(s4)
    lbu	a3, 21(s4)
    lbu	a4, 22(s4)
    lbu	a5, 23(s4)
    lbu	a6, 20(s4)
    lbu	a7, 18(s4)
    lbu	t0, 19(s4)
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
    bne	a1, a2, .LBB5_48
# %bb.34:                               # %next.365
    mv	s2, a0
    lbu	a0, 25(s4)
    lbu	a1, 24(s4)
    lbu	a2, 29(s4)
    lbu	a3, 30(s4)
    lbu	a4, 31(s4)
    lbu	a5, 28(s4)
    lbu	a6, 26(s4)
    mv	s5, s4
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
    bnez	s1, .LBB5_38
# %bb.35:                               # %next.369
    li	a1, 52
    mv	s3, a0
    li	s1, 52
    call	asmx_x86_register
    bnez	a0, .LBB5_37
# %bb.36:
    li	s1, 56
.LBB5_37:                               # %next.369
    mv	a0, s3
.LBB5_38:                               # %bb.explicit
    mv	a1, s1
    call	asmx_x86_register
    beqz	a0, .LBB5_49
# %bb.39:                               # %next.382
    mv	s3, a0
    lbu	a0, 9(s5)
    lbu	a1, 8(s5)
    lbu	a2, 13(s5)
    lbu	a3, 14(s5)
    lbu	a4, 15(s5)
    lbu	a5, 12(s5)
    lbu	a6, 10(s5)
    lbu	a7, 11(s5)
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
    mv	a1, s1
    call	asmx_x86_register
    beqz	a0, .LBB5_49
# %bb.40:                               # %next.391
    srli	a1, s3, 8
    srli	a3, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    mv	a2, s0
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s3, 8(s0)
    sb	a1, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    srli	a1, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 20(s0)
    sb	a6, 21(s0)
    sb	a7, 22(s0)
    sb	t0, 23(s0)
    sb	a0, 16(s0)
    sb	a1, 17(s0)
    sb	a3, 18(s0)
    sb	a4, 19(s0)
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(x86_cmov)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
    mv	a0, s2
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a1, 52
    li	a0, 1
    bne	s1, a1, .LBB5_49
# %bb.41:                               # %next.410
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(x86_load_trunc)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB5_49
.LBB5_42:
    mv	a0, s6
    j	.LBB5_49
.LBB5_43:                               # %next.6.i.i53.preheader
    mv	s5, s3
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(x86_branch_codes)
    ld	s3, %pcrel_lo(.Lpcrel_hi15)(a0)
.LBB5_44:                               # %next.6.i.i53
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB5_46
# %bb.45:                               # %next.13.i.i99
                                        #   in Loop: Header=BB5_44 Depth=1
    lbu	a1, 20(s3)
    addi	s3, s3, 20
    bnez	a1, .LBB5_44
    j	.LBB5_49
.LBB5_46:                               # %asmx_x86_find.exit.i57
    beqz	s3, .LBB5_48
# %bb.47:                               # %next.214.i59
    lbu	a1, 8(s3)
    li	a2, 106
    bne	a1, a2, .LBB5_50
.LBB5_48:
    li	a0, 0
.LBB5_49:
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
.LBB5_50:                               # %next.222.i65
    .cfi_restore_state
    addi	a1, s3, 8
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	a1, 0(s0)
    sb	a2, 1(s0)
    sb	a3, 2(s0)
    sb	a4, 3(s0)
    lbu	a0, 16(s3)
    xori	a0, a0, 115
    xori	a1, s6, 52
    or	a0, a0, a1
    bnez	a0, .LBB5_52
# %bb.51:                               # %next.222.i65
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(x86_condition_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
    j	.LBB5_53
.LBB5_52:
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(x86_condition)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
.LBB5_53:                               # %next.222.i65
    mv	a0, s5
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    bnez	a0, .LBB5_33
    j	.LBB5_49
.Lfunc_end5:
    .size	x86_lift_cmov, .Lfunc_end5-x86_lift_cmov
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_setcc            # -- Begin function asmx_lower_x86_setcc
    .p2align	1
    .type	asmx_lower_x86_setcc,@function
asmx_lower_x86_setcc:                   # @asmx_lower_x86_setcc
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
    mv	s0, a2
    lbu	a2, 169(a5)
    lbu	a6, 168(a5)
    lbu	a7, 170(a5)
    lbu	t0, 171(a5)
    lbu	t1, 173(a5)
    lbu	t2, 174(a5)
    lbu	t3, 175(a5)
    lbu	t4, 172(a5)
    slli	a2, a2, 8
    or	a2, a2, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a6, t1, t4
    or	t1, t3, t2
    or	a7, t0, a7
    or	a6, t1, a6
    or	a2, a7, a2
    slli	a6, a6, 32
    lbu	a7, 0(s0)
    lbu	t0, 1(s0)
    lbu	t1, 4(s0)
    lbu	t2, 5(s0)
    lbu	t3, 6(s0)
    lbu	t4, 7(s0)
    or	s1, a6, a2
    lbu	a2, 2(s0)
    lbu	a6, 3(s0)
    slli	t0, t0, 8
    or	a7, t0, a7
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t2, t1
    or	t1, t4, t3
    slli	a2, a2, 16
    slli	a6, a6, 24
    or	a2, a6, a2
    or	a6, t1, t0
    or	a2, a2, a7
    slli	a6, a6, 32
    or	s5, a6, a2
    beqz	s1, .LBB6_4
# %bb.1:                                # %bb.extend
    li	a2, 4
    li	s2, -1
    bne	a3, a2, .LBB6_27
# %bb.2:                                # %next.487
    mv	s4, a0
    mv	s3, a1
    mv	s6, a5
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(x86_movzbl)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB6_13
# %bb.3:
    li	s5, 52
    j	.LBB6_15
.LBB6_4:                                # %next.433
    li	a2, 2
    bne	a3, a2, .LBB6_26
# %bb.5:                                # %next.437
    lbu	a2, 1(s5)
    lbu	a3, 0(s5)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1395
    bne	a2, a3, .LBB6_26
# %bb.6:                                # %next.443
    lbu	a2, 2(s5)
    li	a3, 116
    bne	a2, a3, .LBB6_26
# %bb.7:                                # %next.449
    li	a2, 106
    sb	a2, 80(a1)
    lbu	a2, 3(s5)
    beqz	a2, .LBB6_26
# %bb.8:                                # %next.266.preheader.i
    sb	a2, 81(a1)
    lbu	a2, 4(s5)
    beqz	a2, .LBB6_19
# %bb.9:                                # %next.266.1.i
    sb	a2, 82(a1)
    lbu	a2, 5(s5)
    beqz	a2, .LBB6_20
# %bb.10:                               # %next.266.2.i
    sb	a2, 83(a1)
    lbu	a2, 6(s5)
    beqz	a2, .LBB6_21
# %bb.11:                               # %next.266.3.i
    sb	a2, 84(a1)
    lbu	a2, 7(s5)
    bnez	a2, .LBB6_26
# %bb.12:
    mv	s1, a4
    mv	s2, a0
    mv	s6, a5
    li	a0, 5
    j	.LBB6_22
.LBB6_13:                               # %next.495
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(x86_movzbq)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB6_27
# %bb.14:
    li	s5, 56
.LBB6_15:                               # %bb.decode
    lbu	a0, 17(s0)
    lbu	a1, 16(s0)
    lbu	a2, 21(s0)
    lbu	a3, 22(s0)
    lbu	a4, 23(s0)
    lbu	a5, 20(s0)
    lbu	a6, 18(s0)
    lbu	a7, 19(s0)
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
    bne	a0, a1, .LBB6_27
# %bb.16:                               # %next.513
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
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a1, 49
    call	asmx_x86_register
    bne	a0, s1, .LBB6_27
# %bb.17:                               # %next.524
    lbu	a0, 25(s0)
    lbu	a1, 24(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    lbu	a5, 28(s0)
    lbu	a6, 26(s0)
    lbu	a7, 27(s0)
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
    mv	a1, s5
    call	asmx_x86_register
    bne	a0, s1, .LBB6_27
# %bb.18:                               # %next.536
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(x86_set_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, s4
    mv	a2, s3
    mv	a3, s1
    call	asmx_render
    li	s0, 0
    li	a0, 0
    li	a1, 0
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    j	.LBB6_25
.LBB6_19:
    mv	s1, a4
    mv	s2, a0
    mv	s6, a5
    li	a0, 2
    j	.LBB6_22
.LBB6_20:
    mv	s1, a4
    mv	s2, a0
    mv	s6, a5
    li	a0, 3
    j	.LBB6_22
.LBB6_21:
    mv	s1, a4
    mv	s2, a0
    mv	s6, a5
    li	a0, 4
.LBB6_22:                               # %next.460
    mv	s3, a1
    addi	s4, a1, 80
    add	a0, a0, s4
    sb	zero, 0(a0)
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
    slli	a2, a2, 32
    or	a0, a0, a2
    li	a1, 49
    call	asmx_x86_register
    beqz	a0, .LBB6_26
# %bb.23:                               # %next.468
    mv	s0, a0
    mv	a0, s2
    mv	a1, s3
    mv	a2, s4
    mv	a3, s1
    call	x86_read_condition
    beqz	a0, .LBB6_26
# %bb.24:                               # %next.479
    srli	a0, s0, 8
    srli	a1, s0, 16
    srli	a2, s0, 24
    srli	a3, s0, 32
    srli	a4, s0, 40
    srli	a5, s0, 48
    srli	a6, s0, 56
.LBB6_25:                               # %common.ret.sink.split
    sb	s0, 168(s6)
    sb	a0, 169(s6)
    sb	a1, 170(s6)
    sb	a2, 171(s6)
    sb	a3, 172(s6)
    sb	a4, 173(s6)
    sb	a5, 174(s6)
    sb	a6, 175(s6)
    li	s2, 1
    j	.LBB6_27
.LBB6_26:
    li	s2, 0
.LBB6_27:                               # %common.ret
    mv	a0, s2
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
.Lfunc_end6:
    .size	asmx_lower_x86_setcc, .Lfunc_end6-asmx_lower_x86_setcc
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_mark_initial_tls       # -- Begin function asmx_x86_mark_initial_tls
    .p2align	1
    .type	asmx_x86_mark_initial_tls,@function
asmx_x86_mark_initial_tls:              # @asmx_x86_mark_initial_tls
# %bb.0:                                # %entry
.Lpcrel_hi23:
    auipc	a2, %got_pcrel_hi(x86_fs_name)
    ld	a2, %pcrel_lo(.Lpcrel_hi23)(a2)
    add	a0, a0, a1
    srli	a1, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 4(a0)
    sb	a6, 5(a0)
    sb	a7, 6(a0)
    sb	t0, 7(a0)
    sb	a2, 0(a0)
    sb	a1, 1(a0)
    sb	a3, 2(a0)
    sb	a4, 3(a0)
    ret
.Lfunc_end7:
    .size	asmx_x86_mark_initial_tls, .Lfunc_end7-asmx_x86_mark_initial_tls
                                        # -- End function
    .globl	asmx_x86_initial_symbol         # -- Begin function asmx_x86_initial_symbol
    .p2align	1
    .type	asmx_x86_initial_symbol,@function
asmx_x86_initial_symbol:                # @asmx_x86_initial_symbol
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    li	a1, 64
    lbu	a2, 0(a0)
    beqz	a2, .LBB8_3
.LBB8_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a1, .LBB8_4
# %bb.2:                                # %next.568
                                        #   in Loop: Header=BB8_1 Depth=1
    addi	a0, a0, 1
    lbu	a2, 0(a0)
    bnez	a2, .LBB8_1
.LBB8_3:                                # %bb.invalid
    li	a0, 0
    j	.LBB8_7
.LBB8_4:                                # %bb.model
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(x86_initial_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    mv	s0, a0
    call	asmx_streq
    bnez	a0, .LBB8_6
# %bb.5:                                # %next.578
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(x86_initial_relocation_lower)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB8_3
.LBB8_6:
    mv	a0, s0
.LBB8_7:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end8:
    .size	asmx_x86_initial_symbol, .Lfunc_end8-asmx_x86_initial_symbol
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_module_symbol          # -- Begin function asmx_x86_module_symbol
    .p2align	1
    .type	asmx_x86_module_symbol,@function
asmx_x86_module_symbol:                 # @asmx_x86_module_symbol
# %bb.0:                                # %entry
    li	a1, 64
    lbu	a2, 0(a0)
    beqz	a2, .LBB9_5
.LBB9_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a1, .LBB9_3
# %bb.2:                                # %next.599
                                        #   in Loop: Header=BB9_1 Depth=1
    addi	a0, a0, 1
    lbu	a2, 0(a0)
    bnez	a2, .LBB9_1
    j	.LBB9_5
.LBB9_3:                                # %bb.model
    lbu	a1, 2(a0)
    lbu	a2, 1(a0)
    lbu	a3, 3(a0)
    lbu	a4, 4(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a1, a1, 48
    lui	a2, 458495
    srli	a1, a1, 48
    slli	a2, a2, 1
    or	a1, a1, a3
    addi	a2, a2, -33
    lui	a3, 324869
    and	a1, a1, a2
    addi	a2, a3, 1092
    bne	a1, a2, .LBB9_5
# %bb.4:                                # %next.609
    lbu	a1, 6(a0)
    lbu	a2, 5(a0)
    slli	a1, a1, 8
    lui	a3, 14
    or	a1, a1, a2
    addi	a2, a3, -33
    lui	a3, 4
    and	a1, a1, a2
    addi	a2, a3, 1606
    beq	a1, a2, .LBB9_6
.LBB9_5:                                # %bb.invalid
    li	a0, 0
.LBB9_6:                                # %common.ret
    ret
.Lfunc_end9:
    .size	asmx_x86_module_symbol, .Lfunc_end9-asmx_x86_module_symbol
                                        # -- End function
    .globl	asmx_x86_initial_tls            # -- Begin function asmx_x86_initial_tls
    .p2align	1
    .type	asmx_x86_initial_tls,@function
asmx_x86_initial_tls:                   # @asmx_x86_initial_tls
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    mv	s3, a3
    mv	s1, a2
    mv	s2, a1
    li	a1, 64
    mv	s0, a2
    lbu	a2, 0(a2)
    beqz	a2, .LBB10_3
.LBB10_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a1, .LBB10_4
# %bb.2:                                # %next.568.i
                                        #   in Loop: Header=BB10_1 Depth=1
    addi	s0, s0, 1
    lbu	a2, 0(s0)
    bnez	a2, .LBB10_1
.LBB10_3:                               # %common.ret.loopexit
    li	a0, 0
    j	.LBB10_9
.LBB10_4:                               # %bb.model.i
    mv	s4, a0
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(x86_initial_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s0
    call	asmx_streq
    bnez	a0, .LBB10_6
# %bb.5:                                # %next.578.i
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(x86_initial_relocation_lower)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB10_9
.LBB10_6:                               # %next.629
    sb	zero, 0(s0)
    mv	a0, s1
    call	asmx_is_data_name
    beqz	a0, .LBB10_8
# %bb.7:                                # %next.636
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a2, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    sb	a3, 12(s2)
    sb	a4, 13(s2)
    sb	a5, 14(s2)
    sb	a6, 15(s2)
    sb	s3, 8(s2)
    sb	a0, 9(s2)
    sb	a1, 10(s2)
    sb	a2, 11(s2)
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(x86_tls_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a0)
    mv	a0, s4
    mv	a2, s2
    mv	a3, s1
    call	asmx_render
.LBB10_8:                               # %bb.restore
    li	a1, 64
    sb	a1, 0(s0)
.LBB10_9:                               # %common.ret
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end10:
    .size	asmx_x86_initial_tls, .Lfunc_end10-asmx_x86_initial_tls
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_address                # -- Begin function asmx_x86_address
    .p2align	1
    .type	asmx_x86_address,@function
asmx_x86_address:                       # @asmx_x86_address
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
    lbu	a4, 33(a3)
    lbu	a5, 1(a1)
    lbu	a6, 2(a1)
    lbu	a7, 3(a1)
    lbu	t0, 0(a1)
    slli	a5, a5, 8
    lbu	t1, 4(a1)
    lbu	t2, 5(a1)
    lbu	t3, 6(a1)
    lbu	t4, 7(a1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a5, t0
    or	a6, a7, a6
    or	a5, a6, a5
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	a6, t2, t1
    or	a7, t4, t3
    lbu	t0, 32(a3)
    lbu	t1, 34(a3)
    lbu	t2, 35(a3)
    slli	a4, a4, 8
    lbu	t3, 36(a3)
    lbu	t4, 37(a3)
    lbu	t5, 38(a3)
    lbu	t6, 39(a3)
    or	a6, a7, a6
    or	a4, a4, t0
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t2, t1
    slli	t4, t4, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t0, t4, t3
    or	t1, t6, t5
    or	t0, t1, t0
    slli	a6, a6, 32
    or	a4, a7, a4
    slli	t0, t0, 32
    or	s1, a6, a5
    or	a4, t0, a4
    bne	a4, s1, .LBB11_4
# %bb.1:
    li	a1, 64
    mv	s4, s1
    lbu	a2, 0(s1)
    beqz	a2, .LBB11_42
.LBB11_2:                               # %bb.scan.i.i
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a1, .LBB11_8
# %bb.3:                                # %next.599.i.i
                                        #   in Loop: Header=BB11_2 Depth=1
    addi	s4, s4, 1
    lbu	a2, 0(s4)
    bnez	a2, .LBB11_2
    j	.LBB11_42
.LBB11_4:                               # %next.670
.Lpcrel_hi29:
    auipc	a4, %got_pcrel_hi(x86_fs_name)
    ld	a4, %pcrel_lo(.Lpcrel_hi29)(a4)
    bne	s1, a4, .LBB11_15
# %bb.5:                                # %bb.initial_pointer
.Lpcrel_hi44:
    auipc	a4, %got_pcrel_hi(x86_initial_tls_slot)
    ld	s3, %pcrel_lo(.Lpcrel_hi44)(a4)
    li	a4, 5
    beq	a2, a4, .LBB11_23
# %bb.6:                                # %bb.initial_pointer
    li	a4, 6
    bne	a2, a4, .LBB11_42
# %bb.7:                                # %next.809
    lbu	a2, 17(a1)
    lbu	a4, 16(a1)
    lbu	a5, 21(a1)
    lbu	a6, 22(a1)
    lbu	a7, 23(a1)
    lbu	t0, 20(a1)
    lbu	t1, 18(a1)
    lbu	a1, 19(a1)
    slli	a2, a2, 8
    or	a2, a2, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a1, a1, 24
    or	a1, a1, t1
    or	a4, a4, a5
    or	a1, a1, a2
    slli	a4, a4, 32
    or	s1, a4, a1
    j	.LBB11_24
.LBB11_8:                               # %bb.model.i.i
    lbu	a1, 2(s4)
    lbu	a2, 1(s4)
    lbu	a4, 3(s4)
    lbu	a5, 4(s4)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	a1, a1, 48
    lui	a2, 458495
    srli	a1, a1, 48
    slli	a2, a2, 1
    or	a1, a1, a4
    addi	a2, a2, -33
    lui	a4, 324869
    and	a1, a1, a2
    addi	a2, a4, 1092
    bne	a1, a2, .LBB11_42
# %bb.9:                                # %next.609.i.i
    lbu	a1, 6(s4)
    lbu	a2, 5(s4)
    slli	a1, a1, 8
    lui	a4, 14
    or	a1, a1, a2
    addi	a2, a4, -33
    lui	a4, 4
    and	a1, a1, a2
    addi	a2, a4, 1606
    bne	a1, a2, .LBB11_42
# %bb.10:                               # %next.996.i
    lbu	a1, 7(s4)
    beqz	a1, .LBB11_44
# %bb.11:                               # %next.996.i
    li	a2, 45
    beq	a1, a2, .LBB11_13
# %bb.12:                               # %next.996.i
    li	a2, 43
    bne	a1, a2, .LBB11_42
.LBB11_13:                              # %next.1012.i
    mv	s0, a0
    addi	a0, s4, 7
    mv	s5, a3
    mv	a1, a3
    call	asmx_literal
    beqz	a0, .LBB11_43
# %bb.14:
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(x86_tls_displaced)
    ld	s2, %pcrel_lo(.Lpcrel_hi41)(a0)
    j	.LBB11_45
.LBB11_15:                              # %next.676
    mv	s3, a2
    mv	s5, a1
    mv	s2, a0
    mv	s0, a3
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(x86_fs_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB11_21
# %bb.16:                               # %bb.thread_pointer
    li	a1, 3
    bne	s3, a1, .LBB11_42
# %bb.17:                               # %next.931.i
    mv	a0, s5
    lbu	a1, 9(s5)
    lbu	a2, 8(s5)
    lbu	a3, 13(s5)
    lbu	a4, 14(s5)
    lbu	a5, 15(s5)
    lbu	a6, 12(s5)
    lbu	a7, 10(s5)
    lbu	t0, 11(s5)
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
    li	a2, 58
    bne	a1, a2, .LBB11_42
# %bb.18:                               # %next.939.i
    lbu	a1, 17(a0)
    lbu	a2, 16(a0)
    lbu	a3, 21(a0)
    lbu	a4, 22(a0)
    lbu	a5, 23(a0)
    lbu	a6, 20(a0)
    lbu	a7, 18(a0)
    lbu	a0, 19(a0)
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
    or	s1, a2, a0
    li	a0, 64
    mv	s5, s1
    mv	a1, s0
    lbu	a2, 0(s1)
    beqz	a2, .LBB11_42
.LBB11_19:                              # %bb.modifier.i.i
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a0, .LBB11_34
# %bb.20:                               # %next.971.i.i
                                        #   in Loop: Header=BB11_19 Depth=1
    addi	s5, s5, 1
    lbu	a2, 0(s5)
    bnez	a2, .LBB11_19
    j	.LBB11_42
.LBB11_21:                              # %next.683
    lbu	a0, 0(s1)
    li	s4, 40
    mv	a1, s0
    mv	a3, s3
    bne	a0, s4, .LBB11_25
# %bb.22:
    mv	a2, s5
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(x86_zero_offset)
    ld	s1, %pcrel_lo(.Lpcrel_hi31)(a0)
    li	s3, 0
    j	.LBB11_27
.LBB11_23:
.Lpcrel_hi45:
    auipc	a1, %got_pcrel_hi(x86_zero_offset)
    ld	s1, %pcrel_lo(.Lpcrel_hi45)(a1)
.LBB11_24:                              # %bb.ready
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    sb	a5, 20(a3)
    sb	a6, 21(a3)
    sb	a7, 22(a3)
    sb	t0, 23(a3)
    sb	s3, 16(a3)
    sb	a1, 17(a3)
    sb	a2, 18(a3)
    sb	a4, 19(a3)
    srli	a1, s1, 8
    srli	a2, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    sb	a5, 28(a3)
    sb	a6, 29(a3)
    sb	a7, 30(a3)
    sb	t0, 31(a3)
    sb	s1, 24(a3)
    sb	a1, 25(a3)
    sb	a2, 26(a3)
    sb	a4, 27(a3)
    j	.LBB11_43
.LBB11_25:                              # %next.689
    li	a0, 4
    bltu	a3, a0, .LBB11_42
# %bb.26:                               # %next.693
    mv	a0, s1
    call	asmx_literal
    mv	a3, s3
    mv	a1, s0
    addi	a2, s5, 8
    snez	a0, a0
    addi	a0, a0, -1
    and	s3, a0, s1
    addi	a3, a3, -1
.LBB11_27:                              # %bb.base
    lbu	a0, 1(a2)
    lbu	a4, 0(a2)
    lbu	a5, 5(a2)
    lbu	a6, 6(a2)
    lbu	a7, 7(a2)
    lbu	t0, 4(a2)
    lbu	t1, 2(a2)
    lbu	t2, 3(a2)
    slli	a0, a0, 8
    or	a0, a0, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a0, a6, a0
    slli	a4, a4, 32
    or	a0, a0, a4
    lbu	a4, 0(a0)
    bne	a4, s4, .LBB11_42
# %bb.28:                               # %next.715
    li	a4, 3
    bne	a3, a4, .LBB11_41
# %bb.29:                               # %next.719
    lbu	a0, 17(a2)
    lbu	a1, 16(a2)
    lbu	a3, 21(a2)
    lbu	a4, 22(a2)
    lbu	a5, 23(a2)
    lbu	a6, 20(a2)
    lbu	a7, 18(a2)
    lbu	t0, 19(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a1, a1, a4
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    lbu	a0, 0(a0)
    li	a1, 41
    bne	a0, a1, .LBB11_42
# %bb.30:                               # %next.727
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a3, 13(a2)
    lbu	a4, 14(a2)
    lbu	a5, 15(a2)
    lbu	a6, 12(a2)
    lbu	a7, 10(a2)
    lbu	a2, 11(a2)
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
    slli	a1, a1, 32
    or	s4, a1, a0
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(x86_rip_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB11_51
# %bb.31:                               # %bb.pc_relative
    beqz	s3, .LBB11_42
# %bb.32:                               # %next.761
    mv	a0, s2
    mv	a1, s0
    mv	a2, s3
    call	x86_rip_relative
    beqz	a0, .LBB11_43
# %bb.33:
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(x86_rip_slot)
.Lpcrel_hi35:
    auipc	a2, %got_pcrel_hi(x86_zero_offset)
    ld	s3, %pcrel_lo(.Lpcrel_hi34)(a1)
    ld	s1, %pcrel_lo(.Lpcrel_hi35)(a2)
    mv	a3, s0
    j	.LBB11_24
.LBB11_34:                              # %bb.suffix.i.i
    lbu	a0, 2(s5)
    lbu	a2, 1(s5)
    lbu	a3, 3(s5)
    lbu	a4, 4(s5)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a0, a0, 48
    lui	a2, 458495
    srli	a0, a0, 48
    slli	a2, a2, 1
    or	a0, a0, a3
    addi	a2, a2, -33
    lui	a3, 287989
    and	a0, a0, a2
    addi	a2, a3, 84
    bne	a0, a2, .LBB11_42
# %bb.35:                               # %next.981.i.i
    lbu	a0, 5(s5)
    andi	a0, a0, 223
    li	a2, 70
    bne	a0, a2, .LBB11_42
# %bb.36:                               # %bb.address.i.i
    lbu	a0, 6(s5)
    beqz	a0, .LBB11_53
# %bb.37:                               # %bb.address.i.i
    li	a2, 45
    beq	a0, a2, .LBB11_39
# %bb.38:                               # %bb.address.i.i
    li	a2, 43
    bne	a0, a2, .LBB11_42
.LBB11_39:                              # %next.1012.i.i
    addi	a0, s5, 6
    call	asmx_literal
    beqz	a0, .LBB11_43
# %bb.40:
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(x86_tls_displaced)
    ld	s4, %pcrel_lo(.Lpcrel_hi37)(a0)
    j	.LBB11_54
.LBB11_41:                              # %bb.indexed
    beqz	s3, .LBB11_49
.LBB11_42:                              # %common.ret.loopexit98
    li	a0, 0
.LBB11_43:                              # %common.ret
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
.LBB11_44:
    .cfi_restore_state
    mv	s0, a0
    mv	s5, a3
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(x86_tls_address)
    ld	s2, %pcrel_lo(.Lpcrel_hi40)(a0)
.LBB11_45:                              # %bb.named.i
    sb	zero, 0(s4)
    mv	a0, s1
    call	asmx_is_data_name
    beqz	a0, .LBB11_48
# %bb.46:                               # %x86_tls_symbol.exit
.Lpcrel_hi42:
    auipc	a0, %got_pcrel_hi(x86_tls_slot)
    ld	s3, %pcrel_lo(.Lpcrel_hi42)(a0)
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    mv	a2, s5
    sb	a4, 12(s5)
    sb	a5, 13(s5)
    sb	a6, 14(s5)
    sb	a7, 15(s5)
    sb	s3, 8(s5)
    sb	a0, 9(s5)
    sb	a1, 10(s5)
    sb	a3, 11(s5)
    mv	a0, s0
    mv	a1, s2
    mv	s0, s5
    mv	a3, s1
    call	asmx_render
    li	a1, 64
    sb	a1, 0(s4)
    beqz	a0, .LBB11_43
# %bb.47:
.Lpcrel_hi43:
    auipc	a1, %got_pcrel_hi(x86_zero_offset)
    ld	s1, %pcrel_lo(.Lpcrel_hi43)(a1)
    mv	a3, s0
    j	.LBB11_24
.LBB11_48:                              # %x86_tls_symbol.exit.thread66
    li	a1, 64
    sb	a1, 0(s4)
    j	.LBB11_43
.LBB11_49:                              # %next.747
    mv	a0, s2
    call	x86_indexed_address
    beqz	a0, .LBB11_43
# %bb.50:
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(x86_index_slot)
    ld	s3, %pcrel_lo(.Lpcrel_hi33)(a1)
    mv	a3, s0
    j	.LBB11_24
.LBB11_51:                              # %next.737
    bnez	s3, .LBB11_42
# %bb.52:                               # %next.739
    li	a1, 56
    mv	a0, s4
    call	asmx_x86_register
    mv	s3, a0
    mv	a3, s0
    mv	a0, s2
    bnez	s3, .LBB11_24
    j	.LBB11_42
.LBB11_53:
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(x86_tls_address)
    ld	s4, %pcrel_lo(.Lpcrel_hi36)(a0)
.LBB11_54:                              # %bb.named.i.i
    sb	zero, 0(s5)
    mv	a0, s1
    call	asmx_is_data_name
    beqz	a0, .LBB11_57
# %bb.55:                               # %x86_fs_address.exit
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(x86_tls_slot)
    ld	s3, %pcrel_lo(.Lpcrel_hi38)(a0)
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    mv	a2, s0
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s3, 8(s0)
    sb	a0, 9(s0)
    sb	a1, 10(s0)
    sb	a3, 11(s0)
    mv	a0, s2
    mv	a1, s4
    mv	a3, s1
    call	asmx_render
    li	a1, 64
    sb	a1, 0(s5)
    beqz	a0, .LBB11_43
# %bb.56:
.Lpcrel_hi39:
    auipc	a1, %got_pcrel_hi(x86_zero_offset)
    ld	s1, %pcrel_lo(.Lpcrel_hi39)(a1)
    mv	a3, s0
    j	.LBB11_24
.LBB11_57:                              # %x86_fs_address.exit.thread61
    li	a1, 64
    sb	a1, 0(s5)
    j	.LBB11_43
.Lfunc_end11:
    .size	asmx_x86_address, .Lfunc_end11-asmx_x86_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function x86_indexed_address
.LCPI12_0:
    .quad	216172782147338496              # 0x300000002000100
    .text
    .globl	x86_indexed_address
    .p2align	1
    .type	x86_indexed_address,@function
x86_indexed_address:                    # @x86_indexed_address
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_remember_state
    mv	s0, a1
    li	a1, 4
    bltu	a3, a1, .LBB12_16
# %bb.1:                                # %next.828
    mv	s4, a3
    mv	s3, a2
    mv	s1, a0
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a2, 13(a2)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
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
    li	a2, 44
    bne	a1, a2, .LBB12_3
# %bb.2:
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(x86_zero_offset)
    ld	s2, %pcrel_lo(.Lpcrel_hi46)(a0)
    j	.LBB12_5
.LBB12_3:                               # %next.836
    li	a1, 56
    call	asmx_x86_register
    beqz	a0, .LBB12_16
# %bb.4:                                # %next.842
    mv	s2, a0
    addi	s3, s3, 8
    addi	s4, s4, -1
.LBB12_5:                               # %bb.punctuation
    ori	a0, s4, 2
    li	a1, 6
    bne	a0, a1, .LBB12_16
# %bb.6:                                # %next.856
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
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
    bne	a0, a1, .LBB12_16
# %bb.7:                                # %next.864
    lbu	a0, 17(s3)
    lbu	a1, 16(s3)
    lbu	a2, 21(s3)
    lbu	a3, 22(s3)
    lbu	a4, 23(s3)
    lbu	a5, 20(s3)
    lbu	a6, 18(s3)
    lbu	a7, 19(s3)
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
    li	a1, 56
    call	asmx_x86_register
    beqz	a0, .LBB12_16
# %bb.8:                                # %next.872
    lbu	a1, 25(s3)
    lbu	a2, 24(s3)
    lbu	a3, 26(s3)
    lbu	a4, 27(s3)
    slli	a1, a1, 8
    lbu	a5, 29(s3)
    lbu	a6, 30(s3)
    lbu	a7, 31(s3)
    lbu	t0, 28(s3)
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
    li	a3, 4
    or	a2, a2, a1
    bne	s4, a3, .LBB12_12
# %bb.9:
    li	a1, 0
.LBB12_10:                              # %bb.close
    lbu	a2, 0(a2)
    li	a3, 41
    bne	a2, a3, .LBB12_16
# %bb.11:                               # %next.902
    li	a3, 0
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	a1, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s2, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a4, 11(s0)
    srli	a2, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    srli	t1, a0, 56
.Lpcrel_hi48:
    auipc	a1, %got_pcrel_hi(x86_index_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi48)(a1)
    sb	a6, 20(s0)
    sb	a7, 21(s0)
    sb	t0, 22(s0)
    sb	t1, 23(s0)
    sb	a0, 16(s0)
    sb	a2, 17(s0)
    mv	a0, s1
    mv	a2, s0
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    tail	asmx_render
.LBB12_12:                              # %next.876
    .cfi_restore_state
    lbu	a1, 0(a2)
    li	a2, 44
    bne	a1, a2, .LBB12_16
# %bb.13:                               # %next.882
    lbu	a1, 33(s3)
    lbu	a2, 32(s3)
    lbu	a3, 37(s3)
    lbu	a4, 38(s3)
    lbu	a5, 39(s3)
    lbu	a6, 36(s3)
    lbu	a7, 34(s3)
    lbu	t0, 35(s3)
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
    mv	s4, a0
    mv	a0, a1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB12_16
# %bb.14:                               # %next.891
    lbu	a1, 1(s0)
    lbu	a2, 0(s0)
    lbu	a3, 5(s0)
    lbu	a4, 6(s0)
    lbu	a5, 7(s0)
    lbu	a6, 4(s0)
    lbu	a7, 2(s0)
    lbu	t0, 3(s0)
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
    addi	a1, a1, -1
    li	a2, 139
    sltiu	a3, a1, 8
    srl	a2, a2, a1
    and	a2, a2, a3
    beqz	a2, .LBB12_16
# %bb.15:                               # %switch.lookup
    mv	a0, s4
    lbu	a2, 41(s3)
    lbu	a3, 40(s3)
    lbu	a4, 42(s3)
    lbu	a5, 43(s3)
    slli	a2, a2, 8
    or	a2, a2, a3
    lbu	a3, 44(s3)
    lbu	a6, 45(s3)
    lbu	a7, 46(s3)
    lbu	t0, 47(s3)
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
.Lpcrel_hi47:
    auipc	a5, %pcrel_hi(.LCPI12_0)
    ld	a5, %pcrel_lo(.Lpcrel_hi47)(a5)
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, a3
    or	a6, t0, a7
    or	a3, a6, a3
    slli	a1, a1, 3
    or	a2, a2, a4
    slli	a3, a3, 32
    srl	a1, a5, a1
    or	a2, a2, a3
    j	.LBB12_10
.LBB12_16:                              # %common.ret
    li	a0, 0
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end12:
    .size	x86_indexed_address, .Lfunc_end12-x86_indexed_address
    .cfi_endproc
                                        # -- End function
    .globl	x86_fs_address                  # -- Begin function x86_fs_address
    .p2align	1
    .type	x86_fs_address,@function
x86_fs_address:                         # @x86_fs_address
    .cfi_startproc
# %bb.0:                                # %entry
    li	a4, 3
    bne	a3, a4, .LBB13_5
# %bb.1:                                # %next.931
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_remember_state
    lbu	a3, 9(a2)
    lbu	a4, 8(a2)
    lbu	a5, 13(a2)
    lbu	a6, 14(a2)
    lbu	a7, 15(a2)
    lbu	t0, 12(a2)
    lbu	t1, 10(a2)
    lbu	t2, 11(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a3, a6, a3
    slli	a4, a4, 32
    or	a3, a3, a4
    lbu	a3, 0(a3)
    li	a4, 58
    bne	a3, a4, .LBB13_13
# %bb.2:                                # %next.939
    lbu	a3, 17(a2)
    lbu	a4, 16(a2)
    lbu	a5, 21(a2)
    lbu	a6, 22(a2)
    lbu	a7, 23(a2)
    lbu	t0, 20(a2)
    lbu	t1, 18(a2)
    lbu	a2, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    or	s0, a4, a2
    li	a2, 64
    mv	s3, s0
    lbu	a3, 0(s0)
    beqz	a3, .LBB13_13
.LBB13_3:                               # %bb.modifier.i
                                        # =>This Inner Loop Header: Depth=1
    beq	a3, a2, .LBB13_6
# %bb.4:                                # %next.971.i
                                        #   in Loop: Header=BB13_3 Depth=1
    addi	s3, s3, 1
    lbu	a3, 0(s3)
    bnez	a3, .LBB13_3
    j	.LBB13_13
.LBB13_5:
    li	a0, 0
    ret
.LBB13_6:                               # %bb.suffix.i
    .cfi_restore_state
    .cfi_remember_state
    lbu	a2, 2(s3)
    lbu	a3, 1(s3)
    lbu	a4, 3(s3)
    lbu	a5, 4(s3)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	a2, a2, 48
    lui	a3, 458495
    srli	a2, a2, 48
    slli	a3, a3, 1
    or	a2, a2, a4
    addi	a3, a3, -33
    lui	a4, 287989
    and	a2, a2, a3
    addi	a3, a4, 84
    bne	a2, a3, .LBB13_13
# %bb.7:                                # %next.981.i
    lbu	a2, 5(s3)
    andi	a2, a2, 223
    li	a3, 70
    bne	a2, a3, .LBB13_13
# %bb.8:                                # %bb.address.i
    lbu	a2, 6(s3)
    beqz	a2, .LBB13_15
# %bb.9:                                # %bb.address.i
    li	a3, 45
    beq	a2, a3, .LBB13_11
# %bb.10:                               # %bb.address.i
    li	a3, 43
    bne	a2, a3, .LBB13_13
.LBB13_11:                              # %next.1012.i
    mv	s1, a0
    addi	a0, s3, 6
    mv	s4, a1
    call	asmx_literal
    beqz	a0, .LBB13_14
# %bb.12:
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(x86_tls_displaced)
    ld	s2, %pcrel_lo(.Lpcrel_hi50)(a0)
    j	.LBB13_16
.LBB13_13:                              # %common.ret.loopexit
    li	a0, 0
.LBB13_14:
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.LBB13_15:
    .cfi_restore_state
    mv	s1, a0
    mv	s4, a1
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(x86_tls_address)
    ld	s2, %pcrel_lo(.Lpcrel_hi49)(a0)
.LBB13_16:                              # %bb.named.i
    sb	zero, 0(s3)
    mv	a0, s0
    call	asmx_is_data_name
    beqz	a0, .LBB13_18
# %bb.17:                               # %next.1027.i
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(x86_tls_slot)
    ld	a0, %pcrel_lo(.Lpcrel_hi51)(a0)
    srli	a1, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    mv	a2, s4
    sb	a5, 12(s4)
    sb	a6, 13(s4)
    sb	a7, 14(s4)
    sb	t0, 15(s4)
    sb	a0, 8(s4)
    sb	a1, 9(s4)
    sb	a3, 10(s4)
    sb	a4, 11(s4)
    mv	a0, s1
    mv	a1, s2
    mv	a3, s0
    call	asmx_render
.LBB13_18:                              # %bb.restore.i
    li	a1, 64
    sb	a1, 0(s3)
    j	.LBB13_14
.Lfunc_end13:
    .size	x86_fs_address, .Lfunc_end13-x86_fs_address
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_symbol                  # -- Begin function x86_tls_symbol
    .p2align	1
    .type	x86_tls_symbol,@function
x86_tls_symbol:                         # @x86_tls_symbol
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
    beqz	a4, .LBB14_4
# %bb.1:
    li	a4, 64
    mv	s3, a2
    lbu	a5, 0(a2)
    beqz	a5, .LBB14_21
.LBB14_2:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    beq	a5, a4, .LBB14_7
# %bb.3:                                # %next.599.i
                                        #   in Loop: Header=BB14_2 Depth=1
    addi	s3, s3, 1
    lbu	a5, 0(s3)
    bnez	a5, .LBB14_2
    j	.LBB14_21
.LBB14_4:                               # %bb.modifier.preheader
    li	a4, 64
    mv	s3, a2
    lbu	a5, 0(a2)
    beqz	a5, .LBB14_21
.LBB14_5:                               # %bb.modifier
                                        # =>This Inner Loop Header: Depth=1
    beq	a5, a4, .LBB14_14
# %bb.6:                                # %next.971
                                        #   in Loop: Header=BB14_5 Depth=1
    addi	s3, s3, 1
    lbu	a5, 0(s3)
    bnez	a5, .LBB14_5
    j	.LBB14_21
.LBB14_7:                               # %bb.model.i
    lbu	a4, 2(s3)
    lbu	a5, 1(s3)
    lbu	a6, 3(s3)
    lbu	a7, 4(s3)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a7, a6
    slli	a4, a4, 48
    lui	a6, 458495
    srli	a4, a4, 48
    slli	a6, a6, 1
    or	a4, a4, a5
    addi	a5, a6, -33
    lui	a6, 324869
    and	a4, a4, a5
    addi	a5, a6, 1092
    bne	a4, a5, .LBB14_21
# %bb.8:                                # %next.609.i
    lbu	a4, 6(s3)
    lbu	a5, 5(s3)
    slli	a4, a4, 8
    lui	a6, 14
    or	a4, a4, a5
    addi	a5, a6, -33
    lui	a6, 4
    and	a4, a4, a5
    addi	a5, a6, 1606
    bne	a4, a5, .LBB14_21
# %bb.9:                                # %next.996
    addi	a4, s3, 7
    lbu	a5, 0(a4)
    beqz	a5, .LBB14_17
.LBB14_10:                              # %bb.addend
    li	a6, 45
    beq	a5, a6, .LBB14_12
# %bb.11:                               # %bb.addend
    li	a6, 43
    bne	a5, a6, .LBB14_21
.LBB14_12:                              # %next.1012
    mv	s5, a3
    mv	s0, a0
    mv	s2, a2
    mv	a0, a4
    mv	s4, a1
    call	asmx_literal
    beqz	a0, .LBB14_22
# %bb.13:
.Lpcrel_hi53:
    auipc	a0, %got_pcrel_hi(x86_tls_displaced)
    ld	s1, %pcrel_lo(.Lpcrel_hi53)(a0)
    mv	a2, s2
    j	.LBB14_18
.LBB14_14:                              # %bb.suffix
    lbu	a4, 2(s3)
    lbu	a5, 1(s3)
    lbu	a6, 3(s3)
    lbu	a7, 4(s3)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a7, a6
    slli	a4, a4, 48
    lui	a6, 458495
    srli	a4, a4, 48
    slli	a6, a6, 1
    or	a4, a4, a5
    addi	a5, a6, -33
    lui	a6, 287989
    and	a4, a4, a5
    addi	a5, a6, 84
    bne	a4, a5, .LBB14_21
# %bb.15:                               # %next.981
    lbu	a4, 5(s3)
    andi	a4, a4, 223
    li	a5, 70
    bne	a4, a5, .LBB14_21
# %bb.16:                               # %bb.address
    addi	a4, s3, 6
    lbu	a5, 0(a4)
    bnez	a5, .LBB14_10
.LBB14_17:
    mv	s5, a3
    mv	s0, a0
    mv	s4, a1
.Lpcrel_hi52:
    auipc	a0, %got_pcrel_hi(x86_tls_address)
    ld	s1, %pcrel_lo(.Lpcrel_hi52)(a0)
.LBB14_18:                              # %bb.named
    sb	zero, 0(s3)
    mv	s2, a2
    mv	a0, a2
    call	asmx_is_data_name
    beqz	a0, .LBB14_20
# %bb.19:                               # %next.1027
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    mv	a2, s4
    sb	a4, 12(s4)
    sb	a5, 13(s4)
    sb	a6, 14(s4)
    sb	a7, 15(s4)
    sb	s5, 8(s4)
    sb	a0, 9(s4)
    sb	a1, 10(s4)
    sb	a3, 11(s4)
    mv	a0, s0
    mv	a1, s1
    mv	a3, s2
    call	asmx_render
.LBB14_20:                              # %bb.restore
    li	a1, 64
    sb	a1, 0(s3)
    j	.LBB14_22
.LBB14_21:                              # %common.ret.loopexit57
    li	a0, 0
.LBB14_22:                              # %common.ret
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
.Lfunc_end14:
    .size	x86_tls_symbol, .Lfunc_end14-x86_tls_symbol
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_pointer      # -- Begin function asmx_lower_x86_tls_pointer
    .p2align	1
    .type	asmx_lower_x86_tls_pointer,@function
asmx_lower_x86_tls_pointer:             # @asmx_lower_x86_tls_pointer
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
    mv	s0, a2
    mv	s3, a0
    lbu	a0, 161(a4)
    lbu	a2, 160(a4)
    lbu	a5, 162(a4)
    lbu	a6, 163(a4)
    lbu	a7, 165(a4)
    lbu	t0, 166(a4)
    lbu	t1, 167(a4)
    lbu	t2, 164(a4)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, t2
    or	a7, t1, t0
    or	a5, a6, a5
    or	a2, a7, a2
    or	a0, a0, a5
    slli	a2, a2, 32
    lbu	a5, 0(s0)
    lbu	a6, 1(s0)
    lbu	a7, 4(s0)
    lbu	t0, 5(s0)
    lbu	t1, 6(s0)
    lbu	t2, 7(s0)
    or	s1, a2, a0
    lbu	a0, 2(s0)
    lbu	a2, 3(s0)
    slli	a6, a6, 8
    or	a5, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t0, a7
    or	a7, t2, t1
    slli	a0, a0, 16
    slli	a2, a2, 24
    or	a0, a0, a2
    or	a2, a7, a6
    or	a0, a0, a5
    slli	a2, a2, 32
    or	s4, a2, a0
    beqz	s1, .LBB15_5
# %bb.1:                                # %bb.complete_pointer
    li	a2, 7
    li	a0, -1
    bne	a3, a2, .LBB15_28
# %bb.2:                                # %next.1132
    mv	s2, a1
    mv	s5, a4
.Lpcrel_hi58:
    auipc	a0, %got_pcrel_hi(x86_lea_q)
    ld	a1, %pcrel_lo(.Lpcrel_hi58)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB15_14
# %bb.3:                                # %bb.complete_address.thread
    lbu	a1, 17(s0)
    lbu	a2, 16(s0)
    lbu	a3, 21(s0)
    lbu	a4, 22(s0)
    lbu	a5, 23(s0)
    lbu	a6, 20(s0)
    lbu	a7, 18(s0)
    lbu	t0, 19(s0)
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
    li	a2, 40
    bne	a1, a2, .LBB15_27
# %bb.4:                                # %next.1162
    mv	s6, a0
    lbu	a0, 25(s0)
    lbu	a1, 24(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    lbu	a5, 28(s0)
    lbu	a6, 26(s0)
    lbu	a7, 27(s0)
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
    li	a1, 56
    call	asmx_x86_register
    beq	a0, s1, .LBB15_17
    j	.LBB15_27
.LBB15_5:                               # %next.1058
    li	a0, 6
    bne	a3, a0, .LBB15_13
# %bb.6:                                # %next.1062
    mv	s2, s3
    mv	s1, a1
    mv	s3, a4
.Lpcrel_hi54:
    auipc	a0, %got_pcrel_hi(x86_move_q)
    ld	a1, %pcrel_lo(.Lpcrel_hi54)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB15_28
# %bb.7:                                # %next.1070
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
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi55:
    auipc	a1, %got_pcrel_hi(x86_fs_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi55)(a1)
    call	asmx_streq
    beqz	a0, .LBB15_28
# %bb.8:                                # %next.1080
    lbu	a0, 17(s0)
    lbu	a1, 16(s0)
    lbu	a2, 21(s0)
    lbu	a3, 22(s0)
    lbu	a4, 23(s0)
    lbu	a5, 20(s0)
    lbu	a6, 18(s0)
    lbu	a7, 19(s0)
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
    li	a1, 58
    bne	a0, a1, .LBB15_13
# %bb.9:                                # %next.1088
    lbu	a0, 25(s0)
    lbu	a1, 24(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    lbu	a5, 28(s0)
    lbu	a6, 26(s0)
    lbu	a7, 27(s0)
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
.Lpcrel_hi56:
    auipc	a1, %got_pcrel_hi(x86_zero_offset)
    ld	a1, %pcrel_lo(.Lpcrel_hi56)(a1)
    call	asmx_streq
    beqz	a0, .LBB15_28
# %bb.10:                               # %next.1098
    lbu	a0, 33(s0)
    lbu	a1, 32(s0)
    lbu	a2, 37(s0)
    lbu	a3, 38(s0)
    lbu	a4, 39(s0)
    lbu	a5, 36(s0)
    lbu	a6, 34(s0)
    lbu	a7, 35(s0)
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
    li	a2, 44
    li	a0, -1
    bne	a1, a2, .LBB15_28
# %bb.11:                               # %next.1106
    lbu	a0, 41(s0)
    lbu	a1, 40(s0)
    lbu	a2, 45(s0)
    lbu	a3, 46(s0)
    lbu	a4, 47(s0)
    lbu	a5, 44(s0)
    lbu	a6, 42(s0)
    lbu	a7, 43(s0)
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
    li	a1, 56
    call	asmx_x86_register
    mv	a3, a0
    li	a0, -1
    beqz	a3, .LBB15_28
# %bb.12:                               # %next.1114
    srli	a0, a3, 8
    srli	a1, a3, 16
    srli	a2, a3, 24
    srli	a4, a3, 32
    srli	a5, a3, 40
    srli	a6, a3, 48
    srli	a7, a3, 56
    sb	a4, 164(s3)
    sb	a5, 165(s3)
    sb	a6, 166(s3)
    sb	a7, 167(s3)
    sb	a3, 160(s3)
    sb	a0, 161(s3)
    sb	a1, 162(s3)
    sb	a2, 163(s3)
.Lpcrel_hi57:
    auipc	a0, %got_pcrel_hi(x86_tls_kill_base)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a0)
    mv	a0, s2
    mv	a2, s1
    call	asmx_render
    j	.LBB15_26
.LBB15_13:
    li	a0, 0
    j	.LBB15_28
.LBB15_14:                              # %next.1140
    mv	s6, a0
.Lpcrel_hi59:
    auipc	a0, %got_pcrel_hi(x86_add_q)
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB15_27
# %bb.15:                               # %bb.complete_address
    lbu	a0, 17(s0)
    lbu	a1, 16(s0)
    lbu	a2, 21(s0)
    lbu	a3, 22(s0)
    lbu	a4, 23(s0)
    lbu	a5, 20(s0)
    lbu	a6, 18(s0)
    lbu	a7, 19(s0)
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
    li	a1, 40
    bne	a0, a1, .LBB15_27
# %bb.16:                               # %bb.initial_rip
    lbu	a0, 25(s0)
    lbu	a1, 24(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    lbu	a5, 28(s0)
    lbu	a6, 26(s0)
    lbu	a7, 27(s0)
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
.Lpcrel_hi60:
    auipc	a1, %got_pcrel_hi(x86_rip_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a1)
    call	asmx_streq
    beqz	a0, .LBB15_27
.LBB15_17:                              # %bb.closing_paren
    lbu	a0, 33(s0)
    lbu	a1, 32(s0)
    lbu	a2, 37(s0)
    lbu	a3, 38(s0)
    lbu	a4, 39(s0)
    lbu	a5, 36(s0)
    lbu	a6, 34(s0)
    lbu	a7, 35(s0)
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
    li	a2, 41
    li	a0, -1
    bne	a1, a2, .LBB15_28
# %bb.18:                               # %next.1187
    lbu	a1, 41(s0)
    lbu	a2, 40(s0)
    lbu	a3, 45(s0)
    lbu	a4, 46(s0)
    lbu	a5, 47(s0)
    lbu	a6, 44(s0)
    lbu	a7, 42(s0)
    lbu	t0, 43(s0)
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
    bne	a1, a2, .LBB15_28
# %bb.19:                               # %next.1195
    lbu	a0, 49(s0)
    lbu	a1, 48(s0)
    lbu	a2, 53(s0)
    lbu	a3, 54(s0)
    lbu	a4, 55(s0)
    lbu	a5, 52(s0)
    lbu	a6, 50(s0)
    lbu	a7, 51(s0)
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
    li	a1, 56
    call	asmx_x86_register
    beqz	a0, .LBB15_27
# %bb.20:                               # %next.1203
    mv	a3, a0
    lbu	a0, 9(s0)
    lbu	a1, 8(s0)
    lbu	a2, 13(s0)
    lbu	a4, 14(s0)
    lbu	a5, 15(s0)
    lbu	a6, 12(s0)
    lbu	a7, 10(s0)
    lbu	t0, 11(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a2, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, t0, a7
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a2, a1, a0
    beqz	s6, .LBB15_22
# %bb.21:                               # %next.1207
    mv	a0, s3
    mv	a1, s2
    li	a4, 0
    call	x86_tls_symbol
    mv	a1, a0
    j	.LBB15_24
.LBB15_22:                              # %bb.initial_tls
    bne	a3, s1, .LBB15_27
# %bb.23:                               # %next.1222
    mv	a0, s3
    mv	a1, s2
    mv	a3, s1
    call	asmx_x86_initial_tls
    mv	a1, a0
    sb	zero, 44(s5)
    sb	zero, 45(s5)
    sb	zero, 46(s5)
    sb	zero, 47(s5)
    sb	zero, 40(s5)
    sb	zero, 41(s5)
    sb	zero, 42(s5)
    sb	zero, 43(s5)
.LBB15_24:                              # %bb.validated
    li	a0, -1
    beqz	a1, .LBB15_28
# %bb.25:                               # %next.1235
    sb	zero, 164(s5)
    sb	zero, 165(s5)
    sb	zero, 166(s5)
    sb	zero, 167(s5)
    sb	zero, 160(s5)
    sb	zero, 161(s5)
    sb	zero, 162(s5)
    sb	zero, 163(s5)
.LBB15_26:                              # %common.ret
    li	a0, 1
    j	.LBB15_28
.LBB15_27:
    li	a0, -1
.LBB15_28:                              # %common.ret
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
.Lfunc_end15:
    .size	asmx_lower_x86_tls_pointer, .Lfunc_end15-asmx_lower_x86_tls_pointer
    .cfi_endproc
                                        # -- End function
    .globl	x86_rip_relative                # -- Begin function x86_rip_relative
    .p2align	1
    .type	x86_rip_relative,@function
x86_rip_relative:                       # @x86_rip_relative
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_remember_state
    mv	s0, a2
    mv	s1, a1
    mv	s2, a0
    li	a0, 43
    li	a1, 45
    mv	s3, a2
    lbu	s4, 0(a2)
    beqz	s4, .LBB16_4
.LBB16_1:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	s4, a0, .LBB16_6
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    beq	s4, a1, .LBB16_6
# %bb.3:                                # %next.1257
                                        #   in Loop: Header=BB16_1 Depth=1
    addi	s3, s3, 1
    lbu	s4, 0(s3)
    bnez	s4, .LBB16_1
.LBB16_4:                               # %bb.direct
    mv	a0, s0
    call	asmx_is_data_name
    beqz	a0, .LBB16_10
# %bb.5:                                # %next.1264
.Lpcrel_hi61:
    auipc	a0, %got_pcrel_hi(x86_rip_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi61)(a0)
    mv	a0, s2
    mv	a2, s1
    mv	a3, s0
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    tail	asmx_render
.LBB16_6:                               # %bb.displaced
    .cfi_restore_state
    mv	a0, s3
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB16_10
# %bb.7:                                # %next.1283
    sb	zero, 0(s3)
    mv	a0, s0
    call	asmx_is_data_name
    beqz	a0, .LBB16_9
# %bb.8:                                # %next.1290
.Lpcrel_hi62:
    auipc	a0, %got_pcrel_hi(x86_rip_displaced)
    ld	a1, %pcrel_lo(.Lpcrel_hi62)(a0)
    mv	a0, s2
    mv	a2, s1
    mv	a3, s0
    call	asmx_render
    sb	s4, 0(s3)
    j	.LBB16_11
.LBB16_9:                               # %bb.bad_name
    sb	s4, 0(s3)
.LBB16_10:                              # %common.ret
    li	a0, 0
.LBB16_11:                              # %common.ret
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end16:
    .size	x86_rip_relative, .Lfunc_end16-x86_rip_relative
    .cfi_endproc
                                        # -- End function
    .globl	x86_lea                         # -- Begin function x86_lea
    .p2align	1
    .type	x86_lea,@function
x86_lea:                                # @x86_lea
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
    mv	s3, a2
    addi	a2, a3, -12
    li	a4, -6
    bltu	a2, a4, .LBB17_7
# %bb.1:                                # %next.1319
    mv	s5, a3
    mv	s2, a0
    mv	s0, a1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
.Lpcrel_hi63:
    auipc	a0, %got_pcrel_hi(x86_lea_q)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a0)
    mv	a0, s4
    call	asmx_streq
    mv	s1, a0
    bnez	a0, .LBB17_3
# %bb.2:                                # %next.1329
.Lpcrel_hi64:
    auipc	a0, %got_pcrel_hi(x86_lea_l)
    ld	a1, %pcrel_lo(.Lpcrel_hi64)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB17_8
.LBB17_3:                               # %bb.operands
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 14(s3)
    lbu	a4, 15(s3)
    lbu	a5, 12(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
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
.Lpcrel_hi65:
    auipc	a1, %got_pcrel_hi(x86_fs_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi65)(a1)
    call	asmx_streq
    bnez	a0, .LBB17_7
# %bb.4:                                # %next.1347
    addi	s4, s5, -3
    addi	s5, s3, 8
    slli	a0, s4, 3
    add	a1, s5, a0
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB17_7
# %bb.5:                                # %next.1362
    add	a0, a0, s3
    lbu	a1, 17(a0)
    lbu	a2, 16(a0)
    lbu	a3, 21(a0)
    lbu	a4, 22(a0)
    lbu	a5, 23(a0)
    lbu	a6, 20(a0)
    lbu	a7, 18(a0)
    lbu	a0, 19(a0)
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
    beqz	s1, .LBB17_9
# %bb.6:                                # %next.1362
    li	a1, 56
    j	.LBB17_10
.LBB17_7:
    li	a0, 0
.LBB17_8:                               # %common.ret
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
.LBB17_9:
    .cfi_restore_state
    li	a1, 52
.LBB17_10:                              # %next.1362
    call	asmx_x86_register
    beqz	a0, .LBB17_8
# %bb.11:                               # %next.1376
    mv	s3, a0
    mv	a0, s2
    mv	a1, s5
    mv	a2, s4
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB17_8
# %bb.12:                               # %next.1389
    srli	a1, s3, 8
    srli	a3, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    mv	a2, s0
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s3, 8(s0)
    sb	a1, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
.Lpcrel_hi66:
    auipc	a1, %got_pcrel_hi(x86_lea_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi66)(a1)
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    bnez	s1, .LBB17_8
# %bb.13:                               # %next.1403
.Lpcrel_hi67:
    auipc	a0, %got_pcrel_hi(x86_load_trunc)
    ld	a1, %pcrel_lo(.Lpcrel_hi67)(a0)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB17_8
.Lfunc_end17:
    .size	x86_lea, .Lfunc_end17-x86_lea
    .cfi_endproc
                                        # -- End function
    .globl	x86_got                         # -- Begin function x86_got
    .p2align	1
    .type	x86_got,@function
x86_got:                                # @x86_got
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_remember_state
    mv	s1, a2
    li	a2, 7
    bne	a3, a2, .LBB18_10
# %bb.1:                                # %next.1422
    mv	s0, a0
    mv	s3, a1
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 5(s1)
    lbu	a3, 6(s1)
    lbu	a4, 7(s1)
    lbu	a5, 4(s1)
    lbu	a6, 2(s1)
    lbu	a7, 3(s1)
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
.Lpcrel_hi68:
    auipc	a1, %got_pcrel_hi(x86_move_q)
    ld	a1, %pcrel_lo(.Lpcrel_hi68)(a1)
    call	asmx_streq
    beqz	a0, .LBB18_11
# %bb.2:                                # %next.1432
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
    or	a0, a0, a2
.Lpcrel_hi69:
    auipc	a1, %got_pcrel_hi(x86_rip_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi69)(a1)
    call	asmx_streq
    beqz	a0, .LBB18_11
# %bb.3:                                # %next.1442
    lbu	a0, 17(s1)
    lbu	a1, 16(s1)
    lbu	a2, 21(s1)
    lbu	a3, 22(s1)
    lbu	a4, 23(s1)
    lbu	a5, 20(s1)
    lbu	a6, 18(s1)
    lbu	a7, 19(s1)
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
    li	a1, 40
    bne	a0, a1, .LBB18_10
# %bb.4:                                # %next.1450
    lbu	a0, 33(s1)
    lbu	a1, 32(s1)
    lbu	a2, 37(s1)
    lbu	a3, 38(s1)
    lbu	a4, 39(s1)
    lbu	a5, 36(s1)
    lbu	a6, 34(s1)
    lbu	a7, 35(s1)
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
    li	a1, 41
    bne	a0, a1, .LBB18_10
# %bb.5:                                # %next.1458
    lbu	a0, 41(s1)
    lbu	a1, 40(s1)
    lbu	a2, 45(s1)
    lbu	a3, 46(s1)
    lbu	a4, 47(s1)
    lbu	a5, 44(s1)
    lbu	a6, 42(s1)
    lbu	a7, 43(s1)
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
    bne	a0, a1, .LBB18_10
# %bb.6:                                # %next.1466
    lbu	a0, 49(s1)
    lbu	a1, 48(s1)
    lbu	a2, 53(s1)
    lbu	a3, 54(s1)
    lbu	a4, 55(s1)
    lbu	a5, 52(s1)
    lbu	a6, 50(s1)
    lbu	a7, 51(s1)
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
    li	a1, 56
    call	asmx_x86_register
    beqz	a0, .LBB18_11
# %bb.7:                                # %next.1474
    lbu	a1, 9(s1)
    lbu	a2, 8(s1)
    lbu	a3, 13(s1)
    lbu	a4, 14(s1)
    lbu	a5, 15(s1)
    lbu	a6, 12(s1)
    lbu	a7, 10(s1)
    lbu	t0, 11(s1)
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
    or	s2, a2, a1
    li	a1, 64
    mv	s1, s2
    lbu	a2, 0(s2)
    beqz	a2, .LBB18_10
.LBB18_8:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a1, .LBB18_12
# %bb.9:                                # %next.1485
                                        #   in Loop: Header=BB18_8 Depth=1
    addi	s1, s1, 1
    lbu	a2, 0(s1)
    bnez	a2, .LBB18_8
.LBB18_10:                              # %common.ret.loopexit
    li	a0, 0
.LBB18_11:                              # %common.ret
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.LBB18_12:                              # %bb.suffix
    .cfi_restore_state
    mv	s4, a0
.Lpcrel_hi70:
    auipc	a0, %got_pcrel_hi(x86_got_suffix)
    ld	a1, %pcrel_lo(.Lpcrel_hi70)(a0)
    mv	a0, s1
    call	asmx_streq
    bnez	a0, .LBB18_14
# %bb.13:                               # %next.1495
.Lpcrel_hi71:
    auipc	a0, %got_pcrel_hi(x86_got_suffix_lower)
    ld	a1, %pcrel_lo(.Lpcrel_hi71)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB18_11
.LBB18_14:                              # %bb.address
    sb	zero, 0(s1)
    mv	a0, s2
    call	asmx_is_data_name
    beqz	a0, .LBB18_16
# %bb.15:                               # %next.1510
    srli	a1, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
    srli	t0, s4, 56
    mv	a2, s3
    sb	a5, 12(s3)
    sb	a6, 13(s3)
    sb	a7, 14(s3)
    sb	t0, 15(s3)
    sb	s4, 8(s3)
    sb	a1, 9(s3)
    sb	a3, 10(s3)
    sb	a4, 11(s3)
.Lpcrel_hi72:
    auipc	a1, %got_pcrel_hi(x86_got_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi72)(a1)
    mv	s3, a0
    mv	a0, s0
    mv	a3, s2
    call	asmx_render
    mv	a0, s3
.LBB18_16:                              # %bb.restore
    li	a1, 64
    sb	a1, 0(s1)
    j	.LBB18_11
.Lfunc_end18:
    .size	x86_got, .Lfunc_end18-x86_got
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_memory                 # -- Begin function asmx_x86_memory
    .p2align	1
    .type	asmx_x86_memory,@function
asmx_x86_memory:                        # @asmx_x86_memory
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
    mv	s2, a2
    addi	a2, a3, -12
    li	a4, -6
    bltu	a2, a4, .LBB19_19
# %bb.1:                                # %next.1540
    mv	s5, a3
    mv	s1, a0
    mv	s0, a1
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    lbu	a2, 5(s2)
    lbu	a3, 4(s2)
    lbu	a4, 6(s2)
    lbu	a5, 7(s2)
    lbu	a6, 2(s2)
    lbu	a7, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
.Lpcrel_hi73:
    auipc	a1, %got_pcrel_hi(x86_memory_codes)
    or	a4, a4, a5
    ld	s6, %pcrel_lo(.Lpcrel_hi73)(a1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s3, a2, a0
    addi	s6, s6, 16
.LBB19_2:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    addi	a1, s6, -16
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB19_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB19_2 Depth=1
    lbu	a0, 16(s6)
    addi	s6, s6, 32
    bnez	a0, .LBB19_2
    j	.LBB19_20
.LBB19_4:                               # %asmx_x86_find.exit
    li	a0, 16
    beq	s6, a0, .LBB19_19
# %bb.5:                                # %next.1551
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
    or	s4, a2, a0
    lbu	a0, 0(s4)
    lbu	s3, 8(s6)
    li	a1, 37
    bne	a0, a1, .LBB19_7
# %bb.6:                                # %next.1561
.Lpcrel_hi74:
    auipc	a0, %got_pcrel_hi(x86_fs_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi74)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB19_14
.LBB19_7:                               # %bb.load_instruction
    lbu	a0, -8(s6)
    beqz	a0, .LBB19_20
# %bb.8:                                # %next.1573
    addi	s4, s5, -3
    addi	s5, s2, 8
    slli	a0, s4, 3
    add	a1, s5, a0
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB19_19
# %bb.9:                                # %next.1588
    add	a0, a0, s2
    lbu	a1, 17(a0)
    lbu	a2, 16(a0)
    lbu	a3, 21(a0)
    lbu	a4, 22(a0)
    lbu	a5, 23(a0)
    lbu	a6, 20(a0)
    lbu	a7, 18(a0)
    lbu	a0, 19(a0)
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
    mv	a1, s3
    call	asmx_x86_register
    beqz	a0, .LBB19_20
# %bb.10:                               # %next.1600
    mv	s3, a0
    mv	a0, s1
    mv	a1, s5
    mv	a2, s4
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB19_20
# %bb.11:                               # %next.1613
    lbu	a2, 9(s6)
.Lpcrel_hi75:
    auipc	a1, %got_pcrel_hi(x86_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi75)(a1)
    addi	s6, s6, -8
    addi	a2, a2, -116
    snez	s1, a2
.LBB19_12:                              # %bb.render
    srli	a3, s6, 8
    srli	a4, s6, 16
    srli	a5, s6, 24
    srli	a6, s6, 32
    srli	a7, s6, 40
    srli	t0, s6, 48
    srli	t1, s6, 56
    mv	a2, s0
    sb	a6, 4(s0)
    sb	a7, 5(s0)
    sb	t0, 6(s0)
    sb	t1, 7(s0)
    sb	s6, 0(s0)
    sb	a3, 1(s0)
    sb	a4, 2(s0)
    sb	a5, 3(s0)
    srli	a3, s3, 8
    srli	a4, s3, 16
    srli	a5, s3, 24
    srli	a6, s3, 32
    srli	a7, s3, 40
    srli	t0, s3, 48
    srli	t1, s3, 56
    sb	a6, 12(s0)
    sb	a7, 13(s0)
    sb	t0, 14(s0)
    sb	t1, 15(s0)
    sb	s3, 8(s0)
    sb	a3, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    bnez	s1, .LBB19_20
# %bb.13:                               # %next.1673
.Lpcrel_hi77:
    auipc	a0, %got_pcrel_hi(x86_load_trunc)
    ld	a1, %pcrel_lo(.Lpcrel_hi77)(a0)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB19_20
.LBB19_14:                              # %bb.store_instruction
    lbu	a0, 0(s6)
    beqz	a0, .LBB19_20
# %bb.15:                               # %next.1624
    mv	a0, s4
    mv	a1, s3
    call	asmx_x86_register
    beqz	a0, .LBB19_20
# %bb.16:                               # %next.1631
    mv	s3, a0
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
    bne	a0, a1, .LBB19_19
# %bb.17:                               # %next.1639
    addi	a2, s5, -3
    addi	a1, s2, 24
    mv	a0, s1
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB19_20
# %bb.18:
.Lpcrel_hi76:
    auipc	a1, %got_pcrel_hi(x86_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi76)(a1)
    li	s1, 1
    j	.LBB19_12
.LBB19_19:
    li	a0, 0
.LBB19_20:                              # %common.ret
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
.Lfunc_end19:
    .size	asmx_x86_memory, .Lfunc_end19-asmx_x86_memory
    .cfi_endproc
                                        # -- End function
    .globl	x86_memory_alu                  # -- Begin function x86_memory_alu
    .p2align	1
    .type	x86_memory_alu,@function
x86_memory_alu:                         # @x86_memory_alu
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
    mv	s4, a3
    mv	s3, a2
    addi	a2, a3, -12
    li	a3, -6
    bgeu	a2, a3, .LBB20_2
.LBB20_1:
    li	a0, 0
    j	.LBB20_5
.LBB20_2:                               # %next.1695
    mv	s1, a0
    mv	s0, a1
    mv	s7, a4
    lbu	a0, 1(s3)
    lbu	a1, 5(s3)
    lbu	a2, 0(s3)
    lbu	a3, 2(s3)
    lbu	a4, 4(s3)
    lbu	a5, 6(s3)
    lbu	a6, 7(s3)
    lbu	a7, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi78:
    auipc	a4, %got_pcrel_hi(x86_memory_alu_codes)
    slli	a7, a7, 24
    ld	s2, %pcrel_lo(.Lpcrel_hi78)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s5, a1, a0
.LBB20_3:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s5
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB20_6
# %bb.4:                                # %next.13.i
                                        #   in Loop: Header=BB20_3 Depth=1
    lbu	a0, 17(s2)
    addi	s2, s2, 17
    bnez	a0, .LBB20_3
.LBB20_5:                               # %common.ret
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
.LBB20_6:                               # %asmx_x86_find.exit
    .cfi_restore_state
    beqz	s2, .LBB20_1
# %bb.7:                                # %next.1706
    addi	s4, s4, -3
    addi	s5, s3, 8
    slli	a0, s4, 3
    add	a1, s5, a0
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB20_1
# %bb.8:                                # %next.1723
    add	a0, a0, s3
    lbu	a1, 21(a0)
    lbu	a2, 17(a0)
    lbu	a3, 16(a0)
    lbu	a4, 20(a0)
    lbu	a5, 22(a0)
    lbu	a6, 23(a0)
    lbu	a7, 18(a0)
    lbu	a0, 19(a0)
    slli	a2, a2, 8
    slli	a1, a1, 8
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    lbu	a4, 16(s2)
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    zext.b	s3, a4
    or	a0, a0, a1
    mv	a1, s3
    call	asmx_x86_register
    beqz	a0, .LBB20_5
# %bb.9:                                # %next.1735
    mv	s6, a0
    mv	a0, s1
    mv	a1, s5
    mv	a2, s4
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB20_5
# %bb.10:                               # %next.1748
    addi	s2, s2, 8
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 4(s0)
    sb	a5, 5(s0)
    sb	a6, 6(s0)
    sb	a7, 7(s0)
    sb	s2, 0(s0)
    sb	a1, 1(s0)
    sb	a2, 2(s0)
    sb	a3, 3(s0)
    srli	a1, s6, 8
    srli	a2, s6, 16
    srli	a3, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a6, s6, 48
    srli	a7, s6, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    li	a4, 56
    sb	s6, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    beq	s3, a4, .LBB20_12
# %bb.11:                               # %next.1748
.Lpcrel_hi80:
    auipc	a1, %got_pcrel_hi(x86_memory_alu_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi80)(a1)
    j	.LBB20_13
.LBB20_12:
.Lpcrel_hi79:
    auipc	a1, %got_pcrel_hi(x86_memory_alu_wide)
    ld	a1, %pcrel_lo(.Lpcrel_hi79)(a1)
.LBB20_13:                              # %next.1748
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    sb	zero, 0(s7)
    li	a0, 1
    j	.LBB20_5
.Lfunc_end20:
    .size	x86_memory_alu, .Lfunc_end20-x86_memory_alu
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_full             # -- Begin function asmx_lower_x86_full
    .p2align	1
    .type	asmx_lower_x86_full,@function
asmx_lower_x86_full:                    # @asmx_lower_x86_full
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
    .cfi_remember_state
    mv	s0, a4
    mv	s3, a3
    mv	s2, a2
    mv	s1, a1
    mv	s4, a0
    call	asmx_x86_control
    beqz	a0, .LBB21_2
.LBB21_1:
    li	a0, 1
    j	.LBB21_3
.LBB21_2:                               # %next.1794
    mv	a0, s4
    mv	a1, s1
    mv	a2, s2
    mv	a3, s3
    call	x86_got
    beqz	a0, .LBB21_4
.LBB21_3:                               # %bb.done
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
.LBB21_4:                               # %next.1805
    .cfi_restore_state
    mv	a0, s4
    mv	a1, s1
    mv	a2, s2
    mv	a3, s3
    call	asmx_x86_memory
    bnez	a0, .LBB21_1
# %bb.5:                                # %next.1816
    addi	a0, s3, -12
    li	a1, -6
    bltu	a0, a1, .LBB21_15
# %bb.6:                                # %next.1695.i
    lbu	a0, 1(s2)
    lbu	a1, 5(s2)
    lbu	a2, 0(s2)
    lbu	a3, 2(s2)
    lbu	a4, 4(s2)
    lbu	a5, 6(s2)
    lbu	a6, 7(s2)
    lbu	a7, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi81:
    auipc	a4, %got_pcrel_hi(x86_memory_alu_codes)
    slli	a7, a7, 24
    ld	s5, %pcrel_lo(.Lpcrel_hi81)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s6, a1, a0
.LBB21_7:                               # %next.6.i.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s6
    mv	a1, s5
    call	asmx_streq
    bnez	a0, .LBB21_9
# %bb.8:                                # %next.13.i.i
                                        #   in Loop: Header=BB21_7 Depth=1
    lbu	a0, 17(s5)
    addi	s5, s5, 17
    bnez	a0, .LBB21_7
    j	.LBB21_15
.LBB21_9:                               # %asmx_x86_find.exit.i
    beqz	s5, .LBB21_15
# %bb.10:                               # %next.1706.i
    addi	s6, s3, -3
    addi	s7, s2, 8
    slli	a0, s6, 3
    add	a1, a0, s7
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB21_15
# %bb.11:                               # %next.1723.i
    add	a0, a0, s2
    lbu	a1, 21(a0)
    lbu	a2, 17(a0)
    lbu	a3, 16(a0)
    lbu	a4, 20(a0)
    lbu	a5, 22(a0)
    lbu	a6, 23(a0)
    lbu	a7, 18(a0)
    lbu	a0, 19(a0)
    slli	a2, a2, 8
    slli	a1, a1, 8
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    lbu	a4, 16(s5)
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    zext.b	s8, a4
    or	a0, a0, a1
    mv	a1, s8
    call	asmx_x86_register
    beqz	a0, .LBB21_15
# %bb.12:                               # %next.1735.i
    mv	s9, a0
    mv	a0, s4
    mv	a1, s7
    mv	a2, s6
    mv	a3, s1
    call	asmx_x86_address
    beqz	a0, .LBB21_15
# %bb.13:                               # %x86_memory_alu.exit
    addi	s5, s5, 8
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 4(s1)
    sb	a5, 5(s1)
    sb	a6, 6(s1)
    sb	a7, 7(s1)
    sb	s5, 0(s1)
    sb	a1, 1(s1)
    sb	a2, 2(s1)
    sb	a3, 3(s1)
    srli	a1, s9, 8
    srli	a2, s9, 16
    srli	a3, s9, 24
    srli	a4, s9, 32
    srli	a5, s9, 40
    srli	a6, s9, 48
    srli	a7, s9, 56
    sb	a4, 12(s1)
    sb	a5, 13(s1)
    sb	a6, 14(s1)
    sb	a7, 15(s1)
    li	a4, 56
    sb	s9, 8(s1)
    sb	a1, 9(s1)
    sb	a2, 10(s1)
    sb	a3, 11(s1)
    beq	s8, a4, .LBB21_20
# %bb.14:                               # %x86_memory_alu.exit
.Lpcrel_hi83:
    auipc	a1, %got_pcrel_hi(x86_memory_alu_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi83)(a1)
    j	.LBB21_21
.LBB21_15:                              # %next.1829
    mv	a0, s4
    mv	a1, s1
    mv	a2, s2
    mv	a3, s3
    call	x86_lea
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB21_3
# %bb.16:                               # %next.1840
    mv	a0, s4
    mv	a1, s1
    mv	a2, s2
    mv	a3, s3
    call	asmx_lower_x86
    beqz	a0, .LBB21_3
# %bb.17:                               # %next.1851
    lbu	a1, 1(s2)
    lbu	a2, 0(s2)
    lbu	a3, 5(s2)
    lbu	a4, 6(s2)
    lbu	a5, 7(s2)
    lbu	a6, 4(s2)
    lbu	a7, 2(s2)
    lbu	t0, 3(s2)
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
    lbu	a2, 0(a1)
    li	a3, 109
    bne	a2, a3, .LBB21_22
# %bb.18:                               # %next.1859
    lbu	a2, 1(a1)
    li	a3, 111
    bne	a2, a3, .LBB21_22
# %bb.19:                               # %next.1865
    lbu	a1, 2(a1)
    li	a2, 118
    bne	a1, a2, .LBB21_22
    j	.LBB21_3
.LBB21_20:
.Lpcrel_hi82:
    auipc	a1, %got_pcrel_hi(x86_memory_alu_wide)
    ld	a1, %pcrel_lo(.Lpcrel_hi82)(a1)
.LBB21_21:                              # %x86_memory_alu.exit
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a0, 1
.LBB21_22:                              # %bb.done.sink.split
    sb	zero, 0(s0)
    j	.LBB21_3
.Lfunc_end21:
    .size	asmx_lower_x86_full, .Lfunc_end21-asmx_lower_x86_full
    .cfi_endproc
                                        # -- End function
    .type	x86_compare_codes,@object       # @x86_compare_codes
    .section	.rodata,"a",@progbits
    .globl	x86_compare_codes
x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_compare_codes, 100

    .type	x86_branch_codes,@object        # @x86_branch_codes
    .globl	x86_branch_codes
x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_branch_codes, 480

    .type	x86_memory_codes,@object        # @x86_memory_codes
    .globl	x86_memory_codes
x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_memory_codes, 448

    .type	x86_compare_wide,@object        # @x86_compare_wide
    .globl	x86_compare_wide
x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"
    .size	x86_compare_wide, 48

    .type	x86_compare_word,@object        # @x86_compare_word
    .globl	x86_compare_word
x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"
    .size	x86_compare_word, 52

    .type	x86_test_wide,@object           # @x86_test_wide
    .globl	x86_test_wide
x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"
    .size	x86_test_wide, 51

    .type	x86_test_word,@object           # @x86_test_word
    .globl	x86_test_word
x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"
    .size	x86_test_word, 53

    .type	x86_condition,@object           # @x86_condition
    .globl	x86_condition
x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"
    .size	x86_condition, 44

    .type	x86_condition_sign,@object      # @x86_condition_sign
    .globl	x86_condition_sign
x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"
    .size	x86_condition_sign, 120

    .type	x86_branch,@object              # @x86_branch
    .globl	x86_branch
x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"
    .size	x86_branch, 31

    .type	x86_branch_jump,@object         # @x86_branch_jump
    .globl	x86_branch_jump
x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"
    .size	x86_branch_jump, 20

    .type	x86_jmp,@object                 # @x86_jmp
    .globl	x86_jmp
x86_jmp:
    .asciz	"jmp"
    .size	x86_jmp, 4

    .type	x86_jmpq,@object                # @x86_jmpq
    .globl	x86_jmpq
x86_jmpq:
    .asciz	"jmpq"
    .size	x86_jmpq, 5

    .type	x86_cmov,@object                # @x86_cmov
    .globl	x86_cmov
x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"
    .size	x86_cmov, 35

    .type	x86_set_value,@object           # @x86_set_value
    .globl	x86_set_value
x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"
    .size	x86_set_value, 24

    .type	x86_movzbl,@object              # @x86_movzbl
    .globl	x86_movzbl
x86_movzbl:
    .asciz	"movzbl"
    .size	x86_movzbl, 7

    .type	x86_movzbq,@object              # @x86_movzbq
    .globl	x86_movzbq
x86_movzbq:
    .asciz	"movzbq"
    .size	x86_movzbq, 7

    .type	x86_load,@object                # @x86_load
    .globl	x86_load
x86_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	x86_load, 19

    .type	x86_store,@object               # @x86_store
    .globl	x86_store
x86_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	x86_store, 19

    .type	x86_load_trunc,@object          # @x86_load_trunc
    .globl	x86_load_trunc
x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"
    .size	x86_load_trunc, 18

    .type	x86_zero_offset,@object         # @x86_zero_offset
    .globl	x86_zero_offset
x86_zero_offset:
    .asciz	"0"
    .size	x86_zero_offset, 2

    .type	x86_rip_name,@object            # @x86_rip_name
    .globl	x86_rip_name
x86_rip_name:
    .asciz	"%rip"
    .size	x86_rip_name, 5

    .type	x86_rip_slot,@object            # @x86_rip_slot
    .globl	x86_rip_slot
x86_rip_slot:
    .asciz	"__asmx_rip_address"
    .size	x86_rip_slot, 19

    .type	x86_index_slot,@object          # @x86_index_slot
    .globl	x86_index_slot
x86_index_slot:
    .asciz	"__asmx_x86_indexed"
    .size	x86_index_slot, 19

    .type	x86_index_address,@object       # @x86_index_address
    .globl	x86_index_address
x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"
    .size	x86_index_address, 87

    .type	x86_fs_name,@object             # @x86_fs_name
    .globl	x86_fs_name
x86_fs_name:
    .asciz	"%fs"
    .size	x86_fs_name, 4

    .type	x86_tls_slot,@object            # @x86_tls_slot
    .globl	x86_tls_slot
x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"
    .size	x86_tls_slot, 23

    .type	x86_tls_address,@object         # @x86_tls_address
    .globl	x86_tls_address
x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	x86_tls_address, 27

    .type	x86_tls_displaced,@object       # @x86_tls_displaced
    .globl	x86_tls_displaced
x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"
    .size	x86_tls_displaced, 32

    .type	x86_tls_kill_base,@object       # @x86_tls_kill_base
    .globl	x86_tls_kill_base
x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"
    .size	x86_tls_kill_base, 19

    .type	x86_initial_tls_slot,@object    # @x86_initial_tls_slot
    .globl	x86_initial_tls_slot
x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"
    .size	x86_initial_tls_slot, 23

    .type	x86_initial_relocation,@object  # @x86_initial_relocation
    .globl	x86_initial_relocation
x86_initial_relocation:
    .asciz	"@GOTTPOFF"
    .size	x86_initial_relocation, 10

    .type	x86_initial_relocation_lower,@object # @x86_initial_relocation_lower
    .globl	x86_initial_relocation_lower
x86_initial_relocation_lower:
    .asciz	"@gottpoff"
    .size	x86_initial_relocation_lower, 10

    .type	x86_add_q,@object               # @x86_add_q
    .globl	x86_add_q
x86_add_q:
    .asciz	"addq"
    .size	x86_add_q, 5

    .type	x86_rip_address,@object         # @x86_rip_address
    .globl	x86_rip_address
x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"
    .size	x86_rip_address, 33

    .type	x86_rip_displaced,@object       # @x86_rip_displaced
    .globl	x86_rip_displaced
x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"
    .size	x86_rip_displaced, 38

    .type	x86_lea_address,@object         # @x86_lea_address
    .globl	x86_lea_address
x86_lea_address:
    .asciz	"    add #b, #c, #d\n"
    .size	x86_lea_address, 20

    .type	x86_lea_q,@object               # @x86_lea_q
    .globl	x86_lea_q
x86_lea_q:
    .asciz	"leaq"
    .size	x86_lea_q, 5

    .type	x86_lea_l,@object               # @x86_lea_l
    .globl	x86_lea_l
x86_lea_l:
    .asciz	"leal"
    .size	x86_lea_l, 5

    .type	x86_move_q,@object              # @x86_move_q
    .globl	x86_move_q
x86_move_q:
    .asciz	"movq"
    .size	x86_move_q, 5

    .type	x86_got_suffix,@object          # @x86_got_suffix
    .globl	x86_got_suffix
x86_got_suffix:
    .asciz	"@GOTPCREL"
    .size	x86_got_suffix, 10

    .type	x86_got_suffix_lower,@object    # @x86_got_suffix_lower
    .globl	x86_got_suffix_lower
x86_got_suffix_lower:
    .asciz	"@gotpcrel"
    .size	x86_got_suffix_lower, 10

    .type	x86_got_address,@object         # @x86_got_address
    .globl	x86_got_address
x86_got_address:
    .asciz	"    addr #b, #s\n"
    .size	x86_got_address, 17

    .type	x86_memory_alu_codes,@object    # @x86_memory_alu_codes
    .globl	x86_memory_alu_codes
x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"
    .size	x86_memory_alu_codes, 205

    .type	x86_memory_alu_wide,@object     # @x86_memory_alu_wide
    .globl	x86_memory_alu_wide
x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"
    .size	x86_memory_alu_wide, 71

    .type	x86_memory_alu_word,@object     # @x86_memory_alu_word
    .globl	x86_memory_alu_word
x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"
    .size	x86_memory_alu_word, 71

    .section	".note.GNU-stack","",@progbits
