    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_clear_reservation          # -- Begin function asmx_clear_reservation
    .p2align	1
    .type	asmx_clear_reservation,@function
asmx_clear_reservation:                 # @asmx_clear_reservation
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    mv	s0, a0
    lbu	a0, 81(a0)
    lbu	a1, 80(s0)
    lbu	a2, 85(s0)
    lbu	a3, 86(s0)
    lbu	a4, 87(s0)
    lbu	a5, 84(s0)
    lbu	a6, 82(s0)
    lbu	a7, 83(s0)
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
    call	free
    sb	zero, 84(s0)
    sb	zero, 85(s0)
    sb	zero, 86(s0)
    sb	zero, 87(s0)
    sb	zero, 80(s0)
    sb	zero, 81(s0)
    sb	zero, 82(s0)
    sb	zero, 83(s0)
    sb	zero, 92(s0)
    sb	zero, 93(s0)
    sb	zero, 94(s0)
    sb	zero, 95(s0)
    sb	zero, 88(s0)
    sb	zero, 89(s0)
    sb	zero, 90(s0)
    sb	zero, 91(s0)
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end0:
    .size	asmx_clear_reservation, .Lfunc_end0-asmx_clear_reservation
                                        # -- End function
    .globl	asmx_reservation_label          # -- Begin function asmx_reservation_label
    .p2align	1
    .type	asmx_reservation_label,@function
asmx_reservation_label:                 # @asmx_reservation_label
# %bb.0:                                # %entry
    addi	sp, sp, -32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    mv	s1, a1
    mv	s0, a0
    lbu	a0, 81(a0)
    lbu	a1, 80(s0)
    lbu	a2, 85(s0)
    lbu	a3, 86(s0)
    lbu	a4, 87(s0)
    lbu	a5, 84(s0)
    lbu	a6, 82(s0)
    lbu	a7, 83(s0)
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
    call	free
    sb	zero, 84(s0)
    sb	zero, 85(s0)
    sb	zero, 86(s0)
    sb	zero, 87(s0)
    sb	zero, 80(s0)
    sb	zero, 81(s0)
    sb	zero, 82(s0)
    sb	zero, 83(s0)
    sb	zero, 92(s0)
    sb	zero, 93(s0)
    sb	zero, 94(s0)
    sb	zero, 95(s0)
    sb	zero, 88(s0)
    sb	zero, 89(s0)
    sb	zero, 90(s0)
    sb	zero, 91(s0)
    mv	a0, s1
    call	strdup
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a1, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a1, 84(s0)
    sb	a5, 85(s0)
    sb	a6, 86(s0)
    sb	a7, 87(s0)
    snez	a1, a0
    sb	a0, 80(s0)
    sb	a2, 81(s0)
    mv	a0, a1
    sb	a3, 82(s0)
    sb	a4, 83(s0)
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    ret
.Lfunc_end1:
    .size	asmx_reservation_label, .Lfunc_end1-asmx_reservation_label
                                        # -- End function
    .globl	reserve_punct                   # -- Begin function reserve_punct
    .p2align	1
    .type	reserve_punct,@function
reserve_punct:                          # @reserve_punct
# %bb.0:                                # %entry
    slli	a1, a1, 3
    add	a0, a0, a1
    lbu	a1, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a0, a0, 24
    or	a0, a0, t0
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
    lbu	a0, 0(a0)
    xor	a0, a0, a2
    seqz	a0, a0
    ret
.Lfunc_end2:
    .size	reserve_punct, .Lfunc_end2-reserve_punct
                                        # -- End function
    .globl	reserve_width                   # -- Begin function reserve_width
    .p2align	1
    .type	reserve_width,@function
reserve_width:                          # @reserve_width
# %bb.0:                                # %entry
    lbu	a0, 3(a0)
    li	a1, 119
    bne	a0, a1, .LBB3_2
# %bb.1:                                # %entry
    li	a0, 2
    ret
.LBB3_2:
    addi	a0, a0, -100
    snez	a0, a0
    addi	a0, a0, -1
    andi	a0, a0, 3
    ret
.Lfunc_end3:
    .size	reserve_width, .Lfunc_end3-reserve_width
                                        # -- End function
    .globl	reserve_order                   # -- Begin function reserve_order
    .p2align	1
    .type	reserve_order,@function
reserve_order:                          # @reserve_order
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    lbu	a1, 4(a0)
    beqz	a1, .LBB4_3
# %bb.1:                                # %next.58
    addi	s0, a0, 4
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(reservation_acquire)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB4_4
# %bb.2:
    li	a0, 1
    j	.LBB4_7
.LBB4_3:
    li	a0, 0
    j	.LBB4_7
.LBB4_4:                                # %next.66
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(reservation_release)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB4_6
# %bb.5:
    li	a0, 2
    j	.LBB4_7
.LBB4_6:                                # %next.74
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(reservation_full)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s0
    call	asmx_streq
    snez	a0, a0
    addi	a0, a0, -1
    ori	a0, a0, 3
.LBB4_7:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	reserve_order, .Lfunc_end4-reserve_order
    .cfi_endproc
                                        # -- End function
    .globl	reserve_address                 # -- Begin function reserve_address
    .p2align	1
    .type	reserve_address,@function
reserve_address:                        # @reserve_address
    .cfi_startproc
# %bb.0:                                # %entry
    li	a5, 1
    sub	a4, a1, a2
    addi	a4, a4, -3
    bgeu	a5, a4, .LBB5_2
# %bb.1:
    li	a0, 0
    ret
.LBB5_2:                                # %next.100
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_remember_state
    slli	a1, a1, 3
    add	s0, a0, a1
    lbu	a1, -23(s0)
    lbu	a5, -24(s0)
    lbu	a6, -19(s0)
    lbu	a7, -18(s0)
    lbu	t0, -17(s0)
    lbu	t1, -20(s0)
    lbu	t2, -22(s0)
    lbu	t3, -21(s0)
    slli	a1, a1, 8
    or	a1, a1, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a1, a7, a1
    slli	a5, a5, 32
    or	a1, a1, a5
    lbu	a1, 0(a1)
    li	a5, 40
    bne	a1, a5, .LBB5_7
# %bb.3:                                # %next.111
    lbu	a1, -7(s0)
    lbu	a5, -8(s0)
    lbu	a6, -3(s0)
    lbu	a7, -2(s0)
    lbu	t0, -1(s0)
    lbu	t1, -4(s0)
    lbu	t2, -6(s0)
    lbu	t3, -5(s0)
    slli	a1, a1, 8
    or	a1, a1, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a1, a7, a1
    slli	a5, a5, 32
    or	a1, a1, a5
    lbu	a1, 0(a1)
    li	a5, 41
    bne	a1, a5, .LBB5_7
# %bb.4:                                # %next.121
    beqz	a4, .LBB5_9
# %bb.5:                                # %next.123
    slli	a2, a2, 3
    add	a0, a0, a2
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a0, a0, 24
    or	a0, a0, t0
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	s1, a3
    mv	a1, a3
    call	asmx_literal
    beqz	a0, .LBB5_8
# %bb.6:                                # %next.135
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
    beqz	a0, .LBB5_9
.LBB5_7:
    li	a0, 0
.LBB5_8:
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.LBB5_9:                                # %bb.known
    .cfi_restore_state
    lbu	a0, -15(s0)
    lbu	a1, -16(s0)
    lbu	a2, -11(s0)
    lbu	a3, -10(s0)
    lbu	a4, -9(s0)
    lbu	a5, -12(s0)
    lbu	a6, -14(s0)
    lbu	a7, -13(s0)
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
    j	.LBB5_8
.Lfunc_end5:
    .size	reserve_address, .Lfunc_end5-reserve_address
    .cfi_endproc
                                        # -- End function
    .globl	reserve_load                    # -- Begin function reserve_load
    .p2align	1
    .type	reserve_load,@function
reserve_load:                           # @reserve_load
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
    mv	s2, a0
    lbu	a0, 85(a4)
    lbu	a6, 84(a4)
    lbu	a7, 86(a4)
    lbu	t0, 87(a4)
    slli	a0, a0, 8
    lbu	t1, 81(a4)
    lbu	t2, 82(a4)
    lbu	t3, 83(a4)
    lbu	t4, 80(a4)
    or	a0, a0, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a6, t0, a7
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t1, t4
    or	t0, t3, t2
    or	a0, a6, a0
    or	a6, t0, a7
    or	a0, a6, a0
    seqz	a0, a0
    sltiu	a6, a3, 6
    or	a6, a0, a6
    li	a0, -1
    bnez	a6, .LBB6_26
