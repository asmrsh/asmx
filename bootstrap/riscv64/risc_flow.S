    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_native_label               # -- Begin function asmx_native_label
    .p2align	1
    .type	asmx_native_label,@function
asmx_native_label:                      # @asmx_native_label
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    lbu	a1, 0(a0)
    li	a2, 46
    bne	a1, a2, .LBB0_2
# %bb.1:                                # %next.6
    addi	s0, a0, 1
    mv	a0, s0
    call	asmx_is_identifier
    bnez	a0, .LBB0_3
.LBB0_2:                                # %bb.invalid
    li	s0, 0
.LBB0_3:                                # %common.ret
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_native_label, .Lfunc_end0-asmx_native_label
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_table                 # -- Begin function asmx_risc_table
    .p2align	1
    .type	asmx_risc_table,@function
asmx_risc_table:                        # @asmx_risc_table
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
    mv	s0, a0
    lbu	a0, 0(a0)
    beqz	a0, .LBB1_4
# %bb.1:                                # %next.22.preheader
    mv	s1, a1
.LBB1_2:                                # %next.22
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB1_5
# %bb.3:                                # %next.29
                                        #   in Loop: Header=BB1_2 Depth=1
    lbu	a0, 20(s0)
    addi	s0, s0, 20
    bnez	a0, .LBB1_2
.LBB1_4:
    li	s0, 0
.LBB1_5:                                # %common.ret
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
.Lfunc_end1:
    .size	asmx_risc_table, .Lfunc_end1-asmx_risc_table
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_flow                  # -- Begin function asmx_risc_flow
    .p2align	1
    .type	asmx_risc_flow,@function
asmx_risc_flow:                         # @asmx_risc_flow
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
    sd	s6, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_remember_state
    mv	s1, a4
    mv	s3, a3
    mv	s2, a2
    li	a2, 2
    beq	a4, a2, .LBB2_2
# %bb.1:                                # %entry
.Lpcrel_hi1:
    auipc	a2, %got_pcrel_hi(rv_flow)
    ld	s4, %pcrel_lo(.Lpcrel_hi1)(a2)
    lbu	a2, 0(s4)
    bnez	a2, .LBB2_3
    j	.LBB2_38
.LBB2_2:
.Lpcrel_hi0:
    auipc	a2, %got_pcrel_hi(arm_flow)
    ld	s4, %pcrel_lo(.Lpcrel_hi0)(a2)
    lbu	a2, 0(s4)
    beqz	a2, .LBB2_38
.LBB2_3:                                # %next.22.i.preheader
    mv	s6, a0
    mv	s0, a1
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
    or	s5, a2, a0
.LBB2_4:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    mv	a1, s5
    call	asmx_streq
    bnez	a0, .LBB2_6
# %bb.5:                                # %next.29.i
                                        #   in Loop: Header=BB2_4 Depth=1
    lbu	a0, 20(s4)
    addi	s4, s4, 20
    bnez	a0, .LBB2_4
    j	.LBB2_39
.LBB2_6:                                # %asmx_risc_table.exit
    beqz	s4, .LBB2_38
# %bb.7:                                # %next.54
    lbu	a0, 16(s4)
    li	a1, 98
    addi	s4, s4, 8
    beq	a0, a1, .LBB2_20
# %bb.8:                                # %next.54
    li	a1, 100
    bne	a0, a1, .LBB2_27
# %bb.9:                                # %bb.binary_branch
    li	a0, 6
    bne	s3, a0, .LBB2_38
# %bb.10:                               # %next.130
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    beqz	a0, .LBB2_39
# %bb.11:                               # %next.137
    lbu	a1, 17(s2)
    lbu	a2, 16(s2)
    lbu	a3, 21(s2)
    lbu	a4, 22(s2)
    lbu	a5, 23(s2)
    lbu	a6, 20(s2)
    lbu	a7, 18(s2)
    lbu	t0, 19(s2)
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
    bne	a1, a2, .LBB2_38
# %bb.12:                               # %next.145
    mv	s3, a0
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
    or	a0, a0, a2
    call	asmx_rv_register
    beqz	a0, .LBB2_39
# %bb.13:                               # %next.152
    lbu	a1, 33(s2)
    lbu	a2, 32(s2)
    lbu	a3, 37(s2)
    lbu	a4, 38(s2)
    lbu	a5, 39(s2)
    lbu	a6, 36(s2)
    lbu	a7, 34(s2)
    lbu	t0, 35(s2)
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
    bne	a1, a2, .LBB2_38
