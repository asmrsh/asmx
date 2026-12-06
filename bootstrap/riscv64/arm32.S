    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_arm32_register             # -- Begin function asmx_arm32_register
    .p2align	1
    .type	asmx_arm32_register,@function
asmx_arm32_register:                    # @asmx_arm32_register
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
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(arm32_names)
    ld	s0, %pcrel_lo(.Lpcrel_hi0)(a1)
    mv	s1, a0
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_4
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 4(s0)
    addi	s0, s0, 4
    bnez	a0, .LBB0_1
# %bb.3:                                # %bb.alias
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(arm32_ip)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a1, s1
    call	asmx_streq
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(arm32_r12)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    seqz	a0, a0
    addi	a0, a0, -1
    and	s0, a0, a1
.LBB0_4:                                # %common.ret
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
    .size	asmx_arm32_register, .Lfunc_end0-asmx_arm32_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm32_operand              # -- Begin function asmx_arm32_operand
    .p2align	1
    .type	asmx_arm32_operand,@function
asmx_arm32_operand:                     # @asmx_arm32_operand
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
    li	a2, 35
    bne	a0, a2, .LBB1_2
# %bb.1:                                # %bb.number
    addi	s0, s0, 1
    mv	a0, s0
    call	asmx_literal
    seqz	a0, a0
    addi	a0, a0, -1
    and	s1, a0, s0
    j	.LBB1_6
.LBB1_2:                                # %next.5.i.preheader
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(arm32_names)
    ld	s1, %pcrel_lo(.Lpcrel_hi3)(a0)
.LBB1_3:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB1_6
# %bb.4:                                # %next.12.i
                                        #   in Loop: Header=BB1_3 Depth=1
    lbu	a0, 4(s1)
    addi	s1, s1, 4
    bnez	a0, .LBB1_3
# %bb.5:                                # %bb.alias.i
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(arm32_ip)
    ld	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a1, s0
    call	asmx_streq
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(arm32_r12)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    seqz	a0, a0
    addi	a0, a0, -1
    and	s1, a0, a1
.LBB1_6:                                # %common.ret
    mv	a0, s1
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	asmx_arm32_operand, .Lfunc_end1-asmx_arm32_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm32                # -- Begin function asmx_lower_arm32
    .p2align	1
    .type	asmx_lower_arm32,@function
asmx_lower_arm32:                       # @asmx_lower_arm32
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
    mv	s2, a2
    mv	s0, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a4, 3(s2)
    slli	a0, a0, 8
    lbu	a5, 5(s2)
    lbu	a6, 6(s2)
    lbu	a7, 7(s2)
    lbu	t0, 4(s2)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a4, a4, 24
    or	a2, a2, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a5, t0
    or	a4, a7, a6
    or	a0, a0, a2
    or	a1, a1, a4
    slli	a1, a1, 32
    li	a2, 2
    or	a1, a1, a0
    bne	a3, a2, .LBB2_4
# %bb.1:                                # %bb.return_instruction
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(arm32_bx)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    call	asmx_streq
    beqz	a0, .LBB2_32
# %bb.2:                                # %next.168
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
    or	s3, a2, a0
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(arm32_lr)
    ld	a0, %pcrel_lo(.Lpcrel_hi16)(a0)
    mv	a1, s3
    call	asmx_streq
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(arm32_return)
    ld	s2, %pcrel_lo(.Lpcrel_hi17)(a1)
    li	s4, 2
    bnez	a0, .LBB2_30
# %bb.3:                                # %next.178
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(arm32_r14)
    ld	a0, %pcrel_lo(.Lpcrel_hi18)(a0)
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB2_30
    j	.LBB2_32
.LBB2_4:                                # %next.61
    ori	a0, a3, 2
    li	a2, 6
    bne	a0, a2, .LBB2_31
# %bb.5:                                # %next.70
    mv	s7, a3
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(arm32_codes)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
    call	asmx_risc_table
    beqz	a0, .LBB2_32
# %bb.6:                                # %next.78
    lbu	a1, 9(s2)
    lbu	a2, 13(s2)
    lbu	a3, 12(s2)
    lbu	a4, 8(s2)
    lbu	a5, 10(s2)
    lbu	a6, 11(s2)
    lbu	a7, 14(s2)
    lbu	t0, 15(s2)
    slli	a1, a1, 8
    slli	a2, a2, 8
    or	a1, a1, a4
    or	a2, a2, a3
    lbu	s8, 16(a0)
    slli	a5, a5, 16
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
.Lpcrel_hi7:
    auipc	a4, %got_pcrel_hi(arm32_names)
    slli	a6, a6, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi7)(a4)
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a2, a2, 32
    addi	s6, a0, 8
    or	s4, a2, a1
.LBB2_7:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s4
    call	asmx_streq
    bnez	a0, .LBB2_11
# %bb.8:                                # %next.12.i
                                        #   in Loop: Header=BB2_7 Depth=1
    lbu	a0, 4(s3)
    addi	s3, s3, 4
    bnez	a0, .LBB2_7
