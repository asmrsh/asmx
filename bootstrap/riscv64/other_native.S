    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_other_register             # -- Begin function asmx_other_register
    .p2align	1
    .type	asmx_other_register,@function
asmx_other_register:                    # @asmx_other_register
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
    .cfi_remember_state
    mv	s1, a3
    lbu	a3, 0(a0)
    li	a4, 11
    mv	s0, a2
    bgeu	a4, a1, .LBB0_7
# %bb.1:                                # %bb.mips_register
    zext.b	a1, a3
    li	a2, 36
    bne	a1, a2, .LBB0_21
# %bb.2:                                # %next.163
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(loong_zero_register)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    mv	s2, a0
    call	asmx_streq
    bnez	a0, .LBB0_11
# %bb.3:                                # %next.171
    addi	a0, s2, 1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.4:                                # %next.180
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	a0, .LBB0_11
# %bb.5:                                # %next.180
    li	a1, 1
    beq	a0, a1, .LBB0_21
# %bb.6:                                # %next.188
    andi	a1, a0, -2
    addi	a1, a1, -24
    sltiu	a2, a0, 16
    seqz	a1, a1
    or	a1, a1, a2
    beqz	a1, .LBB0_21
    j	.LBB0_33
.LBB0_7:                                # %next.9
    li	a2, 8
    beq	a1, a2, .LBB0_13
# %bb.8:                                # %next.9
    li	a2, 9
    bne	a1, a2, .LBB0_18
# %bb.9:                                # %bb.loong_register
    zext.b	a1, a3
    li	a2, 36
    bne	a1, a2, .LBB0_21
# %bb.10:                               # %next.84
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(loong_zero_register)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    mv	s2, a0
    call	asmx_streq
    beqz	a0, .LBB0_23
.LBB0_11:                               # %bb.constant_zero
    bnez	s1, .LBB0_21
# %bb.12:
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(other_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi3)(a0)
    j	.LBB0_22
.LBB0_13:                               # %bb.s390_register
    zext.b	a1, a3
    li	a2, 37
    bne	a1, a2, .LBB0_21
# %bb.14:                               # %next.52
    lbu	a1, 1(a0)
    li	a2, 114
    bne	a1, a2, .LBB0_21
# %bb.15:                               # %next.58
    addi	a0, a0, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.16:                               # %next.67
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    li	a1, 6
    bltu	a1, a0, .LBB0_21
# %bb.17:                               # %next.73
    addi	a1, a0, -6
    andi	s1, s1, 1
    snez	a1, a1
    seqz	a2, s1
    or	a1, a1, a2
    beqz	a1, .LBB0_21
    j	.LBB0_33
.LBB0_18:                               # %next.17
    zext.b	a1, a3
    addi	a1, a1, -37
    seqz	a1, a1
    add	a0, a0, a1
    lbu	a1, 0(a0)
    addi	a1, a1, -114
    seqz	a1, a1
    add	a0, a0, a1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.19:                               # %next.36
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	a0, .LBB0_33
# %bb.20:                               # %next.40
    addi	a1, a0, -13
    li	a2, -10
    bgeu	a1, a2, .LBB0_33
.LBB0_21:                               # %bb.invalid
    li	a0, 0
.LBB0_22:                               # %common.ret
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
.LBB0_23:                               # %next.92
    .cfi_restore_state
    lbu	a1, 1(s2)
    li	a2, 97
    addi	a0, s2, 2
    beq	a1, a2, .LBB0_30
# %bb.24:                               # %next.92
    li	a2, 116
    beq	a1, a2, .LBB0_29
# %bb.25:                               # %next.92
    li	a2, 114
    bne	a1, a2, .LBB0_21
# %bb.26:                               # %next.108
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.27:                               # %next.115
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	a0, .LBB0_11
# %bb.28:                               # %next.121
    addi	a1, a0, -21
    li	a2, -17
    bltu	a1, a2, .LBB0_21
    j	.LBB0_33
