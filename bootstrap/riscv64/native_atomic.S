    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	native_atomic_punct             # -- Begin function native_atomic_punct
    .p2align	1
    .type	native_atomic_punct,@function
native_atomic_punct:                    # @native_atomic_punct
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
.Lfunc_end0:
    .size	native_atomic_punct, .Lfunc_end0-native_atomic_punct
                                        # -- End function
    .globl	native_atomic_order             # -- Begin function native_atomic_order
    .p2align	1
    .type	native_atomic_order,@function
native_atomic_order:                    # @native_atomic_order
# %bb.0:                                # %entry
    li	a1, 3
    addi	a0, a0, -1
    bltu	a1, a0, .LBB1_2
# %bb.1:                                # %switch.lookup
.Lpcrel_hi1:
    auipc	a1, %pcrel_hi(.Lswitch.table.asmx_native_atomic_emit)
    slli	a0, a0, 3
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi1)
    add	a0, a0, a1
    ld	a0, 0(a0)
    ret
.LBB1_2:
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(native_atomic_relaxed)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    ret
.Lfunc_end1:
    .size	native_atomic_order, .Lfunc_end1-native_atomic_order
                                        # -- End function
    .globl	asmx_native_atomic_emit         # -- Begin function asmx_native_atomic_emit
    .p2align	1
    .type	asmx_native_atomic_emit,@function
asmx_native_atomic_emit:                # @asmx_native_atomic_emit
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
    mv	s1, a7
    mv	a7, a3
    mv	s0, a1
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(native_atomic_sizes)
    ld	a3, %pcrel_lo(.Lpcrel_hi2)(a1)
    addi	a6, a6, -1
    li	a1, 3
    slli	a5, a5, 1
    bltu	a1, a6, .LBB2_2
# %bb.1:                                # %switch.lookup
.Lpcrel_hi4:
    auipc	a1, %pcrel_hi(.Lswitch.table.asmx_native_atomic_emit)
    slli	a6, a6, 3
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi4)
    add	a1, a1, a6
    ld	a1, 0(a1)
    j	.LBB2_3
.LBB2_2:
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(native_atomic_relaxed)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
.LBB2_3:                                # %native_atomic_order.exit
    ld	s2, 80(sp)
    add	a3, a3, a5
    lbu	t5, 0(a2)
    srli	a5, a1, 8
    srli	a6, a1, 16
    srli	t0, a1, 24
    srli	t1, a1, 32
    srli	t2, a1, 40
    li	t6, 48
    srli	t3, a1, 48
    srli	t4, a1, 56
    bne	t5, t6, .LBB2_5
# %bb.4:
.Lpcrel_hi5:
    auipc	a2, %got_pcrel_hi(native_atomic_ignored)
    ld	a2, %pcrel_lo(.Lpcrel_hi5)(a2)
.LBB2_5:                                # %native_atomic_order.exit
    srli	t5, a2, 8
    srli	t6, a2, 16
    srli	s3, a2, 24
    srli	s4, a2, 32
    srli	s5, a2, 40
    srli	s6, a2, 48
    srli	s7, a2, 56
    sb	t1, 4(s0)
    sb	t2, 5(s0)
    sb	t3, 6(s0)
    sb	t4, 7(s0)
    sb	a1, 0(s0)
    sb	a5, 1(s0)
    sb	a6, 2(s0)
    sb	t0, 3(s0)
    sb	s4, 12(s0)
    sb	s5, 13(s0)
    sb	s6, 14(s0)
    sb	s7, 15(s0)
    sb	a2, 8(s0)
    sb	t5, 9(s0)
    sb	t6, 10(s0)
    sb	s3, 11(s0)
    srli	a1, a7, 8
    srli	a2, a7, 16
    srli	a5, a7, 24
    srli	a6, a7, 32
    srli	t0, a7, 40
    srli	t1, a7, 48
    srli	t2, a7, 56
    sb	a6, 20(s0)
    sb	t0, 21(s0)
    sb	t1, 22(s0)
    sb	t2, 23(s0)
    sb	a7, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a5, 19(s0)
    srli	a1, a4, 8
    srli	a2, a4, 16
    srli	a5, a4, 24
    srli	a6, a4, 32
    srli	a7, a4, 40
    srli	t0, a4, 48
    srli	t1, a4, 56
    sb	a6, 28(s0)
    sb	a7, 29(s0)
    sb	t0, 30(s0)
    sb	t1, 31(s0)
    sb	a4, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a5, 27(s0)
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(native_atomic_head)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    mv	a2, s0
    call	asmx_render
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(native_atomic_argument)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    beqz	s2, .LBB2_7
# %bb.6:                                # %next.92
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(native_atomic_argument)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    mv	a2, s0
    mv	a3, s2
    call	asmx_render
.LBB2_7:                                # %bb.finish
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(native_atomic_newline)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    mv	a2, s0
    li	a3, 0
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
    tail	asmx_render
.Lfunc_end2:
    .size	asmx_native_atomic_emit, .Lfunc_end2-asmx_native_atomic_emit
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_rv_order          # -- Begin function native_atomic_rv_order
    .p2align	1
    .type	native_atomic_rv_order,@function
native_atomic_rv_order:                 # @native_atomic_rv_order
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
    lbu	a0, 0(a0)
    beqz	a0, .LBB3_6
# %bb.1:                                # %next.117
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_aq)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB3_3
# %bb.2:
    li	a0, 1
    j	.LBB3_6
.LBB3_3:                                # %next.125
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_rl)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB3_5
# %bb.4:
    li	a0, 2
    j	.LBB3_6
.LBB3_5:                                # %next.133
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_aqrl)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	a0, s0
    call	asmx_streq
    snez	a0, a0
    addi	a0, a0, -1
    ori	a0, a0, 3
.LBB3_6:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end3:
    .size	native_atomic_rv_order, .Lfunc_end3-native_atomic_rv_order
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_operand     # -- Begin function native_atomic_fence_operand
    .p2align	1
    .type	native_atomic_fence_operand,@function
native_atomic_fence_operand:            # @native_atomic_fence_operand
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
    mv	s1, a0
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(native_atomic_fence_rv)
    ld	s2, %pcrel_lo(.Lpcrel_hi13)(a0)
    li	s0, 1
.LBB4_1:                                # %next.152
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB4_4
# %bb.2:                                # %next.159
                                        #   in Loop: Header=BB4_1 Depth=1
    lbu	a0, 5(s2)
    addi	s2, s2, 5
    addi	s0, s0, 1
    bnez	a0, .LBB4_1
# %bb.3:
    li	s0, 0
.LBB4_4:                                # %common.ret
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
.Lfunc_end4:
    .size	native_atomic_fence_operand, .Lfunc_end4-native_atomic_fence_operand
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_riscv       # -- Begin function native_atomic_fence_riscv
    .p2align	1
    .type	native_atomic_fence_riscv,@function
native_atomic_fence_riscv:              # @native_atomic_fence_riscv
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
    mv	s3, a3
    mv	s2, a2
    mv	s0, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
    or	s4, a2, a0
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_tso)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB5_3
# %bb.1:                                # %bb.ordering_tso
    li	a0, 1
    bne	s3, a0, .LBB5_18
