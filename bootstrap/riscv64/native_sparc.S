    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	sparc_register                  # -- Begin function sparc_register
    .p2align	1
    .type	sparc_register,@function
sparc_register:                         # @sparc_register
# %bb.0:                                # %entry
    lbu	a2, 0(a0)
    li	a3, 37
    bne	a2, a3, .LBB0_3
# %bb.1:                                # %next.7
    lbu	a2, 3(a0)
    bnez	a2, .LBB0_3
# %bb.2:                                # %next.15
    lbu	a3, 2(a0)
    addi	a2, a3, -48
    li	a4, 7
    bgeu	a4, a2, .LBB0_4
.LBB0_3:                                # %bb.invalid
    li	a0, 0
    ret
.LBB0_4:                                # %next.21
    lbu	a0, 1(a0)
    zext.b	a0, a0
    li	a4, 107
    blt	a4, a0, .LBB0_9
# %bb.5:                                # %next.21
    li	a4, 103
    beq	a0, a4, .LBB0_14
# %bb.6:                                # %next.21
    li	a4, 105
    bne	a0, a4, .LBB0_3
# %bb.7:                                # %bb.incoming
    snez	a0, a1
    sltiu	a1, a3, 54
    and	a0, a0, a1
    beqz	a0, .LBB0_3
# %bb.8:
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    j	.LBB0_21
.LBB0_9:                                # %next.21
    li	a4, 108
    beq	a0, a4, .LBB0_17
# %bb.10:                               # %next.21
    li	a4, 111
    bne	a0, a4, .LBB0_3
# %bb.11:                               # %bb.outgoing
    li	a0, 53
    bltu	a0, a3, .LBB0_3
# %bb.12:                               # %next.50
    beqz	a1, .LBB0_20
# %bb.13:                               # %next.50
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(sparc_window_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi5)(a0)
    j	.LBB0_21
.LBB0_14:                               # %bb.global
    beqz	a2, .LBB0_19
# %bb.15:                               # %bb.global
    li	a0, 1
    bne	a2, a0, .LBB0_3
# %bb.16:
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    ret
.LBB0_17:                               # %bb.local
    beqz	a1, .LBB0_3
# %bb.18:
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(sparc_local)
    ld	a0, %pcrel_lo(.Lpcrel_hi3)(a0)
    j	.LBB0_21
.LBB0_19:                               # %bb.zero
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    ret
.LBB0_20:
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
.LBB0_21:                               # %bb.selected
    slli	a2, a2, 3
    add	a0, a0, a2
    ret
.Lfunc_end0:
    .size	sparc_register, .Lfunc_end0-sparc_register
                                        # -- End function
    .globl	sparc_operand                   # -- Begin function sparc_operand
    .p2align	1
    .type	sparc_operand,@function
sparc_operand:                          # @sparc_operand
    .cfi_startproc
# %bb.0:                                # %entry
    lbu	a3, 0(a0)
    li	a4, 37
    bne	a3, a4, .LBB1_4
# %bb.1:                                # %next.7.i
    lbu	a2, 3(a0)
    bnez	a2, .LBB1_3
# %bb.2:                                # %next.15.i
    lbu	a3, 2(a0)
    addi	a2, a3, -48
    li	a4, 7
    bgeu	a4, a2, .LBB1_5
.LBB1_3:                                # %bb.invalid.i
    li	a0, 0
    ret
.LBB1_4:                                # %next.71
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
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
.LBB1_5:                                # %next.21.i
    lbu	a0, 1(a0)
    zext.b	a0, a0
    li	a4, 107
    blt	a4, a0, .LBB1_10
# %bb.6:                                # %next.21.i
    li	a4, 103
    beq	a0, a4, .LBB1_15
# %bb.7:                                # %next.21.i
    li	a4, 105
    bne	a0, a4, .LBB1_3
# %bb.8:                                # %bb.incoming.i
    snez	a0, a1
    sltiu	a1, a3, 54
    and	a0, a0, a1
    beqz	a0, .LBB1_3
# %bb.9:
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    j	.LBB1_22
.LBB1_10:                               # %next.21.i
    li	a4, 108
    beq	a0, a4, .LBB1_18
# %bb.11:                               # %next.21.i
    li	a4, 111
    bne	a0, a4, .LBB1_3
# %bb.12:                               # %bb.outgoing.i
    li	a0, 53
    bltu	a0, a3, .LBB1_3
# %bb.13:                               # %next.50.i
    beqz	a1, .LBB1_21
# %bb.14:                               # %next.50.i
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(sparc_window_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    j	.LBB1_22
.LBB1_15:                               # %bb.global.i
    li	a0, 1
    beq	a2, a0, .LBB1_20
# %bb.16:                               # %bb.global.i
    bnez	a2, .LBB1_3
# %bb.17:                               # %bb.zero.i
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
    ret
.LBB1_18:                               # %bb.local.i
    beqz	a1, .LBB1_3
# %bb.19:
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(sparc_local)
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    j	.LBB1_22
.LBB1_20:
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
    ret
.LBB1_21:
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB1_22:                               # %bb.selected.i
    slli	a2, a2, 3
    add	a0, a0, a2
    ret
.Lfunc_end1:
    .size	sparc_operand, .Lfunc_end1-sparc_operand
    .cfi_endproc
                                        # -- End function
    .globl	sparc_memory_address            # -- Begin function sparc_memory_address
    .p2align	1
    .type	sparc_memory_address,@function
sparc_memory_address:                   # @sparc_memory_address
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
    .cfi_remember_state
    lbu	a4, 1(a0)
    lbu	a5, 0(a0)
    lbu	a6, 5(a0)
    lbu	a7, 6(a0)
    lbu	t0, 7(a0)
    lbu	t1, 4(a0)
    lbu	t2, 2(a0)
    lbu	t3, 3(a0)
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
    or	a6, a5, a4
    lbu	a5, 3(a6)
    li	a4, 1
    bne	a1, a4, .LBB2_8
# %bb.1:                                # %next.100
    zext.b	a0, a5
    beqz	a0, .LBB2_37
# %bb.2:                                # %next.100
    li	a1, 45
    beq	a0, a1, .LBB2_4
# %bb.3:                                # %next.100
    li	a1, 43
    bne	a0, a1, .LBB2_39
.LBB2_4:                                # %next.111
    lbu	a0, 0(a6)
    li	a1, 37
    addi	a4, a6, 3
    sb	zero, 3(a6)
    bne	a0, a1, .LBB2_6
# %bb.5:                                # %next.15.i
    lbu	a1, 2(a6)
    addi	a0, a1, -48
    li	a7, 7
    bgeu	a7, a0, .LBB2_41
.LBB2_6:                                # %bb.invalid.i
    li	s0, 0
.LBB2_7:                                # %sparc_register.exit
    sb	a5, 0(a4)
    j	.LBB2_15
.LBB2_8:                                # %bb.spaced
    lbu	a4, 0(a6)
    li	a7, 37
    bne	a4, a7, .LBB2_11
# %bb.9:                                # %next.7.i110
    zext.b	a4, a5
    bnez	a4, .LBB2_11
# %bb.10:                               # %next.15.i120
    lbu	a5, 2(a6)
    addi	a4, a5, -48
    li	a7, 7
    bgeu	a7, a4, .LBB2_47
.LBB2_11:                               # %bb.invalid.i108
    li	s0, 0
.LBB2_12:                               # %sparc_register.exit146
    lbu	a4, 9(a0)
    lbu	a5, 8(a0)
    lbu	a6, 13(a0)
    lbu	a7, 14(a0)
    lbu	t0, 15(a0)
    lbu	t1, 12(a0)
    lbu	t2, 10(a0)
    lbu	t3, 11(a0)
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
    lbu	a5, 0(a4)
    li	a6, 45
    beq	a5, a6, .LBB2_14
# %bb.13:                               # %sparc_register.exit146
    li	a6, 43
    bne	a5, a6, .LBB2_39
.LBB2_14:                               # %next.147
    li	a6, 2
    bne	a1, a6, .LBB2_33
.LBB2_15:                               # %bb.displacement
    zext.b	a0, a5
    li	a1, 43
    bne	a0, a1, .LBB2_27
# %bb.16:                               # %bb.displacement
    lbu	a0, 1(a4)
    zext.b	a1, a0
    li	a5, 37
    bne	a1, a5, .LBB2_27
# %bb.17:
    addi	a4, a4, 1
.LBB2_18:                               # %bb.index_operand
    zext.b	a0, a0
    li	a1, 37
    bne	a0, a1, .LBB2_27
# %bb.19:                               # %next.7.i153
    lbu	a0, 3(a4)
    bnez	a0, .LBB2_39
# %bb.20:                               # %next.15.i163
    lbu	a5, 2(a4)
    addi	a1, a5, -48
    li	a0, 7
    bltu	a0, a1, .LBB2_39
# %bb.21:                               # %next.21.i171
    lbu	a0, 1(a4)
    zext.b	a4, a0
    li	a6, 107
    li	a0, 0
    blt	a6, a4, .LBB2_80
# %bb.22:                               # %next.21.i171
    li	a6, 103
    beq	a4, a6, .LBB2_95
# %bb.23:                               # %next.21.i171
    li	a6, 105
    bne	a4, a6, .LBB2_40
# %bb.24:                               # %bb.incoming.i183
    li	a0, 0
    beqz	a2, .LBB2_40
# %bb.25:                               # %bb.incoming.i183
    li	a2, 53
    bltu	a2, a5, .LBB2_40
# %bb.26:
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi34)(a0)
    j	.LBB2_112
.LBB2_27:                               # %bb.immediate
    mv	a0, a4
    mv	s1, a3
    mv	a1, a3
    call	asmx_literal
    beqz	a0, .LBB2_40
