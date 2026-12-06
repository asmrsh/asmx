    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	emit_call_text                  # -- Begin function emit_call_text
    .p2align	1
    .type	emit_call_text,@function
emit_call_text:                         # @emit_call_text
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    mv	a2, a0
    mv	a0, a1
    mv	a1, a2
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end0:
    .size	emit_call_text, .Lfunc_end0-emit_call_text
                                        # -- End function
    .globl	asmx_emit_call                  # -- Begin function asmx_emit_call
    .p2align	1
    .type	asmx_emit_call,@function
asmx_emit_call:                         # @asmx_emit_call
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
    mv	s1, a2
    mv	s0, a3
    beqz	a2, .LBB1_9
# %bb.1:
    li	s7, 2
    li	a3, 8
.LBB1_2:                                # %bb.signature
    sltu	a2, a1, s7
    or	a2, a2, a1
    andi	t0, a2, 1
    li	a2, 1
    bnez	t0, .LBB1_13
# %bb.3:                                # %next.42
    mv	s6, a1
    mv	s4, a4
    mv	s3, a5
    mv	s2, a6
    mv	s8, a7
    mv	s9, a0
    add	a0, a0, a3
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
    or	s5, a2, a0
    addi	a1, s0, 112
    mv	a0, s5
    call	asmx_find_contract
    beqz	a0, .LBB1_12
# %bb.4:                                # %next.58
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
    addi	a1, a1, -6
    seqz	a1, a1
    bne	s1, a1, .LBB1_12
# %bb.5:                                # %next.67
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 10(a0)
    lbu	a4, 11(a0)
    slli	a1, a1, 8
    lbu	a5, 13(a0)
    lbu	a6, 14(a0)
    lbu	a7, 15(a0)
    lbu	t0, 12(a0)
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
    sub	a3, s6, s7
    or	a1, a1, a2
    srli	a3, a3, 1
    bne	a3, a1, .LBB1_12
# %bb.6:                                # %next.79
    mv	s6, a0
    addi	a3, s0, 104
    addi	a4, s0, 120
    sext.w	a1, a1
    mv	a0, s5
    li	a2, 0
    call	asmx_reference_function
    li	a2, 1
    beqz	a0, .LBB1_13
# %bb.7:                                # %next.91
    ld	t0, 112(sp)
    slli	a0, s7, 3
    add	a0, a0, s9
    beqz	s1, .LBB1_15
# %bb.8:
    li	a3, 0
    j	.LBB1_16
.LBB1_9:                                # %next.21
    li	s7, 4
    li	a2, 1
    bltu	a1, s7, .LBB1_13
# %bb.10:                               # %next.25
    lbu	a3, 17(a0)
    lbu	t0, 16(a0)
    lbu	t1, 21(a0)
    lbu	t2, 22(a0)
    lbu	t3, 23(a0)
    lbu	t4, 20(a0)
    lbu	t5, 18(a0)
    lbu	t6, 19(a0)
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
    bne	a3, t0, .LBB1_13
# %bb.11:
    li	a3, 24
    j	.LBB1_2
.LBB1_12:                               # %bb.invalid_signature
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a6, s5, 56
    sb	a3, 132(s0)
    sb	a4, 133(s0)
    sb	a5, 134(s0)
    sb	a6, 135(s0)
    sb	s5, 128(s0)
    sb	a0, 129(s0)
    sb	a1, 130(s0)
    sb	a2, 131(s0)
    li	a2, 2
.LBB1_13:                               # %common.ret
    mv	a0, a2
.LBB1_14:                               # %common.ret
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
    addi	sp, sp, 112
    .cfi_def_cfa_offset 0
    ret
.LBB1_15:                               # %next.98
    .cfi_restore_state
    lbu	a1, 9(s9)
    lbu	a2, 8(s9)
    lbu	a3, 13(s9)
    lbu	a4, 14(s9)
    lbu	a5, 15(s9)
    lbu	a6, 12(s9)
    lbu	a7, 10(s9)
    lbu	t1, 11(s9)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t1, t1, 24
    or	a3, t1, a7
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a3, a2, a1
.LBB1_16:                               # %bb.emit
    mv	a1, s6
    mv	a2, s5
    mv	a4, s0
    mv	a5, s4
    mv	a6, s3
    mv	a7, s2
    sd	s8, 0(sp)
    sd	t0, 8(sp)
    call	asmx_emit_bound_call
    j	.LBB1_14
.Lfunc_end1:
    .size	asmx_emit_call, .Lfunc_end1-asmx_emit_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_indirect_call         # -- Begin function asmx_emit_indirect_call
    .p2align	1
    .type	asmx_emit_indirect_call,@function
asmx_emit_indirect_call:                # @asmx_emit_indirect_call
    .cfi_startproc
# %bb.0:                                # %entry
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
    beqz	a2, .LBB2_2
# %bb.1:                                # %entry
    li	s3, 4
    j	.LBB2_3
.LBB2_2:
    li	s3, 6
.LBB2_3:                                # %entry
    sltu	t0, a1, s3
    or	t0, a1, t0
    andi	t0, t0, 1
    bnez	t0, .LBB2_13
# %bb.4:                                # %next.148
    beqz	a2, .LBB2_6
# %bb.5:
    sd	zero, 48(sp)                    # 8-byte Folded Spill
    j	.LBB2_8
.LBB2_6:                                # %next.150
    lbu	t0, 17(a0)
    lbu	t1, 16(a0)
    lbu	t2, 21(a0)
    lbu	t3, 22(a0)
    lbu	t4, 23(a0)
    lbu	t5, 20(a0)
    lbu	t6, 18(a0)
    lbu	s0, 19(a0)
    slli	t0, t0, 8
    or	t0, t0, t1
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t1, t2, t5
    or	t2, t4, t3
    slli	t6, t6, 16
    slli	s0, s0, 24
    or	t3, s0, t6
    or	t1, t2, t1
    or	t0, t3, t0
    slli	t1, t1, 32
    or	t0, t1, t0
    lbu	t0, 0(t0)
    li	t1, 44
    bne	t0, t1, .LBB2_13
