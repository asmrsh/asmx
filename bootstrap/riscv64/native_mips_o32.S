    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	o32_register                    # -- Begin function o32_register
    .p2align	1
    .type	o32_register,@function
o32_register:                           # @o32_register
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
    lbu	a2, 0(a0)
    li	a3, 36
    bne	a2, a3, .LBB0_5
# %bb.1:                                # %next.7
    mv	s2, a1
    addi	s1, a0, 1
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s1
    call	asmx_streq
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s0, %pcrel_lo(.Lpcrel_hi1)(a1)
    bnez	a0, .LBB0_6
# %bb.2:                                # %next.17
    mv	a0, s1
    mv	a1, s2
    call	asmx_literal
    beqz	a0, .LBB0_7
# %bb.3:                                # %next.24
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
    or	s2, a2, a0
    beqz	s2, .LBB0_6
# %bb.4:                                # %next.28
    andi	a0, s2, -2
    addi	a1, s2, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB0_11
.LBB0_5:
    li	s0, 0
.LBB0_6:                                # %common.ret
    mv	a0, s0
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
.LBB0_7:                                # %next.47.preheader
    .cfi_restore_state
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s0, %pcrel_lo(.Lpcrel_hi2)(a0)
    addi	s0, s0, 8
    li	s2, 2
    li	s3, 26
    j	.LBB0_9
.LBB0_8:                                # %bb.advance
                                        #   in Loop: Header=BB0_9 Depth=1
    addi	s2, s2, 1
    addi	s0, s0, 4
    beq	s2, s3, .LBB0_5
.LBB0_9:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s0)
    beqz	a0, .LBB0_8
# %bb.10:                               # %next.51
                                        #   in Loop: Header=BB0_9 Depth=1
    mv	a0, s1
    mv	a1, s0
    call	asmx_streq
    beqz	a0, .LBB0_8
.LBB0_11:                               # %bb.found
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s0, %pcrel_lo(.Lpcrel_hi3)(a0)
    slli	s2, s2, 2
    add	s0, s0, s2
    j	.LBB0_6
.Lfunc_end0:
    .size	o32_register, .Lfunc_end0-o32_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_mips_o32_pointer_mask      # -- Begin function asmx_mips_o32_pointer_mask
    .p2align	1
    .type	asmx_mips_o32_pointer_mask,@function
asmx_mips_o32_pointer_mask:             # @asmx_mips_o32_pointer_mask
# %bb.0:                                # %entry
    beqz	a0, .LBB1_5
# %bb.1:                                # %next.77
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
    beqz	a2, .LBB1_5
# %bb.2:                                # %next.84.lr.ph
    li	a1, 0
    li	a3, 0
.LBB1_3:                                # %next.84
                                        # =>This Inner Loop Header: Depth=1
    add	a4, a0, a3
    lbu	a4, 24(a4)
    addi	a4, a4, -3
    seqz	a4, a4
    sll	a4, a4, a3
    addi	a3, a3, 1
    or	a1, a1, a4
    bne	a2, a3, .LBB1_3
# %bb.4:                                # %bb.done
    mv	a0, a1
    ret
.LBB1_5:
    li	a0, 0
    ret
.Lfunc_end1:
    .size	asmx_mips_o32_pointer_mask, .Lfunc_end1-asmx_mips_o32_pointer_mask
                                        # -- End function
    .globl	o32_scalar_register             # -- Begin function o32_scalar_register
    .p2align	1
    .type	o32_scalar_register,@function
o32_scalar_register:                    # @o32_scalar_register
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
    mv	s0, a2
    lbu	a2, 0(a0)
    li	a3, 36
    bne	a2, a3, .LBB2_12
# %bb.1:                                # %next.7.i
    mv	s3, a1
    addi	s2, a0, 1
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s2
    call	asmx_streq
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s1, %pcrel_lo(.Lpcrel_hi5)(a1)
    beqz	a0, .LBB2_4
.LBB2_2:                                # %next.111
    lbu	a0, 1(s1)
    addi	a0, a0, -52
    li	a1, 3
    bltu	a1, a0, .LBB2_13
# %bb.3:                                # %next.119
    srl	a0, s0, a0
    andi	a0, a0, 1
    bnez	a0, .LBB2_12
    j	.LBB2_13
.LBB2_4:                                # %next.17.i
    mv	a0, s2
    mv	a1, s3
    call	asmx_literal
    beqz	a0, .LBB2_7
# %bb.5:                                # %next.24.i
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
    or	s3, a2, a0
    beqz	s3, .LBB2_2
# %bb.6:                                # %next.28.i
    andi	a0, s3, -2
    addi	a1, s3, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB2_11
    j	.LBB2_12
.LBB2_7:                                # %next.47.i.preheader
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s1, %pcrel_lo(.Lpcrel_hi6)(a0)
    addi	s1, s1, 8
    li	s3, 2
    li	s4, 26
    j	.LBB2_9
.LBB2_8:                                # %bb.advance.i
                                        #   in Loop: Header=BB2_9 Depth=1
    addi	s3, s3, 1
    addi	s1, s1, 4
    beq	s3, s4, .LBB2_12
.LBB2_9:                                # %next.47.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s1)
    beqz	a0, .LBB2_8
# %bb.10:                               # %next.51.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a0, s2
    mv	a1, s1
    call	asmx_streq
    beqz	a0, .LBB2_8
.LBB2_11:                               # %o32_register.exit
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s1, %pcrel_lo(.Lpcrel_hi7)(a0)
    slli	s3, s3, 2
    add	s1, s1, s3
    bnez	s1, .LBB2_2
.LBB2_12:                               # %bb.invalid
    li	s1, 0
.LBB2_13:                               # %common.ret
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
.Lfunc_end2:
    .size	o32_scalar_register, .Lfunc_end2-o32_scalar_register
    .cfi_endproc
                                        # -- End function
    .globl	o32_memory                      # -- Begin function o32_memory
    .p2align	1
    .type	o32_memory,@function
o32_memory:                             # @o32_memory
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
    mv	s2, a2
    mv	s0, a1
    andi	a1, a3, -2
    li	a2, 6
    bne	a1, a2, .LBB3_28
# %bb.1:                                # %next.144
    mv	s4, a4
    mv	s3, a3
    mv	s8, a5
    mv	s9, a0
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
    or	a0, a0, a2
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(o32_memory_codes)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    li	a2, 6
    call	asmx_x86_find
    beqz	a0, .LBB3_29
# %bb.2:                                # %next.155
    lbu	a1, 9(s2)
    lbu	a2, 8(s2)
    lbu	a3, 13(s2)
    lbu	a4, 14(s2)
    lbu	a5, 15(s2)
    lbu	a6, 12(s2)
    lbu	a7, 10(s2)
    lbu	t0, 11(s2)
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
    lbu	a1, 0(s5)
    li	a2, 36
    bne	a1, a2, .LBB3_28