# %bb.28:                               # %next.189
    mv	a3, s1
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 5(s1)
    lbu	a4, 6(s1)
    lbu	a5, 7(s1)
    lbu	a6, 4(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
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
    or	a0, a0, a1
.LBB2_29:                               # %bb.number_range
    addi	a1, a0, -2048
    addi	a1, a1, -2048
    lui	a2, 1048574
    bltu	a1, a2, .LBB2_39
# %bb.30:                               # %next.213
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 28(a3)
    sb	a6, 29(a3)
    sb	a7, 30(a3)
    sb	t0, 31(a3)
    sb	a0, 24(a3)
    sb	a1, 25(a3)
    sb	a2, 26(a3)
    sb	a4, 27(a3)
    beqz	s0, .LBB2_39
# %bb.31:
    li	a0, 2
    li	a2, 16
.LBB2_32:                               # %common.ret.sink.split
    add	a2, a2, a3
    srli	a1, s0, 8
    srli	a3, s0, 16
    srli	a4, s0, 24
    srli	a5, s0, 32
    srli	a6, s0, 40
    srli	a7, s0, 48
    srli	t0, s0, 56
    sb	a5, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    sb	s0, 0(a2)
    sb	a1, 1(a2)
    sb	a3, 2(a2)
    sb	a4, 3(a2)
    j	.LBB2_40
.LBB2_33:                               # %next.151
    lbu	a1, 1(a4)
    bnez	a1, .LBB2_39
# %bb.34:                               # %next.155
    lbu	a1, 17(a0)
    lbu	a4, 16(a0)
    lbu	a6, 18(a0)
    lbu	a7, 19(a0)
    slli	a1, a1, 8
    lbu	t0, 21(a0)
    lbu	t1, 22(a0)
    lbu	t2, 23(a0)
    lbu	a0, 20(a0)
    or	a1, a1, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a7, a6
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a0, t0, a0
    or	a6, t2, t1
    or	a1, a1, a4
    or	a0, a6, a0
    slli	a0, a0, 32
    li	a6, 45
    or	a4, a0, a1
    bne	a5, a6, .LBB2_53
# %bb.35:                               # %next.159
    mv	a0, a4
    mv	s1, a3
    mv	a1, a3
    call	asmx_literal
    beqz	a0, .LBB2_40
# %bb.36:                               # %next.166
    mv	a3, s1
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 5(s1)
    lbu	a4, 6(s1)
    lbu	a5, 7(s1)
    lbu	a6, 4(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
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
    or	a0, a0, a1
    neg	a0, a0
    j	.LBB2_29
.LBB2_37:                               # %bb.bare
    lbu	a0, 0(a6)
    li	a1, 37
    bne	a0, a1, .LBB2_39
# %bb.38:                               # %next.15.i77
    lbu	a4, 2(a6)
    addi	a1, a4, -48
    li	a0, 7
    bgeu	a0, a1, .LBB2_59
.LBB2_39:
    li	a0, 0
.LBB2_40:                               # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.LBB2_41:                               # %next.21.i
    .cfi_restore_state
    lbu	a6, 1(a6)
    li	a7, 107
    blt	a7, a6, .LBB2_54
# %bb.42:                               # %next.21.i
    li	a7, 103
    beq	a6, a7, .LBB2_75
# %bb.43:                               # %next.21.i
    li	a7, 105
    bne	a6, a7, .LBB2_6
# %bb.44:                               # %bb.incoming.i
    beqz	a2, .LBB2_6
# %bb.45:                               # %bb.incoming.i
    li	a6, 53
    bltu	a6, a1, .LBB2_6
# %bb.46:
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi14)(a1)
    j	.LBB2_103
.LBB2_47:                               # %next.21.i128
    lbu	a6, 1(a6)
    zext.b	a6, a6
    li	a7, 107
    blt	a7, a6, .LBB2_65
# %bb.48:                               # %next.21.i128
    li	a7, 103
    beq	a6, a7, .LBB2_85
# %bb.49:                               # %next.21.i128
    li	a7, 105
    bne	a6, a7, .LBB2_11
# %bb.50:                               # %bb.incoming.i140
    beqz	a2, .LBB2_11
# %bb.51:                               # %bb.incoming.i140
    li	a6, 53
    bltu	a6, a5, .LBB2_11
# %bb.52:
.Lpcrel_hi28:
    auipc	a5, %got_pcrel_hi(sparc_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi28)(a5)
    j	.LBB2_105
.LBB2_53:                               # %next.155.bb.index_operand_crit_edge
    lbu	a0, 0(a4)
    j	.LBB2_18
.LBB2_54:                               # %next.21.i
    li	a7, 108
    beq	a6, a7, .LBB2_78
# %bb.55:                               # %next.21.i
    li	a7, 111
    bne	a6, a7, .LBB2_6
# %bb.56:                               # %bb.outgoing.i
    li	a6, 53
    bltu	a6, a1, .LBB2_6
# %bb.57:                               # %next.50.i
    beqz	a2, .LBB2_102
# %bb.58:                               # %next.50.i
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(sparc_window_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB2_103
.LBB2_59:                               # %next.21.i85
    lbu	a5, 1(a6)
    li	a6, 107
    li	a0, 0
    blt	a6, a5, .LBB2_70
# %bb.60:                               # %next.21.i85
    li	a6, 103
    beq	a5, a6, .LBB2_90
# %bb.61:                               # %next.21.i85
    li	a6, 105
    bne	a5, a6, .LBB2_40
# %bb.62:                               # %bb.incoming.i97
    li	a0, 0
    beqz	a2, .LBB2_40
# %bb.63:                               # %bb.incoming.i97
    li	a2, 53
    bltu	a2, a4, .LBB2_40
# %bb.64:
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi21)(a0)
    j	.LBB2_108
.LBB2_65:                               # %next.21.i128
    li	a7, 108
    beq	a6, a7, .LBB2_88
# %bb.66:                               # %next.21.i128
    li	a7, 111
    bne	a6, a7, .LBB2_11
# %bb.67:                               # %bb.outgoing.i130
    li	a6, 53
    bltu	a6, a5, .LBB2_11
# %bb.68:                               # %next.50.i132
    beqz	a2, .LBB2_104
# %bb.69:                               # %next.50.i132
.Lpcrel_hi31:
    auipc	a5, %got_pcrel_hi(sparc_window_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi31)(a5)
    j	.LBB2_105
.LBB2_70:                               # %next.21.i85
    li	a6, 108
    beq	a5, a6, .LBB2_93
# %bb.71:                               # %next.21.i85
    li	a6, 111
    bne	a5, a6, .LBB2_40
# %bb.72:                               # %bb.outgoing.i87
    li	a0, 53
    bltu	a0, a4, .LBB2_39
# %bb.73:                               # %next.50.i89
    beqz	a2, .LBB2_107
# %bb.74:                               # %next.50.i89
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(sparc_window_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi24)(a0)
    j	.LBB2_108
.LBB2_75:                               # %bb.global.i
    li	a1, 1
    beq	a0, a1, .LBB2_100
# %bb.76:                               # %bb.global.i
    bnez	a0, .LBB2_6
# %bb.77:                               # %bb.zero.i
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	s0, %pcrel_lo(.Lpcrel_hi13)(a0)
    j	.LBB2_7
.LBB2_78:                               # %bb.local.i
    beqz	a2, .LBB2_6
# %bb.79:
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(sparc_local)
    ld	s0, %pcrel_lo(.Lpcrel_hi15)(a1)
    j	.LBB2_103
.LBB2_80:                               # %next.21.i171
    li	a6, 108
    beq	a4, a6, .LBB2_98
# %bb.81:                               # %next.21.i171
    li	a6, 111
    bne	a4, a6, .LBB2_40
# %bb.82:                               # %bb.outgoing.i173
    li	a0, 53
    bltu	a0, a5, .LBB2_39
# %bb.83:                               # %next.50.i175
    beqz	a2, .LBB2_111
# %bb.84:                               # %next.50.i175
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(sparc_window_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi37)(a0)
    j	.LBB2_112
.LBB2_85:                               # %bb.global.i144
    li	a5, 1
    beq	a4, a5, .LBB2_101
# %bb.86:                               # %bb.global.i144
    bnez	a4, .LBB2_11
# %bb.87:                               # %bb.zero.i145
.Lpcrel_hi27:
    auipc	a4, %got_pcrel_hi(sparc_zero)
    ld	s0, %pcrel_lo(.Lpcrel_hi27)(a4)
    j	.LBB2_12
.LBB2_88:                               # %bb.local.i138
    beqz	a2, .LBB2_11
# %bb.89:
.Lpcrel_hi29:
    auipc	a5, %got_pcrel_hi(sparc_local)
    ld	s0, %pcrel_lo(.Lpcrel_hi29)(a5)
    j	.LBB2_105
.LBB2_90:                               # %bb.global.i101
    li	a0, 1
    beq	a1, a0, .LBB2_106
# %bb.91:                               # %bb.global.i101
    bnez	a1, .LBB2_39
# %bb.92:                               # %bb.zero.i102
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	s0, a1
    j	.LBB2_115
.LBB2_93:                               # %bb.local.i95
    beqz	a2, .LBB2_39
# %bb.94:
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(sparc_local)
    ld	s0, %pcrel_lo(.Lpcrel_hi22)(a0)
    j	.LBB2_108
.LBB2_95:                               # %bb.global.i187
    li	a0, 1
    beq	a1, a0, .LBB2_110
# %bb.96:                               # %bb.global.i187
    bnez	a1, .LBB2_39
# %bb.97:                               # %bb.zero.i188
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a0)
    j	.LBB2_113
.LBB2_98:                               # %bb.local.i181
    beqz	a2, .LBB2_39
# %bb.99:
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(sparc_local)
    ld	a0, %pcrel_lo(.Lpcrel_hi35)(a0)
    j	.LBB2_112
.LBB2_100:
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	s0, %pcrel_lo(.Lpcrel_hi12)(a0)
    j	.LBB2_7
.LBB2_101:
.Lpcrel_hi26:
    auipc	a4, %got_pcrel_hi(sparc_g1)
    ld	s0, %pcrel_lo(.Lpcrel_hi26)(a4)
    j	.LBB2_12
.LBB2_102:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB2_103:                              # %bb.selected.i
    slli	a0, a0, 3
    add	s0, s0, a0
    j	.LBB2_7
.LBB2_104:
.Lpcrel_hi30:
    auipc	a5, %got_pcrel_hi(sparc_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi30)(a5)
.LBB2_105:                              # %bb.selected.i135
    slli	a4, a4, 3
    add	s0, s0, a4
    j	.LBB2_12
.LBB2_106:
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(sparc_g1)
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(sparc_zero)
    ld	s0, %pcrel_lo(.Lpcrel_hi18)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    j	.LBB2_115
.LBB2_107:
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	s0, %pcrel_lo(.Lpcrel_hi23)(a0)
.LBB2_108:                              # %sparc_register.exit103
    slli	a1, a1, 3
    add	s0, s0, a1
    beqz	s0, .LBB2_39
# %bb.109:
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    j	.LBB2_115
.LBB2_110:
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    j	.LBB2_113
.LBB2_111:
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	a0, %pcrel_lo(.Lpcrel_hi36)(a0)
.LBB2_112:                              # %bb.selected.i178
    slli	a1, a1, 3
    add	a1, a1, a0
.LBB2_113:                              # %sparc_register.exit189
    li	a0, 0
    beqz	a1, .LBB2_40
# %bb.114:                              # %sparc_register.exit189
    beqz	s0, .LBB2_40
.LBB2_115:                              # %next.224
    srli	a0, s0, 8
    srli	a2, s0, 16
    srli	a4, s0, 24
    srli	a5, s0, 32
    srli	a6, s0, 40
    srli	a7, s0, 48
    srli	t0, s0, 56
    sb	a5, 20(a3)
    sb	a6, 21(a3)
    sb	a7, 22(a3)
    sb	t0, 23(a3)
    sb	s0, 16(a3)
    sb	a0, 17(a3)
    sb	a2, 18(a3)
    sb	a4, 19(a3)
    li	a0, 1
    li	a2, 24
    mv	s0, a1
    j	.LBB2_32
.Lfunc_end2:
    .size	sparc_memory_address, .Lfunc_end2-sparc_memory_address
    .cfi_endproc
                                        # -- End function
    .globl	sparc_memory                    # -- Begin function sparc_memory
    .p2align	1
    .type	sparc_memory,@function
sparc_memory:                           # @sparc_memory
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -128
    .cfi_def_cfa_offset 128
    sd	ra, 120(sp)                     # 8-byte Folded Spill
    sd	s0, 112(sp)                     # 8-byte Folded Spill
    sd	s1, 104(sp)                     # 8-byte Folded Spill
    sd	s2, 96(sp)                      # 8-byte Folded Spill
    sd	s3, 88(sp)                      # 8-byte Folded Spill
    sd	s4, 80(sp)                      # 8-byte Folded Spill
    sd	s5, 72(sp)                      # 8-byte Folded Spill
    sd	s6, 64(sp)                      # 8-byte Folded Spill
    sd	s7, 56(sp)                      # 8-byte Folded Spill
    sd	s8, 48(sp)                      # 8-byte Folded Spill
    sd	s9, 40(sp)                      # 8-byte Folded Spill
    sd	s10, 32(sp)                     # 8-byte Folded Spill
    sd	s11, 24(sp)                     # 8-byte Folded Spill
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
    mv	s5, a2
    mv	s0, a1
    addi	a1, a3, -9
    li	a2, -3
    bltu	a1, a2, .LBB3_69
# %bb.1:                                # %next.246
    mv	s2, a4
    mv	s3, a3
    mv	s1, a0
    lbu	a0, 1(s5)
    lbu	a1, 0(s5)
    lbu	a2, 5(s5)
    lbu	a3, 6(s5)
    lbu	a4, 7(s5)
    lbu	a5, 4(s5)
    lbu	a6, 2(s5)
    lbu	a7, 3(s5)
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
    or	s7, a2, a0
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(sparc_memory_ops)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a0)
    li	a2, 7
    mv	a0, s7
    call	asmx_x86_find
    beqz	a0, .LBB3_9
# %bb.2:                                # %next.291
    lbu	s9, 6(a0)
    slli	s11, s3, 3
    addi	s6, s11, -8
    li	a2, 2
    mv	a1, s6
    bltu	s9, a2, .LBB3_4
# %bb.3:                                # %next.291
    li	a1, 8
.LBB3_4:                                # %next.291
    add	a1, a1, s5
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
    or	s8, a3, a1
    lbu	a1, 0(s8)
    lbu	s4, 5(a0)
    li	a0, 37
    sltiu	s10, s9, 2
    bne	a1, a0, .LBB3_7
# %bb.5:                                # %next.7.i
    lbu	a0, 3(s8)
    bnez	a0, .LBB3_7
