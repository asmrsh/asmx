    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	atomic_record                   # -- Begin function atomic_record
    .p2align	1
    .type	atomic_record,@function
atomic_record:                          # @atomic_record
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
    mv	s0, a0
    lbu	a0, 0(a0)
    beqz	a0, .LBB0_4
# %bb.1:                                # %next.6.preheader
    mv	s1, a2
    mv	s2, a1
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    add	s0, s0, s2
    lbu	a0, 0(s0)
    bnez	a0, .LBB0_2
.LBB0_4:
    li	s0, 0
.LBB0_5:                                # %common.ret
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
.Lfunc_end0:
    .size	atomic_record, .Lfunc_end0-atomic_record
    .cfi_endproc
                                        # -- End function
    .globl	atomic_type                     # -- Begin function atomic_type
    .p2align	1
    .type	atomic_type,@function
atomic_type:                            # @atomic_type
# %bb.0:                                # %entry
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(atomic_widths)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    slli	a0, a0, 2
    add	a0, a0, a1
    ret
.Lfunc_end1:
    .size	atomic_type, .Lfunc_end1-atomic_type
                                        # -- End function
    .globl	atomic_write                    # -- Begin function atomic_write
    .p2align	1
    .type	atomic_write,@function
atomic_write:                           # @atomic_write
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
.Lfunc_end2:
    .size	atomic_write, .Lfunc_end2-atomic_write
                                        # -- End function
    .globl	asmx_emit_fence                 # -- Begin function asmx_emit_fence
    .p2align	1
    .type	asmx_emit_fence,@function
asmx_emit_fence:                        # @asmx_emit_fence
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
    mv	s0, a3
    li	a3, 2
    li	s1, 1
    bne	a1, a3, .LBB3_7
# %bb.1:                                # %next.47
    mv	s4, a2
    lbu	a1, 9(a0)
    lbu	a2, 13(a0)
    lbu	a3, 8(a0)
    lbu	a4, 10(a0)
    lbu	a5, 12(a0)
    lbu	a6, 14(a0)
    lbu	a7, 15(a0)
    lbu	a0, 11(a0)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a2, a2, 8
    or	a2, a2, a5
    slli	a4, a4, 16
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
.Lpcrel_hi1:
    auipc	a5, %got_pcrel_hi(atomic_orders)
    slli	a0, a0, 24
    ld	s2, %pcrel_lo(.Lpcrel_hi1)(a5)
    or	a0, a0, a4
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s3, a2, a0
.LBB3_2:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB3_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB3_2 Depth=1
    lbu	a0, 21(s2)
    addi	s2, s2, 21
    bnez	a0, .LBB3_2
    j	.LBB3_7
.LBB3_4:                                # %atomic_record.exit
    beqz	s2, .LBB3_7
# %bb.5:                                # %next.58
    lbu	a0, 20(s2)
    beqz	a0, .LBB3_7