# %bb.14:                               # %next.160
    lbu	a1, 41(s2)
    lbu	a2, 40(s2)
    lbu	a3, 45(s2)
    lbu	a4, 46(s2)
    lbu	a5, 47(s2)
    lbu	a6, 44(s2)
    lbu	a7, 42(s2)
    lbu	t0, 43(s2)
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
    or	s2, a2, a1
    lbu	a1, 0(s2)
    li	a2, 46
    bne	a1, a2, .LBB2_38
# %bb.15:                               # %next.6.i91
    mv	s5, a0
    addi	s2, s2, 1
    mv	a0, s2
    call	asmx_is_identifier
    mv	a1, a0
    li	a0, 0
    beqz	s2, .LBB2_39
# %bb.16:                               # %next.6.i91
    beqz	a1, .LBB2_39
# %bb.17:                               # %next.167
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 4(s0)
    sb	a5, 5(s0)
    sb	a6, 6(s0)
    sb	a7, 7(s0)
    sb	s4, 0(s0)
    sb	a1, 1(s0)
    sb	a2, 2(s0)
    sb	a3, 3(s0)
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s3, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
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
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    li	a4, 11
    sb	s2, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
    bne	s1, a4, .LBB2_41
# %bb.18:                               # %next.184
    lbu	a1, 0(s4)
    li	a2, 115
    mv	a0, s6
    beq	a1, a2, .LBB2_42
# %bb.19:                               # %next.184
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(flow_compare)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    j	.LBB2_26
.LBB2_20:                               # %bb.simple_jump
    li	a0, 2
    bne	s3, a0, .LBB2_38
# %bb.21:                               # %next.195
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    lbu	a0, 0(s1)
    li	a1, 46
    bne	a0, a1, .LBB2_38
# %bb.22:                               # %next.6.i102
    addi	s1, s1, 1
    mv	a0, s1
    call	asmx_is_identifier
    mv	a1, a0
    li	a0, 0
    beqz	s1, .LBB2_39
# %bb.23:                               # %next.6.i102
    beqz	a1, .LBB2_39
# %bb.24:                               # %next.202
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s4, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    srli	a0, s1, 8
    srli	a2, s1, 16
    srli	a3, s1, 24
    srli	a4, s1, 32
    srli	a5, s1, 40
    srli	a6, s1, 48
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(flow_jump)
    srli	t0, s1, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	t0, 15(s0)
    sb	s1, 8(s0)
    sb	a0, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
.LBB2_25:                               # %bb.render
    mv	a0, s6
.LBB2_26:                               # %bb.render
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB2_39
.LBB2_27:                               # %next.66
    li	a0, 4
    bne	s3, a0, .LBB2_38
# %bb.28:                               # %next.70
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 10(s2)
    lbu	a3, 11(s2)
    slli	a0, a0, 8
    lbu	a4, 13(s2)
    lbu	a5, 14(s2)
    lbu	a6, 15(s2)
    lbu	a7, 12(s2)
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
    or	a0, a0, a1
    bne	s1, a2, .LBB2_30
# %bb.29:                               # %next.74
    lbu	s3, 0(a0)
    addi	a1, s3, -121
    zext.b	a1, a1
    li	a2, 254
    bltu	a1, a2, .LBB2_38
    j	.LBB2_31
.LBB2_30:
    li	s3, 120
.LBB2_31:                               # %bb.single_register
    mv	a1, s3
    mv	a2, s0
    mv	a3, s1
    call	asmx_risc_operand
    beqz	a0, .LBB2_39
# %bb.32:                               # %next.96
    lbu	a1, 17(s2)
    lbu	a2, 16(s2)
    lbu	a3, 21(s2)
    lbu	a4, 22(s2)
    lbu	a5, 23(s2)
    lbu	a6, 20(s2)
    lbu	a7, 18(s2)
    lbu	t0, 19(s2)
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
    bne	a1, a2, .LBB2_38
# %bb.33:                               # %next.104
    lbu	a1, 25(s2)
    lbu	a2, 24(s2)
    lbu	a3, 29(s2)
    lbu	a4, 30(s2)
    lbu	a5, 31(s2)
    lbu	a6, 28(s2)
    lbu	a7, 26(s2)
    lbu	t0, 27(s2)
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
    or	s1, a2, a1
    lbu	a1, 0(s1)
    li	a2, 46
    bne	a1, a2, .LBB2_38
