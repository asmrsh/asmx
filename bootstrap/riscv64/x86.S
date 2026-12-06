    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_streq                      # -- Begin function asmx_streq
    .p2align	1
    .type	asmx_streq,@function
asmx_streq:                             # @asmx_streq
# %bb.0:                                # %entry
    lbu	a2, 0(a0)
    lbu	a3, 0(a1)
    bne	a2, a3, .LBB0_4
# %bb.1:                                # %next.10.preheader
    addi	a0, a0, 1
    addi	a1, a1, 1
.LBB0_2:                                # %next.10
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a2, a2
    beqz	a2, .LBB0_5
# %bb.3:                                # %next.12
                                        #   in Loop: Header=BB0_2 Depth=1
    lbu	a2, 0(a0)
    lbu	a3, 0(a1)
    addi	a0, a0, 1
    addi	a1, a1, 1
    beq	a2, a3, .LBB0_2
.LBB0_4:
    li	a0, 0
    ret
.LBB0_5:
    li	a0, 1
    ret
.Lfunc_end0:
    .size	asmx_streq, .Lfunc_end0-asmx_streq
                                        # -- End function
    .globl	asmx_x86_register               # -- Begin function asmx_x86_register
    .p2align	1
    .type	asmx_x86_register,@function
asmx_x86_register:                      # @asmx_x86_register
# %bb.0:                                # %entry
    mv	a2, a0
    lbu	a0, 0(a0)
    li	a3, 37
    bne	a0, a3, .LBB1_12
# %bb.1:                                # %next.26
    li	a3, 50
    addi	a0, a1, -56
    beq	a1, a3, .LBB1_3
# %bb.2:                                # %next.26
    li	a4, 15
    j	.LBB1_4
.LBB1_3:
    li	a4, 10
.LBB1_4:                                # %next.26
    lbu	a3, 1(a2)
    li	a6, 52
    seqz	a5, a0
    bne	a1, a6, .LBB1_6
# %bb.5:                                # %next.26
    li	a4, 5
.LBB1_6:                                # %next.26
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(x86_registers)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    addi	a1, a5, -1
    and	a1, a1, a4
    addi	a2, a2, 2
    add	a4, a1, a0
    addi	a4, a4, 1
    zext.b	a5, a3
    j	.LBB1_8
.LBB1_7:                                # %next.59
                                        #   in Loop: Header=BB1_8 Depth=1
    lbu	a6, 20(a0)
    addi	a0, a0, 20
    addi	a4, a4, 20
    beqz	a6, .LBB1_12
.LBB1_8:                                # %next.33
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_10 Depth 2
    add	a6, a0, a1
    lbu	a6, 0(a6)
    bne	a5, a6, .LBB1_7
# %bb.9:                                # %next.10.i.preheader
                                        #   in Loop: Header=BB1_8 Depth=1
    mv	a6, a4
    mv	a7, a2
    mv	t0, a3
.LBB1_10:                               # %next.10.i
                                        #   Parent Loop BB1_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    zext.b	t0, t0
    beqz	t0, .LBB1_13
# %bb.11:                               # %next.12.i
                                        #   in Loop: Header=BB1_10 Depth=2
    lbu	t0, 0(a7)
    lbu	t1, 0(a6)
    addi	a7, a7, 1
    addi	a6, a6, 1
    beq	t0, t1, .LBB1_10
    j	.LBB1_7
.LBB1_12:
    li	a0, 0
.LBB1_13:                               # %common.ret
    ret
.Lfunc_end1:
    .size	asmx_x86_register, .Lfunc_end1-asmx_x86_register
                                        # -- End function
    .globl	asmx_x86_preserved_index        # -- Begin function asmx_x86_preserved_index
    .p2align	1
    .type	asmx_x86_preserved_index,@function
