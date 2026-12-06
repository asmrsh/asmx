    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_native_data_section        # -- Begin function asmx_native_data_section
    .p2align	1
    .type	asmx_native_data_section,@function
asmx_native_data_section:               # @asmx_native_data_section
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
    mv	s0, a0
    lbu	a0, 0(a0)
    li	s3, 46
    bne	a0, s3, .LBB0_6
# %bb.1:                                # %next.11.preheader
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(native_data_sections)
    ld	s1, %pcrel_lo(.Lpcrel_hi0)(a0)
    addi	s4, s1, 9
    j	.LBB0_3
.LBB0_2:                                # %bb.advance
                                        #   in Loop: Header=BB0_3 Depth=1
    lbu	a0, 0(s4)
    mv	s1, s4
    addi	s4, s4, 9
    beqz	a0, .LBB0_7
.LBB0_3:                                # %next.11
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    call	strlen
    mv	s2, a0
    mv	a0, s0
    mv	a1, s1
    mv	a2, s2
    call	strncmp
    bnez	a0, .LBB0_2
# %bb.4:                                # %next.23
                                        #   in Loop: Header=BB0_3 Depth=1
    add	s2, s2, s0
    lbu	a1, 0(s2)
    li	a0, 1
    beqz	a1, .LBB0_7
# %bb.5:                                # %next.23
                                        #   in Loop: Header=BB0_3 Depth=1
    bne	a1, s3, .LBB0_2
    j	.LBB0_7
.LBB0_6:
    li	a0, 0
.LBB0_7:                                # %common.ret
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
.Lfunc_end0:
    .size	asmx_native_data_section, .Lfunc_end0-asmx_native_data_section
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_data_line           # -- Begin function asmx_native_data_line
    .p2align	1
    .type	asmx_native_data_line,@function
asmx_native_data_line:                  # @asmx_native_data_line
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
    mv	s0, a2
    mv	s3, a1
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
    or	s2, a2, a0
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(native_data_section_directive)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB1_3
# %bb.1:                                # %next.52
    li	a0, 2
    bgeu	s3, a0, .LBB1_9
.LBB1_2:                                # %bb.invalid
    li	a0, -1
    j	.LBB1_25
.LBB1_3:                                # %bb.direct_section
    lbu	a0, 0(s2)
    li	s6, 46
    bne	a0, s6, .LBB1_15
# %bb.4:                                # %next.11.i33.preheader
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(native_data_sections)
    ld	s4, %pcrel_lo(.Lpcrel_hi5)(a0)
    addi	s7, s4, 9
    j	.LBB1_6
.LBB1_5:                                # %bb.advance.i39
                                        #   in Loop: Header=BB1_6 Depth=1
    lbu	a0, 0(s7)
    mv	s4, s7
    addi	s7, s7, 9
    beqz	a0, .LBB1_15
.LBB1_6:                                # %next.11.i33
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    call	strlen
    mv	s5, a0
    mv	a0, s2
    mv	a1, s4
    mv	a2, s5
    call	strncmp
    bnez	a0, .LBB1_5
# %bb.7:                                # %next.23.i45
                                        #   in Loop: Header=BB1_6 Depth=1
    add	s5, s5, s2
    lbu	a0, 0(s5)
    beqz	a0, .LBB1_24
# %bb.8:                                # %next.23.i45
                                        #   in Loop: Header=BB1_6 Depth=1
    bne	a0, s6, .LBB1_5
    j	.LBB1_24
.LBB1_9:                                # %next.56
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
    lbu	a0, 0(s1)
    li	s4, 46
    bne	a0, s4, .LBB1_18
# %bb.10:                               # %next.11.i.preheader
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(native_data_sections)
    ld	s2, %pcrel_lo(.Lpcrel_hi2)(a0)
    addi	s5, s2, 9
    j	.LBB1_12
.LBB1_11:                               # %bb.advance.i
                                        #   in Loop: Header=BB1_12 Depth=1
    lbu	a0, 0(s5)
    mv	s2, s5
    addi	s5, s5, 9
    beqz	a0, .LBB1_18
.LBB1_12:                               # %next.11.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    call	strlen
    mv	s3, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s3
    call	strncmp
    bnez	a0, .LBB1_11
# %bb.13:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    add	s3, s3, s1
    lbu	a0, 0(s3)
    beqz	a0, .LBB1_24
# %bb.14:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    bne	a0, s4, .LBB1_11
    j	.LBB1_24
.LBB1_15:                               # %next.86
    beqz	s0, .LBB1_21
# %bb.16:                               # %next.88
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(native_data_text_section)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB1_22
# %bb.17:
    li	a0, 2
    j	.LBB1_25
.LBB1_18:                               # %next.63
    beqz	s0, .LBB1_21
# %bb.19:                               # %next.65
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(native_data_stack)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s1
    call	asmx_streq
    mv	a1, a0
    li	a0, 2
    bnez	a1, .LBB1_25
# %bb.20:                               # %next.73
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(native_data_stack_quoted)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s1
    call	asmx_streq
    mv	a1, a0
    li	a0, 2
    bnez	a1, .LBB1_25
    j	.LBB1_2
.LBB1_21:
    li	a0, 0
    j	.LBB1_25
.LBB1_22:                               # %next.96
    li	a0, 2
    bne	s3, a0, .LBB1_26
# %bb.23:                               # %next.100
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
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 58
    bne	a0, a1, .LBB1_26
.LBB1_24:                               # %common.ret.loopexit69
    li	a0, 1
.LBB1_25:                               # %common.ret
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
.LBB1_26:                               # %next.113.preheader
    .cfi_restore_state
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(native_data_directives)
    ld	s0, %pcrel_lo(.Lpcrel_hi7)(a0)
.LBB1_27:                               # %next.113
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB1_24
# %bb.28:                               # %next.120
                                        #   in Loop: Header=BB1_27 Depth=1
    mv	a0, s0
    call	strlen
    add	a0, a0, s0
    lbu	a1, 1(a0)
    addi	s0, a0, 1
    bnez	a1, .LBB1_27
    j	.LBB1_2
.Lfunc_end1:
    .size	asmx_native_data_line, .Lfunc_end1-asmx_native_data_line
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_data_address         # -- Begin function asmx_lower_data_address
    .p2align	1
    .type	asmx_lower_data_address,@function
asmx_lower_data_address:                # @asmx_lower_data_address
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
    mv	s1, a2
    li	a2, 4
    bne	a3, a2, .LBB2_12
# %bb.1:                                # %next.141
    mv	s4, a4
    mv	s3, a0
    mv	s0, a1
    li	a2, 2
    beq	a4, a2, .LBB2_3