# %bb.34:                               # %next.6.i
    mv	s2, a0
    addi	s1, s1, 1
    mv	a0, s1
    call	asmx_is_identifier
    mv	a1, a0
    li	a0, 0
    beqz	s1, .LBB2_39
# %bb.35:                               # %next.6.i
    beqz	a1, .LBB2_39
# %bb.36:                               # %next.111
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s4, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 12(s0)
    sb	a4, 13(s0)
    sb	a5, 14(s0)
    sb	a6, 15(s0)
    sb	s2, 8(s0)
    sb	a0, 9(s0)
    sb	a1, 10(s0)
    sb	a2, 11(s0)
    srli	a0, s1, 8
    srli	a1, s1, 16
    srli	a2, s1, 24
    srli	a3, s1, 32
    srli	a4, s1, 40
    srli	a5, s1, 48
    srli	a6, s1, 56
    sb	a3, 20(s0)
    sb	a4, 21(s0)
    sb	a5, 22(s0)
    sb	a6, 23(s0)
    li	a3, 119
    sb	s1, 16(s0)
    sb	a0, 17(s0)
    sb	a1, 18(s0)
    sb	a2, 19(s0)
    beq	s3, a3, .LBB2_40
# %bb.37:                               # %next.111
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(flow_branch)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    j	.LBB2_25
.LBB2_38:
    li	a0, 0
.LBB2_39:                               # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.LBB2_40:
    .cfi_restore_state
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(flow_narrow_branch)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    j	.LBB2_25
.LBB2_41:
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(flow_compare)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    j	.LBB2_25
.LBB2_42:
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(flow_rv32_signed)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    j	.LBB2_26
.Lfunc_end2:
    .size	asmx_risc_flow, .Lfunc_end2-asmx_risc_flow
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_memory                # -- Begin function asmx_risc_memory
    .p2align	1
    .type	asmx_risc_memory,@function
asmx_risc_memory:                       # @asmx_risc_memory
    .cfi_startproc
# %bb.0:                                # %entry
    li	a5, 6
    bgeu	a3, a5, .LBB3_2
# %bb.1:
    li	a0, 0
    ret
.LBB3_2:                                # %next.230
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
    .cfi_remember_state
    li	a5, 2
    beq	a4, a5, .LBB3_4
# %bb.3:                                # %next.230
.Lpcrel_hi9:
    auipc	a5, %got_pcrel_hi(rv_mem)
    ld	s1, %pcrel_lo(.Lpcrel_hi9)(a5)
    lbu	a5, 0(s1)
    bnez	a5, .LBB3_5
    j	.LBB3_35
.LBB3_4:
.Lpcrel_hi8:
    auipc	a5, %got_pcrel_hi(arm_mem)
    ld	s1, %pcrel_lo(.Lpcrel_hi8)(a5)
    lbu	a5, 0(s1)
    beqz	a5, .LBB3_35
.LBB3_5:                                # %next.22.i.preheader
    mv	s8, a3
    mv	s7, a4
    mv	s4, a0
    mv	s0, a1
    lbu	a0, 5(a2)
    lbu	a1, 6(a2)
    lbu	a3, 7(a2)
    lbu	a4, 1(a2)
    lbu	a5, 2(a2)
    lbu	a6, 4(a2)
    lbu	a7, 3(a2)
    mv	s6, a2
    lbu	a2, 0(a2)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a0, a0, a6
    or	a1, a1, a3
    or	a2, a2, a4
    or	a3, a7, a5
    or	a0, a0, a1
    or	a2, a2, a3
    slli	a0, a0, 32
    or	s2, a0, a2
.LBB3_6:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB3_8
# %bb.7:                                # %next.29.i
                                        #   in Loop: Header=BB3_6 Depth=1
    lbu	a0, 20(s1)
    addi	s1, s1, 20
    bnez	a0, .LBB3_6
    j	.LBB3_36
.LBB3_8:                                # %asmx_risc_table.exit
    beqz	s1, .LBB3_35
# %bb.9:                                # %next.243
    mv	a0, s6
    lbu	a1, 17(s6)
    lbu	a2, 16(s6)
    lbu	a3, 21(s6)
    lbu	a4, 22(s6)
    lbu	a5, 23(s6)
    lbu	a6, 20(s6)
    lbu	a7, 18(s6)
    lbu	t0, 19(s6)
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
    bne	a1, a2, .LBB3_35