# %bb.1:                                # %next.166
    lbu	a6, 1(a2)
    lbu	a7, 0(a2)
    lbu	t0, 5(a2)
    lbu	t1, 6(a2)
    lbu	t2, 7(a2)
    lbu	t3, 4(a2)
    lbu	t4, 2(a2)
    lbu	t5, 3(a2)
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
    or	s1, a7, a6
    lbu	s6, 3(s1)
    li	a6, 119
    bne	s6, a6, .LBB6_3
# %bb.2:                                # %next.166
    li	s0, 2
    bnez	s0, .LBB6_4
    j	.LBB6_26
.LBB6_3:
    addi	a6, s6, -100
    snez	a6, a6
    addi	a6, a6, -1
    andi	s0, a6, 3
    beqz	s0, .LBB6_26
.LBB6_4:                                # %next.173
    li	a6, 11
    bne	a5, a6, .LBB6_6
# %bb.5:                                # %next.173
    li	a6, 100
    beq	s6, a6, .LBB6_26
.LBB6_6:                                # %next.182
    lbu	a6, 4(s1)
    beqz	a6, .LBB6_10
# %bb.7:                                # %next.58.i
    mv	s4, a3
    mv	s3, a2
    mv	s5, a4
    mv	s7, a5
    mv	s8, a1
    addi	s1, s1, 4
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(reservation_acquire)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB6_24
# %bb.8:
    li	s1, 1
.LBB6_9:                                # %next.194
    li	a0, -1
    mv	a1, s8
    mv	a5, s7
    mv	a4, s5
    mv	a2, s3
    mv	a3, s4
    j	.LBB6_11
.LBB6_10:
    li	s1, 0
.LBB6_11:                               # %next.194
    lbu	a6, 17(a2)
    lbu	a7, 16(a2)
    lbu	t0, 21(a2)
    lbu	t1, 22(a2)
    lbu	t2, 23(a2)
    lbu	t3, 20(a2)
    lbu	t4, 18(a2)
    lbu	t5, 19(a2)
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
    li	a7, 44
    bne	a6, a7, .LBB6_26
# %bb.12:                               # %next.201
    addi	a6, a3, -6
    li	a7, 1
    bltu	a7, a6, .LBB6_26
# %bb.13:                               # %next.100.i
    slli	a3, a3, 3
    add	s4, a2, a3
    lbu	a3, -23(s4)
    lbu	a7, -24(s4)
    lbu	t0, -19(s4)
    lbu	t1, -18(s4)
    lbu	t2, -17(s4)
    lbu	t3, -20(s4)
    lbu	t4, -22(s4)
    lbu	t5, -21(s4)
    slli	a3, a3, 8
    or	a3, a3, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a3, t1, a3
    slli	a7, a7, 32
    or	a3, a7, a3
    lbu	a3, 0(a3)
    li	a7, 40
    bne	a3, a7, .LBB6_26
# %bb.14:                               # %next.111.i
    lbu	a3, -7(s4)
    lbu	a7, -8(s4)
    lbu	t0, -3(s4)
    lbu	t1, -2(s4)
    lbu	t2, -1(s4)
    lbu	t3, -4(s4)
    lbu	t4, -6(s4)
    lbu	t5, -5(s4)
    slli	a3, a3, 8
    or	a3, a3, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a3, t1, a3
    slli	a7, a7, 32
    or	a3, a7, a3
    lbu	a3, 0(a3)
    li	a7, 41
    bne	a3, a7, .LBB6_26
# %bb.15:                               # %next.121.i
    mv	s8, a4
    mv	s7, a5
    beqz	a6, .LBB6_18
# %bb.16:                               # %next.123.i
    lbu	a0, 25(a2)
    lbu	a3, 24(a2)
    lbu	a4, 29(a2)
    lbu	a5, 30(a2)
    lbu	a6, 31(a2)
    lbu	a7, 28(a2)
    lbu	t0, 26(a2)
    mv	s3, a2
    lbu	a2, 27(a2)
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
    mv	s5, a1
    call	asmx_literal
    beqz	a0, .LBB6_25
# %bb.17:                               # %next.135.i
    mv	a1, s5
    lbu	a0, 1(s5)
    lbu	a2, 0(s5)
    lbu	a3, 5(s5)
    lbu	a4, 6(s5)
    lbu	a5, 7(s5)
    lbu	a6, 4(s5)
    lbu	a7, 2(s5)
    lbu	t0, 3(s5)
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
    or	a3, a2, a0
    li	a0, -1
    mv	a2, s3
    bnez	a3, .LBB6_26
.LBB6_18:                               # %reserve_address.exit
    mv	s5, a2
    mv	s3, a1
    lbu	a0, -15(s4)
    lbu	a1, -16(s4)
    lbu	a2, -11(s4)
    lbu	a3, -10(s4)
    lbu	a4, -9(s4)
    lbu	a5, -12(s4)
    lbu	a6, -14(s4)
    lbu	a7, -13(s4)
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
    beqz	a0, .LBB6_25
# %bb.19:                               # %next.211
    mv	s4, a0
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
    call	asmx_rv_register
    beqz	a0, .LBB6_25
# %bb.20:                               # %next.218
    lbu	a1, 0(a0)
    li	a2, 48
    beq	a1, a2, .LBB6_25
# %bb.21:                               # %next.224
    mv	s5, a0
    mv	a1, s4
    call	asmx_streq
    mv	a1, a0
    li	a0, -1
    bnez	a1, .LBB6_26
# %bb.22:                               # %next.231
    sb	zero, 92(s8)
    sb	zero, 93(s8)
    sb	zero, 94(s8)
    sb	zero, 95(s8)
    li	a0, 1
    sb	a0, 88(s8)
    sb	zero, 89(s8)
    sb	zero, 90(s8)
    sb	zero, 91(s8)
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 100(s8)
    sb	a4, 101(s8)
    sb	a5, 102(s8)
    sb	a6, 103(s8)
    sb	s4, 96(s8)
    sb	a0, 97(s8)
    sb	a1, 98(s8)
    sb	a2, 99(s8)
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 108(s8)
    sb	a5, 109(s8)
    sb	a6, 110(s8)
    sb	a7, 111(s8)
    sb	s5, 104(s8)
    sb	a1, 105(s8)
    sb	a2, 106(s8)
    sb	a3, 107(s8)
    sb	zero, 116(s8)
    sb	zero, 117(s8)
    sb	zero, 118(s8)
    sb	zero, 119(s8)
    sb	s0, 112(s8)
    sb	zero, 113(s8)
    sb	zero, 114(s8)
    sb	zero, 115(s8)
    sb	zero, 124(s8)
    sb	zero, 125(s8)
    sb	zero, 126(s8)
    sb	zero, 127(s8)
    sb	s1, 120(s8)
    sb	zero, 121(s8)
    sb	zero, 122(s8)
    sb	zero, 123(s8)
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(reservation_observed)
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(reservation_zero)
    ld	a2, %pcrel_lo(.Lpcrel_hi6)(a0)
    ld	a4, %pcrel_lo(.Lpcrel_hi7)(a1)
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(reservation_load)
    ld	a7, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a0, s2
    mv	a1, s3
    mv	a3, s4
    mv	a5, s0
    mv	a6, s1
    sd	zero, 0(sp)
    call	asmx_native_atomic_emit
    li	a1, 11
    beq	s7, a1, .LBB6_29
# %bb.23:                               # %next.231
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(reservation_lr32s)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    j	.LBB6_30
.LBB6_24:                               # %next.66.i
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(reservation_release)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB6_27
.LBB6_25:
    li	a0, -1
.LBB6_26:                               # %common.ret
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB6_27:                               # %next.74.i
    .cfi_restore_state
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(reservation_full)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB6_25
# %bb.28:
    li	s1, 3
    j	.LBB6_9
.LBB6_29:
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(reservation_lr32)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
.LBB6_30:                               # %next.231
    li	a2, 100
    bne	s6, a2, .LBB6_32
# %bb.31:
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(reservation_lr64)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
.LBB6_32:                               # %next.231
    mv	a2, s3
    mv	a3, s5
    call	asmx_render
    li	a0, 1
    j	.LBB6_26
