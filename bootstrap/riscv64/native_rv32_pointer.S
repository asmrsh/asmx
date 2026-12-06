    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_rv32_pointer_mask          # -- Begin function asmx_rv32_pointer_mask
    .p2align	1
    .type	asmx_rv32_pointer_mask,@function
asmx_rv32_pointer_mask:                 # @asmx_rv32_pointer_mask
# %bb.0:                                # %entry
    beqz	a0, .LBB0_5
# %bb.1:                                # %next.2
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
    or	a2, a2, a1
    beqz	a2, .LBB0_5
# %bb.2:                                # %next.9.lr.ph
    li	a1, 0
    li	a3, 0
    addi	a0, a0, 24
    add	a2, a2, a0
.LBB0_3:                                # %next.9
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a0)
    addi	a0, a0, 1
    addi	a5, a4, -3
    addi	a4, a4, -1
    seqz	a5, a5
    seqz	a4, a4
    sll	a5, a5, a3
    add	a3, a3, a4
    or	a1, a1, a5
    addi	a3, a3, 1
    bne	a0, a2, .LBB0_3
# %bb.4:                                # %bb.done
    mv	a0, a1
    ret
.LBB0_5:
    li	a0, 0
    ret
.Lfunc_end0:
    .size	asmx_rv32_pointer_mask, .Lfunc_end0-asmx_rv32_pointer_mask
                                        # -- End function
    .globl	rv32_typed_pointer              # -- Begin function rv32_typed_pointer
    .p2align	1
    .type	rv32_typed_pointer,@function
rv32_typed_pointer:                     # @rv32_typed_pointer
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a1
    call	asmx_rv_register
    beqz	a0, .LBB1_5
# %bb.1:                                # %next.40
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    lui	a2, 3
    srli	a1, a1, 48
    addi	a2, a2, 376
    bne	a1, a2, .LBB1_3
# %bb.2:                                # %next.46
    lbu	a1, 2(a0)
    addi	a1, a1, -48
    li	a2, 8
    bltu	a1, a2, .LBB1_4
.LBB1_3:
    li	a0, 0
    j	.LBB1_5
.LBB1_4:                                # %next.54
    srl	a1, s0, a1
    slli	a1, a1, 63
    srai	a1, a1, 63
    and	a0, a0, a1
.LBB1_5:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	rv32_typed_pointer, .Lfunc_end1-rv32_typed_pointer
    .cfi_endproc
                                        # -- End function
    .globl	rv32_pointer_operation          # -- Begin function rv32_pointer_operation
    .p2align	1
    .type	rv32_pointer_operation,@function
rv32_pointer_operation:                 # @rv32_pointer_operation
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
    mv	s1, a1
    lbu	a1, 0(a1)
    beqz	a1, .LBB2_4
# %bb.1:                                # %next.71.preheader
    mv	s0, a0
.LBB2_2:                                # %next.71
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB2_5
# %bb.3:                                # %next.78
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a0, s1
    call	strlen
    add	a0, a0, s1
    lbu	a1, 1(a0)
    addi	s1, a0, 1
    bnez	a1, .LBB2_2
.LBB2_4:
    li	a0, 0
    j	.LBB2_6
.LBB2_5:
    li	a0, 1
.LBB2_6:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	rv32_pointer_operation, .Lfunc_end2-rv32_pointer_operation
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv32_pointer         # -- Begin function asmx_lower_rv32_pointer
    .p2align	1
    .type	asmx_lower_rv32_pointer,@function
asmx_lower_rv32_pointer:                # @asmx_lower_rv32_pointer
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
    beqz	a4, .LBB3_18
# %bb.1:                                # %next.96
    mv	s0, a5
    mv	s4, a4
    mv	s5, a3
    mv	s1, a2
    mv	s2, a1
    mv	s3, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
    or	s6, a2, a0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(rv32_pointer_ret)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s6
    call	asmx_streq
    lbu	a1, 169(s0)
    lbu	a2, 168(s0)
    lbu	a3, 173(s0)
    lbu	a4, 174(s0)
    lbu	a5, 175(s0)
    lbu	a6, 172(s0)
    lbu	a7, 170(s0)
    lbu	t0, 171(s0)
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
    beqz	a0, .LBB3_6
# %bb.2:                                # %bb.returning
    li	a0, 1
    bne	s5, a0, .LBB3_7
# %bb.3:                                # %next.267
    beqz	a1, .LBB3_17