# %bb.10:                               # %next.255
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 10(a0)
    lbu	a4, 11(a0)
    lbu	a5, 13(a0)
    lbu	a6, 12(a0)
    lbu	a7, 14(a0)
    lbu	a0, 15(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a2, a5, a6
    slli	a7, a7, 16
    slli	a0, a0, 24
    or	a0, a0, a7
    lbu	s3, 16(s1)
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a0, a0, 32
    li	a2, 2
    addi	s5, s1, 8
    or	a0, a0, a1
    bne	s7, a2, .LBB3_21
# %bb.11:                               # %next.259
    lbu	a1, 0(a0)
    addi	a2, a1, -121
    zext.b	a2, a2
    li	a3, 254
    bltu	a2, a3, .LBB3_35
# %bb.12:                               # %next.270
    zext.b	s2, a1
    mv	a1, s2
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB3_36
# %bb.13:                               # %next.279
    lbu	a1, 0(a0)
    li	a2, 48
    beq	a1, a2, .LBB3_35
# %bb.14:                               # %next.285
    lbu	a2, 25(s6)
    lbu	a3, 24(s6)
    lbu	a4, 29(s6)
    lbu	a5, 30(s6)
    lbu	a6, 31(s6)
    lbu	a7, 28(s6)
    lbu	t0, 26(s6)
    lbu	t1, 27(s6)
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
    li	a3, 91
    bne	a2, a3, .LBB3_35
# %bb.15:                               # %next.293
    mv	s7, a0
    lbu	a0, 33(s6)
    lbu	a2, 32(s6)
    lbu	a3, 37(s6)
    lbu	a4, 38(s6)
    lbu	a5, 39(s6)
    lbu	a6, 36(s6)
    lbu	a7, 34(s6)
    lbu	a1, 35(s6)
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
    li	a1, 120
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB3_36
# %bb.16:                               # %next.303
    li	a1, 6
    beq	s8, a1, .LBB3_29
# %bb.17:                               # %next.303
    li	a3, 8
    bne	s8, a3, .LBB3_35
# %bb.18:                               # %next.311
    mv	a2, s6
    lbu	a3, 41(s6)
    lbu	a4, 40(s6)
    lbu	a5, 45(s6)
    lbu	a6, 46(s6)
    lbu	a7, 47(s6)
    lbu	t0, 44(s6)
    lbu	t1, 42(s6)
    lbu	t2, 43(s6)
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
    or	a3, a3, a4
    lbu	a3, 0(a3)
    li	a4, 44
    bne	a3, a4, .LBB3_35
# %bb.19:                               # %next.319
    mv	a1, s0
    mv	s8, a0
    lbu	a0, 49(a2)
    lbu	a3, 48(a2)
    lbu	a4, 53(a2)
    lbu	a5, 54(a2)
    lbu	a6, 55(a2)
    lbu	a7, 52(a2)
    lbu	t0, 50(a2)
    lbu	a2, 51(a2)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a2, a2, 24
    or	a2, a2, t0
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    lbu	a2, 0(a0)
    addi	a2, a2, -35
    seqz	s1, a2
    add	s1, s1, a0
    mv	a0, s1
    call	asmx_literal
    beqz	a0, .LBB3_36
# %bb.20:
    li	a3, 56
    mv	a1, s0
    mv	a2, s4
    mv	a0, s8
    j	.LBB3_30
.LBB3_21:                               # %bb.riscv
    li	a1, 7
    bne	s8, a1, .LBB3_35
# %bb.22:                               # %next.364
    call	asmx_rv_register
    beqz	a0, .LBB3_36
# %bb.23:                               # %next.369
    lbu	a1, 0(a0)
    li	a2, 48
    beq	a1, a2, .LBB3_35
# %bb.24:                               # %next.375
    mv	s2, a0
    lbu	a1, 25(s6)
    lbu	a2, 24(s6)
    lbu	a3, 29(s6)
    lbu	a4, 30(s6)
    lbu	a5, 31(s6)
    lbu	a6, 28(s6)
    lbu	a7, 26(s6)
    lbu	a0, 27(s6)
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
    or	s1, a2, a0
    mv	a0, s1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB3_36
# %bb.25:                               # %next.384
    lbu	a1, 33(s6)
    lbu	a2, 32(s6)
    lbu	a3, 37(s6)
    lbu	a4, 38(s6)
    lbu	a5, 39(s6)
    lbu	a6, 36(s6)
    lbu	a7, 34(s6)
    lbu	t0, 35(s6)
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
    bne	a1, a2, .LBB3_35
# %bb.26:                               # %next.392
    lbu	a1, 41(s6)
    lbu	a2, 40(s6)
    lbu	a3, 45(s6)
    lbu	a4, 46(s6)
    lbu	a5, 47(s6)
    lbu	a6, 44(s6)
    lbu	a7, 42(s6)
    lbu	a0, 43(s6)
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
    call	asmx_rv_register
    beqz	a0, .LBB3_36
# %bb.27:                               # %next.399
    lbu	a1, 49(s6)
    lbu	a2, 48(s6)
    lbu	a3, 53(s6)
    lbu	a4, 54(s6)
    lbu	a5, 55(s6)
    lbu	a6, 52(s6)
    lbu	a7, 50(s6)
    lbu	t0, 51(s6)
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
    bne	a1, a2, .LBB3_35
# %bb.28:                               # %next.407
    zext.b	a1, s3
    addi	s7, s7, -11
    addi	a1, a1, -116
    snez	a2, s7
    seqz	a1, a1
    or	s6, a2, a1
    mv	a1, s0
    mv	a2, s4
    mv	s7, s2
    j	.LBB3_39
.LBB3_29:
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(memory_zero)
    ld	s1, %pcrel_lo(.Lpcrel_hi10)(a1)
    li	a3, 40
    mv	a1, s0
    mv	a2, s4
.LBB3_30:                               # %bb.arm_end
    add	a3, a3, s6
    lbu	a4, 1(a3)
    lbu	a5, 0(a3)
    lbu	a6, 5(a3)
    lbu	a7, 6(a3)
    lbu	t0, 7(a3)
    lbu	t1, 4(a3)
    lbu	t2, 2(a3)
    lbu	a3, 3(a3)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	a3, a3, 24
    or	a3, a3, t2
    or	a5, a6, a5
    or	a3, a3, a4
    slli	a5, a5, 32
    or	a3, a3, a5
    lbu	a3, 0(a3)
    li	a4, 93
    bne	a3, a4, .LBB3_35
# %bb.31:                               # %next.346
    li	a3, 119
    li	s6, 1
    bne	s2, a3, .LBB3_39
# %bb.32:                               # %next.348
    zext.b	a3, s3
    li	a4, 114
    beq	a3, a4, .LBB3_37
# %bb.33:                               # %next.348
    li	a4, 117
    bne	a3, a4, .LBB3_38
# %bb.34:                               # %bb.narrow_store
.Lpcrel_hi12:
    auipc	a3, %got_pcrel_hi(memory_w_store)
    ld	s5, %pcrel_lo(.Lpcrel_hi12)(a3)
    j	.LBB3_39
.LBB3_35:
    li	a0, 0
.LBB3_36:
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
.LBB3_37:
    .cfi_restore_state
.Lpcrel_hi11:
    auipc	a3, %got_pcrel_hi(memory_w_load)
    ld	s5, %pcrel_lo(.Lpcrel_hi11)(a3)
    j	.LBB3_39
.LBB3_38:                               # %next.356
    addi	a3, a3, -115
    snez	s6, a3
.LBB3_39:                               # %bb.choose
    srli	a3, s5, 8
    srli	a4, s5, 16
    srli	a5, s5, 24
    srli	a6, s5, 32
    srli	a7, s5, 40
    srli	t0, s5, 48
    srli	t1, s5, 56
    sb	a6, 4(a1)
    sb	a7, 5(a1)
    sb	t0, 6(a1)
    sb	t1, 7(a1)
    sb	s5, 0(a1)
    sb	a3, 1(a1)
    sb	a4, 2(a1)
    sb	a5, 3(a1)
    srli	a3, s7, 8
    srli	a4, s7, 16
    srli	a5, s7, 24
    srli	a6, s7, 32
    srli	a7, s7, 40
    srli	t0, s7, 48
    srli	t1, s7, 56
    sb	a6, 12(a1)
    sb	a7, 13(a1)
    sb	t0, 14(a1)
    sb	t1, 15(a1)
    sb	s7, 8(a1)
    sb	a3, 9(a1)
    sb	a4, 10(a1)
    sb	a5, 11(a1)
    srli	a3, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    srli	t1, a0, 56
    sb	a6, 20(a1)
    sb	a7, 21(a1)
    sb	t0, 22(a1)
    sb	t1, 23(a1)
    sb	a0, 16(a1)
    sb	a3, 17(a1)
    sb	a4, 18(a1)
    sb	a5, 19(a1)
    srli	a0, s1, 8
    srli	a3, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    sb	a5, 28(a1)
    sb	a6, 29(a1)
    sb	a7, 30(a1)
    sb	t0, 31(a1)
    andi	a5, s3, 254
    li	a6, 116
    sb	s1, 24(a1)
    sb	a0, 25(a1)
    sb	a3, 26(a1)
    sb	a4, 27(a1)
    beq	a5, a6, .LBB3_41
# %bb.40:                               # %bb.choose
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(memory_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    j	.LBB3_42
.LBB3_41:
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(memory_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
.LBB3_42:                               # %bb.choose
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a2, a0
    li	a0, 1
    bnez	s6, .LBB3_36
# %bb.43:                               # %next.448
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(memory_w_sign)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
    j	.LBB3_36
.Lfunc_end3:
    .size	asmx_risc_memory, .Lfunc_end3-asmx_risc_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc_full            # -- Begin function asmx_lower_risc_full
    .p2align	1
    .type	asmx_lower_risc_full,@function
asmx_lower_risc_full:                   # @asmx_lower_risc_full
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
    .cfi_remember_state
    mv	s0, a4
    mv	s1, a3
    mv	s2, a2
    mv	s3, a1
    mv	s4, a0
    call	asmx_lower_risc
    bnez	a0, .LBB4_3
# %bb.1:                                # %next.477
    mv	a0, s4
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    mv	a4, s0
    call	asmx_risc_flow
    beqz	a0, .LBB4_4
# %bb.2:
    li	a0, 1
.LBB4_3:                                # %bb.done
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
.LBB4_4:                                # %next.490
    .cfi_restore_state
    mv	a0, s4
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    mv	a4, s0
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
    tail	asmx_risc_memory
.Lfunc_end4:
    .size	asmx_lower_risc_full, .Lfunc_end4-asmx_lower_risc_full
    .cfi_endproc
                                        # -- End function
    .type	arm_flow,@object                # @arm_flow
    .section	.rodata,"a",@progbits
    .globl	arm_flow
arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_flow, 80

    .type	rv_flow,@object                 # @rv_flow
    .globl	rv_flow
rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_flow, 200

    .type	arm_mem,@object                 # @arm_mem
    .globl	arm_mem
arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_mem, 240

    .type	rv_mem,@object                  # @rv_mem
    .globl	rv_mem
rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_mem, 240

    .type	flow_jump,@object               # @flow_jump
    .globl	flow_jump
flow_jump:
    .asciz	"    #a asmx_bb_#b\n"
    .size	flow_jump, 19

    .type	flow_branch,@object             # @flow_branch
    .globl	flow_branch
flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"
    .size	flow_branch, 23

    .type	flow_narrow_branch,@object      # @flow_narrow_branch
    .globl	flow_narrow_branch
flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"
    .size	flow_narrow_branch, 56

    .type	flow_rv32_signed,@object        # @flow_rv32_signed
    .globl	flow_rv32_signed
flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_rv32_signed, 155

    .type	flow_compare,@object            # @flow_compare
    .globl	flow_compare
flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_compare, 57

    .type	memory_load,@object             # @memory_load
    .globl	memory_load
memory_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	memory_load, 19

    .type	memory_store,@object            # @memory_store
    .globl	memory_store
memory_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	memory_store, 19

    .type	memory_zero,@object             # @memory_zero
    .globl	memory_zero
memory_zero:
    .asciz	"0"
    .size	memory_zero, 2

    .type	memory_w_load,@object           # @memory_w_load
    .globl	memory_w_load
memory_w_load:
    .asciz	"load32"
    .size	memory_w_load, 7

    .type	memory_w_store,@object          # @memory_w_store
    .globl	memory_w_store
memory_w_store:
    .asciz	"store32"
    .size	memory_w_store, 8

    .type	memory_w_sign,@object           # @memory_w_sign
    .globl	memory_w_sign
memory_w_sign:
    .asciz	"    mov32 #b, #b\n"
    .size	memory_w_sign, 18

    .section	".note.GNU-stack","",@progbits