# %bb.7:
    lbu	t0, 9(a0)
    lbu	t1, 8(a0)
    lbu	t2, 13(a0)
    lbu	t3, 14(a0)
    lbu	t4, 15(a0)
    lbu	t5, 12(a0)
    lbu	t6, 10(a0)
    lbu	s0, 11(a0)
    slli	t0, t0, 8
    or	t0, t0, t1
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t1, t2, t5
    or	t2, t4, t3
    slli	t6, t6, 16
    slli	s0, s0, 24
    or	t3, s0, t6
    or	t1, t2, t1
    or	t0, t3, t0
    slli	t1, t1, 32
    or	t0, t1, t0
    sd	t0, 48(sp)                      # 8-byte Folded Spill
.LBB2_8:                                # %bb.fetch
    slli	s1, s3, 3
    add	s1, s1, a0
    lbu	a0, -15(s1)
    lbu	t0, -16(s1)
    lbu	t1, -11(s1)
    lbu	t2, -10(s1)
    lbu	t3, -9(s1)
    lbu	t4, -12(s1)
    lbu	t5, -14(s1)
    lbu	t6, -13(s1)
    slli	a0, a0, 8
    or	a0, a0, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t6, t5
    or	t0, t1, t0
    or	a0, t2, a0
    slli	t0, t0, 32
    or	a0, t0, a0
    lbu	a0, 0(a0)
    li	t0, 44
    bne	a0, t0, .LBB2_13
# %bb.9:                                # %next.178
    lbu	a0, -23(s1)
    lbu	t0, -22(s1)
    lbu	t1, -21(s1)
    lbu	t2, -24(s1)
    lbu	t3, -19(s1)
    lbu	t4, -18(s1)
    lbu	t5, -17(s1)
    lbu	t6, -20(s1)
    slli	a0, a0, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a0, a0, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    lbu	s5, -8(s1)
    lbu	s6, -7(s1)
    lbu	s8, -6(s1)
    lbu	s0, -5(s1)
    lbu	t4, -4(s1)
    sd	t4, 40(sp)                      # 8-byte Folded Spill
    lbu	s7, -3(s1)
    lbu	s10, -2(s1)
    lbu	s11, -1(s1)
    or	t0, t1, t0
    or	t1, t3, t2
    or	a0, t0, a0
    slli	t1, t1, 32
    or	a0, t1, a0
    addi	t0, a3, 112
    mv	s4, a1
    mv	a1, t0
    sd	a7, 56(sp)                      # 8-byte Folded Spill
    sd	a6, 32(sp)                      # 8-byte Folded Spill
    sd	a5, 64(sp)                      # 8-byte Folded Spill
    sd	a4, 24(sp)                      # 8-byte Folded Spill
    mv	s9, a3
    mv	s2, a2
    call	asmx_find_contract
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB2_13
# %bb.10:                               # %next.192
    lbu	a6, 9(a0)
    lbu	a7, 8(a0)
    lbu	t0, 10(a0)
    lbu	t1, 11(a0)
    slli	a6, a6, 8
    lbu	t2, 13(a0)
    lbu	t3, 14(a0)
    lbu	t4, 15(a0)
    lbu	t5, 12(a0)
    or	a6, a6, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a7, t1, t0
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t2, t5
    or	t1, t4, t3
    or	a6, a7, a6
    or	a7, t1, t0
    slli	a7, a7, 32
    sub	a5, s4, s3
    or	a6, a7, a6
    srli	a5, a5, 1
    bne	a5, a6, .LBB2_13
# %bb.11:                               # %next.204
    lbu	a5, 1(a0)
    lbu	a6, 0(a0)
    lbu	a7, 5(a0)
    lbu	t0, 6(a0)
    lbu	t1, 7(a0)
    lbu	t2, 4(a0)
    lbu	t3, 2(a0)
    lbu	t4, 3(a0)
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
    addi	a5, a5, -6
    seqz	a5, a5
    bne	s2, a5, .LBB2_13
# %bb.12:                               # %next.213
    mv	a2, s9
    slli	s6, s6, 8
    slli	s8, s8, 16
    slli	s0, s0, 24
    or	a4, s6, s5
    or	a5, s0, s8
    slli	s7, s7, 8
    or	a4, a4, a5
    ld	a5, 40(sp)                      # 8-byte Folded Reload
    or	a5, s7, a5
    slli	s10, s10, 16
    slli	s11, s11, 24
    or	a6, s11, s10
    lui	a7, 2
    or	a5, a6, a5
    addi	s3, a7, 384
    slli	a5, a5, 32
    add	s3, s3, a1
    or	a1, a5, a4
    addi	s5, s3, 48
    mv	s10, a0
    mv	a0, a1
    mv	a1, s5
    call	asmx_read_operand
    beqz	a0, .LBB2_15
.LBB2_13:                               # %common.ret
    li	a0, 1
.LBB2_14:                               # %common.ret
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
.LBB2_15:                               # %next.226
    .cfi_restore_state
    lbu	a0, 17(s9)
    lbu	a2, 18(s9)
    lbu	a3, 19(s9)
    lbu	a4, 16(s9)
    lbu	a5, 21(s9)
    lbu	a6, 22(s9)
    lbu	a7, 23(s9)
    lbu	t0, 20(s9)
    slli	a0, a0, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a0, a0, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    or	a2, a2, a3
    or	a4, a4, a5
    or	a0, a0, a2
    slli	a4, a4, 32
    or	s4, a4, a0
    addi	a0, s4, 1
    srli	a2, a0, 32
    srli	a3, a0, 8
    srli	a4, a0, 24
    srli	a5, a0, 16
    srli	a6, a0, 40
    srli	a7, a0, 56
    srli	t0, a0, 48
    sb	a2, 20(s9)
    sb	a6, 21(s9)
    sb	t0, 22(s9)
    sb	a7, 23(s9)
    sb	a0, 16(s9)
    sb	a3, 17(s9)
    sb	a5, 18(s9)
    sb	a4, 19(s9)
    li	a2, 3
    li	a5, 1
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    mv	a1, s3
    mv	a3, s5
    mv	a4, s4
    call	asmx_render_cast
    lbu	a0, 9(s9)
    lbu	a1, 8(s9)
    lbu	a2, 13(s9)
    lbu	a3, 14(s9)
    lbu	a4, 15(s9)
    lbu	a5, 12(s9)
    lbu	a6, 10(s9)
    lbu	a7, 11(s9)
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
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    call	fputs
    ld	s7, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 64(sp)                      # 8-byte Folded Reload
    ld	s5, 32(sp)                      # 8-byte Folded Reload
    ld	a4, 56(sp)                      # 8-byte Folded Reload
    li	a1, -1
    beq	a0, a1, .LBB2_13