# %bb.6:                                # %next.62
    lui	a2, 2
    add	a2, a2, s0
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(atomic_fence_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s0
    mv	a3, s2
    call	asmx_render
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	fputs
    addi	a0, a0, 1
    seqz	s1, a0
.LBB3_7:                                # %common.ret
    mv	a0, s1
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
.Lfunc_end3:
    .size	asmx_emit_fence, .Lfunc_end3-asmx_emit_fence
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_atomic                # -- Begin function asmx_emit_atomic
    .p2align	1
    .type	asmx_emit_atomic,@function
asmx_emit_atomic:                       # @asmx_emit_atomic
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
    ori	a5, a1, 2
    li	a6, 14
    li	s6, 1
    bne	a5, a6, .LBB4_75
# %bb.1:                                # %next.103.preheader
    addi	a5, a0, 16
    li	a6, 2
    li	a7, 44
.LBB4_2:                                # %next.103
                                        # =>This Inner Loop Header: Depth=1
    lbu	t0, 1(a5)
    lbu	t1, 0(a5)
    lbu	t2, 5(a5)
    lbu	t3, 6(a5)
    lbu	t4, 7(a5)
    lbu	t5, 4(a5)
    lbu	t6, 2(a5)
    lbu	s0, 3(a5)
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
    bne	t0, a7, .LBB4_75
# %bb.3:                                # %bb.separators
                                        #   in Loop: Header=BB4_2 Depth=1
    addi	a6, a6, 2
    addi	a5, a5, 16
    bltu	a6, a1, .LBB4_2
# %bb.4:                                # %bb.operation
    mv	s3, a1
    mv	s5, a3
    mv	s1, a4
    mv	s0, a2
    lbu	a1, 89(a0)
    lbu	a2, 93(a0)
    lbu	a3, 88(a0)
    lbu	a4, 90(a0)
    lbu	a5, 92(a0)
    lbu	a6, 94(a0)
    lbu	a7, 95(a0)
    mv	s9, a0
    lbu	a0, 91(a0)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a2, a2, 8
    or	a2, a2, a5
    slli	a4, a4, 16
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
.Lpcrel_hi3:
    auipc	a5, %got_pcrel_hi(atomic_actions)
    slli	a0, a0, 24
    ld	s4, %pcrel_lo(.Lpcrel_hi3)(a5)
    or	a0, a0, a4
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s2, a2, a0
.LBB4_5:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB4_7
# %bb.6:                                # %next.13.i
                                        #   in Loop: Header=BB4_5 Depth=1
    lbu	a0, 17(s4)
    addi	s4, s4, 17
    bnez	a0, .LBB4_5
    j	.LBB4_75
.LBB4_7:                                # %atomic_record.exit
    beqz	s4, .LBB4_75
# %bb.8:                                # %next.127
    lbu	s10, 16(s4)
    addi	s3, s3, -14
    addi	a0, s10, -5
    seqz	a1, s3
    seqz	a0, a0
    bne	a1, a0, .LBB4_75
# %bb.9:                                # %next.138
    lbu	a1, 73(s9)
    lbu	a2, 77(s9)
    lbu	a3, 72(s9)
    lbu	a4, 74(s9)
    lbu	a5, 76(s9)
    lbu	a6, 78(s9)
    lbu	a7, 79(s9)
    lbu	a0, 75(s9)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a2, a2, 8
    or	a2, a2, a5
    slli	a4, a4, 16
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
.Lpcrel_hi4:
    auipc	a5, %got_pcrel_hi(atomic_orders)
    slli	a0, a0, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi4)(a5)
    or	a0, a0, a4
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    addi	s4, s4, 8
    or	s2, a2, a0
.LBB4_10:                               # %next.6.i180
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB4_12
# %bb.11:                               # %next.13.i185
                                        #   in Loop: Header=BB4_10 Depth=1
    lbu	a0, 21(s3)
    addi	s3, s3, 21
    bnez	a0, .LBB4_10
    j	.LBB4_75
.LBB4_12:                               # %atomic_record.exit191
    beqz	s3, .LBB4_75
# %bb.13:                               # %next.153
    lbu	a0, 20(s3)
    andi	a1, a0, 254
    xori	a2, s10, 6
    xori	a1, a1, 2
    or	a1, a1, a2
    beqz	a1, .LBB4_75
# %bb.14:                               # %next.153
    andi	a0, a0, 253
    xori	a1, s10, 7
    xori	a0, a0, 1
    or	a0, a0, a1
    seqz	a0, a0
    bnez	a0, .LBB4_75
# %bb.15:                               # %next.180
    lbu	a1, 57(s9)
    lbu	a2, 56(s9)
    lbu	a3, 58(s9)
    lbu	a4, 59(s9)
    slli	a1, a1, 8
    lbu	a5, 61(s9)
    lbu	a6, 62(s9)
    lbu	a7, 63(s9)
    lbu	a0, 60(s9)
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a0, a0, a5
    or	a2, a7, a6
    lui	s2, 2
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a0, a0, 32
    add	s2, s2, s5
    or	a0, a0, a1
    mv	a1, s2
    call	asmx_literal
    beqz	a0, .LBB4_75
# %bb.16:                               # %next.191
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
    or	s7, a2, a0
    addi	s11, s7, -1
    li	a0, 139
    sltiu	a1, s11, 8
    srl	a0, a0, s11
    and	a0, a0, a1
    beqz	a0, .LBB4_75
# %bb.17:                               # %switch.lookup
    lbu	a1, 25(s9)
    lbu	a2, 24(s9)
    lbu	a3, 26(s9)
    lbu	a4, 27(s9)
    lbu	a5, 29(s9)
    lbu	a6, 28(s9)
    lbu	a7, 30(s9)
    lbu	a0, 31(s9)
    slli	a1, a1, 8
    or	a1, a1, a2