.Lfunc_end6:
    .size	reserve_load, .Lfunc_end6-reserve_load
    .cfi_endproc
                                        # -- End function
    .globl	reserve_store                   # -- Begin function reserve_store
    .p2align	1
    .type	reserve_store,@function
reserve_store:                          # @reserve_store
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
    mv	s2, a0
    li	a6, 8
    li	a0, -1
    bltu	a3, a6, .LBB7_26
# %bb.1:                                # %next.298
    lbu	a6, 1(a2)
    lbu	a7, 0(a2)
    lbu	t0, 5(a2)
    lbu	t1, 6(a2)
    lbu	t2, 7(a2)
    lbu	t3, 4(a2)
    lbu	t4, 2(a2)
    lbu	t5, 3(a2)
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
    or	s1, a7, a6
    lbu	a6, 3(s1)
    li	a7, 119
    bne	a6, a7, .LBB7_3
# %bb.2:                                # %next.298
    li	s0, 2
    j	.LBB7_4
.LBB7_3:
    addi	a6, a6, -100
    snez	a6, a6
    addi	a6, a6, -1
    andi	s0, a6, 3
.LBB7_4:                                # %next.298
    lbu	a6, 113(a4)
    lbu	a7, 112(a4)
    lbu	t0, 117(a4)
    lbu	t1, 118(a4)
    lbu	t2, 119(a4)
    lbu	t3, 116(a4)
    lbu	t4, 114(a4)
    lbu	t5, 115(a4)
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
    bne	s0, a6, .LBB7_26
# %bb.5:                                # %next.310
    lbu	a6, 4(s1)
    beqz	a6, .LBB7_8
# %bb.6:                                # %next.58.i
    mv	s4, a3
    mv	s3, a2
    mv	s6, a5
    mv	s5, a4
    mv	s7, a1
    addi	s1, s1, 4
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(reservation_acquire)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB7_9
.LBB7_7:
    li	a0, -1
    j	.LBB7_26
.LBB7_8:
    li	a7, 0
    j	.LBB7_14
.LBB7_9:                                # %next.66.i
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(reservation_release)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB7_11
# %bb.10:
    li	a6, 0
    li	a7, 2
    j	.LBB7_13
.LBB7_11:                               # %next.74.i
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(reservation_full)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB7_7
# %bb.12:
    li	a7, 3
    li	a6, 1
.LBB7_13:                               # %next.322
    mv	a1, s7
    li	a0, -1
    mv	a4, s5
    mv	a5, s6
    mv	a2, s3
    mv	a3, s4
.LBB7_14:                               # %next.322
    lbu	t0, 121(a4)
    lbu	t1, 120(a4)
    lbu	t2, 125(a4)
    lbu	t3, 126(a4)
    lbu	t4, 127(a4)
    lbu	t5, 124(a4)
    lbu	t6, 122(a4)
    lbu	s1, 123(a4)
    slli	t0, t0, 8
    or	t0, t0, t1
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t1, t2, t5
    or	t2, t4, t3
    slli	t6, t6, 16
    slli	s1, s1, 24
    or	t3, s1, t6
    or	t1, t2, t1
    or	t0, t3, t0
    slli	t1, t1, 32
    or	t0, t1, t0
    or	a7, t0, a7
    addi	t0, t0, -3
    seqz	t0, t0
    li	s1, 3
    or	a6, a6, t0
    bne	a7, s1, .LBB7_16
# %bb.15:                               # %next.322
    li	a7, 4
.LBB7_16:                               # %next.322
    bnez	a6, .LBB7_18
# %bb.17:                               # %next.322
    mv	s1, a7
.LBB7_18:                               # %next.322
    lbu	a6, 17(a2)
    lbu	a7, 16(a2)
    lbu	t0, 21(a2)
    lbu	t1, 22(a2)
    lbu	t2, 23(a2)
    lbu	t3, 20(a2)
    lbu	t4, 18(a2)
    lbu	t5, 19(a2)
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
    lbu	a7, 0(a6)
    li	a6, 44
    bne	a7, a6, .LBB7_26
# %bb.19:                               # %next.349
    lbu	a7, 33(a2)
    lbu	t0, 32(a2)
    lbu	t1, 37(a2)
    lbu	t2, 38(a2)
    lbu	t3, 39(a2)
    lbu	t4, 36(a2)
    lbu	t5, 34(a2)
    lbu	t6, 35(a2)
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
    bne	a7, a6, .LBB7_26
# %bb.20:                               # %next.356
    addi	a6, a3, -8
    li	a7, 1
    bltu	a7, a6, .LBB7_26
# %bb.21:                               # %next.100.i
    slli	a3, a3, 3
    add	s3, a2, a3
    lbu	a3, -23(s3)
    lbu	a7, -24(s3)
    lbu	t0, -19(s3)
    lbu	t1, -18(s3)
    lbu	t2, -17(s3)
    lbu	t3, -20(s3)
    lbu	t4, -22(s3)
    lbu	t5, -21(s3)
    slli	a3, a3, 8
    or	a3, a3, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a3, t1, a3
    slli	a7, a7, 32
    or	a3, a7, a3
    lbu	a3, 0(a3)
    li	a7, 40
    bne	a3, a7, .LBB7_26
# %bb.22:                               # %next.111.i
    lbu	a3, -7(s3)
    lbu	a7, -8(s3)
    lbu	t0, -3(s3)
    lbu	t1, -2(s3)
    lbu	t2, -1(s3)
    lbu	t3, -4(s3)
    lbu	t4, -6(s3)
    lbu	t5, -5(s3)
    slli	a3, a3, 8
    or	a3, a3, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a3, t1, a3
    slli	a7, a7, 32
    or	a3, a7, a3
    lbu	a3, 0(a3)
    li	a7, 41
    bne	a3, a7, .LBB7_26
# %bb.23:                               # %next.121.i
    mv	s7, a5
    mv	s5, a4
    beqz	a6, .LBB7_27
# %bb.24:                               # %next.123.i
    lbu	a0, 41(a2)
    lbu	a3, 40(a2)
    lbu	a4, 45(a2)
    lbu	a5, 46(a2)
    lbu	a6, 47(a2)
    lbu	a7, 44(a2)
    lbu	t0, 42(a2)
    mv	s4, a2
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
    mv	s6, a1
    call	asmx_literal
    beqz	a0, .LBB7_7
# %bb.25:                               # %next.135.i
    mv	a1, s6
    lbu	a0, 1(s6)
    lbu	a2, 0(s6)
    lbu	a3, 5(s6)
    lbu	a4, 6(s6)
    lbu	a5, 7(s6)
    lbu	a6, 4(s6)
    lbu	a7, 2(s6)
    lbu	t0, 3(s6)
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
    or	a3, a2, a0
    li	a0, -1
    mv	a2, s4
    beqz	a3, .LBB7_27
.LBB7_26:                               # %common.ret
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB7_27:                               # %reserve_address.exit
    .cfi_restore_state
    mv	s4, a2
    mv	s6, a1
    lbu	a0, -15(s3)
    lbu	a1, -16(s3)
    lbu	a2, -11(s3)
    lbu	a3, -10(s3)
    lbu	a4, -9(s3)
    lbu	a5, -12(s3)
    lbu	a6, -14(s3)
    lbu	a7, -13(s3)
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
    beqz	a0, .LBB7_7
# %bb.28:                               # %next.366
    mv	s3, a0
    lbu	a1, 97(s5)
    lbu	a2, 96(s5)
    lbu	a3, 101(s5)
    lbu	a4, 102(s5)
    lbu	a5, 103(s5)
    lbu	a6, 100(s5)
    lbu	a7, 98(s5)
    lbu	a0, 99(s5)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB7_7
# %bb.29:                               # %next.375
    lbu	a1, 9(s4)
    lbu	a2, 8(s4)
    lbu	a3, 13(s4)
    lbu	a4, 14(s4)
    lbu	a5, 15(s4)
    lbu	a6, 12(s4)
    lbu	a7, 10(s4)
    lbu	a0, 11(s4)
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
    beqz	a0, .LBB7_7
# %bb.30:                               # %next.382
    lbu	a1, 0(a0)
    li	a2, 48
    beq	a1, a2, .LBB7_7
# %bb.31:                               # %next.388
    mv	s8, a0
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB7_7
# %bb.32:                               # %next.395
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
    call	asmx_rv_register
    beqz	a0, .LBB7_7