# %bb.6:                                # %next.15.i
    lbu	a1, 2(s8)
    addi	a0, a1, -48
    li	a2, 7
    bgeu	a2, a0, .LBB3_34
.LBB3_7:                                # %bb.single_operand
    li	a0, 2
    bltu	s9, a0, .LBB3_11
# %bb.8:                                # %bb.single_operand
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(sparc_st)
    ld	a1, %pcrel_lo(.Lpcrel_hi48)(a0)
    j	.LBB3_12
.LBB3_9:                                # %bb.double_memory
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(sparc_ldd)
    ld	a1, %pcrel_lo(.Lpcrel_hi39)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB3_13
# %bb.10:
    li	s9, 0
    j	.LBB3_15
.LBB3_11:
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(sparc_ld)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
.LBB3_12:                               # %bb.single_operand
    mv	a0, s7
    call	asmx_streq
    bnez	a0, .LBB3_18
    j	.LBB3_70
.LBB3_13:                               # %next.269
    mv	s4, a0
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(sparc_std)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB3_70
# %bb.14:
    li	s9, 2
    mv	a0, s4
.LBB3_15:                               # %bb.direction.thread
    slli	s11, s3, 3
    addi	s6, s11, -8
    mv	a1, s6
    bnez	a0, .LBB3_17
# %bb.16:                               # %bb.direction.thread
    li	a1, 8
.LBB3_17:                               # %bb.direction.thread
    add	a1, a1, s5
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 3(a1)
    slli	a2, a2, 8
    lbu	a6, 5(a1)
    lbu	a7, 6(a1)
    lbu	t0, 7(a1)
    lbu	a1, 4(a1)
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a1, a6, a1
    or	a3, t0, a7
    snez	s10, a0
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a1, a1, 32
    or	s8, a1, a2
    li	s4, 64
.LBB3_18:                               # %bb.float_operand
    mv	a0, s8
    mv	a1, s4
    mv	a2, s0
    call	asmx_sparc_fp_register
    mv	s7, a0
    li	a0, -1
    beq	s7, a0, .LBB3_69
# %bb.19:                               # %next.333
    beqz	s10, .LBB3_21
# %bb.20:
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(sparc_float_memory_value)
    ld	s8, %pcrel_lo(.Lpcrel_hi49)(a0)
    li	s10, 1
    j	.LBB3_22
.LBB3_21:                               # %next.336
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(sparc_float_memory_value)
    ld	s8, %pcrel_lo(.Lpcrel_hi50)(a0)
    mv	a0, s1
    mv	a1, s0
    mv	a2, s7
    mv	a3, s4
    mv	a4, s8
    call	asmx_sparc_float_read
    mv	s1, a0
.LBB3_22:                               # %bb.operands
    bnez	s10, .LBB3_24
# %bb.23:                               # %bb.operands
    li	s11, 16
    li	a0, 24
    j	.LBB3_25
.LBB3_24:
    addi	s6, s11, -24
    addi	s11, s11, -16
    li	a0, 8
.LBB3_25:                               # %bb.operands
    add	s11, s11, s5
    lbu	a1, 1(s11)
    lbu	a2, 0(s11)
    lbu	a3, 5(s11)
    lbu	a4, 6(s11)
    lbu	a5, 7(s11)
    lbu	a6, 4(s11)
    lbu	a7, 2(s11)
    lbu	t0, 3(s11)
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
    bne	a1, a2, .LBB3_69
# %bb.26:                               # %next.369
    add	a0, a0, s5
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	t0, 3(a0)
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
    li	a2, 91
    bne	a1, a2, .LBB3_69
# %bb.27:                               # %next.378
    add	s5, s5, s6
    lbu	a1, 1(s5)
    lbu	a2, 0(s5)
    lbu	a3, 5(s5)
    lbu	a4, 6(s5)
    lbu	a5, 7(s5)
    lbu	a6, 4(s5)
    lbu	a7, 2(s5)
    lbu	t0, 3(s5)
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
    li	a2, 93
    bne	a1, a2, .LBB3_69
# %bb.28:                               # %next.387
    addi	a0, a0, 8
    addi	a1, s3, -5
    mv	a2, s2
    mv	a3, s0
    call	sparc_memory_address
    beqz	a0, .LBB3_70
# %bb.29:                               # %next.405
    andi	a1, s9, 2
    beqz	a1, .LBB3_32
# %bb.30:                               # %next.405
    li	a1, 8
    beq	s4, a1, .LBB3_32
# %bb.31:                               # %next.414
    mv	s2, a0
    mv	a0, s1
    mv	a1, s0
    mv	a2, s8
    mv	a3, s4
    call	asmx_native_byte_swap
.Lpcrel_hi51:
    auipc	a1, %got_pcrel_hi(sparc_endian_value)
    ld	s8, %pcrel_lo(.Lpcrel_hi51)(a1)
    mv	s1, a0
    mv	a0, s2
.LBB3_32:                               # %bb.emit
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	s4, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    srli	s2, s8, 8
    srli	s3, s8, 16
    srli	s5, s8, 24
    srli	s6, s8, 32
    mv	a1, s8
    srli	s8, s8, 40
    srli	s11, a1, 48
    srli	a3, a1, 56
    sb	s6, 12(s0)
    sb	s8, 13(s0)
    sb	s11, 14(s0)
    sb	a3, 15(s0)
    sd	a1, 16(sp)                      # 8-byte Folded Spill
    sb	a1, 8(s0)
    sb	s2, 9(s0)
    sb	s3, 10(s0)
    sb	s5, 11(s0)
    bnez	s10, .LBB3_45
# %bb.33:                               # %bb.emit
.Lpcrel_hi53:
    auipc	a1, %got_pcrel_hi(sparc_access_store)
    ld	a2, %pcrel_lo(.Lpcrel_hi53)(a1)
    j	.LBB3_46
.LBB3_34:                               # %next.21.i
    lbu	a2, 1(s8)
    zext.b	a2, a2
    li	a3, 107
    blt	a3, a2, .LBB3_40
# %bb.35:                               # %next.21.i
    li	a3, 103
    beq	a2, a3, .LBB3_54
# %bb.36:                               # %next.21.i
    li	a3, 105
    bne	a2, a3, .LBB3_7
# %bb.37:                               # %bb.incoming.i
    beqz	s2, .LBB3_7
# %bb.38:                               # %bb.incoming.i
    li	a2, 53
    bltu	a2, a1, .LBB3_7
# %bb.39:
.Lpcrel_hi43:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a1)
    j	.LBB3_66
.LBB3_40:                               # %next.21.i
    li	a3, 108
    beq	a2, a3, .LBB3_57
# %bb.41:                               # %next.21.i
    li	a3, 111
    bne	a2, a3, .LBB3_7
# %bb.42:                               # %bb.outgoing.i
    li	a2, 53
    bltu	a2, a1, .LBB3_7
# %bb.43:                               # %next.50.i
    beqz	s2, .LBB3_65
# %bb.44:                               # %next.50.i
.Lpcrel_hi46:
    auipc	a1, %got_pcrel_hi(sparc_window_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi46)(a1)
    j	.LBB3_66
.LBB3_45:
.Lpcrel_hi52:
    auipc	a1, %got_pcrel_hi(sparc_access_load)
    ld	a2, %pcrel_lo(.Lpcrel_hi52)(a1)
.LBB3_46:                               # %bb.emit
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    bnez	s10, .LBB3_48
# %bb.47:                               # %bb.emit
.Lpcrel_hi55:
    auipc	a1, %got_pcrel_hi(sparc_access_store_immediate)
    ld	a1, %pcrel_lo(.Lpcrel_hi55)(a1)
    j	.LBB3_49
.LBB3_48:
.Lpcrel_hi54:
    auipc	a1, %got_pcrel_hi(sparc_access_load_immediate)
    ld	a1, %pcrel_lo(.Lpcrel_hi54)(a1)
.LBB3_49:                               # %bb.emit
    li	a3, 2
    beq	a0, a3, .LBB3_51
# %bb.50:                               # %bb.emit
    mv	a1, a2
.LBB3_51:                               # %bb.emit
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    beqz	s10, .LBB3_74
# %bb.52:                               # %next.454
    li	a1, 8
    beq	s4, a1, .LBB3_59
# %bb.53:                               # %next.457
.Lpcrel_hi57:
    auipc	a1, %got_pcrel_hi(sparc_memory_value)
    ld	a2, %pcrel_lo(.Lpcrel_hi57)(a1)
    mv	a1, s0
    mv	a3, s4
    call	asmx_native_byte_swap
.Lpcrel_hi58:
    auipc	a1, %got_pcrel_hi(sparc_endian_value)
    ld	a4, %pcrel_lo(.Lpcrel_hi58)(a1)
    j	.LBB3_60
.LBB3_54:                               # %bb.global.i
    li	a1, 1
    beq	a0, a1, .LBB3_64
# %bb.55:                               # %bb.global.i
    bnez	a0, .LBB3_7
# %bb.56:                               # %bb.zero.i
.Lpcrel_hi42:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a0)
    j	.LBB3_67
.LBB3_57:                               # %bb.local.i
    beqz	s2, .LBB3_7
# %bb.58:
.Lpcrel_hi44:
    auipc	a1, %got_pcrel_hi(sparc_local)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a1)
    j	.LBB3_66
.LBB3_59:
.Lpcrel_hi56:
    auipc	a1, %got_pcrel_hi(sparc_memory_value)
    ld	a4, %pcrel_lo(.Lpcrel_hi56)(a1)
.LBB3_60:                               # %bb.extend
    li	a1, -1
    beq	s7, a1, .LBB3_62
# %bb.61:                               # %bb.result_float
    mv	a1, s0
    mv	a2, s7
    mv	a3, s4
    call	asmx_sparc_float_write
    j	.LBB3_74
.LBB3_62:                               # %next.471
    beqz	s9, .LBB3_72
# %bb.63:                               # %next.476
    li	a1, 64
    sub	a2, a1, s4
    srli	a3, a2, 8
    srli	a5, a2, 16
    srli	a6, a2, 24
    srli	a7, a2, 32
    srli	t0, a2, 40
    srli	t1, a2, 48
.Lpcrel_hi60:
    auipc	a1, %got_pcrel_hi(sparc_memory_extend)
    srli	t2, a2, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a1)
    sb	a7, 12(s0)
    sb	t0, 13(s0)
    sb	t1, 14(s0)
    sb	t2, 15(s0)
    sb	a2, 8(s0)
    sb	a3, 9(s0)
    sb	a5, 10(s0)
    sb	a6, 11(s0)
    j	.LBB3_73
.LBB3_64:
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a0)
    j	.LBB3_67
.LBB3_65:
.Lpcrel_hi45:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a1)
.LBB3_66:                               # %sparc_register.exit
    slli	a0, a0, 3
    add	a0, a0, a1
    mv	a1, a0
    beqz	a0, .LBB3_7
.LBB3_67:                               # %next.298
    li	a0, 1
    li	s7, -1
    bltu	a0, s9, .LBB3_71
# %bb.68:                               # %next.298
    mv	s8, a1
    lbu	a0, 0(a1)
    zext.b	a0, a0
    li	a1, 48
    bne	a0, a1, .LBB3_22
.LBB3_69:
    li	a0, 0
.LBB3_70:                               # %common.ret
    ld	ra, 120(sp)                     # 8-byte Folded Reload
    ld	s0, 112(sp)                     # 8-byte Folded Reload
    ld	s1, 104(sp)                     # 8-byte Folded Reload
    ld	s2, 96(sp)                      # 8-byte Folded Reload
    ld	s3, 88(sp)                      # 8-byte Folded Reload
    ld	s4, 80(sp)                      # 8-byte Folded Reload
    ld	s5, 72(sp)                      # 8-byte Folded Reload
    ld	s6, 64(sp)                      # 8-byte Folded Reload
    ld	s7, 56(sp)                      # 8-byte Folded Reload
    ld	s8, 48(sp)                      # 8-byte Folded Reload
    ld	s9, 40(sp)                      # 8-byte Folded Reload
    ld	s10, 32(sp)                     # 8-byte Folded Reload
    ld	s11, 24(sp)                     # 8-byte Folded Reload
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
    addi	sp, sp, 128
    .cfi_def_cfa_offset 0
    ret