# %bb.2:                                # %next.141
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(native_data_rv_adr)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    j	.LBB2_4
.LBB2_3:
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(native_data_a64_adr)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a0)
.LBB2_4:                                # %next.141
    lbu	a0, 1(s1)
    lbu	a2, 0(s1)
    lbu	a3, 5(s1)
    lbu	a4, 6(s1)
    lbu	a5, 7(s1)
    lbu	a6, 4(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    call	asmx_streq
    beqz	a0, .LBB2_13
# %bb.5:                                # %next.158
    lbu	a0, 17(s1)
    lbu	a1, 16(s1)
    lbu	a2, 21(s1)
    lbu	a3, 22(s1)
    lbu	a4, 23(s1)
    lbu	a5, 20(s1)
    lbu	a6, 18(s1)
    lbu	a7, 19(s1)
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
    bne	a0, a1, .LBB2_12
# %bb.6:                                # %next.166
    lbu	a0, 25(s1)
    lbu	a1, 24(s1)
    lbu	a2, 29(s1)
    lbu	a3, 30(s1)
    lbu	a4, 31(s1)
    lbu	a5, 28(s1)
    lbu	a6, 26(s1)
    lbu	a7, 27(s1)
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
    mv	a0, s2
    call	asmx_is_data_name
    beqz	a0, .LBB2_13
# %bb.7:                                # %next.173
    lbu	a0, 9(s1)
    lbu	a1, 8(s1)
    lbu	a2, 10(s1)
    lbu	a3, 11(s1)
    slli	a0, a0, 8
    lbu	a4, 13(s1)
    lbu	a5, 14(s1)
    lbu	a6, 15(s1)
    lbu	a7, 12(s1)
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
    bne	s4, a2, .LBB2_11
# %bb.8:                                # %bb.a64
    li	a1, 120
    mv	a2, s0
    call	asmx_arm_register
    mv	a1, a0
    beqz	a0, .LBB2_12
.LBB2_9:                                # %next.188
    mv	a0, s3
    lbu	a2, 0(a1)
    li	a3, 48
    bne	a2, a3, .LBB2_14
# %bb.10:                               # %bb.skip
    sb	zero, 0(a0)
    li	a0, 1
    j	.LBB2_13
.LBB2_11:                               # %next.177
    call	asmx_rv_register
    mv	a1, a0
    bnez	a0, .LBB2_9
.LBB2_12:
    li	a0, 0
.LBB2_13:                               # %common.ret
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
.LBB2_14:                               # %next.194
    .cfi_restore_state
    srli	a3, a1, 8
    srli	a4, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a6, 12(s0)
    sb	a7, 13(s0)
    sb	t0, 14(s0)
    sb	t1, 15(s0)
    sb	a1, 8(s0)
    sb	a3, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(native_data_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    mv	a2, s0
    mv	a3, s2
    call	asmx_render
    li	a0, 1
    j	.LBB2_13
.Lfunc_end2:
    .size	asmx_lower_data_address, .Lfunc_end2-asmx_lower_data_address
    .cfi_endproc
                                        # -- End function
    .globl	native_data_character           # -- Begin function native_data_character
    .p2align	1
    .type	native_data_character,@function
native_data_character:                  # @native_data_character
# %bb.0:                                # %entry
    slli	a1, a1, 3
    add	a0, a0, a1
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	a0, 3(a0)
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
    lbu	a0, 0(a0)
    ret
.Lfunc_end3:
    .size	native_data_character, .Lfunc_end3-native_data_character
                                        # -- End function
    .globl	asmx_arm_page_begin             # -- Begin function asmx_arm_page_begin
    .p2align	1
    .type	asmx_arm_page_begin,@function
asmx_arm_page_begin:                    # @asmx_arm_page_begin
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
    mv	s0, a3
    mv	s1, a1
    li	a1, 7
    mv	s3, a0
    beq	s1, a1, .LBB4_2
# %bb.1:                                # %entry
    li	a0, 4
    bne	s1, a0, .LBB4_6
.LBB4_2:                                # %next.236
    mv	s2, a2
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
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(native_data_adrp)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_7
# %bb.3:                                # %next.246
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
    bne	a0, a1, .LBB4_6
# %bb.4:                                # %next.254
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
    li	a1, 120
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB4_7
# %bb.5:                                # %next.264
    lbu	a1, 0(a0)
    li	a2, 48
    bne	a1, a2, .LBB4_8
.LBB4_6:
    li	a0, 0
.LBB4_7:                                # %common.ret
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
.LBB4_8:                                # %next.270
    .cfi_restore_state
    li	a2, 7
    addi	a1, s3, 24
    bne	s1, a2, .LBB4_13
# %bb.9:                                # %next.272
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
    li	a2, 58
    bne	a1, a2, .LBB4_6
# %bb.10:                               # %next.280
    mv	s4, a0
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
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(native_data_got)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_7
# %bb.11:                               # %next.290
    lbu	a0, 41(s3)
    lbu	a1, 40(s3)
    lbu	a2, 45(s3)
    lbu	a3, 46(s3)
    lbu	a4, 47(s3)
    lbu	a5, 44(s3)
    lbu	a6, 42(s3)
    lbu	a7, 43(s3)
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
    bne	a0, a1, .LBB4_6
# %bb.12:                               # %next.298
    addi	a1, s3, 48
    j	.LBB4_14
.LBB4_13:
    mv	s4, a0
.LBB4_14:                               # %bb.save_symbol
    lbu	a0, 1(a1)
    lbu	a2, 0(a1)
    lbu	a3, 5(a1)
    lbu	a4, 6(a1)
    lbu	a5, 7(a1)
    lbu	a6, 4(a1)
    lbu	a7, 2(a1)
    lbu	a1, 3(a1)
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
    or	s3, a2, a0
    mv	a0, s3
    call	asmx_is_data_name
    beqz	a0, .LBB4_7
# %bb.15:                               # %next.307
    addi	s1, s1, -7
    seqz	s1, s1
    mv	a0, s3
    call	strlen
    addi	a2, a0, 1
    mv	a0, s2
    mv	a1, s3
    call	memcpy
    sb	s1, 40(s0)
    mv	a0, s4
    j	.LBB4_7
.Lfunc_end4:
    .size	asmx_arm_page_begin, .Lfunc_end4-asmx_arm_page_begin
    .cfi_endproc
                                        # -- End function
    .globl	native_data_lo_address          # -- Begin function native_data_lo_address
    .p2align	1
    .type	native_data_lo_address,@function
native_data_lo_address:                 # @native_data_lo_address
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
    mv	s1, a4
    mv	s0, a3
    mv	s2, a2
    slli	a1, a1, 3
    add	s3, a1, a0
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
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB5_9
# %bb.1:                                # %next.343
    mv	a1, a0
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB5_9
# %bb.2:                                # %next.350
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB5_9
# %bb.3:                                # %next.361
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
    li	a1, 58
    bne	a0, a1, .LBB5_9
# %bb.4:                                # %next.372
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
    lbu	a2, 40(s1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    or	a0, a0, a4
    or	a1, a1, a3
    slli	a0, a0, 32
    or	a0, a0, a1
    beqz	a2, .LBB5_6
# %bb.5:                                # %next.372
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(native_data_got_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    call	asmx_streq
    bnez	a0, .LBB5_7
    j	.LBB5_9
.LBB5_6:
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(native_data_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    call	asmx_streq
    beqz	a0, .LBB5_9
.LBB5_7:                                # %next.392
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
    li	a1, 58
    bne	a0, a1, .LBB5_9
# %bb.8:                                # %next.403
    lbu	a0, 41(s3)
    lbu	a1, 40(s3)
    lbu	a2, 45(s3)
    lbu	a3, 46(s3)
    lbu	a4, 47(s3)
    lbu	a5, 44(s3)
    lbu	a6, 42(s3)
    lbu	a7, 43(s3)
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
    tail	asmx_streq
.LBB5_9:                                # %common.ret
    .cfi_restore_state
    li	a0, 0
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
.Lfunc_end5:
    .size	native_data_lo_address, .Lfunc_end5-native_data_lo_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_page_pair              # -- Begin function asmx_arm_page_pair
    .p2align	1
    .type	asmx_arm_page_pair,@function
asmx_arm_page_pair:                     # @asmx_arm_page_pair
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
    .cfi_remember_state
    mv	s0, a4
    mv	s2, a2
    mv	s1, a1
    lbu	a1, 5(a2)
    lbu	a2, 1(a2)
    lbu	a4, 0(s2)
    lbu	a6, 4(s2)
    lbu	a7, 6(s2)
    lbu	t0, 7(s2)
    lbu	t1, 2(s2)
    lbu	t2, 3(s2)
    slli	a2, a2, 8
    slli	a1, a1, 8
    or	a2, a2, a4
    or	a1, a1, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
    lbu	a6, 40(s1)
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t2, t1
    or	a1, a1, a4
    or	a2, a7, a2
    slli	a1, a1, 32
    or	s6, a1, a2
    beqz	a6, .LBB6_9
# %bb.1:                                # %bb.got_load
    li	a1, 11
    bne	a3, a1, .LBB6_64
# %bb.2:                                # %next.493
    mv	s3, a5
    mv	s4, a0
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(native_data_ldr)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.3:                                # %next.501
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB6_65
# %bb.4:                                # %next.343.i117
    mv	a1, a0
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.5:                                # %next.350.i120
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.6:                                # %next.361.i130
    lbu	a0, 49(s2)
    lbu	a1, 48(s2)
    lbu	a2, 53(s2)
    lbu	a3, 54(s2)
    lbu	a4, 55(s2)
    lbu	a5, 52(s2)
    lbu	a6, 50(s2)
    lbu	a7, 51(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.7:                                # %next.372.i139
    lbu	a0, 61(s2)
    lbu	a1, 57(s2)
    lbu	a2, 56(s2)
    lbu	a3, 60(s2)
    lbu	a4, 62(s2)
    lbu	a5, 63(s2)
    lbu	a6, 58(s2)
    lbu	a7, 59(s2)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	a2, 40(s1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    or	a0, a0, a4
    or	a1, a1, a3
    slli	a0, a0, 32
    or	a0, a0, a1
    beqz	a2, .LBB6_27
# %bb.8:                                # %next.372.i139
.Lpcrel_hi21:
    auipc	a1, %got_pcrel_hi(native_data_got_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a1)
    j	.LBB6_28
.LBB6_9:                                # %next.428
    mv	s5, a3
    mv	s4, a5
    mv	s3, a0
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(native_data_a64_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB6_17
# %bb.10:                               # %next.436
    li	a0, 9
    bne	s5, a0, .LBB6_64
# %bb.11:                               # %next.440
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
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB6_65
# %bb.12:                               # %next.343.i
    mv	a1, a0
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.13:                               # %next.350.i
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.14:                               # %next.361.i
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.15:                               # %next.372.i
    lbu	a0, 53(s2)
    lbu	a1, 49(s2)
    lbu	a2, 48(s2)
    lbu	a3, 52(s2)
    lbu	a4, 54(s2)
    lbu	a5, 55(s2)
    lbu	a6, 50(s2)
    lbu	a7, 51(s2)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	a2, 40(s1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    or	a0, a0, a4
    or	a1, a1, a3
    slli	a0, a0, 32
    or	a0, a0, a1
    beqz	a2, .LBB6_37
# %bb.16:                               # %next.372.i
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(native_data_got_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB6_38
.LBB6_17:                               # %bb.transfer
    li	a0, 11
    bne	s5, a0, .LBB6_64
# %bb.18:                               # %next.575.preheader
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(native_data_a64_memory)
    ld	s5, %pcrel_lo(.Lpcrel_hi23)(a0)
.LBB6_19:                               # %next.575
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s5
    mv	a1, s6
    call	asmx_streq
    bnez	a0, .LBB6_21
# %bb.20:                               # %next.582
                                        #   in Loop: Header=BB6_19 Depth=1
    lbu	a0, 8(s5)
    addi	s5, s5, 8
    bnez	a0, .LBB6_19
    j	.LBB6_65
.LBB6_21:                               # %bb.read_transfer
    lbu	a0, 37(s2)
    lbu	a1, 33(s2)
    lbu	a2, 32(s2)
    lbu	a3, 36(s2)
    lbu	a4, 38(s2)
    lbu	a5, 39(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	s5, 6(s5)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a0, a0, a1
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB6_65
# %bb.22:                               # %next.343.i192
    mv	a1, a0
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.23:                               # %next.350.i195
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.24:                               # %next.361.i205
    lbu	a0, 49(s2)
    lbu	a1, 48(s2)
    lbu	a2, 53(s2)
    lbu	a3, 54(s2)
    lbu	a4, 55(s2)
    lbu	a5, 52(s2)
    lbu	a6, 50(s2)
    lbu	a7, 51(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.25:                               # %next.372.i214
    lbu	a0, 61(s2)
    lbu	a1, 57(s2)
    lbu	a2, 56(s2)
    lbu	a3, 60(s2)
    lbu	a4, 62(s2)
    lbu	a5, 63(s2)
    lbu	a6, 58(s2)
    lbu	a7, 59(s2)
    slli	a1, a1, 8
    slli	a0, a0, 8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    lbu	a2, 40(s1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    or	a0, a0, a4
    or	a1, a1, a3
    slli	a0, a0, 32
    or	a0, a0, a1
    beqz	a2, .LBB6_50
# %bb.26:                               # %next.372.i214
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(native_data_got_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    j	.LBB6_51
.LBB6_27:
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(native_data_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
.LBB6_28:                               # %next.372.i139
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.29:                               # %next.392.i151
    lbu	a0, 65(s2)
    lbu	a1, 64(s2)
    lbu	a2, 69(s2)
    lbu	a3, 70(s2)
    lbu	a4, 71(s2)
    lbu	a5, 68(s2)
    lbu	a6, 66(s2)
    lbu	a7, 67(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.30:                               # %native_data_lo_address.exit165
    lbu	a0, 73(s2)
    lbu	a1, 72(s2)
    lbu	a2, 77(s2)
    lbu	a3, 78(s2)
    lbu	a4, 79(s2)
    lbu	a5, 76(s2)
    lbu	a6, 74(s2)
    lbu	a7, 75(s2)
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
    mv	a1, s3
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.31:                               # %next.513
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
    bne	a0, a1, .LBB6_64
# %bb.32:                               # %next.521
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
    lbu	a0, 0(a0)
    li	a1, 91
    bne	a0, a1, .LBB6_64
# %bb.33:                               # %next.529
    lbu	a0, 81(s2)
    lbu	a1, 80(s2)
    lbu	a2, 85(s2)
    lbu	a3, 86(s2)
    lbu	a4, 87(s2)
    lbu	a5, 84(s2)
    lbu	a6, 82(s2)
    lbu	a7, 83(s2)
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
    li	a1, 93
    bne	a0, a1, .LBB6_64
# %bb.34:                               # %next.537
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
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB6_65
# %bb.35:                               # %next.547
    mv	s2, a0
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB6_64
# %bb.36:                               # %next.553
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 12(s1)
    sb	a4, 13(s1)
    sb	a5, 14(s1)
    sb	a6, 15(s1)
    sb	s2, 8(s1)
    sb	a0, 9(s1)
    sb	a1, 10(s1)
    sb	a2, 11(s1)
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(native_data_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, s4
    mv	a2, s1
    mv	a3, s3
    j	.LBB6_45
.LBB6_37:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(native_data_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB6_38:                               # %next.372.i
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.39:                               # %next.392.i
    lbu	a0, 57(s2)
    lbu	a1, 56(s2)
    lbu	a2, 61(s2)
    lbu	a3, 62(s2)
    lbu	a4, 63(s2)
    lbu	a5, 60(s2)
    lbu	a6, 58(s2)
    lbu	a7, 59(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.40:                               # %native_data_lo_address.exit
    lbu	a0, 65(s2)
    lbu	a1, 64(s2)
    lbu	a2, 69(s2)
    lbu	a3, 70(s2)
    lbu	a4, 71(s2)
    lbu	a5, 68(s2)
    lbu	a6, 66(s2)
    lbu	a7, 67(s2)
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
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.41:                               # %next.452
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
    bne	a0, a1, .LBB6_64
# %bb.42:                               # %next.460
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
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    beqz	a0, .LBB6_65
# %bb.43:                               # %next.470
    mv	s2, a0
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB6_48
# %bb.44:                               # %next.476
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 12(s1)
    sb	a4, 13(s1)
    sb	a5, 14(s1)
    sb	a6, 15(s1)
    sb	s2, 8(s1)
    sb	a0, 9(s1)
    sb	a1, 10(s1)
    sb	a2, 11(s1)
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(native_data_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
    mv	a0, s3
    mv	a2, s1
    mv	a3, s4
.LBB6_45:                               # %next.727
    call	asmx_render
.LBB6_46:                               # %next.727
    mv	s3, a0
.LBB6_47:                               # %next.727
    mv	a0, s0
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB6_49
.LBB6_48:                               # %bb.kill_page
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(native_data_page_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    mv	a0, s3
    mv	a2, s1
    mv	a3, s0
    call	asmx_render
.LBB6_49:                               # %common.ret
    li	a0, 1
    j	.LBB6_65
.LBB6_50:
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(native_data_lo12)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
.LBB6_51:                               # %next.372.i214
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.52:                               # %next.392.i226
    lbu	a0, 65(s2)
    lbu	a1, 64(s2)
    lbu	a2, 69(s2)
    lbu	a3, 70(s2)
    lbu	a4, 71(s2)
    lbu	a5, 68(s2)
    lbu	a6, 66(s2)
    lbu	a7, 67(s2)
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
    bne	a0, a1, .LBB6_64
# %bb.53:                               # %native_data_lo_address.exit240
    lbu	a0, 73(s2)
    lbu	a1, 72(s2)
    lbu	a2, 77(s2)
    lbu	a3, 78(s2)
    lbu	a4, 79(s2)
    lbu	a5, 76(s2)
    lbu	a6, 74(s2)
    lbu	a7, 75(s2)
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
    call	asmx_streq
    beqz	a0, .LBB6_65
# %bb.54:                               # %next.602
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
    bne	a0, a1, .LBB6_64
# %bb.55:                               # %next.610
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
    lbu	a0, 0(a0)
    li	a1, 91
    bne	a0, a1, .LBB6_64
# %bb.56:                               # %next.618
    lbu	a0, 81(s2)
    lbu	a1, 80(s2)
    lbu	a2, 85(s2)
    lbu	a3, 86(s2)
    lbu	a4, 87(s2)
    lbu	a5, 84(s2)
    lbu	a6, 82(s2)
    lbu	a7, 83(s2)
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
    li	a1, 93
    bne	a0, a1, .LBB6_64
# %bb.57:                               # %next.626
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
    lbu	a1, 0(a0)
    addi	a2, a1, -119
    zext.b	a3, a2
    li	a4, 2
    andi	a2, s5, 7
    bgeu	a3, a4, .LBB6_59
# %bb.58:                               # %bb.integer_transfer
    mv	s7, a2
    zext.b	a1, a1
    addi	a2, a1, -119
    seqz	s9, a2
    mv	a2, s1
    call	asmx_arm_register
    j	.LBB6_61
.LBB6_59:                               # %next.639
    bnez	a2, .LBB6_64
# %bb.60:                               # %next.641
    mv	s7, a2
    zext.b	a1, a1
    addi	a1, a1, -115
    seqz	s9, a1
    xori	a1, s9, 5
    mv	a2, s1
    call	asmx_arm_float_register
.LBB6_61:                               # %bb.native_width
    mv	s2, a0
    beqz	a0, .LBB6_64
# %bb.62:                               # %next.661
    lbu	s8, 0(s2)
    li	a0, 48
    andi	s6, s5, 8
    bne	s8, a0, .LBB6_66
# %bb.63:                               # %next.661
    bnez	s6, .LBB6_66
.LBB6_64:
    li	a0, 0
.LBB6_65:                               # %common.ret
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB6_66:                               # %next.672
    .cfi_restore_state
    bnez	s9, .LBB6_68
# %bb.67:                               # %next.672
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(native_data_width64)
    ld	s5, %pcrel_lo(.Lpcrel_hi27)(a0)
    j	.LBB6_69
.LBB6_68:
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(native_data_width32)
    ld	s5, %pcrel_lo(.Lpcrel_hi26)(a0)
.LBB6_69:                               # %next.672
    li	a1, 1
    li	a0, 0
    blt	a1, s7, .LBB6_73
# %bb.70:                               # %next.672
    beqz	s7, .LBB6_77
# %bb.71:                               # %next.672
    li	a1, 1
    bne	s7, a1, .LBB6_65
# %bb.72:                               # %bb.byte
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(native_data_width8)
    ld	s5, %pcrel_lo(.Lpcrel_hi28)(a0)
    j	.LBB6_77
.LBB6_73:                               # %next.672
    li	a1, 2
    beq	s7, a1, .LBB6_76
# %bb.74:                               # %next.672
    li	a1, 3
    bne	s7, a1, .LBB6_65
# %bb.75:                               # %bb.signed
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(native_data_signed32)
    ld	s5, %pcrel_lo(.Lpcrel_hi30)(a0)
    j	.LBB6_77
.LBB6_76:                               # %bb.half
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(native_data_width16)
    ld	s5, %pcrel_lo(.Lpcrel_hi29)(a0)
.LBB6_77:                               # %bb.emit
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(native_data_address_temp)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a0)
    mv	a0, s3
    mv	a2, s1
    mv	a3, s4
    call	asmx_render
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 12(s1)
    sb	a5, 13(s1)
    sb	a6, 14(s1)
    sb	a7, 15(s1)
    sb	s2, 8(s1)
    sb	a1, 9(s1)
    sb	a2, 10(s1)
    sb	a3, 11(s1)
    beqz	s6, .LBB6_79
# %bb.78:                               # %bb.emit
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(native_data_page_store)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    j	.LBB6_80
.LBB6_79:
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(native_data_page_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
.LBB6_80:                               # %bb.emit
    mv	a2, s1
    mv	a3, s5
    call	asmx_render
    li	a1, 118
    mv	s3, a0
    bne	s8, a1, .LBB6_83
# %bb.81:                               # %bb.emit
    bnez	s6, .LBB6_83
# %bb.82:                               # %next.717
    li	a3, 2
    mv	a0, s3
    mv	a1, s1
    mv	a2, s2
    call	asmx_arm_vector_low
    j	.LBB6_46
.LBB6_83:                               # %bb.join
    beqz	s6, .LBB6_47
    j	.LBB6_48
.Lfunc_end6:
    .size	asmx_arm_page_pair, .Lfunc_end6-asmx_arm_page_pair
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_address          # -- Begin function asmx_lower_arm_address
    .p2align	1
    .type	asmx_lower_arm_address,@function
asmx_lower_arm_address:                 # @asmx_lower_arm_address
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
    mv	s2, a4
    mv	s4, a3
    mv	s0, a1
    mv	s1, a2
    mv	s3, a0
    addi	s6, a1, 256
    mv	a0, a2
    mv	a1, a3
    mv	a2, s6
    mv	a3, s0
    call	asmx_arm_page_begin
    beqz	a0, .LBB7_4
# %bb.1:                                # %next.764
    mv	s5, a0
    lbu	a3, 40(s0)
    mv	a0, s2
    mv	a1, s5
    mv	a2, s6
    call	asmx_remember_address
    beqz	a0, .LBB7_22
# %bb.2:                                # %next.777
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(native_data_page_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a0)
    mv	a0, s3
    mv	a2, s0
    mv	a3, s5
    call	asmx_render
.LBB7_3:                                # %common.ret
    li	a0, 1
    j	.LBB7_23
.LBB7_4:                                # %bb.maybe_low
    lbu	a0, 65(s2)
    lbu	a1, 64(s2)
    lbu	a2, 69(s2)
    lbu	a3, 70(s2)
    lbu	a4, 71(s2)
    lbu	a5, 68(s2)
    lbu	a6, 66(s2)
    lbu	a7, 67(s2)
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
    beqz	a0, .LBB7_23
# %bb.5:                                # %next.792
    ori	a1, s4, 2
    li	a0, 11
    bne	a1, a0, .LBB7_8
# %bb.6:                                # %next.801
    beq	s4, a0, .LBB7_12
# %bb.7:                                # %next.801
    li	a0, 24
    j	.LBB7_13
.LBB7_8:                                # %bb.ordinary_alu
    li	a0, 4
    bltu	s4, a0, .LBB7_22
# %bb.9:                                # %next.884
    lbu	a0, 1(s1)
    lbu	a1, 5(s1)
    lbu	a2, 0(s1)
    lbu	a3, 2(s1)
    lbu	a4, 4(s1)
    lbu	a5, 6(s1)
    lbu	a6, 7(s1)
    lbu	a7, 3(s1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi36:
    auipc	a4, %got_pcrel_hi(native_data_page_safe)
    slli	a7, a7, 24
    ld	s3, %pcrel_lo(.Lpcrel_hi36)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s4, a1, a0
.LBB7_10:                               # %next.891
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s4
    call	asmx_streq
    bnez	a0, .LBB7_20
# %bb.11:                               # %bb.look_alu
                                        #   in Loop: Header=BB7_10 Depth=1
    lbu	a0, 4(s3)
    addi	s3, s3, 4
    bnez	a0, .LBB7_10
    j	.LBB7_22
.LBB7_12:
    li	a0, 32
.LBB7_13:                               # %next.801
    add	a0, a0, s1
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	a0, 3(a0)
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
    beqz	a0, .LBB7_22
# %bb.14:                               # %next.814
    mv	s5, a0
    mv	a0, s2
    mv	a1, s5
    call	asmx_address_register
    beqz	a0, .LBB7_22
# %bb.15:                               # %next.821
    mv	s6, a0
    lbu	a0, 1(a0)
    lbu	a1, 2(s6)
    lbu	a2, 3(s6)
    lbu	a3, 0(s6)
    lbu	a4, 5(s6)
    lbu	a5, 6(s6)
    lbu	a6, 7(s6)
    lbu	a7, 4(s6)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a1, a3, 32
    or	a1, a1, a0
    lbu	a0, 8(s1)
    lbu	a2, 9(s1)
    lbu	a3, 10(s1)
    lbu	a4, 11(s1)
    lbu	a5, 12(s1)
    lbu	a6, 13(s1)
    lbu	a7, 14(s1)
    lbu	t0, 15(s1)
    lbu	t1, 16(a1)
    sd	t1, 80(sp)                      # 8-byte Folded Spill
    lbu	t1, 17(a1)
    sd	t1, 56(sp)                      # 8-byte Folded Spill
    lbu	t1, 18(a1)
    sd	t1, 72(sp)                      # 8-byte Folded Spill
    lbu	t1, 19(a1)
    sd	t1, 64(sp)                      # 8-byte Folded Spill
    slli	a2, a2, 8
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a6, a5
    or	a5, t0, a7
    or	a3, a3, a4
    or	a2, a2, a5
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	s11, 20(a1)
    lbu	s8, 21(a1)
    lbu	s10, 22(a1)
    lbu	s7, 23(a1)
    lbu	a2, 0(a0)
    lbu	a3, 32(a1)
    sd	a3, 24(sp)                      # 8-byte Folded Spill
    lbu	s9, 33(a1)
    lbu	a3, 34(a1)
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    lbu	a3, 35(a1)
    sd	a3, 0(sp)                       # 8-byte Folded Spill
    lbu	a3, 36(a1)
    sd	a3, 48(sp)                      # 8-byte Folded Spill
    lbu	a3, 37(a1)
    sd	a3, 16(sp)                      # 8-byte Folded Spill
    lbu	a3, 38(a1)
    sd	a3, 40(sp)                      # 8-byte Folded Spill
    lbu	a1, 39(a1)
    sd	a1, 32(sp)                      # 8-byte Folded Spill
    addi	a1, a2, -119
    snez	a1, a1
    addi	a1, a1, 119
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB7_18
# %bb.16:                               # %next.844
    mv	a1, a0
    mv	a0, s2
    call	asmx_address_register
    beqz	a0, .LBB7_18
# %bb.17:                               # %next.844
    bne	a0, s6, .LBB7_22
.LBB7_18:                               # %bb.apply
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 72(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 80(sp)                      # 8-byte Folded Reload
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	s8, s8, 8
    slli	s10, s10, 16
    slli	s7, s7, 24
    or	a1, s8, s11
    or	a2, s7, s10
    or	a1, a1, a2
    slli	s9, s9, 8
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    or	a2, s9, a2
    ld	a3, 8(sp)                       # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 0(sp)                       # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 16(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 8
    ld	a6, 40(sp)                      # 8-byte Folded Reload
    slli	a6, a6, 16
    ld	a7, 32(sp)                      # 8-byte Folded Reload
    slli	a7, a7, 24
    ld	t0, 48(sp)                      # 8-byte Folded Reload
    or	a5, a5, t0
    or	a6, a7, a6
    or	a3, a3, a4
    or	a4, a6, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    slli	a1, a1, 32
    or	a2, a2, a4
    or	a5, a1, a0
    sb	a2, 40(s0)
    mv	a0, s3
    mv	a1, s0
    mv	a2, s1
    mv	a3, s4
    mv	a4, s5
    call	asmx_arm_page_pair
    beqz	a0, .LBB7_22
# %bb.19:                               # %next.877
    mv	a0, s6
    call	asmx_discard_address
    j	.LBB7_3
.LBB7_20:                               # %bb.checked_alu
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
    or	a0, a0, a2
    lbu	a1, 0(a0)
    addi	a1, a1, -119
    snez	a1, a1
    addi	a1, a1, 119
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB7_22
# %bb.21:                               # %next.917
    mv	a1, a0
    mv	a0, s2
    call	asmx_address_register
    beqz	a0, .LBB7_23
.LBB7_22:                               # %bb.invalid
    li	a0, -1
.LBB7_23:                               # %common.ret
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
.Lfunc_end7:
    .size	asmx_lower_arm_address, .Lfunc_end7-asmx_lower_arm_address
    .cfi_endproc
                                        # -- End function
    .globl	native_data_text                # -- Begin function native_data_text
    .p2align	1
    .type	native_data_text,@function
native_data_text:                       # @native_data_text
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
.Lfunc_end8:
    .size	native_data_text, .Lfunc_end8-native_data_text
                                        # -- End function
    .globl	native_external_data            # -- Begin function native_external_data
    .p2align	1
    .type	native_external_data,@function
native_external_data:                   # @native_external_data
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
    mv	s0, a2
    mv	s1, a0
    li	s8, 0
    lbu	a0, 1(a1)
    lbu	a2, 5(a1)
    lbu	a3, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 4(a1)
    lbu	a6, 6(a1)
    lbu	a7, 7(a1)
    lbu	t0, 3(a1)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a2, a2, 8
    or	a2, a2, a5
    slli	a4, a4, 16
    slli	a6, a6, 16
    slli	a7, a7, 24
    slli	t0, t0, 24
    or	a3, a7, a6
    or	a4, t0, a4
    or	a2, a2, a3
    or	a0, a0, a4
    slli	a2, a2, 32
.Lpcrel_hi37:
    auipc	a3, %got_pcrel_hi(native_thread_external)
.Lpcrel_hi38:
    auipc	a4, %got_pcrel_hi(native_section_external)
    ld	a3, %pcrel_lo(.Lpcrel_hi37)(a3)
    sd	a3, 0(sp)                       # 8-byte Folded Spill
    ld	s10, %pcrel_lo(.Lpcrel_hi38)(a4)
    addi	s11, s1, 56
    or	s2, a2, a0
    addi	s3, a1, 104
    lui	s5, 2
    addi	s4, a1, 120
    add	s5, s5, s0
    j	.LBB9_2
.LBB9_1:                                # %next.980
                                        #   in Loop: Header=BB9_2 Depth=1
    or	s8, s9, s8
    mv	a0, s0
    mv	a2, s5
    mv	a3, s6
    call	asmx_render
    mv	a0, s0
    mv	a1, s2
    call	fputs
    li	s7, -1
    beq	a0, s7, .LBB9_8
.LBB9_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s11)
    lbu	a1, 0(s11)
    lbu	a2, 5(s11)
    lbu	a3, 6(s11)
    lbu	a4, 7(s11)
    lbu	a5, 4(s11)
    lbu	a6, 2(s11)
    lbu	a7, 3(s11)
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
    or	s11, a2, a0
    beqz	s11, .LBB9_7
# %bb.3:                                # %next.952
                                        #   in Loop: Header=BB9_2 Depth=1
    lbu	a0, 9(s11)
    lbu	a1, 8(s11)
    lbu	a2, 13(s11)
    lbu	a3, 14(s11)
    lbu	a4, 15(s11)
    lbu	a5, 12(s11)
    lbu	a6, 10(s11)
    lbu	a7, 11(s11)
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
    call	asmx_get_native_signature
    li	s7, -1
    bnez	a0, .LBB9_8
# %bb.4:                                # %next.961
                                        #   in Loop: Header=BB9_2 Depth=1
    lbu	a0, 17(s11)
    lbu	a1, 16(s11)
    lbu	a2, 21(s11)
    lbu	a3, 22(s11)
    lbu	a4, 23(s11)
    lbu	a5, 20(s11)
    lbu	a6, 18(s11)
    lbu	a7, 19(s11)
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
    seqz	a1, s9
    addiw	a1, a1, -2
    li	a2, 1
    mv	a0, s6
    mv	a3, s3
    mv	a4, s4
    call	asmx_reference_function
    beqz	a0, .LBB9_8
# %bb.5:                                # %next.980
                                        #   in Loop: Header=BB9_2 Depth=1
    mv	a1, s10
    beqz	s9, .LBB9_1
# %bb.6:                                # %next.980
                                        #   in Loop: Header=BB9_2 Depth=1
    ld	a1, 0(sp)                       # 8-byte Folded Reload
    j	.LBB9_1
.LBB9_7:
    mv	s7, s8
.LBB9_8:                                # %common.ret
    mv	a0, s7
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
.Lfunc_end9:
    .size	native_external_data, .Lfunc_end9-native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	native_data_blob                # -- Begin function native_data_blob
    .p2align	1
    .type	native_data_blob,@function
native_data_blob:                       # @native_data_blob
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -320
    .cfi_def_cfa_offset 320
    sd	ra, 312(sp)                     # 8-byte Folded Spill
    sd	s0, 304(sp)                     # 8-byte Folded Spill
    sd	s1, 296(sp)                     # 8-byte Folded Spill
    sd	s2, 288(sp)                     # 8-byte Folded Spill
    sd	s3, 280(sp)                     # 8-byte Folded Spill
    sd	s4, 272(sp)                     # 8-byte Folded Spill
    sd	s5, 264(sp)                     # 8-byte Folded Spill
    sd	s6, 256(sp)                     # 8-byte Folded Spill
    sd	s7, 248(sp)                     # 8-byte Folded Spill
    sd	s8, 240(sp)                     # 8-byte Folded Spill
    sd	s9, 232(sp)                     # 8-byte Folded Spill
    sd	s10, 224(sp)                    # 8-byte Folded Spill
    sd	s11, 216(sp)                    # 8-byte Folded Spill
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
    mv	s1, a4
    sd	a1, 128(sp)                     # 8-byte Folded Spill
    lbu	t2, 17(a2)
    lbu	a1, 16(a2)
    lbu	t3, 21(a2)
    lbu	a5, 22(a2)
    lbu	a6, 23(a2)
    lbu	a7, 20(a2)
    lbu	t0, 18(a2)
    lbu	t1, 19(a2)
    slli	t2, t2, 8
    or	t2, t2, a1
    slli	t3, t3, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, t3, a7
    or	a6, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a1, a6, a1
    or	a5, a5, t2
    slli	a1, a1, 32
    or	t1, a1, a5
    andi	a1, t1, 1
    lui	s3, 2
    sd	a0, 144(sp)                     # 8-byte Folded Spill
    beqz	a1, .LBB10_2
# %bb.1:                                # %entry
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(native_section_global)
    ld	a0, %pcrel_lo(.Lpcrel_hi40)(a0)
    j	.LBB10_3
.LBB10_2:
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(native_section_const)
    ld	a0, %pcrel_lo(.Lpcrel_hi39)(a0)
.LBB10_3:                               # %entry
    lbu	a1, 44(a2)
    sd	a1, 200(sp)                     # 8-byte Folded Spill
    lbu	a1, 45(a2)
    sd	a1, 168(sp)                     # 8-byte Folded Spill
    lbu	a1, 46(a2)
    sd	a1, 160(sp)                     # 8-byte Folded Spill
    lbu	a1, 47(a2)
    sd	a1, 152(sp)                     # 8-byte Folded Spill
    lbu	a1, 40(a2)
    sd	a1, 208(sp)                     # 8-byte Folded Spill
    lbu	a1, 41(a2)
    sd	a1, 192(sp)                     # 8-byte Folded Spill
    lbu	a1, 42(a2)
    sd	a1, 184(sp)                     # 8-byte Folded Spill
    lbu	a1, 43(a2)
    sd	a1, 176(sp)                     # 8-byte Folded Spill
    srli	t3, a3, 56
    srli	t4, a3, 48
    srli	t5, a3, 40
    srli	t6, a3, 32
    srli	s4, a3, 24
    srli	ra, a3, 16
    srli	s11, a3, 8
    add	s3, s3, s1
    srli	a6, a0, 32
    srli	a5, a0, 8
    srli	a1, a0, 24
    srli	t0, a0, 40
    srli	a7, a0, 56
    andi	s0, t1, 1024
    srli	t2, a0, 48
    srli	t1, a0, 16
    beqz	s0, .LBB10_5
# %bb.4:                                # %entry
.Lpcrel_hi42:
    auipc	a4, %got_pcrel_hi(native_thread_local)
    ld	a4, %pcrel_lo(.Lpcrel_hi42)(a4)
    j	.LBB10_6
.LBB10_5:
.Lpcrel_hi41:
    auipc	a4, %got_pcrel_hi(native_section_public)
    ld	a4, %pcrel_lo(.Lpcrel_hi41)(a4)
.LBB10_6:                               # %entry
    lbu	s0, 12(a2)
    sd	s0, 136(sp)                     # 8-byte Folded Spill
    lbu	s5, 13(a2)
    lbu	s6, 14(a2)
    lbu	s7, 15(a2)
    lbu	s0, 36(a2)
    sd	s0, 56(sp)                      # 8-byte Folded Spill
    lbu	s0, 37(a2)
    sd	s0, 40(sp)                      # 8-byte Folded Spill
    lbu	s0, 38(a2)
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    lbu	s0, 39(a2)
    sd	s0, 24(sp)                      # 8-byte Folded Spill
    lbu	s2, 68(a2)
    sd	s2, 120(sp)                     # 8-byte Folded Spill
    lbu	s2, 69(a2)
    sd	s2, 112(sp)                     # 8-byte Folded Spill
    lbu	s2, 70(a2)
    sd	s2, 104(sp)                     # 8-byte Folded Spill
    lbu	s2, 71(a2)
    sd	s2, 96(sp)                      # 8-byte Folded Spill
    lbu	s8, 8(a2)
    lbu	s9, 9(a2)
    lbu	s2, 10(a2)
    lbu	s10, 11(a2)
    lbu	s0, 32(a2)
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    lbu	s0, 33(a2)
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    lbu	s0, 34(a2)
    sd	s0, 8(sp)                       # 8-byte Folded Spill
    lbu	s0, 35(a2)
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    lbu	s0, 64(a2)
    sd	s0, 88(sp)                      # 8-byte Folded Spill
    lbu	s0, 65(a2)
    sd	s0, 80(sp)                      # 8-byte Folded Spill
    lbu	s0, 66(a2)
    sd	s0, 72(sp)                      # 8-byte Folded Spill
    lbu	a2, 67(a2)
    sd	a2, 64(sp)                      # 8-byte Folded Spill
    sb	a3, 0(s3)
    sb	s11, 1(s3)
    sb	ra, 2(s3)
    sb	s4, 3(s3)
    sb	t6, 4(s3)
    sb	t5, 5(s3)
    sb	t4, 6(s3)
    sb	t3, 7(s3)
    sb	a6, 20(s3)
    sb	t0, 21(s3)
    sb	t2, 22(s3)
    sb	a7, 23(s3)
    sb	a0, 16(s3)
    sb	a5, 17(s3)
    sb	t1, 18(s3)
    sb	a1, 19(s3)
    ld	a0, 208(sp)                     # 8-byte Folded Reload
    sb	a0, 8(s3)
    ld	a0, 192(sp)                     # 8-byte Folded Reload
    sb	a0, 9(s3)
    ld	a0, 184(sp)                     # 8-byte Folded Reload
    sb	a0, 10(s3)
    ld	a0, 176(sp)                     # 8-byte Folded Reload
    sb	a0, 11(s3)
    ld	a0, 200(sp)                     # 8-byte Folded Reload
    sb	a0, 12(s3)
    ld	a0, 168(sp)                     # 8-byte Folded Reload
    sb	a0, 13(s3)
    ld	a0, 160(sp)                     # 8-byte Folded Reload
    sb	a0, 14(s3)
    ld	a0, 152(sp)                     # 8-byte Folded Reload
    sb	a0, 15(s3)
.Lpcrel_hi43:
    auipc	a0, %got_pcrel_hi(native_section_header)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a0)
    mv	a0, s1
    mv	a2, s3
    mv	a3, a4
    call	asmx_render
    mv	a0, s1
    ld	s11, 144(sp)                    # 8-byte Folded Reload
    mv	a1, s11
    call	fputs
    li	a1, -1
    li	s4, 1
    beq	a0, a1, .LBB10_12
# %bb.7:                                # %next.1066
    slli	s5, s5, 8
    slli	s6, s6, 16
    slli	s7, s7, 24
    slli	s9, s9, 8
    slli	s2, s2, 16
    slli	s10, s10, 24
    ld	a0, 136(sp)                     # 8-byte Folded Reload
    or	a0, s5, a0
    or	a1, s7, s6
    or	a2, s9, s8
    or	a3, s10, s2
    or	a0, a0, a1
    or	a2, a2, a3
    slli	a0, a0, 32
    or	a0, a0, a2
    li	a1, 8
    bne	a0, a1, .LBB10_9
# %bb.8:                                # %bb.zero
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(native_section_zero)
    ld	a0, %pcrel_lo(.Lpcrel_hi44)(a0)
    mv	a1, s11
    call	fputs
    li	a1, -1
    bne	a0, a1, .LBB10_10
    j	.LBB10_12
.LBB10_9:                               # %next.1070
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 168(sp)                     # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 160(sp)                     # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 152(sp)                     # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 16(sp)                      # 8-byte Folded Reload
    slli	a6, a6, 8
    ld	a7, 8(sp)                       # 8-byte Folded Reload
    slli	a7, a7, 16
    ld	t0, 0(sp)                       # 8-byte Folded Reload
    slli	t0, t0, 24
    ld	t1, 56(sp)                      # 8-byte Folded Reload
    or	a0, a0, t1
    or	a1, a1, a2
    ld	a2, 192(sp)                     # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	t1, 184(sp)                     # 8-byte Folded Reload
    slli	t1, t1, 16
    ld	t2, 176(sp)                     # 8-byte Folded Reload
    slli	t2, t2, 24
    ld	t3, 200(sp)                     # 8-byte Folded Reload
    or	a3, a3, t3
    or	a4, a4, a5
    ld	a5, 48(sp)                      # 8-byte Folded Reload
    or	a5, a6, a5
    or	a6, t0, a7
    or	a0, a0, a1
    ld	a1, 208(sp)                     # 8-byte Folded Reload
    or	a1, a1, a2
    or	a2, t2, t1
    or	a3, a3, a4
    or	a4, a6, a5
    slli	a0, a0, 32
    or	a1, a1, a2
    slli	a2, a3, 32
    or	a0, a0, a4
    or	a2, a2, a1
    ld	a1, 128(sp)                     # 8-byte Folded Reload
    add	a1, a1, a0
    mv	a0, s11
    mv	a3, s1
    call	asmx_emit_native_hex
    bnez	a0, .LBB10_12
.LBB10_10:                              # %bb.align
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 96(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 80(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 72(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 64(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 120(sp)                     # 8-byte Folded Reload
    or	a0, a0, a6
    or	a1, a1, a2
    ld	a2, 88(sp)                      # 8-byte Folded Reload
    or	a2, a2, a3
    or	a4, a4, a5
    or	a0, a0, a1
    or	a2, a2, a4
    slli	a0, a0, 32
    or	a0, a0, a2
    seqz	a1, a0
    add	a0, a0, a1
    addi	a1, a0, -1
    and	a1, a1, a0
    bnez	a1, .LBB10_12
# %bb.11:                               # %next.1102
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 4(s3)
    sb	a5, 5(s3)
    sb	a6, 6(s3)
    sb	a7, 7(s3)
    sb	a0, 0(s3)
    sb	a1, 1(s3)
    sb	a2, 2(s3)
    sb	a3, 3(s3)
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(native_section_align)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a0)
    mv	a0, s1
    mv	a2, s3
    li	a3, 0
    call	asmx_render
    mv	a0, s1
    mv	a1, s11
    call	fputs
    addi	a0, a0, 1
    seqz	s4, a0
.LBB10_12:                              # %common.ret
    mv	a0, s4
    ld	ra, 312(sp)                     # 8-byte Folded Reload
    ld	s0, 304(sp)                     # 8-byte Folded Reload
    ld	s1, 296(sp)                     # 8-byte Folded Reload
    ld	s2, 288(sp)                     # 8-byte Folded Reload
    ld	s3, 280(sp)                     # 8-byte Folded Reload
    ld	s4, 272(sp)                     # 8-byte Folded Reload
    ld	s5, 264(sp)                     # 8-byte Folded Reload
    ld	s6, 256(sp)                     # 8-byte Folded Reload
    ld	s7, 248(sp)                     # 8-byte Folded Reload
    ld	s8, 240(sp)                     # 8-byte Folded Reload
    ld	s9, 232(sp)                     # 8-byte Folded Reload
    ld	s10, 224(sp)                    # 8-byte Folded Reload
    ld	s11, 216(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 320
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end10:
    .size	native_data_blob, .Lfunc_end10-native_data_blob
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_hex            # -- Begin function asmx_emit_native_hex
    .p2align	1
    .type	asmx_emit_native_hex,@function
asmx_emit_native_hex:                   # @asmx_emit_native_hex
# %bb.0:                                # %entry
    addi	sp, sp, -96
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
    mv	s0, a0
    beqz	a2, .LBB11_6
# %bb.1:                                # %next.1128
    mv	s1, a3
    mv	s2, a2
    mv	s3, a1
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(native_section_open)
    ld	a0, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a1, s0
    call	fputs
    li	s6, -1
    li	s4, 1
    beq	a0, s6, .LBB11_8
# %bb.2:                                # %bb.byte.preheader
    li	s7, 0
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(native_section_hex)
.Lpcrel_hi49:
    auipc	a1, %got_pcrel_hi(native_section_close)
    ld	s8, %pcrel_lo(.Lpcrel_hi48)(a0)
    ld	s5, %pcrel_lo(.Lpcrel_hi49)(a1)
    li	s9, 92
    mv	a0, s1
.LBB11_3:                               # %bb.byte
                                        # =>This Inner Loop Header: Depth=1
    add	a1, s3, s7
    addi	s7, s7, 1
    lbu	a1, 0(a1)
    srli	a2, a1, 4
    andi	a1, a1, 15
    add	a2, a2, s8
    add	a1, a1, s8
    lbu	a2, 0(a2)
    lbu	a1, 0(a1)
    sb	s9, 0(a0)
    sb	a2, 1(a0)
    sb	a1, 2(a0)
    addi	a0, a0, 3
    sub	a1, a0, s1
    sltiu	a1, a1, 240
    sltu	a2, s7, s2
    and	a1, a1, a2
    bnez	a1, .LBB11_3
# %bb.4:                                # %bb.flush
                                        #   in Loop: Header=BB11_3 Depth=1
    sb	zero, 0(a0)
    mv	a0, s1
    mv	a1, s0
    call	fputs
    beq	a0, s6, .LBB11_8
# %bb.5:                                # %next.1184
                                        #   in Loop: Header=BB11_3 Depth=1
    mv	a0, s1
    bltu	s7, s2, .LBB11_3
    j	.LBB11_7
.LBB11_6:
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(native_section_zero)
    ld	s5, %pcrel_lo(.Lpcrel_hi46)(a0)
.LBB11_7:                               # %bb.finish
    mv	a0, s5
    mv	a1, s0
    call	fputs
    addi	a0, a0, 1
    seqz	s4, a0
.LBB11_8:                               # %bb.done
    mv	a0, s4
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
    addi	sp, sp, 96
    ret
.Lfunc_end11:
    .size	asmx_emit_native_hex, .Lfunc_end11-asmx_emit_native_hex
                                        # -- End function
    .globl	native_data_symbol              # -- Begin function native_data_symbol
    .p2align	1
    .type	native_data_symbol,@function
native_data_symbol:                     # @native_data_symbol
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
    .cfi_remember_state
    mv	s1, a6
    mv	s2, a5
    mv	s0, a4
    mv	s5, a3
    mv	s3, a2
    mv	s4, a1
    lui	a1, 2
    add	a1, a1, a6
    lbu	s8, 48(a1)
    lbu	s6, 49(a1)
    mv	s7, a0
    li	a2, 4
    li	a1, 0
    mv	a3, s6
    call	asmx_elf_word
    beqz	a0, .LBB12_16
# %bb.1:                                # %next.1219
    mv	a2, a0
    mv	a0, s4
    mv	a1, s3
    call	asmx_elf_string
    mv	s3, a0
    li	a0, 1
    beqz	s3, .LBB12_16
# %bb.2:                                # %next.1228
    zext.b	a0, s8
    beqz	a0, .LBB12_4
# %bb.3:                                # %bb.elf64
    lbu	s9, 4(s7)
    lbu	s8, 5(s7)
    li	a1, 8
    li	a2, 8
    mv	a0, s7
    mv	a3, s6
    call	asmx_elf_word
    mv	s4, a0
    li	a1, 16
    li	a2, 8
    j	.LBB12_5
.LBB12_4:                               # %next.1230
    lbu	s9, 12(s7)
    lbu	s8, 13(s7)
    li	a1, 4
    li	a2, 4
    mv	a0, s7
    mv	a3, s6
    call	asmx_elf_word
    mv	s4, a0
    li	a1, 8
    li	a2, 4
.LBB12_5:                               # %bb.metadata
    mv	a0, s7
    mv	a3, s6
    call	asmx_elf_word
    lbu	a3, 0(s3)
    slli	a4, s9, 56
    andi	a2, s9, 15
    seqz	a1, a2
    addi	a5, a2, -6
    seqz	a5, a5
    li	a6, 36
    or	a1, a1, a5
    srli	s7, a4, 60
    bne	a3, a6, .LBB12_9
# %bb.6:                                # %bb.metadata
    bnez	s7, .LBB12_9
# %bb.7:                                # %bb.metadata
    beqz	a1, .LBB12_9
# %bb.8:
    li	a0, 0
    j	.LBB12_16
.LBB12_9:                               # %next.1291
    lbu	a3, 17(s5)
    slli	a3, a3, 8
    andi	s6, a3, 1024
    bnez	s6, .LBB12_11
# %bb.10:
    sltiu	a1, a2, 2
.LBB12_11:                              # %next.1291
    zext.b	a2, s9
    li	a3, 47
    bltu	a3, a2, .LBB12_15
# %bb.12:                               # %next.1291
    beqz	a1, .LBB12_15
# %bb.13:                               # %next.1313
    ori	a1, s8, 2
    andi	a1, a1, 3
    li	a2, 2
    bne	a1, a2, .LBB12_15
# %bb.14:                               # %next.1324
    lbu	a1, 41(s5)
    lbu	a2, 40(s5)
    lbu	a3, 45(s5)
    lbu	a4, 46(s5)
    lbu	a5, 47(s5)
    lbu	a6, 44(s5)
    lbu	a7, 42(s5)
    lbu	t0, 43(s5)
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
    sub	a2, a1, s4
    sltu	a1, a1, s4
    sltu	a2, a2, a0
    or	a1, a1, a2
    beqz	a1, .LBB12_17
.LBB12_15:
    li	a0, 1
.LBB12_16:                              # %common.ret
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB12_17:                              # %next.1339
    .cfi_restore_state
    mv	s5, a0
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(native_section_reserved)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a0)
    li	a2, 10
    mv	a0, s3
    call	strncmp
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB12_16
# %bb.18:                               # %next.1348
    seqz	a1, s6
    addi	a3, s2, 104
    addi	a4, s2, 120
    addiw	a1, a1, -2
    li	a2, 1
    mv	a0, s3
    call	asmx_reference_function
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB12_16
# %bb.19:                               # %next.1366
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(native_section_public)
    ld	t0, %pcrel_lo(.Lpcrel_hi51)(a0)
    andi	a0, s8, 3
    li	a1, 2
    addi	a0, a0, -2
    beq	s7, a1, .LBB12_21
# %bb.20:                               # %next.1366
    mv	a6, t0
    j	.LBB12_22
.LBB12_21:
.Lpcrel_hi52:
    auipc	a1, %got_pcrel_hi(native_section_weak)
    ld	a6, %pcrel_lo(.Lpcrel_hi52)(a1)
.LBB12_22:                              # %next.1366
    snez	a0, a0
    seqz	a1, s7
    bnez	s7, .LBB12_24
# %bb.23:
.Lpcrel_hi53:
    auipc	a2, %got_pcrel_hi(native_section_local)
    ld	a6, %pcrel_lo(.Lpcrel_hi53)(a2)
.LBB12_24:                              # %next.1366
    or	a0, a0, a1
    mv	a7, t0
    bnez	a0, .LBB12_26
# %bb.25:                               # %next.1366
.Lpcrel_hi54:
    auipc	a0, %got_pcrel_hi(native_section_hidden)
    ld	a7, %pcrel_lo(.Lpcrel_hi54)(a0)
.LBB12_26:                              # %next.1366
    beqz	s6, .LBB12_28
# %bb.27:                               # %next.1366
.Lpcrel_hi55:
    auipc	a0, %got_pcrel_hi(native_thread_alias)
    ld	t0, %pcrel_lo(.Lpcrel_hi55)(a0)
.LBB12_28:                              # %next.1366
    mv	a0, s2
    mv	a1, s1
    mv	a2, s3
    mv	a3, s5
    mv	a4, s0
    mv	a5, s4
    sd	t0, 0(sp)
    call	native_data_alias
    j	.LBB12_16
.Lfunc_end12:
    .size	native_data_symbol, .Lfunc_end12-native_data_symbol
    .cfi_endproc
                                        # -- End function
    .globl	native_data_alias               # -- Begin function native_data_alias
    .p2align	1
    .type	native_data_alias,@function
native_data_alias:                      # @native_data_alias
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
    mv	s2, a5
    mv	s3, a4
    mv	a4, a2
    mv	s0, a1
    mv	s1, a0
    srli	a0, a5, 8
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 16
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 24
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 32
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 40
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 48
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    srli	a0, a5, 56
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    srli	s5, s3, 8
    srli	s6, s3, 16
    srli	a0, a3, 32
    lui	s4, 2
    srli	a1, a3, 40
    add	s4, s4, s0
    sb	a0, 4(s4)
    srli	a0, a3, 48
    sb	a1, 5(s4)
    srli	a1, a3, 56
    sb	a0, 6(s4)
    srli	a0, a3, 8
    sb	a1, 7(s4)
    srli	a1, a3, 16
    sb	a3, 0(s4)
    sb	a0, 1(s4)
    srli	s7, s3, 24
    srli	a3, a3, 24
    sb	a1, 2(s4)
    srli	a0, a6, 32
    sb	a3, 3(s4)
    srli	a1, a6, 40
    sb	a0, 12(s4)
    srli	a0, a6, 48
    sb	a1, 13(s4)
    srli	a1, a6, 56
    sb	a0, 14(s4)
    srli	a0, a6, 8
    sb	a1, 15(s4)
    srli	a1, a6, 16
    sb	a6, 8(s4)
    sb	a0, 9(s4)
    srli	a0, a7, 8
    srli	a2, a6, 24
    sb	a1, 10(s4)
    srli	a1, a7, 32
    sb	a2, 11(s4)
    srli	a2, a7, 40
    sb	a1, 20(s4)
    srli	a1, a7, 48
    sb	a2, 21(s4)
    srli	a2, a7, 56
    sb	a1, 22(s4)
    srli	a1, a7, 16
    sb	a2, 23(s4)
    srli	a2, a7, 24
    sb	a7, 16(s4)
    lbu	a3, 164(sp)
    sb	a0, 17(s4)
    lbu	a0, 165(sp)
    sb	a1, 18(s4)
    lbu	a1, 166(sp)
    sb	a2, 19(s4)
    lbu	a2, 167(sp)
    sb	a3, 28(s4)
    lbu	a3, 160(sp)
    sb	a0, 29(s4)
    lbu	a0, 161(sp)
    sb	a1, 30(s4)
    lbu	a1, 162(sp)
    sb	a2, 31(s4)
    lbu	a2, 163(sp)
    sb	a3, 24(s4)
    srli	s8, s3, 32
    sb	a0, 25(s4)
    srli	s9, s3, 40
    sb	a1, 26(s4)
    srli	s10, s3, 48
    sb	a2, 27(s4)
    srli	s11, s3, 56
.Lpcrel_hi56:
    auipc	a0, %got_pcrel_hi(native_alias_head)
    ld	a1, %pcrel_lo(.Lpcrel_hi56)(a0)
    mv	a0, s0
    mv	a2, s4
    mv	a3, a4
    call	asmx_render
    sb	s8, 12(s4)
    sb	s9, 13(s4)
    sb	s10, 14(s4)
    sb	s11, 15(s4)
    sb	s3, 8(s4)
    sb	s5, 9(s4)
    sb	s6, 10(s4)
    sb	s7, 11(s4)
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    sb	a1, 28(s4)
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    sb	a1, 29(s4)
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    sb	a1, 30(s4)
    ld	a1, 0(sp)                       # 8-byte Folded Reload
    sb	a1, 31(s4)
    sb	s2, 24(s4)
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    sb	a1, 25(s4)
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    sb	a1, 26(s4)
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    sb	a1, 27(s4)
.Lpcrel_hi57:
    auipc	a1, %got_pcrel_hi(native_alias_tail)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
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
.Lfunc_end13:
    .size	native_data_alias, .Lfunc_end13-native_data_alias
    .cfi_endproc
                                        # -- End function
    .globl	native_data_symbols             # -- Begin function native_data_symbols
    .p2align	1
    .type	native_data_symbols,@function
native_data_symbols:                    # @native_data_symbols
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -224
    .cfi_def_cfa_offset 224
    sd	ra, 216(sp)                     # 8-byte Folded Spill
    sd	s0, 208(sp)                     # 8-byte Folded Spill
    sd	s1, 200(sp)                     # 8-byte Folded Spill
    sd	s2, 192(sp)                     # 8-byte Folded Spill
    sd	s3, 184(sp)                     # 8-byte Folded Spill
    sd	s4, 176(sp)                     # 8-byte Folded Spill
    sd	s5, 168(sp)                     # 8-byte Folded Spill
    sd	s6, 160(sp)                     # 8-byte Folded Spill
    sd	s7, 152(sp)                     # 8-byte Folded Spill
    sd	s8, 144(sp)                     # 8-byte Folded Spill
    sd	s9, 136(sp)                     # 8-byte Folded Spill
    sd	s10, 128(sp)                    # 8-byte Folded Spill
    sd	s11, 120(sp)                    # 8-byte Folded Spill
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
    mv	s3, a3
    lui	t6, 2
    add	t6, t6, a7
    lbu	s1, 48(t6)
    beqz	s1, .LBB14_2
# %bb.1:                                # %entry
    li	s2, 24
    j	.LBB14_3
.LBB14_2:
    li	s2, 16
.LBB14_3:                               # %entry
    lbu	s0, 73(a4)
    lbu	t5, 72(a4)
    lbu	a3, 77(a4)
    lbu	t4, 78(a4)
    lbu	t3, 79(a4)
    lbu	t2, 76(a4)
    lbu	t0, 74(a4)
    lbu	t1, 75(a4)
    slli	s0, s0, 8
    or	t5, s0, t5
    slli	a3, a3, 8
    slli	t4, t4, 16
    slli	t3, t3, 24
    or	t2, a3, t2
    or	a3, t3, t4
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	t0, t1, t0
    or	a3, a3, t2
    or	t0, t0, t5
    slli	a3, a3, 32
    or	a3, a3, t0
    li	s9, 1
    bne	a3, s2, .LBB14_27
# %bb.4:                                # %next.1495
    sd	s1, 64(sp)                      # 8-byte Folded Spill
    sd	a5, 72(sp)                      # 8-byte Folded Spill
    sd	a6, 80(sp)                      # 8-byte Folded Spill
    sd	a7, 88(sp)                      # 8-byte Folded Spill
    lbu	a3, 49(t6)
    sd	a3, 112(sp)                     # 8-byte Folded Spill
    lbu	a3, 32(a4)
    sd	a3, 40(sp)                      # 8-byte Folded Spill
    lbu	a3, 33(a4)
    sd	a3, 32(sp)                      # 8-byte Folded Spill
    lbu	a3, 34(a4)
    sd	a3, 56(sp)                      # 8-byte Folded Spill
    lbu	a3, 35(a4)
    sd	a3, 48(sp)                      # 8-byte Folded Spill
    lbu	a3, 36(a4)
    sd	a3, 24(sp)                      # 8-byte Folded Spill
    lbu	a3, 37(a4)
    sd	a3, 16(sp)                      # 8-byte Folded Spill
    lbu	a3, 38(a4)
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    lbu	a3, 39(a4)
    sd	a3, 0(sp)                       # 8-byte Folded Spill
    lbu	t3, 48(a4)
    lbu	t2, 49(a4)
    lbu	t1, 52(a4)
    lbu	a3, 53(a4)
    lbu	a5, 54(a4)
    lbu	a6, 55(a4)
    lbu	s5, 40(a4)
    lbu	s11, 41(a4)
    lbu	s8, 42(a4)
    lbu	s6, 43(a4)
    lbu	a7, 50(a4)
    lbu	t0, 51(a4)
    slli	t2, t2, 8
    or	t2, t2, t3
    slli	a3, a3, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	t1, a3, t1
    or	a5, a6, a5
    lbu	s7, 44(a4)
    lbu	s1, 45(a4)
    lbu	s0, 46(a4)
    lbu	s4, 47(a4)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a4, a5, t1
    or	a5, a3, t2
    slli	a3, a4, 32
    or	a3, a3, a5
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    sd	a1, 96(sp)                      # 8-byte Folded Spill
    mv	s10, a2
    mv	a4, s3
    call	asmx_elf_section
    beqz	a0, .LBB14_27
# %bb.5:                                # %next.1520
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
    li	a1, 3
    bne	a0, a1, .LBB14_27
# %bb.6:                                # %next.1526
    slli	s11, s11, 8
    slli	s8, s8, 16
    slli	s6, s6, 24
    or	a0, s11, s5
    slli	s1, s1, 8
    slli	s0, s0, 16
    slli	s4, s4, 24
    or	a1, s1, s7
    or	a2, s4, s0
    or	a3, s6, s8
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s5, a1, a0
    ld	s9, 64(sp)                      # 8-byte Folded Reload
    beqz	s9, .LBB14_8
# %bb.7:                                # %next.1526
    li	s8, 6
    j	.LBB14_9
.LBB14_8:
    li	s8, 14
.LBB14_9:                               # %next.1526
    ld	s0, 88(sp)                      # 8-byte Folded Reload
    ld	s1, 80(sp)                      # 8-byte Folded Reload
    ld	s4, 72(sp)                      # 8-byte Folded Reload
    mv	s7, s10
    ld	s6, 104(sp)                     # 8-byte Folded Reload
    beqz	s5, .LBB14_26
# %bb.10:                               # %next.1542.lr.ph
    lbu	a0, 36(s3)
    lbu	a1, 37(s3)
    lbu	a2, 38(s3)
    lbu	a3, 39(s3)
    ld	a4, 16(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 8
    ld	a5, 8(sp)                       # 8-byte Folded Reload
    slli	a5, a5, 16
    ld	a6, 0(sp)                       # 8-byte Folded Reload
    slli	a6, a6, 24
    ld	a7, 24(sp)                      # 8-byte Folded Reload
    or	a4, a4, a7
    lbu	a7, 32(s3)
    lbu	t0, 33(s3)
    lbu	t1, 34(s3)
    lbu	t2, 35(s3)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    ld	t3, 32(sp)                      # 8-byte Folded Reload
    slli	t3, t3, 8
    or	a5, a6, a5
    or	a0, a0, a1
    or	a2, a2, a3
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    or	a1, t3, a1
    lbu	a3, 44(s3)
    lbu	a6, 45(s3)
    lbu	t3, 46(s3)
    lbu	t4, 47(s3)
    ld	t5, 56(sp)                      # 8-byte Folded Reload
    slli	t5, t5, 16
    ld	t6, 48(sp)                      # 8-byte Folded Reload
    slli	t6, t6, 24
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	t5, t6, t5
    or	a4, a4, a5
    or	a5, t0, a7
    or	a7, t2, t1
    lbu	t0, 60(s7)
    lbu	t1, 61(s7)
    lbu	t2, 62(s7)
    lbu	t6, 63(s7)
    or	a0, a0, a2
    lbu	a2, 41(s3)
    slli	a6, a6, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t6, t6, 24
    or	a3, a6, a3
    or	a6, t4, t3
    or	t0, t1, t0
    lbu	t1, 40(s3)
    lbu	t3, 42(s3)
    lbu	t4, 43(s3)
    or	t2, t6, t2
    lbu	t6, 57(s7)
    slli	a2, a2, 8
    or	a1, t5, a1
    or	a5, a7, a5
    or	a2, a2, t1
    lbu	a7, 56(s7)
    lbu	t1, 58(s7)
    lbu	t5, 59(s7)
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t3, t4, t3
    slli	t6, t6, 8
    or	a6, a6, a3
    or	a3, t6, a7
    slli	t1, t1, 16
    slli	t5, t5, 24
    or	a7, t5, t1
    or	t0, t2, t0
    slli	a4, a4, 32
    slli	a0, a0, 32
    or	a1, a1, a4
    or	a0, a0, a5
    or	a2, t3, a2
    or	a3, a7, a3
    slli	a5, a6, 32
    slli	a4, t0, 32
    beqz	s9, .LBB14_12
# %bb.11:                               # %next.1542.lr.ph
    li	a6, 4
    j	.LBB14_13
.LBB14_12:
    li	a6, 12
.LBB14_13:                              # %next.1542.lr.ph
    sd	a6, 88(sp)                      # 8-byte Folded Spill
    add	s10, a1, s6
    or	a2, a2, a5
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    add	a0, a0, s6
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    or	s6, a4, a3
    li	s9, 1
    j	.LBB14_15
.LBB14_14:                              # %bb.advance
                                        #   in Loop: Header=BB14_15 Depth=1
    sub	s5, s5, s2
    add	s10, s10, s2
    beqz	s5, .LBB14_26
.LBB14_15:                              # %next.1542
                                        # =>This Inner Loop Header: Depth=1
    bltu	s5, s2, .LBB14_27
# %bb.16:                               # %next.1550
                                        #   in Loop: Header=BB14_15 Depth=1
    li	a2, 2
    mv	a0, s10
    mv	a1, s8
    ld	a3, 112(sp)                     # 8-byte Folded Reload
    call	asmx_elf_word
    beqz	a0, .LBB14_21
# %bb.17:                               # %next.1560
                                        #   in Loop: Header=BB14_15 Depth=1
    mv	s11, a0
    bgeu	a0, s6, .LBB14_14
# %bb.18:                               # %next.1565
                                        #   in Loop: Header=BB14_15 Depth=1
    add	a0, s11, s4
    lbu	a0, 0(a0)
    beqz	a0, .LBB14_14
# %bb.19:                               # %next.1570
                                        #   in Loop: Header=BB14_15 Depth=1
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    ld	a1, 96(sp)                      # 8-byte Folded Reload
    mv	a2, s7
    mv	a3, s11
    mv	a4, s3
    call	asmx_elf_section
    beqz	a0, .LBB14_27
# %bb.20:                               # %next.1583
                                        #   in Loop: Header=BB14_15 Depth=1
    mv	a0, s10
    ld	a1, 72(sp)                      # 8-byte Folded Reload
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    mv	a3, s3
    mv	a4, s11
    mv	a5, s1
    mv	a6, s0
    call	native_data_symbol
    beqz	a0, .LBB14_14
    j	.LBB14_27
.LBB14_21:                              # %bb.undefined
                                        #   in Loop: Header=BB14_15 Depth=1
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    add	a0, a0, s10
    lbu	a0, 0(a0)
    andi	a0, a0, 15
    li	a1, 6
    bne	a0, a1, .LBB14_14
# %bb.22:                               # %next.1611
                                        #   in Loop: Header=BB14_15 Depth=1
    li	a2, 4
    mv	a0, s10
    li	a1, 0
    ld	a3, 112(sp)                     # 8-byte Folded Reload
    call	asmx_elf_word
    beqz	a0, .LBB14_27
# %bb.23:                               # %next.1620
                                        #   in Loop: Header=BB14_15 Depth=1
    mv	a2, a0
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    call	asmx_elf_string
    beqz	a0, .LBB14_27
# %bb.24:                               # %next.1629
                                        #   in Loop: Header=BB14_15 Depth=1
    lbu	a1, 145(s1)
    lbu	a2, 144(s1)
    lbu	a3, 149(s1)
    lbu	a4, 150(s1)
    lbu	a5, 151(s1)
    lbu	a6, 148(s1)
    lbu	a7, 146(s1)
    lbu	t0, 147(s1)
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
    call	asmx_find_native_external_data
    beqz	a0, .LBB14_14
# %bb.25:                               # %next.1638
                                        #   in Loop: Header=BB14_15 Depth=1
    sb	zero, 20(a0)
    sb	zero, 21(a0)
    sb	zero, 22(a0)
    sb	zero, 23(a0)
    sb	s9, 16(a0)
    sb	zero, 17(a0)
    sb	zero, 18(a0)
    sb	zero, 19(a0)
    j	.LBB14_14
.LBB14_26:
    li	s9, 0
.LBB14_27:                              # %common.ret
    mv	a0, s9
    ld	ra, 216(sp)                     # 8-byte Folded Reload
    ld	s0, 208(sp)                     # 8-byte Folded Reload
    ld	s1, 200(sp)                     # 8-byte Folded Reload
    ld	s2, 192(sp)                     # 8-byte Folded Reload
    ld	s3, 184(sp)                     # 8-byte Folded Reload
    ld	s4, 176(sp)                     # 8-byte Folded Reload
    ld	s5, 168(sp)                     # 8-byte Folded Reload
    ld	s6, 160(sp)                     # 8-byte Folded Reload
    ld	s7, 152(sp)                     # 8-byte Folded Reload
    ld	s8, 144(sp)                     # 8-byte Folded Reload
    ld	s9, 136(sp)                     # 8-byte Folded Reload
    ld	s10, 128(sp)                    # 8-byte Folded Reload
    ld	s11, 120(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 224
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end14:
    .size	native_data_symbols, .Lfunc_end14-native_data_symbols
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_elf_data       # -- Begin function asmx_emit_native_elf_data
    .p2align	1
    .type	asmx_emit_native_elf_data,@function
asmx_emit_native_elf_data:              # @asmx_emit_native_elf_data
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -240
    .cfi_def_cfa_offset 240
    sd	ra, 232(sp)                     # 8-byte Folded Spill
    sd	s0, 224(sp)                     # 8-byte Folded Spill
    sd	s1, 216(sp)                     # 8-byte Folded Spill
    sd	s2, 208(sp)                     # 8-byte Folded Spill
    sd	s3, 200(sp)                     # 8-byte Folded Spill
    sd	s4, 192(sp)                     # 8-byte Folded Spill
    sd	s5, 184(sp)                     # 8-byte Folded Spill
    sd	s6, 176(sp)                     # 8-byte Folded Spill
    sd	s7, 168(sp)                     # 8-byte Folded Spill
    sd	s8, 160(sp)                     # 8-byte Folded Spill
    sd	s9, 152(sp)                     # 8-byte Folded Spill
    sd	s10, 144(sp)                    # 8-byte Folded Spill
    sd	s11, 136(sp)                    # 8-byte Folded Spill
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
    mv	s11, a4
    mv	s10, a3
    mv	s3, a2
    mv	t0, a1
    mv	t1, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a3, 3(s3)
    lbu	a4, 5(s3)
    lbu	a5, 6(s3)
    lbu	a6, 7(s3)
    lbu	a7, 4(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    lui	a2, 2
    or	a0, a0, a1
    addi	s6, a2, 64
    addi	a0, a0, -2
    add	s6, s6, s11
    seqz	a0, a0
    sb	a0, -16(s6)
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 10(s3)
    lbu	a3, 11(s3)
    lbu	a4, 13(s3)
    lbu	a5, 14(s3)
    lbu	a6, 15(s3)
    lbu	a7, 12(s3)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    addi	a0, a0, -2
    seqz	a0, a0
    sb	a0, -15(s6)
    lbu	a0, 64(s3)
    lbu	a1, 65(s3)
    lbu	a2, 68(s3)
    lbu	a3, 69(s3)
    lbu	a4, 70(s3)
    lbu	a5, 71(s3)
    lbu	s0, 56(s3)
    lbu	s4, 57(s3)
    lbu	s1, 58(s3)
    lbu	s2, 59(s3)
    lbu	a6, 66(s3)
    lbu	a7, 67(s3)
    slli	a1, a1, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a2, a3
    or	a4, a4, a5
    lbu	s5, 60(s3)
    lbu	s9, 61(s3)
    lbu	s7, 62(s3)
    lbu	s8, 63(s3)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    addi	a4, s6, -8
    or	a3, a2, a0
    sd	t1, 120(sp)                     # 8-byte Folded Spill
    mv	a0, t1
    sd	t0, 112(sp)                     # 8-byte Folded Spill
    mv	a1, t0
    mv	a2, s3
    call	asmx_elf_section
    beqz	a0, .LBB15_21
# %bb.1:                                # %next.1685
    sd	s11, 96(sp)                     # 8-byte Folded Spill
    sd	s10, 104(sp)                    # 8-byte Folded Spill
    slli	s4, s4, 8
    slli	a0, s1, 16
    slli	a1, s2, 24
    or	a2, s4, s0
    slli	s9, s9, 8
    slli	s7, s7, 16
    slli	s8, s8, 24
    or	a3, s9, s5
    or	a4, s8, s7
    lbu	s0, 24(s6)
    lbu	s10, 25(s6)
    lbu	s4, 26(s6)
    lbu	s5, 27(s6)
    lbu	s8, 28(s6)
    lbu	s7, 29(s6)
    lbu	s1, 30(s6)
    lbu	s2, 31(s6)
    lbu	a5, 32(s6)
    sd	a5, 56(sp)                      # 8-byte Folded Spill
    lbu	a5, 33(s6)
    sd	a5, 24(sp)                      # 8-byte Folded Spill
    lbu	a5, 34(s6)
    sd	a5, 40(sp)                      # 8-byte Folded Spill
    lbu	a5, 35(s6)
    sd	a5, 32(sp)                      # 8-byte Folded Spill
    lbu	a5, 36(s6)
    sd	a5, 88(sp)                      # 8-byte Folded Spill
    lbu	a5, 37(s6)
    sd	a5, 48(sp)                      # 8-byte Folded Spill
    lbu	a5, 38(s6)
    sd	a5, 80(sp)                      # 8-byte Folded Spill
    lbu	a5, 39(s6)
    sd	a5, 64(sp)                      # 8-byte Folded Spill
    or	a0, a0, a1
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	s9, a3, a0
    li	a1, 1
    mv	a0, s9
    li	s11, 1
    call	calloc
    beqz	a0, .LBB15_60
# %bb.2:                                # %bb.sections.preheader
    mv	a6, a0
    li	a0, 2
    sd	s9, 128(sp)                     # 8-byte Folded Spill
    bltu	s9, a0, .LBB15_22
# %bb.3:                                # %next.1703.lr.ph
    sd	zero, 72(sp)                    # 8-byte Folded Spill
    sd	zero, 16(sp)                    # 8-byte Folded Spill
    slli	s10, s10, 8
    slli	s4, s4, 16
    slli	s5, s5, 24
    or	a0, s10, s0
    or	a1, s5, s4
    slli	s7, s7, 8
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	a2, s7, s8
    or	a3, s2, s1
    or	a0, a0, a1
    or	a2, a2, a3
    slli	a2, a2, 32
    ld	s9, 24(sp)                      # 8-byte Folded Reload
    slli	s9, s9, 8
    or	a0, a0, a2
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    or	a1, s9, a1
    ld	a2, 40(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 16
    ld	s11, 32(sp)                     # 8-byte Folded Reload
    slli	s11, s11, 24
    or	a2, s11, a2
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 80(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 64(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a7, 88(sp)                      # 8-byte Folded Reload
    or	a3, a3, a7
    or	a4, a4, a5
    or	a1, a1, a2
    or	a3, a3, a4
    slli	a3, a3, 32
.Lpcrel_hi58:
    auipc	a2, %got_pcrel_hi(native_data_sections)
    ld	a4, %pcrel_lo(.Lpcrel_hi58)(a2)
.Lpcrel_hi59:
    auipc	a2, %got_pcrel_hi(native_section_relro)
    or	s10, a3, a1
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a2)
    sd	a1, 56(sp)                      # 8-byte Folded Spill
    ld	s7, 120(sp)                     # 8-byte Folded Reload
    add	s5, a0, s7
    li	s2, 1
    li	s4, 46
    sd	a4, 88(sp)                      # 8-byte Folded Spill
    addi	a4, a4, 9
    sd	a4, 80(sp)                      # 8-byte Folded Spill
    li	s11, 1
    sd	a6, 64(sp)                      # 8-byte Folded Spill
    ld	s9, 112(sp)                     # 8-byte Folded Reload
    addi	s0, s6, -8
    ld	s8, 128(sp)                     # 8-byte Folded Reload
    j	.LBB15_6
.LBB15_4:                               #   in Loop: Header=BB15_6 Depth=1
    ld	s7, 120(sp)                     # 8-byte Folded Reload
    addi	s0, s6, -8
    li	s2, 1
    ld	s8, 128(sp)                     # 8-byte Folded Reload
.LBB15_5:                               # %bb.next_section
                                        #   in Loop: Header=BB15_6 Depth=1
    addi	s11, s11, 1
    beq	s11, s8, .LBB15_30
.LBB15_6:                               # %next.1703
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_13 Depth 2
    mv	a0, s7
    mv	a1, s9
    mv	a2, s3
    mv	a3, s11
    mv	a4, s0
    call	asmx_elf_section
    beqz	a0, .LBB15_28
# %bb.7:                                # %next.1716
                                        #   in Loop: Header=BB15_6 Depth=1
    lbu	a0, 1(s6)
    lbu	a1, 0(s6)
    lbu	a2, 5(s6)
    lbu	a3, 6(s6)
    lbu	a4, 7(s6)
    lbu	a5, 4(s6)
    lbu	a6, 2(s6)
    lbu	a7, 3(s6)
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
    li	a1, 8
    beq	a0, a1, .LBB15_9
# %bb.8:                                # %next.1716
                                        #   in Loop: Header=BB15_6 Depth=1
    bne	a0, s2, .LBB15_5
.LBB15_9:                               # %next.1727
                                        #   in Loop: Header=BB15_6 Depth=1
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
    or	a2, a2, a0
    mv	a0, s5
    mv	a1, s10
    call	asmx_elf_string
    beqz	a0, .LBB15_28
# %bb.10:                               # %next.1738
                                        #   in Loop: Header=BB15_6 Depth=1
    mv	s1, a0
    lbu	a0, 0(a0)
    bne	a0, s4, .LBB15_5
# %bb.11:                               # %next.11.i.preheader
                                        #   in Loop: Header=BB15_6 Depth=1
    li	s8, 1
    ld	s7, 80(sp)                      # 8-byte Folded Reload
    ld	s2, 88(sp)                      # 8-byte Folded Reload
    j	.LBB15_13
.LBB15_12:                              # %bb.advance.i
                                        #   in Loop: Header=BB15_13 Depth=2
    lbu	a0, 0(s7)
    mv	s2, s7
    addi	s7, s7, 9
    beqz	a0, .LBB15_4
.LBB15_13:                              # %next.11.i
                                        #   Parent Loop BB15_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	a0, s2
    call	strlen
    mv	s0, a0
    mv	a0, s1
    mv	a1, s2
    mv	a2, s0
    call	strncmp
    bnez	a0, .LBB15_12
# %bb.14:                               # %next.23.i
                                        #   in Loop: Header=BB15_13 Depth=2
    add	s0, s0, s1
    lbu	a0, 0(s0)
    beqz	a0, .LBB15_16
# %bb.15:                               # %next.23.i
                                        #   in Loop: Header=BB15_13 Depth=2
    bne	a0, s4, .LBB15_12
.LBB15_16:                              # %next.1743
                                        #   in Loop: Header=BB15_6 Depth=1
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
    or	s0, a2, a0
    andi	a0, s0, 6
    li	a1, 2
    bne	a0, a1, .LBB15_29
# %bb.17:                               # %next.1751
                                        #   in Loop: Header=BB15_6 Depth=1
    li	a2, 12
    mv	a0, s1
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    call	strncmp
    andi	a1, s0, 1024
    beqz	a1, .LBB15_19
# %bb.18:                               # %next.1751
                                        #   in Loop: Header=BB15_6 Depth=1
    li	a0, 3
    j	.LBB15_20
.LBB15_19:                              #   in Loop: Header=BB15_6 Depth=1
    seqz	a0, a0
    addi	a0, a0, 1
.LBB15_20:                              # %next.1751
                                        #   in Loop: Header=BB15_6 Depth=1
    ld	s7, 120(sp)                     # 8-byte Folded Reload
    addi	s0, s6, -8
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    ld	s8, 128(sp)                     # 8-byte Folded Reload
    ld	a3, 72(sp)                      # 8-byte Folded Reload
    or	a2, a2, a1
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    add	a1, a1, s11
    sb	a0, 0(a1)
    addi	a3, a3, 1
    sd	a3, 72(sp)                      # 8-byte Folded Spill
    li	s2, 1
    j	.LBB15_5
.LBB15_21:
    li	s11, 1
    j	.LBB15_60
.LBB15_22:
    li	s10, 0
    li	s0, 0
    ld	s2, 104(sp)                     # 8-byte Folded Reload
    mv	s11, a6
    ld	s4, 96(sp)                      # 8-byte Folded Reload
.LBB15_23:                              # %bb.externals
    lbu	a0, 145(s2)
    lbu	a1, 144(s2)
    lbu	a2, 149(s2)
    lbu	a3, 150(s2)
    lbu	a4, 151(s2)
    lbu	a5, 148(s2)
    lbu	a6, 146(s2)
    lbu	a7, 147(s2)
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
    mv	a1, s2
    mv	a2, s4
    call	native_external_data
    li	s8, 1
    bltz	a0, .LBB15_59
# %bb.24:                               # %next.1984
    or	a0, a0, s0
    beqz	a0, .LBB15_42
# %bb.25:                               # %next.1989
    lbu	a0, 137(s2)
    lbu	a1, 138(s2)
    lbu	a2, 139(s2)
    lbu	a3, 136(s2)
    lbu	a4, 141(s2)
    lbu	a5, 142(s2)
    lbu	a6, 143(s2)
    lbu	a7, 140(s2)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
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
    beqz	a0, .LBB15_27
# %bb.26:                               # %next.1995
.Lpcrel_hi60:
    auipc	a1, %got_pcrel_hi(native_thread_target)
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a1)
    call	strstr
    beqz	a0, .LBB15_59
.LBB15_27:                              # %bb.tls_declaration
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
    slli	a1, a2, 32
    or	a1, a1, a0
.Lpcrel_hi61:
    auipc	a0, %got_pcrel_hi(native_thread_intrinsic)
    ld	a0, %pcrel_lo(.Lpcrel_hi61)(a0)
    call	fputs
    addi	a0, a0, 1
    seqz	s8, a0
    j	.LBB15_59
.LBB15_28:
    li	s8, 1
.LBB15_29:
    li	s10, 0
    ld	s11, 64(sp)                     # 8-byte Folded Reload
    j	.LBB15_59
.LBB15_30:                              # %bb.relocation_check
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB15_43
# %bb.31:                               # %next.1780
    li	a1, 8
    mv	a0, s8
    call	calloc
    ld	s4, 104(sp)                     # 8-byte Folded Reload
    ld	s11, 64(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB15_49
# %bb.32:                               # %next.1791.lr.ph
    mv	s10, a0
    li	s8, 1
    li	s0, 9
    li	s1, 3
    li	s2, 4
    li	s5, 1
    j	.LBB15_34
.LBB15_33:                              # %bb.next_relocation
                                        #   in Loop: Header=BB15_34 Depth=1
    addi	s5, s5, 1
    ld	a0, 128(sp)                     # 8-byte Folded Reload
    beq	a0, s5, .LBB15_51
.LBB15_34:                              # %next.1791
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s7
    mv	a1, s9
    mv	a2, s3
    mv	a3, s5
    addi	a4, s6, -8
    call	asmx_elf_section
    beqz	a0, .LBB15_59
# %bb.35:                               # %next.1804
                                        #   in Loop: Header=BB15_34 Depth=1
    lbu	a0, 1(s6)
    lbu	a1, 0(s6)
    lbu	a2, 5(s6)
    lbu	a3, 6(s6)
    lbu	a4, 7(s6)
    lbu	a5, 4(s6)
    lbu	a6, 2(s6)
    lbu	a7, 3(s6)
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
    beq	a0, s0, .LBB15_37
# %bb.36:                               # %next.1804
                                        #   in Loop: Header=BB15_34 Depth=1
    bne	a0, s2, .LBB15_33
.LBB15_37:                              # %next.1815
                                        #   in Loop: Header=BB15_34 Depth=1
    lbu	a0, 49(s6)
    lbu	a1, 48(s6)
    lbu	a2, 53(s6)
    lbu	a3, 54(s6)
    lbu	a4, 55(s6)
    lbu	a5, 52(s6)
    lbu	a6, 50(s6)
    lbu	a7, 51(s6)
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
    ld	a1, 128(sp)                     # 8-byte Folded Reload
    bgeu	a0, a1, .LBB15_59
# %bb.38:                               # %next.1822
                                        #   in Loop: Header=BB15_34 Depth=1
    add	a1, a0, s11
    lbu	a1, 0(a1)
    beqz	a1, .LBB15_33
# %bb.39:                               # %next.1822
                                        #   in Loop: Header=BB15_34 Depth=1
    beq	a1, s1, .LBB15_59
# %bb.40:                               # %next.1831
                                        #   in Loop: Header=BB15_34 Depth=1
    slli	a0, a0, 3
    add	a0, a0, s10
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
    bnez	a1, .LBB15_59
# %bb.41:                               # %next.1838
                                        #   in Loop: Header=BB15_34 Depth=1
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 4(a0)
    sb	a5, 5(a0)
    sb	a6, 6(a0)
    sb	a7, 7(a0)
    sb	s5, 0(a0)
    sb	a1, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
    j	.LBB15_33
.LBB15_42:
    li	s8, 0
    j	.LBB15_59
.LBB15_43:
    li	s10, 0
.LBB15_44:
    ld	s2, 104(sp)                     # 8-byte Folded Reload
    ld	s4, 96(sp)                      # 8-byte Folded Reload
    ld	s11, 64(sp)                     # 8-byte Folded Reload
    addi	s5, s6, 72
    li	s8, 1
    li	s0, 2
    li	s1, 1
    j	.LBB15_46
.LBB15_45:                              # %bb.next_table
                                        #   in Loop: Header=BB15_46 Depth=1
    addi	s1, s1, 1
    ld	a0, 128(sp)                     # 8-byte Folded Reload
    beq	a0, s1, .LBB15_50
.LBB15_46:                              # %next.1931
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s7
    mv	a1, s9
    mv	a2, s3
    mv	a3, s1
    mv	a4, s5
    call	asmx_elf_section
    beqz	a0, .LBB15_59
# %bb.47:                               # %next.1944
                                        #   in Loop: Header=BB15_46 Depth=1
    lbu	a0, 81(s6)
    lbu	a1, 80(s6)
    lbu	a2, 85(s6)
    lbu	a3, 86(s6)
    lbu	a4, 87(s6)
    lbu	a5, 84(s6)
    lbu	a6, 82(s6)
    lbu	a7, 83(s6)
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
    bne	a0, s0, .LBB15_45
# %bb.48:                               # %next.1950
                                        #   in Loop: Header=BB15_46 Depth=1
    mv	a0, s7
    mv	a1, s9
    mv	a2, s3
    addi	a3, s6, -8
    mv	a4, s5
    mv	a5, s11
    mv	a6, s2
    mv	a7, s4
    call	native_data_symbols
    beqz	a0, .LBB15_45
    j	.LBB15_59
.LBB15_49:
    li	s8, 1
    li	s10, 0
    j	.LBB15_59
.LBB15_50:
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    j	.LBB15_23
.LBB15_51:                              # %bb.emit
    lbu	a0, 1(s4)
    lbu	a1, 0(s4)
    lbu	a2, 5(s4)
    lbu	a3, 6(s4)
    lbu	a4, 7(s4)
    lbu	a5, 4(s4)
    lbu	a6, 2(s4)
    lbu	a7, 3(s4)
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
    addi	s0, s10, 8
    li	s11, 1
    addi	s2, s6, -8
    j	.LBB15_54
.LBB15_52:                              # %next.1888
                                        #   in Loop: Header=BB15_54 Depth=1
    mv	a0, s5
    mv	a1, s7
    mv	a2, s2
    mv	a3, s11
    ld	a4, 96(sp)                      # 8-byte Folded Reload
    call	native_data_blob
    bnez	a0, .LBB15_58
.LBB15_53:                              # %bb.next_blob
                                        #   in Loop: Header=BB15_54 Depth=1
    addi	s11, s11, 1
    addi	s0, s0, 8
    ld	a0, 128(sp)                     # 8-byte Folded Reload
    beq	a0, s11, .LBB15_44
.LBB15_54:                              # %next.1851
                                        # =>This Inner Loop Header: Depth=1
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    add	a0, a0, s11
    lbu	s1, 0(a0)
    beqz	s1, .LBB15_53
# %bb.55:                               # %next.1856
                                        #   in Loop: Header=BB15_54 Depth=1
    mv	a0, s7
    mv	a1, s9
    mv	a2, s3
    mv	a3, s11
    mv	a4, s2
    call	asmx_elf_section
    li	s8, 1
    beqz	a0, .LBB15_58
# %bb.56:                               # %next.1869
                                        #   in Loop: Header=BB15_54 Depth=1
    lbu	a0, 9(s6)
    lbu	a1, 10(s6)
    lbu	a2, 11(s6)
    lbu	a3, 8(s6)
    lbu	a4, 12(s6)
    lbu	a5, 13(s6)
    lbu	a6, 14(s6)
    lbu	a7, 15(s6)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    or	a1, a1, a4
    addi	s1, s1, -2
    slli	a1, a1, 32
    seqz	a2, s1
    or	a0, a0, a1
    not	a1, a2
    and	a0, a0, a1
    sb	a0, 8(s6)
    lbu	a1, 1(s0)
    lbu	a2, 0(s0)
    lbu	a3, 5(s0)
    lbu	a4, 6(s0)
    lbu	a5, 7(s0)
    lbu	a6, 4(s0)
    lbu	a7, 2(s0)
    lbu	t0, 3(s0)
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
    or	a5, a2, a1
    beqz	a5, .LBB15_52
# %bb.57:                               # %bb.emit_relocated
                                        #   in Loop: Header=BB15_54 Depth=1
    andi	t0, a0, 1
    mv	a0, s7
    mv	a1, s9
    mv	a2, s3
    ld	a3, 64(sp)                      # 8-byte Folded Reload
    mv	a4, s11
    ld	a6, 104(sp)                     # 8-byte Folded Reload
    ld	a7, 96(sp)                      # 8-byte Folded Reload
    sd	t0, 0(sp)
    call	asmx_emit_native_relocated
    beqz	a0, .LBB15_53
.LBB15_58:
    ld	s11, 64(sp)                     # 8-byte Folded Reload
.LBB15_59:                              # %common.ret.sink.split
    mv	a0, s10
    call	free
    mv	a0, s11
    call	free
    mv	s11, s8
.LBB15_60:                              # %common.ret
    mv	a0, s11
    ld	ra, 232(sp)                     # 8-byte Folded Reload
    ld	s0, 224(sp)                     # 8-byte Folded Reload
    ld	s1, 216(sp)                     # 8-byte Folded Reload
    ld	s2, 208(sp)                     # 8-byte Folded Reload
    ld	s3, 200(sp)                     # 8-byte Folded Reload
    ld	s4, 192(sp)                     # 8-byte Folded Reload
    ld	s5, 184(sp)                     # 8-byte Folded Reload
    ld	s6, 176(sp)                     # 8-byte Folded Reload
    ld	s7, 168(sp)                     # 8-byte Folded Reload
    ld	s8, 160(sp)                     # 8-byte Folded Reload
    ld	s9, 152(sp)                     # 8-byte Folded Reload
    ld	s10, 144(sp)                    # 8-byte Folded Reload
    ld	s11, 136(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 240
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end15:
    .size	asmx_emit_native_elf_data, .Lfunc_end15-asmx_emit_native_elf_data
    .cfi_endproc
                                        # -- End function
    .type	native_data_sections,@object    # @native_data_sections
    .section	.rodata,"a",@progbits
    .globl	native_data_sections
native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"
    .size	native_data_sections, 73

    .type	native_section_header,@object   # @native_section_header
    .globl	native_section_header
native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "
    .size	native_section_header, 40

    .type	native_section_global,@object   # @native_section_global
    .globl	native_section_global
native_section_global:
    .asciz	"global"
    .size	native_section_global, 7

    .type	native_section_const,@object    # @native_section_const
    .globl	native_section_const
native_section_const:
    .asciz	"constant"
    .size	native_section_const, 9

    .type	native_section_open,@object     # @native_section_open
    .globl	native_section_open
native_section_open:
    .asciz	"c\""
    .size	native_section_open, 3

    .type	native_section_close,@object    # @native_section_close
    .globl	native_section_close
native_section_close:
    .asciz	"\""
    .size	native_section_close, 2

    .type	native_section_zero,@object     # @native_section_zero
    .globl	native_section_zero
native_section_zero:
    .asciz	"zeroinitializer"
    .size	native_section_zero, 16

    .type	native_section_align,@object    # @native_section_align
    .globl	native_section_align
native_section_align:
    .asciz	", align #0\n"
    .size	native_section_align, 12

    .type	native_section_hex,@object      # @native_section_hex
    .globl	native_section_hex
native_section_hex:
    .ascii	"0123456789ABCDEF"
    .size	native_section_hex, 16

    .type	native_section_public,@object   # @native_section_public
    .globl	native_section_public
native_section_public:
    .zero	1
    .size	native_section_public, 1

    .type	native_section_local,@object    # @native_section_local
    .globl	native_section_local
native_section_local:
    .asciz	"private"
    .size	native_section_local, 8

    .type	native_section_weak,@object     # @native_section_weak
    .globl	native_section_weak
native_section_weak:
    .asciz	"weak"
    .size	native_section_weak, 5

    .type	native_section_hidden,@object   # @native_section_hidden
    .globl	native_section_hidden
native_section_hidden:
    .asciz	" hidden"
    .size	native_section_hidden, 8

    .type	native_section_reserved,@object # @native_section_reserved
    .globl	native_section_reserved
native_section_reserved:
    .asciz	"asmx.data."
    .size	native_section_reserved, 11

    .type	native_section_relro,@object    # @native_section_relro
    .globl	native_section_relro
native_section_relro:
    .asciz	".data.rel.ro"
    .size	native_section_relro, 13

    .type	native_thread_local,@object     # @native_thread_local
    .globl	native_thread_local
native_thread_local:
    .asciz	"thread_local "
    .size	native_thread_local, 14

    .type	native_thread_alias,@object     # @native_thread_alias
    .globl	native_thread_alias
native_thread_alias:
    .asciz	" thread_local"
    .size	native_thread_alias, 14

    .type	native_thread_intrinsic,@object # @native_thread_intrinsic
    .globl	native_thread_intrinsic
native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"
    .size	native_thread_intrinsic, 47

    .type	native_thread_target,@object    # @native_thread_target
    .globl	native_thread_target
native_thread_target:
    .asciz	"-linux-"
    .size	native_thread_target, 8

    .type	native_alias_head,@object       # @native_alias_head
    .globl	native_alias_head
native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."
    .size	native_alias_head, 69

    .type	native_alias_tail,@object       # @native_alias_tail
    .globl	native_alias_tail
native_alias_tail:
    .asciz	"#1, i64 #3)\n"
    .size	native_alias_tail, 13

    .type	native_section_external,@object # @native_section_external
    .globl	native_section_external
native_section_external:
    .asciz	"@#s = external global i8\n"
    .size	native_section_external, 26

    .type	native_thread_external,@object  # @native_thread_external
    .globl	native_thread_external
native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"
    .size	native_thread_external, 39

    .type	native_data_text_section,@object # @native_data_text_section
    .globl	native_data_text_section
native_data_text_section:
    .asciz	".text"
    .size	native_data_text_section, 6

    .type	native_data_section_directive,@object # @native_data_section_directive
    .globl	native_data_section_directive
native_data_section_directive:
    .asciz	".section"
    .size	native_data_section_directive, 9

    .type	native_data_stack,@object       # @native_data_stack
    .globl	native_data_stack
native_data_stack:
    .asciz	".note.GNU-stack"
    .size	native_data_stack, 16

    .type	native_data_stack_quoted,@object # @native_data_stack_quoted
    .globl	native_data_stack_quoted
native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""
    .size	native_data_stack_quoted, 18

    .type	native_data_a64_adr,@object     # @native_data_a64_adr
    .globl	native_data_a64_adr
native_data_a64_adr:
    .asciz	"adr"
    .size	native_data_a64_adr, 4

    .type	native_data_rv_adr,@object      # @native_data_rv_adr
    .globl	native_data_rv_adr
native_data_rv_adr:
    .asciz	"lla"
    .size	native_data_rv_adr, 4

    .type	native_data_address,@object     # @native_data_address
    .globl	native_data_address
native_data_address:
    .asciz	"    addr #b, #s\n"
    .size	native_data_address, 17

    .type	native_data_adrp,@object        # @native_data_adrp
    .globl	native_data_adrp
native_data_adrp:
    .asciz	"adrp"
    .size	native_data_adrp, 5

    .type	native_data_a64_add,@object     # @native_data_a64_add
    .globl	native_data_a64_add
native_data_a64_add:
    .asciz	"add"
    .size	native_data_a64_add, 4

    .type	native_data_lo12,@object        # @native_data_lo12
    .globl	native_data_lo12
native_data_lo12:
    .asciz	"lo12"
    .size	native_data_lo12, 5

    .type	native_data_got,@object         # @native_data_got
    .globl	native_data_got
native_data_got:
    .asciz	"got"
    .size	native_data_got, 4

    .type	native_data_got_lo12,@object    # @native_data_got_lo12
    .globl	native_data_got_lo12
native_data_got_lo12:
    .asciz	"got_lo12"
    .size	native_data_got_lo12, 9

    .type	native_data_ldr,@object         # @native_data_ldr
    .globl	native_data_ldr
native_data_ldr:
    .asciz	"ldr"
    .size	native_data_ldr, 4

    .type	native_data_page_safe,@object   # @native_data_page_safe
    .globl	native_data_page_safe
native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"
    .size	native_data_page_safe, 41

    .type	native_data_a64_memory,@object  # @native_data_a64_memory
    .globl	native_data_a64_memory
native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"
    .size	native_data_a64_memory, 57

    .type	native_data_address_temp,@object # @native_data_address_temp
    .globl	native_data_address_temp
native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"
    .size	native_data_address_temp, 34

    .type	native_data_page_kill,@object   # @native_data_page_kill
    .globl	native_data_page_kill
native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	native_data_page_kill, 19

    .type	native_data_page_load,@object   # @native_data_page_load
    .globl	native_data_page_load
native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"
    .size	native_data_page_load, 39

    .type	native_data_page_store,@object  # @native_data_page_store
    .globl	native_data_page_store
native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"
    .size	native_data_page_store, 40

    .type	native_data_width8,@object      # @native_data_width8
    .globl	native_data_width8
native_data_width8:
    .asciz	"8"
    .size	native_data_width8, 2

    .type	native_data_width16,@object     # @native_data_width16
    .globl	native_data_width16
native_data_width16:
    .asciz	"16"
    .size	native_data_width16, 3

    .type	native_data_width32,@object     # @native_data_width32
    .globl	native_data_width32
native_data_width32:
    .asciz	"32"
    .size	native_data_width32, 3

    .type	native_data_signed32,@object    # @native_data_signed32
    .globl	native_data_signed32
native_data_signed32:
    .asciz	"32s"
    .size	native_data_signed32, 4

    .type	native_data_width64,@object     # @native_data_width64
    .globl	native_data_width64
native_data_width64:
    .asciz	"64"
    .size	native_data_width64, 3

    .type	native_data_directives,@object  # @native_data_directives
    .globl	native_data_directives
native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"
    .size	native_data_directives, 232

    .section	".note.GNU-stack","",@progbits
