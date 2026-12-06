    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	integer_lookup                  # -- Begin function integer_lookup
    .p2align	1
    .type	integer_lookup,@function
integer_lookup:                         # @integer_lookup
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
    mv	s0, a0
    lbu	a0, 0(a0)
    beqz	a0, .LBB0_4
# %bb.1:                                # %next.5.preheader
    mv	s1, a1
.LBB0_2:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_5
# %bb.3:                                # %next.12
                                        #   in Loop: Header=BB0_2 Depth=1
    lbu	a0, 17(s0)
    addi	s0, s0, 17
    bnez	a0, .LBB0_2
.LBB0_4:
    li	s0, 0
.LBB0_5:                                # %common.ret
    mv	a0, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	integer_lookup, .Lfunc_end0-integer_lookup
    .cfi_endproc
                                        # -- End function
    .globl	integer_comma                   # -- Begin function integer_comma
    .p2align	1
    .type	integer_comma,@function
integer_comma:                          # @integer_comma
# %bb.0:                                # %entry
    add	a0, a0, a1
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
    lbu	a0, 0(a0)
    addi	a0, a0, -44
    seqz	a0, a0
    ret
.Lfunc_end1:
    .size	integer_comma, .Lfunc_end1-integer_comma
                                        # -- End function
    .globl	arm_integer                     # -- Begin function arm_integer
    .p2align	1
    .type	arm_integer,@function
arm_integer:                            # @arm_integer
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
    lbu	s5, 16(a4)
    addi	a5, s5, -5
    snez	a5, a5
    sltiu	a6, s5, 8
    and	s7, a5, a6
    bnez	s7, .LBB2_2
# %bb.1:                                # %entry
    li	a5, 8
    beq	a3, a5, .LBB2_3
    j	.LBB2_8
.LBB2_2:
    li	a5, 6
    bne	a3, a5, .LBB2_8
.LBB2_3:                                # %next.51
    lbu	a3, 17(a2)
    lbu	a5, 16(a2)
    lbu	a6, 21(a2)
    lbu	a7, 22(a2)
    lbu	t0, 23(a2)
    lbu	t1, 20(a2)
    lbu	t2, 18(a2)
    lbu	t3, 19(a2)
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
    lbu	a5, 0(a3)
    li	a3, 44
    bne	a5, a3, .LBB2_8
# %bb.4:                                # %next.57
    lbu	a5, 33(a2)
    lbu	a6, 32(a2)
    lbu	a7, 37(a2)
    lbu	t0, 38(a2)
    lbu	t1, 39(a2)
    lbu	t2, 36(a2)
    lbu	t3, 34(a2)
    lbu	t4, 35(a2)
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
    bne	a5, a3, .LBB2_8
# %bb.5:                                # %next.63
    lbu	a3, 9(a2)
    lbu	a5, 8(a2)
    lbu	a6, 13(a2)
    lbu	a7, 14(a2)
    lbu	t0, 15(a2)
    lbu	t1, 12(a2)
    lbu	t2, 10(a2)
    lbu	t3, 11(a2)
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
    lbu	s0, 0(a3)
    addi	a5, s0, -121
    zext.b	a5, a5
    li	a6, 254
    bltu	a5, a6, .LBB2_8
# %bb.6:                                # %next.76
    addi	a5, s5, -3
    snez	a5, a5
    sltiu	a6, s5, 6
    and	a5, a6, a5
    bnez	a5, .LBB2_10
# %bb.7:                                # %next.76
    li	a5, 119
    bne	s0, a5, .LBB2_10
.LBB2_8:
    li	a0, 0
.LBB2_9:                                # %common.ret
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
.LBB2_10:                               # %next.88
    .cfi_restore_state
    mv	s9, a2
    mv	s8, a4
    mv	s6, a0
    mv	a0, a3
    mv	a2, a1
    mv	a1, s0
    mv	s1, a2
    call	asmx_arm_register
    beqz	a0, .LBB2_9
# %bb.11:                               # %next.97
    lbu	a2, 0(a0)
    li	a3, 48
    bne	a2, a3, .LBB2_14
# %bb.12:                               # %bb.ignore
    sb	zero, 0(s6)
.LBB2_13:                               # %common.ret
    li	a0, 1
    j	.LBB2_9
.LBB2_14:                               # %next.103
    mv	a1, s9
    mv	s2, a0
    li	a0, 5
    mv	s3, s0
    bgeu	a0, s5, .LBB2_16
# %bb.15:                               # %next.103
    li	s3, 119