.LBB3_4:                                # %bb.finished
    li	s7, 0
    sb	zero, 172(s0)
    sb	zero, 173(s0)
    sb	zero, 174(s0)
    sb	zero, 175(s0)
    sb	zero, 168(s0)
.LBB3_5:                                # %common.ret
    sb	zero, 169(s0)
    sb	zero, 170(s0)
    sb	zero, 171(s0)
    j	.LBB3_19
.LBB3_6:                                # %next.108
    beqz	a1, .LBB3_8
.LBB3_7:                                # %bb.invalid
    li	s7, -1
    j	.LBB3_19
.LBB3_8:                                # %bb.next.preheader
    li	s7, 0
    li	a0, 2
    bltu	s5, a0, .LBB3_19
# %bb.9:                                # %next.115.preheader
    addi	s8, s1, 8
    lui	s10, 3
    addi	s10, s10, 376
    li	s11, 7
    li	s9, 1
    j	.LBB3_11
.LBB3_10:                               # %bb.advance
                                        #   in Loop: Header=BB3_11 Depth=1
    addi	s9, s9, 1
    addi	s8, s8, 8
    beq	s5, s9, .LBB3_20
.LBB3_11:                               # %next.115
                                        # =>This Inner Loop Header: Depth=1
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
    call	asmx_rv_register
    beqz	a0, .LBB3_10
# %bb.12:                               # %next.40.i
                                        #   in Loop: Header=BB3_11 Depth=1
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    srli	a1, a1, 48
    bne	a1, s10, .LBB3_10
# %bb.13:                               # %next.46.i
                                        #   in Loop: Header=BB3_11 Depth=1
    lbu	a0, 2(a0)
    addi	a0, a0, -48
    bltu	s11, a0, .LBB3_10
# %bb.14:                               # %next.54.i
                                        #   in Loop: Header=BB3_11 Depth=1
    srl	a0, s4, a0
    andi	a0, a0, 1
    beqz	a0, .LBB3_10
# %bb.15:                               # %next.127
                                        #   in Loop: Header=BB3_11 Depth=1
    li	a0, 63
    bltu	a0, s9, .LBB3_7
# %bb.16:                               # %next.131
                                        #   in Loop: Header=BB3_11 Depth=1
    li	a0, 1
    sll	a0, a0, s9
    or	s7, a0, s7
    j	.LBB3_10
.LBB3_17:                               # %next.269
    lbu	a0, 153(s0)
    lbu	a1, 152(s0)
    lbu	a2, 157(s0)
    lbu	a3, 158(s0)
    lbu	a4, 159(s0)
    lbu	a5, 156(s0)
    lbu	a6, 154(s0)
    lbu	a7, 155(s0)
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
    li	a0, 6
    bne	a1, a0, .LBB3_24
.LBB3_18:
    li	s7, 0
.LBB3_19:                               # %common.ret
    mv	a0, s7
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
.LBB3_20:                               # %bb.classify
    .cfi_restore_state
    li	a0, 34
    bltu	a0, s7, .LBB3_7
# %bb.21:                               # %bb.classify
.Lpcrel_hi1:
    auipc	a0, %pcrel_hi(.LJTI3_0)
    slli	a1, s7, 2
    addi	a0, a0, %pcrel_lo(.Lpcrel_hi1)
    add	a1, a1, a0
    lw	a1, 0(a1)
    add	a0, a0, a1
    jr	a0
.LBB3_22:                               # %bb.check_move
    li	a0, 4
    bne	s5, a0, .LBB3_7
# %bb.23:                               # %next.163
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(rv32_pointer_mov)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s6
    call	asmx_streq
    bnez	a0, .LBB3_37
    j	.LBB3_7
.LBB3_24:                               # %next.275
    li	a0, 1
    bne	a1, a0, .LBB3_26
# %bb.25:
    li	a0, 3
.LBB3_26:                               # %next.275
    and	a0, a0, s4
    bnez	a0, .LBB3_7
    j	.LBB3_4
.LBB3_27:                               # %bb.advance_pointer
    li	a0, 6
    bne	s5, a0, .LBB3_7
# %bb.28:                               # %next.209
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(rv32_pointer_addi)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB3_7
# %bb.29:                               # %next.217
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
    mv	s0, a0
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
    bne	a0, s0, .LBB3_7
# %bb.30:                               # %next.232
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
    mv	a1, s2
    call	asmx_literal
    beqz	a0, .LBB3_7