asmx_x86_preserved_index:               # @asmx_x86_preserved_index
# %bb.0:                                # %entry
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(x86_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    lui	a2, 838861
    addi	a2, a2, -819
    sub	a0, a0, a1
    slli	a1, a2, 32
    addi	a0, a0, -180
    add	a1, a1, a2
    mulhu	a1, a0, a1
    sltiu	a0, a0, 101
    srli	a1, a1, 4
    addi	a0, a0, -1
    or	a0, a0, a1
    ret
.Lfunc_end2:
    .size	asmx_x86_preserved_index, .Lfunc_end2-asmx_x86_preserved_index
                                        # -- End function
    .globl	asmx_lower_x86                  # -- Begin function asmx_lower_x86
    .p2align	1
    .type	asmx_lower_x86,@function
asmx_lower_x86:                         # @asmx_lower_x86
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
    .cfi_remember_state
    lbu	a4, 1(a2)
    lbu	a5, 0(a2)
    lbu	a6, 2(a2)
    lbu	a7, 3(a2)
    slli	a4, a4, 8
    lbu	t0, 5(a2)
    lbu	t1, 6(a2)
    lbu	t2, 7(a2)
    lbu	t3, 4(a2)
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a7, a6
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t0, t3
    or	a7, t2, t1
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a5, a5, 32
    li	a6, 1
    or	a4, a4, a5
    beq	a3, a6, .LBB3_9
# %bb.1:                                # %entry
    li	a5, 4
    bne	a3, a5, .LBB3_47
# %bb.2:                                # %next.94
    lbu	a3, 17(a2)
    lbu	a5, 16(a2)
    lbu	a6, 21(a2)
    lbu	a7, 22(a2)
    lbu	t0, 23(a2)
    lbu	t1, 20(a2)
    lbu	t2, 18(a2)
    lbu	t3, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a3, a7, a3
    slli	a5, a5, 32
    or	a3, a3, a5
    lbu	a3, 0(a3)
    li	a5, 44
    bne	a3, a5, .LBB3_47
# %bb.3:                                # %bb.opcode.preheader
.Lpcrel_hi2:
    auipc	a3, %got_pcrel_hi(x86_opcodes)
    ld	s3, %pcrel_lo(.Lpcrel_hi2)(a3)
    lbu	a3, 0(a4)
    addi	a4, a4, 1
    addi	a5, s3, 1
    li	a7, 109
    zext.b	a6, a3
    li	s2, 0
    j	.LBB3_5
.LBB3_4:                                # %next.114
                                        #   in Loop: Header=BB3_5 Depth=1
    lbu	a7, 20(s3)
    addi	s3, s3, 20
    addi	a5, a5, 20
    beqz	a7, .LBB3_48
.LBB3_5:                                # %next.107
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_7 Depth 2
    zext.b	a7, a7
    bne	a6, a7, .LBB3_4
# %bb.6:                                # %next.10.i.preheader
                                        #   in Loop: Header=BB3_5 Depth=1
    mv	a7, a5
    mv	t0, a4
    mv	t1, a3
.LBB3_7:                                # %next.10.i
                                        #   Parent Loop BB3_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    zext.b	t1, t1
    beqz	t1, .LBB3_16
# %bb.8:                                # %next.12.i
                                        #   in Loop: Header=BB3_7 Depth=2
    lbu	t1, 0(t0)
    lbu	t2, 0(a7)
    addi	t0, t0, 1
    addi	a7, a7, 1
    beq	t1, t2, .LBB3_7
    j	.LBB3_4
.LBB3_9:                                # %bb.single_instruction
    lbu	a3, 0(a4)
    li	a2, 114
    bne	a3, a2, .LBB3_47
# %bb.10:                               # %next.10.i77.preheader
.Lpcrel_hi10:
    auipc	a3, %got_pcrel_hi(x86_ret)
    ld	a5, %pcrel_lo(.Lpcrel_hi10)(a3)
.Lpcrel_hi11:
    auipc	a3, %got_pcrel_hi(return_text)
    ld	a3, %pcrel_lo(.Lpcrel_hi11)(a3)
    addi	a5, a5, 1
    addi	a6, a4, 1
    li	s2, 2
.LBB3_11:                               # %next.10.i77
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a2, a2
    beqz	a2, .LBB3_19
# %bb.12:                               # %next.12.i82
                                        #   in Loop: Header=BB3_11 Depth=1
    lbu	a2, 0(a6)
    lbu	a7, 0(a5)
    addi	a6, a6, 1
    addi	a5, a5, 1
    beq	a2, a7, .LBB3_11
# %bb.13:                               # %next.10.i98.preheader
.Lpcrel_hi12:
    auipc	a2, %got_pcrel_hi(x86_retq)
    ld	a2, %pcrel_lo(.Lpcrel_hi12)(a2)
    addi	a2, a2, 1
    addi	a4, a4, 1
    li	a5, 114
.LBB3_14:                               # %next.10.i98
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a5, a5
    beqz	a5, .LBB3_19
# %bb.15:                               # %next.12.i103
                                        #   in Loop: Header=BB3_14 Depth=1
    lbu	a5, 0(a4)
    lbu	a6, 0(a2)
    addi	a4, a4, 1
    addi	a2, a2, 1
    beq	a5, a6, .LBB3_14
    j	.LBB3_47
.LBB3_16:                               # %bb.operands
    lbu	a3, 25(a2)
    lbu	a4, 24(a2)
    lbu	a5, 29(a2)
    lbu	a6, 30(a2)
    lbu	a7, 31(a2)
    lbu	t0, 28(a2)
    lbu	t1, 26(a2)
    lbu	t2, 27(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a3, a6, a3
    slli	a4, a4, 32
    or	a5, a4, a3
    lbu	a3, 0(a5)
    li	a4, 37
    bne	a3, a4, .LBB3_47
# %bb.17:                               # %next.26.i
    lbu	s0, 16(s3)
    li	a3, 50
    addi	a6, s0, -56
    beq	s0, a3, .LBB3_21
# %bb.18:                               # %next.26.i
    li	a4, 15
    j	.LBB3_22
.LBB3_19:
    mv	a2, a1
.LBB3_20:                               # %common.ret.sink.split
    mv	a1, a3
    li	a3, 0
    call	asmx_render
    j	.LBB3_48
.LBB3_21:
    li	a4, 10
.LBB3_22:                               # %next.26.i
    lbu	a3, 1(a5)
    li	a7, 52
    seqz	a6, a6
    bne	s0, a7, .LBB3_24
# %bb.23:                               # %next.26.i
    li	a4, 5
.LBB3_24:                               # %next.26.i
.Lpcrel_hi3:
    auipc	a7, %got_pcrel_hi(x86_registers)
    ld	s4, %pcrel_lo(.Lpcrel_hi3)(a7)
    lbu	s5, 17(s3)
    addi	a6, a6, -1
    and	a4, a6, a4
    addi	a5, a5, 2
    add	a6, a4, s4
    addi	a6, a6, 1
    zext.b	a7, a3
    li	s2, 0
    j	.LBB3_26
.LBB3_25:                               # %next.59.i
                                        #   in Loop: Header=BB3_26 Depth=1
    lbu	t0, 20(s4)
    addi	s4, s4, 20
    addi	a6, a6, 20
    beqz	t0, .LBB3_48
.LBB3_26:                               # %next.33.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_28 Depth 2
    add	t0, s4, a4
    lbu	t0, 0(t0)
    bne	a7, t0, .LBB3_25
# %bb.27:                               # %next.10.i.i.preheader
                                        #   in Loop: Header=BB3_26 Depth=1
    mv	t0, a6
    mv	t1, a5
    mv	t2, a3
.LBB3_28:                               # %next.10.i.i
                                        #   Parent Loop BB3_26 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    zext.b	t2, t2
    beqz	t2, .LBB3_30
# %bb.29:                               # %next.12.i.i
                                        #   in Loop: Header=BB3_28 Depth=2
    lbu	t2, 0(t1)
    lbu	t3, 0(t0)
    addi	t1, t1, 1
    addi	t0, t0, 1
    beq	t2, t3, .LBB3_28
    j	.LBB3_25
.LBB3_30:                               # %asmx_x86_register.exit
    beqz	s4, .LBB3_47
# %bb.31:                               # %next.129
    lbu	a3, 9(a2)
    lbu	a4, 8(a2)
    lbu	a5, 13(a2)
    lbu	a6, 14(a2)
    lbu	a7, 15(a2)
    lbu	t0, 12(a2)
    lbu	t1, 10(a2)
    lbu	a2, 11(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    or	a2, a2, a4
    lbu	a3, 0(a2)
    li	a4, 36
    bne	a3, a4, .LBB3_35
# %bb.32:                               # %bb.immediate_source
    addi	s1, a2, 1
    mv	s2, a0
    mv	a0, s1
    mv	s0, a1
    call	asmx_literal
    mv	a1, s0
    mv	a2, a0
    mv	a0, s2
    beqz	a2, .LBB3_47
.LBB3_33:                               # %bb.render
    addi	s3, s3, 8
    srli	a2, s3, 8
    srli	a3, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    sb	a5, 4(a1)
    sb	a6, 5(a1)
    sb	a7, 6(a1)
    sb	t0, 7(a1)
    sb	s3, 0(a1)
    sb	a2, 1(a1)
    sb	a3, 2(a1)
    sb	a4, 3(a1)
    srli	a2, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
    srli	t0, s4, 56
    sb	a5, 12(a1)
    sb	a6, 13(a1)
    sb	a7, 14(a1)
    sb	t0, 15(a1)
    sb	s4, 8(a1)
    sb	a2, 9(a1)
    sb	a3, 10(a1)
    sb	a4, 11(a1)
    srli	a2, s1, 8
    srli	a3, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    sb	a5, 20(a1)
    sb	a6, 21(a1)
    sb	a7, 22(a1)
    sb	t0, 23(a1)
    zext.b	a5, s5
    li	a6, 109
    sb	s1, 16(a1)
    sb	a2, 17(a1)
    sb	a3, 18(a1)
    sb	a4, 19(a1)
    mv	a2, a1
    beq	a5, a6, .LBB3_41
# %bb.34:                               # %bb.render
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(binary_text)
    ld	a3, %pcrel_lo(.Lpcrel_hi9)(a1)
    j	.LBB3_42
.LBB3_35:                               # %next.137
    zext.b	s7, s5
    li	a4, 115
    bne	s7, a4, .LBB3_43
# %bb.36:                               # %bb.shift_source
    li	a4, 37
    bne	a3, a4, .LBB3_47
# %bb.37:                               # %next.171
    lbu	a4, 1(a2)
    li	a3, 99
    bne	a4, a3, .LBB3_47
# %bb.38:                               # %next.10.i56.preheader
.Lpcrel_hi4:
    auipc	a4, %got_pcrel_hi(x86_cl)
    ld	a4, %pcrel_lo(.Lpcrel_hi4)(a4)
.Lpcrel_hi5:
    auipc	a5, %got_pcrel_hi(x86_rcx)
    ld	s1, %pcrel_lo(.Lpcrel_hi5)(a5)
    addi	a4, a4, 1
    addi	a2, a2, 2
    li	s2, 0
.LBB3_39:                               # %next.10.i56
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a3, a3
    beqz	a3, .LBB3_50
# %bb.40:                               # %next.12.i61
                                        #   in Loop: Header=BB3_39 Depth=1
    lbu	a3, 0(a2)
    lbu	a5, 0(a4)
    addi	a2, a2, 1
    addi	a4, a4, 1
    beq	a3, a5, .LBB3_39
    j	.LBB3_48
.LBB3_41:
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(move_text)
    ld	a3, %pcrel_lo(.Lpcrel_hi8)(a1)
.LBB3_42:                               # %bb.render
    li	s2, 1
    j	.LBB3_20
.LBB3_43:                               # %next.141
    mv	s2, a0
    mv	s6, a1
    mv	a0, a2
    mv	a1, s0
    call	asmx_x86_register
    beqz	a0, .LBB3_47
# %bb.44:                               # %next.148
    mv	s1, a0
    mv	a1, s6
    li	a0, 122
    bne	s7, a0, .LBB3_49
# %bb.45:                               # %next.148
    mv	a0, s2
    bne	s1, s4, .LBB3_33
# %bb.46:                               # %bb.zero_source
    addi	a2, s0, -52
.Lpcrel_hi6:
    auipc	a3, %got_pcrel_hi(x86_opcodes)
    ld	s3, %pcrel_lo(.Lpcrel_hi6)(a3)
.Lpcrel_hi7:
    auipc	a3, %got_pcrel_hi(x86_zero)
    snez	a2, a2
    ld	s1, %pcrel_lo(.Lpcrel_hi7)(a3)
    addi	a2, a2, -1
    andi	a2, a2, 20
    add	s3, s3, a2
    li	s5, 109
    j	.LBB3_33
.LBB3_47:
    li	s2, 0
.LBB3_48:                               # %common.ret
    mv	a0, s2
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
    ret
.LBB3_49:
    .cfi_restore_state
    mv	a0, s2
    j	.LBB3_33
.LBB3_50:
    li	s5, 115
    j	.LBB3_33
.Lfunc_end3:
    .size	asmx_lower_x86, .Lfunc_end3-asmx_lower_x86
    .cfi_endproc
                                        # -- End function
    .type	x86_registers,@object           # @x86_registers
    .section	.rodata,"a",@progbits
    .globl	x86_registers
x86_registers:
    .asciz	"rax\000\000eax\000\000ax\000\000\000al\000\000\000rcx\000\000ecx\000\000cx\000\000\000cl\000\000\000rdx\000\000edx\000\000dx\000\000\000dl\000\000\000rdi\000\000edi\000\000di\000\000\000dil\000\000rsi\000\000esi\000\000si\000\000\000sil\000\000r8\000\000\000r8d\000\000r8w\000\000r8b\000\000r9\000\000\000r9d\000\000r9w\000\000r9b\000\000r10\000\000r10d\000r10w\000r10b\000r11\000\000r11d\000r11w\000r11b\000rbx\000\000ebx\000\000bx\000\000\000bl\000\000\000rbp\000\000ebp\000\000bp\000\000\000bpl\000\000r12\000\000r12d\000r12w\000r12b\000r13\000\000r13d\000r13w\000r13b\000r14\000\000r14d\000r14w\000r14b\000r15\000\000r15d\000r15w\000r15b\000"
    .size	x86_registers, 301

    .type	x86_opcodes,@object             # @x86_opcodes
    .globl	x86_opcodes
x86_opcodes:
    .asciz	"movq\000\000\000\000mov\000\000\000\000\0008m\000\000movl\000\000\000\000mov32\000\000\0004m\000\000movabsq\000mov\000\000\000\000\0008m\000\000addq\000\000\000\000add\000\000\000\000\0008b\000\000addl\000\000\000\000add32\000\000\0004b\000\000subq\000\000\000\000sub\000\000\000\000\0008b\000\000subl\000\000\000\000sub32\000\000\0004b\000\000imulq\000\000\000mul\000\000\000\000\0008b\000\000imull\000\000\000mul32\000\000\0004b\000\000xorq\000\000\000\000xor\000\000\000\000\0008z\000\000xorl\000\000\000\000xor32\000\000\0004z\000\000andq\000\000\000\000and\000\000\000\000\0008b\000\000andl\000\000\000\000and32\000\000\0004b\000\000orq\000\000\000\000\000or\000\000\000\000\000\0008b\000\000orl\000\000\000\000\000or32\000\000\000\0004b\000\000salq\000\000\000\000shl\000\000\000\000\0008s\000\000sall\000\000\000\000shl32\000\000\0004s\000\000shlq\000\000\000\000shl\000\000\000\000\0008s\000\000shll\000\000\000\000shl32\000\000\0004s\000\000shrq\000\000\000\000lshr\000\000\000\0008s\000\000shrl\000\000\000\000lshr32\000\0004s\000\000sarq\000\000\000\000ashr\000\000\000\0008s\000\000sarl\000\000\000\000ashr32\000\0004s\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_opcodes, 480

    .type	x86_cl,@object                  # @x86_cl
    .globl	x86_cl
x86_cl:
    .asciz	"cl"
    .size	x86_cl, 3

    .type	x86_rcx,@object                 # @x86_rcx
    .globl	x86_rcx
x86_rcx:
    .asciz	"rcx"
    .size	x86_rcx, 4

    .type	x86_zero,@object                # @x86_zero
    .globl	x86_zero
x86_zero:
    .asciz	"0"
    .size	x86_zero, 2

    .type	x86_ret,@object                 # @x86_ret
    .globl	x86_ret
x86_ret:
    .asciz	"ret"
    .size	x86_ret, 4

    .type	x86_retq,@object                # @x86_retq
    .globl	x86_retq
x86_retq:
    .asciz	"retq"
    .size	x86_retq, 5

    .type	return_text,@object             # @return_text
    .globl	return_text
return_text:
    .asciz	"    ret rax\n"
    .size	return_text, 13

    .type	move_text,@object               # @move_text
    .globl	move_text
move_text:
    .asciz	"    #a #b, #c\n"
    .size	move_text, 15

    .type	binary_text,@object             # @binary_text
    .globl	binary_text
binary_text:
    .asciz	"    #a #b, #b, #c\n"
    .size	binary_text, 19

    .section	".note.GNU-stack","",@progbits