.LBB2_16:                               # %next.103
    lbu	a0, 25(a1)
    lbu	a2, 24(a1)
    lbu	a3, 29(a1)
    lbu	a4, 30(a1)
    lbu	a5, 31(a1)
    lbu	a6, 28(a1)
    lbu	a7, 26(a1)
    lbu	a1, 27(a1)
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
    mv	a1, s3
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB2_9
# %bb.17:                               # %next.117
    mv	s4, a0
    lbu	a1, 41(s9)
    lbu	a2, 40(s9)
    lbu	a3, 45(s9)
    lbu	a4, 46(s9)
    lbu	a5, 47(s9)
    lbu	a6, 44(s9)
    lbu	a7, 42(s9)
    lbu	a0, 43(s9)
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
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB2_9
# %bb.18:                               # %next.128
    beqz	s7, .LBB2_20
# %bb.19:
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(risc_integer_zero)
    ld	s3, %pcrel_lo(.Lpcrel_hi0)(a1)
    j	.LBB2_22
.LBB2_20:                               # %next.131
    lbu	a1, 49(s9)
    lbu	a2, 48(s9)
    lbu	a3, 53(s9)
    lbu	a4, 54(s9)
    lbu	a5, 55(s9)
    lbu	a6, 52(s9)
    lbu	a7, 50(s9)
    lbu	t0, 51(s9)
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
    bne	a1, a2, .LBB2_8
# %bb.21:                               # %next.137
    lbu	a1, 57(s9)
    lbu	a2, 56(s9)
    lbu	a3, 61(s9)
    lbu	a4, 62(s9)
    lbu	a5, 63(s9)
    lbu	a6, 60(s9)
    lbu	a7, 58(s9)
    lbu	t0, 59(s9)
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
    mv	s7, a0
    mv	a0, a1
    mv	a1, s0
    mv	a2, s1
    call	asmx_arm_register
    mv	s3, a0
    mv	a0, s7
    beqz	s3, .LBB2_8
.LBB2_22:                               # %bb.operands
    addi	s8, s8, 8
    srli	a1, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
    srli	t0, s4, 56
    sb	a5, 12(s1)
    sb	a6, 13(s1)
    sb	a7, 14(s1)
    sb	t0, 15(s1)
    sb	s4, 8(s1)
    sb	a1, 9(s1)
    sb	a3, 10(s1)
    sb	a4, 11(s1)
    srli	a1, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 20(s1)
    sb	a6, 21(s1)
    sb	a7, 22(s1)
    sb	t0, 23(s1)
    li	a5, 5
    sb	a0, 16(s1)
    sb	a1, 17(s1)
    sb	a3, 18(s1)
    sb	a4, 19(s1)
    bltu	a5, s5, .LBB2_25
# %bb.23:                               # %bb.operands
    li	a0, 119
    beq	s0, a0, .LBB2_25
# %bb.24:
    mv	a2, s1
    mv	a0, s6
    j	.LBB2_31
.LBB2_25:                               # %next.171
    addi	a0, s5, -2
    li	a3, 6
    seqz	a1, a0
    mv	a2, s5
    mv	a0, s6
    bltu	a3, s5, .LBB2_27
# %bb.26:                               # %next.171
    li	a2, 6
.LBB2_27:                               # %next.171
    or	a1, a1, a2
    andi	a1, a1, 1
    beqz	a1, .LBB2_29