# %bb.31:                               # %next.241
    lbu	a0, 0(s2)
    lbu	a1, 1(s2)
    slli	a0, a0, 52
    slli	a1, a1, 60
    or	a0, a0, a1
    srli	a1, s0, 8
    srai	a0, a0, 52
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	a0, a0, 56
    sb	a2, 1(s2)
    sb	a3, 2(s2)
    sb	a4, 3(s2)
    sb	a5, 4(s2)
    srli	a2, s0, 16
    srli	a3, s0, 24
    srli	a4, s0, 32
    srli	a5, s0, 40
    srli	t0, s0, 48
    srli	t1, s0, 56
    sb	a6, 5(s2)
    sb	a7, 6(s2)
    sb	a0, 7(s2)
    sb	s0, 8(s2)
    sb	a5, 13(s2)
    sb	t0, 14(s2)
    sb	t1, 15(s2)
    sb	a1, 9(s2)
    sb	a2, 10(s2)
    sb	a3, 11(s2)
    sb	a4, 12(s2)
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(rv32_pointer_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s3
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	s7, 1
    j	.LBB3_19
.LBB3_32:                               # %bb.memory
    li	a0, 7
    bne	s5, a0, .LBB3_7
# %bb.33:                               # %next.143
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(rv32_pointer_loads)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s6
    call	rv32_pointer_operation
    bnez	a0, .LBB3_18
# %bb.34:                               # %next.151
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(rv32_pointer_stores)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s6
    call	rv32_pointer_operation
    bnez	a0, .LBB3_18
    j	.LBB3_7
.LBB3_35:                               # %bb.check_load
    li	a0, 7
    bne	s5, a0, .LBB3_7
# %bb.36:                               # %next.175
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(rv32_pointer_loads)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s6
    call	rv32_pointer_operation
    beqz	a0, .LBB3_7
.LBB3_37:                               # %bb.finish_scalar
    lbu	a0, 153(s0)
    lbu	a1, 152(s0)
    lbu	a2, 157(s0)
    lbu	a3, 158(s0)
    lbu	a4, 159(s0)
    lbu	a5, 156(s0)
    lbu	a6, 154(s0)
    lbu	a7, 155(s0)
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
    bne	a0, a1, .LBB3_7
# %bb.38:                               # %next.189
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
    beqz	a0, .LBB3_7
# %bb.39:                               # %next.196
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slliw	a2, a3, 16
    slliw	a0, a0, 24
    or	a0, a0, a2
    slli	a1, a1, 48
    srli	a1, a1, 48
    lui	a2, 771
    or	a0, a0, a1
    addi	a1, a2, 376
    bne	a0, a1, .LBB3_7
# %bb.40:                               # %next.202
    li	s7, 0
    sb	zero, 172(s0)
    sb	zero, 173(s0)
    sb	zero, 174(s0)
    sb	zero, 175(s0)
    li	a0, 1
    sb	a0, 168(s0)
    j	.LBB3_5
.Lfunc_end3:
    .size	asmx_lower_rv32_pointer, .Lfunc_end3-asmx_lower_rv32_pointer
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .word	.LBB3_19-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_22-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_27-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_32-.LJTI3_0
    .word	.LBB3_7-.LJTI3_0
    .word	.LBB3_35-.LJTI3_0
                                        # -- End function
    .type	rv32_pointer_addi,@object       # @rv32_pointer_addi
    .globl	rv32_pointer_addi
rv32_pointer_addi:
    .asciz	"addi"
    .size	rv32_pointer_addi, 5

    .type	rv32_pointer_mov,@object        # @rv32_pointer_mov
    .globl	rv32_pointer_mov
rv32_pointer_mov:
    .asciz	"mv"
    .size	rv32_pointer_mov, 3

    .type	rv32_pointer_ret,@object        # @rv32_pointer_ret
    .globl	rv32_pointer_ret
rv32_pointer_ret:
    .asciz	"ret"
    .size	rv32_pointer_ret, 4

    .type	rv32_pointer_add,@object        # @rv32_pointer_add
    .globl	rv32_pointer_add
rv32_pointer_add:
    .asciz	"    add #b, #b, #0\n"
    .size	rv32_pointer_add, 20

    .type	rv32_pointer_loads,@object      # @rv32_pointer_loads
    .globl	rv32_pointer_loads
rv32_pointer_loads:
    .asciz	"lw\000lh\000lhu\000lb\000lbu\000"
    .size	rv32_pointer_loads, 18

    .type	rv32_pointer_stores,@object     # @rv32_pointer_stores
    .globl	rv32_pointer_stores
rv32_pointer_stores:
    .asciz	"sw\000sh\000sb\000"
    .size	rv32_pointer_stores, 10

    .section	".note.GNU-stack","",@progbits