.Lpcrel_hi5:
    auipc	a2, %pcrel_hi(.Lswitch.table.asmx_emit_atomic)
    addi	a2, a2, %pcrel_lo(.Lpcrel_hi5)
    slli	a5, a5, 8
    or	a5, a5, a6
    add	a2, a2, s11
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    lbu	s8, 0(a2)
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    or	a0, a0, a5
    or	a1, a1, a3
    slli	a0, a0, 32
    or	a0, a0, a1
    mv	a1, s5
    mv	a2, s0
    mv	a3, s1
    call	asmx_read_operand
    bnez	a0, .LBB4_75
# %bb.18:                               # %next.215
    li	a0, 6
    mv	a1, s5
    addi	a2, s5, 32
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    addi	a2, s5, 64
    sd	a2, 8(sp)                       # 8-byte Folded Spill
    bne	s10, a0, .LBB4_23
.LBB4_19:                               # %bb.setup
    lbu	a2, 16(s0)
    lbu	a3, 18(s0)
    lbu	a0, 19(s0)
    lbu	a4, 17(s0)
    lbu	a5, 20(s0)
    lbu	a7, 22(s0)
    lbu	t0, 23(s0)
    lbu	t1, 21(s0)
.Lpcrel_hi6:
    auipc	t2, %got_pcrel_hi(atomic_widths)
    slli	t3, a3, 16
    slli	t4, a0, 24
    ld	s6, %pcrel_lo(.Lpcrel_hi6)(t2)
    or	t2, t4, t3
    slli	t3, a7, 16
    slli	t4, t0, 24
    slli	t5, t1, 8
    or	t3, t4, t3
    slli	t4, a4, 8
    or	t5, t5, a5
    or	t4, t4, a2
    or	t3, t3, t5
    or	t2, t2, t4
    slli	t3, t3, 32
    slli	t4, s8, 2
    or	t2, t3, t2
    add	s6, s6, t4
    addi	t2, t2, 1
    srli	t3, t2, 32
    srli	t4, t2, 40
    srli	t5, t2, 48
    sb	t3, 20(s0)
    sb	t4, 21(s0)
    lbu	t3, 160(s0)
    srli	t4, t2, 56
    sb	t5, 22(s0)
    sb	t4, 23(s0)
    li	t4, 1
    sll	t4, t4, s8
    srli	t5, t2, 8
    or	t3, t3, t4
    srli	t4, t2, 16
    sb	t5, 17(s0)
    sb	t2, 16(s0)
    srli	t2, t2, 24
    sb	t4, 18(s0)
    sb	t2, 19(s0)
    sb	t3, 160(s0)
    sb	a5, 4(s2)
    sb	t1, 5(s2)
    sb	a7, 6(s2)
    sb	t0, 7(s2)
    sb	a2, 0(s2)
    srli	a2, a1, 8
    sb	a4, 1(s2)
    srli	a4, a1, 32
    sb	a3, 2(s2)
    lui	a3, 2
    addi	a3, a3, 8
    sb	a0, 3(s2)
    srli	a0, a1, 40
    add	s5, a1, a3
    sb	a4, 4(s5)
    srli	a3, a1, 48
    sb	a0, 5(s5)
    srli	a0, a1, 56
    sb	a3, 6(s5)
    srli	a3, a1, 16
    sb	a0, 7(s5)
    srli	a0, s11, 32
    sb	a2, 1(s5)
    srli	a2, s11, 40
    sb	a0, 12(s5)
    srli	a0, s11, 48
    sb	a2, 13(s5)
    srli	a2, s11, 56
    sb	a0, 14(s5)
    srli	a0, s11, 8
    sb	a2, 15(s5)
    srli	a2, s11, 16
    sb	a0, 9(s5)
    srli	a0, s11, 24
    sb	a2, 10(s5)
    sb	a0, 11(s5)
    srli	a0, a1, 24
    sb	a3, 2(s5)
    sb	a0, 3(s5)
    sb	a1, 0(s5)
    sb	s11, 8(s5)
    addi	s8, a1, 128
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(atomic_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s8
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    sb	zero, 4(s5)
    sb	zero, 5(s5)
    sb	zero, 6(s5)
    sb	zero, 7(s5)
    sb	s7, 0(s5)
    sb	zero, 1(s5)
    sb	zero, 2(s5)
    sb	zero, 3(s5)
    srli	a1, s6, 8
    srli	a2, s6, 16
    srli	a3, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a6, s6, 48
    srli	a7, s6, 56
    sb	a4, 12(s5)
    sb	a5, 13(s5)
    sb	a6, 14(s5)
    sb	a7, 15(s5)
    sb	s6, 8(s5)
    sb	a1, 9(s5)
    sb	a2, 10(s5)
    sb	a3, 11(s5)
    beqz	s11, .LBB4_21
# %bb.20:                               # %next.296
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(atomic_endian)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
.LBB4_21:                               # %bb.lower
    li	a1, 6
    bne	s10, a1, .LBB4_26
# %bb.22:                               # %bb.load_value
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(atomic_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
    mv	a2, s2
    mv	a3, s3
    j	.LBB4_64
.LBB4_23:                               # %next.217
    lbu	a1, 41(s9)
    lbu	a2, 40(s9)
    lbu	a3, 45(s9)
    lbu	a4, 46(s9)
    lbu	a5, 47(s9)
    lbu	a6, 44(s9)
    lbu	a7, 42(s9)
    lbu	a0, 43(s9)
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
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    mv	a2, s0
    mv	a3, s1
    call	asmx_read_operand
    bnez	a0, .LBB4_75
# %bb.24:                               # %next.230
    li	a0, 5
    mv	a1, s5
    bne	s10, a0, .LBB4_19
# %bb.25:                               # %next.232
    lbu	a1, 105(s9)
    lbu	a2, 104(s9)
    lbu	a3, 109(s9)
    lbu	a4, 110(s9)
    lbu	a5, 111(s9)
    lbu	a6, 108(s9)
    lbu	a7, 106(s9)
    lbu	a0, 107(s9)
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
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    mv	a2, s0
    mv	a3, s1
    call	asmx_read_operand
    mv	a1, s5
    bnez	a0, .LBB4_75
    j	.LBB4_19
.LBB4_26:                               # %next.307
    li	a1, 8
    beq	s7, a1, .LBB4_28
# %bb.27:                               # %next.307
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(atomic_value_short)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    j	.LBB4_29
.LBB4_28:
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(atomic_value_long)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
.LBB4_29:                               # %next.307
    ld	t1, 16(sp)                      # 8-byte Folded Reload
    srli	a2, t1, 8
    srli	a3, t1, 16
    srli	a4, t1, 24
    srli	a5, t1, 32
    srli	a6, t1, 40
    srli	a7, t1, 48
    srli	t0, t1, 56
    sb	a5, 20(s5)
    sb	a6, 21(s5)
    sb	a7, 22(s5)
    sb	t0, 23(s5)
    sb	t1, 16(s5)
    sb	a2, 17(s5)
    sb	a3, 18(s5)
    sb	a4, 19(s5)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	a1, 5
    bne	s10, a1, .LBB4_32
# %bb.30:                               # %bb.compare_exchange
    li	a1, 8
    beq	s7, a1, .LBB4_35
# %bb.31:                               # %bb.compare_exchange
.Lpcrel_hi21:
    auipc	a1, %got_pcrel_hi(atomic_cmp_short)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a1)
    j	.LBB4_36
.LBB4_32:                               # %next.326
    li	a1, 7
    beq	s10, a1, .LBB4_40
# %bb.33:                               # %next.328
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(atomic_start)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	s6, 1
    beq	s7, s6, .LBB4_45
# %bb.34:                               # %next.328
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(atomic_decode)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    j	.LBB4_46
.LBB4_35:
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(atomic_cmp_long)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
.LBB4_36:                               # %bb.compare_exchange
    ld	t1, 8(sp)                       # 8-byte Folded Reload
    srli	a2, t1, 8
    srli	a3, t1, 16
    srli	a4, t1, 24
    srli	a5, t1, 32
    srli	a6, t1, 40
    srli	a7, t1, 48
    srli	t0, t1, 56
    sb	a5, 20(s5)
    sb	a6, 21(s5)
    sb	a7, 22(s5)
    sb	t0, 23(s5)
    sb	t1, 16(s5)
    sb	a2, 17(s5)
    sb	a3, 18(s5)
    sb	a4, 19(s5)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	a1, 1
    beq	s7, a1, .LBB4_38
# %bb.37:                               # %bb.compare_exchange
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(atomic_encode_expected)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
    j	.LBB4_39
.LBB4_38:
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(atomic_byte_expected)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
.LBB4_39:                               # %bb.compare_exchange
    mv	a2, s2
    li	a3, 0
    call	asmx_render
.LBB4_40:                               # %bb.encode
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(atomic_exchange)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	a1, 1
    beq	s7, a1, .LBB4_42
# %bb.41:                               # %bb.encode
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(atomic_encode_update)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    j	.LBB4_43
.LBB4_42:
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(atomic_byte_update)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
.LBB4_43:                               # %bb.encode
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	a1, 7
    bne	s10, a1, .LBB4_59
# %bb.44:                               # %bb.commit_store
.Lpcrel_hi37:
    auipc	a1, %got_pcrel_hi(atomic_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a1)
    mv	a2, s2
    mv	a3, s3
    j	.LBB4_74
.LBB4_45:
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(atomic_byte_decode)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
.LBB4_46:                               # %next.328
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    li	a1, 2
    blt	a1, s10, .LBB4_50
# %bb.47:                               # %next.328
    li	a1, 1
    beq	s10, a1, .LBB4_53
# %bb.48:                               # %next.328
    li	a1, 2
    bne	s10, a1, .LBB4_75
# %bb.49:                               # %bb.exchange
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(atomic_exchange)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    j	.LBB4_55
.LBB4_50:                               # %next.328
    li	a1, 3
    beq	s10, a1, .LBB4_54
# %bb.51:                               # %next.328
    li	a1, 4
    bne	s10, a1, .LBB4_75
# %bb.52:                               # %bb.minimum_maximum
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(atomic_minmax)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB4_55
.LBB4_53:
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(atomic_update)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    j	.LBB4_55
.LBB4_54:                               # %bb.clear
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(atomic_clear)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB4_55:                               # %bb.encode.thread
    mv	a2, s2
    mv	a3, s4
    call	asmx_render
    li	a1, 1
    beq	s7, a1, .LBB4_57
# %bb.56:                               # %bb.encode.thread
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(atomic_encode_update)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    j	.LBB4_58
.LBB4_57:
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(atomic_byte_update)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
.LBB4_58:                               # %bb.encode.thread
    mv	a2, s2
    li	a3, 0
    call	asmx_render
.LBB4_59:                               # %next.421
    addi	a3, s3, 10
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    sb	a5, 20(s5)
    sb	a6, 21(s5)
    sb	a7, 22(s5)
    sb	t0, 23(s5)
    li	s4, 5
    sb	s3, 16(s5)
    sb	a1, 17(s5)
    sb	a2, 18(s5)
    sb	a4, 19(s5)
    beq	s10, s4, .LBB4_61
# %bb.60:                               # %next.421
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(atomic_weak_exchange)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    j	.LBB4_62
.LBB4_61:
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(atomic_strong_exchange)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
.LBB4_62:                               # %next.421
    mv	a2, s2
    call	asmx_render
    bne	s10, s4, .LBB4_67
# %bb.63:                               # %bb.cas_read
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(atomic_cas_read)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a1)
    mv	a2, s2
    li	a3, 0