# %bb.2:
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(native_atomic_acqrel)
    ld	a3, %pcrel_lo(.Lpcrel_hi20)(a0)
    j	.LBB5_23
.LBB5_3:                                # %next.180
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(native_atomic_fence)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB5_24
# %bb.4:                                # %next.188
    li	a0, 1
    beq	s3, a0, .LBB5_22
# %bb.5:                                # %next.188
    li	a0, 4
    bne	s3, a0, .LBB5_18
# %bb.6:                                # %next.196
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
    bne	a0, a1, .LBB5_18
# %bb.7:                                # %next.203
    li	s5, 0
    lbu	a0, 9(s2)
    lbu	a1, 13(s2)
    lbu	a2, 8(s2)
    lbu	a3, 10(s2)
    lbu	a4, 12(s2)
    lbu	a5, 14(s2)
    lbu	a6, 15(s2)
    lbu	a7, 11(s2)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi16:
    auipc	a4, %got_pcrel_hi(native_atomic_fence_rv)
    slli	a7, a7, 24
    ld	s4, %pcrel_lo(.Lpcrel_hi16)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s3, a1, a0
.LBB5_8:                                # %next.152.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s4
    call	asmx_streq
    bnez	a0, .LBB5_10
# %bb.9:                                # %next.159.i
                                        #   in Loop: Header=BB5_8 Depth=1
    lbu	a1, 5(s4)
    addi	s4, s4, 5
    addi	s5, s5, -1
    bnez	a1, .LBB5_8
    j	.LBB5_24
.LBB5_10:                               # %native_atomic_fence_operand.exit
    li	a0, 1
    beq	s5, a0, .LBB5_18
# %bb.11:                               # %next.210
    lbu	a0, 25(s2)
    lbu	a1, 29(s2)
    lbu	a2, 24(s2)
    lbu	a3, 26(s2)
    lbu	a4, 28(s2)
    lbu	a5, 30(s2)
    lbu	a6, 31(s2)
    lbu	a7, 27(s2)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi17:
    auipc	a4, %got_pcrel_hi(native_atomic_fence_rv)
    slli	a7, a7, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi17)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s2, a1, a0
    li	s4, 3
.LBB5_12:                               # %next.152.i26
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB5_14
# %bb.13:                               # %next.159.i32
                                        #   in Loop: Header=BB5_12 Depth=1
    lbu	a1, 5(s3)
    addi	s3, s3, 5
    addi	s4, s4, -1
    bnez	a1, .LBB5_12
    j	.LBB5_24
.LBB5_14:                               # %native_atomic_fence_operand.exit39
    li	a0, 4
    beq	s4, a0, .LBB5_18
# %bb.15:                               # %next.217
    addi	a0, s5, 3
    seqz	a0, a0
    snez	a1, s4
    beq	a0, a1, .LBB5_18
# %bb.16:                               # %next.226
    xori	a0, s5, -2
    xori	a1, s4, 2
    or	a0, a0, a1
    beqz	a0, .LBB5_19
# %bb.17:                               # %next.226
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(native_atomic_acquire)
    ld	a3, %pcrel_lo(.Lpcrel_hi19)(a1)
    j	.LBB5_20
.LBB5_18:
    li	a0, 0
    j	.LBB5_24
.LBB5_19:
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(native_atomic_release)
    ld	a3, %pcrel_lo(.Lpcrel_hi18)(a1)
.LBB5_20:                               # %next.226
    beqz	a0, .LBB5_23
# %bb.21:                               # %next.226
    xori	a0, s4, 1
    or	a0, s5, a0
    seqz	a0, a0
    bnez	a0, .LBB5_23
.LBB5_22:                               # %bb.sequential.i
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(native_atomic_seq)
    ld	a3, %pcrel_lo(.Lpcrel_hi21)(a0)
.LBB5_23:                               # %native_atomic_order.exit
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(native_atomic_fence_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    li	a0, 1
.LBB5_24:                               # %common.ret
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
.Lfunc_end5:
    .size	native_atomic_fence_riscv, .Lfunc_end5-native_atomic_fence_riscv
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_atomic            # -- Begin function asmx_lower_rv_atomic
    .p2align	1
    .type	asmx_lower_rv_atomic,@function
asmx_lower_rv_atomic:                   # @asmx_lower_rv_atomic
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
    lbu	a5, 1(a2)
    lbu	a6, 0(a2)
    lbu	a7, 5(a2)
    lbu	t0, 6(a2)
    lbu	t1, 7(a2)
    lbu	t2, 4(a2)
    lbu	t3, 2(a2)
    lbu	t4, 3(a2)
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
    or	s3, a6, a5
    lbu	a5, 1(s3)
    lbu	a6, 0(s3)
    slli	a5, a5, 8
    or	a5, a6, a5
    slli	a5, a5, 48
    lui	a6, 7
    srli	a5, a5, 48
    addi	a6, a6, -671
    bne	a5, a6, .LBB6_4
# %bb.1:                                # %bb.operation
    addi	s9, a3, -8
    li	a5, 1
    bgeu	a5, s9, .LBB6_5
.LBB6_2:
    li	a0, 0
.LBB6_3:                                # %common.ret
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
.LBB6_4:                                # %next.277
    .cfi_restore_state
    .cfi_remember_state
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
    tail	native_atomic_fence_riscv
.LBB6_5:                                # %next.299.preheader
    .cfi_restore_state
    mv	s10, a3
    mv	s6, a2
    mv	s2, a0
    mv	s7, a4
    mv	s0, a1
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(native_atomic_rv)
    ld	s4, %pcrel_lo(.Lpcrel_hi23)(a0)
    addi	s1, s4, 8
    li	s8, 46
    j	.LBB6_7
.LBB6_6:                                # %bb.advance
                                        #   in Loop: Header=BB6_7 Depth=1
    lbu	a0, 9(s1)
    addi	s4, s1, 9
    addi	s1, s1, 17
    beqz	a0, .LBB6_3
.LBB6_7:                                # %next.299
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    call	strlen
    mv	s5, a0
    mv	a0, s3
    mv	a1, s4
    mv	a2, s5
    call	strncmp
    bnez	a0, .LBB6_6
# %bb.8:                                # %next.311
                                        #   in Loop: Header=BB6_7 Depth=1
    add	s4, s3, s5
    lbu	a0, 0(s4)
    bne	a0, s8, .LBB6_6
# %bb.9:                                # %bb.size
    lbu	a4, 1(s4)
    li	a0, 103
    blt	a0, a4, .LBB6_14
# %bb.10:                               # %bb.size
    li	a0, 98
    mv	a2, s0
    mv	a1, s6
    mv	a3, s10
    beq	a4, a0, .LBB6_17
# %bb.11:                               # %bb.size
    li	a6, 100
    li	a0, 0
    bne	a4, a6, .LBB6_3
# %bb.12:                               # %bb.double
    li	a0, 11
    beq	s7, a0, .LBB6_2
# %bb.13:
    li	s3, 3
    li	s8, 1
    j	.LBB6_19
.LBB6_14:                               # %bb.size
    li	a0, 119
    mv	a2, s0
    mv	a1, s6
    mv	a3, s10
    beq	a4, a0, .LBB6_18
# %bb.15:                               # %bb.size
    li	a5, 104
    li	a0, 0
    bne	a4, a5, .LBB6_3
# %bb.16:                               # %bb.half
    li	s8, 0
    li	s3, 1
    j	.LBB6_19
.LBB6_17:
    li	s8, 0
    li	s3, 0
    j	.LBB6_19
.LBB6_18:                               # %bb.word
    li	s8, 0
    li	s3, 2
.LBB6_19:                               # %bb.syntax
    addi	s4, s4, 2
    lbu	a0, 0(s4)
    beqz	a0, .LBB6_22
# %bb.20:                               # %next.117.i
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_aq)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB6_23
# %bb.21:
    li	s4, 1
    j	.LBB6_27