# %bb.33:                               # %next.402
    mv	s4, a0
    beqz	s7, .LBB7_35
# %bb.34:                               # %next.404
    lbu	a1, 129(s5)
    lbu	a2, 128(s5)
    lbu	a3, 133(s5)
    lbu	a4, 134(s5)
    lbu	a5, 135(s5)
    lbu	a6, 132(s5)
    lbu	a7, 130(s5)
    lbu	a0, 131(s5)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s4
    call	asmx_streq
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB7_26
.LBB7_35:                               # %bb.emit
    li	a0, 3
    sb	zero, 92(s5)
    sb	zero, 93(s5)
    sb	zero, 94(s5)
    sb	zero, 95(s5)
    sb	a0, 88(s5)
    sb	zero, 89(s5)
    sb	zero, 90(s5)
    sb	zero, 91(s5)
    srli	a0, s8, 8
    srli	a2, s8, 16
    srli	a3, s8, 24
    srli	a4, s8, 32
    srli	a5, s8, 40
    srli	a6, s8, 48
    srli	a7, s8, 56
    sb	a4, 140(s5)
    sb	a5, 141(s5)
    sb	a6, 142(s5)
    sb	a7, 143(s5)
    sb	s8, 136(s5)
    sb	a0, 137(s5)
    sb	a2, 138(s5)
    sb	a3, 139(s5)
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(reservation_observed)
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(reservation_received)
.Lpcrel_hi17:
    auipc	a3, %got_pcrel_hi(reservation_cas)
    ld	a2, %pcrel_lo(.Lpcrel_hi16)(a1)
    ld	t0, %pcrel_lo(.Lpcrel_hi15)(a0)
    ld	a7, %pcrel_lo(.Lpcrel_hi17)(a3)
    mv	a0, s2
    mv	a1, s6
    mv	a3, s3
    mv	a4, s4
    mv	a5, s0
    mv	a6, s1
    sd	t0, 0(sp)
    call	asmx_native_atomic_emit
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(reservation_status)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    mv	a2, s6
    mv	a3, s8
    call	asmx_render
    li	a0, 1
    j	.LBB7_26
.Lfunc_end7:
    .size	reserve_store, .Lfunc_end7-reserve_store
    .cfi_endproc
                                        # -- End function
    .globl	reserve_gp                      # -- Begin function reserve_gp
    .p2align	1
    .type	reserve_gp,@function
reserve_gp:                             # @reserve_gp
    .cfi_startproc
# %bb.0:                                # %entry
    li	a3, 2
    bne	a1, a3, .LBB8_3
# %bb.1:                                # %bb.a64
    lbu	a1, 0(a0)
    addi	a3, a1, -121
    zext.b	a3, a3
    li	a4, 254
    bgeu	a3, a4, .LBB8_4
# %bb.2:                                # %common.ret
    li	a0, 0
    ret
.LBB8_3:                                # %next.459
    tail	asmx_rv_register
.LBB8_4:                                # %next.475
    zext.b	a1, a1
    tail	asmx_arm_register
.Lfunc_end8:
    .size	reserve_gp, .Lfunc_end8-reserve_gp
    .cfi_endproc
                                        # -- End function
    .globl	reserve_prepare                 # -- Begin function reserve_prepare
    .p2align	1
    .type	reserve_prepare,@function
reserve_prepare:                        # @reserve_prepare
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
    mv	s4, a0
    li	a0, 6
    li	s0, -1
    bne	a1, a0, .LBB9_9
# %bb.1:                                # %next.494
    mv	s2, a3
    mv	s1, a2
    mv	s3, a4
    lbu	a0, 1(s4)
    lbu	a1, 5(s4)
    lbu	a2, 0(s4)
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
.Lpcrel_hi19:
    auipc	a4, %got_pcrel_hi(reservation_alu)
    slli	a7, a7, 24
    ld	s5, %pcrel_lo(.Lpcrel_hi19)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s6, a1, a0
.LBB9_2:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s6
    mv	a1, s5
    call	asmx_streq
    bnez	a0, .LBB9_4
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB9_2 Depth=1
    lbu	a0, 8(s5)
    addi	s5, s5, 8
    bnez	a0, .LBB9_2
    j	.LBB9_9
.LBB9_4:                                # %bb.registers
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 10(s4)
    lbu	a3, 11(s4)
    slli	a0, a0, 8
    lbu	a4, 13(s4)
    lbu	a5, 14(s4)
    lbu	a6, 15(s4)
    lbu	a7, 12(s4)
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
    or	a0, a0, a1
    bne	s2, a2, .LBB9_7
# %bb.5:                                # %bb.a64.i
    lbu	a1, 0(a0)
    addi	a2, a1, -121
    zext.b	a2, a2
    li	a3, 254
    bltu	a2, a3, .LBB9_9
# %bb.6:                                # %next.475.i
    zext.b	a1, a1
    mv	a2, s3
    call	asmx_arm_register
    bnez	a0, .LBB9_8
    j	.LBB9_9
.LBB9_7:                                # %next.459.i
    call	asmx_rv_register
    beqz	a0, .LBB9_9
.LBB9_8:                                # %next.521
    lbu	a1, 97(s1)
    lbu	a2, 96(s1)
    lbu	a3, 101(s1)
    lbu	a4, 102(s1)
    lbu	a5, 103(s1)
    lbu	a6, 100(s1)
    lbu	a7, 98(s1)
    lbu	t0, 99(s1)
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
    mv	s6, a0
    call	asmx_streq
    beqz	a0, .LBB9_10
.LBB9_9:                                # %common.ret
    mv	a0, s0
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
.LBB9_10:                               # %next.530
    .cfi_restore_state
    lbu	a0, 25(s4)
    lbu	a1, 24(s4)
    lbu	a2, 26(s4)
    lbu	a3, 27(s4)
    slli	a0, a0, 8
    lbu	a4, 29(s4)
    lbu	a5, 30(s4)
    lbu	a6, 31(s4)
    lbu	a7, 28(s4)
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
    or	a0, a0, a1
    bne	s2, a2, .LBB9_13
# %bb.11:                               # %bb.a64.i40
    lbu	a1, 0(a0)
    addi	a2, a1, -121
    zext.b	a2, a2
    li	a3, 254
    bltu	a2, a3, .LBB9_9
# %bb.12:                               # %next.475.i45
    zext.b	a1, a1
    mv	a2, s3
    call	asmx_arm_register
    j	.LBB9_14
.LBB9_13:                               # %next.459.i37
    call	asmx_rv_register
.LBB9_14:                               # %reserve_gp.exit48
    beqz	a0, .LBB9_9
# %bb.15:                               # %next.541
    lbu	a1, 105(s1)
    lbu	a2, 104(s1)
    lbu	a3, 109(s1)
    lbu	a4, 110(s1)
    lbu	a5, 111(s1)
    lbu	a6, 108(s1)
    lbu	a7, 106(s1)
    lbu	t0, 107(s1)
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
    or	s5, a2, a1
    mv	a1, s5
    call	asmx_streq
    beqz	a0, .LBB9_17
.LBB9_16:                               # %bb.keep
    li	s0, 0
    li	a0, 2
    sb	zero, 92(s1)
    sb	zero, 93(s1)
    sb	zero, 94(s1)
    sb	zero, 95(s1)
    sb	a0, 88(s1)
    sb	zero, 89(s1)
    sb	zero, 90(s1)
    sb	zero, 91(s1)
    srli	a0, s6, 8
    srli	a1, s6, 16
    srli	a2, s6, 24
    srli	a3, s6, 32
    srli	a4, s6, 40
    srli	a5, s6, 48
    srli	a6, s6, 56
    sb	a3, 132(s1)
    sb	a4, 133(s1)
    sb	a5, 134(s1)
    sb	a6, 135(s1)
    sb	s6, 128(s1)
    sb	a0, 129(s1)
    sb	a1, 130(s1)
    sb	a2, 131(s1)
    j	.LBB9_9
.LBB9_17:                               # %next.550
    lbu	a0, 41(s4)
    lbu	a1, 40(s4)
    lbu	a2, 45(s4)
    lbu	a3, 46(s4)
    lbu	a4, 47(s4)
    lbu	a5, 44(s4)
    lbu	a6, 42(s4)
    lbu	a7, 43(s4)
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
    mv	a1, s2
    mv	a2, s3
    call	reserve_gp
    beqz	a0, .LBB9_9
