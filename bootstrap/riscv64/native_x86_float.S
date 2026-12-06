    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_x86_sync_low               # -- Begin function asmx_x86_sync_low
    .p2align	1
    .type	asmx_x86_sync_low,@function
asmx_x86_sync_low:                      # @asmx_x86_sync_low
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a4, a2
    mv	a2, a1
    li	a1, 5
    bltu	a1, a3, .LBB0_8
# %bb.1:                                # %entry
.Lpcrel_hi1:
    auipc	a1, %pcrel_hi(.LJTI0_0)
    slli	a3, a3, 2
    addi	a5, a1, %pcrel_lo(.Lpcrel_hi1)
    add	a3, a3, a5
    lw	a3, 0(a3)
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(sse_join_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    add	a3, a3, a5
    jr	a3
.LBB0_2:                                # %bb.split
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(sse_split_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    j	.LBB0_7
.LBB0_3:                                # %bb.clear_high
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(sse_clear_high)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    j	.LBB0_7
.LBB0_4:                                # %bb.pack
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(sse_join_vector)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    j	.LBB0_7
.LBB0_5:                                # %bb.unpack
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(sse_split_vector)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    j	.LBB0_7
.LBB0_6:                                # %bb.clear_mid
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(sse_clear_mid)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
.LBB0_7:                                # %bb.emit
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    mv	a3, a4
    call	asmx_render
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB0_8:
    li	a0, 0
    ret
.Lfunc_end0:
    .size	asmx_x86_sync_low, .Lfunc_end0-asmx_x86_sync_low
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .word	.LBB0_7-.LJTI0_0
    .word	.LBB0_2-.LJTI0_0
    .word	.LBB0_4-.LJTI0_0
    .word	.LBB0_5-.LJTI0_0
    .word	.LBB0_3-.LJTI0_0
    .word	.LBB0_6-.LJTI0_0
                                        # -- End function
    .text
    .globl	asmx_x86_packed_name            # -- Begin function asmx_x86_packed_name
    .p2align	1
    .type	asmx_x86_packed_name,@function
asmx_x86_packed_name:                   # @asmx_x86_packed_name
# %bb.0:                                # %entry
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(sse_register_roots)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    slli	a2, a0, 1
    slli	a3, a0, 2
    add	a2, a2, a3
    sltiu	a0, a0, 16
    add	a1, a1, a2
    neg	a0, a0
    and	a0, a0, a1
    ret
.Lfunc_end1:
    .size	asmx_x86_packed_name, .Lfunc_end1-asmx_x86_packed_name
                                        # -- End function
    .globl	asmx_x86_fp_name                # -- Begin function asmx_x86_fp_name
    .p2align	1
    .type	asmx_x86_fp_name,@function
asmx_x86_fp_name:                       # @asmx_x86_fp_name
# %bb.0:                                # %entry
    li	a2, 16
    bltu	a0, a2, .LBB2_2
# %bb.1:
    li	a0, 0
    ret
.LBB2_2:                                # %next.42
.Lpcrel_hi8:
    auipc	a2, %got_pcrel_hi(sse_register_names)
    slli	a0, a0, 1
    ld	a2, %pcrel_lo(.Lpcrel_hi8)(a2)
    add	a0, a0, a1
    slli	a1, a0, 2
    slli	a0, a0, 3
    add	a0, a0, a1
    add	a0, a0, a2
    addi	a0, a0, -48
    ret
.Lfunc_end2:
    .size	asmx_x86_fp_name, .Lfunc_end2-asmx_x86_fp_name
                                        # -- End function
    .globl	sse_register_number             # -- Begin function sse_register_number
    .p2align	1
    .type	sse_register_number,@function
sse_register_number:                    # @sse_register_number
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    lui	a2, 448216
    lbu	a3, 1(a0)
    lbu	a4, 0(a0)
    lbu	a5, 2(a0)
    lbu	a6, 3(a0)
    slli	a3, a3, 8
    or	a3, a3, a4
    slliw	a4, a5, 16
    slliw	a5, a6, 24
    slli	a3, a3, 48
    or	a4, a4, a5
    srli	a3, a3, 48
    or	a3, a3, a4
    addi	a2, a2, -2011
    bne	a3, a2, .LBB3_3
# %bb.1:                                # %next.66
    mv	s0, a1
    addi	a0, a0, 4
    call	asmx_literal
    beqz	a0, .LBB3_3
# %bb.2:                                # %next.75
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
    li	a1, 15
    bgeu	a1, a0, .LBB3_4
.LBB3_3:                                # %bb.invalid
    li	a0, -1
.LBB3_4:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end3:
    .size	sse_register_number, .Lfunc_end3-sse_register_number
    .cfi_endproc
                                        # -- End function
    .globl	sse_lower_conversion            # -- Begin function sse_lower_conversion
    .p2align	1
    .type	sse_lower_conversion,@function
sse_lower_conversion:                   # @sse_lower_conversion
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
    mv	s0, a1
    lbu	s6, 11(a4)
    li	a1, 4
    beq	s6, a1, .LBB4_2
# %bb.1:                                # %entry
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(sse_f64)
    ld	s10, %pcrel_lo(.Lpcrel_hi10)(a1)
    j	.LBB4_3
.LBB4_2:
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(sse_f32)
    ld	s10, %pcrel_lo(.Lpcrel_hi9)(a1)
.LBB4_3:                                # %entry
    addi	s2, a3, -3
    addi	s3, a2, 8
    slli	a1, s2, 3
    add	a5, s3, a1
    lbu	a6, 1(a5)
    lbu	a7, 0(a5)
    lbu	t0, 5(a5)
    lbu	t1, 6(a5)
    lbu	t2, 7(a5)
    lbu	t3, 4(a5)
    lbu	t4, 2(a5)
    lbu	a5, 3(a5)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	a5, a5, 24
    or	a5, a5, t4
    or	a7, t0, a7
    or	a5, a5, a6
    slli	a7, a7, 32
    or	a5, a7, a5
    lbu	a5, 0(a5)
    li	a6, 44
    bne	a5, a6, .LBB4_13
# %bb.4:                                # %next.118
    add	a1, a1, a2
    lbu	a5, 17(a1)
    lbu	a6, 16(a1)
    lbu	a7, 18(a1)
    lbu	t0, 19(a1)
    lbu	t1, 21(a1)
    lbu	t2, 22(a1)
    lbu	t3, 23(a1)
    lbu	a1, 20(a1)
    slli	a5, a5, 8
    or	a5, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a1, t1, a1
    or	a6, t3, t2
    or	a7, t0, a7
    or	a1, a6, a1
    lbu	a6, 8(a2)
    lbu	t0, 9(a2)
    or	a5, a7, a5
    slli	a1, a1, 32
    or	s9, a1, a5
    lbu	a1, 10(a2)
    lbu	a5, 11(a2)
    slli	t0, t0, 8
    lbu	a7, 13(a2)
    or	a6, t0, a6
    lbu	t0, 12(a2)
    lbu	t1, 14(a2)
    lbu	a2, 15(a2)
    slli	a1, a1, 16
    slli	a5, a5, 24
    or	a5, a5, a1
    slli	a7, a7, 8
    or	a7, a7, t0
    addi	a1, s6, -4
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    lbu	s8, 13(a4)
    or	a5, a5, a6
    or	a2, a2, a7
    slli	a2, a2, 32
    addi	a6, a3, -4
    or	s7, a2, a5
    snez	s11, a6
    snez	a2, s8
    mv	s4, s7
    bnez	s8, .LBB4_6
# %bb.5:                                # %next.118
    mv	s4, s9
.LBB4_6:                                # %next.118
    lbu	s5, 12(a4)
    and	a2, a2, s11
    seqz	a1, a1
    beqz	a2, .LBB4_15
# %bb.7:                                # %bb.integer_memory
    beqz	s5, .LBB4_13
# %bb.8:                                # %bb.operands.thread
    sd	a1, 16(sp)                      # 8-byte Folded Spill
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(sse_temp)
    ld	s4, %pcrel_lo(.Lpcrel_hi11)(a1)
    addi	a1, s5, -52
    seqz	s11, a1
    mv	a6, s11
    bnez	s8, .LBB4_10
.LBB4_9:                                # %bb.float_register
    mv	s9, s7
.LBB4_10:                               # %bb.float_register
    lbu	a1, 1(s9)
    lbu	a2, 0(s9)
    lbu	a4, 2(s9)
    lbu	a5, 3(s9)
    slli	a1, a1, 8
    or	a1, a1, a2
    slliw	a2, a4, 16
    slliw	a4, a5, 24
    or	a2, a2, a4
    slli	a1, a1, 48
    srli	a1, a1, 48
    lui	a4, 448216
    or	a1, a1, a2
    addi	a2, a4, -2011
    bne	a1, a2, .LBB4_13
# %bb.11:                               # %next.66.i
    mv	s1, a6
    mv	s5, a3
    mv	s7, a0
    addi	a0, s9, 4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB4_14
# %bb.12:                               # %next.75.i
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
    li	a1, 15
    bgeu	a1, a0, .LBB4_27
.LBB4_13:
    li	a0, 0
.LBB4_14:                               # %common.ret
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
.LBB4_15:                               # %bb.integer_register
    .cfi_restore_state
    sd	a1, 16(sp)                      # 8-byte Folded Spill
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    mv	s1, a0
    bnez	s5, .LBB4_18
# %bb.16:                               # %next.137
    li	a1, 52
    mv	a0, s4
    li	s5, 52
    call	asmx_x86_register
    bnez	a0, .LBB4_18
# %bb.17:
    li	s5, 56
.LBB4_18:                               # %bb.explicit
    mv	a0, s4
    mv	a1, s5
    call	asmx_x86_register
    beqz	a0, .LBB4_14
# %bb.19:                               # %bb.operands
    mv	s4, a0
    seqz	a0, s8
    addi	a1, s5, -52
    and	a0, s11, a0
    seqz	s11, a1
    bnez	a0, .LBB4_21
# %bb.20:
    mv	a6, s11
    mv	a0, s1
    ld	a3, 8(sp)                       # 8-byte Folded Reload
    beqz	s8, .LBB4_9
    j	.LBB4_10
.LBB4_21:
    li	s7, 0
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(sse_temp)
    ld	s9, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	s5, s11
    mv	a0, s1
.LBB4_22:                               # %bb.memory
    mv	a1, s3
    mv	a2, s2
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB4_14
# %bb.23:                               # %next.207
    bnez	s8, .LBB4_25
# %bb.24:                               # %next.207
    ld	s11, 16(sp)                     # 8-byte Folded Reload
.LBB4_25:                               # %next.207
    beqz	s11, .LBB4_32
# %bb.26:                               # %next.207
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(sse_width32)
    ld	a3, %pcrel_lo(.Lpcrel_hi16)(a1)
    j	.LBB4_33
.LBB4_27:                               # %asmx_x86_fp_name.exit
    slli	a1, a0, 1
.Lpcrel_hi13:
    auipc	a2, %got_pcrel_hi(sse_register_names)
.Lpcrel_hi14:
    auipc	a3, %got_pcrel_hi(sse_register_roots)
    ld	a2, %pcrel_lo(.Lpcrel_hi13)(a2)
    add	a4, s6, a1
    ld	a3, %pcrel_lo(.Lpcrel_hi14)(a3)
    slli	a5, a4, 2
    slli	a4, a4, 3
    add	a4, a4, a5
    add	a2, a2, a4
    slli	a0, a0, 2
    add	a0, a0, a1
    li	a1, 4
    addi	s9, a2, -48
    add	a3, a3, a0
    bne	s5, a1, .LBB4_38
# %bb.28:                               # %bb.gather
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    or	a1, s8, a0
    mv	a0, s7
    beqz	a1, .LBB4_50
# %bb.29:
    mv	s5, s1
    mv	s7, a3
    bnez	s8, .LBB4_34
.LBB4_30:                               # %next.232
    li	a2, 4
    beq	s6, a2, .LBB4_39
# %bb.31:                               # %next.232
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(sse_f64_i32_limit)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
    j	.LBB4_40
.LBB4_32:
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(sse_width64)
    ld	a3, %pcrel_lo(.Lpcrel_hi15)(a1)
.LBB4_33:                               # %next.207
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(sse_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    mv	a2, s0
    call	asmx_render
    beqz	s8, .LBB4_30
.LBB4_34:                               # %bb.to_float
    srli	a1, s4, 8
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
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    beqz	s5, .LBB4_36
# %bb.35:                               # %next.272
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(sse_sign_input)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(sse_signed_input)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 20(s0)
    sb	a6, 21(s0)
    sb	a7, 22(s0)
    sb	t0, 23(s0)
    sb	a1, 16(s0)
    sb	a2, 17(s0)
    sb	a3, 18(s0)
    sb	a4, 19(s0)
.LBB4_36:                               # %bb.write_float
    srli	a1, s9, 8
    srli	a2, s9, 16
    srli	a3, s9, 24
    srli	a4, s9, 32
    srli	a5, s9, 40
    srli	a6, s9, 48
    srli	a7, s9, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s9, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(sse_integer_to_float)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    mv	a2, s0
    mv	a3, s10
    call	asmx_render
    mv	a2, a0
    li	a1, 4
    li	a0, 1
    beq	s6, a1, .LBB4_14
# %bb.37:                               # %next.300
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(sse_split_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s7
    j	.LBB4_49
.LBB4_38:
    mv	a0, s7
    mv	s5, s1
    mv	s7, a3
    j	.LBB4_22
.LBB4_39:
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(sse_f32_i32_limit)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
.LBB4_40:                               # %next.232
    beq	s6, a2, .LBB4_42
# %bb.41:                               # %next.232
.Lpcrel_hi22:
    auipc	a2, %got_pcrel_hi(sse_f64_i64_limit)
    ld	a2, %pcrel_lo(.Lpcrel_hi22)(a2)
    j	.LBB4_43
.LBB4_42:
.Lpcrel_hi21:
    auipc	a2, %got_pcrel_hi(sse_f32_i64_limit)
    ld	a2, %pcrel_lo(.Lpcrel_hi21)(a2)
.LBB4_43:                               # %next.232
    bnez	s5, .LBB4_45
# %bb.44:                               # %next.232
    mv	a1, a2
.LBB4_45:                               # %next.232
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    srli	t1, s4, 8
    srli	t2, s4, 16
    srli	t3, s4, 24
    srli	t4, s4, 32
    srli	t5, s4, 40
    srli	t6, s4, 48
    srli	s1, s4, 56
    sb	t4, 12(s0)
    sb	t5, 13(s0)
    sb	t6, 14(s0)
    sb	s1, 15(s0)
    sb	s4, 8(s0)
    sb	t1, 9(s0)
    sb	t2, 10(s0)
    sb	t3, 11(s0)
    srli	t1, s9, 8
    srli	t2, s9, 16
    srli	t3, s9, 24
    srli	t4, s9, 32
    srli	t5, s9, 40
    srli	t6, s9, 48
    srli	s1, s9, 56
    sb	t4, 20(s0)
    sb	t5, 21(s0)
    sb	t6, 22(s0)
    sb	s1, 23(s0)
    sb	s9, 16(s0)
    sb	t1, 17(s0)
    sb	t2, 18(s0)
    sb	t3, 19(s0)
    sb	a5, 28(s0)
    sb	a6, 29(s0)
    sb	a7, 30(s0)
    sb	t0, 31(s0)
    sb	a1, 24(s0)
    sb	a2, 25(s0)
    sb	a3, 26(s0)
    sb	a4, 27(s0)
    bnez	s5, .LBB4_47
# %bb.46:                               # %next.232
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(sse_truncate_integer)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    j	.LBB4_48
.LBB4_47:
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(sse_truncate_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
.LBB4_48:                               # %next.232
    mv	a2, s0
    mv	a3, s10
.LBB4_49:                               # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB4_14
.LBB4_50:                               # %next.222
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(sse_join_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    mv	a2, s0
    mv	s7, a3
    call	asmx_render
    mv	s5, s1
    bnez	s8, .LBB4_34
    j	.LBB4_30
.Lfunc_end4:
    .size	sse_lower_conversion, .Lfunc_end4-sse_lower_conversion
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_float            # -- Begin function asmx_lower_x86_float
    .p2align	1
    .type	asmx_lower_x86_float,@function
asmx_lower_x86_float:                   # @asmx_lower_x86_float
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
    mv	s2, a4
    mv	s4, a3
    mv	s3, a2
    mv	s0, a1
    addi	a1, a3, -6
    li	a2, 6
    mv	s1, a0
    bgeu	a1, a2, .LBB5_17
.LBB5_1:                                # %next.326
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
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
    or	s5, a2, a0
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(sse_operations)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a0)
    li	a2, 20
    mv	a0, s5
    call	asmx_x86_find
    bnez	a0, .LBB5_3
# %bb.2:                                # %next.337
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(sse_compare_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a0)
    li	a2, 20
    mv	a0, s5
    call	asmx_x86_find
    beqz	a0, .LBB5_18
.LBB5_3:                                # %bb.scalar
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 10(s3)
    lbu	a4, 11(s3)
    lbu	a5, 13(s3)
    lbu	a6, 12(s3)
    lbu	a7, 14(s3)
    lbu	t0, 15(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a2, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
    lbu	s7, 17(a0)
    lbu	s5, 18(a0)
    lbu	s6, 19(a0)
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a2, a2, 32
    li	a3, 4
    or	a1, a1, a2
    bne	s4, a3, .LBB5_11
# %bb.4:                                # %bb.register_source
    lbu	a2, 17(s3)
    lbu	a3, 16(s3)
    lbu	a4, 21(s3)
    lbu	a5, 22(s3)
    lbu	a6, 23(s3)
    lbu	a7, 20(s3)
    lbu	t0, 18(s3)
    lbu	t1, 19(s3)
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
    or	a2, a2, a3
    lbu	a2, 0(a2)
    li	a3, 44
    bne	a2, a3, .LBB5_33
# %bb.5:                                # %next.434
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slliw	a3, a4, 16
    slliw	a4, a5, 24
    or	a3, a3, a4
    slli	a2, a2, 48
    srli	a2, a2, 48
    lui	a4, 448216
    or	a2, a2, a3
    addi	a3, a4, -2011
    bne	a2, a3, .LBB5_33
# %bb.6:                                # %next.66.i
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    addi	a0, a1, 4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_34
# %bb.7:                                # %next.75.i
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
    li	a1, 15
    bltu	a1, a0, .LBB5_33
# %bb.8:                                # %asmx_x86_fp_name.exit
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
.Lpcrel_hi35:
    auipc	a2, %got_pcrel_hi(sse_register_names)
    slli	a1, a0, 1
    ld	a2, %pcrel_lo(.Lpcrel_hi35)(a2)
    add	a3, s7, a1
    slli	a4, a3, 2
    slli	a3, a3, 3
    add	a3, a3, a4
    add	a2, a2, a3
    li	a3, 5
    addi	s8, a2, -48
    bne	s7, a3, .LBB5_10
# %bb.9:                                # %next.452
.Lpcrel_hi36:
    auipc	a2, %got_pcrel_hi(sse_register_roots)
    ld	a3, %pcrel_lo(.Lpcrel_hi36)(a2)
    slli	a0, a0, 2
    add	a0, a0, a1
    add	a3, a3, a0
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(sse_join_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
.LBB5_10:                               # %bb.register_target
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
    li	s7, 1
    j	.LBB5_30
.LBB5_11:                               # %next.359
    lbu	a2, 0(a1)
    li	a3, 37
    bne	a2, a3, .LBB5_13
# %bb.12:                               # %next.365
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    slli	a2, a2, 48
    or	a4, a4, a5
    srli	a2, a2, 48
    or	a2, a2, a4
    slli	a2, a2, 32
    lui	a3, 1846
    srli	a2, a2, 32
    addi	a3, a3, 1573
    bne	a2, a3, .LBB5_20
.LBB5_13:                               # %bb.memory_source
    addi	a2, s4, -3
    addi	a1, s3, 8
    slli	a3, a2, 3
    add	a4, a1, a3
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
    lbu	a4, 0(a4)
    li	a5, 44
    bne	a4, a5, .LBB5_33
# %bb.14:                               # %next.386
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    add	a3, a3, s3
    lbu	s8, 16(a3)
    lbu	s2, 17(a3)
    lbu	s4, 18(a3)
    lbu	s5, 19(a3)
    lbu	s3, 20(a3)
    lbu	s11, 21(a3)
    lbu	s9, 22(a3)
    lbu	s10, 23(a3)
    mv	a0, s1
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB5_34
# %bb.15:                               # %next.404
    slli	s2, s2, 8
    slli	s4, s4, 16
    slli	s5, s5, 24
    or	a1, s2, s8
    or	a2, s5, s4
    slli	s11, s11, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	a3, s11, s3
    or	a4, s10, s9
    or	a3, a3, a4
    li	a4, 4
    or	a1, a1, a2
    slli	a2, a3, 32
    beq	s7, a4, .LBB5_28
# %bb.16:                               # %next.404
.Lpcrel_hi32:
    auipc	a3, %got_pcrel_hi(sse_width64)
    ld	a3, %pcrel_lo(.Lpcrel_hi32)(a3)
    j	.LBB5_29
.LBB5_17:                               # %entry
    li	a0, 4
    beq	s4, a0, .LBB5_1
    j	.LBB5_33
.LBB5_18:                               # %bb.conversion
.Lpcrel_hi60:
    auipc	a0, %got_pcrel_hi(sse_conversions)
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a0)
    li	a2, 14
    mv	a0, s5
    call	asmx_x86_find
    beqz	a0, .LBB5_34
# %bb.19:                               # %next.695
    mv	a4, a0
    mv	a0, s1
    mv	a1, s0
    mv	a2, s3
    mv	a3, s4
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
    tail	sse_lower_conversion
.LBB5_20:                               # %bb.store
    .cfi_restore_state
    .cfi_remember_state
    zext.b	a0, s6
    li	a3, 1
    bne	a0, a3, .LBB5_33
# %bb.21:                               # %next.614
    lui	a0, 448216
    addi	a3, a0, -2011
    li	a0, 0
    bne	a2, a3, .LBB5_34
# %bb.22:                               # %next.614
    lbu	a2, 17(s3)
    lbu	a3, 16(s3)
    lbu	a4, 21(s3)
    lbu	a5, 22(s3)
    lbu	a6, 23(s3)
    lbu	a7, 20(s3)
    lbu	t0, 18(s3)
    lbu	t1, 19(s3)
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
    or	a2, a2, a3
    lbu	a2, 0(a2)
    zext.b	a2, a2
    li	a3, 44
    bne	a2, a3, .LBB5_34
# %bb.23:                               # %next.66.i192
    addi	a0, a1, 4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_34
# %bb.24:                               # %next.75.i196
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
    or	s2, a2, a0
    li	a0, 15
    bltu	a0, s2, .LBB5_33
# %bb.25:                               # %asmx_x86_fp_name.exit210
    addi	a1, s3, 24
    addi	a2, s4, -3
    mv	a0, s1
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB5_34
# %bb.26:                               # %next.651
.Lpcrel_hi54:
    auipc	a2, %got_pcrel_hi(sse_register_names)
    slli	a1, s2, 1
    ld	a2, %pcrel_lo(.Lpcrel_hi54)(a2)
    add	a3, s7, a1
    slli	a4, a3, 2
    slli	a3, a3, 3
    add	a3, a3, a4
    add	a2, a2, a3
    li	a3, 4
    addi	s1, a2, -48
    bne	s7, a3, .LBB5_61
# %bb.27:
.Lpcrel_hi55:
    auipc	a1, %got_pcrel_hi(sse_width32)
    ld	a3, %pcrel_lo(.Lpcrel_hi55)(a1)
    j	.LBB5_62
.LBB5_28:
.Lpcrel_hi31:
    auipc	a3, %got_pcrel_hi(sse_width32)
    ld	a3, %pcrel_lo(.Lpcrel_hi31)(a3)
.LBB5_29:                               # %next.404
    or	s3, a2, a1
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(sse_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    mv	a2, s0
    call	asmx_render
    mv	s1, a0
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(sse_temp)
    ld	s8, %pcrel_lo(.Lpcrel_hi34)(a0)
    zext.b	a0, s6
    addi	a0, a0, -1
    snez	s7, a0
.LBB5_30:                               # %bb.operands
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 2(s3)
    lbu	a3, 3(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slliw	a1, a2, 16
    slliw	a2, a3, 24
    or	a1, a1, a2
    slli	a0, a0, 48
    srli	a0, a0, 48
    lui	a2, 448216
    or	a0, a0, a1
    addi	a1, a2, -2011
    bne	a0, a1, .LBB5_33
# %bb.31:                               # %next.66.i149
    addi	a0, s3, 4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_34
# %bb.32:                               # %next.75.i153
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
    li	a1, 15
    bgeu	a1, a0, .LBB5_35
.LBB5_33:
    li	a0, 0
.LBB5_34:                               # %common.ret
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
.LBB5_35:                               # %asmx_x86_fp_name.exit167
    .cfi_restore_state
.Lpcrel_hi38:
    auipc	a1, %got_pcrel_hi(sse_register_names)
    slli	a2, a0, 1
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a1)
.Lpcrel_hi39:
    auipc	a3, %got_pcrel_hi(sse_register_roots)
    ld	a6, 8(sp)                       # 8-byte Folded Reload
    add	a4, a6, a2
    slli	a5, a4, 2
    slli	a4, a4, 3
    add	a4, a4, a5
    ld	s3, %pcrel_lo(.Lpcrel_hi39)(a3)
    add	a1, a1, a4
    ld	s9, 16(sp)                      # 8-byte Folded Reload
    addi	s9, s9, 9
    slli	a0, a0, 2
    add	a0, a0, a2
    li	a2, 5
    addi	s4, a1, -48
    add	s3, s3, a0
    mv	s2, a6
    bne	a6, a2, .LBB5_38
# %bb.36:                               # %asmx_x86_fp_name.exit167
    addi	a0, s6, -2
    andi	a0, a0, 253
    seqz	a0, a0
    beqz	a0, .LBB5_38
# %bb.37:                               # %next.496
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(sse_join_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s3
    call	asmx_render
    mv	s1, a0
.LBB5_38:                               # %bb.render_scalar
    zext.b	a0, s6
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    srli	t0, s9, 8
    srli	t1, s9, 16
    srli	t2, s9, 24
    srli	t3, s9, 32
    srli	t4, s9, 40
    srli	t5, s9, 48
    srli	t6, s9, 56
    sb	t3, 4(s0)
    sb	t4, 5(s0)
    sb	t5, 6(s0)
    sb	t6, 7(s0)
    sb	s9, 0(s0)
    sb	t0, 1(s0)
    sb	t1, 2(s0)
    sb	t2, 3(s0)
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s4, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    srli	a2, s8, 8
    srli	a3, s8, 16
    srli	a4, s8, 24
    srli	a1, s8, 32
    srli	a5, s8, 40
    srli	a6, s8, 48
    srli	a7, s8, 56
    sb	a1, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    li	a1, 4
    sb	s8, 16(s0)
    sb	a2, 17(s0)
    sb	a3, 18(s0)
    sb	a4, 19(s0)
    bne	a0, a1, .LBB5_41
# %bb.39:                               # %bb.compare
    beq	s2, a1, .LBB5_44
# %bb.40:                               # %bb.compare
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(sse_f64)
    ld	a3, %pcrel_lo(.Lpcrel_hi46)(a0)
    j	.LBB5_45
.LBB5_41:                               # %next.515
    li	a1, 1
    bne	a0, a1, .LBB5_46
# %bb.42:                               # %bb.move
    li	a0, 4
    beq	s2, a0, .LBB5_48
# %bb.43:                               # %bb.move
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(sse_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi49)(a0)
    j	.LBB5_49
.LBB5_44:
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(sse_f32)
    ld	a3, %pcrel_lo(.Lpcrel_hi45)(a0)
.LBB5_45:                               # %bb.compare
    ld	s2, 0(sp)                       # 8-byte Folded Reload
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(sse_flag_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    li	a0, 1
    sb	a0, 0(s2)
    j	.LBB5_34
.LBB5_46:                               # %next.519
    li	a1, 2
    beq	a0, a1, .LBB5_50
# %bb.47:                               # %next.519
.Lpcrel_hi42:
    auipc	a0, %got_pcrel_hi(sse_unary)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a0)
    j	.LBB5_51
.LBB5_48:
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(sse_move_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi48)(a0)
.LBB5_49:                               # %bb.move
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    j	.LBB5_55
.LBB5_50:
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(sse_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a0)
.LBB5_51:                               # %next.519
    li	a0, 4
    beq	s2, a0, .LBB5_53
# %bb.52:                               # %next.519
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(sse_f64)
    ld	a3, %pcrel_lo(.Lpcrel_hi44)(a0)
    j	.LBB5_54
.LBB5_53:
.Lpcrel_hi43:
    auipc	a0, %got_pcrel_hi(sse_f32)
    ld	a3, %pcrel_lo(.Lpcrel_hi43)(a0)
.LBB5_54:                               # %next.519
    mv	a0, s1
    mv	a2, s0
.LBB5_55:                               # %bb.alias
    call	asmx_render
    li	a1, 5
    bne	s2, a1, .LBB5_58
# %bb.56:                               # %bb.clear_upper
.Lpcrel_hi50:
    auipc	a1, %got_pcrel_hi(sse_split_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a1)
    mv	a2, s0
    mv	a3, s3
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    bnez	s7, .LBB5_34
# %bb.57:                               # %next.591
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(sse_clear_high)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
    mv	a0, a2
    j	.LBB5_60
.LBB5_58:                               # %bb.clear_upper.thread
    mv	a1, a0
    li	a0, 1
    bnez	s7, .LBB5_34
# %bb.59:                               # %next.601
.Lpcrel_hi52:
    auipc	a0, %got_pcrel_hi(sse_clear_high)
    ld	a2, %pcrel_lo(.Lpcrel_hi52)(a0)
    mv	a0, a1
    mv	a1, a2
    mv	a2, s0
    mv	a3, s3
    call	asmx_render
.Lpcrel_hi53:
    auipc	a1, %got_pcrel_hi(sse_clear_mid)
    ld	a1, %pcrel_lo(.Lpcrel_hi53)(a1)
.LBB5_60:                               # %common.ret
    mv	a2, s0
    mv	a3, s3
    j	.LBB5_63
.LBB5_61:                               # %next.655
.Lpcrel_hi56:
    auipc	a2, %got_pcrel_hi(sse_register_roots)
    ld	a3, %pcrel_lo(.Lpcrel_hi56)(a2)
    slli	s2, s2, 2
    add	a1, a1, s2
    add	a3, a3, a1
.Lpcrel_hi57:
    auipc	a1, %got_pcrel_hi(sse_join_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a1)
    mv	a2, s0
    call	asmx_render
.Lpcrel_hi58:
    auipc	a1, %got_pcrel_hi(sse_width64)
    ld	a3, %pcrel_lo(.Lpcrel_hi58)(a1)
.LBB5_62:                               # %bb.store_value
    srli	a1, s1, 8
    srli	a2, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s1, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a4, 11(s0)
.Lpcrel_hi59:
    auipc	a1, %got_pcrel_hi(sse_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a1)
    mv	a2, s0
.LBB5_63:                               # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB5_34
.Lfunc_end5:
    .size	asmx_lower_x86_float, .Lfunc_end5-asmx_lower_x86_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_float_condition        # -- Begin function asmx_x86_float_condition
    .p2align	1
    .type	asmx_x86_float_condition,@function
asmx_x86_float_condition:               # @asmx_x86_float_condition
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
    mv	a3, a2
    mv	s0, a1
    mv	s1, a0
.Lpcrel_hi61:
    auipc	a0, %got_pcrel_hi(sse_branch_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi61)(a0)
    li	a2, 6
    mv	a0, a3
    call	asmx_x86_find
    beqz	a0, .LBB6_2
# %bb.1:                                # %next.721
    lbu	a0, 5(a0)
.Lpcrel_hi62:
    auipc	a1, %got_pcrel_hi(sse_branch_inputs)
    ld	a1, %pcrel_lo(.Lpcrel_hi62)(a1)
    slli	a2, a0, 3
    andi	a2, a2, 2032
    add	a1, a1, a2
    andi	a0, a0, 1
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	a0, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	a1, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
.Lpcrel_hi63:
    auipc	a0, %got_pcrel_hi(sse_condition)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.LBB6_2:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end6:
    .size	asmx_x86_float_condition, .Lfunc_end6-asmx_x86_float_condition
    .cfi_endproc
                                        # -- End function
    .type	sse_register_names,@object      # @sse_register_names
    .section	.rodata,"a",@progbits
    .globl	sse_register_names
sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"
    .size	sse_register_names, 384

    .type	sse_operations,@object          # @sse_operations
    .globl	sse_operations
sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"
    .size	sse_operations, 281

    .type	sse_f32,@object                 # @sse_f32
    .globl	sse_f32
sse_f32:
    .asciz	".f32"
    .size	sse_f32, 5

    .type	sse_f64,@object                 # @sse_f64
    .globl	sse_f64
sse_f64:
    .asciz	".f64"
    .size	sse_f64, 5

    .type	sse_binary,@object              # @sse_binary
    .globl	sse_binary
sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"
    .size	sse_binary, 21

    .type	sse_unary,@object               # @sse_unary
    .globl	sse_unary
sse_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	sse_unary, 17

    .type	sse_move,@object                # @sse_move
    .globl	sse_move
sse_move:
    .asciz	"    mov #b, #c\n"
    .size	sse_move, 16

    .type	sse_move_word,@object           # @sse_move_word
    .globl	sse_move_word
sse_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	sse_move_word, 18

    .type	sse_join_low,@object            # @sse_join_low
    .globl	sse_join_low
sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"
    .size	sse_join_low, 55

    .type	sse_split_low,@object           # @sse_split_low
    .globl	sse_split_low
sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"
    .size	sse_split_low, 52

    .type	sse_join_vector,@object         # @sse_join_vector
    .globl	sse_join_vector
sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"
    .size	sse_join_vector, 79

    .type	sse_split_vector,@object        # @sse_split_vector
    .globl	sse_split_vector
sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"
    .size	sse_split_vector, 68

    .type	sse_clear_high,@object          # @sse_clear_high
    .globl	sse_clear_high
sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	sse_clear_high, 26

    .type	sse_clear_mid,@object           # @sse_clear_mid
    .globl	sse_clear_mid
sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"
    .size	sse_clear_mid, 19

    .type	sse_load,@object                # @sse_load
    .globl	sse_load
sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"
    .size	sse_load, 37

    .type	sse_store,@object               # @sse_store
    .globl	sse_store
sse_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	sse_store, 24

    .type	sse_temp,@object                # @sse_temp
    .globl	sse_temp
sse_temp:
    .asciz	"__asmx_sse_input"
    .size	sse_temp, 17

    .type	sse_width32,@object             # @sse_width32
    .globl	sse_width32
sse_width32:
    .asciz	"32"
    .size	sse_width32, 3

    .type	sse_width64,@object             # @sse_width64
    .globl	sse_width64
sse_width64:
    .asciz	"64"
    .size	sse_width64, 3

    .type	sse_conversions,@object         # @sse_conversions
    .globl	sse_conversions
sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"
    .size	sse_conversions, 169

    .type	sse_sign_input,@object          # @sse_sign_input
    .globl	sse_sign_input
sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"
    .size	sse_sign_input, 34

    .type	sse_signed_input,@object        # @sse_signed_input
    .globl	sse_signed_input
sse_signed_input:
    .asciz	"__asmx_sse_signed"
    .size	sse_signed_input, 18

    .type	sse_truncate_integer,@object    # @sse_truncate_integer
    .globl	sse_truncate_integer
sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"
    .size	sse_truncate_integer, 153

    .type	sse_truncate_word,@object       # @sse_truncate_word
    .globl	sse_truncate_word
sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"
    .size	sse_truncate_word, 147

    .type	sse_f32_i32_limit,@object       # @sse_f32_i32_limit
    .globl	sse_f32_i32_limit
sse_f32_i32_limit:
    .asciz	"0x4f000000"
    .size	sse_f32_i32_limit, 11

    .type	sse_f32_i64_limit,@object       # @sse_f32_i64_limit
    .globl	sse_f32_i64_limit
sse_f32_i64_limit:
    .asciz	"0x5f000000"
    .size	sse_f32_i64_limit, 11

    .type	sse_f64_i32_limit,@object       # @sse_f64_i32_limit
    .globl	sse_f64_i32_limit
sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"
    .size	sse_f64_i32_limit, 19

    .type	sse_f64_i64_limit,@object       # @sse_f64_i64_limit
    .globl	sse_f64_i64_limit
sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"
    .size	sse_f64_i64_limit, 19

    .type	sse_integer_to_float,@object    # @sse_integer_to_float
    .globl	sse_integer_to_float
sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"
    .size	sse_integer_to_float, 21

    .type	sse_compare_codes,@object       # @sse_compare_codes
    .globl	sse_compare_codes
sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"
    .size	sse_compare_codes, 81

    .type	sse_flag_text,@object           # @sse_flag_text
    .globl	sse_flag_text
sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"
    .size	sse_flag_text, 248

    .type	sse_branch_codes,@object        # @sse_branch_codes
    .globl	sse_branch_codes
sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"
    .size	sse_branch_codes, 181

    .type	sse_branch_inputs,@object       # @sse_branch_inputs
    .globl	sse_branch_inputs
sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	sse_branch_inputs, 80

    .type	sse_condition,@object           # @sse_condition
    .globl	sse_condition
sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"
    .size	sse_condition, 28

    .type	sse_register_roots,@object      # @sse_register_roots
    .globl	sse_register_roots
sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"
    .size	sse_register_roots, 96

    .section	".note.GNU-stack","",@progbits
