    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	floating_record                 # -- Begin function floating_record
    .p2align	1
    .type	floating_record,@function
floating_record:                        # @floating_record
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
    mv	s0, a1
    mv	s1, a0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(floating_operations)
    ld	s5, %pcrel_lo(.Lpcrel_hi0)(a0)
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(floating_suffix32)
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(floating_suffix64)
    ld	s3, %pcrel_lo(.Lpcrel_hi1)(a0)
    ld	s4, %pcrel_lo(.Lpcrel_hi2)(a1)
    li	s7, 0
    j	.LBB0_2
.LBB0_1:                                # %bb.advance
                                        #   in Loop: Header=BB0_2 Depth=1
    lbu	a0, 6(s8)
    addi	s5, s8, 6
    addi	s7, s7, 1
    beqz	a0, .LBB0_9
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s5
    call	strlen
    mv	s6, a0
    add	s2, s5, a0
    addi	s2, s2, 1
    mv	a0, s2
    call	strlen
    add	s8, s2, a0
    mv	a0, s1
    mv	a1, s5
    mv	a2, s6
    call	strncmp
    bnez	a0, .LBB0_1
# %bb.3:                                # %next.31
                                        #   in Loop: Header=BB0_2 Depth=1
    add	s6, s6, s1
    mv	a0, s6
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB0_6
# %bb.4:                                # %next.42
                                        #   in Loop: Header=BB0_2 Depth=1
    mv	a0, s6
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB0_1
# %bb.5:
    li	a1, 5
    j	.LBB0_7
.LBB0_6:
    li	a1, 4
.LBB0_7:                                # %bb.matched
    lbu	a0, 5(s8)
    xor	a2, a1, a0
    seqz	a0, a0
    seqz	a2, a2
    or	a0, a0, a2
    beqz	a0, .LBB0_9
# %bb.8:                                # %bb.write
    addi	a0, s8, 1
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
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    sb	a1, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    srli	a1, s7, 8
    srli	a2, s7, 16
    srli	a3, s7, 24
    srli	a4, s7, 32
    srli	a5, s7, 40
    srli	a6, s7, 48
    srli	a7, s7, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s7, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
.LBB0_9:                                # %common.ret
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
.Lfunc_end0:
    .size	floating_record, .Lfunc_end0-floating_record
    .cfi_endproc
                                        # -- End function
    .globl	floating_type                   # -- Begin function floating_type
    .p2align	1
    .type	floating_type,@function
floating_type:                          # @floating_type
# %bb.0:                                # %entry
    mv	a2, a0
    mv	a0, a1
    beqz	a2, .LBB1_2
# %bb.1:                                # %entry
    mv	a0, a2
.LBB1_2:                                # %entry
    ret
.Lfunc_end1:
    .size	floating_type, .Lfunc_end1-floating_type
                                        # -- End function
    .globl	floating_suffix                 # -- Begin function floating_suffix
    .p2align	1
    .type	floating_suffix,@function
floating_suffix:                        # @floating_suffix
# %bb.0:                                # %entry
    li	a1, 4
    beq	a0, a1, .LBB2_2
# %bb.1:                                # %entry
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(floating_ir64)
    ld	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
    ret
.LBB2_2:
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(floating_ir32)
    ld	a0, %pcrel_lo(.Lpcrel_hi3)(a0)
    ret
.Lfunc_end2:
    .size	floating_suffix, .Lfunc_end2-floating_suffix
                                        # -- End function
    .globl	asmx_emit_float                 # -- Begin function asmx_emit_float
    .p2align	1
    .type	asmx_emit_float,@function
