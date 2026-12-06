    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_emit_trap_if               # -- Begin function asmx_emit_trap_if
    .p2align	1
    .type	asmx_emit_trap_if,@function
asmx_emit_trap_if:                      # @asmx_emit_trap_if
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
    mv	s1, a2
    li	a2, 2
    li	s3, 1
    bne	a1, a2, .LBB0_3
# %bb.1:                                # %next.8
    mv	s0, a3
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 10(a0)
    lbu	a5, 11(a0)
    lbu	a6, 13(a0)
    lbu	a7, 12(a0)
    lbu	t0, 14(a0)
    lbu	a0, 15(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    lui	s5, 2
    slli	a6, a6, 8
    or	a2, a6, a7
    addi	s4, s5, 8
    slli	t0, t0, 16
    slli	a0, a0, 24
    or	a0, a0, t0
    add	s4, s4, s0
    slli	a3, a3, 16
    slli	a5, a5, 24
    or	a3, a3, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a0, a0, 32
    addi	s2, s4, 24
    or	a0, a0, a1
    mv	a1, s2
    mv	a2, s1
    mv	a3, a4
    call	asmx_read_operand
    bnez	a0, .LBB0_3
# %bb.2:                                # %next.25
    lbu	a0, 17(s1)
    lbu	a1, 18(s1)
    lbu	a3, 19(s1)
    lbu	a4, 16(s1)
    lbu	a5, 21(s1)
    lbu	a6, 22(s1)
    lbu	a7, 23(s1)
    lbu	t0, 20(s1)
    slli	a2, a0, 8
    slli	t1, a1, 16
    slli	t2, a3, 24
    or	a2, a2, a4
    slli	t3, a5, 8
    slli	t4, a6, 16
    slli	t5, a7, 24
    or	t3, t3, t0
    or	t4, t5, t4
    or	t1, t2, t1
    or	t2, t4, t3
    or	a2, t1, a2
    slli	t2, t2, 32
    or	a2, t2, a2
    addi	t1, a2, 1
    add	a2, s0, s5
    srli	t2, t1, 32
    srli	t3, t1, 8
    srli	t4, t1, 24
    srli	t5, t1, 16
    srli	t6, t1, 40
    srli	s3, t1, 56
    srli	s5, t1, 48
    sb	t2, 20(s1)
    sb	t6, 21(s1)
    sb	s5, 22(s1)
    sb	s3, 23(s1)
    sb	t1, 16(s1)
    sb	t3, 17(s1)
    sb	t5, 18(s1)
    sb	t4, 19(s1)
    li	t1, 1
    sb	zero, 172(s1)
    sb	zero, 173(s1)
    sb	zero, 174(s1)
    sb	zero, 175(s1)
    sb	t1, 168(s1)
    sb	zero, 169(s1)
    sb	zero, 170(s1)
    sb	zero, 171(s1)
    sb	a4, 0(a2)
    sb	a0, 1(a2)
    sb	a1, 2(a2)
    sb	a3, 3(a2)
    sb	t0, 4(a2)
    sb	a5, 5(a2)
    sb	a6, 6(a2)
    sb	a7, 7(a2)
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 4(s4)
    sb	a5, 5(s4)
    sb	a6, 6(s4)
    sb	a7, 7(s4)
    sb	s2, 0(s4)
    sb	a0, 1(s4)
    sb	a1, 2(s4)
    sb	a3, 3(s4)
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(ir_trap_branch)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s0
    li	a3, 0
    call	asmx_render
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	fputs
    addi	a0, a0, 1
    seqz	s3, a0
.LBB0_3:                                # %common.ret
    mv	a0, s3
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
.Lfunc_end0:
    .size	asmx_emit_trap_if, .Lfunc_end0-asmx_emit_trap_if
    .cfi_endproc
                                        # -- End function
    .globl	control_target                  # -- Begin function control_target
    .p2align	1
    .type	control_target,@function
control_target:                         # @control_target
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    addi	s0, a1, 48
    addi	a2, a1, 88
    addi	a3, a1, 96
    li	a1, 0
    mv	a4, s0
    call	asmx_reference_label
    beqz	a0, .LBB1_2
# %bb.1:                                # %next.81
    li	a1, 16
    mv	a2, s0
    call	asmx_host_graph_item
.LBB1_2:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	control_target, .Lfunc_end1-control_target
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_control               # -- Begin function asmx_emit_control
    .p2align	1
    .type	asmx_emit_control,@function
asmx_emit_control:                      # @asmx_emit_control
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -192
    .cfi_def_cfa_offset 192
    sd	ra, 184(sp)                     # 8-byte Folded Spill
    sd	s0, 176(sp)                     # 8-byte Folded Spill
    sd	s1, 168(sp)                     # 8-byte Folded Spill
    sd	s2, 160(sp)                     # 8-byte Folded Spill
    sd	s3, 152(sp)                     # 8-byte Folded Spill
    sd	s4, 144(sp)                     # 8-byte Folded Spill
    sd	s5, 136(sp)                     # 8-byte Folded Spill
    sd	s6, 128(sp)                     # 8-byte Folded Spill
    sd	s7, 120(sp)                     # 8-byte Folded Spill
    sd	s8, 112(sp)                     # 8-byte Folded Spill
    sd	s9, 104(sp)                     # 8-byte Folded Spill
    sd	s10, 96(sp)                     # 8-byte Folded Spill
    sd	s11, 88(sp)                     # 8-byte Folded Spill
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
    mv	s3, a5
    mv	s8, a4
    mv	s0, a3
    mv	s1, a2
    mv	s5, a1
    mv	s4, a0
    lbu	a0, 0(a0)
    lbu	a1, 1(s4)
    lbu	a2, 2(s4)
    lbu	a3, 3(s4)
    lbu	a4, 4(s4)
    lbu	a5, 5(s4)
    lbu	a6, 6(s4)
    lbu	a7, 7(s4)
    lui	s7, 2
    slli	a1, a1, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    or	a2, a2, a3
    or	a1, a1, a4
    lbu	a3, 8(s1)
    sd	a3, 72(sp)                      # 8-byte Folded Spill
    lbu	s11, 9(s1)
    lbu	a3, 10(s1)
    sd	a3, 40(sp)                      # 8-byte Folded Spill
    lbu	s10, 11(s1)
    lbu	a3, 12(s1)
    sd	a3, 80(sp)                      # 8-byte Folded Spill
    lbu	a3, 13(s1)
    sd	a3, 48(sp)                      # 8-byte Folded Spill
    lbu	a3, 14(s1)
    sd	a3, 64(sp)                      # 8-byte Folded Spill
    lbu	a3, 15(s1)
    sd	a3, 56(sp)                      # 8-byte Folded Spill
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s9, a1, a0
    li	a0, 2
    add	s2, s0, s7
    addi	s6, s1, 48
    bne	s5, a0, .LBB2_8
# %bb.1:                                # %next.110
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    li	a1, 58
    bne	a0, a1, .LBB2_10
# %bb.2:                                # %bb.label
    addi	a2, s1, 88
    addi	a3, s1, 96
    li	a1, 1
    mv	a0, s9
    mv	a4, s6
    call	asmx_reference_label
    beqz	a0, .LBB2_9
# %bb.3:                                # %next.166
    mv	a2, a0
    lbu	a1, 0(s3)
    mv	a0, s0
    bnez	a1, .LBB2_6
# %bb.4:                                # %next.171
    li	a1, 16
    mv	s4, a2
    mv	a0, a2
    mv	a2, s6
    call	asmx_host_graph_item
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB2_46
# %bb.5:                                # %next.179
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(ir_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s0
    mv	a2, s2
    mv	a3, s9
    call	asmx_render
    mv	a2, s4
.LBB2_6:                                # %bb.bind_label
    srli	a1, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 84(s1)
    sb	a6, 85(s1)
    sb	a7, 86(s1)
    sb	t0, 87(s1)
    sb	a2, 80(s1)
    sb	a1, 81(s1)
    sb	a3, 82(s1)
    sb	a4, 83(s1)
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(ir_label)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    mv	a2, s2
    mv	a3, s9
    call	asmx_render
    sb	zero, 0(s3)
.LBB2_7:                                # %bb.write
    mv	a0, s1
    call	asmx_clear_defined
    j	.LBB2_15
.LBB2_8:                                # %bb.classify.thread
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(control_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s9
    call	asmx_streq
    beqz	a0, .LBB2_16
.LBB2_9:
    li	a0, 1
    j	.LBB2_46
.LBB2_10:                               # %bb.classify
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(control_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s9
    call	asmx_streq
    beqz	a0, .LBB2_16
# %bb.11:                               # %next.210
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    addi	a2, s1, 88
    addi	a3, s1, 96
    mv	a0, s4
    li	a1, 0
    mv	a4, s6
    call	asmx_reference_label
    mv	a2, a0
    li	a0, 1
    beqz	a2, .LBB2_46
# %bb.12:                               # %control_target.exit
    li	a1, 16
    mv	a0, a2
    mv	a2, s6
    call	asmx_host_graph_item
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB2_46
# %bb.13:                               # %next.219
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(ir_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a0, s0
    mv	a2, s2
    mv	a3, s4
.LBB2_14:                               # %bb.write
    call	asmx_render
    li	a0, 1
    sb	a0, 0(s3)
.LBB2_15:                               # %bb.write
    slli	s11, s11, 8
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 16
    slli	s10, s10, 24
    ld	a1, 72(sp)                      # 8-byte Folded Reload
    or	a1, s11, a1
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	a3, 64(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 56(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 80(sp)                      # 8-byte Folded Reload
    or	a2, a2, a5
    or	a3, a3, a4
    or	a0, s10, a0
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    j	.LBB2_46
.LBB2_16:                               # %next.126
    addi	s7, s7, 8
    add	s7, s7, s0
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(control_branch)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s9
    call	asmx_streq
    bnez	a0, .LBB2_18
# %bb.17:                               # %next.134
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(control_branch_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s9
    call	asmx_streq
    beqz	a0, .LBB2_25
.LBB2_18:                               # %bb.branch
    li	a1, 4
    li	a0, 1
    bne	s5, a1, .LBB2_46
# %bb.19:                               # %next.235
    lbu	a1, 17(s4)
    lbu	a2, 16(s4)
    lbu	a3, 21(s4)
    lbu	a4, 22(s4)
    lbu	a5, 23(s4)
    lbu	a6, 20(s4)
    lbu	a7, 18(s4)
    lbu	t0, 19(s4)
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
    bne	a1, a2, .LBB2_46
# %bb.20:                               # %next.243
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
    or	s3, a2, a0
    addi	a2, s1, 88
    addi	a3, s1, 96
    mv	a0, s3
    li	a1, 0
    mv	a4, s6
    call	asmx_reference_label
    beqz	a0, .LBB2_9
# %bb.21:                               # %control_target.exit172
    li	a1, 16
    mv	a2, s6
    call	asmx_host_graph_item
    beqz	a0, .LBB2_9
# %bb.22:                               # %next.252
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    addi	a1, s7, 24
    mv	a2, s1
    mv	a3, s8
    call	asmx_read_operand
    bnez	a0, .LBB2_9
# %bb.23:                               # %next.265
    lbu	a0, 17(s1)
    lbu	a1, 18(s1)
    lbu	a2, 19(s1)
    lbu	a3, 16(s1)
    lbu	a4, 21(s1)
    lbu	s8, 22(s1)
    lbu	s4, 23(s1)
    lbu	s5, 20(s1)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    slli	a0, a0, 8
    sd	a1, 24(sp)                      # 8-byte Folded Spill
    slli	a1, a1, 16
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    slli	a2, a2, 24
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    or	a0, a0, a3
    sd	a4, 0(sp)                       # 8-byte Folded Spill
    slli	a3, a4, 8
    slli	a4, s8, 16
    slli	a5, s4, 24
    or	a3, a3, s5
    or	a4, a4, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
    addi	a0, a0, 1
    srli	a1, a0, 32
    srli	a2, a0, 8
    srli	a3, a0, 24
    srli	a4, a0, 16
    srli	a5, a0, 40
    srli	a6, a0, 56
    srli	a7, a0, 48
    sb	a1, 20(s1)
    sb	a5, 21(s1)
    sb	a7, 22(s1)
    sb	a6, 23(s1)
    sb	a0, 16(s1)
    sb	a2, 17(s1)
    sb	a4, 18(s1)
    sb	a3, 19(s1)
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(control_branch_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s9
    call	asmx_streq
    beqz	a0, .LBB2_33
# %bb.24:                               # %next.265
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(ir_branch_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    j	.LBB2_34
.LBB2_25:                               # %next.142
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(control_switch)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s9
    call	asmx_streq
    mv	a1, a0
    andi	a2, s5, 3
    li	a0, 1
    bnez	a2, .LBB2_46
# %bb.26:                               # %next.142
    li	a2, 4
    bltu	s5, a2, .LBB2_46
# %bb.27:                               # %next.142
    beqz	a1, .LBB2_46
# %bb.28:                               # %next.331
    lbu	a1, 17(s4)
    lbu	a2, 16(s4)
    lbu	a3, 21(s4)
    lbu	a4, 22(s4)
    lbu	a5, 23(s4)
    lbu	a6, 20(s4)
    lbu	a7, 18(s4)
    lbu	t0, 19(s4)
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
    bne	a1, a2, .LBB2_46
# %bb.29:                               # %next.339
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
    or	s6, a2, a0
    mv	a0, s6
    mv	a1, s1
    call	control_target
    beqz	a0, .LBB2_9
# %bb.30:                               # %next.348
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    addi	s9, s7, 24
    mv	a1, s9
    mv	a2, s1
    mv	a3, s8
    call	asmx_read_operand
    bnez	a0, .LBB2_9
# %bb.31:                               # %next.361
    srli	a0, s9, 8
    srli	a1, s9, 16
    srli	a2, s9, 24
    srli	a3, s9, 32
    srli	a4, s9, 40
    srli	a5, s9, 48
    srli	a6, s9, 56
    sb	a3, 4(s7)
    sb	a4, 5(s7)
    sb	a5, 6(s7)
    sb	a6, 7(s7)
    sb	s9, 0(s7)
    sb	a0, 1(s7)
    sb	a1, 2(s7)
    sb	a2, 3(s7)
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(ir_switch_header)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s0
    mv	a2, s2
    mv	a3, s6
    call	asmx_render
    li	a1, 5
    bltu	s5, a1, .LBB2_47
# %bb.32:                               # %next.381.lr.ph
    li	s6, 0
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(ir_switch_case)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    sd	a1, 16(sp)                      # 8-byte Folded Spill
    addi	s7, s7, 56
    li	t1, 4
    li	t2, 44
    j	.LBB2_38
.LBB2_33:
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(ir_branch_nonzero)
    ld	a0, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB2_34:                               # %next.265
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	s5, 4(s2)
    ld	t0, 0(sp)                       # 8-byte Folded Reload
    sb	t0, 5(s2)
    sb	s8, 6(s2)
    sb	s4, 7(s2)
    ld	t0, 8(sp)                       # 8-byte Folded Reload
    sb	t0, 0(s2)
    ld	t0, 32(sp)                      # 8-byte Folded Reload
    sb	t0, 1(s2)
    ld	t0, 24(sp)                      # 8-byte Folded Reload
    sb	t0, 2(s2)
    ld	t0, 16(sp)                      # 8-byte Folded Reload
    sb	t0, 3(s2)
    sb	a4, 4(s7)
    sb	a5, 5(s7)
    sb	a6, 6(s7)
    sb	a7, 7(s7)
    sb	a0, 0(s7)
    sb	a1, 1(s7)
    sb	a2, 2(s7)
    sb	a3, 3(s7)
    addi	a7, s7, 24
    srli	a0, a7, 8
    srli	a1, a7, 16
    srli	a2, a7, 24
    srli	a3, a7, 32
    srli	a4, a7, 40
    srli	a5, a7, 48
    srli	a6, a7, 56
    sb	a3, 12(s7)
    sb	a4, 13(s7)
    sb	a5, 14(s7)
    sb	a6, 15(s7)
    sb	a7, 8(s7)
    sb	a0, 9(s7)
    sb	a1, 10(s7)
    sb	a2, 11(s7)
    srli	a0, s3, 8
    srli	a1, s3, 16
    srli	a2, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    sb	a3, 20(s7)
    sb	a4, 21(s7)
    sb	a5, 22(s7)
    sb	a6, 23(s7)
    sb	s3, 16(s7)
    sb	a0, 17(s7)
    sb	a1, 18(s7)
    sb	a2, 19(s7)
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(ir_branch)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	a0, s0
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	a0, s6
    call	asmx_host_graph_block
    beqz	a0, .LBB2_9
# %bb.35:                               # %next.310
    mv	s2, a0
    li	a1, 16
    mv	a2, s6
    call	asmx_host_graph_item
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB2_46
# %bb.36:                               # %next.318
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 84(s1)
    sb	a4, 85(s1)
    sb	a5, 86(s1)
    sb	a6, 87(s1)
    sb	s2, 80(s1)
    sb	a0, 81(s1)
    sb	a1, 82(s1)
    sb	a2, 83(s1)
    j	.LBB2_7
.LBB2_37:                               # %bb.new_case
                                        #   in Loop: Header=BB2_38 Depth=1
    srli	a0, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 4(s2)
    sb	a6, 5(s2)
    sb	a7, 6(s2)
    sb	t0, 7(s2)
    sb	a2, 0(s2)
    sb	a0, 1(s2)
    sb	a3, 2(s2)
    sb	a4, 3(s2)
    mv	a0, a1
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    mv	a2, s2
    mv	a3, s9
    call	asmx_render
    ld	t1, 24(sp)                      # 8-byte Folded Reload
    addi	t1, t1, 4
    addi	s6, s6, 8
    li	t2, 44
    bgeu	t1, s5, .LBB2_47
.LBB2_38:                               # %next.381
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_44 Depth 2
    slli	s8, t1, 3
    add	s8, s8, s4
    lbu	a1, 1(s8)
    lbu	a2, 0(s8)
    lbu	a3, 5(s8)
    lbu	a4, 6(s8)
    lbu	a5, 7(s8)
    lbu	a6, 4(s8)
    lbu	a7, 2(s8)
    lbu	t0, 3(s8)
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
    bne	a1, t2, .LBB2_9
# %bb.39:                               # %next.394
                                        #   in Loop: Header=BB2_38 Depth=1
    sd	t1, 24(sp)                      # 8-byte Folded Spill
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    lbu	a0, 17(s8)
    lbu	a1, 16(s8)
    lbu	a2, 21(s8)
    lbu	a3, 22(s8)
    lbu	a4, 23(s8)
    lbu	a5, 20(s8)
    lbu	a6, 18(s8)
    lbu	a7, 19(s8)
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
    bne	a0, t2, .LBB2_9
# %bb.40:                               # %next.402
                                        #   in Loop: Header=BB2_38 Depth=1
    lbu	a0, 25(s8)
    lbu	a1, 24(s8)
    lbu	a2, 29(s8)
    lbu	a3, 30(s8)
    lbu	a4, 31(s8)
    lbu	a5, 28(s8)
    lbu	a6, 26(s8)
    lbu	a7, 27(s8)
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
    or	s9, a2, a0
    mv	a0, s9
    mv	a1, s1
    call	control_target
    beqz	a0, .LBB2_9
# %bb.41:                               # %next.411
                                        #   in Loop: Header=BB2_38 Depth=1
    lbu	a0, 9(s8)
    lbu	a1, 8(s8)
    lbu	a2, 13(s8)
    lbu	a3, 14(s8)
    lbu	a4, 15(s8)
    lbu	a5, 12(s8)
    lbu	a6, 10(s8)
    lbu	a7, 11(s8)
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
    add	s8, s6, s7
    mv	a1, s8
    call	asmx_literal
    beqz	a0, .LBB2_9
# %bb.42:                               # %next.423
                                        #   in Loop: Header=BB2_38 Depth=1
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
    or	a2, a2, a0
    li	a0, 1
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    beqz	s6, .LBB2_37
# %bb.43:                               # %next.430.preheader
                                        #   in Loop: Header=BB2_38 Depth=1
    li	a3, 0
.LBB2_44:                               # %next.430
                                        #   Parent Loop BB2_38 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    add	a4, s7, a3
    lbu	a5, 1(a4)
    lbu	a6, 0(a4)
    lbu	a7, 5(a4)
    lbu	t0, 6(a4)
    lbu	t1, 7(a4)
    lbu	t2, 4(a4)
    lbu	t3, 2(a4)
    lbu	a4, 3(a4)
    slli	a5, a5, 8
    or	a5, a5, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	a4, a4, 24
    or	a4, a4, t3
    or	a6, a7, a6
    or	a4, a4, a5
    slli	a6, a6, 32
    or	a4, a6, a4
    beq	a4, a2, .LBB2_46
# %bb.45:                               # %bb.duplicate
                                        #   in Loop: Header=BB2_44 Depth=2
    addi	a3, a3, 8
    bltu	a3, s6, .LBB2_44
    j	.LBB2_37
.LBB2_46:                               # %common.ret
    ld	ra, 184(sp)                     # 8-byte Folded Reload
    ld	s0, 176(sp)                     # 8-byte Folded Reload
    ld	s1, 168(sp)                     # 8-byte Folded Reload
    ld	s2, 160(sp)                     # 8-byte Folded Reload
    ld	s3, 152(sp)                     # 8-byte Folded Reload
    ld	s4, 144(sp)                     # 8-byte Folded Reload
    ld	s5, 136(sp)                     # 8-byte Folded Reload
    ld	s6, 128(sp)                     # 8-byte Folded Reload
    ld	s7, 120(sp)                     # 8-byte Folded Reload
    ld	s8, 112(sp)                     # 8-byte Folded Reload
    ld	s9, 104(sp)                     # 8-byte Folded Reload
    ld	s10, 96(sp)                     # 8-byte Folded Reload
    ld	s11, 88(sp)                     # 8-byte Folded Reload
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
    addi	sp, sp, 192
    .cfi_def_cfa_offset 0
    ret
.LBB2_47:                               # %bb.close_switch
    .cfi_restore_state
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(ir_switch_end)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    mv	a2, s2
    li	a3, 0
    j	.LBB2_14
.Lfunc_end2:
    .size	asmx_emit_control, .Lfunc_end2-asmx_emit_control
    .cfi_endproc
                                        # -- End function
    .type	control_jump,@object            # @control_jump
    .section	.rodata,"a",@progbits
    .globl	control_jump
control_jump:
    .asciz	"jmp"
    .size	control_jump, 4

    .type	control_branch,@object          # @control_branch
    .globl	control_branch
control_branch:
    .asciz	"br"
    .size	control_branch, 3

    .type	control_branch_zero,@object     # @control_branch_zero
    .globl	control_branch_zero
control_branch_zero:
    .asciz	"brz"
    .size	control_branch_zero, 4

    .type	control_switch,@object          # @control_switch
    .globl	control_switch
control_switch:
    .asciz	"switch"
    .size	control_switch, 7

    .type	ir_jump,@object                 # @ir_jump
    .globl	ir_jump
ir_jump:
    .asciz	"  br label %bb.#s\n"
    .size	ir_jump, 19

    .type	ir_label,@object                # @ir_label
    .globl	ir_label
ir_label:
    .asciz	"bb.#s:\n"
    .size	ir_label, 8

    .type	ir_branch,@object               # @ir_branch
    .globl	ir_branch
ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"
    .size	ir_branch, 88

    .type	ir_branch_zero,@object          # @ir_branch_zero
    .globl	ir_branch_zero
ir_branch_zero:
    .asciz	"eq"
    .size	ir_branch_zero, 3

    .type	ir_branch_nonzero,@object       # @ir_branch_nonzero
    .globl	ir_branch_nonzero
ir_branch_nonzero:
    .asciz	"ne"
    .size	ir_branch_nonzero, 3

    .type	ir_switch_header,@object        # @ir_switch_header
    .globl	ir_switch_header
ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"
    .size	ir_switch_header, 33

    .type	ir_switch_case,@object          # @ir_switch_case
    .globl	ir_switch_case
ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"
    .size	ir_switch_case, 26

    .type	ir_switch_end,@object           # @ir_switch_end
    .globl	ir_switch_end
ir_switch_end:
    .asciz	"  ]\n"
    .size	ir_switch_end, 5

    .type	ir_trap_branch,@object          # @ir_trap_branch
    .globl	ir_trap_branch
ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"
    .size	ir_trap_branch, 158

    .section	".note.GNU-stack","",@progbits