.LBB3_71:
    .cfi_restore_state
    mv	s8, a1
    j	.LBB3_22
.LBB3_72:
.Lpcrel_hi59:
    auipc	a1, %got_pcrel_hi(sparc_memory_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a1)
.LBB3_73:                               # %bb.result
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    sb	a2, 0(s0)
    sb	s2, 1(s0)
    sb	s3, 2(s0)
    sb	s5, 3(s0)
    sb	s6, 4(s0)
    sb	s8, 5(s0)
    sb	s11, 6(s0)
    ld	a2, 8(sp)                       # 8-byte Folded Reload
    sb	a2, 7(s0)
    mv	a2, s0
    mv	a3, a4
    call	asmx_render
.LBB3_74:                               # %common.ret
    li	a0, 1
    j	.LBB3_70
.Lfunc_end3:
    .size	sparc_memory, .Lfunc_end3-sparc_memory
    .cfi_endproc
                                        # -- End function
    .globl	sparc_direct_call               # -- Begin function sparc_direct_call
    .p2align	1
    .type	sparc_direct_call,@function
sparc_direct_call:                      # @sparc_direct_call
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
    mv	s0, a1
    addi	a3, a3, -2
    snez	a1, a3
    seqz	a3, a5
    or	a1, a1, a3
    bnez	a1, .LBB4_3