asmx_emit_float:                        # @asmx_emit_float
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -256
    .cfi_def_cfa_offset 256
    sd	ra, 248(sp)                     # 8-byte Folded Spill
    sd	s0, 240(sp)                     # 8-byte Folded Spill
    sd	s1, 232(sp)                     # 8-byte Folded Spill
    sd	s2, 224(sp)                     # 8-byte Folded Spill
    sd	s3, 216(sp)                     # 8-byte Folded Spill
    sd	s4, 208(sp)                     # 8-byte Folded Spill
    sd	s5, 200(sp)                     # 8-byte Folded Spill
    sd	s6, 192(sp)                     # 8-byte Folded Spill
    sd	s7, 184(sp)                     # 8-byte Folded Spill
    sd	s8, 176(sp)                     # 8-byte Folded Spill
    sd	s9, 168(sp)                     # 8-byte Folded Spill
    sd	s10, 160(sp)                    # 8-byte Folded Spill
    sd	s11, 152(sp)                    # 8-byte Folded Spill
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
    sd	a5, 120(sp)                     # 8-byte Folded Spill
    sd	a4, 144(sp)                     # 8-byte Folded Spill
    mv	s5, a3
    mv	s0, a2
    sd	a1, 136(sp)                     # 8-byte Folded Spill
    mv	s6, a0
    li	s8, 0
    lbu	a0, 1(a0)
    lbu	a1, 2(s6)
    lbu	a2, 3(s6)
    lbu	a3, 0(s6)
    slli	a0, a0, 8
    slli	a1, a1, 16
    lbu	a4, 5(s6)
    lbu	a5, 4(s6)
    lbu	a6, 6(s6)
    slli	a2, a2, 24
    lbu	a7, 7(s6)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(floating_operations)
    or	a2, a7, a6
    ld	s2, %pcrel_lo(.Lpcrel_hi5)(a1)
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(floating_suffix32)
.Lpcrel_hi7:
    auipc	a3, %got_pcrel_hi(floating_suffix64)
    ld	s9, %pcrel_lo(.Lpcrel_hi6)(a1)
    ld	s10, %pcrel_lo(.Lpcrel_hi7)(a3)
    addi	s4, s5, 32
    or	a2, a2, a4
    slli	a2, a2, 32
    or	s11, a2, a0
    addi	a0, s5, 96
    sd	a0, 128(sp)                     # 8-byte Folded Spill
    j	.LBB3_2
.LBB3_1:                                # %bb.advance.i
                                        #   in Loop: Header=BB3_2 Depth=1
    lbu	a0, 6(s3)
    addi	s2, s3, 6
    addi	s8, s8, 1
    beqz	a0, .LBB3_6
.LBB3_2:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    call	strlen
    mv	s1, a0
    add	s7, s2, a0
    addi	s7, s7, 1
    mv	a0, s7
    call	strlen
    add	s3, s7, a0
    mv	a0, s11
    mv	a1, s2
    mv	a2, s1
    call	strncmp
    bnez	a0, .LBB3_1
# %bb.3:                                # %next.31.i
                                        #   in Loop: Header=BB3_2 Depth=1
    add	s1, s1, s11
    mv	a0, s1
    mv	a1, s9
    call	asmx_streq
    bnez	a0, .LBB3_7
# %bb.4:                                # %next.42.i
                                        #   in Loop: Header=BB3_2 Depth=1
    mv	a0, s1
    mv	a1, s10
    call	asmx_streq
    beqz	a0, .LBB3_1
# %bb.5:
    li	a2, 5
    j	.LBB3_8
.LBB3_6:
    li	a0, 2
    j	.LBB3_45
.LBB3_7:
    li	a2, 4
.LBB3_8:                                # %bb.matched.i
    lbu	a0, 5(s3)
    xor	a1, a2, a0
    seqz	a0, a0
    seqz	a1, a1
    or	a1, a1, a0
    li	a0, 2
    beqz	a1, .LBB3_45
# %bb.9:                                # %floating_record.exit
    addi	a1, s3, 1
    srli	a3, s7, 8
    srli	a4, s7, 16
    srli	a5, s7, 24
    srli	a6, s7, 32
    srli	a7, s7, 40
    srli	t0, s7, 48
    srli	t1, s7, 56
    sb	a6, 68(s5)
    sb	a7, 69(s5)
    sb	t0, 70(s5)
    sb	t1, 71(s5)
    sb	s7, 64(s5)
    sb	a3, 65(s5)
    sb	a4, 66(s5)
    sb	a5, 67(s5)
    sb	zero, 76(s5)
    sb	zero, 77(s5)
    sb	zero, 78(s5)
    sb	zero, 79(s5)
    sb	a2, 72(s5)
    sb	zero, 73(s5)
    sb	zero, 74(s5)
    sb	zero, 75(s5)
    srli	a2, s8, 8
    srli	a3, s8, 16
    srli	a4, s8, 24
    srli	a5, s8, 32
    srli	a6, s8, 40
    srli	a7, s8, 48
    srli	t0, s8, 56
    sb	a5, 84(s5)
    sb	a6, 85(s5)
    sb	a7, 86(s5)
    sb	t0, 87(s5)
    sb	s8, 80(s5)
    sb	a2, 81(s5)
    sb	a3, 82(s5)
    sb	a4, 83(s5)
    beqz	a1, .LBB3_45
# %bb.10:                               # %next.116
    lbu	s1, 3(s3)
    slli	a0, s1, 1
    addi	a0, a0, 2
    ld	a2, 136(sp)                     # 8-byte Folded Reload
    bne	a2, a0, .LBB3_44
