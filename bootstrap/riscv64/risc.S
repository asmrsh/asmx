    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_arm_register               # -- Begin function asmx_arm_register
    .p2align	1
    .type	asmx_arm_register,@function
asmx_arm_register:                      # @asmx_arm_register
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
    lbu	a3, 0(a0)
    bne	a1, a3, .LBB0_5
# %bb.1:                                # %next.9
    mv	s0, a2
    addi	s1, a0, 1
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(risc_zr)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB0_3
# %bb.2:
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(risc_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    j	.LBB0_6
.LBB0_3:                                # %next.19
    mv	a0, s1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_6
# %bb.4:                                # %next.26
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
    addi	a1, a0, -18
    sltiu	a2, a0, 30
    snez	a1, a1
    and	a1, a1, a2
    bnez	a1, .LBB0_7
.LBB0_5:
    li	a0, 0
.LBB0_6:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.LBB0_7:                                # %next.37
    .cfi_restore_state
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(risc_register_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    slli	a0, a0, 2
    add	a0, a0, a1
    j	.LBB0_6
.Lfunc_end0:
    .size	asmx_arm_register, .Lfunc_end0-asmx_arm_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_preserved_index        # -- Begin function asmx_arm_preserved_index
    .p2align	1
    .type	asmx_arm_preserved_index,@function
asmx_arm_preserved_index:               # @asmx_arm_preserved_index
# %bb.0:                                # %entry
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(risc_register_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    sub	a0, a0, a1
    addi	a0, a0, -76
    sltiu	a1, a0, 41
    srli	a0, a0, 2
    addi	a1, a1, -1
    or	a0, a0, a1
    ret
.Lfunc_end1:
    .size	asmx_arm_preserved_index, .Lfunc_end1-asmx_arm_preserved_index
                                        # -- End function
    .globl	asmx_rv_register                # -- Begin function asmx_rv_register
    .p2align	1
    .type	asmx_rv_register,@function
asmx_rv_register:                       # @asmx_rv_register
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
    mv	s1, a0
    li	s3, 0
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(risc_register_names)
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(rv_register_aliases)
    ld	s0, %pcrel_lo(.Lpcrel_hi4)(a0)
    ld	s2, %pcrel_lo(.Lpcrel_hi5)(a1)
    li	s4, 32
    j	.LBB2_2
.LBB2_1:                                # %bb.advance
                                        #   in Loop: Header=BB2_2 Depth=1
    addi	s3, s3, 1
    addi	s0, s0, 4
    addi	s2, s2, 5
    beq	s3, s4, .LBB2_7
.LBB2_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s2)
    beqz	a0, .LBB2_1
# %bb.3:                                # %next.72
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a0, s2
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB2_5
# %bb.4:                                # %next.79
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    beqz	a0, .LBB2_1
.LBB2_5:                                # %bb.known
    bnez	s3, .LBB2_8
# %bb.6:
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(risc_zero)
    ld	s0, %pcrel_lo(.Lpcrel_hi6)(a0)
    j	.LBB2_8
.LBB2_7:
    li	s0, 0
.LBB2_8:                                # %common.ret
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
.Lfunc_end2:
    .size	asmx_rv_register, .Lfunc_end2-asmx_rv_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_preserved_index         # -- Begin function asmx_rv_preserved_index
    .p2align	1
    .type	asmx_rv_preserved_index,@function
asmx_rv_preserved_index:                # @asmx_rv_preserved_index
# %bb.0:                                # %entry
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(risc_register_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    sub	a0, a0, a1
    srli	a1, a0, 2
    addi	a0, a1, -8
    li	a2, 2
    bltu	a0, a2, .LBB3_2
# %bb.1:                                # %entry
    addi	a0, a1, -28
    sltiu	a0, a0, -10
    addi	a1, a1, -16
    neg	a0, a0
    or	a0, a0, a1
.LBB3_2:                                # %entry
    ret
.Lfunc_end3:
    .size	asmx_rv_preserved_index, .Lfunc_end3-asmx_rv_preserved_index
                                        # -- End function
    .globl	asmx_risc_operand               # -- Begin function asmx_risc_operand
    .p2align	1
    .type	asmx_risc_operand,@function
asmx_risc_operand:                      # @asmx_risc_operand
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
    mv	s0, a0
    bne	a3, a2, .LBB4_3
# %bb.1:                                # %next.138
    lbu	a0, 0(s0)
    li	a2, 35
    bne	a0, a2, .LBB4_10
# %bb.2:                                # %next.144
    addi	s0, s0, 1
    j	.LBB4_16
.LBB4_3:                                # %bb.next.i.preheader
    li	s4, 0
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(risc_register_names)
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(rv_register_aliases)
    ld	s2, %pcrel_lo(.Lpcrel_hi8)(a0)
    ld	s3, %pcrel_lo(.Lpcrel_hi9)(a1)
    li	s5, 32
    j	.LBB4_5
.LBB4_4:                                # %bb.advance.i
                                        #   in Loop: Header=BB4_5 Depth=1
    addi	s4, s4, 1
    addi	s2, s2, 4
    addi	s3, s3, 5
    beq	s4, s5, .LBB4_16
.LBB4_5:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s3)
    beqz	a0, .LBB4_4
# %bb.6:                                # %next.72.i
                                        #   in Loop: Header=BB4_5 Depth=1
    mv	a0, s3
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB4_8
# %bb.7:                                # %next.79.i
                                        #   in Loop: Header=BB4_5 Depth=1
    mv	a0, s2
    mv	a1, s0
    call	asmx_streq
    beqz	a0, .LBB4_4
.LBB4_8:                                # %bb.known.i
    bnez	s4, .LBB4_17
# %bb.9:
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(risc_zero)
    ld	s2, %pcrel_lo(.Lpcrel_hi13)(a0)
    j	.LBB4_17
.LBB4_10:                               # %bb.arm_register
    bne	a1, a0, .LBB4_16
# %bb.11:                               # %next.9.i
    addi	s2, s0, 1
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(risc_zr)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB4_13
# %bb.12:
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(risc_zero)
    ld	s2, %pcrel_lo(.Lpcrel_hi11)(a0)
    j	.LBB4_17
.LBB4_13:                               # %next.19.i
    mv	a0, s2
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB4_16
# %bb.14:                               # %next.26.i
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
    addi	a1, a0, -18
    sltiu	a2, a0, 30
    snez	a1, a1
    and	a1, a1, a2
    beqz	a1, .LBB4_16
# %bb.15:                               # %asmx_arm_register.exit
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(risc_register_names)
    ld	s2, %pcrel_lo(.Lpcrel_hi12)(a1)
    slli	a0, a0, 2
    add	s2, s2, a0
    bnez	s2, .LBB4_17
.LBB4_16:                               # %bb.number
    mv	a0, s0
    mv	a1, s1
    call	asmx_literal
    seqz	a0, a0
    addi	a0, a0, -1
    and	s2, a0, s0
.LBB4_17:                               # %common.ret
    mv	a0, s2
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
.Lfunc_end4:
    .size	asmx_risc_operand, .Lfunc_end4-asmx_risc_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc                 # -- Begin function asmx_lower_risc
    .p2align	1
    .type	asmx_lower_risc,@function
asmx_lower_risc:                        # @asmx_lower_risc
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
    mv	s1, a4
    mv	s0, a1
    lbu	a1, 1(a2)
    lbu	a4, 0(a2)
    lbu	a5, 2(a2)
    lbu	a6, 3(a2)
    slli	a1, a1, 8
    lbu	a7, 5(a2)
    lbu	t0, 6(a2)
    lbu	t1, 7(a2)
    lbu	t2, 4(a2)
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a6, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, a7, t2
    or	a6, t1, t0
    or	a1, a1, a4
    or	a4, a6, a5
    slli	a4, a4, 32
    li	a5, 1
    or	s3, a4, a1
    bne	a3, a5, .LBB5_4
# %bb.1:                                # %bb.possible_return
    mv	s2, a0
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(risc_ret)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB5_34
# %bb.2:                                # %next.346
    li	a0, 2
    beq	s1, a0, .LBB5_8
# %bb.3:                                # %next.346
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(rv_return_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
    j	.LBB5_9
.LBB5_4:                                # %next.185
    ori	a1, a3, 2
    li	a4, 6
    bne	a1, a4, .LBB5_33
# %bb.5:                                # %next.194
    lbu	a1, 17(a2)
    lbu	a4, 16(a2)
    lbu	a5, 21(a2)
    lbu	a6, 22(a2)
    lbu	a7, 23(a2)
    lbu	t0, 20(a2)
    lbu	t1, 18(a2)
    lbu	t2, 19(a2)
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a1, a6, a1
    slli	a4, a4, 32
    or	a1, a1, a4
    lbu	a1, 0(a1)
    li	a4, 44
    bne	a1, a4, .LBB5_33
# %bb.6:                                # %next.202
    li	a1, 11
    beq	s1, a1, .LBB5_11
# %bb.7:                                # %next.202
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(rv_opcodes)
    ld	s2, %pcrel_lo(.Lpcrel_hi15)(a1)
    j	.LBB5_12
.LBB5_8:
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(arm_return_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
.LBB5_9:                                # %next.346
    mv	a0, s2
    li	s1, 2
.LBB5_10:                               # %common.ret.sink.split
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a0, s1
    j	.LBB5_34
.LBB5_11:
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(rv32_opcodes)
    ld	s2, %pcrel_lo(.Lpcrel_hi14)(a1)
.LBB5_12:                               # %next.202
    li	a1, 2
    li	s7, 24
    beq	s1, a1, .LBB5_14
# %bb.13:                               # %next.202
    li	s7, 16
    li	s4, 24
    beq	s1, a1, .LBB5_15
    j	.LBB5_16
.LBB5_14:
    li	s4, 32
    bne	s1, a1, .LBB5_16
.LBB5_15:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(arm_opcodes)
    ld	s2, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB5_16:                               # %next.202
    lbu	a1, 0(s2)
    beqz	a1, .LBB5_33
# %bb.17:                               # %next.215.preheader
    mv	s8, a3
    mv	s9, a2
    mv	s6, a0
.LBB5_18:                               # %next.215
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB5_20
# %bb.19:                               # %next.222
                                        #   in Loop: Header=BB5_18 Depth=1
    add	s2, s2, s4
    lbu	a0, 0(s2)
    bnez	a0, .LBB5_18
    j	.LBB5_34
.LBB5_20:                               # %bb.destination
    lbu	a1, 9(s9)
    lbu	a2, 8(s9)
    lbu	a3, 10(s9)
    lbu	a4, 11(s9)
    slli	a1, a1, 8
    lbu	a5, 13(s9)
    lbu	a6, 14(s9)
    lbu	a7, 15(s9)
    lbu	a0, 12(s9)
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
    li	a2, 2
    or	s4, a0, a1
    bne	s1, a2, .LBB5_24
# %bb.21:                               # %next.229
    lbu	s5, 0(s4)
    addi	a0, s5, -121
    zext.b	a0, a0
    li	a1, 254
    bltu	a0, a1, .LBB5_33
# %bb.22:                               # %next.9.i
    addi	s4, s4, 1
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(risc_zr)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB5_39
# %bb.23:
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(risc_zero)
    ld	s3, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s9
    j	.LBB5_32
.LBB5_24:                               # %bb.next.i.preheader
    li	s10, 0
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(risc_register_names)
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(rv_register_aliases)
    ld	s3, %pcrel_lo(.Lpcrel_hi17)(a0)
    ld	s5, %pcrel_lo(.Lpcrel_hi18)(a1)
    li	s11, 32
    j	.LBB5_26
.LBB5_25:                               # %bb.advance.i
                                        #   in Loop: Header=BB5_26 Depth=1
    li	a0, 0
    addi	s10, s10, 1
    addi	s3, s3, 4
    addi	s5, s5, 5
    beq	s10, s11, .LBB5_34
.LBB5_26:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s5)
    beqz	a0, .LBB5_25
# %bb.27:                               # %next.72.i
                                        #   in Loop: Header=BB5_26 Depth=1
    mv	a0, s5
    mv	a1, s4
    call	asmx_streq
    bnez	a0, .LBB5_29
# %bb.28:                               # %next.79.i
                                        #   in Loop: Header=BB5_26 Depth=1
    mv	a0, s3
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB5_25
.LBB5_29:                               # %bb.known.i
    bnez	s10, .LBB5_31
# %bb.30:
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(risc_zero)
    ld	s3, %pcrel_lo(.Lpcrel_hi21)(a0)
.LBB5_31:                               # %bb.known.i
    mv	a0, s9
    li	s5, 0
.LBB5_32:                               # %next.252
    lbu	a1, 0(s3)
    li	a2, 48
    bne	a1, a2, .LBB5_35
.LBB5_33:
    li	a0, 0
.LBB5_34:                               # %common.ret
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
.LBB5_35:                               # %next.258
    .cfi_restore_state
    lbu	a1, 25(a0)
    lbu	a2, 24(a0)
    lbu	a3, 29(a0)
    lbu	a4, 30(a0)
    lbu	a5, 31(a0)
    lbu	a6, 28(a0)
    lbu	a7, 26(a0)
    lbu	a0, 27(a0)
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
    zext.b	s4, s5
    or	a0, a0, a2
    mv	a1, s4
    mv	a2, s0
    mv	a3, s1
    call	asmx_risc_operand
    beqz	a0, .LBB5_34
# %bb.36:                               # %next.271
    mv	a2, a0
    add	s7, s7, s2
    lbu	a0, 0(s7)
    li	a1, 109
    bne	a0, a1, .LBB5_42
# %bb.37:                               # %bb.move_shape
    li	a1, 4
    li	a0, 0
    bne	s8, a1, .LBB5_34
# %bb.38:
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(risc_move_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    j	.LBB5_46
.LBB5_39:                               # %next.19.i
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_34
# %bb.40:                               # %next.26.i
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
    addi	a1, a0, -18
    sltiu	a2, a0, 30
    snez	a1, a1
    and	a1, a1, a2
    beqz	a1, .LBB5_33
# %bb.41:                               # %bb.check_destination
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(risc_register_names)
    ld	s3, %pcrel_lo(.Lpcrel_hi22)(a1)
    slli	a0, a0, 2
    add	s3, s3, a0
    mv	a0, s9
    bnez	s3, .LBB5_32
    j	.LBB5_33
.LBB5_42:                               # %next.278
    li	a0, 6
    bne	s8, a0, .LBB5_33
# %bb.43:                               # %next.282
    lbu	a0, 33(s9)
    lbu	a1, 32(s9)
    lbu	a3, 37(s9)
    lbu	a4, 38(s9)
    lbu	a5, 39(s9)
    lbu	a6, 36(s9)
    lbu	a7, 34(s9)
    lbu	t0, 35(s9)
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB5_33
# %bb.44:                               # %next.290
    mv	s5, a2
    lbu	a0, 41(s9)
    lbu	a1, 40(s9)
    lbu	a2, 45(s9)
    lbu	a3, 46(s9)
    lbu	a4, 47(s9)
    lbu	a5, 44(s9)
    lbu	a6, 42(s9)
    lbu	a7, 43(s9)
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
    mv	a1, s4
    mv	a2, s0
    mv	a3, s1
    call	asmx_risc_operand
    beqz	a0, .LBB5_34
# %bb.45:
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(risc_binary_text)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
    mv	a2, s5
.LBB5_46:                               # %bb.render
    li	a3, 119
    beq	s4, a3, .LBB5_48
# %bb.47:                               # %bb.render
    li	a3, 8
    j	.LBB5_49
.LBB5_48:
    li	a3, 16
.LBB5_49:                               # %bb.render
    add	a3, a3, s2
    srli	a4, a3, 8
    srli	a5, a3, 16
    srli	a6, a3, 24
    srli	a7, a3, 32
    srli	t0, a3, 40
    srli	t1, a3, 48
    srli	t2, a3, 56
    sb	a7, 4(s0)
    sb	t0, 5(s0)
    sb	t1, 6(s0)
    sb	t2, 7(s0)
    sb	a3, 0(s0)
    sb	a4, 1(s0)
    sb	a5, 2(s0)
    sb	a6, 3(s0)
    srli	a3, s3, 8
    srli	a4, s3, 16
    srli	a5, s3, 24
    srli	a6, s3, 32
    srli	a7, s3, 40
    srli	t0, s3, 48
    srli	t1, s3, 56
    sb	a6, 12(s0)
    sb	a7, 13(s0)
    sb	t0, 14(s0)
    sb	t1, 15(s0)
    sb	s3, 8(s0)
    sb	a3, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
    srli	a3, a2, 8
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
    sb	a3, 17(s0)
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 28(s0)
    sb	a6, 29(s0)
    sb	a7, 30(s0)
    sb	t0, 31(s0)
    sb	a0, 24(s0)
    sb	a2, 25(s0)
    sb	a3, 26(s0)
    sb	a4, 27(s0)
    li	s1, 1
    mv	a0, s6
    j	.LBB5_10
.Lfunc_end5:
    .size	asmx_lower_risc, .Lfunc_end5-asmx_lower_risc
    .cfi_endproc
                                        # -- End function
    .type	arm_opcodes,@object             # @arm_opcodes
    .section	.rodata,"a",@progbits
    .globl	arm_opcodes
arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_opcodes, 352

    .type	rv_opcodes,@object              # @rv_opcodes
    .globl	rv_opcodes
rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_opcodes, 720

    .type	rv32_opcodes,@object            # @rv32_opcodes
    .globl	rv32_opcodes
rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv32_opcodes, 456

    .type	risc_register_names,@object     # @risc_register_names
    .globl	risc_register_names
risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"
    .size	risc_register_names, 128

    .type	rv_register_aliases,@object     # @rv_register_aliases
    .globl	rv_register_aliases
rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"
    .size	rv_register_aliases, 160

    .type	risc_zero,@object               # @risc_zero
    .globl	risc_zero
risc_zero:
    .asciz	"0"
    .size	risc_zero, 2

    .type	risc_zr,@object                 # @risc_zr
    .globl	risc_zr
risc_zr:
    .asciz	"zr"
    .size	risc_zr, 3

    .type	risc_ret,@object                # @risc_ret
    .globl	risc_ret
risc_ret:
    .asciz	"ret"
    .size	risc_ret, 4

    .type	arm_return_text,@object         # @arm_return_text
    .globl	arm_return_text
arm_return_text:
    .asciz	"    ret x0\n"
    .size	arm_return_text, 12

    .type	rv_return_text,@object          # @rv_return_text
    .globl	rv_return_text
rv_return_text:
    .asciz	"    ret x10\n"
    .size	rv_return_text, 13

    .type	risc_move_text,@object          # @risc_move_text
    .globl	risc_move_text
risc_move_text:
    .asciz	"    #a #b, #c\n"
    .size	risc_move_text, 15

    .type	risc_binary_text,@object        # @risc_binary_text
    .globl	risc_binary_text
risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"
    .size	risc_binary_text, 19

    .section	".note.GNU-stack","",@progbits