# %bb.1:                                # %next.520
    mv	s3, a6
    mv	s5, a0
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a3, 13(a2)
    lbu	a5, 14(a2)
    lbu	a6, 15(a2)
    lbu	a7, 12(a2)
    lbu	t0, 10(a2)
    lbu	a2, 11(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a3, a7
    or	a3, a6, a5
    slli	t0, t0, 16
    slli	a2, a2, 24
    or	a2, a2, t0
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s2, a1, a0
    mv	a0, s2
    mv	a1, a4
    call	asmx_get_native_call_signature
    beqz	a0, .LBB4_4
# %bb.2:                                # %next.529
    mv	s1, a0
    lbu	a0, 9(a0)
    lbu	a1, 8(s1)
    lbu	a2, 13(s1)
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
    li	a1, 2
    bgeu	a1, a0, .LBB4_5
.LBB4_3:
    li	a0, 0
.LBB4_4:                                # %common.ret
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
.LBB4_5:                                # %next.535
    .cfi_restore_state
    li	a1, 16
    mv	a0, s1
    call	asmx_native_word_contract
    beqz	a0, .LBB4_4
# %bb.6:                                # %next.541
    lbu	a0, 17(s1)
    lbu	a1, 18(s1)
    lbu	a2, 19(s1)
    lbu	a3, 16(s1)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 20(s1)
    lbu	a5, 21(s1)
    lbu	a6, 22(s1)
    lbu	a7, 23(s1)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 1(s1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 0(s1)
    lbu	a5, 2(s1)
    lbu	a6, 3(s1)
    slli	a1, a1, 8
    lbu	a7, 4(s1)
    lbu	t0, 5(s1)
    lbu	t1, 6(s1)
    lbu	t2, 7(s1)
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a4, t0, a7
    or	a5, t2, t1
    or	a4, a4, a5
    slli	a2, a2, 32
    or	a1, a1, a3
    slli	a4, a4, 32
    or	s6, a2, a0
    or	s8, a4, a1
    snez	a0, s6
    snez	a1, s8
    and	a0, a0, a1
    andi	s7, s6, -2
    beqz	a0, .LBB4_11
# %bb.7:                                # %next.559.lr.ph
    li	s4, 0
    li	s9, 4
    mv	a0, s3
    j	.LBB4_9
.LBB4_8:                                # %bb.next_prepared
                                        #   in Loop: Header=BB4_9 Depth=1
    addi	s4, s4, 1
    beq	s8, s4, .LBB4_12
.LBB4_9:                                # %next.559
                                        # =>This Inner Loop Header: Depth=1
    add	a1, s1, s4
    lbu	a3, 24(a1)
    bltu	a3, s9, .LBB4_8
# %bb.10:                               # %next.568
                                        #   in Loop: Header=BB4_9 Depth=1
    mv	a1, s0
    mv	a2, s4
    call	asmx_sparc_fp_call_argument
    j	.LBB4_8
.LBB4_11:
    mv	a0, s3
.LBB4_12:                               # %bb.call_format
    li	a1, 4
    beq	s7, a1, .LBB4_14
# %bb.13:                               # %bb.call_format
.Lpcrel_hi62:
    auipc	a1, %got_pcrel_hi(sparc_call_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi62)(a1)
    li	a2, 6
    beq	s6, a2, .LBB4_15
    j	.LBB4_16
.LBB4_14:
.Lpcrel_hi61:
    auipc	a1, %got_pcrel_hi(sparc_call_float)
    ld	a1, %pcrel_lo(.Lpcrel_hi61)(a1)
    li	a2, 6
    bne	s6, a2, .LBB4_16
.LBB4_15:
.Lpcrel_hi63:
    auipc	a1, %got_pcrel_hi(sparc_call_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a1)
.LBB4_16:                               # %bb.call_format
    mv	a2, s0
    mv	a3, s2
    call	asmx_render
    beqz	s8, .LBB4_22
# %bb.17:                               # %next.605.lr.ph
    li	s2, 0
.Lpcrel_hi64:
    auipc	a1, %got_pcrel_hi(sparc_window_out)
.Lpcrel_hi65:
    auipc	a2, %got_pcrel_hi(sparc_call_argument)
    ld	s4, %pcrel_lo(.Lpcrel_hi64)(a1)
    ld	s3, %pcrel_lo(.Lpcrel_hi65)(a2)
    li	s9, 4
    j	.LBB4_19
.LBB4_18:                               # %bb.render_parameter
                                        #   in Loop: Header=BB4_19 Depth=1
    mv	a1, s3
    mv	a2, s0
    call	asmx_render
    addi	s2, s2, 1
    addi	s4, s4, 8
    beq	s8, s2, .LBB4_22
.LBB4_19:                               # %next.605
                                        # =>This Inner Loop Header: Depth=1
    mv	a3, s4
    beqz	s6, .LBB4_18
# %bb.20:                               # %next.607
                                        #   in Loop: Header=BB4_19 Depth=1
    add	a1, s1, s2
    lbu	a1, 24(a1)
    mv	a3, s4
    bltu	a1, s9, .LBB4_18
# %bb.21:                               # %bb.float_parameter
                                        #   in Loop: Header=BB4_19 Depth=1
    mv	s10, a0
    mv	a0, s2
    call	asmx_sparc_fp_call_name
    mv	a3, a0
    mv	a0, s10
    j	.LBB4_18
.LBB4_22:                               # %bb.clobbers
    addi	a1, s6, -7
    li	a2, -3
    bltu	a1, a2, .LBB4_24
# %bb.23:                               # %next.641
.Lpcrel_hi66:
    auipc	a1, %got_pcrel_hi(sparc_call_void_clobber)
    ld	a1, %pcrel_lo(.Lpcrel_hi66)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.LBB4_24:                               # %bb.finish
.Lpcrel_hi67:
    auipc	a1, %got_pcrel_hi(sparc_call_clobbers)
    ld	a1, %pcrel_lo(.Lpcrel_hi67)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a1, s0
    call	asmx_sparc_float_clobbers
    li	a1, 4
    bne	s7, a1, .LBB4_29
# %bb.25:                               # %next.666
    beq	s6, a1, .LBB4_27
# %bb.26:                               # %next.666
    li	a3, 64
    j	.LBB4_28
.LBB4_27:
    li	a3, 32
.LBB4_28:                               # %next.666
.Lpcrel_hi68:
    auipc	a1, %got_pcrel_hi(sparc_call_result)
    ld	a4, %pcrel_lo(.Lpcrel_hi68)(a1)
    mv	a1, s0
    li	a2, 0
    call	asmx_sparc_float_write
.LBB4_29:                               # %bb.saved
    sb	zero, 0(s5)
    li	a0, 6
    j	.LBB4_4
.Lfunc_end4:
    .size	sparc_direct_call, .Lfunc_end4-sparc_direct_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_metadata             # -- Begin function asmx_sparc_metadata
    .p2align	1
    .type	asmx_sparc_metadata,@function
asmx_sparc_metadata:                    # @asmx_sparc_metadata
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_remember_state
    mv	s0, a0
.Lpcrel_hi69:
    auipc	a0, %got_pcrel_hi(sparc_register_directive)
    ld	a1, %pcrel_lo(.Lpcrel_hi69)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB5_2
# %bb.1:                                # %bb.known
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB5_2:                                # %next.694
    .cfi_restore_state
.Lpcrel_hi70:
    auipc	a0, %got_pcrel_hi(sparc_window_directive)
    ld	a1, %pcrel_lo(.Lpcrel_hi70)(a0)
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    tail	asmx_streq
.Lfunc_end5:
    .size	asmx_sparc_metadata, .Lfunc_end5-asmx_sparc_metadata
    .cfi_endproc
                                        # -- End function
    .globl	sparc_stack_register            # -- Begin function sparc_stack_register
    .p2align	1
    .type	sparc_stack_register,@function
sparc_stack_register:                   # @sparc_stack_register
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_remember_state
    mv	s0, a0
.Lpcrel_hi71:
    auipc	a0, %got_pcrel_hi(sparc_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi71)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB6_2
# %bb.1:                                # %bb.known
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB6_2:                                # %next.711
    .cfi_restore_state
.Lpcrel_hi72:
    auipc	a0, %got_pcrel_hi(sparc_o6)
    ld	a1, %pcrel_lo(.Lpcrel_hi72)(a0)
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    tail	asmx_streq
.Lfunc_end6:
    .size	sparc_stack_register, .Lfunc_end6-sparc_stack_register
    .cfi_endproc
                                        # -- End function
    .globl	sparc_save_window               # -- Begin function sparc_save_window
    .p2align	1
    .type	sparc_save_window,@function
sparc_save_window:                      # @sparc_save_window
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
    addi	a4, a4, -6
    snez	a1, a4
    or	a1, a1, a5
    beqz	a1, .LBB7_3
.LBB7_1:
    li	a0, 0
.LBB7_2:                                # %common.ret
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
.LBB7_3:                                # %next.732
    .cfi_restore_state
    mv	s1, a2
    mv	s3, a0
    mv	s4, a3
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
    or	s2, a2, a0
.Lpcrel_hi73:
    auipc	a0, %got_pcrel_hi(sparc_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi73)(a0)
    mv	a0, s2
    call	asmx_streq
    bnez	a0, .LBB7_5
# %bb.4:                                # %sparc_stack_register.exit
.Lpcrel_hi74:
    auipc	a0, %got_pcrel_hi(sparc_o6)
    ld	a1, %pcrel_lo(.Lpcrel_hi74)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB7_2
.LBB7_5:                                # %next.739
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
    or	s2, a2, a0
.Lpcrel_hi75:
    auipc	a0, %got_pcrel_hi(sparc_sp)
    ld	a1, %pcrel_lo(.Lpcrel_hi75)(a0)
    mv	a0, s2
    call	asmx_streq
    bnez	a0, .LBB7_7
# %bb.6:                                # %sparc_stack_register.exit25
.Lpcrel_hi76:
    auipc	a0, %got_pcrel_hi(sparc_o6)
    ld	a1, %pcrel_lo(.Lpcrel_hi76)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB7_2
.LBB7_7:                                # %next.746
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
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB7_2
# %bb.8:                                # %next.755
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
    lui	a1, 1048575
    addi	a2, a0, 175
    addi	a1, a1, 175
    andi	a0, a0, 15
    sltu	a1, a2, a1
    or	a0, a0, a1
    bnez	a0, .LBB7_1
# %bb.9:                                # %next.771
    li	a0, 1
    sb	zero, 164(s4)
    sb	zero, 165(s4)
    sb	zero, 166(s4)
    sb	zero, 167(s4)
    sb	a0, 160(s4)
    sb	zero, 161(s4)
    sb	zero, 162(s4)
    sb	zero, 163(s4)
    sb	zero, 0(s3)
    j	.LBB7_2
.Lfunc_end7:
    .size	sparc_save_window, .Lfunc_end7-sparc_save_window
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_restore              # -- Begin function asmx_sparc_restore
    .p2align	1
    .type	asmx_sparc_restore,@function
asmx_sparc_restore:                     # @asmx_sparc_restore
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
    mv	s0, a4
    mv	s4, a3
    mv	s3, a2
    mv	s1, a1
    mv	s2, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
    or	a0, a0, a2
.Lpcrel_hi77:
    auipc	a1, %got_pcrel_hi(sparc_restore)
    ld	a1, %pcrel_lo(.Lpcrel_hi77)(a1)
    call	asmx_streq
    beqz	a0, .LBB8_37
# %bb.1:                                # %next.792
    li	a0, 1
    sb	zero, 0(s2)
    beq	s4, a0, .LBB8_4
# %bb.2:                                # %next.792
    li	a0, 6
    bne	s4, a0, .LBB8_36
# %bb.3:                                # %next.802
    lbu	a0, 41(s3)
    lbu	a1, 40(s3)
    lbu	a2, 45(s3)
    lbu	a3, 46(s3)
    lbu	a4, 47(s3)
    lbu	a5, 44(s3)
    lbu	a6, 42(s3)
    lbu	a7, 43(s3)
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
.Lpcrel_hi78:
    auipc	a0, %got_pcrel_hi(sparc_g0_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi78)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB8_5
.LBB8_4:                                # %bb.restored
    sb	zero, 164(s0)
    sb	zero, 165(s0)
    sb	zero, 166(s0)
    sb	zero, 167(s0)
    sb	zero, 160(s0)
    sb	zero, 161(s0)
    sb	zero, 162(s0)
    sb	zero, 163(s0)
    li	a0, 1
    j	.LBB8_37
.LBB8_5:                                # %next.812
.Lpcrel_hi79:
    auipc	a0, %got_pcrel_hi(sparc_o0)
    ld	a1, %pcrel_lo(.Lpcrel_hi79)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB8_37
# %bb.6:                                # %next.820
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
    or	s4, a2, a0
    lbu	a0, 0(s4)
    li	a1, 37
    bne	a0, a1, .LBB8_14
# %bb.7:                                # %next.7.i.i
    lbu	a0, 3(s4)
    bnez	a0, .LBB8_36
# %bb.8:                                # %next.15.i.i
    lbu	a2, 2(s4)
    addi	a1, a2, -48
    li	a0, 7
    bltu	a0, a1, .LBB8_36
# %bb.9:                                # %next.21.i.i
    lbu	a0, 1(s4)
    zext.b	a3, a0
    li	a4, 107
    li	a0, 0
    blt	a4, a3, .LBB8_27
# %bb.10:                               # %next.21.i.i
    li	a4, 103
    beq	a3, a4, .LBB8_31
# %bb.11:                               # %next.21.i.i
    li	a4, 105
    bne	a3, a4, .LBB8_37
# %bb.12:                               # %bb.incoming.i.i
    li	a0, 53
    bltu	a0, a2, .LBB8_36
# %bb.13:
.Lpcrel_hi83:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	s4, %pcrel_lo(.Lpcrel_hi83)(a0)
    j	.LBB8_35
.LBB8_14:                               # %next.71.i
    mv	a0, s4
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB8_37
# %bb.15:                               # %sparc_operand.exit
    beqz	s4, .LBB8_36
.LBB8_16:                               # %next.830
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 29(s3)
    lbu	a3, 30(s3)
    lbu	a4, 31(s3)
    lbu	a5, 28(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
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
    lbu	a0, 0(s3)
    li	a1, 37
    bne	a0, a1, .LBB8_24
# %bb.17:                               # %next.7.i.i35
    lbu	a0, 3(s3)
    bnez	a0, .LBB8_36
# %bb.18:                               # %next.15.i.i46
    lbu	a2, 2(s3)
    addi	a1, a2, -48
    li	a0, 7
    bltu	a0, a1, .LBB8_36
# %bb.19:                               # %next.21.i.i54
    lbu	a0, 1(s3)
    zext.b	a3, a0
    li	a4, 107
    li	a0, 0
    blt	a4, a3, .LBB8_38
# %bb.20:                               # %next.21.i.i54
    li	a4, 103
    beq	a3, a4, .LBB8_43
# %bb.21:                               # %next.21.i.i54
    li	a4, 105
    bne	a3, a4, .LBB8_37
# %bb.22:                               # %bb.incoming.i.i63
    li	a0, 53
    bltu	a0, a2, .LBB8_36
# %bb.23:
.Lpcrel_hi88:
    auipc	a0, %got_pcrel_hi(sparc_out)
    ld	s3, %pcrel_lo(.Lpcrel_hi88)(a0)
    j	.LBB8_47
.LBB8_24:                               # %next.71.i30
    mv	a0, s3
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB8_37
# %bb.25:                               # %sparc_operand.exit67
    beqz	s3, .LBB8_36
.LBB8_26:                               # %next.840
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 20(s1)
    sb	a4, 21(s1)
    sb	a5, 22(s1)
    sb	a6, 23(s1)
    sb	s4, 16(s1)
    sb	a0, 17(s1)
    sb	a1, 18(s1)
    sb	a2, 19(s1)
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a2, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    sb	a3, 28(s1)
    sb	a4, 29(s1)
    sb	a5, 30(s1)
    sb	a6, 31(s1)
    sb	s3, 24(s1)
    sb	a0, 25(s1)
    sb	a1, 26(s1)
    sb	a2, 27(s1)
.Lpcrel_hi90:
    auipc	a0, %got_pcrel_hi(sparc_restore_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi90)(a0)
    mv	a0, s2
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    j	.LBB8_4
.LBB8_27:                               # %next.21.i.i
    li	a4, 108
    beq	a3, a4, .LBB8_34
# %bb.28:                               # %next.21.i.i
    li	a4, 111
    bne	a3, a4, .LBB8_37
# %bb.29:                               # %bb.outgoing.i.i
    li	a0, 53
    bltu	a0, a2, .LBB8_36
# %bb.30:
.Lpcrel_hi84:
    auipc	a0, %got_pcrel_hi(sparc_window_out)
    ld	s4, %pcrel_lo(.Lpcrel_hi84)(a0)
    j	.LBB8_35
.LBB8_31:                               # %bb.global.i.i
    li	a0, 1
    beq	a1, a0, .LBB8_42
# %bb.32:                               # %bb.global.i.i
    bnez	a1, .LBB8_36
# %bb.33:                               # %bb.zero.i.i
.Lpcrel_hi82:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	s4, %pcrel_lo(.Lpcrel_hi82)(a0)
    j	.LBB8_16
.LBB8_34:
.Lpcrel_hi80:
    auipc	a0, %got_pcrel_hi(sparc_local)
    ld	s4, %pcrel_lo(.Lpcrel_hi80)(a0)
.LBB8_35:                               # %bb.selected.i.i
    slli	a1, a1, 3
    add	s4, s4, a1
    bnez	s4, .LBB8_16
.LBB8_36:
    li	a0, 0
.LBB8_37:                               # %common.ret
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
.LBB8_38:                               # %next.21.i.i54
    .cfi_restore_state
    li	a4, 108
    beq	a3, a4, .LBB8_46
# %bb.39:                               # %next.21.i.i54
    li	a4, 111
    bne	a3, a4, .LBB8_37
# %bb.40:                               # %bb.outgoing.i.i56
    li	a0, 53
    bltu	a0, a2, .LBB8_36
# %bb.41:
.Lpcrel_hi89:
    auipc	a0, %got_pcrel_hi(sparc_window_out)
    ld	s3, %pcrel_lo(.Lpcrel_hi89)(a0)
    j	.LBB8_47
.LBB8_42:
.Lpcrel_hi81:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	s4, %pcrel_lo(.Lpcrel_hi81)(a0)
    j	.LBB8_16
.LBB8_43:                               # %bb.global.i.i65
    li	a0, 1
    beq	a1, a0, .LBB8_48
# %bb.44:                               # %bb.global.i.i65
    bnez	a1, .LBB8_36
# %bb.45:                               # %bb.zero.i.i66
.Lpcrel_hi87:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	s3, %pcrel_lo(.Lpcrel_hi87)(a0)
    j	.LBB8_26
.LBB8_46:
.Lpcrel_hi85:
    auipc	a0, %got_pcrel_hi(sparc_local)
    ld	s3, %pcrel_lo(.Lpcrel_hi85)(a0)
.LBB8_47:                               # %bb.selected.i.i59
    slli	a1, a1, 3
    add	s3, s3, a1
    bnez	s3, .LBB8_26
    j	.LBB8_36
.LBB8_48:
.Lpcrel_hi86:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	s3, %pcrel_lo(.Lpcrel_hi86)(a0)
    j	.LBB8_26
.Lfunc_end8:
    .size	asmx_sparc_restore, .Lfunc_end8-asmx_sparc_restore
    .cfi_endproc
                                        # -- End function
    .globl	sparc_branch_operands           # -- Begin function sparc_branch_operands
    .p2align	1
    .type	sparc_branch_operands,@function
sparc_branch_operands:                  # @sparc_branch_operands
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
    mv	s0, a6
    mv	s5, a5
    mv	s6, a4
    mv	s4, a3
    mv	s3, a2
    mv	s1, a1
    mv	s2, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a3, 3(s3)
    slli	a0, a0, 8
    lbu	a4, 5(s3)
    lbu	a5, 6(s3)
    lbu	a6, 7(s3)
    lbu	a7, 4(s3)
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
    li	a2, 2
    or	s7, a1, a0
    bne	s4, a2, .LBB9_5
# %bb.1:                                # %bb.jump
.Lpcrel_hi116:
    auipc	a0, %got_pcrel_hi(sparc_ba)
    ld	a1, %pcrel_lo(.Lpcrel_hi116)(a0)
    mv	a0, s7
    call	asmx_streq
    bnez	a0, .LBB9_3
# %bb.2:                                # %next.1036
.Lpcrel_hi117:
    auipc	a0, %got_pcrel_hi(sparc_b)
    ld	a1, %pcrel_lo(.Lpcrel_hi117)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_5
.LBB9_3:                                # %bb.jump_target
    lbu	a0, 9(s3)
    lbu	a1, 13(s3)
    lbu	a2, 8(s3)
    lbu	a3, 10(s3)
    lbu	a4, 12(s3)
    lbu	a5, 14(s3)
    lbu	a6, 15(s3)
    lbu	a7, 11(s3)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi118:
    auipc	a4, %got_pcrel_hi(sparc_jump)
    slli	a7, a7, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi118)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    sb	zero, 0(s2)
    call	asmx_native_label
    beqz	a0, .LBB9_36
.LBB9_4:                                # %next.1054
    mv	a3, a0
    mv	a0, s0
    mv	a1, s3
    mv	a2, s1
    call	asmx_render
    li	a1, 5
    j	.LBB9_37
.LBB9_5:                                # %bb.conditional
.Lpcrel_hi91:
    auipc	a0, %got_pcrel_hi(sparc_branches)
    ld	a1, %pcrel_lo(.Lpcrel_hi91)(a0)
    li	a2, 17
    mv	a0, s7
    call	asmx_x86_find
    beqz	a0, .LBB9_36
# %bb.6:                                # %next.881
    lbu	s8, 16(a0)
    li	a1, 4
    bltu	s4, a1, .LBB9_11
# %bb.7:                                # %next.893
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 13(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 12(s3)
    lbu	a7, 10(s3)
    lbu	t0, 11(s3)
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
    bne	a1, a2, .LBB9_11
# %bb.8:                                # %next.901
    mv	s9, a0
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
    or	s7, a2, a0
.Lpcrel_hi92:
    auipc	a0, %got_pcrel_hi(sparc_taken)
    ld	a1, %pcrel_lo(.Lpcrel_hi92)(a0)
    mv	a0, s7
    call	asmx_streq
    bnez	a0, .LBB9_10
# %bb.9:                                # %next.911
.Lpcrel_hi93:
    auipc	a0, %got_pcrel_hi(sparc_not_taken)
    ld	a1, %pcrel_lo(.Lpcrel_hi93)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_36
.LBB9_10:                               # %bb.skip_hint
    addi	s3, s3, 16
    addi	s4, s4, -2
    mv	a0, s9
.LBB9_11:                               # %bb.compare_register
    andi	a1, s8, 2
    bnez	a1, .LBB9_16
# %bb.12:                               # %bb.compare_flags
    lbu	a1, 40(s6)
    beqz	a1, .LBB9_37
# %bb.13:                               # %next.943
    li	a1, 2
    bne	s4, a1, .LBB9_26
.LBB9_14:                               # %bb.narrow_compare
    mv	s5, a0
    andi	a1, s8, 1
    beqz	a1, .LBB9_29
# %bb.15:                               # %bb.narrow_compare
.Lpcrel_hi107:
    auipc	a0, %got_pcrel_hi(sparc_narrow_signed)
    ld	a1, %pcrel_lo(.Lpcrel_hi107)(a0)
    j	.LBB9_30
.LBB9_16:                               # %next.925
    li	a1, 4
    bne	s4, a1, .LBB9_36
# %bb.17:                               # %next.929
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 13(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 12(s3)
    lbu	a7, 10(s3)
    lbu	t0, 11(s3)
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
    li	a3, 37
    bne	a2, a3, .LBB9_36
# %bb.18:                               # %next.7.i
    lbu	a2, 3(a1)
    bnez	a2, .LBB9_36
# %bb.19:                               # %next.15.i
    lbu	a3, 2(a1)
    addi	a2, a3, -48
    li	a4, 7
    bltu	a4, a2, .LBB9_36
# %bb.20:                               # %next.21.i
    lbu	a1, 1(a1)
    zext.b	a4, a1
    li	a5, 107
    li	a1, 0
    blt	a5, a4, .LBB9_39
# %bb.21:                               # %next.21.i
    li	a5, 103
    beq	a4, a5, .LBB9_44
# %bb.22:                               # %next.21.i
    li	a5, 105
    bne	a4, a5, .LBB9_37
# %bb.23:                               # %bb.incoming.i
    li	a1, 0
    beqz	s5, .LBB9_37
# %bb.24:                               # %bb.incoming.i
    li	a4, 53
    bltu	a4, a3, .LBB9_37
# %bb.25:
.Lpcrel_hi97:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi97)(a1)
    j	.LBB9_51
.LBB9_26:                               # %next.949
    li	a1, 4
    bne	s4, a1, .LBB9_36
# %bb.27:                               # %next.953
    mv	s6, a0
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
    or	s5, a2, a0
.Lpcrel_hi102:
    auipc	a0, %got_pcrel_hi(sparc_xcc)
    ld	a1, %pcrel_lo(.Lpcrel_hi102)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB9_38
# %bb.28:
.Lpcrel_hi103:
    auipc	a0, %got_pcrel_hi(sparc_cmp_left)
.Lpcrel_hi104:
    auipc	a1, %got_pcrel_hi(sparc_cmp_right)
    ld	a2, %pcrel_lo(.Lpcrel_hi103)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi104)(a1)
    mv	a0, s6
    j	.LBB9_33
.LBB9_29:
.Lpcrel_hi106:
    auipc	a0, %got_pcrel_hi(sparc_narrow_unsigned)
    ld	a1, %pcrel_lo(.Lpcrel_hi106)(a0)
.LBB9_30:                               # %bb.narrow_compare
.Lpcrel_hi108:
    auipc	a0, %got_pcrel_hi(sparc_cmp_left)
    ld	a0, %pcrel_lo(.Lpcrel_hi108)(a0)
.Lpcrel_hi109:
    auipc	a2, %got_pcrel_hi(sparc_cmp_right)
    ld	a2, %pcrel_lo(.Lpcrel_hi109)(a2)
    srli	a3, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    srli	t1, a0, 56
    sb	a6, 20(s1)
    sb	a7, 21(s1)
    sb	t0, 22(s1)
    sb	t1, 23(s1)
    sb	a0, 16(s1)
    sb	a3, 17(s1)
    sb	a4, 18(s1)
    sb	a5, 19(s1)
    srli	a0, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 28(s1)
    sb	a6, 29(s1)
    sb	a7, 30(s1)
    sb	t0, 31(s1)
    sb	a2, 24(s1)
    sb	a0, 25(s1)
    sb	a3, 26(s1)
    sb	a4, 27(s1)
    mv	a0, s2
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a1, 2
    mv	s2, a0
    bne	s4, a1, .LBB9_32
# %bb.31:                               # %bb.default_target
.Lpcrel_hi112:
    auipc	a0, %got_pcrel_hi(sparc_narrow_left)
.Lpcrel_hi113:
    auipc	a1, %got_pcrel_hi(sparc_narrow_right)
    ld	a2, %pcrel_lo(.Lpcrel_hi112)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi113)(a1)
    addi	s3, s3, 8
    mv	a0, s5
    j	.LBB9_35
.LBB9_32:
.Lpcrel_hi110:
    auipc	a0, %got_pcrel_hi(sparc_narrow_left)
.Lpcrel_hi111:
    auipc	a1, %got_pcrel_hi(sparc_narrow_right)
    ld	a2, %pcrel_lo(.Lpcrel_hi110)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi111)(a1)
    mv	a0, s5