# %bb.11:                               # %next.139
    lbu	a0, 73(s5)
    lbu	a2, 72(s5)
    lbu	a3, 74(s5)
    lbu	a4, 75(s5)
    lbu	a5, 77(s5)
    lbu	a6, 76(s5)
    lbu	a7, 78(s5)
    lbu	t0, 79(s5)
    slli	a0, a0, 8
    or	a2, a2, a0
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a0, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
    lbu	a1, 0(a1)
    or	a4, a4, a0
    lbu	a0, 2(s3)
    or	a2, a2, a3
    slli	a4, a4, 32
    or	a2, a2, a4
    mv	s9, a2
    beqz	a1, .LBB3_13
# %bb.12:                               # %next.139
    mv	s9, a1
.LBB3_13:                               # %next.139
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    mv	a1, a2
    beqz	a0, .LBB3_15
# %bb.14:                               # %next.139
    mv	a1, a0
.LBB3_15:                               # %next.139
    sd	a1, 88(sp)                      # 8-byte Folded Spill
    lbu	a0, 68(s5)
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    lbu	a0, 69(s5)
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    lbu	a0, 70(s5)
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    lbu	a0, 71(s5)
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    lbu	a0, 64(s5)
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    lbu	a0, 65(s5)
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    lbu	a0, 66(s5)
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    lbu	a0, 67(s5)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    lbu	a0, 4(s3)
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    mv	a0, s9
    call	asmx_llvm_type
    sd	a0, 136(sp)                     # 8-byte Folded Spill
    addi	s10, s5, 96
    sd	s1, 96(sp)                      # 8-byte Folded Spill
    beqz	s1, .LBB3_20
# %bb.16:                               # %next.158.preheader
    addi	s3, s6, 16
    li	s11, 44
    li	a0, 1
    ld	s1, 96(sp)                      # 8-byte Folded Reload
    addi	s10, s5, 96
.LBB3_17:                               # %next.158
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 1(s3)
    lbu	a2, 0(s3)
    lbu	a3, 5(s3)
    lbu	a4, 6(s3)
    lbu	a5, 7(s3)
    lbu	a6, 4(s3)
    lbu	a7, 2(s3)
    lbu	t0, 3(s3)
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
    bne	a1, s11, .LBB3_45