.LBB6_22:
    li	s4, 0
    j	.LBB6_28
.LBB6_23:                               # %next.125.i
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_rl)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB6_25
# %bb.24:
    li	s4, 2
    j	.LBB6_27
.LBB6_25:                               # %next.133.i
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(native_atomic_rv_aqrl)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB6_3
# %bb.26:
    li	s4, 3
.LBB6_27:                               # %next.339
    mv	a2, s0
    mv	a1, s6
    mv	a3, s10
.LBB6_28:                               # %next.339
    lbu	a0, 17(a1)
    lbu	a4, 16(a1)
    lbu	a5, 21(a1)
    lbu	a6, 22(a1)
    lbu	a7, 23(a1)
    lbu	t0, 20(a1)
    lbu	t1, 18(a1)
    lbu	t2, 19(a1)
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
    li	a0, 44
    bne	a4, a0, .LBB6_2
# %bb.29:                               # %next.346
    lbu	a4, 33(a1)
    lbu	a5, 32(a1)
    lbu	a6, 37(a1)
    lbu	a7, 38(a1)
    lbu	t0, 39(a1)
    lbu	t1, 36(a1)
    lbu	t2, 34(a1)
    lbu	t3, 35(a1)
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
    lbu	a4, 0(a4)
    bne	a4, a0, .LBB6_2
# %bb.30:                               # %next.353
    slli	a3, a3, 3
    add	s10, a1, a3
    lbu	a0, -23(s10)
    lbu	a3, -24(s10)
    lbu	a4, -19(s10)
    lbu	a5, -18(s10)
    lbu	a6, -17(s10)
    lbu	a7, -20(s10)
    lbu	t0, -22(s10)
    lbu	t1, -21(s10)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a0, a0, a5
    slli	a3, a3, 32
    or	a0, a0, a3
    lbu	a0, 0(a0)
    li	a3, 40
    bne	a0, a3, .LBB6_2
# %bb.31:                               # %next.363
    lbu	a0, -7(s10)
    lbu	a3, -8(s10)
    lbu	a4, -3(s10)
    lbu	a5, -2(s10)
    lbu	a6, -1(s10)
    lbu	a7, -4(s10)
    lbu	t0, -6(s10)
    lbu	t1, -5(s10)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a0, a0, a5
    slli	a3, a3, 32
    or	a0, a0, a3
    lbu	a0, 0(a0)
    li	a3, 41
    bne	a0, a3, .LBB6_2
# %bb.32:                               # %next.373
    beqz	s9, .LBB6_35
# %bb.33:                               # %next.375
    lbu	a0, 41(a1)
    lbu	a3, 40(a1)
    lbu	a4, 45(a1)
    lbu	a5, 46(a1)
    lbu	a6, 47(a1)
    lbu	a7, 44(a1)
    lbu	t0, 42(a1)
    lbu	a1, 43(a1)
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
    slli	a3, a3, 32
    or	a0, a0, a3
    mv	a1, a2
    call	asmx_literal
    beqz	a0, .LBB6_3
# %bb.34:                               # %next.384
    lbu	a1, 1(s0)
    lbu	a2, 0(s0)
    lbu	a3, 5(s0)
    lbu	a4, 6(s0)
    lbu	a5, 7(s0)
    lbu	a6, 4(s0)
    lbu	a7, 2(s0)
    lbu	a0, 3(s0)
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
    mv	a1, s6
    bnez	a0, .LBB6_2
.LBB6_35:                               # %bb.operands
    lbu	a0, 9(a1)
    lbu	a2, 8(a1)
    lbu	a3, 13(a1)
    lbu	a4, 14(a1)
    lbu	a5, 15(a1)
    lbu	a6, 12(a1)
    lbu	a7, 10(a1)
    lbu	a1, 11(a1)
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
    call	asmx_rv_register
    beqz	a0, .LBB6_3
# %bb.36:                               # %next.395
    mv	s5, a0
    lbu	a0, 25(s6)
    lbu	a1, 24(s6)
    lbu	a2, 29(s6)
    lbu	a3, 30(s6)
    lbu	a4, 31(s6)
    lbu	a5, 28(s6)
    lbu	a6, 26(s6)
    lbu	a7, 27(s6)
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
    beqz	a0, .LBB6_3
# %bb.37:                               # %next.402
    mv	s6, a0
    lbu	a0, -15(s10)
    lbu	a1, -16(s10)
    lbu	a2, -11(s10)
    lbu	a3, -10(s10)
    lbu	a4, -9(s10)
    lbu	a5, -12(s10)
    lbu	a6, -14(s10)
    lbu	a7, -13(s10)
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
    beqz	a0, .LBB6_3
# %bb.38:                               # %next.414
    mv	a3, a0
    lbu	a0, 8(s1)
    addi	a0, a0, -2
    snez	a0, a0
    addi	a0, a0, -1
    and	t0, a0, s5
    mv	a0, s2
    mv	a1, s0
    mv	a2, s5
    mv	a4, s6
    mv	a5, s3
    mv	a6, s4
    mv	a7, s1
    sd	t0, 0(sp)
    call	asmx_native_atomic_emit
    lbu	a1, 0(s5)
    addi	a1, a1, -48
    seqz	a1, a1
    or	a1, s8, a1
    bnez	a1, .LBB6_41
# %bb.39:                               # %next.452
    li	a1, -8
    sll	a1, a1, s3
    addi	a1, a1, 64
    mv	a2, s0
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	a1, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    srli	a1, s5, 8
    srli	a3, s5, 16
    srli	a4, s5, 24
    srli	a5, s5, 32
    srli	a6, s5, 40
    srli	a7, s5, 48
    srli	t0, s5, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s5, 8(s0)
    sb	a1, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(native_atomic_extend)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    li	a3, 0
    call	asmx_render
    li	a1, 11
    bne	s7, a1, .LBB6_41
# %bb.40:                               # %next.475
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(native_atomic_32)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.LBB6_41:
    li	a0, 1
    j	.LBB6_3
.Lfunc_end6:
    .size	asmx_lower_rv_atomic, .Lfunc_end6-asmx_lower_rv_atomic
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_a64         # -- Begin function native_atomic_fence_a64
    .p2align	1
    .type	native_atomic_fence_a64,@function
native_atomic_fence_a64:                # @native_atomic_fence_a64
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
    mv	s0, a1
    li	a1, 2
    bne	a3, a1, .LBB7_8