.LBB4_64:                               # %bb.decode_read
    call	asmx_render
    li	a1, 1
    beq	s7, a1, .LBB4_66
# %bb.65:                               # %bb.decode_read
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(atomic_decode_read)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    j	.LBB4_68
.LBB4_66:
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(atomic_byte_read)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
    j	.LBB4_68
.LBB4_67:                               # %next.441
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(atomic_retry)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
.LBB4_68:                               # %bb.decode_read
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	s3, a0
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
    slli	a2, a2, 32
    or	s4, a2, a0
    mv	a0, s4
    mv	a1, s0
    mv	a2, s1
    call	asmx_write_register
    beqz	a0, .LBB4_71
# %bb.69:                               # %next.494
    li	a0, 8
    beq	s7, a0, .LBB4_72
# %bb.70:                               # %next.494
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(atomic_result_short)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a0)
    j	.LBB4_73
.LBB4_71:
    li	s6, 1
    j	.LBB4_75
.LBB4_72:
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(atomic_result_long)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
.LBB4_73:                               # %next.494
    mv	a0, s3
    mv	a2, s2
    li	a3, 0
    call	asmx_render
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(atomic_assign)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a1)
    mv	a2, s2
    mv	a3, s4
.LBB4_74:                               # %bb.write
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
    mv	a0, s8
    call	fputs
    addi	a0, a0, 1
    seqz	s6, a0