# %bb.18:                               # %next.171
                                        #   in Loop: Header=BB3_17 Depth=1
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
    mv	a1, s5
    mv	a2, s0
    ld	a3, 144(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB3_44
# %bb.19:                               # %next.184
                                        #   in Loop: Header=BB3_17 Depth=1
    lbu	a0, 17(s0)
    lbu	a1, 18(s0)
    lbu	a2, 19(s0)
    lbu	a3, 16(s0)
    lbu	a5, 21(s0)
    lbu	a6, 22(s0)
    lbu	a7, 23(s0)
    lbu	t0, 20(s0)
    slli	a4, a0, 8
    slli	t1, a1, 16
    slli	t2, a2, 24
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
    srli	s2, t1, 56
    srli	s7, t1, 48
    sb	t2, 20(s0)
    sb	t6, 21(s0)
    sb	s7, 22(s0)
    sb	s2, 23(s0)
    sb	t1, 16(s0)
    sb	t3, 17(s0)
    sb	t5, 18(s0)
    sb	t4, 19(s0)
    sb	t0, 4(s4)
    sb	a5, 5(s4)
    sb	a6, 6(s4)
    sb	a7, 7(s4)
    sb	a3, 0(s4)
    sb	a0, 1(s4)
    sb	a1, 2(s4)
    sb	a2, 3(s4)
    li	a5, 1
    mv	a0, s10
    addi	a1, s5, 64
    mv	a2, s9
    mv	a3, s5
    call	asmx_render_cast
    mv	s10, a0
    addi	s1, s1, -1
    addi	s4, s4, 8
    addi	s3, s3, 16
    li	a0, 1
    bnez	s1, .LBB3_17
.LBB3_20:                               # %bb.instruction
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 56(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 40(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 32(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 104(sp)                     # 8-byte Folded Reload
    or	a6, a0, a6
    or	a2, a2, a1
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    or	a3, a3, a0
    or	a4, a4, a5
    lbu	a0, 16(s0)
    lbu	a5, 17(s0)
    lbu	a7, 18(s0)
    lbu	t0, 19(s0)
    lbu	a1, 20(s0)
    lbu	t1, 21(s0)
    lbu	t2, 22(s0)
    lbu	t3, 23(s0)
    or	a2, a2, a6
    slli	a5, a5, 8
    or	a5, a5, a0
    slli	a7, a7, 16
    slli	t0, t0, 24
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a6, t1, a1
    or	t1, t3, t2
    or	a7, t0, a7
    or	t3, t1, a6
    or	a5, a7, a5
    slli	a6, t3, 32
    or	a3, a3, a4
    or	t2, a6, a5
    slli	a2, a2, 32
    addi	a4, t2, 1
    or	s11, a2, a3
    srli	a2, a4, 32
    srli	a3, a4, 8
    srli	a5, a4, 24
    srli	a6, a4, 16
    srli	a7, a4, 40
    srli	t0, a4, 56
    srli	t1, a4, 48
    sb	a2, 20(s0)
    sb	a7, 21(s0)
    sb	t1, 22(s0)
    sb	t0, 23(s0)
    sb	a4, 16(s0)
    sb	a3, 17(s0)
    sb	a6, 18(s0)
    sb	a5, 19(s0)
    srli	a5, t2, 8
    srli	a6, t2, 16
    sd	t2, 80(sp)                      # 8-byte Folded Spill
    srli	a7, t2, 24
    srliw	a2, t3, 8
    srliw	a3, t3, 16
    sd	t3, 8(sp)                       # 8-byte Folded Spill
    srliw	a4, t3, 24
    addi	s1, s5, 64
    sb	a1, 4(s1)
    sb	a2, 5(s1)
    sb	a3, 6(s1)
    sb	a4, 7(s1)
    lbu	s9, 112(sp)                     # 8-byte Folded Reload
    li	a1, 2
    sb	a0, 0(s1)
    sb	a5, 1(s1)
    sb	a6, 2(s1)
    sb	a7, 3(s1)
    sd	a2, 72(sp)                      # 8-byte Folded Spill
    sd	a3, 64(sp)                      # 8-byte Folded Spill
    sd	a4, 56(sp)                      # 8-byte Folded Spill
    sd	a5, 48(sp)                      # 8-byte Folded Spill
    sd	a6, 40(sp)                      # 8-byte Folded Spill
    sd	a7, 32(sp)                      # 8-byte Folded Spill
    bne	s9, a1, .LBB3_23
# %bb.21:                               # %bb.call_intrinsic
    ld	t2, 120(sp)                     # 8-byte Folded Reload
    lbu	a0, 1(t2)
    slli	s8, s8, 1
    li	a1, 1
    lbu	a2, 0(t2)
    lbu	a3, 2(t2)
    lbu	a4, 3(t2)
    ld	s2, 24(sp)                      # 8-byte Folded Reload
    add	s8, s8, s2
    addi	a5, s8, 60
    slli	a0, a0, 8
    lbu	a6, 4(t2)
    lbu	a7, 5(t2)
    lbu	t0, 6(t2)
    lbu	t1, 7(t2)
    sll	a1, a1, a5
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, a6
    or	a4, t1, t0
    or	a0, a0, a3
    or	a2, a2, a4
    slli	a2, a2, 32
    or	a0, a0, a1
    or	a0, a0, a2
    srli	a1, a0, 32
    srli	a2, a0, 8
    srli	a3, a0, 24
    srli	a4, a0, 16
    srli	a5, a0, 40
    srli	a6, a0, 56
    srli	a7, a0, 48
    sb	a1, 4(t2)
    sb	a5, 5(t2)
    sb	a7, 6(t2)
    sb	a6, 7(t2)
    sb	a0, 0(t2)
    sb	a2, 1(t2)
    sb	a4, 2(t2)
    sb	a3, 3(t2)
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    call	asmx_llvm_type
    li	a2, 4
    srli	a1, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    ld	s4, 136(sp)                     # 8-byte Folded Reload
    beq	s2, a2, .LBB3_24
# %bb.22:                               # %bb.call_intrinsic
.Lpcrel_hi10:
    auipc	a2, %got_pcrel_hi(floating_ir64)
    ld	a2, %pcrel_lo(.Lpcrel_hi10)(a2)
    j	.LBB3_25
.LBB3_23:                               # %next.225
    addi	a0, s5, 80
    srli	a2, s11, 8
    srli	a3, s11, 16
    srli	a4, s11, 24
    srli	a5, s11, 32
    srli	a6, s11, 40
    srli	a7, s11, 48
    srli	t0, s11, 56
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(floating_ir_plain)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    sb	a5, 76(s5)
    sb	a6, 77(s5)
    sb	a7, 78(s5)
    sb	t0, 79(s5)
    sb	s11, 72(s5)
    sb	a2, 73(s5)
    sb	a3, 74(s5)
    sb	a4, 75(s5)
    ld	s4, 136(sp)                     # 8-byte Folded Reload
    mv	a2, s4
    j	.LBB3_26
.LBB3_24:
.Lpcrel_hi9:
    auipc	a2, %got_pcrel_hi(floating_ir32)
    ld	a2, %pcrel_lo(.Lpcrel_hi9)(a2)
.LBB3_25:                               # %bb.call_intrinsic
    sb	a5, 76(s5)
    sb	a6, 77(s5)
    sb	a7, 78(s5)
    sb	t0, 79(s5)
    sb	a0, 72(s5)
    sb	a1, 73(s5)
    sb	a3, 74(s5)
    sb	a4, 75(s5)
    srli	a0, s11, 8
    srli	a3, s11, 16
    srli	a4, s11, 24
    srli	a5, s11, 32
    srli	a6, s11, 40
    srli	a7, s11, 48
    srli	t0, s11, 56
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(floating_ir_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    sb	a5, 84(s5)
    sb	a6, 85(s5)
    sb	a7, 86(s5)
    sb	t0, 87(s5)
    sb	s11, 80(s5)
    sb	a0, 81(s5)
    sb	a3, 82(s5)
    sb	a4, 83(s5)
    addi	a0, s5, 88
.LBB3_26:                               # %bb.parameters
    srli	a3, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t1, a2, 56
    sb	a6, 4(a0)
    sb	a7, 5(a0)
    sb	t0, 6(a0)
    sb	t1, 7(a0)
    sb	a2, 0(a0)
    sb	a3, 1(a0)
    sb	a4, 2(a0)
    sb	a5, 3(a0)
    mv	a0, s10
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    ld	s11, 96(sp)                     # 8-byte Folded Reload
    sd	s9, 16(sp)                      # 8-byte Folded Spill
    beqz	s11, .LBB3_33
# %bb.27:                               # %bb.parameter_value.peel
    srli	s1, s4, 8
    srli	s2, s4, 16
    srli	t5, s4, 24
    srli	s7, s4, 32
    srli	s8, s4, 40
    li	a1, 2
    srli	s10, s4, 48
    srli	t1, s4, 56
    beq	s9, a1, .LBB3_29
# %bb.28:                               # %bb.parameter_value.peel
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(floating_ir_operand)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    j	.LBB3_30
.LBB3_29:
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(floating_ir_parameter)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
.LBB3_30:                               # %bb.parameter_value.peel
    lbu	t2, 36(s5)
    lbu	a2, 37(s5)
    lbu	a3, 38(s5)
    lbu	a4, 39(s5)
    lbu	a5, 32(s5)
    lbu	a6, 33(s5)
    lbu	a7, 34(s5)
    lbu	t0, 35(s5)
    sb	t2, 68(s5)
    sb	a2, 69(s5)
    sb	a3, 70(s5)
    sb	a4, 71(s5)
    sb	a5, 64(s5)
    sb	a6, 65(s5)
    sb	a7, 66(s5)
    sb	t0, 67(s5)
    sb	s7, 76(s5)
    sb	s8, 77(s5)
    sb	s10, 78(s5)
    sd	t1, 24(sp)                      # 8-byte Folded Spill
    sb	t1, 79(s5)
    sb	s4, 72(s5)
    sb	s1, 73(s5)
    sb	s2, 74(s5)
    sb	t5, 75(s5)
    mv	s3, a1
    addi	a2, s5, 64
    li	a3, 0
    mv	s9, t5
    call	asmx_render
    li	a1, 1
    beq	s11, a1, .LBB3_33
# %bb.31:                               # %bb.parameter_value.preheader
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(floating_ir_comma)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    sd	a1, 136(sp)                     # 8-byte Folded Spill
    sd	s9, 120(sp)                     # 8-byte Folded Spill
    sd	s2, 112(sp)                     # 8-byte Folded Spill
    sd	s1, 104(sp)                     # 8-byte Folded Spill
    addi	s1, s5, 40
    addi	s11, s11, -1
    mv	s2, s4
    addi	s4, s5, 64
    ld	s9, 24(sp)                      # 8-byte Folded Reload
.LBB3_32:                               # %bb.parameter_value
                                        # =>This Inner Loop Header: Depth=1
    ld	a1, 136(sp)                     # 8-byte Folded Reload
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    lbu	a1, 4(s1)
    lbu	a2, 5(s1)
    lbu	a3, 6(s1)
    lbu	a4, 7(s1)
    lbu	a5, 0(s1)
    lbu	a6, 1(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
    sb	a1, 68(s5)
    sb	a2, 69(s5)
    sb	a3, 70(s5)
    sb	a4, 71(s5)
    sb	a5, 64(s5)
    sb	a6, 65(s5)
    sb	a7, 66(s5)
    sb	t0, 67(s5)
    sb	s2, 72(s5)
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    sb	a1, 73(s5)
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    sb	a1, 74(s5)
    ld	a1, 120(sp)                     # 8-byte Folded Reload
    sb	a1, 75(s5)
    sb	s7, 76(s5)
    sb	s8, 77(s5)
    sb	s10, 78(s5)
    sb	s9, 79(s5)
    mv	a1, s3
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    addi	s11, s11, -1
    addi	s1, s1, 8
    bnez	s11, .LBB3_32
.LBB3_33:                               # %bb.close
    li	a1, 1
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    bne	a2, a1, .LBB3_35
# %bb.34:                               # %next.334
    mv	s1, a0
    ld	s3, 88(sp)                      # 8-byte Folded Reload
    mv	a0, s3
    call	asmx_llvm_type
    mv	a3, a0
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(floating_ir_conversion)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, s1
    addi	s2, s5, 64
    mv	a2, s2
    call	asmx_render
    ld	s4, 80(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    j	.LBB3_39
.LBB3_35:                               # %bb.complete
    li	a1, 2
    addi	s2, s5, 64
    ld	s3, 88(sp)                      # 8-byte Folded Reload
    ld	s4, 80(sp)                      # 8-byte Folded Reload
    beq	a2, a1, .LBB3_37
# %bb.36:                               # %bb.complete
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(floating_ir_nl)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB3_38
.LBB3_37:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(floating_ir_close)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB3_38:                               # %bb.complete
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    mv	a2, s2
    li	a3, 0
    call	asmx_render
.LBB3_39:                               # %bb.result_value
    sb	s4, 0(s2)
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    sb	a1, 1(s2)
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    sb	a1, 2(s2)
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    sb	a1, 3(s2)
    li	a1, 7
    sb	s1, 4(s2)
    ld	a2, 72(sp)                      # 8-byte Folded Reload
    sb	a2, 5(s2)
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    sb	a2, 6(s2)
    ld	a2, 56(sp)                      # 8-byte Folded Reload
    sb	a2, 7(s2)
    bne	s3, a1, .LBB3_41
# %bb.40:                               # %bb.comparison
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(floating_ir_boolean)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    j	.LBB3_42
.LBB3_41:                               # %next.362
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(floating_ir_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    mv	s1, a0
    mv	a0, s5
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	a0, s1
    mv	a1, s2
    mv	a2, s3
    mv	a3, s5
    mv	a4, s4
    li	a5, 0
    call	asmx_render_cast
.LBB3_42:                               # %bb.assign
    mv	s5, a0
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
    or	s1, a2, a0
    mv	a0, s1
    mv	a1, s0
    ld	a2, 144(sp)                     # 8-byte Folded Reload
    call	asmx_write_register
    beqz	a0, .LBB3_44
# %bb.43:                               # %next.403
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(floating_ir_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s5
    mv	a2, s2
    mv	a3, s1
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
    ld	a0, 128(sp)                     # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    j	.LBB3_45
.LBB3_44:
    li	a0, 1
.LBB3_45:                               # %common.ret
    ld	ra, 248(sp)                     # 8-byte Folded Reload
    ld	s0, 240(sp)                     # 8-byte Folded Reload
    ld	s1, 232(sp)                     # 8-byte Folded Reload
    ld	s2, 224(sp)                     # 8-byte Folded Reload
    ld	s3, 216(sp)                     # 8-byte Folded Reload
    ld	s4, 208(sp)                     # 8-byte Folded Reload
    ld	s5, 200(sp)                     # 8-byte Folded Reload
    ld	s6, 192(sp)                     # 8-byte Folded Reload
    ld	s7, 184(sp)                     # 8-byte Folded Reload
    ld	s8, 176(sp)                     # 8-byte Folded Reload
    ld	s9, 168(sp)                     # 8-byte Folded Reload
    ld	s10, 160(sp)                    # 8-byte Folded Reload
    ld	s11, 152(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 256
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end3:
    .size	asmx_emit_float, .Lfunc_end3-asmx_emit_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_declare_float              # -- Begin function asmx_declare_float
    .p2align	1
    .type	asmx_declare_float,@function
asmx_declare_float:                     # @asmx_declare_float
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -160
    .cfi_def_cfa_offset 160
    sd	ra, 152(sp)                     # 8-byte Folded Spill
    sd	s0, 144(sp)                     # 8-byte Folded Spill
    sd	s1, 136(sp)                     # 8-byte Folded Spill
    sd	s2, 128(sp)                     # 8-byte Folded Spill
    sd	s3, 120(sp)                     # 8-byte Folded Spill
    sd	s4, 112(sp)                     # 8-byte Folded Spill
    sd	s5, 104(sp)                     # 8-byte Folded Spill
    sd	s6, 96(sp)                      # 8-byte Folded Spill
    sd	s7, 88(sp)                      # 8-byte Folded Spill
    sd	s8, 80(sp)                      # 8-byte Folded Spill
    sd	s9, 72(sp)                      # 8-byte Folded Spill
    sd	s10, 64(sp)                     # 8-byte Folded Spill
    sd	s11, 56(sp)                     # 8-byte Folded Spill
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
    mv	s0, a2
    mv	s1, a1
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    li	s2, 0
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(floating_operations)
    ld	s4, %pcrel_lo(.Lpcrel_hi21)(a0)
    li	s8, 2
    j	.LBB4_2
.LBB4_1:                                # %next.559
                                        #   in Loop: Header=BB4_2 Depth=1
    lbu	a0, 6(s10)
    addi	s4, s10, 6
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    addi	s2, s2, 1
    addiw	s8, s8, 2
    beqz	a0, .LBB4_18
.LBB4_2:                                # %next.437
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_5 Depth 2
                                        #       Child Loop BB4_16 Depth 3
    mv	a0, s4
    call	strlen
    add	a0, a0, s4
    addi	s4, a0, 1
    mv	a0, s4
    call	strlen
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    slli	s11, s2, 1
    srli	a1, s4, 8
    sd	a1, 48(sp)                      # 8-byte Folded Spill
    add	s10, s4, a0
    srli	a0, s4, 16
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 24
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 32
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 40
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    srli	s7, s4, 48
    srli	s9, s4, 56
    li	s6, 4
    li	s3, 1
    j	.LBB4_5
.LBB4_3:                                # %bb.close
                                        #   in Loop: Header=BB4_5 Depth=2
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(floating_ir_close)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    addi	a0, s0, 96
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB4_17
.LBB4_4:                                # %bb.next_precision
                                        #   in Loop: Header=BB4_5 Depth=2
    li	s3, 0
    addiw	a0, s11, 1
    addi	s11, s11, 1
    li	s6, 5
    beq	s8, a0, .LBB4_1
.LBB4_5:                                # %bb.precision_entry
                                        #   Parent Loop BB4_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_16 Depth 3
    srl	a0, s1, s11
    andi	a0, a0, 1
    beqz	a0, .LBB4_4
# %bb.6:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    lbu	a1, 1(s10)
    mv	a0, s6
    beqz	a1, .LBB4_8
# %bb.7:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    mv	a0, a1
.LBB4_8:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    lbu	a1, 2(s10)
    beqz	a1, .LBB4_10
# %bb.9:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    mv	s6, a1
.LBB4_10:                               # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    lbu	s2, 3(s10)
    call	asmx_llvm_type
    mv	s5, a0
    mv	a0, s6
    call	asmx_llvm_type
    andi	a1, s3, 1
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    bnez	a1, .LBB4_12
# %bb.11:                               # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(floating_ir64)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
    j	.LBB4_13
.LBB4_12:                               #   in Loop: Header=BB4_5 Depth=2
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(floating_ir32)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
.LBB4_13:                               # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    srli	t1, a1, 8
    srli	t2, a1, 16
    srli	t3, a1, 24
    srli	t4, a1, 32
    srli	t5, a1, 40
    srli	t6, a1, 48
    srli	s3, a1, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	a0, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    sb	s4, 16(s0)
    ld	a0, 48(sp)                      # 8-byte Folded Reload
    sb	a0, 17(s0)
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    sb	a0, 18(s0)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    sb	a0, 19(s0)
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    sb	a0, 20(s0)
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    sb	a0, 21(s0)
    sb	s7, 22(s0)
    sb	s9, 23(s0)
    sb	t4, 28(s0)
    sb	t5, 29(s0)
    sb	t6, 30(s0)
    sb	s3, 31(s0)
    sb	a1, 24(s0)
    sb	t1, 25(s0)
    sb	t2, 26(s0)
    sb	t3, 27(s0)
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(floating_ir_declaration)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    addi	a0, s0, 96
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    beqz	s2, .LBB4_3
# %bb.14:                               # %bb.parameter_type.peel
                                        #   in Loop: Header=BB4_5 Depth=2
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(floating_ir_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    mv	a2, s0
    mv	a3, s5
    call	asmx_render
    li	a1, 1
    beq	s2, a1, .LBB4_3
# %bb.15:                               # %bb.parameter_type.preheader
                                        #   in Loop: Header=BB4_5 Depth=2
    addi	s2, s2, -1
.LBB4_16:                               # %bb.parameter_type
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(floating_ir_comma)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(floating_ir_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    mv	a2, s0
    mv	a3, s5
    call	asmx_render
    addi	s2, s2, -1
    bnez	s2, .LBB4_16
    j	.LBB4_3
.LBB4_17:
    li	a0, 1
.LBB4_18:                               # %common.ret
    ld	ra, 152(sp)                     # 8-byte Folded Reload
    ld	s0, 144(sp)                     # 8-byte Folded Reload
    ld	s1, 136(sp)                     # 8-byte Folded Reload
    ld	s2, 128(sp)                     # 8-byte Folded Reload
    ld	s3, 120(sp)                     # 8-byte Folded Reload
    ld	s4, 112(sp)                     # 8-byte Folded Reload
    ld	s5, 104(sp)                     # 8-byte Folded Reload
    ld	s6, 96(sp)                      # 8-byte Folded Reload
    ld	s7, 88(sp)                      # 8-byte Folded Reload
    ld	s8, 80(sp)                      # 8-byte Folded Reload
    ld	s9, 72(sp)                      # 8-byte Folded Reload
    ld	s10, 64(sp)                     # 8-byte Folded Reload
    ld	s11, 56(sp)                     # 8-byte Folded Reload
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
    addi	sp, sp, 160
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	asmx_declare_float, .Lfunc_end4-asmx_declare_float
    .cfi_endproc
                                        # -- End function
    .type	floating_operations,@object     # @floating_operations
    .section	.rodata,"a",@progbits
    .globl	floating_operations
floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"
    .size	floating_operations, 434

    .type	floating_suffix32,@object       # @floating_suffix32
    .globl	floating_suffix32
floating_suffix32:
    .asciz	".f32"
    .size	floating_suffix32, 5

    .type	floating_suffix64,@object       # @floating_suffix64
    .globl	floating_suffix64
floating_suffix64:
    .asciz	".f64"
    .size	floating_suffix64, 5

    .type	floating_ir32,@object           # @floating_ir32
    .globl	floating_ir32
floating_ir32:
    .asciz	"f32"
    .size	floating_ir32, 4

    .type	floating_ir64,@object           # @floating_ir64
    .globl	floating_ir64
floating_ir64:
    .asciz	"f64"
    .size	floating_ir64, 4

    .type	floating_ir_plain,@object       # @floating_ir_plain
    .globl	floating_ir_plain
floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "
    .size	floating_ir_plain, 18

    .type	floating_ir_call,@object        # @floating_ir_call
    .globl	floating_ir_call
floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("
    .size	floating_ir_call, 26

    .type	floating_ir_declaration,@object # @floating_ir_declaration
    .globl	floating_ir_declaration
floating_ir_declaration:
    .asciz	"declare #b @#c#d("
    .size	floating_ir_declaration, 18

    .type	floating_ir_parameter,@object   # @floating_ir_parameter
    .globl	floating_ir_parameter
floating_ir_parameter:
    .asciz	"#b %out.#0"
    .size	floating_ir_parameter, 11

    .type	floating_ir_operand,@object     # @floating_ir_operand
    .globl	floating_ir_operand
floating_ir_operand:
    .asciz	"%out.#0"
    .size	floating_ir_operand, 8

    .type	floating_ir_text,@object        # @floating_ir_text
    .globl	floating_ir_text
floating_ir_text:
    .asciz	"#s"
    .size	floating_ir_text, 3

    .type	floating_ir_nl,@object          # @floating_ir_nl
    .globl	floating_ir_nl
floating_ir_nl:
    .asciz	"\n"
    .size	floating_ir_nl, 2

    .type	floating_ir_close,@object       # @floating_ir_close
    .globl	floating_ir_close
floating_ir_close:
    .asciz	")\n"
    .size	floating_ir_close, 3

    .type	floating_ir_comma,@object       # @floating_ir_comma
    .globl	floating_ir_comma
floating_ir_comma:
    .asciz	", "
    .size	floating_ir_comma, 3

    .type	floating_ir_conversion,@object  # @floating_ir_conversion
    .globl	floating_ir_conversion
floating_ir_conversion:
    .asciz	" to #s\n"
    .size	floating_ir_conversion, 8

    .type	floating_ir_result,@object      # @floating_ir_result
    .globl	floating_ir_result
floating_ir_result:
    .asciz	"%fp.#0"
    .size	floating_ir_result, 7

    .type	floating_ir_boolean,@object     # @floating_ir_boolean
    .globl	floating_ir_boolean
floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"
    .size	floating_ir_boolean, 33

    .type	floating_ir_store,@object       # @floating_ir_store
    .globl	floating_ir_store
floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	floating_ir_store, 30

    .section	".note.GNU-stack","",@progbits