# %bb.16:                               # %next.255
    ld	s0, 176(sp)
    addi	s2, s3, 128
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a3, 4(s3)
    sb	a5, 5(s3)
    sb	a6, 6(s3)
    sb	a7, 7(s3)
    sb	s4, 0(s3)
    sb	a0, 1(s3)
    sb	a1, 2(s3)
    sb	a2, 3(s3)
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(call_pointer)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s2
    mv	a2, s3
    li	a3, 0
    mv	s8, a4
    call	asmx_render
    mv	a0, s1
    mv	a1, s10
    mv	a2, s2
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    mv	a4, s9
    mv	a5, s7
    mv	a6, s6
    mv	a7, s5
    sd	s8, 0(sp)
    sd	s0, 8(sp)
    call	asmx_emit_bound_call
    j	.LBB2_14
.Lfunc_end2:
    .size	asmx_emit_indirect_call, .Lfunc_end2-asmx_emit_indirect_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_bound_call            # -- Begin function asmx_emit_bound_call
    .p2align	1
    .type	asmx_emit_bound_call,@function
asmx_emit_bound_call:                   # @asmx_emit_bound_call
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -352
    .cfi_def_cfa_offset 352
    sd	ra, 344(sp)                     # 8-byte Folded Spill
    sd	s0, 336(sp)                     # 8-byte Folded Spill
    sd	s1, 328(sp)                     # 8-byte Folded Spill
    sd	s2, 320(sp)                     # 8-byte Folded Spill
    sd	s3, 312(sp)                     # 8-byte Folded Spill
    sd	s4, 304(sp)                     # 8-byte Folded Spill
    sd	s5, 296(sp)                     # 8-byte Folded Spill
    sd	s6, 288(sp)                     # 8-byte Folded Spill
    sd	s7, 280(sp)                     # 8-byte Folded Spill
    sd	s8, 272(sp)                     # 8-byte Folded Spill
    sd	s9, 264(sp)                     # 8-byte Folded Spill
    sd	s10, 256(sp)                    # 8-byte Folded Spill
    sd	s11, 248(sp)                    # 8-byte Folded Spill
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
    sd	a7, 152(sp)                     # 8-byte Folded Spill
    mv	s5, a6
    sd	a3, 24(sp)                      # 8-byte Folded Spill
    mv	s11, a0
    ld	a0, 360(sp)
    lbu	t5, 0(a1)
    lbu	t6, 1(a1)
    lbu	s4, 2(a1)
    lbu	s6, 3(a1)
    lbu	a6, 9(a1)
    lbu	s7, 4(a1)
    lbu	s8, 5(a1)
    lbu	s9, 6(a1)
    lbu	s10, 7(a1)
    lbu	t3, 8(a1)
    lbu	t4, 10(a1)
    lbu	a3, 11(a1)
    lbu	t0, 13(a1)
    slli	t2, a6, 8
    lbu	t1, 12(a1)
    lbu	a6, 14(a1)
    sd	a1, 112(sp)                     # 8-byte Folded Spill
    lbu	a7, 15(a1)
    or	t2, t2, t3
    slli	t4, t4, 16
    slli	a3, a3, 24
    slli	t0, t0, 8
    or	t3, a3, t4
    or	t0, t0, t1
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    lbu	a3, 9(a4)
    or	a1, a1, t0
    lbu	a7, 10(a4)
    lbu	t1, 8(a4)
    lbu	a6, 11(a4)
    or	t0, t3, t2
    slli	a1, a1, 32
    or	a1, a1, t0
    sd	a1, 192(sp)                     # 8-byte Folded Spill
    slli	a3, a3, 8
    slli	t0, a7, 16
    lbu	t2, 13(a4)
    slli	a6, a6, 24
    lbu	a1, 12(a4)
    lbu	t3, 14(a4)
    lbu	a7, 15(a4)
    or	a3, a3, t1
    or	s0, a6, t0
    or	s0, s0, a3
    slli	t2, t2, 8
    or	a6, t2, a1
    lbu	a1, 1(a4)
    slli	t3, t3, 16
    slli	a7, a7, 24
    or	a7, a7, t3
    lbu	a3, 0(a4)
    lbu	t1, 2(a4)
    lbu	t2, 3(a4)
    or	s3, a7, a6
    slli	a1, a1, 8
    lbu	t3, 5(a4)
    lbu	a6, 6(a4)
    lbu	a7, 4(a4)
    sd	a4, 208(sp)                     # 8-byte Folded Spill
    lbu	t0, 7(a4)
    slli	a4, t1, 16
    slli	t2, t2, 24
    or	a1, a1, a3
    or	a4, t2, a4
    slli	t3, t3, 8
    slli	a6, a6, 16
    slli	t0, t0, 24
    lbu	a3, 0(a5)
    sd	a3, 176(sp)                     # 8-byte Folded Spill
    sd	a5, 184(sp)                     # 8-byte Folded Spill
    lbu	a3, 3(a5)
    sd	a3, 160(sp)                     # 8-byte Folded Spill
    sd	a2, 32(sp)                      # 8-byte Folded Spill
    lbu	a5, 0(a2)
    or	a2, t3, a7
    or	a3, t0, a6
    or	s1, a4, a1
    or	a2, a2, a3
    slli	s3, s3, 32
    slli	s2, a2, 32
    sd	a5, 40(sp)                      # 8-byte Folded Spill
    sd	t5, 104(sp)                     # 8-byte Folded Spill
    sd	t6, 96(sp)                      # 8-byte Folded Spill
    sd	s4, 88(sp)                      # 8-byte Folded Spill
    sd	s6, 80(sp)                      # 8-byte Folded Spill
    sd	s7, 72(sp)                      # 8-byte Folded Spill
    sd	s8, 64(sp)                      # 8-byte Folded Spill
    sd	s9, 56(sp)                      # 8-byte Folded Spill
    sd	s10, 48(sp)                     # 8-byte Folded Spill
    beqz	a0, .LBB3_2