.LBB4_75:                               # %common.ret
    mv	a0, s6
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
.Lfunc_end4:
    .size	asmx_emit_atomic, .Lfunc_end4-asmx_emit_atomic
    .cfi_endproc
                                        # -- End function
    .globl	asmx_declare_atomics            # -- Begin function asmx_declare_atomics
    .p2align	1
    .type	asmx_declare_atomics,@function
asmx_declare_atomics:                   # @asmx_declare_atomics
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
    beqz	a1, .LBB5_8
# %bb.1:                                # %next.543
    mv	s1, a2
    mv	s3, a1
    mv	s2, a0
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(atomic_declarations)
    ld	a0, %pcrel_lo(.Lpcrel_hi38)(a0)
    mv	a1, s2
    call	fputs
    li	a1, -1
    li	s0, 1
    beq	a0, a1, .LBB5_9
# %bb.2:                                # %next.551
    lui	s4, 2
    andi	a0, s3, 2
    add	s4, s4, s1
    beqz	a0, .LBB5_4
# %bb.3:                                # %next.564
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(atomic_widths)
.Lpcrel_hi40:
    auipc	a1, %got_pcrel_hi(atomic_bswap_decl)
    ld	a3, %pcrel_lo(.Lpcrel_hi39)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a1)
    addi	a3, a3, 4
    mv	a0, s1
    mv	a2, s4
    call	asmx_render
    mv	a0, s1
    mv	a1, s2
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB5_9
.LBB5_4:                                # %bb.advance
    andi	a0, s3, 4
    beqz	a0, .LBB5_6