.LBB9_33:                               # %bb.explicit_target
    lbu	a3, 17(s3)
    lbu	a4, 16(s3)
    lbu	a5, 21(s3)
    lbu	a6, 22(s3)
    lbu	a7, 23(s3)
    lbu	t0, 20(s3)
    lbu	t1, 18(s3)
    lbu	t2, 19(s3)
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
    li	a4, 44
    bne	a3, a4, .LBB9_36
# %bb.34:                               # %next.1003
    addi	s3, s3, 24
.LBB9_35:                               # %bb.condition
    lbu	a3, 1(s3)
    lbu	a4, 2(s3)
    lbu	a5, 0(s3)
    lbu	a6, 3(s3)
    lbu	a7, 4(s3)
    lbu	t0, 5(s3)
    lbu	t1, 6(s3)
    lbu	t2, 7(s3)
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a6, a6, 24
    or	a3, a3, a5
    or	a4, a6, a4
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a5, t0, a7
    or	a6, t2, t1
    or	a3, a3, a4
    or	a4, a6, a5
    slli	a4, a4, 32
    addi	a0, a0, 8
    or	s3, a4, a3
    srli	a3, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    srli	t1, a0, 56
    sb	a6, 4(s1)
    sb	a7, 5(s1)
    sb	t0, 6(s1)
    sb	t1, 7(s1)
    sb	a0, 0(s1)
    sb	a3, 1(s1)
    sb	a4, 2(s1)
    sb	a5, 3(s1)
    srli	a0, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 20(s1)
    sb	a6, 21(s1)
    sb	a7, 22(s1)
    sb	t0, 23(s1)
    sb	a2, 16(s1)
    sb	a0, 17(s1)
    sb	a3, 18(s1)
    sb	a4, 19(s1)
    srli	a0, a1, 8
    srli	a2, a1, 16
    srli	a3, a1, 24
    srli	a4, a1, 32
    srli	a5, a1, 40
    srli	a6, a1, 48
    srli	a7, a1, 56
    sb	a4, 28(s1)
    sb	a5, 29(s1)
    sb	a6, 30(s1)
    sb	a7, 31(s1)
    sb	a1, 24(s1)
    sb	a0, 25(s1)
    sb	a2, 26(s1)
    sb	a3, 27(s1)
.Lpcrel_hi114:
    auipc	a0, %got_pcrel_hi(sparc_branch_condition)
    ld	a1, %pcrel_lo(.Lpcrel_hi114)(a0)
    mv	a0, s2
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    mv	a0, s3
.Lpcrel_hi115:
    auipc	a1, %got_pcrel_hi(sparc_branch)
    ld	s3, %pcrel_lo(.Lpcrel_hi115)(a1)
    call	asmx_native_label
    bnez	a0, .LBB9_4
.LBB9_36:
    li	a1, 0
.LBB9_37:                               # %common.ret
    mv	a0, a1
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
.LBB9_38:                               # %next.963
    .cfi_restore_state
.Lpcrel_hi105:
    auipc	a0, %got_pcrel_hi(sparc_icc)
    ld	a1, %pcrel_lo(.Lpcrel_hi105)(a0)
    mv	a0, s5
    call	asmx_streq
    mv	a1, a0
    mv	a0, s6
    bnez	a1, .LBB9_14
    j	.LBB9_37
.LBB9_39:                               # %next.21.i
    li	a5, 108
    beq	a4, a5, .LBB9_47
# %bb.40:                               # %next.21.i
    li	a5, 111
    bne	a4, a5, .LBB9_37
# %bb.41:                               # %bb.outgoing.i
    li	a1, 53
    bltu	a1, a3, .LBB9_36
# %bb.42:                               # %next.50.i
    beqz	s5, .LBB9_50
# %bb.43:                               # %next.50.i
.Lpcrel_hi100:
    auipc	a1, %got_pcrel_hi(sparc_window_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi100)(a1)
    j	.LBB9_51
.LBB9_44:                               # %bb.global.i
    li	a1, 1
    beq	a2, a1, .LBB9_49
# %bb.45:                               # %bb.global.i
    bnez	a2, .LBB9_36
# %bb.46:                               # %bb.zero.i
.Lpcrel_hi96:
    auipc	a1, %got_pcrel_hi(sparc_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi96)(a1)
    mv	a2, a1
    j	.LBB9_33
.LBB9_47:                               # %bb.local.i
    beqz	s5, .LBB9_36
# %bb.48:
.Lpcrel_hi98:
    auipc	a1, %got_pcrel_hi(sparc_local)
    ld	a1, %pcrel_lo(.Lpcrel_hi98)(a1)
    j	.LBB9_51
.LBB9_49:
.Lpcrel_hi94:
    auipc	a1, %got_pcrel_hi(sparc_g1)
.Lpcrel_hi95:
    auipc	a3, %got_pcrel_hi(sparc_zero)
    ld	a2, %pcrel_lo(.Lpcrel_hi94)(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi95)(a3)
    j	.LBB9_33
.LBB9_50:
.Lpcrel_hi99:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi99)(a1)
.LBB9_51:                               # %sparc_register.exit
    slli	a2, a2, 3
    add	a2, a2, a1
    beqz	a2, .LBB9_36
# %bb.52:
.Lpcrel_hi101:
    auipc	a1, %got_pcrel_hi(sparc_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi101)(a1)
    j	.LBB9_33
.Lfunc_end9:
    .size	sparc_branch_operands, .Lfunc_end9-sparc_branch_operands
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_sparc                # -- Begin function asmx_lower_sparc
    .p2align	1
    .type	asmx_lower_sparc,@function
asmx_lower_sparc:                       # @asmx_lower_sparc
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
    mv	s4, a4
    mv	s5, a3
    mv	s2, a2
    mv	s0, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 2(a2)
    lbu	a2, 3(a2)
    lbu	a3, 0(s2)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 4(s2)
    lbu	a7, 5(s2)
    lbu	t0, 6(s2)
    lbu	t1, 7(s2)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a7, a7, 8
    lbu	a1, 161(s4)
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, a4
    or	a3, t1, t0
    lbu	a4, 160(s4)
    lbu	a7, 162(s4)
    lbu	t0, 163(s4)
    slli	a1, a1, 8
    lbu	t1, 164(s4)
    lbu	t2, 165(s4)
    lbu	t3, 166(s4)
    lbu	t4, 167(s4)
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	a4, t2, t1
    or	a7, t4, t3
    or	a4, a7, a4
    slli	a2, a2, 32
    or	a1, a1, a3
    slli	a4, a4, 32
    or	s6, a2, a0
    or	s3, a4, a1
    beqz	a5, .LBB10_11
.LBB10_1:                               # %bb.ordinary
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s5
    call	asmx_lower_sparc_float
    bnez	a0, .LBB10_30
# %bb.2:                                # %next.1197
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s5
    mv	a4, s3
    call	sparc_memory
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB10_30
# %bb.3:                                # %next.1210
    li	a0, 6
    bltu	a0, s5, .LBB10_29
# %bb.4:                                # %next.1210
    li	a0, 84
    srl	a0, a0, s5
    andi	a0, a0, 1
    beqz	a0, .LBB10_29
# %bb.5:                                # %next.1224
    li	a0, 4
    bne	s5, a0, .LBB10_19
# %bb.6:                                # %next.1226
.Lpcrel_hi123:
    auipc	a0, %got_pcrel_hi(sparc_cmp)
    ld	a1, %pcrel_lo(.Lpcrel_hi123)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_19