# %bb.28:                               # %next.171
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(risc_integer_signed_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    j	.LBB2_30
.LBB2_29:
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(risc_integer_low_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
.LBB2_30:                               # %next.171
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    mv	a2, s1
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(risc_integer_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
.Lpcrel_hi4:
    auipc	a3, %got_pcrel_hi(risc_integer_right)
    ld	a3, %pcrel_lo(.Lpcrel_hi4)(a3)
    srli	a4, a1, 8
    srli	a5, a1, 16
    srli	a6, a1, 24
    srli	a7, a1, 32
    srli	t0, a1, 40
    srli	t1, a1, 48
    srli	t2, a1, 56
    sb	a7, 12(s1)
    sb	t0, 13(s1)
    sb	t1, 14(s1)
    sb	t2, 15(s1)
    sb	a1, 8(s1)
    sb	a4, 9(s1)
    sb	a5, 10(s1)
    sb	a6, 11(s1)
    srli	a1, a3, 8
    srli	a4, a3, 16
    srli	a5, a3, 24
    srli	a6, a3, 32
    srli	a7, a3, 40
    srli	t0, a3, 48
    srli	t1, a3, 56
    sb	a6, 20(s1)
    sb	a7, 21(s1)
    sb	t0, 22(s1)
    sb	t1, 23(s1)
    sb	a3, 16(s1)
    sb	a1, 17(s1)
    sb	a4, 18(s1)
    sb	a5, 19(s1)
.LBB2_31:                               # %bb.arithmetic
    srli	a3, s8, 8
    srli	a4, s8, 16
    srli	a5, s8, 24
    srli	a1, s8, 32
    srli	a6, s8, 40
    srli	a7, s8, 48
    srli	t0, s8, 56
    sb	a1, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    li	a1, 3
    sb	s8, 0(a2)
    sb	a3, 1(a2)
    sb	a4, 2(a2)
    sb	a5, 3(a2)
    bgeu	a1, s5, .LBB2_33
# %bb.32:                               # %bb.multiply
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(risc_integer_product)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    mv	s4, a2
    li	a3, 0
    call	asmx_render
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    sb	a4, 12(s4)
    sb	a5, 13(s4)
    sb	a6, 14(s4)
    sb	a7, 15(s4)
    sb	s3, 8(s4)
    sb	a1, 9(s4)
    sb	a2, 10(s4)
    sb	a3, 11(s4)
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(risc_integer_post_product)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    mv	a2, s4
    j	.LBB2_36
.LBB2_33:                               # %next.200
    bne	s5, a1, .LBB2_35
# %bb.34:                               # %bb.high
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(risc_integer_alu)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    j	.LBB2_38
.LBB2_35:                               # %next.202
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(risc_integer_divisor)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    mv	a2, s1
    li	a3, 0
    call	asmx_render
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(risc_integer_alu)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    mv	a2, s1
    mv	a3, s2
    call	asmx_render
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(risc_integer_arm_div)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    mv	a2, s1
.LBB2_36:                               # %bb.narrow
    mv	a3, s2
    call	asmx_render
    mv	a2, a0
    li	a1, 119
    li	a0, 1
    bne	s0, a1, .LBB2_9
# %bb.37:                               # %next.265
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(risc_integer_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    mv	a0, a2
.LBB2_38:                               # %common.ret
    mv	a2, s1
    mv	a3, s2
    call	asmx_render
    j	.LBB2_13
.Lfunc_end2:
    .size	arm_integer, .Lfunc_end2-arm_integer
    .cfi_endproc
                                        # -- End function
    .globl	rv_integer                      # -- Begin function rv_integer
    .p2align	1
    .type	rv_integer,@function
rv_integer:                             # @rv_integer
    .cfi_startproc
# %bb.0:                                # %entry
    li	a6, 6
    bne	a3, a6, .LBB3_7
# %bb.1:                                # %next.290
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
    bne	a6, a3, .LBB3_11
# %bb.2:                                # %next.296
    lbu	a6, 33(a2)
    lbu	a7, 32(a2)
    lbu	t0, 37(a2)
    lbu	t1, 38(a2)
    lbu	t2, 39(a2)
    lbu	t3, 36(a2)
    lbu	t4, 34(a2)
    lbu	t5, 35(a2)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    lbu	a6, 0(a6)
    bne	a6, a3, .LBB3_11
# %bb.3:                                # %next.302
    mv	s4, a4
    mv	s6, a0
    mv	s3, a5
    mv	s0, a1
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a3, 13(a2)
    lbu	a4, 14(a2)
    lbu	a5, 15(a2)
    lbu	a6, 12(a2)
    lbu	a7, 10(a2)
    mv	s5, a2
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
    or	a0, a0, a1
    call	asmx_rv_register
    beqz	a0, .LBB3_12
# %bb.4:                                # %next.309
    lbu	a1, 0(a0)
    li	a2, 48
    bne	a1, a2, .LBB3_8
# %bb.5:                                # %bb.ignore
    sb	zero, 0(s6)
.LBB3_6:
    li	a0, 1
    j	.LBB3_12
.LBB3_7:
    li	a0, 0
    ret
.LBB3_8:                                # %next.315
    .cfi_restore_state
    .cfi_remember_state
    mv	s1, a0
    lbu	a1, 25(s5)
    lbu	a2, 24(s5)
    lbu	a3, 29(s5)
    lbu	a4, 30(s5)
    lbu	a5, 31(s5)
    lbu	a6, 28(s5)
    lbu	a7, 26(s5)
    lbu	a0, 27(s5)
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
    call	asmx_rv_register
    beqz	a0, .LBB3_12
# %bb.9:                                # %next.322
    mv	s2, a0
    lbu	a0, 41(s5)
    lbu	a1, 40(s5)
    lbu	a2, 45(s5)
    lbu	a3, 46(s5)
    lbu	a4, 47(s5)
    lbu	a5, 44(s5)
    lbu	a6, 42(s5)
    lbu	a7, 43(s5)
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
    call	asmx_rv_register
    beqz	a0, .LBB3_12
# %bb.10:                               # %next.329
    lbu	a1, 16(s4)
    addi	a2, a1, -3
    zext.b	a2, a2
    sltiu	a2, a2, 2
    and	a4, s3, a2
    beqz	a4, .LBB3_13
.LBB3_11:
    li	a0, 0
.LBB3_12:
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
.LBB3_13:                               # %next.340
    .cfi_restore_state
    mv	s7, s4
    mv	a3, s3
    or	s4, s3, a2
    addi	s7, s7, 8
    zext.b	s5, a1
    beqz	s4, .LBB3_16
# %bb.14:                               # %next.347
    andi	a1, a1, 1
    mv	a3, s0
    mv	a2, s6
    beqz	a1, .LBB3_17
# %bb.15:                               # %next.347
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(risc_integer_low_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    j	.LBB3_18
.LBB3_16:
    mv	a1, s0
    mv	a2, s6
    j	.LBB3_21
.LBB3_17:
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(risc_integer_signed_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
.LBB3_18:                               # %next.347
    li	a4, 7
    bne	s5, a4, .LBB3_20
# %bb.19:
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(risc_integer_mixed_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
.LBB3_20:                               # %next.347
    srli	a4, s2, 8
    srli	a5, s2, 16
    srli	a6, s2, 24
    srli	a7, s2, 32
    srli	t0, s2, 40
    srli	t1, s2, 48
    srli	t2, s2, 56
    sb	a7, 12(a3)
    sb	t0, 13(a3)
    sb	t1, 14(a3)
    sb	t2, 15(a3)
    sb	s2, 8(a3)
    sb	a4, 9(a3)
    sb	a5, 10(a3)
    sb	a6, 11(a3)
    srli	a4, a0, 8
    srli	a5, a0, 16
    srli	a6, a0, 24
    srli	a7, a0, 32
    srli	t0, a0, 40
    srli	t1, a0, 48
    srli	t2, a0, 56
    sb	a7, 20(a3)
    sb	t0, 21(a3)
    sb	t1, 22(a3)
    sb	t2, 23(a3)
    sb	a0, 16(a3)
    sb	a4, 17(a3)
    sb	a5, 18(a3)
    sb	a6, 19(a3)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a1, s0
.Lpcrel_hi15:
    auipc	a2, %got_pcrel_hi(risc_integer_left)
.Lpcrel_hi16:
    auipc	a3, %got_pcrel_hi(risc_integer_right)
    ld	s2, %pcrel_lo(.Lpcrel_hi15)(a2)
    ld	a3, %pcrel_lo(.Lpcrel_hi16)(a3)
    mv	a2, a0
    mv	a0, a3
    mv	a3, s3
.LBB3_21:                               # %bb.arithmetic
    srli	a4, s7, 8
    srli	a5, s7, 16
    srli	a6, s7, 24
    srli	a7, s7, 32
    srli	t0, s7, 40
    srli	t1, s7, 48
    srli	t2, s7, 56
    sb	a7, 4(a1)
    sb	t0, 5(a1)
    sb	t1, 6(a1)
    sb	t2, 7(a1)
    sb	s7, 0(a1)
    sb	a4, 1(a1)
    sb	a5, 2(a1)
    sb	a6, 3(a1)
    srli	a4, s2, 8
    srli	a5, s2, 16
    srli	a6, s2, 24
    srli	a7, s2, 32
    srli	t0, s2, 40
    srli	t1, s2, 48
    srli	t2, s2, 56
    sb	a7, 12(a1)
    sb	t0, 13(a1)
    sb	t1, 14(a1)
    sb	t2, 15(a1)
    sb	s2, 8(a1)
    sb	a4, 9(a1)
    sb	a5, 10(a1)
    sb	a6, 11(a1)
    srli	a4, a0, 8
    srli	a5, a0, 16
    srli	a6, a0, 24
    srli	a7, a0, 32
    srli	t0, a0, 40
    srli	t1, a0, 48
    srli	t2, a0, 56
    sltiu	t3, s5, 5
    andi	a3, a3, 1
    seqz	a3, a3
    sb	a7, 20(a1)
    sb	t0, 21(a1)
    sb	t1, 22(a1)
    sb	t2, 23(a1)
    or	a3, t3, a3
    sb	a0, 16(a1)
    sb	a4, 17(a1)
    sb	a5, 18(a1)
    sb	a6, 19(a1)
    beqz	a3, .LBB3_25
# %bb.22:                               # %next.394
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(risc_integer_alu)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    beqz	s4, .LBB3_12
# %bb.23:                               # %next.406
    beqz	s3, .LBB3_26
# %bb.24:                               # %next.406
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(risc_integer_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    j	.LBB3_27
.LBB3_25:                               # %bb.product32
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(risc_integer_product)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, a2
    mv	a2, s0
    call	asmx_render
.Lpcrel_hi21:
    auipc	a1, %got_pcrel_hi(risc_integer_rv_high32)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a1)
    j	.LBB3_28
.LBB3_26:
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(risc_integer_sign_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
.LBB3_27:                               # %next.406
    mv	a0, a2
.LBB3_28:
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    j	.LBB3_6
.Lfunc_end3:
    .size	rv_integer, .Lfunc_end3-rv_integer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc_integer         # -- Begin function asmx_lower_risc_integer
    .p2align	1
    .type	asmx_lower_risc_integer,@function
asmx_lower_risc_integer:                # @asmx_lower_risc_integer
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
    mv	s4, a4
    mv	s0, a3
    mv	s1, a2
    mv	s2, a1
    mv	s3, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a3, 3(s1)
    slli	a0, a0, 8
    lbu	a4, 5(s1)
    lbu	a5, 6(s1)
    lbu	a6, 7(s1)
    lbu	a7, 4(s1)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a1, a1, a3
    li	a3, 2
    or	a0, a0, a2
    slli	a1, a1, 32
    beq	s4, a3, .LBB4_2
# %bb.1:                                # %entry
.Lpcrel_hi23:
    auipc	a2, %got_pcrel_hi(risc_integer_rv)
    ld	s5, %pcrel_lo(.Lpcrel_hi23)(a2)
    j	.LBB4_3
.LBB4_2:
.Lpcrel_hi22:
    auipc	a2, %got_pcrel_hi(risc_integer_arm)
    ld	s5, %pcrel_lo(.Lpcrel_hi22)(a2)
.LBB4_3:                                # %entry
    lbu	a2, 0(s5)
    or	s6, a1, a0
    beqz	a2, .LBB4_9
.LBB4_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s5
    mv	a1, s6
    call	asmx_streq
    bnez	a0, .LBB4_6
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB4_4 Depth=1
    lbu	a0, 17(s5)
    addi	s5, s5, 17
    bnez	a0, .LBB4_4
    j	.LBB4_9
.LBB4_6:                                # %integer_lookup.exit
    beqz	s5, .LBB4_9
# %bb.7:                                # %next.467
    li	a0, 2
    bne	s4, a0, .LBB4_12
# %bb.8:                                # %bb.lower_arm
    mv	a0, s3
    mv	a1, s2
    mv	a2, s1
    mv	a3, s0
    mv	a4, s5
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
    tail	arm_integer
.LBB4_9:                                # %bb.extra
    .cfi_restore_state
    .cfi_remember_state
    li	a0, 2
    bne	s4, a0, .LBB4_11
# %bb.10:                               # %common.ret
    li	a0, 0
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
.LBB4_11:                               # %next.501
    .cfi_restore_state
    .cfi_remember_state
    addi	s4, s4, -11
    seqz	a5, s4
    mv	a0, s3
    mv	a1, s2
    mv	a2, s1
    mv	a3, s0
    mv	a4, s6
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
    tail	risc_rv_extra
.LBB4_12:                               # %next.469
    .cfi_restore_state
    addi	s4, s4, -11
    seqz	a5, s4
    mv	a0, s3
    mv	a1, s2
    mv	a2, s1
    mv	a3, s0
    mv	a4, s5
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
    tail	rv_integer
.Lfunc_end4:
    .size	asmx_lower_risc_integer, .Lfunc_end4-asmx_lower_risc_integer
    .cfi_endproc
                                        # -- End function
    .globl	risc_rv_extra                   # -- Begin function risc_rv_extra
    .p2align	1
    .type	risc_rv_extra,@function
risc_rv_extra:                          # @risc_rv_extra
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
    sd	s10, 0(sp)                      # 8-byte Folded Spill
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
    .cfi_remember_state
    mv	s2, a4
    mv	s4, a3
    ori	a3, a3, 2
    li	a4, 6
    bne	a3, a4, .LBB5_19
# %bb.1:                                # %next.534
    lbu	a3, 17(a2)
    lbu	a4, 16(a2)
    lbu	a6, 21(a2)
    lbu	a7, 22(a2)
    lbu	t0, 23(a2)
    lbu	t1, 20(a2)
    lbu	t2, 18(a2)
    lbu	t3, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a4, a6, a4
    or	a3, a7, a3
    slli	a4, a4, 32
    or	a3, a3, a4
    lbu	a3, 0(a3)
    li	a4, 44
    bne	a3, a4, .LBB5_19
# %bb.2:                                # %next.540
    mv	s5, a5
    mv	s6, a0
    mv	s1, a1
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a3, 13(a2)
    lbu	a4, 14(a2)
    lbu	a5, 15(a2)
    lbu	a6, 12(a2)
    lbu	a7, 10(a2)
    mv	s9, a2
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
    or	a0, a0, a1
    call	asmx_rv_register
    beqz	a0, .LBB5_20
# %bb.3:                                # %next.547
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(risc_rv_comparisons)
    mv	s0, a0
    lbu	s7, 0(a0)
    ld	s3, %pcrel_lo(.Lpcrel_hi24)(a1)
    addi	a0, s4, -4
    seqz	s10, a0
.LBB5_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB5_6
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB5_4 Depth=1
    lbu	a0, 17(s3)
    addi	s3, s3, 17
    bnez	a0, .LBB5_4
    j	.LBB5_13
.LBB5_6:                                # %integer_lookup.exit
    beqz	s3, .LBB5_13
# %bb.7:                                # %next.559
    lbu	s8, 16(s3)
    andi	s4, s8, 4
    srli	a0, s4, 2
    bne	a0, s10, .LBB5_19
# %bb.8:                                # %next.576
    lbu	a1, 25(s9)
    lbu	a2, 24(s9)
    lbu	a3, 29(s9)
    lbu	a4, 30(s9)
    lbu	a5, 31(s9)
    lbu	a6, 28(s9)
    lbu	a7, 26(s9)
    lbu	a0, 27(s9)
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
    call	asmx_rv_register
    beqz	a0, .LBB5_20
# %bb.9:                                # %next.583
    mv	s2, a0
    bnez	s4, .LBB5_21
# %bb.10:                               # %next.586
    lbu	a0, 33(s9)
    lbu	a1, 32(s9)
    lbu	a2, 37(s9)
    lbu	a3, 38(s9)
    lbu	a4, 39(s9)
    lbu	a5, 36(s9)
    lbu	a6, 34(s9)
    lbu	a7, 35(s9)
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
    li	a2, 44
    bne	a0, a2, .LBB5_19
# %bb.11:                               # %next.592
    lbu	a0, 41(s9)
    lbu	a2, 40(s9)
    lbu	a3, 42(s9)
    lbu	a4, 43(s9)
    slli	a0, a0, 8
    lbu	a5, 45(s9)
    lbu	a6, 46(s9)
    lbu	a7, 47(s9)
    lbu	t0, 44(s9)
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a5, t0
    or	a4, a7, a6
    andi	a5, s8, 2
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    bnez	a5, .LBB5_30
# %bb.12:                               # %next.596
    call	asmx_rv_register
    mv	s4, a0
    mv	a0, s6
    bnez	s4, .LBB5_23
    j	.LBB5_19
.LBB5_13:                               # %bb.upper_immediate
    li	a0, 4
    bne	s4, a0, .LBB5_19
# %bb.14:                               # %next.676
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(risc_rv_lui_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB5_20
# %bb.15:                               # %next.684
    lbu	a0, 25(s9)
    lbu	a1, 24(s9)
    lbu	a2, 29(s9)
    lbu	a3, 30(s9)
    lbu	a4, 31(s9)
    lbu	a5, 28(s9)
    lbu	a6, 26(s9)
    lbu	a7, 27(s9)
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
    call	asmx_literal
    beqz	a0, .LBB5_20
# %bb.16:                               # %next.693
    zext.b	a1, s7
    li	a2, 48
    mv	a0, s6
    beq	a1, a2, .LBB5_24
# %bb.17:                               # %next.695
    lbu	a2, 5(s1)
    lbu	a3, 6(s1)
    lbu	a4, 7(s1)
    lbu	a5, 4(s1)
    lbu	a6, 1(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
    lbu	t1, 0(s1)
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    or	a2, a2, a5
    slli	t0, t0, 24
    slli	a5, a5, 32
    or	a3, a3, a2
    or	a4, a5, t0
    slli	a7, a7, 16
    slli	a6, a6, 8
    or	a5, t0, a7
    or	a7, a7, a6
    or	a6, a6, t1
    slli	t1, t1, 4
    srli	a6, a6, 4
    srli	a7, a7, 12
    srli	a5, a5, 20
    srli	a4, a4, 28
    srli	a2, a2, 4
    srli	a3, a3, 12
    sb	zero, 0(s1)
    sb	t1, 1(s1)
    sb	a6, 2(s1)
    sb	a7, 3(s1)
    sb	a5, 4(s1)
    sb	a4, 5(s1)
    sb	a2, 6(s1)
    sb	a3, 7(s1)
    beqz	s5, .LBB5_25
# %bb.18:                               # %next.695
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(risc_rv_lui_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a1)
    j	.LBB5_26
.LBB5_19:
    li	a0, 0
.LBB5_20:                               # %common.ret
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
    ld	s10, 0(sp)                      # 8-byte Folded Reload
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB5_21:
    .cfi_restore_state
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(risc_rv_zero)
    ld	s4, %pcrel_lo(.Lpcrel_hi25)(a0)
.LBB5_22:                               # %bb.compare
    mv	a0, s6
.LBB5_23:                               # %bb.compare
    zext.b	a1, s7
    li	a2, 48
    bne	a1, a2, .LBB5_27
.LBB5_24:                               # %bb.noop
    sb	zero, 0(a0)
    j	.LBB5_37
.LBB5_25:
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(risc_rv_lui_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
.LBB5_26:                               # %next.695
    mv	a2, s1
    j	.LBB5_36
.LBB5_27:                               # %next.630
    addi	s3, s3, 8
    beqz	s5, .LBB5_32
# %bb.28:                               # %next.632
    andi	a1, s8, 1
    srli	a2, s2, 8
    srli	a3, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 12(s1)
    sb	a6, 13(s1)
    sb	a7, 14(s1)
    sb	t0, 15(s1)
    sb	s2, 8(s1)
    sb	a2, 9(s1)
    sb	a3, 10(s1)
    sb	a4, 11(s1)
    srli	a2, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
    srli	t0, s4, 56
    sb	a5, 20(s1)
    sb	a6, 21(s1)
    sb	a7, 22(s1)
    sb	t0, 23(s1)
    sb	s4, 16(s1)
    sb	a2, 17(s1)
    sb	a3, 18(s1)
    sb	a4, 19(s1)
    beqz	a1, .LBB5_33
# %bb.29:                               # %next.632
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(risc_integer_signed_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    j	.LBB5_34
.LBB5_30:                               # %bb.constant
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB5_20
# %bb.31:                               # %next.608
    mv	a2, s1
    lbu	a0, 0(s1)
    lbu	a1, 1(s1)
    slli	a0, a0, 52
    slli	a1, a1, 60
    or	a0, a0, a1
    srai	a0, a0, 52
    srli	a1, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	a0, a0, 56
    sb	a1, 1(s1)
    sb	a3, 2(s1)
    sb	a4, 3(s1)
    sb	a5, 4(s1)
    sb	a6, 5(s1)
    sb	a7, 6(s1)
    sb	a0, 7(s1)
    addi	s4, s1, 128
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(risc_rv_immediate)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s4
    li	a3, 0
    call	asmx_render
    j	.LBB5_22
.LBB5_32:
    mv	a2, s1
    j	.LBB5_35
.LBB5_33:
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(risc_integer_low_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
.LBB5_34:                               # %next.632
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    mv	a2, s1
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(risc_integer_right)
.Lpcrel_hi30:
    auipc	a3, %got_pcrel_hi(risc_integer_left)
    ld	s4, %pcrel_lo(.Lpcrel_hi29)(a1)
    ld	s2, %pcrel_lo(.Lpcrel_hi30)(a3)
.LBB5_35:                               # %bb.emit
    srli	a1, s3, 8
    srli	a3, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    sb	a5, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    sb	s3, 0(a2)
    sb	a1, 1(a2)
    sb	a3, 2(a2)
    sb	a4, 3(a2)
    srli	a1, s2, 8
    srli	a3, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 12(a2)
    sb	a6, 13(a2)
    sb	a7, 14(a2)
    sb	t0, 15(a2)
    sb	s2, 8(a2)
    sb	a1, 9(a2)
    sb	a3, 10(a2)
    sb	a4, 11(a2)
    srli	a1, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
    srli	t0, s4, 56
    sb	a5, 20(a2)
    sb	a6, 21(a2)
    sb	a7, 22(a2)
    sb	t0, 23(a2)
    sb	s4, 16(a2)
    sb	a1, 17(a2)
    sb	a3, 18(a2)
    sb	a4, 19(a2)
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(risc_rv_comparison)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
.LBB5_36:                               # %common.ret
    mv	a3, s0
    call	asmx_render
.LBB5_37:                               # %common.ret
    li	a0, 1
    j	.LBB5_20
.Lfunc_end5:
    .size	risc_rv_extra, .Lfunc_end5-risc_rv_extra
    .cfi_endproc
                                        # -- End function
    .type	risc_integer_arm,@object        # @risc_integer_arm
    .section	.rodata,"a",@progbits
    .globl	risc_integer_arm
risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"
    .size	risc_integer_arm, 222

    .type	risc_integer_rv,@object         # @risc_integer_rv
    .globl	risc_integer_rv
risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"
    .size	risc_integer_rv, 188

    .type	risc_integer_zero,@object       # @risc_integer_zero
    .globl	risc_integer_zero
risc_integer_zero:
    .asciz	"0"
    .size	risc_integer_zero, 2

    .type	risc_integer_left,@object       # @risc_integer_left
    .globl	risc_integer_left
risc_integer_left:
    .asciz	"__asmx_int_left"
    .size	risc_integer_left, 16

    .type	risc_integer_right,@object      # @risc_integer_right
    .globl	risc_integer_right
risc_integer_right:
    .asciz	"__asmx_int_right"
    .size	risc_integer_right, 17

    .type	risc_integer_low_words,@object  # @risc_integer_low_words
    .globl	risc_integer_low_words
risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_low_words, 62

    .type	risc_integer_signed_words,@object # @risc_integer_signed_words
    .globl	risc_integer_signed_words
risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"
    .size	risc_integer_signed_words, 64

    .type	risc_integer_mixed_words,@object # @risc_integer_mixed_words
    .globl	risc_integer_mixed_words
risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_mixed_words, 63

    .type	risc_integer_alu,@object        # @risc_integer_alu
    .globl	risc_integer_alu
risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_integer_alu, 19

    .type	risc_integer_word,@object       # @risc_integer_word
    .globl	risc_integer_word
risc_integer_word:
    .asciz	"    mov32 #s, #s\n"
    .size	risc_integer_word, 18

    .type	risc_integer_sign_word,@object  # @risc_integer_sign_word
    .globl	risc_integer_sign_word
risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"
    .size	risc_integer_sign_word, 19

    .type	risc_integer_divisor,@object    # @risc_integer_divisor
    .globl	risc_integer_divisor
risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"
    .size	risc_integer_divisor, 31

    .type	risc_integer_arm_div,@object    # @risc_integer_arm_div
    .globl	risc_integer_arm_div
risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"
    .size	risc_integer_arm_div, 39

    .type	risc_integer_product,@object    # @risc_integer_product
    .globl	risc_integer_product
risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"
    .size	risc_integer_product, 36

    .type	risc_integer_post_product,@object # @risc_integer_post_product
    .globl	risc_integer_post_product
risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"
    .size	risc_integer_post_product, 35

    .type	risc_integer_rv_high32,@object  # @risc_integer_rv_high32
    .globl	risc_integer_rv_high32
risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"
    .size	risc_integer_rv_high32, 37

    .type	risc_rv_comparisons,@object     # @risc_rv_comparisons
    .globl	risc_rv_comparisons
risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"
    .size	risc_rv_comparisons, 137

    .type	risc_rv_zero,@object            # @risc_rv_zero
    .globl	risc_rv_zero
risc_rv_zero:
    .asciz	"0"
    .size	risc_rv_zero, 2

    .type	risc_rv_immediate,@object       # @risc_rv_immediate
    .globl	risc_rv_immediate
risc_rv_immediate:
    .asciz	"#0"
    .size	risc_rv_immediate, 3

    .type	risc_rv_comparison,@object      # @risc_rv_comparison
    .globl	risc_rv_comparison
risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_rv_comparison, 19

    .type	risc_rv_lui_name,@object        # @risc_rv_lui_name
    .globl	risc_rv_lui_name
risc_rv_lui_name:
    .asciz	"lui"
    .size	risc_rv_lui_name, 4

    .type	risc_rv_lui_word,@object        # @risc_rv_lui_word
    .globl	risc_rv_lui_word
risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"
    .size	risc_rv_lui_word, 18

    .type	risc_rv_lui_sign,@object        # @risc_rv_lui_sign
    .globl	risc_rv_lui_sign
risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"
    .size	risc_rv_lui_sign, 19

    .section	".note.GNU-stack","",@progbits