# %bb.9:                                # %bb.alias.i
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(arm32_ip)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB2_32
# %bb.10:
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(arm32_r12)
    ld	s3, %pcrel_lo(.Lpcrel_hi9)(a0)
    j	.LBB2_12
.LBB2_11:                               # %asmx_arm32_register.exit
    beqz	s3, .LBB2_31
.LBB2_12:                               # %next.89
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
    bne	a0, a1, .LBB2_31
# %bb.13:                               # %next.97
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
    or	s5, a2, a0
    lbu	a0, 0(s5)
    li	a1, 35
    bne	a0, a1, .LBB2_16
# %bb.14:                               # %bb.number.i
    addi	s4, s5, 1
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB2_32
.LBB2_15:                               # %asmx_arm32_operand.exit
    bnez	s4, .LBB2_21
    j	.LBB2_31
.LBB2_16:                               # %next.5.i.i.preheader
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(arm32_names)
    ld	s4, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB2_17:                               # %next.5.i.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    mv	a1, s5
    call	asmx_streq
    bnez	a0, .LBB2_15
# %bb.18:                               # %next.12.i.i
                                        #   in Loop: Header=BB2_17 Depth=1
    lbu	a0, 4(s4)
    addi	s4, s4, 4
    bnez	a0, .LBB2_17
# %bb.19:                               # %bb.alias.i.i
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(arm32_ip)
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    mv	a1, s5
    call	asmx_streq
    beqz	a0, .LBB2_32
# %bb.20:
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(arm32_r12)
    ld	s4, %pcrel_lo(.Lpcrel_hi12)(a0)
.LBB2_21:                               # %next.106
    zext.b	a0, s8
    li	a1, 109
    bne	a0, a1, .LBB2_24
# %bb.22:                               # %bb.one_operand
    li	a0, 4
    bne	s7, a0, .LBB2_31
# %bb.23:
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(arm32_move)
    ld	s2, %pcrel_lo(.Lpcrel_hi14)(a0)
    j	.LBB2_29
.LBB2_24:                               # %next.110
    li	a0, 4
    bne	s7, a0, .LBB2_26
# %bb.25:
    mv	a1, s3
    j	.LBB2_28
.LBB2_26:                               # %next.114
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    bne	a0, a1, .LBB2_31
# %bb.27:                               # %next.122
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
    mv	a1, s0
    call	asmx_arm32_operand
    mv	a1, s4
    mv	s4, a0
    beqz	a0, .LBB2_32
.LBB2_28:                               # %bb.two_operands
    srli	a0, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
.Lpcrel_hi13:
    auipc	t0, %got_pcrel_hi(arm32_binary)
    ld	s2, %pcrel_lo(.Lpcrel_hi13)(t0)
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	s4, 24(s0)
    sb	a0, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
    mv	s4, a1
.LBB2_29:                               # %bb.render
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
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 20(s0)
    sb	a4, 21(s0)
    sb	a5, 22(s0)
    sb	a6, 23(s0)
    sb	s4, 16(s0)
    sb	a0, 17(s0)
    sb	a1, 18(s0)
    sb	a2, 19(s0)
    li	s4, 1
.LBB2_30:                               # %common.ret.sink.split
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a0, s4
    j	.LBB2_32
.LBB2_31:
    li	a0, 0
.LBB2_32:                               # %common.ret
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
.Lfunc_end2:
    .size	asmx_lower_arm32, .Lfunc_end2-asmx_lower_arm32
    .cfi_endproc
                                        # -- End function
    .type	arm32_codes,@object             # @arm32_codes
    .section	.rodata,"a",@progbits
    .globl	arm32_codes
arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm32_codes, 320

    .type	arm32_names,@object             # @arm32_names
    .globl	arm32_names
arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"
    .size	arm32_names, 24

    .type	arm32_ip,@object                # @arm32_ip
    .globl	arm32_ip
arm32_ip:
    .asciz	"ip"
    .size	arm32_ip, 3

    .type	arm32_r12,@object               # @arm32_r12
    .globl	arm32_r12
arm32_r12:
    .asciz	"r12"
    .size	arm32_r12, 4

    .type	arm32_bx,@object                # @arm32_bx
    .globl	arm32_bx
arm32_bx:
    .asciz	"bx"
    .size	arm32_bx, 3

    .type	arm32_lr,@object                # @arm32_lr
    .globl	arm32_lr
arm32_lr:
    .asciz	"lr"
    .size	arm32_lr, 3

    .type	arm32_r14,@object               # @arm32_r14
    .globl	arm32_r14
arm32_r14:
    .asciz	"r14"
    .size	arm32_r14, 4

    .type	arm32_return,@object            # @arm32_return
    .globl	arm32_return
arm32_return:
    .asciz	"    ret r0\n"
    .size	arm32_return, 12

    .type	arm32_move,@object              # @arm32_move
    .globl	arm32_move
arm32_move:
    .asciz	"    #a #b, #c\n"
    .size	arm32_move, 15

    .type	arm32_binary,@object            # @arm32_binary
    .globl	arm32_binary
arm32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	arm32_binary, 19

    .section	".note.GNU-stack","",@progbits