# %bb.7:                                # %bb.capture_compare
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
    bne	a0, a1, .LBB10_29
# %bb.8:                                # %next.1448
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
    mv	a1, s3
    mv	a2, s0
    call	sparc_operand
    beqz	a0, .LBB10_29
# %bb.9:                                # %next.1459
    mv	s5, a0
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
    mv	a1, s3
    mv	a2, s0
    call	sparc_operand
    beqz	a0, .LBB10_29
# %bb.10:                               # %next.1470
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
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	a0, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
.Lpcrel_hi141:
    auipc	a0, %got_pcrel_hi(sparc_cmp_capture)
    ld	a1, %pcrel_lo(.Lpcrel_hi141)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    sb	a0, 40(s4)
    j	.LBB10_30
.LBB10_11:                              # %next.1078
    mv	s7, a6
.Lpcrel_hi119:
    auipc	a0, %got_pcrel_hi(sparc_save)
    ld	a1, %pcrel_lo(.Lpcrel_hi119)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_13
# %bb.12:                               # %bb.save
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s4
    mv	a4, s5
    mv	a5, s3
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
    tail	sparc_save_window
.LBB10_13:                              # %next.1086
    .cfi_restore_state
    .cfi_remember_state
    li	a0, 1
    bne	s5, a0, .LBB10_17
# %bb.14:                               # %next.1090
.Lpcrel_hi120:
    auipc	a0, %got_pcrel_hi(sparc_retl)
    ld	a1, %pcrel_lo(.Lpcrel_hi120)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_28
# %bb.15:                               # %bb.leaf_return
    bnez	s3, .LBB10_29
# %bb.16:
    li	a0, 3
    j	.LBB10_30
.LBB10_17:                              # %bb.branch
.Lpcrel_hi122:
    auipc	a0, %got_pcrel_hi(sparc_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi122)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_31
# %bb.18:                               # %bb.direct_call
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s5
    mv	a4, s4
    mv	a5, s3
    mv	a6, s7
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
    tail	sparc_direct_call
.LBB10_19:                              # %bb.result_operand
    .cfi_restore_state
    .cfi_remember_state
    slli	a0, s5, 3
    add	a0, a0, s2
    lbu	a1, -7(a0)
    lbu	a2, -8(a0)
    lbu	a3, -3(a0)
    lbu	a4, -2(a0)
    lbu	a5, -1(a0)
    lbu	a6, -4(a0)
    lbu	a7, -6(a0)
    lbu	a0, -5(a0)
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
    or	a2, a2, a0
    lbu	a0, 0(a2)
    li	a1, 37
    bne	a0, a1, .LBB10_29
# %bb.20:                               # %next.7.i
    lbu	a0, 3(a2)
    bnez	a0, .LBB10_29
# %bb.21:                               # %next.15.i
    lbu	a1, 2(a2)
    addi	a0, a1, -48
    li	a3, 7
    bltu	a3, a0, .LBB10_29
# %bb.22:                               # %next.21.i
    lbu	a2, 1(a2)
    zext.b	a2, a2
    li	a3, 107
    blt	a3, a2, .LBB10_35
# %bb.23:                               # %next.21.i
    li	a3, 103
    beq	a2, a3, .LBB10_40
# %bb.24:                               # %next.21.i
    li	a3, 105
    bne	a2, a3, .LBB10_29
# %bb.25:                               # %bb.incoming.i
    beqz	s3, .LBB10_29
# %bb.26:                               # %bb.incoming.i
    li	a2, 53
    bltu	a2, a1, .LBB10_29
# %bb.27:
.Lpcrel_hi126:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	s4, %pcrel_lo(.Lpcrel_hi126)(a1)
    j	.LBB10_47
.LBB10_28:                              # %next.1098
.Lpcrel_hi121:
    auipc	a0, %got_pcrel_hi(sparc_ret)
    ld	a1, %pcrel_lo(.Lpcrel_hi121)(a0)
    mv	a0, s6
    call	asmx_streq
    seqz	a1, s3
    seqz	a0, a0
    or	a0, a0, a1
    beqz	a0, .LBB10_34
.LBB10_29:                              # %bb.invalid
    li	a0, 0
.LBB10_30:                              # %common.ret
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
.LBB10_31:                              # %next.1135
    .cfi_restore_state
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s5
    mv	a4, s7
    call	asmx_sparc_float_branch
    bnez	a0, .LBB10_30
# %bb.32:                               # %next.1148
    mv	a0, s1
    mv	a1, s0
    mv	a2, s2
    mv	a3, s5
    mv	a4, s4
    mv	a5, s3
    mv	a6, s7
    call	sparc_branch_operands
    bnez	a0, .LBB10_30
# %bb.33:                               # %next.1165
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    lbu	a2, 5(s2)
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
    or	s6, a2, a0
    j	.LBB10_1
.LBB10_34:
    li	a0, 4
    j	.LBB10_30
.LBB10_35:                              # %next.21.i
    li	a3, 108
    beq	a2, a3, .LBB10_43
# %bb.36:                               # %next.21.i
    li	a3, 111
    bne	a2, a3, .LBB10_29
# %bb.37:                               # %bb.outgoing.i
    li	a2, 53
    bltu	a2, a1, .LBB10_29
# %bb.38:                               # %next.50.i
    beqz	s3, .LBB10_46
# %bb.39:                               # %next.50.i
.Lpcrel_hi129:
    auipc	a1, %got_pcrel_hi(sparc_window_out)
    ld	s4, %pcrel_lo(.Lpcrel_hi129)(a1)
    j	.LBB10_47
.LBB10_40:                              # %bb.global.i
    li	a1, 1
    beq	a0, a1, .LBB10_45
# %bb.41:                               # %bb.global.i
    bnez	a0, .LBB10_29
# %bb.42:                               # %bb.zero.i
.Lpcrel_hi125:
    auipc	a0, %got_pcrel_hi(sparc_zero)
    ld	s4, %pcrel_lo(.Lpcrel_hi125)(a0)
    j	.LBB10_48
.LBB10_43:                              # %bb.local.i
    beqz	s3, .LBB10_29
# %bb.44:
.Lpcrel_hi127:
    auipc	a1, %got_pcrel_hi(sparc_local)
    ld	s4, %pcrel_lo(.Lpcrel_hi127)(a1)
    j	.LBB10_47
.LBB10_45:
.Lpcrel_hi124:
    auipc	a0, %got_pcrel_hi(sparc_g1)
    ld	s4, %pcrel_lo(.Lpcrel_hi124)(a0)
    j	.LBB10_48
.LBB10_46:
.Lpcrel_hi128:
    auipc	a1, %got_pcrel_hi(sparc_out)
    ld	s4, %pcrel_lo(.Lpcrel_hi128)(a1)
.LBB10_47:                              # %sparc_register.exit
    slli	a0, a0, 3
    add	s4, s4, a0
    beqz	s4, .LBB10_29
.LBB10_48:                              # %next.1248
    lbu	s7, 0(s4)
    li	a0, 2
    bne	s5, a0, .LBB10_53
# %bb.49:                               # %bb.clear
.Lpcrel_hi135:
    auipc	a0, %got_pcrel_hi(sparc_clr)
    ld	a1, %pcrel_lo(.Lpcrel_hi135)(a0)
    mv	a0, s6
    call	asmx_streq
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB10_29
# %bb.50:
.Lpcrel_hi136:
    auipc	a1, %got_pcrel_hi(sparc_zero)
    ld	a2, %pcrel_lo(.Lpcrel_hi136)(a1)
.LBB10_51:                              # %bb.move
    zext.b	a1, s7
    li	a3, 48
    bne	a1, a3, .LBB10_59
.LBB10_52:                              # %bb.skip
    sb	zero, 0(s1)
    j	.LBB10_30
.LBB10_53:                              # %next.1254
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
    bne	a0, a1, .LBB10_29
# %bb.54:                               # %next.1262
    li	a0, 4
    bne	s5, a0, .LBB10_62
# %bb.55:                               # %bb.two_operands
.Lpcrel_hi137:
    auipc	a0, %got_pcrel_hi(sparc_sethi)
    ld	a1, %pcrel_lo(.Lpcrel_hi137)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_70
# %bb.56:                               # %bb.sethi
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
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB10_29
# %bb.57:                               # %next.1415
    zext.b	a0, s7
    li	a1, 48
    bne	a0, a1, .LBB10_72
# %bb.58:
    li	a0, 1
    sb	zero, 0(s1)
    j	.LBB10_30
.LBB10_59:                              # %next.1390
.Lpcrel_hi139:
    auipc	a0, %got_pcrel_hi(sparc_unary)
    ld	a1, %pcrel_lo(.Lpcrel_hi139)(a0)
    addi	a3, s0, 8
    li	a0, 16
    mv	s5, s4
    mv	s4, a2