# %bb.1:                                # %next.494
    mv	s1, a0
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a3, 13(a2)
    lbu	a4, 12(a2)
    lbu	a5, 14(a2)
    lbu	a6, 15(a2)
    lbu	a7, 10(a2)
    lbu	a2, 11(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(native_atomic_fence_arm)
    or	a4, a6, a5
    ld	s3, %pcrel_lo(.Lpcrel_hi29)(a1)
    slli	a7, a7, 16
    slli	a2, a2, 24
    or	a1, a2, a7
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	s2, a3, a0
    addi	s5, s3, 4
.LBB7_2:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    call	strlen
    mv	s4, a0
    mv	a0, s2
    mv	a1, s3
    mv	a2, s4
    call	strncmp
    beqz	a0, .LBB7_9
# %bb.3:                                # %bb.scope
                                        #   in Loop: Header=BB7_2 Depth=1
    lbu	a0, 0(s5)
    mv	s3, s5
    addi	s5, s5, 4
    bnez	a0, .LBB7_2
# %bb.4:                                # %bb.suffix
    lbu	a0, 0(s2)
    beqz	a0, .LBB7_10
.LBB7_5:                                # %next.522
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a0, a0, 48
    lui	a1, 7
    srli	a0, a0, 48
    addi	a1, a1, 1139
    beq	a0, a1, .LBB7_7
# %bb.6:                                # %next.522
    lui	a1, 6
    addi	a1, a1, 1132
    bne	a0, a1, .LBB7_8
.LBB7_7:                                # %next.533
    lbu	a1, 2(s2)
    beqz	a1, .LBB7_13
.LBB7_8:
    li	a0, 0
    j	.LBB7_12
.LBB7_9:                                # %bb.scoped
    add	s2, s2, s4
    lbu	a0, 0(s2)
    bnez	a0, .LBB7_5
.LBB7_10:
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(native_atomic_seq)
    ld	a3, %pcrel_lo(.Lpcrel_hi30)(a0)
.LBB7_11:                               # %native_atomic_order.exit
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(native_atomic_fence_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    li	a0, 1
.LBB7_12:                               # %common.ret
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
.LBB7_13:                               # %next.537
    .cfi_restore_state
    lui	a1, 6
    addi	a1, a1, 1132
    beq	a0, a1, .LBB7_15
# %bb.14:                               # %next.537
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(native_atomic_release)
    ld	a3, %pcrel_lo(.Lpcrel_hi32)(a0)
    j	.LBB7_11
.LBB7_15:
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(native_atomic_acquire)
    ld	a3, %pcrel_lo(.Lpcrel_hi31)(a0)
    j	.LBB7_11
.Lfunc_end7:
    .size	native_atomic_fence_a64, .Lfunc_end7-native_atomic_fence_a64
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_atomic           # -- Begin function asmx_lower_arm_atomic
    .p2align	1
    .type	asmx_lower_arm_atomic,@function
asmx_lower_arm_atomic:                  # @asmx_lower_arm_atomic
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
    mv	s5, a3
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
    or	s4, a2, a0
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(native_atomic_dmb)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB8_11
# %bb.1:                                # %bb.fence
    li	a0, 2
    bne	s5, a0, .LBB8_54
# %bb.2:                                # %next.494.i
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
    lbu	a3, 12(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 10(s3)
    lbu	a7, 11(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
.Lpcrel_hi38:
    auipc	a1, %got_pcrel_hi(native_atomic_fence_arm)
    or	a4, a4, a5
    ld	s3, %pcrel_lo(.Lpcrel_hi38)(a1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s2, a2, a0
    addi	s5, s3, 4
.LBB8_3:                                # %next.501.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    call	strlen
    mv	s4, a0
    mv	a0, s2
    mv	a1, s3
    mv	a2, s4
    call	strncmp
    beqz	a0, .LBB8_16
# %bb.4:                                # %bb.scope.i
                                        #   in Loop: Header=BB8_3 Depth=1
    lbu	a0, 0(s5)
    mv	s3, s5
    addi	s5, s5, 4
    bnez	a0, .LBB8_3
# %bb.5:                                # %bb.suffix.i
    lbu	a0, 0(s2)
    beqz	a0, .LBB8_17
.LBB8_6:                                # %next.522.i
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a0, a0, 48
    lui	a1, 7
    srli	a0, a0, 48
    addi	a1, a1, 1139
    beq	a0, a1, .LBB8_8
# %bb.7:                                # %next.522.i
    lui	a1, 6
    addi	a1, a1, 1132
    bne	a0, a1, .LBB8_54
.LBB8_8:                                # %next.533.i
    lbu	a1, 2(s2)
    bnez	a1, .LBB8_54
# %bb.9:                                # %next.537.i
    lui	a1, 6
    addi	a1, a1, 1132
    beq	a0, a1, .LBB8_27
# %bb.10:                               # %next.537.i
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(native_atomic_release)
    ld	a3, %pcrel_lo(.Lpcrel_hi41)(a0)
    j	.LBB8_18
.LBB8_11:                               # %next.568
    li	a0, 8
    beq	s5, a0, .LBB8_13
# %bb.12:                               # %next.568
    li	a0, 6
    bne	s5, a0, .LBB8_54
.LBB8_13:                               # %next.577
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(native_atomic_arm)
    ld	s7, %pcrel_lo(.Lpcrel_hi35)(a0)
    addi	s2, s7, 8
.LBB8_14:                               # %next.582
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s7
    call	strlen
    mv	s6, a0
    mv	a0, s4
    mv	a1, s7
    mv	a2, s6
    call	strncmp
    beqz	a0, .LBB8_20
# %bb.15:                               # %next.594
                                        #   in Loop: Header=BB8_14 Depth=1
    lbu	a0, 9(s2)
    addi	s7, s2, 9
    addi	s2, s2, 17
    bnez	a0, .LBB8_14
    j	.LBB8_55
.LBB8_16:                               # %bb.scoped.i
    add	s2, s2, s4
    lbu	a0, 0(s2)
    bnez	a0, .LBB8_6
.LBB8_17:
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(native_atomic_seq)
    ld	a3, %pcrel_lo(.Lpcrel_hi39)(a0)
.LBB8_18:                               # %native_atomic_order.exit.i
.Lpcrel_hi42:
    auipc	a0, %got_pcrel_hi(native_atomic_fence_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
.LBB8_19:                               # %common.ret
    li	a0, 1
    j	.LBB8_55
.LBB8_20:                               # %bb.suffix
    lbu	s10, 8(s2)
    addi	a0, s5, -6
    seqz	a0, a0
    sltiu	a1, s10, 2
    beq	a0, a1, .LBB8_54
# %bb.21:                               # %next.608
    add	a0, s4, s6
    lbu	a1, 0(a0)
    addi	a2, a1, -97
    seqz	a2, a2
    add	a0, a0, a2
    lbu	a3, 0(a0)
    li	a4, 2
    bne	s10, a4, .LBB8_23
# %bb.22:                               # %next.608
    li	a4, 97
    beq	a1, a4, .LBB8_54
.LBB8_23:                               # %next.634
    addi	a1, a3, -108
    li	a3, 3
    seqz	a1, a1
    bltu	s10, a3, .LBB8_25
# %bb.24:                               # %next.634
    or	a4, a2, a1
    bnez	a4, .LBB8_54
.LBB8_25:                               # %next.643
    bne	s10, a3, .LBB8_28
# %bb.26:                               # %next.643
    li	s4, 1
    j	.LBB8_29
.LBB8_27:
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(native_atomic_acquire)
    ld	a3, %pcrel_lo(.Lpcrel_hi40)(a0)
    j	.LBB8_18
.LBB8_28:
    slli	a3, a1, 1
    or	s4, a3, a2
.LBB8_29:                               # %next.643
    li	a2, 4
    bne	s10, a2, .LBB8_31
# %bb.30:                               # %next.643
    li	s4, 2
.LBB8_31:                               # %next.643
    lbu	a2, 9(s3)
    lbu	a3, 8(s3)
    lbu	a4, 13(s3)
    lbu	a5, 14(s3)
    lbu	a6, 15(s3)
    lbu	a7, 12(s3)
    lbu	t0, 10(s3)
    lbu	t1, 11(s3)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	s8, a3, a2
    lbu	s7, 0(s8)
    addi	a2, s7, -121
    zext.b	a2, a2
    li	a3, 254
    bltu	a2, a3, .LBB8_54
# %bb.32:                               # %next.666
    add	a1, a1, a0
    lbu	a0, 0(a1)
    beqz	a0, .LBB8_38
# %bb.33:                               # %next.670
    li	a2, 120
    beq	s7, a2, .LBB8_54
# %bb.34:                               # %next.672
    lbu	a1, 1(a1)
    bnez	a1, .LBB8_54
# %bb.35:                               # %next.676
    li	a1, 104
    beq	a0, a1, .LBB8_37
# %bb.36:                               # %next.676
    li	a1, 98
    bne	a0, a1, .LBB8_54
.LBB8_37:                               # %next.685
    addi	a0, a0, -98
    snez	s6, a0
    j	.LBB8_39
.LBB8_38:                               # %bb.natural
    addi	a0, s7, -119
    seqz	a0, a0
    xori	s6, a0, 3
.LBB8_39:                               # %bb.shape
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
    bne	a0, a1, .LBB8_54
# %bb.40:                               # %next.696
    li	a0, 6
    beq	s5, a0, .LBB8_42
# %bb.41:                               # %next.696
    li	a0, 40
    j	.LBB8_43
.LBB8_42:
    li	a0, 24
.LBB8_43:                               # %next.696
    add	a0, a0, s3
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
    bne	a1, a2, .LBB8_54
# %bb.44:                               # %next.706
    lbu	a1, 17(a0)
    lbu	a2, 16(a0)
    lbu	a3, 21(a0)
    lbu	a4, 22(a0)
    lbu	a5, 23(a0)
    lbu	a6, 20(a0)
    lbu	a7, 18(a0)
    lbu	t0, 19(a0)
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
    bne	a1, a2, .LBB8_54
# %bb.45:                               # %next.716
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 13(a0)
    lbu	a4, 14(a0)
    lbu	a5, 15(a0)
    lbu	a6, 12(a0)
    lbu	a7, 10(a0)
    lbu	a0, 11(a0)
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
    li	a1, 120
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB8_55
# %bb.46:                               # %next.731
    mv	s9, a0
    mv	a0, s8
    mv	a1, s7
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB8_55
# %bb.47:                               # %next.740
    mv	s8, a0
    li	a0, 6
    bne	s5, a0, .LBB8_50
# %bb.48:                               # %bb.short_form
    li	a0, 3
    bne	s10, a0, .LBB8_56
# %bb.49:                               # %next.777
    li	t0, 0
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(native_atomic_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi37)(a0)
    mv	a2, s8
    j	.LBB8_59
.LBB8_50:                               # %next.744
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
    bne	a0, a1, .LBB8_54
# %bb.51:                               # %next.751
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
    or	a0, a0, a2
    mv	a1, s7
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB8_55
# %bb.52:                               # %next.762
    addi	a1, s10, -1
    li	a2, 1
    snez	a1, a1
    beq	s10, a2, .LBB8_57
# %bb.53:                               # %next.762
    mv	a2, a0
    mv	a0, s8
    j	.LBB8_58
.LBB8_54:
    li	a0, 0
.LBB8_55:                               # %common.ret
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
.LBB8_56:
    .cfi_restore_state
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(native_atomic_zero)
    ld	a2, %pcrel_lo(.Lpcrel_hi36)(a0)
    li	t0, 0
    j	.LBB8_60
.LBB8_57:
    mv	a2, s8
.LBB8_58:                               # %next.762
    addi	a1, a1, -1
    and	t0, a1, s8
.LBB8_59:                               # %bb.emit
    mv	s8, a0
.LBB8_60:                               # %bb.emit
    mv	a0, s1
    mv	a1, s0
    mv	a3, s9
    mv	a4, s8
    mv	a5, s6
    mv	a6, s4
    mv	a7, s2
    sd	t0, 0(sp)
    call	asmx_native_atomic_emit
    j	.LBB8_19
.Lfunc_end8:
    .size	asmx_lower_arm_atomic, .Lfunc_end8-asmx_lower_arm_atomic
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_x64         # -- Begin function native_atomic_fence_x64
    .p2align	1
    .type	native_atomic_fence_x64,@function
native_atomic_fence_x64:                # @native_atomic_fence_x64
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
    li	a1, 1
    bne	a3, a1, .LBB9_3
# %bb.1:                                # %next.821
    mv	s2, a2
    mv	s1, a0
.Lpcrel_hi43:
    auipc	a0, %got_pcrel_hi(native_atomic_mfence)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a0)
    mv	a0, a2
    call	asmx_streq
    beqz	a0, .LBB9_4
# %bb.2:
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(native_atomic_seq)
    ld	a3, %pcrel_lo(.Lpcrel_hi44)(a0)
    j	.LBB9_8
.LBB9_3:
    li	a0, 0
    j	.LBB9_9
.LBB9_4:                                # %next.829
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(native_atomic_lfence)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB9_6
# %bb.5:
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(native_atomic_acquire)
    ld	a3, %pcrel_lo(.Lpcrel_hi46)(a0)
    j	.LBB9_8
.LBB9_6:                                # %next.837
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(native_atomic_sfence)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB9_9
# %bb.7:
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(native_atomic_release)
    ld	a3, %pcrel_lo(.Lpcrel_hi48)(a0)
.LBB9_8:                                # %bb.emit
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(native_atomic_fence_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi49)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    li	a0, 1
.LBB9_9:                                # %common.ret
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
.Lfunc_end9:
    .size	native_atomic_fence_x64, .Lfunc_end9-native_atomic_fence_x64
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_atomic           # -- Begin function asmx_lower_x86_atomic
    .p2align	1
    .type	asmx_lower_x86_atomic,@function
asmx_lower_x86_atomic:                  # @asmx_lower_x86_atomic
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
    mv	s1, a4
    mv	s4, a3
    mv	s5, a2
    mv	s0, a1
    mv	s2, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(native_atomic_lock)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	s3, a0
    beqz	a0, .LBB10_3
# %bb.1:                                # %next.875
    li	a0, 2
    bgeu	s4, a0, .LBB10_6
.LBB10_2:
    li	a0, 0
    j	.LBB10_25
.LBB10_3:                               # %bb.unprefixed
    li	a0, 1
    bne	s4, a0, .LBB10_7
# %bb.4:                                # %next.821.i
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(native_atomic_mfence)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB10_18
# %bb.5:
.Lpcrel_hi52:
    auipc	a0, %got_pcrel_hi(native_atomic_seq)
    ld	a3, %pcrel_lo(.Lpcrel_hi52)(a0)
    j	.LBB10_22
.LBB10_6:                               # %next.879
    lbu	a0, 9(s5)
    lbu	a1, 8(s5)
    lbu	a2, 10(s5)
    lbu	a3, 11(s5)
    lbu	a4, 13(s5)
    lbu	a5, 12(s5)
    lbu	a6, 14(s5)
    lbu	a7, 15(s5)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    or	a2, a2, a3
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    addi	s5, s5, 8
    addi	s4, s4, -1
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s7, a1, a0
.LBB10_7:                               # %bb.opcode
.Lpcrel_hi58:
    auipc	a0, %got_pcrel_hi(native_atomic_x86)
    ld	s6, %pcrel_lo(.Lpcrel_hi58)(a0)
.LBB10_8:                               # %next.906
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s7
    mv	a1, s6
    call	asmx_streq
    bnez	a0, .LBB10_10
# %bb.9:                                # %next.913
                                        #   in Loop: Header=BB10_8 Depth=1
    lbu	a0, 19(s6)
    addi	s6, s6, 19
    bnez	a0, .LBB10_8
    j	.LBB10_25
.LBB10_10:                              # %bb.decoded
    lbu	s8, 17(s6)
    addi	a0, s8, -2
    seqz	a0, a0
    or	a0, s3, a0
    beqz	a0, .LBB10_25
# %bb.11:                               # %next.924
    lbu	s7, 18(s6)
    li	a0, 4
    bne	s8, a0, .LBB10_14
# %bb.12:                               # %bb.unary_operands
    addi	a0, s4, -10
    li	a1, -6
    bltu	a0, a1, .LBB10_2
# %bb.13:
.Lpcrel_hi60:
    auipc	a0, %got_pcrel_hi(native_atomic_one)
    ld	s3, %pcrel_lo(.Lpcrel_hi60)(a0)
    li	a2, -1
    li	a1, 8
    j	.LBB10_29
.LBB10_14:                              # %next.934
    addi	a0, s4, -12
    li	a1, -6
    bltu	a0, a1, .LBB10_2
# %bb.15:                               # %next.940
    lbu	a0, 17(s5)
    lbu	a1, 16(s5)
    lbu	a2, 21(s5)
    lbu	a3, 22(s5)
    lbu	a4, 23(s5)
    lbu	a5, 20(s5)
    lbu	a6, 18(s5)
    lbu	a7, 19(s5)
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
    bne	a0, a1, .LBB10_2
# %bb.16:                               # %next.947
.Lpcrel_hi59:
    auipc	a0, %got_pcrel_hi(native_atomic_x86_widths)
    lbu	a1, 8(s5)
    lbu	a2, 9(s5)
    ld	a0, %pcrel_lo(.Lpcrel_hi59)(a0)
    lbu	a3, 13(s5)
    lbu	a4, 12(s5)
    lbu	a5, 14(s5)
    lbu	a6, 15(s5)
    lbu	a7, 10(s5)
    lbu	t0, 11(s5)
    slli	a2, a2, 8
    or	a2, a2, a1
    slli	a3, a3, 8
    or	a3, a3, a4
    add	a0, a0, s7
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a6, a5
    lbu	a1, 0(a0)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a0, t0, a7
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    beqz	s8, .LBB10_26
# %bb.17:                               # %next.953
    call	asmx_x86_register
    j	.LBB10_27
.LBB10_18:                              # %next.829.i
.Lpcrel_hi53:
    auipc	a0, %got_pcrel_hi(native_atomic_lfence)
    ld	a1, %pcrel_lo(.Lpcrel_hi53)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB10_20
# %bb.19:
.Lpcrel_hi54:
    auipc	a0, %got_pcrel_hi(native_atomic_acquire)
    ld	a3, %pcrel_lo(.Lpcrel_hi54)(a0)
    j	.LBB10_22
.LBB10_20:                              # %next.837.i
.Lpcrel_hi55:
    auipc	a0, %got_pcrel_hi(native_atomic_sfence)
    ld	a1, %pcrel_lo(.Lpcrel_hi55)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB10_25
# %bb.21:
.Lpcrel_hi56:
    auipc	a0, %got_pcrel_hi(native_atomic_release)
    ld	a3, %pcrel_lo(.Lpcrel_hi56)(a0)
.LBB10_22:                              # %bb.emit.i
.Lpcrel_hi57:
    auipc	a0, %got_pcrel_hi(native_atomic_fence_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a0)
    mv	a0, s2
.LBB10_23:                              # %common.ret
    mv	a2, s0
    call	asmx_render
.LBB10_24:                              # %common.ret
    li	a0, 1
.LBB10_25:                              # %common.ret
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
.LBB10_26:                              # %bb.literal
    .cfi_restore_state
    mv	a2, s0
    call	asmx_x86_operand
.LBB10_27:                              # %bb.memory
    mv	s3, a0
    beqz	a0, .LBB10_2
# %bb.28:
    li	a2, -3
    li	a1, 24
.LBB10_29:                              # %bb.render
    add	a1, a1, s5
    add	a2, a2, s4
    mv	a0, s2
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB10_25
# %bb.30:                               # %next.993
.Lpcrel_hi61:
    auipc	a1, %got_pcrel_hi(native_atomic_x86_base)
    ld	a1, %pcrel_lo(.Lpcrel_hi61)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    addi	a2, s8, -1
    zext.b	a3, a2
    li	a4, 2
    mv	a1, s3
    bltu	a3, a4, .LBB10_32
# %bb.31:                               # %next.993
.Lpcrel_hi62:
    auipc	a1, %got_pcrel_hi(native_atomic_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi62)(a1)
.LBB10_32:                              # %next.993
    or	a2, s7, a2
    zext.b	a3, a2
    li	a2, 1
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    bltu	a2, a3, .LBB10_34
# %bb.33:                               # %next.993
.Lpcrel_hi63:
    auipc	a1, %got_pcrel_hi(native_atomic_x86_old)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a1)
.LBB10_34:                              # %next.993
    li	a2, 3
    bne	s8, a2, .LBB10_36
# %bb.35:                               # %next.1029
.Lpcrel_hi64:
    auipc	a1, %got_pcrel_hi(native_atomic_x86_cmp_before)
    ld	a1, %pcrel_lo(.Lpcrel_hi64)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi65:
    auipc	a1, %got_pcrel_hi(native_atomic_rax)
    ld	a1, %pcrel_lo(.Lpcrel_hi65)(a1)
    sd	a1, 0(sp)                       # 8-byte Folded Spill
    j	.LBB10_37
.LBB10_36:
    sd	zero, 0(sp)                     # 8-byte Folded Spill
.LBB10_37:                              # %bb.execute
.Lpcrel_hi66:
    auipc	a2, %got_pcrel_hi(native_atomic_sizes)
    ld	a3, %pcrel_lo(.Lpcrel_hi66)(a2)
    lbu	a2, 0(a1)
    slli	a4, s7, 1
    li	a5, 48
    add	a3, a3, a4
    addi	s6, s6, 9
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    bne	a2, a5, .LBB10_39
# %bb.38:
.Lpcrel_hi67:
    auipc	a1, %got_pcrel_hi(native_atomic_ignored)
    ld	a1, %pcrel_lo(.Lpcrel_hi67)(a1)
.LBB10_39:                              # %bb.execute
.Lpcrel_hi68:
    auipc	a2, %got_pcrel_hi(native_atomic_seq)
    ld	a2, %pcrel_lo(.Lpcrel_hi68)(a2)
    srli	a4, a1, 8
    srli	a5, a1, 16
    srli	a6, a1, 24
    srli	a7, a1, 32
    srli	t0, a1, 40
    srli	t1, a1, 48
    srli	t2, a1, 56
    srli	t3, a2, 8
    srli	t4, a2, 16
    srli	t5, a2, 24
    srli	t6, a2, 32
    srli	s2, a2, 40
    srli	s4, a2, 48
    srli	s5, a2, 56
    sb	t6, 4(s0)
    sb	s2, 5(s0)
    sb	s4, 6(s0)
    sb	s5, 7(s0)
.Lpcrel_hi69:
    auipc	t6, %got_pcrel_hi(native_atomic_x86_address)
    sb	a2, 0(s0)
    sb	t3, 1(s0)
    sb	t4, 2(s0)
    sb	t5, 3(s0)
    ld	a2, %pcrel_lo(.Lpcrel_hi69)(t6)
    sb	a7, 12(s0)
    sb	t0, 13(s0)
    sb	t1, 14(s0)
    sb	t2, 15(s0)
    sb	a1, 8(s0)
    sb	a4, 9(s0)
    sb	a5, 10(s0)
    sb	a6, 11(s0)
    srli	a1, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t1, a2, 56
    sb	a6, 20(s0)
    sb	a7, 21(s0)
    sb	t0, 22(s0)
    sb	t1, 23(s0)
    sb	a2, 16(s0)
    sb	a1, 17(s0)
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    srli	s5, s3, 8
    srli	s9, s3, 16
    srli	s10, s3, 24
    srli	s11, s3, 32
    srli	s2, s3, 40
    srli	s4, s3, 48
    srli	s6, s3, 56
    sb	s11, 28(s0)
    sb	s2, 29(s0)
    sb	s4, 30(s0)
    sb	s6, 31(s0)
    sb	s3, 24(s0)
    sb	s5, 25(s0)
    sb	s9, 26(s0)
    sb	s10, 27(s0)
.Lpcrel_hi70:
    auipc	a1, %got_pcrel_hi(native_atomic_head)
    ld	a1, %pcrel_lo(.Lpcrel_hi70)(a1)
    mv	a2, s0
    call	asmx_render
.Lpcrel_hi71:
    auipc	a1, %got_pcrel_hi(native_atomic_argument)
    ld	a1, %pcrel_lo(.Lpcrel_hi71)(a1)
    mv	a2, s0
    ld	a3, 16(sp)                      # 8-byte Folded Reload
    call	asmx_render
    li	a1, 3
    bne	s8, a1, .LBB10_41
# %bb.40:                               # %bb.compare
.Lpcrel_hi76:
    auipc	a1, %got_pcrel_hi(native_atomic_argument)
    ld	a1, %pcrel_lo(.Lpcrel_hi76)(a1)
    mv	a2, s0
    ld	a3, 0(sp)                       # 8-byte Folded Reload
    call	asmx_render
.Lpcrel_hi77:
    auipc	a1, %got_pcrel_hi(native_atomic_newline)
    ld	a1, %pcrel_lo(.Lpcrel_hi77)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi78:
    auipc	a1, %got_pcrel_hi(native_atomic_x86_cmp_after)
    ld	a1, %pcrel_lo(.Lpcrel_hi78)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 56
    sb	a0, 0(s1)
    j	.LBB10_24
.LBB10_41:                              # %next.1060
.Lpcrel_hi72:
    auipc	a1, %got_pcrel_hi(native_atomic_newline)
    ld	a1, %pcrel_lo(.Lpcrel_hi72)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 2
    beq	s8, a1, .LBB10_43
# %bb.42:                               # %next.1062
    sb	zero, 0(s1)
.LBB10_43:                              # %bb.preserve
    li	a1, 1
    ld	a2, 8(sp)                       # 8-byte Folded Reload
    bltu	a1, a2, .LBB10_24
# %bb.44:                               # %next.1066
    beqz	s7, .LBB10_46
# %bb.45:                               # %next.1066
.Lpcrel_hi74:
    auipc	a1, %got_pcrel_hi(native_atomic_keep_word)
    ld	a3, %pcrel_lo(.Lpcrel_hi74)(a1)
    j	.LBB10_47
.LBB10_46:
.Lpcrel_hi73:
    auipc	a1, %got_pcrel_hi(native_atomic_keep_byte)
    ld	a3, %pcrel_lo(.Lpcrel_hi73)(a1)
.LBB10_47:                              # %next.1066
    sb	s3, 8(s0)
    sb	s5, 9(s0)
    sb	s9, 10(s0)
    sb	s10, 11(s0)
    sb	s11, 12(s0)
    sb	s2, 13(s0)
    sb	s4, 14(s0)
    sb	s6, 15(s0)
.Lpcrel_hi75:
    auipc	a1, %got_pcrel_hi(native_atomic_x86_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi75)(a1)
    j	.LBB10_23
.Lfunc_end10:
    .size	asmx_lower_x86_atomic, .Lfunc_end10-asmx_lower_x86_atomic
    .cfi_endproc
                                        # -- End function
    .type	native_atomic_rv,@object        # @native_atomic_rv
    .section	.rodata,"a",@progbits
    .globl	native_atomic_rv
native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"
    .size	native_atomic_rv, 171

    .type	native_atomic_arm,@object       # @native_atomic_arm
    .globl	native_atomic_arm
native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"
    .size	native_atomic_arm, 358

    .type	native_atomic_sizes,@object     # @native_atomic_sizes
    .globl	native_atomic_sizes
native_atomic_sizes:
    .asciz	"1\0002\0004\0008"
    .size	native_atomic_sizes, 8

    .type	native_atomic_relaxed,@object   # @native_atomic_relaxed
    .globl	native_atomic_relaxed
native_atomic_relaxed:
    .asciz	"monotonic"
    .size	native_atomic_relaxed, 10

    .type	native_atomic_acquire,@object   # @native_atomic_acquire
    .globl	native_atomic_acquire
native_atomic_acquire:
    .asciz	"acquire"
    .size	native_atomic_acquire, 8

    .type	native_atomic_release,@object   # @native_atomic_release
    .globl	native_atomic_release
native_atomic_release:
    .asciz	"release"
    .size	native_atomic_release, 8

    .type	native_atomic_seq,@object       # @native_atomic_seq
    .globl	native_atomic_seq
native_atomic_seq:
    .asciz	"seq_cst"
    .size	native_atomic_seq, 8

    .type	native_atomic_acqrel,@object    # @native_atomic_acqrel
    .globl	native_atomic_acqrel
native_atomic_acqrel:
    .asciz	"acq_rel"
    .size	native_atomic_acqrel, 8

    .type	native_atomic_ignored,@object   # @native_atomic_ignored
    .globl	native_atomic_ignored
native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"
    .size	native_atomic_ignored, 22

    .type	native_atomic_zero,@object      # @native_atomic_zero
    .globl	native_atomic_zero
native_atomic_zero:
    .asciz	"0"
    .size	native_atomic_zero, 2

    .type	native_atomic_rv_aq,@object     # @native_atomic_rv_aq
    .globl	native_atomic_rv_aq
native_atomic_rv_aq:
    .asciz	".aq"
    .size	native_atomic_rv_aq, 4

    .type	native_atomic_rv_rl,@object     # @native_atomic_rv_rl
    .globl	native_atomic_rv_rl
native_atomic_rv_rl:
    .asciz	".rl"
    .size	native_atomic_rv_rl, 4

    .type	native_atomic_rv_aqrl,@object   # @native_atomic_rv_aqrl
    .globl	native_atomic_rv_aqrl
native_atomic_rv_aqrl:
    .asciz	".aqrl"
    .size	native_atomic_rv_aqrl, 6

    .type	native_atomic_rv_tso,@object    # @native_atomic_rv_tso
    .globl	native_atomic_rv_tso
native_atomic_rv_tso:
    .asciz	"fence.tso"
    .size	native_atomic_rv_tso, 10

    .type	native_atomic_fence,@object     # @native_atomic_fence
    .globl	native_atomic_fence
native_atomic_fence:
    .asciz	"fence"
    .size	native_atomic_fence, 6

    .type	native_atomic_dmb,@object       # @native_atomic_dmb
    .globl	native_atomic_dmb
native_atomic_dmb:
    .asciz	"dmb"
    .size	native_atomic_dmb, 4

    .type	native_atomic_x86,@object       # @native_atomic_x86
    .globl	native_atomic_x86
native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"
    .size	native_atomic_x86, 704

    .type	native_atomic_lock,@object      # @native_atomic_lock
    .globl	native_atomic_lock
native_atomic_lock:
    .asciz	"lock"
    .size	native_atomic_lock, 5

    .type	native_atomic_mfence,@object    # @native_atomic_mfence
    .globl	native_atomic_mfence
native_atomic_mfence:
    .asciz	"mfence"
    .size	native_atomic_mfence, 7

    .type	native_atomic_lfence,@object    # @native_atomic_lfence
    .globl	native_atomic_lfence
native_atomic_lfence:
    .asciz	"lfence"
    .size	native_atomic_lfence, 7

    .type	native_atomic_sfence,@object    # @native_atomic_sfence
    .globl	native_atomic_sfence
native_atomic_sfence:
    .asciz	"sfence"
    .size	native_atomic_sfence, 7

    .type	native_atomic_x86_widths,@object # @native_atomic_x86_widths
    .globl	native_atomic_x86_widths
native_atomic_x86_widths:
    .ascii	"1248"
    .size	native_atomic_x86_widths, 4

    .type	native_atomic_one,@object       # @native_atomic_one
    .globl	native_atomic_one
native_atomic_one:
    .asciz	"1"
    .size	native_atomic_one, 2

    .type	native_atomic_rax,@object       # @native_atomic_rax
    .globl	native_atomic_rax
native_atomic_rax:
    .asciz	"rax"
    .size	native_atomic_rax, 4

    .type	native_atomic_x86_address,@object # @native_atomic_x86_address
    .globl	native_atomic_x86_address
native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"
    .size	native_atomic_x86_address, 26

    .type	native_atomic_x86_old,@object   # @native_atomic_x86_old
    .globl	native_atomic_x86_old
native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"
    .size	native_atomic_x86_old, 22

    .type	native_atomic_x86_base,@object  # @native_atomic_x86_base
    .globl	native_atomic_x86_base
native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"
    .size	native_atomic_x86_base, 43

    .type	native_atomic_x86_cmp_before,@object # @native_atomic_x86_cmp_before
    .globl	native_atomic_x86_cmp_before
native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"
    .size	native_atomic_x86_cmp_before, 25

    .type	native_atomic_x86_cmp_after,@object # @native_atomic_x86_cmp_after
    .globl	native_atomic_x86_cmp_after
native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"
    .size	native_atomic_x86_cmp_after, 26

    .type	native_atomic_x86_low,@object   # @native_atomic_x86_low
    .globl	native_atomic_x86_low
native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"
    .size	native_atomic_x86_low, 57

    .type	native_atomic_keep_byte,@object # @native_atomic_keep_byte
    .globl	native_atomic_keep_byte
native_atomic_keep_byte:
    .asciz	"-256"
    .size	native_atomic_keep_byte, 5

    .type	native_atomic_keep_word,@object # @native_atomic_keep_word
    .globl	native_atomic_keep_word
native_atomic_keep_word:
    .asciz	"-65536"
    .size	native_atomic_keep_word, 7

    .type	native_atomic_fence_rv,@object  # @native_atomic_fence_rv
    .globl	native_atomic_fence_rv
native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"
    .size	native_atomic_fence_rv, 21

    .type	native_atomic_fence_arm,@object # @native_atomic_fence_arm
    .globl	native_atomic_fence_arm
native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"
    .size	native_atomic_fence_arm, 17

    .type	native_atomic_head,@object      # @native_atomic_head
    .globl	native_atomic_head
native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"
    .size	native_atomic_head, 34

    .type	native_atomic_argument,@object  # @native_atomic_argument
    .globl	native_atomic_argument
native_atomic_argument:
    .asciz	", #s"
    .size	native_atomic_argument, 5

    .type	native_atomic_newline,@object   # @native_atomic_newline
    .globl	native_atomic_newline
native_atomic_newline:
    .asciz	"\n"
    .size	native_atomic_newline, 2

    .type	native_atomic_extend,@object    # @native_atomic_extend
    .globl	native_atomic_extend
native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"
    .size	native_atomic_extend, 40

    .type	native_atomic_32,@object        # @native_atomic_32
    .globl	native_atomic_32
native_atomic_32:
    .asciz	"    mov32 #b, #b\n"
    .size	native_atomic_32, 18

    .type	native_atomic_fence_ir,@object  # @native_atomic_fence_ir
    .globl	native_atomic_fence_ir
native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"
    .size	native_atomic_fence_ir, 20

    .type	.Lswitch.table.asmx_native_atomic_emit,@object # @switch.table.asmx_native_atomic_emit
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_native_atomic_emit:
    .quad	native_atomic_acquire
    .quad	native_atomic_release
    .quad	native_atomic_seq
    .quad	native_atomic_acqrel
    .size	.Lswitch.table.asmx_native_atomic_emit, 32

    .section	".note.GNU-stack","",@progbits