# %bb.1:                                # %next.328
    call	asmx_target_class
    slli	a0, a0, 32
    srli	a0, a0, 32
    sd	a0, 128(sp)                     # 8-byte Folded Spill
    j	.LBB3_3
.LBB3_2:
    sd	zero, 128(sp)                   # 8-byte Folded Spill
.LBB3_3:                                # %bb.workspace
    lui	a0, 2
    or	a1, s3, s0
    sd	a1, 200(sp)                     # 8-byte Folded Spill
    addi	a1, a0, 392
    or	a2, s2, s1
    sd	a2, 136(sp)                     # 8-byte Folded Spill
    add	a1, a1, s5
    add	a0, a0, s5
    sd	a0, 120(sp)                     # 8-byte Folded Spill
    addi	s8, a1, -8
    sd	a1, 240(sp)                     # 8-byte Folded Spill
    addi	a0, a1, 40
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    lbu	a0, 160(sp)                     # 8-byte Folded Reload
    sd	a0, 168(sp)                     # 8-byte Folded Spill
    sd	s5, 224(sp)                     # 8-byte Folded Spill
    ld	a0, 192(sp)                     # 8-byte Folded Reload
    sd	s8, 16(sp)                      # 8-byte Folded Spill
    beqz	a0, .LBB3_15
# %bb.4:                                # %next.344.lr.ph
    ld	s1, 112(sp)                     # 8-byte Folded Reload
    addi	s1, s1, 16
    ld	s10, 120(sp)                    # 8-byte Folded Reload
    ld	s3, 192(sp)                     # 8-byte Folded Reload
    j	.LBB3_6
.LBB3_5:                                # %bb.advance
                                        #   in Loop: Header=BB3_6 Depth=1
    addi	s3, s3, -1
    addi	s1, s1, 8
    addi	s10, s10, 8
    addi	s11, s11, 16
    ld	s5, 224(sp)                     # 8-byte Folded Reload
    ld	s8, 240(sp)                     # 8-byte Folded Reload
    addi	s8, s8, -8
    beqz	s3, .LBB3_15
.LBB3_6:                                # %next.344
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s11)
    lbu	a1, 0(s11)
    lbu	a2, 5(s11)
    lbu	a3, 6(s11)
    lbu	a4, 7(s11)
    lbu	a5, 4(s11)
    lbu	a6, 2(s11)
    lbu	a7, 3(s11)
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
    li	a1, 1
    sd	a1, 216(sp)                     # 8-byte Folded Spill
    li	a1, 44
    bne	a0, a1, .LBB3_53
# %bb.7:                                # %next.357
                                        #   in Loop: Header=BB3_6 Depth=1
    sd	s3, 232(sp)                     # 8-byte Folded Spill
    lbu	a0, 9(s11)
    lbu	a1, 10(s11)
    lbu	a2, 11(s11)
    lbu	a3, 8(s11)
    lbu	a4, 12(s11)
    lbu	a5, 13(s11)
    lbu	a6, 14(s11)
    lbu	a7, 15(s11)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    lbu	a2, 0(s1)
    lbu	a3, 1(s1)
    lbu	a5, 4(s1)
    lbu	a6, 5(s1)
    lbu	a7, 6(s1)
    lbu	t0, 7(s1)
    or	a1, a1, a4
    lbu	a4, 2(s1)
    lbu	t1, 3(s1)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, a5
    or	a5, t0, a7
    slli	a4, a4, 16
    slli	t1, t1, 24
    or	a4, t1, a4
    or	a3, a3, a5
    or	a2, a2, a4
    slli	a3, a3, 32
    slli	a1, a1, 32
    or	s5, a3, a2
    or	a1, a1, a0
    li	a0, 6
    bgeu	a0, s5, .LBB3_13
# %bb.8:                                # %bb.vector_argument
                                        #   in Loop: Header=BB3_6 Depth=1
    ld	a3, 208(sp)                     # 8-byte Folded Reload
    lbu	a2, 17(a3)
    lbu	t1, 18(a3)
    lbu	a4, 19(a3)
    lbu	a0, 16(a3)
    lbu	a5, 21(a3)
    lbu	a6, 22(a3)
    lbu	a7, 23(a3)
    lbu	t0, 20(a3)
    slli	a2, a2, 8
    slli	t1, t1, 16
    slli	a4, a4, 24
    or	a2, a2, a0
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a5, t0
    or	a6, a7, a6
    or	a4, a4, t1
    or	s4, a6, a5
    or	a2, a2, a4
    slli	a4, s4, 32
    or	s7, a4, a2
    addi	a2, s7, 1
    srli	t3, a2, 32
    srli	a4, a2, 8
    srli	a5, a2, 24
    srli	a6, a2, 16
    srli	a7, a2, 40
    srli	t1, a2, 56
    srli	t2, a2, 48
    sb	t3, 20(a3)
    sb	a7, 21(a3)
    sb	t2, 22(a3)
    sb	t1, 23(a3)
    sb	a2, 16(a3)
    sb	a4, 17(a3)
    sb	a6, 18(a3)
    sb	a5, 19(a3)
    srli	s0, s7, 8
    srli	s6, s7, 16
    srli	s2, s7, 24
    srliw	s8, s4, 8
    srliw	s3, s4, 16
    srliw	s9, s4, 24
    sb	t0, 4(s10)
    sb	s8, 5(s10)
    sb	s3, 6(s10)
    sb	s9, 7(s10)
    sb	a0, 0(s10)
    sb	s0, 1(s10)
    sb	s6, 2(s10)
    sb	s2, 3(s10)
    mv	a0, s5
    mv	a2, s7
    ld	a4, 184(sp)                     # 8-byte Folded Reload
    ld	a5, 152(sp)                     # 8-byte Folded Reload
    ld	a6, 352(sp)
    call	asmx_send_vector
    bnez	a0, .LBB3_53