.LBB10_60:                              # %bb.emit
    srli	a2, s5, 8
    srli	a4, s5, 16
    srli	a5, s5, 24
    srli	a6, s5, 32
    srli	a7, s5, 40
    srli	t0, s5, 48
    srli	t1, s5, 56
    sb	a6, 4(a3)
    sb	a7, 5(a3)
    sb	t0, 6(a3)
    sb	t1, 7(a3)
    sb	s5, 0(a3)
    sb	a2, 1(a3)
    sb	a4, 2(a3)
    sb	a5, 3(a3)
    add	a0, a0, s0
    srli	a2, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
    srli	t0, s4, 56
    sb	a5, 4(a0)
    sb	a6, 5(a0)
    sb	a7, 6(a0)
    sb	t0, 7(a0)
    sb	s4, 0(a0)
    sb	a2, 1(a0)
    sb	a3, 2(a0)
    sb	a4, 3(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
.LBB10_61:                              # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB10_30
.LBB10_62:                              # %next.1264
.Lpcrel_hi130:
    auipc	a0, %got_pcrel_hi(sparc_operations)
    ld	a1, %pcrel_lo(.Lpcrel_hi130)(a0)
    li	a2, 17
    mv	a0, s6
    call	asmx_x86_find
    beqz	a0, .LBB10_29
# %bb.63:                               # %next.1273
    mv	s5, a0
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
    bne	a0, a1, .LBB10_29
# %bb.64:                               # %next.1281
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
    mv	a1, s3
    mv	a2, s0
    call	sparc_operand
    beqz	a0, .LBB10_29
# %bb.65:                               # %next.1292
    mv	s6, a0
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
    mv	a1, s3
    mv	a2, s0
    call	sparc_operand
    beqz	a0, .LBB10_29
# %bb.66:                               # %next.1303
    srli	a1, s6, 8
    srli	a2, s6, 16
    srli	a3, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a6, s6, 48
    srli	a7, s6, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s6, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	a0, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
    lbu	a0, 16(s5)
    beqz	a0, .LBB10_74
# %bb.67:                               # %next.1303
    li	a1, 2
    bne	a0, a1, .LBB10_73
# %bb.68:                               # %bb.divide
    zext.b	s2, s7
.Lpcrel_hi133:
    auipc	a0, %got_pcrel_hi(sparc_div_guard)
    ld	a1, %pcrel_lo(.Lpcrel_hi133)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 48
    bne	s2, a1, .LBB10_75
# %bb.69:
    li	a0, 1
    j	.LBB10_30
.LBB10_70:                              # %next.1369
.Lpcrel_hi138:
    auipc	a0, %got_pcrel_hi(sparc_mov)
    ld	a1, %pcrel_lo(.Lpcrel_hi138)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_29
# %bb.71:                               # %next.1377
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
    mv	a1, s3
    mv	a2, s0
    call	sparc_operand
    mv	a2, a0
    li	a0, 1
    bnez	a2, .LBB10_51
    j	.LBB10_29
.LBB10_72:                              # %next.1417
    lbu	a0, 1(s0)
    lbu	a1, 2(s0)
    lbu	a2, 0(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    or	a1, a1, a0
    or	a0, a0, a2
    slli	a2, a2, 2
    srli	a0, a0, 6
    srli	a1, a1, 14
    sb	zero, 0(s0)
    sb	a2, 1(s0)
    sb	a0, 2(s0)
    sb	a1, 3(s0)
.Lpcrel_hi140:
    auipc	a0, %got_pcrel_hi(sparc_high_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi140)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s4
    j	.LBB10_61
.LBB10_73:                              # %next.1317
.Lpcrel_hi131:
    auipc	a0, %got_pcrel_hi(sparc_negate_rhs)
    ld	a1, %pcrel_lo(.Lpcrel_hi131)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	s1, a0
.Lpcrel_hi132:
    auipc	a0, %got_pcrel_hi(sparc_inverted)
    ld	a0, %pcrel_lo(.Lpcrel_hi132)(a0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	a0, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
.LBB10_74:                              # %bb.binary
    zext.b	a1, s7
    li	a2, 48
    li	a0, 1
    beq	a1, a2, .LBB10_52
    j	.LBB10_76
.LBB10_75:
    mv	s1, a0
.LBB10_76:                              # %next.1343
.Lpcrel_hi134:
    auipc	a0, %got_pcrel_hi(sparc_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi134)(a0)
    addi	s5, s5, 8
    li	a0, 8
    mv	a3, s0
    j	.LBB10_60
.Lfunc_end10:
    .size	asmx_lower_sparc, .Lfunc_end10-asmx_lower_sparc
    .cfi_endproc
                                        # -- End function
    .type	sparc_operations,@object        # @sparc_operations
    .section	.rodata,"a",@progbits
    .globl	sparc_operations
sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"
    .size	sparc_operations, 290

    .type	sparc_out,@object               # @sparc_out
    .globl	sparc_out
sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"
    .size	sparc_out, 64

    .type	sparc_window_out,@object        # @sparc_window_out
    .globl	sparc_window_out
sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"
    .size	sparc_window_out, 64

    .type	sparc_local,@object             # @sparc_local
    .globl	sparc_local
sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"
    .size	sparc_local, 64

    .type	sparc_g1,@object                # @sparc_g1
    .globl	sparc_g1
sparc_g1:
    .asciz	"g1"
    .size	sparc_g1, 3

    .type	sparc_zero,@object              # @sparc_zero
    .globl	sparc_zero
sparc_zero:
    .asciz	"0"
    .size	sparc_zero, 2

    .type	sparc_sp,@object                # @sparc_sp
    .globl	sparc_sp
sparc_sp:
    .asciz	"%sp"
    .size	sparc_sp, 4

    .type	sparc_o6,@object                # @sparc_o6
    .globl	sparc_o6
sparc_o6:
    .asciz	"%o6"
    .size	sparc_o6, 4

    .type	sparc_o0,@object                # @sparc_o0
    .globl	sparc_o0
sparc_o0:
    .asciz	"%o0"
    .size	sparc_o0, 4

    .type	sparc_g0_name,@object           # @sparc_g0_name
    .globl	sparc_g0_name
sparc_g0_name:
    .asciz	"%g0"
    .size	sparc_g0_name, 4

    .type	sparc_save,@object              # @sparc_save
    .globl	sparc_save
sparc_save:
    .asciz	"save"
    .size	sparc_save, 5

    .type	sparc_restore,@object           # @sparc_restore
    .globl	sparc_restore
sparc_restore:
    .asciz	"restore"
    .size	sparc_restore, 8

    .type	sparc_retl,@object              # @sparc_retl
    .globl	sparc_retl
sparc_retl:
    .asciz	"retl"
    .size	sparc_retl, 5

    .type	sparc_ret,@object               # @sparc_ret
    .globl	sparc_ret
sparc_ret:
    .asciz	"ret"
    .size	sparc_ret, 4

    .type	sparc_mov,@object               # @sparc_mov
    .globl	sparc_mov
sparc_mov:
    .asciz	"mov"
    .size	sparc_mov, 4

    .type	sparc_clr,@object               # @sparc_clr
    .globl	sparc_clr
sparc_clr:
    .asciz	"clr"
    .size	sparc_clr, 4

    .type	sparc_sethi,@object             # @sparc_sethi
    .globl	sparc_sethi
sparc_sethi:
    .asciz	"sethi"
    .size	sparc_sethi, 6

    .type	sparc_register_directive,@object # @sparc_register_directive
    .globl	sparc_register_directive
sparc_register_directive:
    .asciz	".register"
    .size	sparc_register_directive, 10

    .type	sparc_window_directive,@object  # @sparc_window_directive
    .globl	sparc_window_directive
sparc_window_directive:
    .asciz	".cfi_window_save"
    .size	sparc_window_directive, 17

    .type	sparc_binary,@object            # @sparc_binary
    .globl	sparc_binary
sparc_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	sparc_binary, 19

    .type	sparc_unary,@object             # @sparc_unary
    .globl	sparc_unary
sparc_unary:
    .asciz	"    mov #b, #c\n"
    .size	sparc_unary, 16

    .type	sparc_high_value,@object        # @sparc_high_value
    .globl	sparc_high_value
sparc_high_value:
    .asciz	"    mov #s, #0\n"
    .size	sparc_high_value, 16

    .type	sparc_negate_rhs,@object        # @sparc_negate_rhs
    .globl	sparc_negate_rhs
sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"
    .size	sparc_negate_rhs, 34

    .type	sparc_inverted,@object          # @sparc_inverted
    .globl	sparc_inverted
sparc_inverted:
    .asciz	"__asmx_sparc_not"
    .size	sparc_inverted, 17

    .type	sparc_div_guard,@object         # @sparc_div_guard
    .globl	sparc_div_guard
sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"
    .size	sparc_div_guard, 77

    .type	sparc_restore_add,@object       # @sparc_restore_add
    .globl	sparc_restore_add
sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"
    .size	sparc_restore_add, 20

    .type	sparc_cmp,@object               # @sparc_cmp
    .globl	sparc_cmp
sparc_cmp:
    .asciz	"cmp"
    .size	sparc_cmp, 4

    .type	sparc_icc,@object               # @sparc_icc
    .globl	sparc_icc
sparc_icc:
    .asciz	"%icc"
    .size	sparc_icc, 5

    .type	sparc_xcc,@object               # @sparc_xcc
    .globl	sparc_xcc
sparc_xcc:
    .asciz	"%xcc"
    .size	sparc_xcc, 5

    .type	sparc_ba,@object                # @sparc_ba
    .globl	sparc_ba
sparc_ba:
    .asciz	"ba"
    .size	sparc_ba, 3

    .type	sparc_b,@object                 # @sparc_b
    .globl	sparc_b
sparc_b:
    .asciz	"b"
    .size	sparc_b, 2

    .type	sparc_taken,@object             # @sparc_taken
    .globl	sparc_taken
sparc_taken:
    .asciz	"pt"
    .size	sparc_taken, 3

    .type	sparc_not_taken,@object         # @sparc_not_taken
    .globl	sparc_not_taken
sparc_not_taken:
    .asciz	"pn"
    .size	sparc_not_taken, 3

    .type	sparc_cmp_left,@object          # @sparc_cmp_left
    .globl	sparc_cmp_left
sparc_cmp_left:
    .asciz	"__asmx_sparc_left"
    .size	sparc_cmp_left, 18

    .type	sparc_cmp_right,@object         # @sparc_cmp_right
    .globl	sparc_cmp_right
sparc_cmp_right:
    .asciz	"__asmx_sparc_right"
    .size	sparc_cmp_right, 19

    .type	sparc_cmp_capture,@object       # @sparc_cmp_capture
    .globl	sparc_cmp_capture
sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"
    .size	sparc_cmp_capture, 62

    .type	sparc_narrow_signed,@object     # @sparc_narrow_signed
    .globl	sparc_narrow_signed
sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_signed, 67

    .type	sparc_narrow_unsigned,@object   # @sparc_narrow_unsigned
    .globl	sparc_narrow_unsigned
sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_unsigned, 65

    .type	sparc_narrow_left,@object       # @sparc_narrow_left
    .globl	sparc_narrow_left
sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"
    .size	sparc_narrow_left, 18

    .type	sparc_narrow_right,@object      # @sparc_narrow_right
    .globl	sparc_narrow_right
sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"
    .size	sparc_narrow_right, 18

    .type	sparc_branch_condition,@object  # @sparc_branch_condition
    .globl	sparc_branch_condition
sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"
    .size	sparc_branch_condition, 36

    .type	sparc_branch,@object            # @sparc_branch
    .globl	sparc_branch
sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"
    .size	sparc_branch, 40

    .type	sparc_jump,@object              # @sparc_jump
    .globl	sparc_jump
sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_jump, 20

    .type	sparc_branches,@object          # @sparc_branches
    .globl	sparc_branches
sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"
    .size	sparc_branches, 341

    .type	sparc_memory_ops,@object        # @sparc_memory_ops
    .globl	sparc_memory_ops
sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"
    .size	sparc_memory_ops, 92

    .type	sparc_access_load,@object       # @sparc_access_load
    .globl	sparc_access_load
sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"
    .size	sparc_access_load, 40

    .type	sparc_access_store,@object      # @sparc_access_store
    .globl	sparc_access_store
sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"
    .size	sparc_access_store, 24

    .type	sparc_access_load_immediate,@object # @sparc_access_load_immediate
    .globl	sparc_access_load_immediate
sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"
    .size	sparc_access_load_immediate, 40

    .type	sparc_access_store_immediate,@object # @sparc_access_store_immediate
    .globl	sparc_access_store_immediate
sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"
    .size	sparc_access_store_immediate, 24

    .type	sparc_memory_value,@object      # @sparc_memory_value
    .globl	sparc_memory_value
sparc_memory_value:
    .asciz	"__asmx_sparc_memory"
    .size	sparc_memory_value, 20

    .type	sparc_endian_value,@object      # @sparc_endian_value
    .globl	sparc_endian_value
sparc_endian_value:
    .asciz	"__asmx_endian_value"
    .size	sparc_endian_value, 20

    .type	sparc_memory_extend,@object     # @sparc_memory_extend
    .globl	sparc_memory_extend
sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"
    .size	sparc_memory_extend, 40

    .type	sparc_memory_move,@object       # @sparc_memory_move
    .globl	sparc_memory_move
sparc_memory_move:
    .asciz	"    mov #a, #s\n"
    .size	sparc_memory_move, 16

    .type	sparc_float_memory_value,@object # @sparc_float_memory_value
    .globl	sparc_float_memory_value
sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"
    .size	sparc_float_memory_value, 23

    .type	sparc_ld,@object                # @sparc_ld
    .globl	sparc_ld
sparc_ld:
    .asciz	"ld"
    .size	sparc_ld, 3

    .type	sparc_ldd,@object               # @sparc_ldd
    .globl	sparc_ldd
sparc_ldd:
    .asciz	"ldd"
    .size	sparc_ldd, 4

    .type	sparc_st,@object                # @sparc_st
    .globl	sparc_st
sparc_st:
    .asciz	"st"
    .size	sparc_st, 3

    .type	sparc_std,@object               # @sparc_std
    .globl	sparc_std
sparc_std:
    .asciz	"std"
    .size	sparc_std, 4

    .type	sparc_call,@object              # @sparc_call
    .globl	sparc_call
sparc_call:
    .asciz	"call"
    .size	sparc_call, 5

    .type	sparc_call_value,@object        # @sparc_call_value
    .globl	sparc_call_value
sparc_call_value:
    .asciz	"    call out0, #s"
    .size	sparc_call_value, 18

    .type	sparc_call_void,@object         # @sparc_call_void
    .globl	sparc_call_void
sparc_call_void:
    .asciz	"    call_void #s"
    .size	sparc_call_void, 17

    .type	sparc_call_float,@object        # @sparc_call_float
    .globl	sparc_call_float
sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"
    .size	sparc_call_float, 37

    .type	sparc_call_result,@object       # @sparc_call_result
    .globl	sparc_call_result
sparc_call_result:
    .asciz	"__asmx_sparc_call_value"
    .size	sparc_call_result, 24

    .type	sparc_call_argument,@object     # @sparc_call_argument
    .globl	sparc_call_argument
sparc_call_argument:
    .asciz	", #s"
    .size	sparc_call_argument, 5

    .type	sparc_call_void_clobber,@object # @sparc_call_void_clobber
    .globl	sparc_call_void_clobber
sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"
    .size	sparc_call_void_clobber, 21

    .type	sparc_call_clobbers,@object     # @sparc_call_clobbers
    .globl	sparc_call_clobbers
sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"
    .size	sparc_call_clobbers, 120

    .section	".note.GNU-stack","",@progbits
