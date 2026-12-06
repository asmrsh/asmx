    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	packed_operand                  # -- Begin function packed_operand
    .p2align	1
    .type	packed_operand,@function
packed_operand:                         # @packed_operand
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
    lbu	a2, 0(a0)
    li	a3, 37
    bne	a2, a3, .LBB0_4
# %bb.1:                                # %next.7
    lbu	a2, 1(a0)
    addi	s0, a2, -120
    li	a2, 1
    bltu	a2, s0, .LBB0_4
# %bb.2:                                # %next.15
    lbu	a2, 3(a0)
    lbu	a3, 2(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 7
    srli	a2, a2, 48
    addi	a3, a3, -659
    bne	a2, a3, .LBB0_4
# %bb.3:                                # %next.21
    lbu	a2, 4(a0)
    addi	a2, a2, -58
    zext.b	a2, a2
    li	a3, 246
    bgeu	a2, a3, .LBB0_6
.LBB0_4:
    li	a0, 0
.LBB0_5:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.LBB0_6:                                # %next.31
    .cfi_restore_state
    addi	a0, a0, 4
    mv	s1, a1
    call	asmx_literal
    beqz	a0, .LBB0_5
# %bb.7:                                # %next.38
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
    sb	s0, 64(s1)
    call	asmx_x86_packed_name
    j	.LBB0_5
.Lfunc_end0:
    .size	packed_operand, .Lfunc_end0-packed_operand
    .cfi_endproc
                                        # -- End function
    .globl	packed_copy                     # -- Begin function packed_copy
    .p2align	1
    .type	packed_copy,@function
packed_copy:                            # @packed_copy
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
    mv	s11, a3
    mv	s1, a2
    mv	s2, a1
    beqz	a4, .LBB1_3
# %bb.1:                                # %entry
    li	s4, 4
    bnez	s11, .LBB1_4
.LBB1_2:
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(packed_zero_word)
    ld	s0, %pcrel_lo(.Lpcrel_hi0)(a1)
    j	.LBB1_5
.LBB1_3:
    li	s4, 2
    beqz	s11, .LBB1_2
.LBB1_4:                                # %entry
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(packed_copy_word)
    ld	s0, %pcrel_lo(.Lpcrel_hi1)(a1)
.LBB1_5:                                # %entry
    li	s5, 0
    srli	a1, s1, 8
    sd	a1, 64(sp)                      # 8-byte Folded Spill
    srli	a1, s1, 16
    sd	a1, 56(sp)                      # 8-byte Folded Spill
    srli	a1, s1, 24
    sd	a1, 48(sp)                      # 8-byte Folded Spill
    srli	a1, s1, 32
    sd	a1, 40(sp)                      # 8-byte Folded Spill
    srli	a1, s1, 40
    sd	a1, 32(sp)                      # 8-byte Folded Spill
    srli	a1, s1, 48
    sd	a1, 24(sp)                      # 8-byte Folded Spill
    srli	a1, s1, 56
    sd	a1, 16(sp)                      # 8-byte Folded Spill
    srli	a1, s11, 8
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    srli	s3, s11, 16
    srli	s6, s11, 24
    srli	s7, s11, 32
    srli	s8, s11, 40
    srli	s9, s11, 48
    srli	s10, s11, 56
.LBB1_6:                                # %next.61
                                        # =>This Inner Loop Header: Depth=1
    sb	zero, 4(s2)
    sb	zero, 5(s2)
    sb	zero, 6(s2)
    sb	zero, 7(s2)
    sb	s5, 0(s2)
    sb	zero, 1(s2)
    sb	zero, 2(s2)
    sb	zero, 3(s2)
    sb	s1, 8(s2)
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    sb	a1, 9(s2)
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    sb	a1, 10(s2)
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    sb	a1, 11(s2)
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    sb	a1, 12(s2)
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    sb	a1, 13(s2)
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    sb	a1, 14(s2)
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    sb	a1, 15(s2)
    sb	s11, 16(s2)
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    sb	a1, 17(s2)
    sb	s3, 18(s2)
    sb	s6, 19(s2)
    sb	s7, 20(s2)
    sb	s8, 21(s2)
    sb	s9, 22(s2)
    sb	s10, 23(s2)
    mv	a1, s0
    mv	a2, s2
    mv	a3, s1
    call	asmx_render
    addi	s5, s5, 1
    bne	s4, s5, .LBB1_6
# %bb.7:                                # %bb.complete
    li	a0, 1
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
.Lfunc_end1:
    .size	packed_copy, .Lfunc_end1-packed_copy
    .cfi_endproc
                                        # -- End function
    .globl	packed_access                   # -- Begin function packed_access
    .p2align	1
    .type	packed_access,@function
packed_access:                          # @packed_access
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
    mv	s2, a6
    mv	s3, a5
    mv	s1, a4
    mv	s0, a1
    mv	a1, a2
    mv	a2, a3
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB2_3
# %bb.1:                                # %next.104
    lbu	a1, 17(s0)
    lbu	a2, 18(s0)
    lbu	a3, 19(s0)
    lbu	a4, 16(s0)
    lbu	a5, 21(s0)
    lbu	a6, 22(s0)
    lbu	a7, 23(s0)
    lbu	t0, 20(s0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    lbu	a6, 24(s0)
    lbu	a7, 25(s0)
    lbu	t0, 26(s0)
    lbu	t1, 27(s0)
    or	a2, a2, a3
    or	a4, a4, a5
    or	a1, a1, a2
    slli	a4, a4, 32
    or	a5, a4, a1
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	a1, 28(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    or	a6, a7, a6
    or	a7, t1, t0
    or	a6, a7, a6
.Lpcrel_hi2:
    auipc	a7, %got_pcrel_hi(packed_shapes)
    slli	a2, a2, 8
    ld	a7, %pcrel_lo(.Lpcrel_hi2)(a7)
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a1, a1, a2
    or	a3, a3, a4
    or	a1, a1, a3
    slli	s3, s3, 3
    slli	a1, a1, 32
    add	a7, a7, s3
    or	a6, a1, a6
    addi	a3, a7, 48
    beqz	s2, .LBB2_4
# %bb.2:                                # %next.104
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(packed_vstore)
    ld	a2, %pcrel_lo(.Lpcrel_hi4)(a1)
    mv	a4, a5
    mv	a5, a6
    mv	a6, s1
    j	.LBB2_5
.LBB2_3:                                # %common.ret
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
.LBB2_4:
    .cfi_restore_state
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(packed_vload)
    ld	a2, %pcrel_lo(.Lpcrel_hi3)(a1)
    mv	a4, s1
.LBB2_5:                                # %next.104
    mv	a1, s0
    li	a7, 0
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
    tail	asmx_expand_native_vector
.Lfunc_end2:
    .size	packed_access, .Lfunc_end2-packed_access
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_packed           # -- Begin function asmx_lower_x86_packed
    .p2align	1
    .type	asmx_lower_x86_packed,@function
asmx_lower_x86_packed:                  # @asmx_lower_x86_packed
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
    mv	s6, a3
    mv	s3, a2
    mv	s0, a1
    mv	s1, a0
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
    or	s2, a2, a0
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(packed_vzero)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB3_4
# %bb.1:                                # %bb.zero_all_upper
    li	a0, 1
    bne	s6, a0, .LBB3_5
# %bb.2:                                # %next.635.preheader
    li	a0, 0
    call	asmx_x86_packed_name
    mv	a3, a0
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(packed_zero_upper)
    ld	s2, %pcrel_lo(.Lpcrel_hi11)(a0)
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 1
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 2
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 3
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 4
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 5
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 6
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 7
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 8
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 9
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 10
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 11
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 12
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 13
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 14
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
    li	a0, 15
    call	asmx_x86_packed_name
    mv	a3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
.LBB3_3:                                # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB3_6
.LBB3_4:                                # %next.167
    li	a0, 4
    bgeu	s6, a0, .LBB3_7
.LBB3_5:
    li	a0, 0
.LBB3_6:                                # %common.ret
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
.LBB3_7:                                # %next.171
    .cfi_restore_state
    lbu	s10, 0(s2)
    addi	a0, s10, -118
    seqz	s5, a0
    add	a0, s2, s5
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(packed_operations)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    li	a2, 10
    call	asmx_x86_find
    beqz	a0, .LBB3_6
# %bb.8:                                # %next.187
    lbu	s11, 8(a0)
    beqz	s11, .LBB3_11
# %bb.9:                                # %next.193
    addi	s8, s11, -9
    snez	a1, s8
    and	s2, s5, a1
    bnez	s2, .LBB3_17
# %bb.10:                               # %next.193
    li	s4, -4
    j	.LBB3_18
.LBB3_11:                               # %bb.move
    li	a0, 4
    bne	s6, a0, .LBB3_35
# %bb.12:                               # %bb.move_register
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB3_5
# %bb.13:                               # %next.544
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
    mv	a1, s0
    call	packed_operand
    beqz	a0, .LBB3_6
# %bb.14:                               # %next.553
    mv	s4, a0
    lbu	a0, 29(s3)
    lbu	a1, 25(s3)
    lbu	a2, 24(s3)
    lbu	a3, 28(s3)
    lbu	a4, 30(s3)
    lbu	a5, 31(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	s2, 64(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a0, a0, a1
    mv	a1, s0
    call	packed_operand
    beqz	a0, .LBB3_6
# %bb.15:                               # %next.564
    mv	s6, a0
    lbu	a0, 64(s0)
    addi	s5, s5, -1
    xor	a0, a0, s2
    and	a1, s2, s5
    snez	a0, a0
    andi	a1, a1, 1
    or	a0, a0, a1
    bnez	a0, .LBB3_5
# %bb.16:                               # %next.579
    li	a3, 2
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    call	asmx_x86_sync_low
    mv	a1, s0
    mv	a2, s6
    mv	a3, s4
    j	.LBB3_34
.LBB3_17:
    li	s4, -6
.LBB3_18:                               # %next.193
    add	s4, s4, s6
    li	a1, 7
    bltu	a1, s4, .LBB3_5
# %bb.19:                               # %next.209
    addi	s7, s4, 1
    addi	s5, s3, 8
    slli	a1, s7, 3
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
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB3_5
# %bb.20:                               # %next.226
    slli	s6, s6, 3
    add	s3, s3, s6
    lbu	a1, -3(s3)
    lbu	a2, -7(s3)
    lbu	a3, -8(s3)
    lbu	a4, -4(s3)
    lbu	a5, -2(s3)
    lbu	a6, -1(s3)
    lbu	a7, -6(s3)
    lbu	t0, -5(s3)
    slli	a2, a2, 8
    slli	a1, a1, 8
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    lbu	s9, 9(a0)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a0, t0, a7
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    mv	a1, s0
    call	packed_operand
    beqz	a0, .LBB3_6
# %bb.21:                               # %next.240
    mv	s6, a0
    sd	s9, 16(sp)                      # 8-byte Folded Spill
    lbu	s9, 64(s0)
    li	a0, 118
    beq	s10, a0, .LBB3_23
# %bb.22:                               # %next.240
    andi	a0, s9, 1
    bnez	a0, .LBB3_5
.LBB3_23:                               # %next.249
    beqz	s4, .LBB3_47
# %bb.24:
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(packed_memory_input)
    ld	t0, %pcrel_lo(.Lpcrel_hi7)(a0)
.LBB3_25:                               # %bb.second_operand
    sd	s9, 8(sp)                       # 8-byte Folded Spill
    li	a0, 9
    mv	s9, t0
    beq	s11, a0, .LBB3_27
# %bb.26:                               # %bb.second_operand
    mv	s9, s6
.LBB3_27:                               # %bb.second_operand
    beqz	s2, .LBB3_31
# %bb.28:                               # %next.274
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB3_5
# %bb.29:                               # %next.287
    mv	s2, t0
    lbu	a0, -23(s3)
    lbu	a1, -24(s3)
    lbu	a2, -19(s3)
    lbu	a3, -18(s3)
    lbu	a4, -17(s3)
    lbu	a5, -20(s3)
    lbu	a6, -22(s3)
    lbu	a7, -21(s3)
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
    call	packed_operand
    beqz	a0, .LBB3_6
# %bb.30:                               # %next.299
    mv	s9, a0
    lbu	a0, 64(s0)
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    mv	t0, s2
    bne	a0, a1, .LBB3_5
.LBB3_31:                               # %bb.arithmetic
    li	a0, 5
    bne	s11, a0, .LBB3_49
# %bb.32:                               # %bb.arithmetic
    bne	s9, t0, .LBB3_49
# %bb.33:                               # %bb.zero_vector
    mv	a0, s1
    mv	a1, s0
    mv	a2, s6
    li	a3, 0
    ld	s2, 8(sp)                       # 8-byte Folded Reload
.LBB3_34:                               # %bb.updated
    mv	a4, s2
    call	packed_copy
    j	.LBB3_61
.LBB3_35:                               # %next.438
    addi	a0, s6, -12
    li	a1, -6
    bltu	a0, a1, .LBB3_5
# %bb.36:                               # %next.444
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
    mv	a1, s0
    call	packed_operand
    mv	s4, a0
    beqz	a0, .LBB3_43
# %bb.37:                               # %bb.store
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB3_5
# %bb.38:                               # %bb.memory.thread
    lbu	s2, 64(s0)
    li	a0, 118
    beq	s10, a0, .LBB3_40
# %bb.39:                               # %bb.memory.thread
    andi	a0, s2, 1
    bnez	a0, .LBB3_5
.LBB3_40:                               # %next.509
    addi	s5, s3, 24
    addi	s7, s6, -3
    li	a3, 2
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    call	asmx_x86_sync_low
    mv	a1, a0
    li	a0, 1
    mv	s6, s4
.LBB3_41:                               # %bb.transferred
    mv	a6, a0
    mv	a0, a1
    mv	a1, s0
    mv	a2, s5
    mv	a3, s7
    mv	a4, s6
    mv	a5, s2
    call	packed_access
    mv	a1, a0
    snez	a0, a0
    bnez	s4, .LBB3_6
# %bb.42:                               # %bb.transferred
    bnez	a1, .LBB3_61
    j	.LBB3_6
.LBB3_43:                               # %next.453
    addi	s7, s6, -3
    addi	s5, s3, 8
    slli	a0, s7, 3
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
    bne	a1, a2, .LBB3_5
# %bb.44:                               # %next.468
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
    mv	a1, s0
    call	packed_operand
    beqz	a0, .LBB3_6
# %bb.45:                               # %bb.memory
    mv	s6, a0
    lbu	s2, 64(s0)
    li	a1, 118
    li	a0, 0
    beq	s10, a1, .LBB3_64
# %bb.46:                               # %bb.memory
    andi	a2, s2, 1
    mv	a1, s1
    bnez	a2, .LBB3_6
    j	.LBB3_41
.LBB3_47:                               # %next.252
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
    or	a0, a0, a2
    mv	a1, s0
    call	packed_operand
    beqz	a0, .LBB3_6
# %bb.48:                               # %next.261
    mv	t0, a0
    lbu	a0, 64(s0)
    bne	a0, s9, .LBB3_5
    j	.LBB3_25
.LBB3_49:                               # %next.316
    addi	a0, s11, -6
    addi	a1, s11, -15
    seqz	a0, a0
    seqz	a1, a1
    or	a0, a0, a1
    mv	s3, t0
    mv	s2, s9
    bnez	a0, .LBB3_51
# %bb.50:                               # %next.316
    mv	s3, s9
    mv	s2, t0
.LBB3_51:                               # %next.316
    beqz	s4, .LBB3_57
# %bb.52:                               # %next.351
    mv	a0, s1
    mv	a1, s0
    mv	a2, s5
    mv	a3, s7
    mv	a4, t0
    ld	a5, 8(sp)                       # 8-byte Folded Reload
    li	a6, 0
    call	packed_access
    beqz	a0, .LBB3_6
# %bb.53:                               # %next.369
    mv	a0, s1
    call	strlen
    li	a1, 9
    add	a0, a0, s1
    mv	s4, s2
    beq	s11, a1, .LBB3_60
# %bb.54:                               # %next.377
    li	a1, 6
    beq	s11, a1, .LBB3_58
# %bb.55:                               # %next.377
    li	a1, 15
    beq	s11, a1, .LBB3_58
# %bb.56:                               # %next.379
    li	a3, 2
    mv	a1, s0
    mv	a2, s3
    j	.LBB3_59
.LBB3_57:                               # %bb.join_first
    mv	s4, s2
    li	a3, 2
    mv	a0, s1
    mv	a1, s0
    mv	a2, s3
    mv	s2, t0
    call	asmx_x86_sync_low
    beq	s9, s2, .LBB3_60
.LBB3_58:                               # %bb.join_second
    li	a3, 2
    mv	a1, s0
    mv	a2, s4
.LBB3_59:                               # %bb.expanded
    call	asmx_x86_sync_low
.LBB3_60:                               # %bb.expanded
    slli	a1, s11, 2
    slli	s11, s11, 3
.Lpcrel_hi8:
    auipc	a2, %got_pcrel_hi(packed_portable)
.Lpcrel_hi9:
    auipc	a3, %got_pcrel_hi(packed_shapes)
    ld	a2, %pcrel_lo(.Lpcrel_hi8)(a2)
    ld	a3, %pcrel_lo(.Lpcrel_hi9)(a3)
    add	a1, a1, s11
    ld	a4, 16(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 4
    ld	s2, 8(sp)                       # 8-byte Folded Reload
    slli	a5, s2, 3
    add	a4, a4, a5
    seqz	a7, s8
    add	a2, a2, a1
    add	a3, a3, a4
    mv	a1, s0
    mv	a4, s6
    mv	a5, s3
    mv	a6, s4
    call	asmx_expand_native_vector
    beqz	a0, .LBB3_6
.LBB3_61:                               # %bb.updated
    mv	a0, s1
    call	strlen
    add	a0, a0, s1
    li	a3, 3
    mv	a1, s0
    mv	a2, s6
    call	asmx_x86_sync_low
    mv	a2, a0
    li	a1, 118
    li	a0, 1
    bne	s10, a1, .LBB3_6
# %bb.62:                               # %bb.updated
    bnez	s2, .LBB3_6
# %bb.63:                               # %next.616
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(packed_zero_upper)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s6
    j	.LBB3_3
.LBB3_64:
    mv	a1, s1
    j	.LBB3_41
.Lfunc_end3:
    .size	asmx_lower_x86_packed, .Lfunc_end3-asmx_lower_x86_packed
    .cfi_endproc
                                        # -- End function
    .type	packed_operations,@object       # @packed_operations
    .section	.rodata,"a",@progbits
    .globl	packed_operations
packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"
    .size	packed_operations, 541

    .type	packed_portable,@object         # @packed_portable
    .globl	packed_portable
packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"
    .size	packed_portable, 192

    .type	packed_shapes,@object           # @packed_shapes
    .globl	packed_shapes
packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"
    .size	packed_shapes, 96

    .type	packed_vzero,@object            # @packed_vzero
    .globl	packed_vzero
packed_vzero:
    .asciz	"vzeroupper"
    .size	packed_vzero, 11

    .type	packed_vload,@object            # @packed_vload
    .globl	packed_vload
packed_vload:
    .asciz	"vload"
    .size	packed_vload, 6

    .type	packed_vstore,@object           # @packed_vstore
    .globl	packed_vstore
packed_vstore:
    .asciz	"vstore"
    .size	packed_vstore, 7

    .type	packed_memory_input,@object     # @packed_memory_input
    .globl	packed_memory_input
packed_memory_input:
    .asciz	"sse_packed_mem"
    .size	packed_memory_input, 15

    .type	packed_copy_word,@object        # @packed_copy_word
    .globl	packed_copy_word
packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"
    .size	packed_copy_word, 40

    .type	packed_zero_word,@object        # @packed_zero_word
    .globl	packed_zero_word
packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"
    .size	packed_zero_word, 27

    .type	packed_zero_upper,@object       # @packed_zero_upper
    .globl	packed_zero_upper
packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"
    .size	packed_zero_upper, 51

    .section	".note.GNU-stack","",@progbits