# %bb.3:                                # %next.7.i.i
    lbu	s6, 4(a0)
    lbu	s7, 5(a0)
    addi	s5, s5, 1
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s5
    call	asmx_streq
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s1, %pcrel_lo(.Lpcrel_hi10)(a1)
    beqz	a0, .LBB3_11
.LBB3_4:                                # %next.111.i
    lbu	a0, 1(s1)
    addi	a0, a0, -52
    li	a1, 3
    bltu	a1, a0, .LBB3_6
# %bb.5:                                # %next.119.i
    srl	a0, s4, a0
    andi	a0, a0, 1
    bnez	a0, .LBB3_28
.LBB3_6:                                # %next.176
    lbu	a0, 0(s1)
    li	a1, 48
    andi	s5, s7, 2
    bne	a0, a1, .LBB3_8
# %bb.7:                                # %next.176
    beqz	s5, .LBB3_28
.LBB3_8:                                # %next.187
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
    bne	a0, a1, .LBB3_28
# %bb.9:                                # %next.195
    li	a0, 6
    beq	s3, a0, .LBB3_19
# %bb.10:                               # %next.195
    li	a0, 32
    j	.LBB3_20
.LBB3_11:                               # %next.17.i.i
    mv	a0, s5
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB3_14
# %bb.12:                               # %next.24.i.i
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
    or	s10, a2, a0
    beqz	s10, .LBB3_4
# %bb.13:                               # %next.28.i.i
    andi	a0, s10, -2
    addi	a1, s10, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB3_18
    j	.LBB3_29
.LBB3_14:                               # %next.47.i.i.preheader
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s1, %pcrel_lo(.Lpcrel_hi11)(a0)
    addi	s1, s1, 8
    li	s10, 2
    li	s11, 26
    j	.LBB3_16
.LBB3_15:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB3_16 Depth=1
    li	a0, 0
    addi	s10, s10, 1
    addi	s1, s1, 4
    beq	s10, s11, .LBB3_29
.LBB3_16:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s1)
    beqz	a0, .LBB3_15
# %bb.17:                               # %next.51.i.i
                                        #   in Loop: Header=BB3_16 Depth=1
    mv	a0, s5
    mv	a1, s1
    call	asmx_streq
    beqz	a0, .LBB3_15
.LBB3_18:                               # %o32_register.exit.i
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s1, %pcrel_lo(.Lpcrel_hi12)(a0)
    slli	s10, s10, 2
    add	s1, s1, s10
    bnez	s1, .LBB3_4
    j	.LBB3_28
.LBB3_19:
    li	a0, 24
.LBB3_20:                               # %next.195
    add	a0, a0, s2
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
    li	a2, 40
    bne	a1, a2, .LBB3_28
# %bb.21:                               # %next.206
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
    li	a2, 41
    bne	a1, a2, .LBB3_28
# %bb.22:                               # %next.217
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
    mv	a1, s0
    call	o32_register
    beqz	a0, .LBB3_29
# %bb.23:                               # %next.229
    mv	s4, a0
    li	a0, 6
    bne	s3, a0, .LBB3_25
# %bb.24:
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(o32_zero_value)
    ld	s3, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s9
    j	.LBB3_26
.LBB3_25:                               # %next.232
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
    or	s3, a2, a0
    mv	a0, s3
    mv	a1, s0
    call	asmx_literal
    mv	a1, a0
    mv	a0, s9
    beqz	a1, .LBB3_28
.LBB3_26:                               # %bb.endian
    seqz	a1, s6
    addi	a1, a1, -1
    and	a2, s8, a1
    li	a3, 1
    srli	a1, s7, 1
    andi	s8, a2, 1
    beq	s6, a3, .LBB3_30
# %bb.27:                               # %bb.endian
    li	s2, 32
    j	.LBB3_31
.LBB3_28:
    li	a0, 0
.LBB3_29:                               # %common.ret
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
.LBB3_30:
    .cfi_restore_state
    li	s2, 16
.LBB3_31:                               # %bb.endian
    and	a1, a1, s8
    beqz	a1, .LBB3_33
# %bb.32:                               # %next.255
    mv	a1, s0
    mv	a2, s1
    mv	a3, s2
    call	asmx_native_byte_swap
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(o32_memory_bytes)
    ld	s1, %pcrel_lo(.Lpcrel_hi14)(a1)
.LBB3_33:                               # %bb.access
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(o32_memory_widths)
    ld	a3, %pcrel_lo(.Lpcrel_hi15)(a1)
    slli	a1, s6, 1
    add	a1, a1, s6
    add	a3, a3, a1
    beqz	s5, .LBB3_35