# %bb.5:                                # %next.564.1
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(atomic_widths)
.Lpcrel_hi42:
    auipc	a1, %got_pcrel_hi(atomic_bswap_decl)
    ld	a3, %pcrel_lo(.Lpcrel_hi41)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a1)
    addi	a3, a3, 8
    mv	a0, s1
    mv	a2, s4
    call	asmx_render
    mv	a0, s1
    mv	a1, s2
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB5_9
.LBB5_6:                                # %bb.advance.1
    andi	a0, s3, 8
    beqz	a0, .LBB5_8
# %bb.7:                                # %next.564.2
.Lpcrel_hi43:
    auipc	a0, %got_pcrel_hi(atomic_widths)
.Lpcrel_hi44:
    auipc	a1, %got_pcrel_hi(atomic_bswap_decl)
    ld	a3, %pcrel_lo(.Lpcrel_hi43)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a1)
    addi	a3, a3, 12
    mv	a0, s1
    mv	a2, s4
    call	asmx_render
    mv	a0, s1
    mv	a1, s2
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB5_9
.LBB5_8:                                # %bb.advance.2
    li	s0, 0
.LBB5_9:                                # %common.ret
    mv	a0, s0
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
.Lfunc_end5:
    .size	asmx_declare_atomics, .Lfunc_end5-asmx_declare_atomics
    .cfi_endproc
                                        # -- End function
    .type	atomic_orders,@object           # @atomic_orders
    .section	.rodata,"a",@progbits
    .globl	atomic_orders
atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"
    .size	atomic_orders, 106

    .type	atomic_actions,@object          # @atomic_actions
    .globl	atomic_actions
atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"
    .size	atomic_actions, 239

    .type	atomic_widths,@object           # @atomic_widths
    .globl	atomic_widths
atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"
    .size	atomic_widths, 16

    .type	atomic_address,@object          # @atomic_address
    .globl	atomic_address
atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"
    .size	atomic_address, 258

    .type	atomic_endian,@object           # @atomic_endian
    .globl	atomic_endian
atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"
    .size	atomic_endian, 104

    .type	atomic_value_short,@object      # @atomic_value_short
    .globl	atomic_value_short
atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"
    .size	atomic_value_short, 39

    .type	atomic_value_long,@object       # @atomic_value_long
    .globl	atomic_value_long
atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"
    .size	atomic_value_long, 34

    .type	atomic_cmp_short,@object        # @atomic_cmp_short
    .globl	atomic_cmp_short
atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"
    .size	atomic_cmp_short, 41

    .type	atomic_cmp_long,@object         # @atomic_cmp_long
    .globl	atomic_cmp_long
atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"
    .size	atomic_cmp_long, 36

    .type	atomic_start,@object            # @atomic_start
    .globl	atomic_start
atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"
    .size	atomic_start, 217

    .type	atomic_decode,@object           # @atomic_decode
    .globl	atomic_decode
atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"
    .size	atomic_decode, 157

    .type	atomic_byte_decode,@object      # @atomic_byte_decode
    .globl	atomic_byte_decode
atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"
    .size	atomic_byte_decode, 48

    .type	atomic_update,@object           # @atomic_update
    .globl	atomic_update
atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"
    .size	atomic_update, 56

    .type	atomic_exchange,@object         # @atomic_exchange
    .globl	atomic_exchange
atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"
    .size	atomic_exchange, 44

    .type	atomic_clear,@object            # @atomic_clear
    .globl	atomic_clear
atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"
    .size	atomic_clear, 98

    .type	atomic_minmax,@object           # @atomic_minmax
    .globl	atomic_minmax
atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"
    .size	atomic_minmax, 141

    .type	atomic_encode_update,@object    # @atomic_encode_update
    .globl	atomic_encode_update
atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"
    .size	atomic_encode_update, 152

    .type	atomic_byte_update,@object      # @atomic_byte_update
    .globl	atomic_byte_update
atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"
    .size	atomic_byte_update, 45

    .type	atomic_encode_expected,@object  # @atomic_encode_expected
    .globl	atomic_encode_expected
atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"
    .size	atomic_encode_expected, 158

    .type	atomic_byte_expected,@object    # @atomic_byte_expected
    .globl	atomic_byte_expected
atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"
    .size	atomic_byte_expected, 50

    .type	atomic_weak_exchange,@object    # @atomic_weak_exchange
    .globl	atomic_weak_exchange
atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_weak_exchange, 110

    .type	atomic_strong_exchange,@object  # @atomic_strong_exchange
    .globl	atomic_strong_exchange
atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_strong_exchange, 105

    .type	atomic_retry,@object            # @atomic_retry
    .globl	atomic_retry
atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"
    .size	atomic_retry, 214

    .type	atomic_cas_read,@object         # @atomic_cas_read
    .globl	atomic_cas_read
atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"
    .size	atomic_cas_read, 71

    .type	atomic_load,@object             # @atomic_load
    .globl	atomic_load
atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_load, 73

    .type	atomic_store,@object            # @atomic_store
    .globl	atomic_store
atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_store, 66

    .type	atomic_decode_read,@object      # @atomic_decode_read
    .globl	atomic_decode_read
atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"
    .size	atomic_decode_read, 165

    .type	atomic_byte_read,@object        # @atomic_byte_read
    .globl	atomic_byte_read
atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"
    .size	atomic_byte_read, 52

    .type	atomic_result_short,@object     # @atomic_result_short
    .globl	atomic_result_short
atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"
    .size	atomic_result_short, 51

    .type	atomic_result_long,@object      # @atomic_result_long
    .globl	atomic_result_long
atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"
    .size	atomic_result_long, 47

    .type	atomic_assign,@object           # @atomic_assign
    .globl	atomic_assign
atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"
    .size	atomic_assign, 40

    .type	atomic_fence_ir,@object         # @atomic_fence_ir
    .globl	atomic_fence_ir
atomic_fence_ir:
    .asciz	"  fence #s\n"
    .size	atomic_fence_ir, 12

    .type	atomic_declarations,@object     # @atomic_declarations
    .globl	atomic_declarations
atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"
    .size	atomic_declarations, 87

    .type	atomic_bswap_decl,@object       # @atomic_bswap_decl
    .globl	atomic_bswap_decl
atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"
    .size	atomic_bswap_decl, 31

    .type	.Lswitch.table.asmx_emit_atomic,@object # @switch.table.asmx_emit_atomic
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0
.Lswitch.table.asmx_emit_atomic:
    .byte	0                               # 0x0
    .byte	1                               # 0x1
    .zero	1
    .byte	2                               # 0x2
    .zero	1
    .zero	1
    .zero	1
    .byte	3                               # 0x3
    .size	.Lswitch.table.asmx_emit_atomic, 8

    .section	".note.GNU-stack","",@progbits