# %bb.9:                                # %next.439
                                        #   in Loop: Header=BB3_6 Depth=1
    sd	s3, 144(sp)                     # 8-byte Folded Spill
    li	a0, 13
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    bltu	s5, a0, .LBB3_5
# %bb.10:                               # %next.439
                                        #   in Loop: Header=BB3_6 Depth=1
    ld	a0, 168(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB3_5
# %bb.11:                               # %next.445
                                        #   in Loop: Header=BB3_6 Depth=1
    mv	a0, s5
    call	asmx_llvm_type
    ld	t1, 240(sp)                     # 8-byte Folded Reload
    addi	t0, t1, -8
    sb	s7, 0(t0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	s0, 1(t0)
    sb	s6, 2(t0)
    sb	s2, 3(t0)
    sb	s4, 4(t0)
    sb	s8, 5(t0)
    mv	s2, t0
    ld	t0, 144(sp)                     # 8-byte Folded Reload
    sb	t0, 6(s2)
    sb	s9, 7(s2)
    sb	a4, 4(t1)
    sb	a5, 5(t1)
    sb	a6, 6(t1)
    sb	a7, 7(t1)
    sb	a0, 0(t1)
    sb	a1, 1(t1)
    sb	a2, 2(t1)
    sb	a3, 3(t1)
    sb	zero, 12(t1)
    sb	zero, 13(t1)
    sb	zero, 14(t1)
    sb	zero, 15(t1)
    ld	a0, 160(sp)                     # 8-byte Folded Reload
    sb	a0, 8(t1)
    sb	zero, 9(t1)
    sb	zero, 10(t1)
    sb	zero, 11(t1)
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(call_alloc_argument)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    ld	s0, 224(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	a0, s0
    ld	a1, 136(sp)                     # 8-byte Folded Reload
    call	fputs
    li	s4, -1
    beq	a0, s4, .LBB3_53
# %bb.12:                               # %next.473
                                        #   in Loop: Header=BB3_6 Depth=1
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(call_store_argument)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s0
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	a0, s0
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    call	fputs
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    bne	a0, s4, .LBB3_5
    j	.LBB3_53
.LBB3_13:                               # %next.370
                                        #   in Loop: Header=BB3_6 Depth=1
    mv	a0, a1
    ld	a1, 240(sp)                     # 8-byte Folded Reload
    addi	a1, a1, 40
    ld	a2, 208(sp)                     # 8-byte Folded Reload
    ld	a3, 352(sp)
    call	asmx_read_operand
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB3_53
# %bb.14:                               # %next.381
                                        #   in Loop: Header=BB3_6 Depth=1
    mv	a2, s5
    ld	s4, 208(sp)                     # 8-byte Folded Reload
    lbu	a0, 17(s4)
    lbu	a1, 18(s4)
    lbu	s5, 19(s4)
    lbu	a3, 16(s4)
    lbu	a5, 21(s4)
    lbu	a6, 22(s4)
    lbu	a7, 23(s4)
    lbu	t0, 20(s4)
    slli	a4, a0, 8
    slli	t1, a1, 16
    slli	t2, s5, 24
    or	a4, a4, a3
    slli	t3, a5, 8
    slli	t4, a6, 16
    slli	t5, a7, 24
    or	t3, t3, t0
    or	t4, t5, t4
    or	t1, t2, t1
    or	t2, t4, t3
    or	a4, t1, a4
    slli	t2, t2, 32
    or	a4, t2, a4
    addi	t1, a4, 1
    srli	t2, t1, 32
    srli	t3, t1, 8
    srli	t4, t1, 24
    srli	t5, t1, 16
    srli	t6, t1, 40
    srli	s0, t1, 56
    srli	s2, t1, 48
    sb	t2, 20(s4)
    sb	t6, 21(s4)
    sb	s2, 22(s4)
    sb	s0, 23(s4)
    sb	t1, 16(s4)
    sb	t3, 17(s4)
    sb	t5, 18(s4)
    sb	t4, 19(s4)
    sb	t0, 4(s10)
    sb	a5, 5(s10)
    sb	a6, 6(s10)
    sb	a7, 7(s10)
    sb	a3, 0(s10)
    sb	a0, 1(s10)
    sb	a1, 2(s10)
    sb	s5, 3(s10)
    li	a5, 1
    ld	s0, 224(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	a3, 240(sp)                     # 8-byte Folded Reload
    addi	a1, a3, -8
    addi	a3, a3, 40
    li	a6, 1
    sd	a6, 216(sp)                     # 8-byte Folded Spill
    call	asmx_render_cast
    mv	a0, s0
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    bne	a0, a1, .LBB3_5
    j	.LBB3_53
.LBB3_15:                               # %bb.header
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 88(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 80(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 72(sp)                      # 8-byte Folded Reload
    or	a0, a0, a6
    or	a1, a1, a2
    ld	a2, 104(sp)                     # 8-byte Folded Reload
    or	a2, a2, a3
    or	a4, a4, a5
    or	a0, a0, a1
    or	a2, a2, a4
    slli	a0, a0, 32
    or	s4, a0, a2
    sltiu	a0, s4, 13
    not	a0, a0
    ld	a1, 168(sp)                     # 8-byte Folded Reload
    snez	a1, a1
    li	a2, 6
    ld	a3, 240(sp)                     # 8-byte Folded Reload
    addi	a3, a3, 24
    sd	a3, 232(sp)                     # 8-byte Folded Spill
    and	s0, a0, a1
    mv	s2, s0
    sd	s4, 104(sp)                     # 8-byte Folded Spill
    bne	s4, a2, .LBB3_18
# %bb.16:                               # %bb.untyped_call
    lbu	a0, 40(sp)                      # 8-byte Folded Reload
    li	a1, 37
    beq	a0, a1, .LBB3_22
# %bb.17:                               # %bb.untyped_call
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(call_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    j	.LBB3_23
.LBB3_18:                               # %next.500
    ld	s1, 208(sp)                     # 8-byte Folded Reload
    lbu	a0, 17(s1)
    lbu	a1, 18(s1)
    lbu	a2, 19(s1)
    lbu	a3, 16(s1)
    lbu	a4, 21(s1)
    lbu	a5, 22(s1)
    lbu	a6, 23(s1)
    lbu	a7, 20(s1)
    slli	t0, a0, 8
    slli	t1, a1, 16
    slli	t2, a2, 24
    or	t0, t0, a3
    slli	t3, a4, 8
    slli	t4, a5, 16
    slli	t5, a6, 24
    or	t3, t3, a7
    or	t4, t5, t4
    or	t1, t2, t1
    or	t2, t4, t3
    or	t0, t1, t0
    slli	t2, t2, 32
    or	s6, t2, t0
    addi	t0, s6, 1
    srli	t1, t0, 32
    srli	t2, t0, 8
    srli	t3, t0, 24
    srli	t4, t0, 16
    srli	t5, t0, 40
    srli	t6, t0, 56
    srli	s0, t0, 48
    sb	t1, 20(s1)
    sb	t5, 21(s1)
    sb	s0, 22(s1)
    sb	t6, 23(s1)
    sb	t0, 16(s1)
    sb	t2, 17(s1)
    sb	t4, 18(s1)
    sb	t3, 19(s1)
    sb	a7, 4(s8)
    sb	a4, 5(s8)
    sb	a5, 6(s8)
    sb	a6, 7(s8)
    sb	a3, 0(s8)
    sb	a0, 1(s8)
    sb	a1, 2(s8)
    sb	a2, 3(s8)
    beqz	s2, .LBB3_24
# %bb.19:                               # %bb.hidden_result
    mv	s0, s2
    mv	a0, s4
    call	asmx_llvm_type
    ld	t0, 240(sp)                     # 8-byte Folded Reload
    sb	zero, 12(t0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 4(t0)
    sb	a5, 5(t0)
    sb	a6, 6(t0)
    sb	a7, 7(t0)
    sb	a0, 0(t0)
    sb	a1, 1(t0)
    sb	a2, 2(t0)
    sb	a3, 3(t0)
    sb	zero, 13(t0)
    sb	zero, 14(t0)
    sb	zero, 15(t0)
    ld	a0, 160(sp)                     # 8-byte Folded Reload
    sb	a0, 8(t0)
    sb	zero, 9(t0)
    sb	zero, 10(t0)
    sb	zero, 11(t0)
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(call_alloc_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s5
    mv	a2, s8
    li	a3, 0
    call	asmx_render
    mv	a0, s5
    ld	a1, 136(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB3_28
# %bb.20:                               # %next.588
    lbu	a0, 40(sp)                      # 8-byte Folded Reload
    li	a1, 37
    beq	a0, a1, .LBB3_29
# %bb.21:                               # %next.588
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(call_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    j	.LBB3_30
.LBB3_22:
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(call_indirect_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
.LBB3_23:                               # %bb.untyped_call
    ld	a3, 32(sp)                      # 8-byte Folded Reload
    mv	a0, s5
    mv	a2, s8
    call	asmx_render
    li	s6, 0
    j	.LBB3_31
.LBB3_24:                               # %next.512
    lbu	s1, 40(sp)                      # 8-byte Folded Reload
    mv	a0, s4
    ld	a1, 176(sp)                     # 8-byte Folded Reload
    ld	a2, 128(sp)                     # 8-byte Folded Reload
    ld	a3, 360(sp)
    ld	s0, 232(sp)                     # 8-byte Folded Reload
    mv	a4, s0
    call	asmx_llvm_contract
    lbu	a1, 4(s0)
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    lbu	t1, 5(s0)
    lbu	t2, 6(s0)
    lbu	t3, 7(s0)
    lbu	t4, 0(s0)
    lbu	t5, 1(s0)
    lbu	t6, 2(s0)
    lbu	s0, 3(s0)
    ld	s3, 240(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s3)
    sb	t1, 5(s3)
    sb	t2, 6(s3)
    sb	t3, 7(s3)
    sb	t4, 0(s3)
    sb	t5, 1(s3)
    sb	t6, 2(s3)
    sb	s0, 3(s3)
    sb	a5, 12(s3)
    sb	a6, 13(s3)
    sb	a7, 14(s3)
    sb	t0, 15(s3)
    li	a1, 37
    sb	a0, 8(s3)
    sb	a2, 9(s3)
    sb	a3, 10(s3)
    sb	a4, 11(s3)
    beq	s1, a1, .LBB3_26
# %bb.25:                               # %next.512
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(call_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    j	.LBB3_27
.LBB3_26:
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(call_indirect_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
.LBB3_27:                               # %next.512
    ld	a3, 32(sp)                      # 8-byte Folded Reload
    mv	a0, s5
    mv	a2, s8
    call	asmx_render
    mv	s0, s2
    j	.LBB3_31
.LBB3_28:
    li	a0, 1
    j	.LBB3_52
.LBB3_29:
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(call_indirect_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a0)
.LBB3_30:                               # %next.588
    ld	a3, 32(sp)                      # 8-byte Folded Reload
    mv	a0, s5
    mv	a2, s8
    call	asmx_render
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(call_hidden_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    mv	a2, s8
    li	a3, 0
    call	asmx_render
.LBB3_31:                               # %bb.parameters
    mv	a0, s5
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    li	a2, 1
    sd	a2, 216(sp)                     # 8-byte Folded Spill
    beq	a0, a1, .LBB3_53
# %bb.32:                               # %next.604
    sd	s6, 136(sp)                     # 8-byte Folded Spill
    ld	a0, 184(sp)                     # 8-byte Folded Reload
    sb	zero, 2(a0)
    ld	a0, 192(sp)                     # 8-byte Folded Reload
    ld	a7, 120(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB3_47
# %bb.33:                               # %next.613.lr.ph
    li	s7, 0
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(call_scalar_operand)
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(call_wide_operand)
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    sd	a0, 144(sp)                     # 8-byte Folded Spill
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(call_comma)
    ld	s10, %pcrel_lo(.Lpcrel_hi12)(a1)
    ld	s11, %pcrel_lo(.Lpcrel_hi13)(a0)
    ld	s4, 112(sp)                     # 8-byte Folded Reload
    addi	s4, s4, 16
    li	s6, 3
    j	.LBB3_37
.LBB3_34:                               # %bb.native_parameter
                                        #   in Loop: Header=BB3_37 Depth=1
    mv	s0, a0
    mv	a0, s1
    ld	a1, 176(sp)                     # 8-byte Folded Reload
    ld	a2, 128(sp)                     # 8-byte Folded Reload
    ld	a3, 360(sp)
    ld	a4, 232(sp)                     # 8-byte Folded Reload
    call	asmx_llvm_contract
    mv	a1, a0
    mv	a0, s0
    ld	s3, 240(sp)                     # 8-byte Folded Reload
    lbu	a2, 32(s3)
    srli	a3, a1, 56
    srli	a4, a1, 8
    srli	a5, a1, 16
    srli	a6, a1, 24
    srli	a7, a1, 32
    srli	t0, a1, 40
    srli	t1, a1, 48
    lbu	t2, 33(s3)
    lbu	t3, 34(s3)
    lbu	t4, 35(s3)
    lbu	t5, 36(s3)
    lbu	t6, 37(s3)
    lbu	s0, 38(s3)
    lbu	s1, 39(s3)
    sb	a1, 0(s3)
    sb	a4, 1(s3)
    sb	a5, 2(s3)
    sb	a6, 3(s3)
    sb	a7, 4(s3)
    sb	t0, 5(s3)
    sb	t1, 6(s3)
    sb	a3, 7(s3)
    sb	t5, 12(s3)
    sb	t6, 13(s3)
    sb	s0, 14(s3)
    mv	s0, s2
    sb	s1, 15(s3)
    sb	a2, 8(s3)
    sb	t2, 9(s3)
    sb	t3, 10(s3)
    sb	t4, 11(s3)
    ld	a1, 144(sp)                     # 8-byte Folded Reload
.LBB3_35:                               # %bb.render_parameter
                                        #   in Loop: Header=BB3_37 Depth=1
    mv	a2, s8
    li	a3, 0
    call	asmx_render
    mv	a0, s5
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB3_53
.LBB3_36:                               # %bb.next_parameter
                                        #   in Loop: Header=BB3_37 Depth=1
    addi	s7, s7, 1
    addi	s4, s4, 8
    addi	a7, s9, 8
    ld	a0, 192(sp)                     # 8-byte Folded Reload
    beq	a0, s7, .LBB3_47
.LBB3_37:                               # %next.613
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(a7)
    lbu	a1, 2(a7)
    lbu	a2, 3(a7)
    lbu	a3, 0(a7)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 4(a7)
    lbu	a5, 5(a7)
    lbu	a6, 6(a7)
    mv	s9, a7
    lbu	a7, 7(a7)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 1(s4)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 0(s4)
    lbu	a5, 2(s4)
    lbu	a6, 3(s4)
    slli	a1, a1, 8
    lbu	a7, 4(s4)
    lbu	t0, 5(s4)
    lbu	t1, 6(s4)
    lbu	t2, 7(s4)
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
    or	s3, a2, a0
    or	s1, a4, a1
    ld	a0, 176(sp)                     # 8-byte Folded Reload
    bne	a0, s6, .LBB3_41
# %bb.38:                               # %next.625
                                        #   in Loop: Header=BB3_37 Depth=1
    li	a0, 6
    bgeu	a0, s1, .LBB3_40
# %bb.39:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB3_37 Depth=1
    ld	a0, 200(sp)                     # 8-byte Folded Reload
    mv	a1, s3
    mv	a2, s7
    ld	a3, 184(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    call	asmx_n64_argument
    beqz	a0, .LBB3_36
    j	.LBB3_53
.LBB3_40:                               # %next.629
                                        #   in Loop: Header=BB3_37 Depth=1
    ld	a1, 184(sp)                     # 8-byte Folded Reload
    lbu	a0, 2(a1)
    addi	a0, a0, 1
    sb	a0, 2(a1)
.LBB3_41:                               # %bb.ordinary
                                        #   in Loop: Header=BB3_37 Depth=1
    or	a0, s7, s0
    beqz	a0, .LBB3_43
# %bb.42:                               # %next.642
                                        #   in Loop: Header=BB3_37 Depth=1
    mv	a0, s5
    mv	a1, s11
    mv	a2, s8
    li	a3, 0
    call	asmx_render
    j	.LBB3_44
.LBB3_43:                               #   in Loop: Header=BB3_37 Depth=1
    mv	a0, s5
.LBB3_44:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_37 Depth=1
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    sb	a4, 4(s8)
    sb	a5, 5(s8)
    sb	a6, 6(s8)
    sb	a7, 7(s8)
    sb	s3, 0(s8)
    sb	a1, 1(s8)
    sb	a2, 2(s8)
    sb	a3, 3(s8)
    li	a1, 13
    bltu	s1, a1, .LBB3_34
# %bb.45:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_37 Depth=1
    ld	a1, 168(sp)                     # 8-byte Folded Reload
    beqz	a1, .LBB3_34
# %bb.46:                               # %next.660
                                        #   in Loop: Header=BB3_37 Depth=1
    ld	a2, 240(sp)                     # 8-byte Folded Reload
    sb	zero, 4(a2)
    sb	zero, 5(a2)
    sb	zero, 6(a2)
    sb	zero, 7(a2)
    ld	a1, 160(sp)                     # 8-byte Folded Reload
    sb	a1, 0(a2)
    sb	zero, 1(a2)
    sb	zero, 2(a2)
    sb	zero, 3(a2)
    mv	a1, s10
    j	.LBB3_35
.LBB3_47:                               # %bb.close
    ld	s2, 104(sp)                     # 8-byte Folded Reload
    addi	a0, s2, -6
    seqz	s0, a0
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(call_close)
    ld	a0, %pcrel_lo(.Lpcrel_hi14)(a0)
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    sd	a0, 216(sp)                     # 8-byte Folded Spill
    or	a0, a0, s0
    bnez	a0, .LBB3_53
# %bb.48:                               # %next.724
    ld	s3, 136(sp)                     # 8-byte Folded Reload
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a2, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s3, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(call_temporary)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 6
    bgeu	a0, s2, .LBB3_50
# %bb.49:                               # %bb.receive_vector
    mv	a0, s2
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    mv	a2, s1
    mv	a3, s3
    li	a4, 0
    ld	a5, 208(sp)                     # 8-byte Folded Reload
    ld	a6, 184(sp)                     # 8-byte Folded Reload
    ld	a7, 152(sp)                     # 8-byte Folded Reload
    ld	t0, 352(sp)
    sd	t0, 0(sp)
    call	asmx_receive_vector
    j	.LBB3_54
.LBB3_50:                               # %next.740
    ld	a0, 224(sp)                     # 8-byte Folded Reload
    mv	a1, s0
    mv	a2, s2
    mv	a3, s1
    mv	a4, s3
    li	a5, 0
    call	asmx_render_cast
    mv	s1, a0
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    ld	a1, 208(sp)                     # 8-byte Folded Reload
    ld	a2, 352(sp)
    call	asmx_write_register
    li	a1, 1
    sd	a1, 216(sp)                     # 8-byte Folded Spill
    beqz	a0, .LBB3_53
# %bb.51:                               # %next.761
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(call_assign_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    mv	a0, s1
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    ld	a3, 24(sp)                      # 8-byte Folded Reload
    call	asmx_render
    ld	a0, 224(sp)                     # 8-byte Folded Reload
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
.LBB3_52:                               # %common.ret
    sd	a0, 216(sp)                     # 8-byte Folded Spill
.LBB3_53:                               # %common.ret
    ld	a0, 216(sp)                     # 8-byte Folded Reload
.LBB3_54:                               # %common.ret
    ld	ra, 344(sp)                     # 8-byte Folded Reload
    ld	s0, 336(sp)                     # 8-byte Folded Reload
    ld	s1, 328(sp)                     # 8-byte Folded Reload
    ld	s2, 320(sp)                     # 8-byte Folded Reload
    ld	s3, 312(sp)                     # 8-byte Folded Reload
    ld	s4, 304(sp)                     # 8-byte Folded Reload
    ld	s5, 296(sp)                     # 8-byte Folded Reload
    ld	s6, 288(sp)                     # 8-byte Folded Reload
    ld	s7, 280(sp)                     # 8-byte Folded Reload
    ld	s8, 272(sp)                     # 8-byte Folded Reload
    ld	s9, 264(sp)                     # 8-byte Folded Reload
    ld	s10, 256(sp)                    # 8-byte Folded Reload
    ld	s11, 248(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 352
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end3:
    .size	asmx_emit_bound_call, .Lfunc_end3-asmx_emit_bound_call
    .cfi_endproc
                                        # -- End function
    .type	call_result,@object             # @call_result
    .section	.rodata,"a",@progbits
    .globl	call_result
call_result:
    .asciz	"  %call.#0 = call #b#c @#s("
    .size	call_result, 28

    .type	call_void,@object               # @call_void
    .globl	call_void
call_void:
    .asciz	"  call void @#s("
    .size	call_void, 17

    .type	call_indirect_result,@object    # @call_indirect_result
    .globl	call_indirect_result
call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("
    .size	call_indirect_result, 27

    .type	call_indirect_void,@object      # @call_indirect_void
    .globl	call_indirect_void
call_indirect_void:
    .asciz	"  call void #s("
    .size	call_indirect_void, 16

    .type	call_pointer,@object            # @call_pointer
    .globl	call_pointer
call_pointer:
    .asciz	"%out.#0"
    .size	call_pointer, 8

    .type	call_temporary,@object          # @call_temporary
    .globl	call_temporary
call_temporary:
    .asciz	"%call.#0"
    .size	call_temporary, 9

    .type	call_scalar_operand,@object     # @call_scalar_operand
    .globl	call_scalar_operand
call_scalar_operand:
    .asciz	"#b#c %out.#0"
    .size	call_scalar_operand, 13

    .type	call_wide_operand,@object       # @call_wide_operand
    .globl	call_wide_operand
call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"
    .size	call_wide_operand, 25

    .type	call_alloc_argument,@object     # @call_alloc_argument
    .globl	call_alloc_argument
call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"
    .size	call_alloc_argument, 37

    .type	call_alloc_result,@object       # @call_alloc_result
    .globl	call_alloc_result
call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"
    .size	call_alloc_result, 34

    .type	call_store_argument,@object     # @call_store_argument
    .globl	call_store_argument
call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"
    .size	call_store_argument, 47

    .type	call_hidden_result,@object      # @call_hidden_result
    .globl	call_hidden_result
call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"
    .size	call_hidden_result, 31

    .type	call_assign_result,@object      # @call_assign_result
    .globl	call_assign_result
call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	call_assign_result, 30

    .type	call_comma,@object              # @call_comma
    .globl	call_comma
call_comma:
    .asciz	", "
    .size	call_comma, 3

    .type	call_close,@object              # @call_close
    .globl	call_close
call_close:
    .asciz	")\n"
    .size	call_close, 3

    .section	".note.GNU-stack","",@progbits