# %bb.34:                               # %bb.access
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(o32_memory_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB3_36
.LBB3_35:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(o32_memory_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB3_36:                               # %bb.access
    srli	a2, s1, 8
    srli	a4, s1, 16
    srli	a5, s1, 24
    srli	a6, s1, 32
    srli	a7, s1, 40
    srli	t0, s1, 48
    srli	t1, s1, 56
    sb	a6, 12(s0)
    sb	a7, 13(s0)
    sb	t0, 14(s0)
    sb	t1, 15(s0)
    sb	s1, 8(s0)
    sb	a2, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
    srli	a2, s4, 8
    srli	a4, s4, 16
    srli	a5, s4, 24
    srli	a6, s4, 32
    srli	a7, s4, 40
    srli	t0, s4, 48
    srli	t1, s4, 56
    sb	a6, 20(s0)
    sb	a7, 21(s0)
    sb	t0, 22(s0)
    sb	t1, 23(s0)
    sb	s4, 16(s0)
    sb	a2, 17(s0)
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    srli	a2, s3, 8
    srli	a4, s3, 16
    srli	a5, s3, 24
    srli	a6, s3, 32
    srli	a7, s3, 40
    srli	t0, s3, 48
    srli	t1, s3, 56
    sb	a6, 28(s0)
    sb	a7, 29(s0)
    sb	t0, 30(s0)
    sb	t1, 31(s0)
    sb	s3, 24(s0)
    sb	a2, 25(s0)
    sb	a4, 26(s0)
    sb	a5, 27(s0)
    mv	a2, s0
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    bnez	s5, .LBB3_29
# %bb.37:                               # %next.297
    andi	s3, s7, 1
    beqz	s8, .LBB3_39
# %bb.38:                               # %next.299
    mv	a0, a2
    mv	a1, s0
    mv	a2, s1
    mv	a3, s2
    call	asmx_native_byte_swap
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(o32_swapped_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    mv	a2, a0
    li	a0, 1
.LBB3_39:                               # %bb.signed_load
    beqz	s3, .LBB3_29
# %bb.40:                               # %next.320
    li	a0, 1
    beq	s6, a0, .LBB3_42
# %bb.41:                               # %next.320
    li	a0, 24
    j	.LBB3_43
.LBB3_42:
    li	a0, 16
.LBB3_43:                               # %next.320
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	a0, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(o32_sign_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    li	a0, 1
    j	.LBB3_29
.Lfunc_end3:
    .size	o32_memory, .Lfunc_end3-o32_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_mips_o32_reorder           # -- Begin function asmx_mips_o32_reorder
    .p2align	1
    .type	asmx_mips_o32_reorder,@function
asmx_mips_o32_reorder:                  # @asmx_mips_o32_reorder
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
    mv	s0, a2
    li	a2, 2
    bne	a1, a2, .LBB4_8
# %bb.1:                                # %next.344
    mv	s1, a0
    lbu	a0, 1(a0)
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
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(o32_set)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_8
# %bb.2:                                # %next.354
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
    or	s1, a2, a0
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(o32_noreorder)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB4_4
# %bb.3:
    li	s0, 1
    j	.LBB4_8
.LBB4_4:                                # %next.364
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(o32_reorder)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, s1
    call	asmx_streq
    bnez	a0, .LBB4_7
# %bb.5:                                # %next.372
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(o32_push)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a0)
    mv	a0, s1
    call	asmx_streq
    bnez	a0, .LBB4_7
# %bb.6:                                # %next.380
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(o32_pop)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB4_8
.LBB4_7:                                # %bb.unknown_order
    li	s0, 0
.LBB4_8:                                # %common.ret
    mv	a0, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	asmx_mips_o32_reorder, .Lfunc_end4-asmx_mips_o32_reorder
    .cfi_endproc
                                        # -- End function
    .globl	o32_trap                        # -- Begin function o32_trap
    .p2align	1
    .type	o32_trap,@function
o32_trap:                               # @o32_trap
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
    mv	s3, a2
    mv	s0, a1
    ori	a1, a3, 2
    li	a2, 6
    bne	a1, a2, .LBB5_29
# %bb.1:                                # %next.406
    mv	s2, a4
    mv	s4, a3
    mv	s1, a0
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
    or	a0, a0, a2
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(o32_traps)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    li	a2, 17
    call	asmx_x86_find
    beqz	a0, .LBB5_30
# %bb.2:                                # %next.417
    lbu	s6, 16(a0)
    li	a1, 6
    andi	s8, s6, 2
    bne	s4, a1, .LBB5_6
# %bb.3:                                # %next.425
    bnez	s8, .LBB5_29
# %bb.4:                                # %next.427
    lbu	a1, 33(s3)
    lbu	a2, 32(s3)
    lbu	a3, 37(s3)
    lbu	a4, 38(s3)
    lbu	a5, 39(s3)
    lbu	a6, 36(s3)
    lbu	a7, 34(s3)
    lbu	t0, 35(s3)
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
    bne	a1, a2, .LBB5_29
# %bb.5:                                # %next.435
    lbu	a1, 41(s3)
    lbu	a2, 40(s3)
    lbu	a3, 45(s3)
    lbu	a4, 46(s3)
    lbu	a5, 47(s3)
    lbu	a6, 44(s3)
    lbu	a7, 42(s3)
    lbu	t0, 43(s3)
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
    mv	s4, a0
    mv	a0, a1
    mv	a1, s0
    call	asmx_literal
    mv	a1, a0
    mv	a0, s4
    beqz	a1, .LBB5_29
.LBB5_6:                                # %bb.operands
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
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
    bne	a1, a2, .LBB5_29
# %bb.7:                                # %next.452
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
    or	s4, a2, a1
    lbu	a1, 0(s4)
    li	a2, 36
    bne	a1, a2, .LBB5_29
# %bb.8:                                # %next.7.i.i
    mv	s7, a0
    addi	s4, s4, 1
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s4
    call	asmx_streq
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s5, %pcrel_lo(.Lpcrel_hi27)(a1)
    beqz	a0, .LBB5_16
.LBB5_9:                                # %next.111.i
    lbu	a0, 1(s5)
    addi	a0, a0, -52
    li	a1, 3
    bltu	a1, a0, .LBB5_11
# %bb.10:                               # %next.119.i
    srl	a0, s2, a0
    andi	a0, a0, 1
    bnez	a0, .LBB5_29
.LBB5_11:                               # %next.463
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
    bnez	s8, .LBB5_19
# %bb.12:                               # %next.467
    lbu	a1, 0(a0)
    li	a2, 36
    bne	a1, a2, .LBB5_29
# %bb.13:                               # %next.7.i.i68
    addi	s3, a0, 1
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a0)
    mv	a0, s3
    call	asmx_streq
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s4, %pcrel_lo(.Lpcrel_hi31)(a1)
    beqz	a0, .LBB5_31
.LBB5_14:                               # %next.111.i72
    lbu	a0, 1(s4)
    addi	a0, a0, -52
    li	a1, 3
    bltu	a1, a0, .LBB5_21
# %bb.15:                               # %next.119.i81
    srl	a0, s2, a0
    andi	a0, a0, 1
    bnez	a0, .LBB5_29
    j	.LBB5_21
.LBB5_16:                               # %next.17.i.i
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_24
# %bb.17:                               # %next.24.i.i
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
    or	s9, a2, a0
    beqz	s9, .LBB5_9
# %bb.18:                               # %next.28.i.i
    andi	a0, s9, -2
    addi	a1, s9, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB5_28
    j	.LBB5_30
.LBB5_19:                               # %bb.constant
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_30
# %bb.20:                               # %next.483
    lbu	a0, 0(s0)
    lbu	a1, 1(s0)
    slli	a0, a0, 48
    slli	a1, a1, 56
    or	a0, a0, a1
    srai	a0, a0, 48
    srli	a1, a0, 16
    srli	a2, a0, 24
    srli	a3, a0, 32
    srli	a4, a0, 40
    srli	a5, a0, 48
    srli	a0, a0, 56
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a0, 7(s0)
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(o32_narrow_immediate)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(o32_immediate)
    ld	s4, %pcrel_lo(.Lpcrel_hi35)(a1)
    mv	s1, a0
.LBB5_21:                               # %bb.operands_ready
    andi	a0, s6, 1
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
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	s4, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
    beqz	a0, .LBB5_23
# %bb.22:                               # %next.510
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(o32_sign_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi37:
    auipc	a1, %got_pcrel_hi(o32_sign_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	s1, a0
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(o32_left)
    ld	a0, %pcrel_lo(.Lpcrel_hi38)(a0)
.Lpcrel_hi39:
    auipc	a1, %got_pcrel_hi(o32_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi39)(a1)
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 20(s0)
    sb	a6, 21(s0)
    sb	a7, 22(s0)
    sb	t0, 23(s0)
    sb	a0, 16(s0)
    sb	a2, 17(s0)
    sb	a3, 18(s0)
    sb	a4, 19(s0)
    srli	a0, a1, 8
    srli	a2, a1, 16
    srli	a3, a1, 24
    srli	a4, a1, 32
    srli	a5, a1, 40
    srli	a6, a1, 48
    srli	a7, a1, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    sb	a1, 24(s0)
    sb	a0, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
.LBB5_23:                               # %bb.condition
    addi	s7, s7, 8
    srli	a0, s7, 8
    srli	a1, s7, 16
    srli	a2, s7, 24
    srli	a3, s7, 32
    srli	a4, s7, 40
    srli	a5, s7, 48
    srli	a6, s7, 56
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s7, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(o32_conditional_trap)
    ld	a1, %pcrel_lo(.Lpcrel_hi40)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB5_30
.LBB5_24:                               # %next.47.i.i.preheader
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s5, %pcrel_lo(.Lpcrel_hi28)(a0)
    addi	s5, s5, 8
    li	s9, 2
    li	s10, 26
    j	.LBB5_26
.LBB5_25:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB5_26 Depth=1
    li	a0, 0
    addi	s9, s9, 1
    addi	s5, s5, 4
    beq	s9, s10, .LBB5_30
.LBB5_26:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s5)
    beqz	a0, .LBB5_25
# %bb.27:                               # %next.51.i.i
                                        #   in Loop: Header=BB5_26 Depth=1
    mv	a0, s4
    mv	a1, s5
    call	asmx_streq
    beqz	a0, .LBB5_25
.LBB5_28:                               # %o32_register.exit.i
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s5, %pcrel_lo(.Lpcrel_hi29)(a0)
    slli	s9, s9, 2
    add	s5, s5, s9
    bnez	s5, .LBB5_9
.LBB5_29:
    li	a0, 0
.LBB5_30:                               # %common.ret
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
.LBB5_31:                               # %next.17.i.i83
    .cfi_restore_state
    mv	a0, s3
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_34
# %bb.32:                               # %next.24.i.i86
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
    or	s8, a2, a0
    beqz	s8, .LBB5_14
# %bb.33:                               # %next.28.i.i90
    andi	a0, s8, -2
    addi	a1, s8, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    beqz	a0, .LBB5_30
    j	.LBB5_38
.LBB5_34:                               # %next.47.i.i100.preheader
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s4, %pcrel_lo(.Lpcrel_hi32)(a0)
    addi	s4, s4, 8
    li	s8, 2
    li	s9, 26
    j	.LBB5_36
.LBB5_35:                               # %bb.advance.i.i110
                                        #   in Loop: Header=BB5_36 Depth=1
    li	a0, 0
    addi	s8, s8, 1
    addi	s4, s4, 4
    beq	s8, s9, .LBB5_30
.LBB5_36:                               # %next.47.i.i100
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s4)
    beqz	a0, .LBB5_35
# %bb.37:                               # %next.51.i.i107
                                        #   in Loop: Header=BB5_36 Depth=1
    mv	a0, s3
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB5_35
.LBB5_38:                               # %o32_register.exit.i95
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s4, %pcrel_lo(.Lpcrel_hi33)(a0)
    slli	s8, s8, 2
    add	s4, s4, s8
    bnez	s4, .LBB5_14
    j	.LBB5_29
.Lfunc_end5:
    .size	o32_trap, .Lfunc_end5-o32_trap
    .cfi_endproc
                                        # -- End function
    .globl	o32_branches                    # -- Begin function o32_branches
    .p2align	1
    .type	o32_branches,@function
o32_branches:                           # @o32_branches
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
    mv	s3, a5
    mv	s0, a4
    mv	s6, a3
    mv	s5, a2
    mv	s1, a1
    mv	s2, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a3, 3(s5)
    slli	a0, a0, 8
    lbu	a4, 5(s5)
    lbu	a5, 6(s5)
    lbu	a6, 7(s5)
    lbu	a7, 4(s5)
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
    bne	s6, a2, .LBB6_4
# %bb.1:                                # %bb.unconditional
.Lpcrel_hi58:
    auipc	a0, %got_pcrel_hi(o32_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi58)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB6_46
# %bb.2:                                # %next.676
    lbu	a0, 9(s5)
    lbu	a1, 13(s5)
    lbu	a2, 8(s5)
    lbu	a3, 10(s5)
    lbu	a4, 12(s5)
    lbu	a5, 14(s5)
    lbu	a6, 15(s5)
    lbu	a7, 11(s5)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi59:
    auipc	a4, %got_pcrel_hi(o32_branch_jump)
    slli	a7, a7, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi59)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    sb	zero, 0(s2)
    call	asmx_native_label
    beqz	a0, .LBB6_46
.LBB6_3:                                # %next.686
    mv	a3, a0
    mv	a0, s0
    mv	a1, s3
    mv	a2, s1
    call	asmx_render
    li	a0, 3
    j	.LBB6_46
.LBB6_4:                                # %next.564
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(o32_ne)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	s4, a0
    bnez	a0, .LBB6_6
# %bb.5:                                # %next.572
.Lpcrel_hi42:
    auipc	a0, %got_pcrel_hi(o32_eq)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB6_12
.LBB6_6:                                # %bb.two_registers
    li	a0, 6
    bne	s6, a0, .LBB6_45
# %bb.7:                                # %next.607
    lbu	a0, 33(s5)
    lbu	a1, 32(s5)
    lbu	a2, 37(s5)
    lbu	a3, 38(s5)
    lbu	a4, 39(s5)
    lbu	a5, 36(s5)
    lbu	a6, 34(s5)
    lbu	a7, 35(s5)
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
    bne	a0, a1, .LBB6_45
# %bb.8:                                # %next.615
    lbu	a0, 25(s5)
    lbu	a1, 24(s5)
    lbu	a2, 29(s5)
    lbu	a3, 30(s5)
    lbu	a4, 31(s5)
    lbu	a5, 28(s5)
    lbu	a6, 26(s5)
    lbu	a7, 27(s5)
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
    lbu	a0, 0(s6)
    li	a1, 36
    bne	a0, a1, .LBB6_45
# %bb.9:                                # %next.7.i.i
    addi	s6, s6, 1
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a0, s6
    call	asmx_streq
.Lpcrel_hi48:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s7, %pcrel_lo(.Lpcrel_hi48)(a1)
    beqz	a0, .LBB6_26
.LBB6_10:                               # %next.111.i
    lbu	a0, 1(s7)
    addi	a1, a0, -52
    li	a2, 3
    li	a0, 40
    bltu	a2, a1, .LBB6_19
# %bb.11:                               # %next.119.i
    srl	a1, s3, a1
    andi	a1, a1, 1
    bnez	a1, .LBB6_45
    j	.LBB6_19
.LBB6_12:                               # %next.580
.Lpcrel_hi43:
    auipc	a0, %got_pcrel_hi(o32_nez)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB6_15
# %bb.13:                               # %bb.one_register
    li	a0, 4
    bne	s6, a0, .LBB6_45
# %bb.14:
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(o32_zero_value)
    ld	s7, %pcrel_lo(.Lpcrel_hi46)(a0)
    li	s4, 1
    j	.LBB6_18
.LBB6_15:                               # %next.588
    mv	s4, a0
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(o32_eqz)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	a1, a0
    li	a2, 4
    li	a0, 0
    bne	s6, a2, .LBB6_46
# %bb.16:                               # %next.588
    beqz	a1, .LBB6_46
# %bb.17:
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(o32_zero_value)
    ld	s7, %pcrel_lo(.Lpcrel_hi45)(a0)
.LBB6_18:                               # %bb.left_operand
    li	a0, 24
.LBB6_19:                               # %bb.left_operand
    lbu	a1, 17(s5)
    lbu	a2, 16(s5)
    lbu	a3, 21(s5)
    lbu	a4, 22(s5)
    lbu	a5, 23(s5)
    lbu	a6, 20(s5)
    lbu	a7, 18(s5)
    lbu	t0, 19(s5)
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
    bne	a1, a2, .LBB6_45
# %bb.20:                               # %next.636
    lbu	a1, 9(s5)
    lbu	a2, 8(s5)
    lbu	a3, 13(s5)
    lbu	a4, 14(s5)
    lbu	a5, 15(s5)
    lbu	a6, 12(s5)
    lbu	a7, 10(s5)
    lbu	t0, 11(s5)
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
    li	a3, 36
    bne	a2, a3, .LBB6_45
# %bb.21:                               # %next.7.i.i61
    add	a0, a0, s5
    lbu	s8, 0(a0)
    lbu	s11, 1(a0)
    lbu	a2, 2(a0)
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    lbu	s10, 3(a0)
    lbu	s9, 4(a0)
    lbu	a2, 5(a0)
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    lbu	a2, 6(a0)
    sd	a2, 40(sp)                      # 8-byte Folded Spill
    lbu	a0, 7(a0)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    addi	s5, a1, 1
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
    mv	a0, s5
    call	asmx_streq
.Lpcrel_hi52:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s6, %pcrel_lo(.Lpcrel_hi52)(a1)
    sd	s8, 48(sp)                      # 8-byte Folded Spill
    beqz	a0, .LBB6_34
.LBB6_22:                               # %next.111.i65
    lbu	a0, 1(s6)
    addi	a0, a0, -52
    li	a1, 3
    bltu	a1, a0, .LBB6_24
# %bb.23:                               # %next.119.i74
    srl	a0, s3, a0
    andi	a0, a0, 1
    bnez	a0, .LBB6_45
.LBB6_24:                               # %next.647
    slli	s11, s11, 8
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 16
    slli	s10, s10, 24
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    or	a1, s11, a1
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	a3, 40(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 32(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 24
    or	a2, a2, s9
    or	a3, a3, a4
    or	a0, s10, a0
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    srli	a1, s6, 8
    srli	a3, s6, 16
    srli	a4, s6, 24
    srli	a5, s6, 32
    srli	a6, s6, 40
    srli	a7, s6, 48
    srli	t0, s6, 56
    sb	a5, 4(s1)
    sb	a6, 5(s1)
    sb	a7, 6(s1)
    sb	t0, 7(s1)
    sb	s6, 0(s1)
    sb	a1, 1(s1)
    sb	a3, 2(s1)
    sb	a4, 3(s1)
    srli	a1, s7, 8
    srli	a3, s7, 16
    srli	a4, s7, 24
    srli	a5, s7, 32
    srli	a6, s7, 40
    srli	a7, s7, 48
    srli	t0, s7, 56
    sb	a5, 12(s1)
    sb	a6, 13(s1)
    sb	a7, 14(s1)
    sb	t0, 15(s1)
    sb	s7, 8(s1)
    sb	a1, 9(s1)
    sb	a3, 10(s1)
    sb	a4, 11(s1)
    beqz	s4, .LBB6_37
# %bb.25:                               # %next.647
.Lpcrel_hi56:
    auipc	a1, %got_pcrel_hi(o32_branch_ne)
    ld	a1, %pcrel_lo(.Lpcrel_hi56)(a1)
    j	.LBB6_38
.LBB6_26:                               # %next.17.i.i
    mv	a0, s6
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB6_29
# %bb.27:                               # %next.24.i.i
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
    or	s8, a2, a0
    beqz	s8, .LBB6_10
# %bb.28:                               # %next.28.i.i
    andi	a0, s8, -2
    addi	a1, s8, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB6_33
    j	.LBB6_46
.LBB6_29:                               # %next.47.i.i.preheader
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s7, %pcrel_lo(.Lpcrel_hi49)(a0)
    addi	s7, s7, 8
    li	s8, 2
    li	s9, 26
    j	.LBB6_31
.LBB6_30:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB6_31 Depth=1
    li	a0, 0
    addi	s8, s8, 1
    addi	s7, s7, 4
    beq	s8, s9, .LBB6_46
.LBB6_31:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s7)
    beqz	a0, .LBB6_30
# %bb.32:                               # %next.51.i.i
                                        #   in Loop: Header=BB6_31 Depth=1
    mv	a0, s6
    mv	a1, s7
    call	asmx_streq
    beqz	a0, .LBB6_30
.LBB6_33:                               # %o32_register.exit.i
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s7, %pcrel_lo(.Lpcrel_hi50)(a0)
    slli	s8, s8, 2
    add	s7, s7, s8
    bnez	s7, .LBB6_10
    j	.LBB6_45
.LBB6_34:                               # %next.17.i.i76
    mv	a0, s5
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB6_39
# %bb.35:                               # %next.24.i.i79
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
    or	s8, a2, a0
    beqz	s8, .LBB6_22
# %bb.36:                               # %next.28.i.i83
    andi	a0, s8, -2
    addi	a1, s8, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    beqz	a0, .LBB6_46
    j	.LBB6_44
.LBB6_37:
.Lpcrel_hi55:
    auipc	a1, %got_pcrel_hi(o32_branch_eq)
    ld	a1, %pcrel_lo(.Lpcrel_hi55)(a1)
.LBB6_38:                               # %next.647
    or	s3, a2, a0
    mv	a0, s2
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    mv	a0, s3
.Lpcrel_hi57:
    auipc	a1, %got_pcrel_hi(o32_branch_conditional)
    ld	s3, %pcrel_lo(.Lpcrel_hi57)(a1)
    call	asmx_native_label
    bnez	a0, .LBB6_3
    j	.LBB6_46
.LBB6_39:                               # %next.47.i.i93.preheader
    sd	s9, 8(sp)                       # 8-byte Folded Spill
.Lpcrel_hi53:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s6, %pcrel_lo(.Lpcrel_hi53)(a0)
    addi	s6, s6, 8
    li	s8, 2
    li	s9, 26
    j	.LBB6_41
.LBB6_40:                               # %bb.advance.i.i103
                                        #   in Loop: Header=BB6_41 Depth=1
    li	a0, 0
    addi	s8, s8, 1
    addi	s6, s6, 4
    beq	s8, s9, .LBB6_46
.LBB6_41:                               # %next.47.i.i93
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s6)
    beqz	a0, .LBB6_40
# %bb.42:                               # %next.51.i.i100
                                        #   in Loop: Header=BB6_41 Depth=1
    mv	a0, s5
    mv	a1, s6
    call	asmx_streq
    beqz	a0, .LBB6_40
# %bb.43:
    ld	s9, 8(sp)                       # 8-byte Folded Reload
.LBB6_44:                               # %o32_register.exit.i88
.Lpcrel_hi54:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s6, %pcrel_lo(.Lpcrel_hi54)(a0)
    slli	s8, s8, 2
    add	s6, s6, s8
    bnez	s6, .LBB6_22
.LBB6_45:
    li	a0, 0
.LBB6_46:                               # %common.ret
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
.Lfunc_end6:
    .size	o32_branches, .Lfunc_end6-o32_branches
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_mips_o32             # -- Begin function asmx_lower_mips_o32
    .p2align	1
    .type	asmx_lower_mips_o32,@function
asmx_lower_mips_o32:                    # @asmx_lower_mips_o32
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
    mv	s3, a6
    mv	s2, a4
    mv	s5, a3
    mv	s4, a2
    mv	s0, a1
    li	a1, 2
    mv	s1, a0
    beq	a3, a1, .LBB7_18
# %bb.1:                                # %next.709
    mv	s6, a5
    ori	a0, s5, 2
    li	a1, 6
    bne	a0, a1, .LBB7_16
# %bb.2:                                # %next.718
    lbu	a0, 1(s4)
    lbu	a1, 0(s4)
    lbu	a2, 5(s4)
    lbu	a3, 6(s4)
    lbu	a4, 7(s4)
    lbu	a5, 4(s4)
    lbu	a6, 2(s4)
    lbu	t0, 3(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a3, a3, a4
    slli	a6, a6, 16
    slli	t0, t0, 24
    or	a1, t0, a6
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
.Lpcrel_hi60:
    auipc	a1, %got_pcrel_hi(o32_operations)
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a1)
    li	a2, 17
    mv	s7, a7
    call	asmx_x86_find
    mv	a7, s7
    beqz	a0, .LBB7_16
# %bb.3:                                # %next.729
    lbu	s10, 16(a0)
    addi	s5, s5, -6
    addi	s8, s10, -4
    addi	a1, s10, -1
    zext.b	a1, a1
    sltiu	a2, s8, 6
    sltiu	a1, a1, 10
    xori	a2, a2, 1
    seqz	a3, s5
    and	a1, a1, a2
    beq	a3, a1, .LBB7_19
# %bb.4:                                # %next.752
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
    bne	a1, a2, .LBB7_19
# %bb.5:                                # %next.760
    lbu	a1, 9(s4)
    lbu	a2, 8(s4)
    lbu	a3, 13(s4)
    lbu	a4, 14(s4)
    lbu	a5, 15(s4)
    lbu	a6, 12(s4)
    lbu	a7, 10(s4)
    lbu	t0, 11(s4)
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
    lbu	a1, 0(s5)
    li	a2, 36
    bne	a1, a2, .LBB7_19
# %bb.6:                                # %next.7.i.i
    mv	s7, a0
    addi	s5, s5, 1
.Lpcrel_hi61:
    auipc	a0, %got_pcrel_hi(o32_zero_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi61)(a0)
    mv	a0, s5
    call	asmx_streq
.Lpcrel_hi62:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	s2, %pcrel_lo(.Lpcrel_hi62)(a1)
    beqz	a0, .LBB7_23
.LBB7_7:                                # %next.111.i
    lbu	a0, 1(s2)
    addi	a0, a0, -52
    li	a1, 3
    bltu	a1, a0, .LBB7_9
# %bb.8:                                # %next.119.i
    srl	a0, s3, a0
    andi	a0, a0, 1
    bnez	a0, .LBB7_19
.LBB7_9:                                # %next.771
    lbu	s9, 0(s2)
    zext.b	s6, s10
    li	a0, 10
    bltu	a0, s6, .LBB7_11
# %bb.10:                               # %next.771
    zext.b	a0, s9
    li	a1, 48
    beq	a0, a1, .LBB7_19
.LBB7_11:                               # %next.782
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
    andi	s10, s10, 254
    li	a1, 2
    or	s5, a2, a0
    bne	s10, a1, .LBB7_31
# %bb.12:                               # %bb.move_immediate
    mv	a0, s5
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB7_20
# %bb.13:                               # %next.918
    li	a0, 3
    bne	s6, a0, .LBB7_37
# %bb.14:
.Lpcrel_hi74:
    auipc	a0, %got_pcrel_hi(o32_sixteen)
    ld	s4, %pcrel_lo(.Lpcrel_hi74)(a0)
.LBB7_15:                               # %bb.binary_result
    mv	a0, s7
    j	.LBB7_35
.LBB7_16:                               # %bb.memory
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s5
    mv	a4, s3
    mv	a5, a7
    call	o32_memory
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB7_20
# %bb.17:                               # %next.1019
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s5
    mv	a4, s3
    call	o32_trap
    mv	a1, a0
    li	a0, 1
    mv	a5, s6
    bnez	a1, .LBB7_20
.LBB7_18:                               # %bb.branch
    beqz	a5, .LBB7_21
.LBB7_19:
    li	a0, 0
.LBB7_20:                               # %common.ret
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
.LBB7_21:                               # %next.1034
    .cfi_restore_state
    xori	s6, s5, 2
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s5
    mv	a4, s2
    mv	a5, s3
    call	o32_branches
    or	a1, s6, a0
    bnez	a1, .LBB7_20
# %bb.22:                               # %next.1053
    li	a3, 2
    li	a4, 14
    mv	a0, s2
    mv	a1, s0
    mv	a2, s4
    call	asmx_lower_other
    snez	a0, a0
    slli	a0, a0, 2
    j	.LBB7_20
.LBB7_23:                               # %next.17.i.i
    mv	a0, s5
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB7_26
# %bb.24:                               # %next.24.i.i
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
    or	s6, a2, a0
    beqz	s6, .LBB7_7
# %bb.25:                               # %next.28.i.i
    andi	a0, s6, -2
    addi	a1, s6, -2
    addi	a0, a0, -24
    sltiu	a1, a1, 14
    seqz	a0, a0
    or	a0, a0, a1
    bnez	a0, .LBB7_30
    j	.LBB7_20
.LBB7_26:                               # %next.47.i.i.preheader
.Lpcrel_hi63:
    auipc	a0, %got_pcrel_hi(o32_aliases)
    ld	s2, %pcrel_lo(.Lpcrel_hi63)(a0)
    addi	s2, s2, 8
    li	s6, 2
    li	s9, 26
    j	.LBB7_28
.LBB7_27:                               # %bb.advance.i.i
                                        #   in Loop: Header=BB7_28 Depth=1
    li	a0, 0
    addi	s6, s6, 1
    addi	s2, s2, 4
    beq	s6, s9, .LBB7_20
.LBB7_28:                               # %next.47.i.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s2)
    beqz	a0, .LBB7_27
# %bb.29:                               # %next.51.i.i
                                        #   in Loop: Header=BB7_28 Depth=1
    mv	a0, s5
    mv	a1, s2
    call	asmx_streq
    beqz	a0, .LBB7_27
.LBB7_30:                               # %o32_register.exit.i
.Lpcrel_hi64:
    auipc	a0, %got_pcrel_hi(o32_names)
    ld	s2, %pcrel_lo(.Lpcrel_hi64)(a0)
    slli	s6, s6, 2
    add	s2, s2, s6
    bnez	s2, .LBB7_7
    j	.LBB7_19
.LBB7_31:                               # %next.791
    mv	a0, s5
    mv	a1, s0
    mv	a2, s3
    call	o32_scalar_register
    beqz	a0, .LBB7_20
# %bb.32:                               # %next.800
    mv	s5, a0
    li	a0, 1
    beq	s6, a0, .LBB7_40
# %bb.33:                               # %next.800
    li	a1, 10
    bne	s6, a1, .LBB7_44
# %bb.34:
    mv	a0, s7
.Lpcrel_hi66:
    auipc	a1, %got_pcrel_hi(o32_zero_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi66)(a1)
    mv	s4, s5
    mv	s5, a1
.LBB7_35:                               # %bb.binary_result
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    li	a4, 10
    sb	s4, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
    bltu	a4, s6, .LBB7_38
# %bb.36:
.Lpcrel_hi75:
    auipc	a1, %got_pcrel_hi(o32_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi75)(a1)
    j	.LBB7_42
.LBB7_37:
.Lpcrel_hi73:
    auipc	a0, %got_pcrel_hi(o32_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi73)(a0)
    j	.LBB7_41
.LBB7_38:                               # %bb.overflow
    zext.b	s3, s9
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a6, s5, 56
    sb	a3, 20(s0)
    sb	a4, 21(s0)
    sb	a5, 22(s0)
    sb	a6, 23(s0)
    li	a3, 13
    sb	s5, 16(s0)
    sb	a0, 17(s0)
    sb	a1, 18(s0)
    sb	a2, 19(s0)
    beq	s6, a3, .LBB7_51
# %bb.39:                               # %bb.overflow
.Lpcrel_hi78:
    auipc	a0, %got_pcrel_hi(o32_add_overflow)
    ld	a1, %pcrel_lo(.Lpcrel_hi78)(a0)
    j	.LBB7_52
.LBB7_40:
.Lpcrel_hi65:
    auipc	a0, %got_pcrel_hi(o32_move)
    ld	a1, %pcrel_lo(.Lpcrel_hi65)(a0)
.LBB7_41:                               # %bb.render
    mv	a0, s7
.LBB7_42:                               # %bb.render
    addi	a0, a0, 8
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	a0, 0(s0)
    sb	a2, 1(s0)
    sb	a3, 2(s0)
    sb	a4, 3(s0)
    srli	a0, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s2, 8(s0)
    sb	a0, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    srli	a0, s5, 8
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
    sb	a0, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a1, 9
    li	a0, 1
    bne	s6, a1, .LBB7_20
# %bb.43:                               # %next.954
.Lpcrel_hi76:
    auipc	a0, %got_pcrel_hi(o32_complement)
    ld	a1, %pcrel_lo(.Lpcrel_hi76)(a0)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    j	.LBB7_54
.LBB7_44:                               # %next.808
    lbu	a0, 33(s4)
    lbu	a1, 32(s4)
    lbu	a2, 37(s4)
    lbu	a3, 38(s4)
    lbu	a4, 39(s4)
    lbu	a5, 36(s4)
    lbu	a6, 34(s4)
    lbu	a7, 35(s4)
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
    bne	a0, a1, .LBB7_19
# %bb.45:                               # %next.816
    lbu	a0, 41(s4)
    lbu	a1, 40(s4)
    lbu	a2, 42(s4)
    lbu	a3, 43(s4)
    slli	a0, a0, 8
    lbu	a4, 45(s4)
    lbu	a5, 46(s4)
    lbu	a6, 47(s4)
    lbu	a7, 44(s4)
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
    or	s4, a1, a0
    bltu	s8, a2, .LBB7_48
# %bb.46:                               # %switch.early.test
    li	a0, 12
    bltu	a0, s6, .LBB7_55
# %bb.47:                               # %switch.early.test
    lui	a0, 1
    addi	a0, a0, 384
    srl	a0, a0, s6
    andi	a0, a0, 1
    beqz	a0, .LBB7_55
.LBB7_48:                               # %bb.immediate_rhs
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB7_20
# %bb.49:                               # %next.855
    li	a0, 4
    beq	s6, a0, .LBB7_15
# %bb.50:                               # %next.861
    lbu	a0, 0(s0)
    lbu	a1, 1(s0)
    slli	a0, a0, 48
    slli	a1, a1, 56
    or	a0, a0, a1
    srai	a0, a0, 48
    srli	a1, a0, 16
    srli	a2, a0, 24
    srli	a3, a0, 32
    srli	a4, a0, 40
    srli	a5, a0, 48
    srli	a0, a0, 56
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a0, 7(s0)
.Lpcrel_hi67:
    auipc	a0, %got_pcrel_hi(o32_narrow_immediate)
    ld	a1, %pcrel_lo(.Lpcrel_hi67)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi68:
    auipc	a1, %got_pcrel_hi(o32_immediate)
    ld	s4, %pcrel_lo(.Lpcrel_hi68)(a1)
    mv	s1, a0
    j	.LBB7_56
.LBB7_51:
.Lpcrel_hi77:
    auipc	a0, %got_pcrel_hi(o32_sub_overflow)
    ld	a1, %pcrel_lo(.Lpcrel_hi77)(a0)
.LBB7_52:                               # %bb.overflow
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi79:
    auipc	a1, %got_pcrel_hi(o32_trap_overflow)
    ld	a1, %pcrel_lo(.Lpcrel_hi79)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a1, 48
    li	a0, 1
    beq	s3, a1, .LBB7_20
# %bb.53:                               # %next.993
.Lpcrel_hi80:
    auipc	a0, %got_pcrel_hi(o32_overflow_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi80)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s2
.LBB7_54:                               # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB7_20
.LBB7_55:                               # %next.839
    mv	a0, s4
    mv	a1, s0
    mv	a2, s3
    call	o32_scalar_register
    mv	s4, a0
    beqz	a0, .LBB7_20
.LBB7_56:                               # %bb.signed_inputs
    li	a0, 6
    bne	s10, a0, .LBB7_15
# %bb.57:                               # %next.885
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a6, s5, 56
    sb	a3, 20(s0)
    sb	a4, 21(s0)
    sb	a5, 22(s0)
    sb	a6, 23(s0)
    sb	s5, 16(s0)
    sb	a0, 17(s0)
    sb	a1, 18(s0)
    sb	a2, 19(s0)
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 28(s0)
    sb	a4, 29(s0)
    sb	a5, 30(s0)
    sb	a6, 31(s0)
    sb	s4, 24(s0)
    sb	a0, 25(s0)
    sb	a1, 26(s0)
    sb	a2, 27(s0)
.Lpcrel_hi69:
    auipc	a0, %got_pcrel_hi(o32_sign_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi69)(a0)
    mv	a0, s1
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi70:
    auipc	a1, %got_pcrel_hi(o32_sign_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi70)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi71:
    auipc	a1, %got_pcrel_hi(o32_left)
.Lpcrel_hi72:
    auipc	a2, %got_pcrel_hi(o32_right)
    ld	s5, %pcrel_lo(.Lpcrel_hi71)(a1)
    ld	s4, %pcrel_lo(.Lpcrel_hi72)(a2)
    mv	s1, a0
    j	.LBB7_15
.Lfunc_end7:
    .size	asmx_lower_mips_o32, .Lfunc_end7-asmx_lower_mips_o32
    .cfi_endproc
                                        # -- End function
    .type	o32_operations,@object          # @o32_operations
    .section	.rodata,"a",@progbits
    .globl	o32_operations
o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"
    .size	o32_operations, 477

    .type	o32_traps,@object               # @o32_traps
    .globl	o32_traps
o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"
    .size	o32_traps, 205

    .type	o32_aliases,@object             # @o32_aliases
    .globl	o32_aliases
o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"
    .size	o32_aliases, 104

    .type	o32_names,@object               # @o32_names
    .globl	o32_names
o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"
    .size	o32_names, 104

    .type	o32_zero_name,@object           # @o32_zero_name
    .globl	o32_zero_name
o32_zero_name:
    .asciz	"zero"
    .size	o32_zero_name, 5

    .type	o32_zero_value,@object          # @o32_zero_value
    .globl	o32_zero_value
o32_zero_value:
    .asciz	"0"
    .size	o32_zero_value, 2

    .type	o32_sixteen,@object             # @o32_sixteen
    .globl	o32_sixteen
o32_sixteen:
    .asciz	"16"
    .size	o32_sixteen, 3

    .type	o32_immediate,@object           # @o32_immediate
    .globl	o32_immediate
o32_immediate:
    .asciz	"__asmx_o32_imm"
    .size	o32_immediate, 15

    .type	o32_left,@object                # @o32_left
    .globl	o32_left
o32_left:
    .asciz	"__asmx_o32_left"
    .size	o32_left, 16

    .type	o32_right,@object               # @o32_right
    .globl	o32_right
o32_right:
    .asciz	"__asmx_o32_right"
    .size	o32_right, 17

    .type	o32_complement,@object          # @o32_complement
    .globl	o32_complement
o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"
    .size	o32_complement, 22

    .type	o32_narrow_immediate,@object    # @o32_narrow_immediate
    .globl	o32_narrow_immediate
o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"
    .size	o32_narrow_immediate, 30

    .type	o32_move,@object                # @o32_move
    .globl	o32_move
o32_move:
    .asciz	"    #a #b, #c\n"
    .size	o32_move, 15

    .type	o32_binary,@object              # @o32_binary
    .globl	o32_binary
o32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	o32_binary, 19

    .type	o32_sign_left,@object           # @o32_sign_left
    .globl	o32_sign_left
o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"
    .size	o32_sign_left, 32

    .type	o32_sign_right,@object          # @o32_sign_right
    .globl	o32_sign_right
o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"
    .size	o32_sign_right, 33

    .type	o32_jump,@object                # @o32_jump
    .globl	o32_jump
o32_jump:
    .asciz	"b"
    .size	o32_jump, 2

    .type	o32_eq,@object                  # @o32_eq
    .globl	o32_eq
o32_eq:
    .asciz	"beq"
    .size	o32_eq, 4

    .type	o32_ne,@object                  # @o32_ne
    .globl	o32_ne
o32_ne:
    .asciz	"bne"
    .size	o32_ne, 4

    .type	o32_eqz,@object                 # @o32_eqz
    .globl	o32_eqz
o32_eqz:
    .asciz	"beqz"
    .size	o32_eqz, 5

    .type	o32_nez,@object                 # @o32_nez
    .globl	o32_nez
o32_nez:
    .asciz	"bnez"
    .size	o32_nez, 5

    .type	o32_branch_jump,@object         # @o32_branch_jump
    .globl	o32_branch_jump
o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	o32_branch_jump, 20

    .type	o32_branch_eq,@object           # @o32_branch_eq
    .globl	o32_branch_eq
o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"
    .size	o32_branch_eq, 37

    .type	o32_branch_ne,@object           # @o32_branch_ne
    .globl	o32_branch_ne
o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"
    .size	o32_branch_ne, 37

    .type	o32_branch_conditional,@object  # @o32_branch_conditional
    .globl	o32_branch_conditional
o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"
    .size	o32_branch_conditional, 41

    .type	o32_set,@object                 # @o32_set
    .globl	o32_set
o32_set:
    .asciz	".set"
    .size	o32_set, 5

    .type	o32_noreorder,@object           # @o32_noreorder
    .globl	o32_noreorder
o32_noreorder:
    .asciz	"noreorder"
    .size	o32_noreorder, 10

    .type	o32_reorder,@object             # @o32_reorder
    .globl	o32_reorder
o32_reorder:
    .asciz	"reorder"
    .size	o32_reorder, 8

    .type	o32_push,@object                # @o32_push
    .globl	o32_push
o32_push:
    .asciz	"push"
    .size	o32_push, 5

    .type	o32_pop,@object                 # @o32_pop
    .globl	o32_pop
o32_pop:
    .asciz	"pop"
    .size	o32_pop, 4

    .type	o32_memory_codes,@object        # @o32_memory_codes
    .globl	o32_memory_codes
o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"
    .size	o32_memory_codes, 49

    .type	o32_memory_widths,@object       # @o32_memory_widths
    .globl	o32_memory_widths
o32_memory_widths:
    .asciz	"8\000\00016\00032"
    .size	o32_memory_widths, 9

    .type	o32_memory_load,@object         # @o32_memory_load
    .globl	o32_memory_load
o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"
    .size	o32_memory_load, 23

    .type	o32_memory_store,@object        # @o32_memory_store
    .globl	o32_memory_store
o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	o32_memory_store, 24

    .type	o32_memory_bytes,@object        # @o32_memory_bytes
    .globl	o32_memory_bytes
o32_memory_bytes:
    .asciz	"__asmx_endian_value"
    .size	o32_memory_bytes, 20

    .type	o32_swapped_value,@object       # @o32_swapped_value
    .globl	o32_swapped_value
o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"
    .size	o32_swapped_value, 35

    .type	o32_sign_load,@object           # @o32_sign_load
    .globl	o32_sign_load
o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"
    .size	o32_sign_load, 44

    .type	o32_conditional_trap,@object    # @o32_conditional_trap
    .globl	o32_conditional_trap
o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"
    .size	o32_conditional_trap, 66

    .type	o32_add_overflow,@object        # @o32_add_overflow
    .globl	o32_add_overflow
o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"
    .size	o32_add_overflow, 139

    .type	o32_sub_overflow,@object        # @o32_sub_overflow
    .globl	o32_sub_overflow
o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"
    .size	o32_sub_overflow, 124

    .type	o32_trap_overflow,@object       # @o32_trap_overflow
    .globl	o32_trap_overflow
o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"
    .size	o32_trap_overflow, 147

    .type	o32_overflow_result,@object     # @o32_overflow_result
    .globl	o32_overflow_result
o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"
    .size	o32_overflow_result, 33

    .section	".note.GNU-stack","",@progbits