.LBB0_29:                               # %bb.loong_temporary
    mv	a1, s0
    call	asmx_literal
    j	.LBB0_21
.LBB0_30:                               # %bb.loong_argument
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.31:                               # %next.136
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    li	a1, 7
    bltu	a1, a0, .LBB0_21
# %bb.32:                               # %next.142
    addi	a0, a0, 4
.LBB0_33:                               # %bb.found
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(common_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    slli	a0, a0, 2
    add	a0, a0, a1
    j	.LBB0_22
.Lfunc_end0:
    .size	asmx_other_register, .Lfunc_end0-asmx_other_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_other                # -- Begin function asmx_lower_other
    .p2align	1
    .type	asmx_lower_other,@function
asmx_lower_other:                       # @asmx_lower_other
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
    mv	s3, a2
    mv	s0, a1
    lbu	a1, 1(a2)
    lbu	a2, 0(a2)
    lbu	a5, 2(s3)
    lbu	a6, 3(s3)
    slli	a1, a1, 8
    lbu	a7, 5(s3)
    lbu	t0, 6(s3)
    lbu	t1, 7(s3)
    lbu	t2, 4(s3)
    or	a1, a1, a2
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, a7, t2
    or	a6, t1, t0
    or	a1, a1, a2
    or	a2, a6, a5
    slli	a2, a2, 32
    li	a6, 1
    or	a5, a2, a1
    beq	a3, a6, .LBB1_6
# %bb.1:                                # %entry
    li	a1, 2
    bne	a3, a1, .LBB1_10
# %bb.2:                                # %bb.return_register
    li	a1, 11
    bgeu	a1, a4, .LBB1_13
# %bb.3:                                # %bb.mips_return
    mv	s1, a0
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(mips_jr)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, a5
    call	asmx_streq
    beqz	a0, .LBB1_52
# %bb.4:                                # %next.505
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
    or	s2, a2, a0
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(mips_return_alias)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    mv	a0, s2
    call	asmx_streq
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(other_s390_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
    li	s3, 2
    bnez	a0, .LBB1_25
# %bb.5:                                # %next.515
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(mips_return_reg)
    ld	a2, %pcrel_lo(.Lpcrel_hi23)(a0)
    j	.LBB1_17
.LBB1_6:                                # %bb.return_single
    addi	a1, a4, -8
    sltiu	a2, a4, 12
    snez	a1, a1
    and	a1, a1, a2
    beqz	a1, .LBB1_51
# %bb.7:                                # %next.452
    mv	s1, a0
    li	a0, 9
    bne	a4, a0, .LBB1_22
# %bb.8:                                # %bb.loong_return_single
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(other_loong_ret)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, a5
    call	asmx_streq
    beqz	a0, .LBB1_52
# %bb.9:
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(other_loong_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    j	.LBB1_24
.LBB1_10:                               # %next.236
    andi	a1, a3, -3
    li	a2, 4
    bne	a1, a2, .LBB1_51
# %bb.11:                               # %next.245
    li	a1, 8
    beq	a4, a1, .LBB1_26
# %bb.12:                               # %next.245
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(ppc_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    li	a2, 9
    beq	a4, a2, .LBB1_27
    j	.LBB1_28
.LBB1_13:                               # %next.474
    li	a1, 9
    bne	a4, a1, .LBB1_18
# %bb.14:                               # %bb.loong_return_register
    mv	s1, a0
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(other_loong_jr)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    mv	a0, a5
    call	asmx_streq
    beqz	a0, .LBB1_52
# %bb.15:                               # %next.532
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
    or	s2, a2, a0
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(other_loong_ra)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s2
    call	asmx_streq
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(other_loong_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    li	s3, 2
    bnez	a0, .LBB1_25
# %bb.16:                               # %next.542
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(other_loong_r1)
    ld	a2, %pcrel_lo(.Lpcrel_hi27)(a0)
.LBB1_17:                               # %next.515
    mv	a0, s2
    mv	s2, a1
    mv	a1, a2
    call	asmx_streq
    mv	a1, s2
    bnez	a0, .LBB1_25
    j	.LBB1_52
.LBB1_18:                               # %next.476
    li	a1, 8
    bne	a4, a1, .LBB1_51
# %bb.19:                               # %next.478
    mv	s1, a0
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(other_s390_br)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
    mv	a0, a5
    call	asmx_streq
    beqz	a0, .LBB1_52
# %bb.20:                               # %next.486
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
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(other_s390_ret_reg)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    call	asmx_streq
    beqz	a0, .LBB1_52
# %bb.21:
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(other_s390_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    j	.LBB1_24
.LBB1_22:                               # %next.454
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(other_ppc_ret)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, a5
    call	asmx_streq
    beqz	a0, .LBB1_52
# %bb.23:
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(other_ppc_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
.LBB1_24:                               # %common.ret.sink.split
    li	s3, 2
.LBB1_25:                               # %common.ret.sink.split
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a0, s3
    j	.LBB1_52
.LBB1_26:
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(s390_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    li	a2, 9
    bne	a4, a2, .LBB1_28
.LBB1_27:
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(loong_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
.LBB1_28:                               # %next.245
    mv	s8, a3
    mv	s4, a4
    mv	s1, a0
    li	a2, 11
    bgeu	a2, a4, .LBB1_30
# %bb.29:
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(mips_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
.LBB1_30:                               # %next.245
    li	a2, 24
    mv	s5, a5
    mv	a0, a5
    call	asmx_x86_find
    beqz	a0, .LBB1_52
# %bb.31:                               # %next.263
    mv	s2, a0
    lbu	a0, 13(s3)
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 12(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	s6, 20(s2)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a0, a0, a1
    li	a3, 1
    mv	a1, s4
    mv	a2, s0
    call	asmx_other_register
    beqz	a0, .LBB1_52
# %bb.32:                               # %next.279
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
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
    bne	a1, a2, .LBB1_51
# %bb.33:                               # %next.287
    mv	s7, a0
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 26(s3)
    lbu	a3, 27(s3)
    lbu	a4, 29(s3)
    lbu	a5, 28(s3)
    lbu	a6, 30(s3)
    lbu	a7, 31(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    or	a2, a2, a3
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    mv	a1, s4
    sltiu	a5, s4, 12
    or	a3, a3, a4
    addi	a4, s4, -9
    xori	a5, a5, 1
    seqz	a4, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    zext.b	s10, s6
    li	a2, 105
    or	s9, a5, a4
    or	s4, a3, a0
    bne	s10, a2, .LBB1_37
# %bb.34:                               # %bb.move_constant
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB1_52
# %bb.35:                               # %next.353
    bnez	s9, .LBB1_40
# %bb.36:                               # %bb.check_constant
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    addi	a1, a0, -2048
    lui	a2, 1048575
    mv	a0, s7
    bgeu	a1, a2, .LBB1_41
    j	.LBB1_51
.LBB1_37:                               # %next.293
    mv	a0, s4
    mv	s6, a1
    mv	a2, s0
    li	a3, 0
    call	asmx_other_register
    beqz	a0, .LBB1_52
# %bb.38:                               # %next.303
    mv	s4, a0
    li	a0, 102
    beq	s10, a0, .LBB1_43
# %bb.39:                               # %next.303
    li	a1, 109
    bne	s10, a1, .LBB1_46
.LBB1_40:
    mv	a0, s7
.LBB1_41:                               # %bb.emit_move
    li	a1, 4
    bne	s8, a1, .LBB1_51
# %bb.42:
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(other_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    j	.LBB1_45
.LBB1_43:                               # %bb.inplace_binary
    li	a1, 4
    mv	a0, s7
    mv	a2, s7
    bne	s8, a1, .LBB1_51
.LBB1_44:                               # %bb.emit_binary
    srli	a3, s4, 8
    srli	a4, s4, 16
    srli	a5, s4, 24
    srli	a6, s4, 32
    srli	a7, s4, 40
    srli	t0, s4, 48
    srli	t1, s4, 56
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(other_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    sb	a6, 28(s0)
    sb	a7, 29(s0)
    sb	t0, 30(s0)
    sb	t1, 31(s0)
    sb	s4, 24(s0)
    sb	a3, 25(s0)
    sb	a4, 26(s0)
    sb	a5, 27(s0)
    mv	s4, a2
.LBB1_45:                               # %bb.emit
    addi	s2, s2, 8
    srli	a2, s2, 8
    srli	a3, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	s2, 0(s0)
    sb	a2, 1(s0)
    sb	a3, 2(s0)
    sb	a4, 3(s0)
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	a0, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    srli	a0, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s4, 16(s0)
    sb	a0, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    li	s3, 1
    j	.LBB1_25
.LBB1_46:                               # %next.311
    li	a0, 6
    bne	s8, a0, .LBB1_51
# %bb.47:                               # %next.315
    lbu	a0, 33(s3)
    lbu	a1, 32(s3)
    lbu	a2, 37(s3)
    lbu	a3, 38(s3)
    lbu	a4, 39(s3)
    lbu	a5, 36(s3)
    lbu	a6, 34(s3)
    lbu	a7, 35(s3)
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
    bne	a0, a1, .LBB1_51
# %bb.48:                               # %next.323
    lbu	a0, 41(s3)
    lbu	a1, 40(s3)
    lbu	a2, 42(s3)
    lbu	a3, 43(s3)
    slli	a0, a0, 8
    lbu	a4, 45(s3)
    lbu	a5, 46(s3)
    lbu	a6, 47(s3)
    lbu	a7, 44(s3)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    li	a2, 107
    or	s3, a1, a0
    bne	s10, a2, .LBB1_53
# %bb.49:                               # %bb.binary_constant
    mv	a0, s3
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB1_52
# %bb.50:                               # %next.387
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    addi	a0, a0, -2048
    lui	a1, 1048575
    bgeu	a0, a1, .LBB1_56
.LBB1_51:
    li	a0, 0
.LBB1_52:                               # %common.ret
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
.LBB1_53:                               # %next.329
    .cfi_restore_state
    mv	a0, s3
    mv	a1, s6
    mv	a2, s0
    li	a3, 0
    call	asmx_other_register
    beqz	a0, .LBB1_52
# %bb.54:                               # %next.339
    li	a1, 114
    beq	s10, a1, .LBB1_61
# %bb.55:                               # %next.339
    mv	a2, s4
    mv	s4, a0
    j	.LBB1_64
.LBB1_56:                               # %next.398
    bnez	s9, .LBB1_62
# %bb.57:                               # %next.403
    lbu	a0, 1(s4)
    li	a1, 48
    bne	a0, a1, .LBB1_62
# %bb.58:                               # %next.409
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(ppc_addi)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s5
    call	asmx_streq
    bnez	a0, .LBB1_60
# %bb.59:                               # %next.417
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(ppc_subi)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB1_62
.LBB1_60:                               # %bb.zero_base
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(other_zero)
    ld	a2, %pcrel_lo(.Lpcrel_hi11)(a0)
    j	.LBB1_63
.LBB1_61:
    mv	a2, a0
    j	.LBB1_64
.LBB1_62:
    mv	a2, s4
.LBB1_63:                               # %bb.emit_binary
    mv	s4, s3
.LBB1_64:                               # %bb.emit_binary
    mv	a0, s7
    j	.LBB1_44
.Lfunc_end1:
    .size	asmx_lower_other, .Lfunc_end1-asmx_lower_other
    .cfi_endproc
                                        # -- End function
    .type	ppc_codes,@object               # @ppc_codes
    .section	.rodata,"a",@progbits
    .globl	ppc_codes
ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	ppc_codes, 384

    .type	loong_codes,@object             # @loong_codes
    .globl	loong_codes
loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	loong_codes, 432

    .type	s390_codes,@object              # @s390_codes
    .globl	s390_codes
s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	s390_codes, 408

    .type	mips_codes,@object              # @mips_codes
    .globl	mips_codes
mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	mips_codes, 528

    .type	common_registers,@object        # @common_registers
    .globl	common_registers
common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"
    .size	common_registers, 128

    .type	other_move,@object              # @other_move
    .globl	other_move
other_move:
    .asciz	"    #a #b, #c\n"
    .size	other_move, 15

    .type	other_binary,@object            # @other_binary
    .globl	other_binary
other_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	other_binary, 19

    .type	other_ppc_ret,@object           # @other_ppc_ret
    .globl	other_ppc_ret
other_ppc_ret:
    .asciz	"blr"
    .size	other_ppc_ret, 4

    .type	other_ppc_return,@object        # @other_ppc_return
    .globl	other_ppc_return
other_ppc_return:
    .asciz	"    ret r3\n"
    .size	other_ppc_return, 12

    .type	other_s390_br,@object           # @other_s390_br
    .globl	other_s390_br
other_s390_br:
    .asciz	"br"
    .size	other_s390_br, 3

    .type	other_s390_ret_reg,@object      # @other_s390_ret_reg
    .globl	other_s390_ret_reg
other_s390_ret_reg:
    .asciz	"%r14"
    .size	other_s390_ret_reg, 5

    .type	other_s390_return,@object       # @other_s390_return
    .globl	other_s390_return
other_s390_return:
    .asciz	"    ret r2\n"
    .size	other_s390_return, 12

    .type	other_loong_ret,@object         # @other_loong_ret
    .globl	other_loong_ret
other_loong_ret:
    .asciz	"ret"
    .size	other_loong_ret, 4

    .type	other_loong_jr,@object          # @other_loong_jr
    .globl	other_loong_jr
other_loong_jr:
    .asciz	"jr"
    .size	other_loong_jr, 3

    .type	other_loong_ra,@object          # @other_loong_ra
    .globl	other_loong_ra
other_loong_ra:
    .asciz	"$ra"
    .size	other_loong_ra, 4

    .type	other_loong_r1,@object          # @other_loong_r1
    .globl	other_loong_r1
other_loong_r1:
    .asciz	"$r1"
    .size	other_loong_r1, 4

    .type	other_loong_return,@object      # @other_loong_return
    .globl	other_loong_return
other_loong_return:
    .asciz	"    ret r4\n"
    .size	other_loong_return, 12

    .type	other_zero,@object              # @other_zero
    .globl	other_zero
other_zero:
    .asciz	"0"
    .size	other_zero, 2

    .type	ppc_addi,@object                # @ppc_addi
    .globl	ppc_addi
ppc_addi:
    .asciz	"addi"
    .size	ppc_addi, 5

    .type	ppc_subi,@object                # @ppc_subi
    .globl	ppc_subi
ppc_subi:
    .asciz	"subi"
    .size	ppc_subi, 5

    .type	loong_zero_register,@object     # @loong_zero_register
    .globl	loong_zero_register
loong_zero_register:
    .asciz	"$zero"
    .size	loong_zero_register, 6

    .type	mips_jr,@object                 # @mips_jr
    .globl	mips_jr
mips_jr:
    .asciz	"jr"
    .size	mips_jr, 3

    .type	mips_return_alias,@object       # @mips_return_alias
    .globl	mips_return_alias
mips_return_alias:
    .asciz	"$ra"
    .size	mips_return_alias, 4

    .type	mips_return_reg,@object         # @mips_return_reg
    .globl	mips_return_reg
mips_return_reg:
    .asciz	"$31"
    .size	mips_return_reg, 4

    .section	".note.GNU-stack","",@progbits