# %bb.18:                               # %next.561
    mv	a1, s5
    call	asmx_streq
    bnez	a0, .LBB9_16
    j	.LBB9_9
.Lfunc_end9:
    .size	reserve_prepare, .Lfunc_end9-reserve_prepare
    .cfi_endproc
                                        # -- End function
    .globl	reserve_retry                   # -- Begin function reserve_retry
    .p2align	1
    .type	reserve_retry,@function
reserve_retry:                          # @reserve_retry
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
    mv	s3, a4
    mv	s4, a3
    mv	s0, a2
    mv	s5, a1
    mv	s1, a0
    li	a0, 2
    lbu	a1, 1(s1)
    lbu	a2, 0(s1)
    lbu	a3, 5(s1)
    lbu	a4, 6(s1)
    lbu	a5, 7(s1)
    lbu	a6, 4(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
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
    or	s6, a2, a1
    bne	s4, a0, .LBB10_2
# %bb.1:                                # %entry
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(reservation_cbnz)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    j	.LBB10_3
.LBB10_2:
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(reservation_bnez)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
.LBB10_3:                               # %entry
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_7
# %bb.4:                                # %next.597
    li	a0, 4
    li	s2, -1
    bne	s5, a0, .LBB10_23
# %bb.5:                                # %next.601
    lbu	a0, 9(s1)
    lbu	a1, 8(s1)
    lbu	a2, 10(s1)
    lbu	a3, 11(s1)
    slli	a0, a0, 8
    lbu	a4, 13(s1)
    lbu	a5, 14(s1)
    lbu	a6, 15(s1)
    lbu	a7, 12(s1)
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
    or	a0, a0, a1
    beq	s4, a2, .LBB10_16
# %bb.6:                                # %next.459.i
    call	asmx_rv_register
    bnez	a0, .LBB10_18
    j	.LBB10_23
.LBB10_7:                               # %bb.explicit
    addi	s4, s4, -2
    addi	s5, s5, -6
    snez	a0, s4
    seqz	a1, s5
    and	a0, a0, a1
    li	s2, -1
    beqz	a0, .LBB10_23
# %bb.8:                                # %next.629
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(reservation_bne)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB10_23
# %bb.9:                                # %next.637
    lbu	a0, 9(s1)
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
    call	asmx_rv_register
    beqz	a0, .LBB10_23
# %bb.10:                               # %next.644
    mv	s3, a0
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
    call	asmx_rv_register
    beqz	a0, .LBB10_23
# %bb.11:                               # %next.651
    lbu	a1, 0(s3)
    lbu	a2, 0(a0)
    addi	a3, a1, -48
    addi	a2, a2, -48
    seqz	a3, a3
    snez	a2, a2
    bne	a3, a2, .LBB10_23
# %bb.12:                               # %next.664
    li	a2, 48
    beq	a1, a2, .LBB10_14
# %bb.13:                               # %next.664
    mv	a0, s3
.LBB10_14:                              # %next.664
    lbu	a1, 137(s0)
    lbu	a2, 136(s0)
    lbu	a3, 141(s0)
    lbu	a4, 142(s0)
    lbu	a5, 143(s0)
    lbu	a6, 140(s0)
    lbu	a7, 138(s0)
    lbu	t0, 139(s0)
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
    call	asmx_streq
    beqz	a0, .LBB10_23
# %bb.15:
    li	a0, 40
    j	.LBB10_20
.LBB10_16:                              # %bb.a64.i
    lbu	a1, 0(a0)
    addi	a2, a1, -121
    zext.b	a2, a2
    li	a3, 254
    bltu	a2, a3, .LBB10_23
# %bb.17:                               # %next.475.i
    zext.b	a1, a1
    mv	a2, s3
    call	asmx_arm_register
    beqz	a0, .LBB10_23
.LBB10_18:                              # %next.612
    lbu	a1, 137(s0)
    lbu	a2, 136(s0)
    lbu	a3, 141(s0)
    lbu	a4, 142(s0)
    lbu	a5, 143(s0)
    lbu	a6, 140(s0)
    lbu	a7, 138(s0)
    lbu	t0, 139(s0)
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
    call	asmx_streq
    beqz	a0, .LBB10_23
# %bb.19:
    li	a0, 24
.LBB10_20:                              # %bb.target
    add	a0, a0, s1
    lbu	a1, 1(a0)
    lbu	a2, 2(a0)
    lbu	a3, 0(a0)
    lbu	a4, 3(a0)
    lbu	a5, 4(a0)
    lbu	a6, 5(a0)
    lbu	a7, 6(a0)
    lbu	a0, 7(a0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a4, a4, 24
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a6, a6, 8
    or	a1, a1, a2
    lbu	a2, 81(s0)
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a3, a6, a5
    or	a0, a0, a7
    lbu	a4, 80(s0)
    lbu	a5, 82(s0)
    lbu	a6, 83(s0)
    slli	a2, a2, 8
    lbu	a7, 84(s0)
    lbu	t0, 85(s0)
    lbu	t1, 86(s0)
    lbu	t2, 87(s0)
    or	a0, a0, a3
    or	a2, a2, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a4, t0, a7
    or	a5, t2, t1
    or	a4, a4, a5
    slli	a0, a0, 32
    or	a2, a2, a3
    slli	a4, a4, 32
    or	a0, a0, a1
    or	a1, a4, a2
    call	asmx_streq
    beqz	a0, .LBB10_22
# %bb.21:                               # %next.688
    lbu	a0, 81(s0)
    lbu	a1, 80(s0)
    lbu	a2, 85(s0)
    lbu	a3, 86(s0)
    lbu	a4, 87(s0)
    lbu	a5, 84(s0)
    lbu	a6, 82(s0)
    lbu	a7, 83(s0)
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
    call	free
    li	s2, 0
    sb	zero, 84(s0)
    sb	zero, 85(s0)
    sb	zero, 86(s0)
    sb	zero, 87(s0)
    sb	zero, 80(s0)
    sb	zero, 81(s0)
    sb	zero, 82(s0)
    sb	zero, 83(s0)
    sb	zero, 92(s0)
    sb	zero, 93(s0)
    sb	zero, 94(s0)
    sb	zero, 95(s0)
    sb	zero, 88(s0)
    sb	zero, 89(s0)
    sb	zero, 90(s0)
    sb	zero, 91(s0)
    j	.LBB10_23
.LBB10_22:
    li	s2, -1
.LBB10_23:                              # %common.ret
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
.Lfunc_end10:
    .size	reserve_retry, .Lfunc_end10-reserve_retry
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_reservation       # -- Begin function asmx_lower_rv_reservation
    .p2align	1
    .type	asmx_lower_rv_reservation,@function
asmx_lower_rv_reservation:              # @asmx_lower_rv_reservation
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a6, a1
    lbu	a1, 89(a4)
    lbu	a7, 88(a4)
    lbu	t0, 93(a4)
    lbu	t1, 94(a4)
    lbu	t2, 95(a4)
    lbu	t3, 92(a4)
    lbu	t4, 90(a4)
    lbu	t5, 91(a4)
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
    li	a7, 3
    bne	a1, a7, .LBB11_2
# %bb.1:                                # %bb.retry
    mv	a0, a2
    mv	a1, a3
    mv	a2, a4
    mv	a3, a5
    mv	a4, a6
    tail	reserve_retry
.LBB11_2:                               # %next.704
    lbu	a7, 1(a2)
    lbu	t0, 0(a2)
    lbu	t1, 5(a2)
    lbu	t2, 6(a2)
    lbu	t3, 7(a2)
    lbu	t4, 4(a2)
    lbu	t5, 2(a2)
    lbu	t6, 3(a2)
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
    or	t0, t0, a7
    lbu	t1, 1(t0)
    lbu	a7, 0(t0)
    slli	t1, t1, 8
    or	t1, a7, t1
    slli	t1, t1, 48
    lui	t2, 7
    srli	t1, t1, 48
    addi	t2, t2, 620
    beq	t1, t2, .LBB11_4
# %bb.3:                                # %next.704
    lui	t2, 6
    addi	t2, t2, 883
    bne	t1, t2, .LBB11_8
.LBB11_4:                               # %next.717
    lbu	t0, 2(t0)
    li	t2, 46
    bne	t0, t2, .LBB11_8
# %bb.5:                                # %next.723
    lui	a7, 7
    addi	a7, a7, 620
    bne	t1, a7, .LBB11_13
# %bb.6:                                # %bb.load
    bnez	a1, .LBB11_15
# %bb.7:                                # %next.746
    mv	a1, a6
    tail	reserve_load
.LBB11_8:                               # %bb.other
    li	a0, 1
    beq	a1, a0, .LBB11_12
# %bb.9:                                # %bb.other
    bnez	a1, .LBB11_15
# %bb.10:                               # %next.767
    li	a0, 46
    bne	a7, a0, .LBB11_16
# %bb.11:
    li	a0, 0
    ret
.LBB11_12:                              # %bb.prepare
    mv	a0, a2
    mv	a1, a3
    mv	a2, a4
    mv	a3, a5
    mv	a4, a6
    tail	reserve_prepare
.LBB11_13:                              # %next.725
    beqz	a1, .LBB11_15
# %bb.14:                               # %next.727
    addi	a1, a1, -2
    seqz	a5, a1
    mv	a1, a6
    tail	reserve_store
.LBB11_15:
    li	a0, -1
    ret
.LBB11_16:                              # %next.773
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    lbu	a0, 81(a4)
    lbu	a1, 80(a4)
    lbu	a2, 85(a4)
    lbu	a3, 86(a4)
    lbu	a5, 87(a4)
    lbu	a6, 84(a4)
    lbu	a7, 82(a4)
    lbu	t0, 83(a4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a5, a5, 24
    or	a1, a2, a6
    or	a3, a3, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, t0, a7
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    mv	s0, a4
    call	free
    li	a0, 0
    sb	zero, 84(s0)
    sb	zero, 85(s0)
    sb	zero, 86(s0)
    sb	zero, 87(s0)
    sb	zero, 80(s0)
    sb	zero, 81(s0)
    sb	zero, 82(s0)
    sb	zero, 83(s0)
    sb	zero, 92(s0)
    sb	zero, 93(s0)
    sb	zero, 94(s0)
    sb	zero, 95(s0)
    sb	zero, 88(s0)
    sb	zero, 89(s0)
    sb	zero, 90(s0)
    sb	zero, 91(s0)
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end11:
    .size	asmx_lower_rv_reservation, .Lfunc_end11-asmx_lower_rv_reservation
    .cfi_endproc
                                        # -- End function
    .globl	reserve_arm_memory              # -- Begin function reserve_arm_memory
    .p2align	1
    .type	reserve_arm_memory,@function
reserve_arm_memory:                     # @reserve_arm_memory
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
    mv	s0, a0
    beqz	a6, .LBB12_2
# %bb.1:                                # %entry
    li	t0, 6
    li	a0, -1
    beq	a3, t0, .LBB12_3
    j	.LBB12_38
.LBB12_2:
    li	t0, 8
    li	a0, -1
    bne	a3, t0, .LBB12_38
.LBB12_3:                               # %next.818
    lbu	a3, 17(a2)
    lbu	t0, 16(a2)
    lbu	t1, 21(a2)
    lbu	t2, 22(a2)
    lbu	t3, 23(a2)
    lbu	t4, 20(a2)
    lbu	t5, 18(a2)
    lbu	t6, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t6, t5
    or	t0, t1, t0
    or	a3, t2, a3
    slli	t0, t0, 32
    or	a3, t0, a3
    lbu	a3, 0(a3)
    li	t0, 44
    bne	a3, t0, .LBB12_38
# %bb.4:                                # %next.825
    beqz	a6, .LBB12_6
# %bb.5:
    li	a3, 24
    j	.LBB12_8
.LBB12_6:                               # %next.827
    lbu	a3, 33(a2)
    lbu	t0, 32(a2)
    lbu	t1, 37(a2)
    lbu	t2, 38(a2)
    lbu	t3, 39(a2)
    lbu	t4, 36(a2)
    lbu	t5, 34(a2)
    lbu	t6, 35(a2)
    slli	a3, a3, 8
    or	a3, a3, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t6, t5
    or	t0, t1, t0
    or	a3, t2, a3
    slli	t0, t0, 32
    or	a3, t0, a3
    lbu	a3, 0(a3)
    li	t0, 44
    bne	a3, t0, .LBB12_38
# %bb.7:
    li	a3, 40
.LBB12_8:                               # %bb.shape
    add	t0, a3, a2
    lbu	t1, 1(t0)
    lbu	t2, 0(t0)
    lbu	t3, 5(t0)
    lbu	t4, 6(t0)
    lbu	t5, 7(t0)
    lbu	t6, 4(t0)
    lbu	s1, 2(t0)
    lbu	s2, 3(t0)
    slli	t1, t1, 8
    or	t1, t1, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	t4, s2, s1
    or	t2, t3, t2
    or	t1, t4, t1
    slli	t2, t2, 32
    or	t1, t2, t1
    lbu	t1, 0(t1)
    li	t2, 91
    bne	t1, t2, .LBB12_38
# %bb.9:                                # %next.844
    lbu	t1, 17(t0)
    lbu	t2, 16(t0)
    lbu	t3, 21(t0)
    lbu	t4, 22(t0)
    lbu	t5, 23(t0)
    lbu	t6, 20(t0)
    lbu	s1, 18(t0)
    lbu	t0, 19(t0)
    slli	t1, t1, 8
    or	t1, t1, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    slli	s1, s1, 16
    slli	t0, t0, 24
    or	t0, t0, s1
    or	t2, t3, t2
    or	t0, t0, t1
    slli	t2, t2, 32
    or	t0, t2, t0
    lbu	t0, 0(t0)
    li	t1, 93
    bne	t0, t1, .LBB12_38
# %bb.10:                               # %next.854
    mv	s3, a5
    mv	s9, a6
    mv	s6, a7
    mv	s7, a4
    mv	s10, a2
    addi	s8, a2, 8
    add	a3, a3, s8
    lbu	a0, 1(a3)
    lbu	a2, 0(a3)
    lbu	a4, 5(a3)
    lbu	a5, 6(a3)
    lbu	a6, 7(a3)
    lbu	a7, 4(a3)
    lbu	t0, 2(a3)
    lbu	a3, 3(a3)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a3, a3, 24
    or	a3, a3, t0
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	a2, a1
    li	a1, 120
    mv	s1, a2
    call	asmx_arm_register
    beqz	a0, .LBB12_37
# %bb.11:                               # %next.869
    beqz	s9, .LBB12_13
# %bb.12:                               # %next.869
    li	a1, 8
    j	.LBB12_14
.LBB12_13:
    li	a1, 24
.LBB12_14:                              # %next.869
    add	a1, a1, s10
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
    lbu	a2, 0(a1)
    addi	a3, a2, -121
    zext.b	a3, a3
    li	a4, 254
    bltu	a3, a4, .LBB12_37
# %bb.15:                               # %next.885
    mv	s4, a0
    zext.b	s5, a2
    mv	a0, a1
    mv	a1, s5
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB12_37
# %bb.16:                               # %next.894
    mv	s2, a0
    mv	a0, s3
    call	strlen
    lbu	a1, 1(s10)
    lbu	a2, 0(s10)
    lbu	a3, 5(s10)
    lbu	a4, 6(s10)
    lbu	a5, 7(s10)
    lbu	a6, 4(s10)
    lbu	a7, 2(s10)
    lbu	t0, 3(s10)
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
    add	a5, a1, a0
    lbu	a4, 0(a5)
    beqz	a4, .LBB12_22
# %bb.17:                               # %next.906
    li	a0, 119
    bne	s5, a0, .LBB12_37
# %bb.18:                               # %next.908
    mv	a1, s7
    mv	a2, s4
    mv	a3, s9
    li	a6, 104
    li	a0, -1
    beq	a4, a6, .LBB12_20
# %bb.19:                               # %next.908
    li	a6, 98
    bne	a4, a6, .LBB12_38
.LBB12_20:                              # %next.917
    lbu	a5, 1(a5)
    bnez	a5, .LBB12_38
# %bb.21:
    addi	a4, a4, -104
    seqz	s3, a4
    j	.LBB12_23
.LBB12_22:
    addi	a0, s5, -119
    seqz	a0, a0
    xori	s3, a0, 3
    li	a0, -1
    mv	a1, s7
    mv	a2, s4
    mv	a3, s9
.LBB12_23:                              # %bb.apply
    lbu	a4, 89(a1)
    lbu	a5, 88(a1)
    lbu	a6, 93(a1)
    lbu	a7, 94(a1)
    lbu	t0, 95(a1)
    lbu	t1, 92(a1)
    lbu	t2, 90(a1)
    lbu	t3, 91(a1)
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
    or	s9, a5, a4
    beqz	a3, .LBB12_30
# %bb.24:                               # %next.929
    bnez	s9, .LBB12_38
# %bb.25:                               # %next.931
    lbu	a3, 81(a1)
    lbu	a4, 80(a1)
    lbu	a5, 85(a1)
    lbu	a6, 86(a1)
    lbu	a7, 87(a1)
    lbu	t0, 84(a1)
    lbu	t1, 82(a1)
    lbu	a1, 83(a1)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a1, a1, 24
    or	a1, a1, t1
    or	a4, a4, a5
    or	a1, a1, a3
    slli	a4, a4, 32
    or	a1, a1, a4
    beqz	a1, .LBB12_38
# %bb.26:                               # %next.935
    lbu	a1, 0(s2)
    li	a3, 48
    beq	a1, a3, .LBB12_38
# %bb.27:                               # %next.941
    mv	a1, a2
    mv	a0, s2
    call	asmx_streq
    mv	a1, a0
    li	a0, -1
    bnez	a1, .LBB12_38
# %bb.28:                               # %next.948
    li	a0, 1
    sb	zero, 92(s7)
    sb	zero, 93(s7)
    sb	zero, 94(s7)
    sb	zero, 95(s7)
    sb	a0, 88(s7)
    sb	zero, 89(s7)
    sb	zero, 90(s7)
    sb	zero, 91(s7)
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 100(s7)
    sb	a5, 101(s7)
    sb	a6, 102(s7)
    sb	a7, 103(s7)
    sb	s4, 96(s7)
    sb	a0, 97(s7)
    sb	a1, 98(s7)
    sb	a2, 99(s7)
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 108(s7)
    sb	a5, 109(s7)
    sb	a6, 110(s7)
    sb	a7, 111(s7)
    sb	s2, 104(s7)
    sb	a0, 105(s7)
    sb	a1, 106(s7)
    sb	a2, 107(s7)
    sb	zero, 116(s7)
    sb	zero, 117(s7)
    sb	zero, 118(s7)
    sb	zero, 119(s7)
    sb	s3, 112(s7)
    sb	zero, 113(s7)
    sb	zero, 114(s7)
    sb	zero, 115(s7)
    mv	a6, s6
    srli	a0, s6, 8
    srli	a1, s6, 16
    srli	a2, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a7, s6, 48
    srli	t0, s6, 56
    sb	a4, 124(s7)
    sb	a5, 125(s7)
    sb	a7, 126(s7)
    sb	t0, 127(s7)
    sb	s6, 120(s7)
    sb	a0, 121(s7)
    sb	a1, 122(s7)
    sb	a2, 123(s7)
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(reservation_observed)
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(reservation_zero)
    ld	a2, %pcrel_lo(.Lpcrel_hi23)(a0)
    ld	a4, %pcrel_lo(.Lpcrel_hi24)(a1)
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(reservation_load)
    ld	a7, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s0
    mv	a1, s1
    mv	a3, s4
    mv	a5, s3
    sd	zero, 0(sp)
    call	asmx_native_atomic_emit
    li	a1, 120
    beq	s5, a1, .LBB12_39
# %bb.29:                               # %next.948
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(reservation_lr32)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    j	.LBB12_40
.LBB12_30:                              # %bb.store
    beqz	s9, .LBB12_38
# %bb.31:                               # %next.1001
    lbu	a3, 113(a1)
    lbu	a4, 112(a1)
    lbu	a5, 117(a1)
    lbu	a6, 118(a1)
    lbu	a7, 119(a1)
    lbu	t0, 116(a1)
    lbu	t1, 114(a1)
    lbu	t2, 115(a1)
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
    bne	a3, s3, .LBB12_38
# %bb.32:                               # %next.1008
    lbu	a0, 97(a1)
    lbu	a3, 96(a1)
    lbu	a4, 101(a1)
    lbu	a5, 102(a1)
    lbu	a6, 103(a1)
    lbu	a7, 100(a1)
    lbu	t0, 98(a1)
    lbu	a1, 99(a1)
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
    slli	a1, a3, 32
    or	a1, a1, a0
    mv	a0, a2
    call	asmx_streq
    beqz	a0, .LBB12_37
# %bb.33:                               # %next.1017
    lbu	a0, 1(s8)
    lbu	a1, 0(s8)
    lbu	a2, 5(s8)
    lbu	a3, 6(s8)
    lbu	a4, 7(s8)
    lbu	a5, 4(s8)
    lbu	a6, 2(s8)
    lbu	a7, 3(s8)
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
    li	a1, 119
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB12_37
# %bb.34:                               # %next.1027
    lbu	a1, 0(a0)
    li	a2, 48
    beq	a1, a2, .LBB12_37
# %bb.35:                               # %next.1033
    mv	s5, a0
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB12_37
# %bb.36:                               # %next.1040
    mv	a0, s5
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB12_42
.LBB12_37:
    li	a0, -1
.LBB12_38:                              # %common.ret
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
    addi	sp, sp, 112
    .cfi_def_cfa_offset 0
    ret
.LBB12_39:
    .cfi_restore_state
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(reservation_lr64)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
.LBB12_40:                              # %next.948
    mv	a2, s1
    mv	a3, s2
.LBB12_41:                              # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB12_38
.LBB12_42:                              # %next.1047
    li	a0, 2
    bne	s9, a0, .LBB12_44
# %bb.43:                               # %next.1051
    lbu	a1, 129(s7)
    lbu	a2, 128(s7)
    lbu	a3, 133(s7)
    lbu	a4, 134(s7)
    lbu	a5, 135(s7)
    lbu	a6, 132(s7)
    lbu	a7, 130(s7)
    lbu	a0, 131(s7)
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
    mv	a1, s2
    call	asmx_streq
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB12_38
.LBB12_44:                              # %bb.exchange
    lbu	a1, 121(s7)
    lbu	a2, 120(s7)
    lbu	a3, 122(s7)
    lbu	a4, 123(s7)
    slli	a1, a1, 8
    lbu	a5, 125(s7)
    lbu	a6, 126(s7)
    lbu	a7, 127(s7)
    lbu	a0, 124(s7)
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a0, a0, a5
    or	a2, a7, a6
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a0, a0, 32
    or	a1, a1, s6
    or	a6, a0, a1
    li	a0, 3
    bne	a6, a0, .LBB12_46
# %bb.45:                               # %bb.exchange
    li	a6, 4
.LBB12_46:                              # %bb.exchange
    sb	zero, 92(s7)
    sb	zero, 93(s7)
    sb	zero, 94(s7)
    sb	zero, 95(s7)
    sb	a0, 88(s7)
    sb	zero, 89(s7)
    sb	zero, 90(s7)
    sb	zero, 91(s7)
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a7, s5, 56
    sb	a3, 140(s7)
    sb	a4, 141(s7)
    sb	a5, 142(s7)
    sb	a7, 143(s7)
    sb	s5, 136(s7)
    sb	a0, 137(s7)
    sb	a1, 138(s7)
    sb	a2, 139(s7)
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(reservation_observed)
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(reservation_received)
.Lpcrel_hi30:
    auipc	a3, %got_pcrel_hi(reservation_cas)
    ld	a2, %pcrel_lo(.Lpcrel_hi29)(a1)
    ld	t0, %pcrel_lo(.Lpcrel_hi28)(a0)
    ld	a7, %pcrel_lo(.Lpcrel_hi30)(a3)
    mv	a0, s0
    mv	a1, s1
    mv	a3, s4
    mv	a4, s2
    mv	a5, s3
    sd	t0, 0(sp)
    call	asmx_native_atomic_emit
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(reservation_status)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
    mv	a2, s1
    mv	a3, s5
    j	.LBB12_41
.Lfunc_end12:
    .size	reserve_arm_memory, .Lfunc_end12-reserve_arm_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_reservation      # -- Begin function asmx_lower_arm_reservation
    .p2align	1
    .type	asmx_lower_arm_reservation,@function
asmx_lower_arm_reservation:             # @asmx_lower_arm_reservation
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
    mv	s1, a3
    mv	s0, a1
    lbu	a1, 89(a4)
    lbu	a3, 88(a4)
    lbu	a5, 93(a4)
    lbu	a6, 94(a4)
    lbu	a7, 95(a4)
    lbu	t0, 92(a4)
    lbu	t1, 90(a4)
    lbu	t2, 91(a4)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a3, a3, a5
    or	a1, a6, a1
    slli	a3, a3, 32
    or	s6, a3, a1
    li	a1, 3
    bne	s6, a1, .LBB13_2
# %bb.1:                                # %bb.retry
    li	a3, 2
    mv	a0, a2
    mv	a1, s1
    mv	a2, a4
    mv	a4, s0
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
    tail	reserve_retry
.LBB13_2:                               # %next.1120
    .cfi_restore_state
    .cfi_remember_state
    mv	s2, a0
    mv	s5, a4
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a3, 5(a2)
    lbu	a4, 6(a2)
    lbu	a5, 7(a2)
    lbu	a6, 4(a2)
    lbu	a7, 2(a2)
    mv	s7, a2
    lbu	a2, 3(a2)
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
    auipc	a0, %got_pcrel_hi(reservation_a64_ldxr)
    ld	s3, %pcrel_lo(.Lpcrel_hi32)(a0)
    li	a2, 4
    mv	a0, s4
    mv	a1, s3
    call	strncmp
    beqz	a0, .LBB13_10
# %bb.3:                                # %next.1131
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(reservation_a64_ldaxr)
    ld	s3, %pcrel_lo(.Lpcrel_hi33)(a0)
    li	a2, 5
    mv	a0, s4
    mv	a1, s3
    call	strncmp
    beqz	a0, .LBB13_11
# %bb.4:                                # %next.1140
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(reservation_a64_stxr)
    ld	s3, %pcrel_lo(.Lpcrel_hi34)(a0)
    li	a2, 4
    mv	a0, s4
    mv	a1, s3
    call	strncmp
    beqz	a0, .LBB13_12
# %bb.5:                                # %next.1149
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(reservation_a64_stlxr)
    ld	s3, %pcrel_lo(.Lpcrel_hi35)(a0)
    li	a2, 5
    mv	a0, s4
    mv	a1, s3
    call	strncmp
    beqz	a0, .LBB13_13
# %bb.6:                                # %next.1158
    li	a1, 1
    mv	a2, s5
    beq	s6, a1, .LBB13_15
# %bb.7:                                # %next.1158
    bnez	s6, .LBB13_16
# %bb.8:                                # %next.1164
    lbu	a0, 0(s4)
    li	a1, 46
    bne	a0, a1, .LBB13_17
# %bb.9:
    li	a0, 0
    j	.LBB13_18
.LBB13_10:
    li	a7, 0
    li	a6, 1
    j	.LBB13_14
.LBB13_11:
    li	a6, 1
    li	a7, 1
    j	.LBB13_14
.LBB13_12:
    li	a6, 0
    li	a7, 0
    j	.LBB13_14
.LBB13_13:
    li	a6, 0
    li	a7, 2
.LBB13_14:                              # %bb.emit
    mv	a4, s5
    mv	a2, s7
    mv	a0, s2
    mv	a1, s0
    mv	a3, s1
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
    tail	reserve_arm_memory
.LBB13_15:                              # %bb.alu
    .cfi_restore_state
    .cfi_remember_state
    mv	a0, s7
    li	a3, 2
    mv	a1, s1
    mv	a4, s0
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
    tail	reserve_prepare
.LBB13_16:
    .cfi_restore_state
    li	a0, -1
    j	.LBB13_18
.LBB13_17:                              # %next.1170
    lbu	a0, 81(a2)
    lbu	a1, 80(a2)
    lbu	a3, 85(a2)
    lbu	a4, 86(a2)
    lbu	a5, 87(a2)
    lbu	a6, 84(a2)
    lbu	a7, 82(a2)
    lbu	t0, 83(a2)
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
    mv	s0, a2
    call	free
    li	a0, 0
    sb	zero, 84(s0)
    sb	zero, 85(s0)
    sb	zero, 86(s0)
    sb	zero, 87(s0)
    sb	zero, 80(s0)
    sb	zero, 81(s0)
    sb	zero, 82(s0)
    sb	zero, 83(s0)
    sb	zero, 92(s0)
    sb	zero, 93(s0)
    sb	zero, 94(s0)
    sb	zero, 95(s0)
    sb	zero, 88(s0)
    sb	zero, 89(s0)
    sb	zero, 90(s0)
    sb	zero, 91(s0)
.LBB13_18:                              # %common.ret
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
.Lfunc_end13:
    .size	asmx_lower_arm_reservation, .Lfunc_end13-asmx_lower_arm_reservation
    .cfi_endproc
                                        # -- End function
    .type	reservation_alu,@object         # @reservation_alu
    .section	.rodata,"a",@progbits
    .globl	reservation_alu
reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"
    .size	reservation_alu, 73

    .type	reservation_acquire,@object     # @reservation_acquire
    .globl	reservation_acquire
reservation_acquire:
    .asciz	".aq"
    .size	reservation_acquire, 4

    .type	reservation_release,@object     # @reservation_release
    .globl	reservation_release
reservation_release:
    .asciz	".rl"
    .size	reservation_release, 4

    .type	reservation_full,@object        # @reservation_full
    .globl	reservation_full
reservation_full:
    .asciz	".aqrl"
    .size	reservation_full, 6

    .type	reservation_bnez,@object        # @reservation_bnez
    .globl	reservation_bnez
reservation_bnez:
    .asciz	"bnez"
    .size	reservation_bnez, 5

    .type	reservation_bne,@object         # @reservation_bne
    .globl	reservation_bne
reservation_bne:
    .asciz	"bne"
    .size	reservation_bne, 4

    .type	reservation_cbnz,@object        # @reservation_cbnz
    .globl	reservation_cbnz
reservation_cbnz:
    .asciz	"cbnz"
    .size	reservation_cbnz, 5

    .type	reservation_a64_ldxr,@object    # @reservation_a64_ldxr
    .globl	reservation_a64_ldxr
reservation_a64_ldxr:
    .asciz	"ldxr"
    .size	reservation_a64_ldxr, 5

    .type	reservation_a64_ldaxr,@object   # @reservation_a64_ldaxr
    .globl	reservation_a64_ldaxr
reservation_a64_ldaxr:
    .asciz	"ldaxr"
    .size	reservation_a64_ldaxr, 6

    .type	reservation_a64_stxr,@object    # @reservation_a64_stxr
    .globl	reservation_a64_stxr
reservation_a64_stxr:
    .asciz	"stxr"
    .size	reservation_a64_stxr, 5

    .type	reservation_a64_stlxr,@object   # @reservation_a64_stlxr
    .globl	reservation_a64_stlxr
reservation_a64_stlxr:
    .asciz	"stlxr"
    .size	reservation_a64_stlxr, 6

    .type	reservation_load,@object        # @reservation_load
    .globl	reservation_load
reservation_load:
    .asciz	"load"
    .size	reservation_load, 5

    .type	reservation_cas,@object         # @reservation_cas
    .globl	reservation_cas
reservation_cas:
    .asciz	"cas"
    .size	reservation_cas, 4

    .type	reservation_zero,@object        # @reservation_zero
    .globl	reservation_zero
reservation_zero:
    .asciz	"0"
    .size	reservation_zero, 2

    .type	reservation_observed,@object    # @reservation_observed
    .globl	reservation_observed
reservation_observed:
    .asciz	"__asmx_lr_value"
    .size	reservation_observed, 16

    .type	reservation_received,@object    # @reservation_received
    .globl	reservation_received
reservation_received:
    .asciz	"__asmx_sc_value"
    .size	reservation_received, 16

    .type	reservation_lr64,@object        # @reservation_lr64
    .globl	reservation_lr64
reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"
    .size	reservation_lr64, 29

    .type	reservation_lr32,@object        # @reservation_lr32
    .globl	reservation_lr32
reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"
    .size	reservation_lr32, 31

    .type	reservation_lr32s,@object       # @reservation_lr32s
    .globl	reservation_lr32s
reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"
    .size	reservation_lr32s, 32

    .type	reservation_status,@object      # @reservation_status
    .globl	reservation_status
reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"
    .size	reservation_status, 45

    .section	".note.GNU-stack","",@progbits
