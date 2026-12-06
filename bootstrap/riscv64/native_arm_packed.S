    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	neon_find                       # -- Begin function neon_find
    .p2align	1
    .type	neon_find,@function
neon_find:                              # @neon_find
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
    lbu	a1, 0(a1)
    beqz	a1, .LBB0_4
# %bb.1:                                # %next.6.preheader
    mv	s1, a2
    mv	s2, a0
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    add	s0, s0, s1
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
    .size	neon_find, .Lfunc_end0-neon_find
    .cfi_endproc
                                        # -- End function
    .globl	neon_character                  # -- Begin function neon_character
    .p2align	1
    .type	neon_character,@function
neon_character:                         # @neon_character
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
.Lfunc_end1:
    .size	neon_character, .Lfunc_end1-neon_character
                                        # -- End function
    .globl	neon_arranged_register          # -- Begin function neon_arranged_register
    .p2align	1
    .type	neon_arranged_register,@function
neon_arranged_register:                 # @neon_arranged_register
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
    lbu	a2, 0(a0)
    li	a3, 118
    bne	a2, a3, .LBB2_11
# %bb.1:                                # %next.38
    lbu	a2, 1(a0)
    addi	s1, a0, 1
    li	a0, 46
    mv	s4, s1
    beq	a2, a0, .LBB2_5
# %bb.2:                                # %next.47.preheader
    li	a3, 246
    mv	a4, s1
.LBB2_3:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    addi	a2, a2, -58
    zext.b	a2, a2
    bltu	a2, a3, .LBB2_11
# %bb.4:                                # %next.53
                                        #   in Loop: Header=BB2_3 Depth=1
    lbu	a2, 1(a4)
    addi	s4, a4, 1
    mv	a4, s4
    bne	a2, a0, .LBB2_3
.LBB2_5:                                # %bb.layout
    mv	s2, a1
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(neon_layouts)
    ld	s0, %pcrel_lo(.Lpcrel_hi0)(a0)
    addi	s3, s4, 1
.LBB2_6:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB2_8
# %bb.7:                                # %next.13.i
                                        #   in Loop: Header=BB2_6 Depth=1
    lbu	a0, 20(s0)
    addi	s0, s0, 20
    bnez	a0, .LBB2_6
    j	.LBB2_12
.LBB2_8:                                # %neon_find.exit
    beqz	s0, .LBB2_11
# %bb.9:                                # %next.66
    sb	zero, 0(s4)
    mv	a0, s1
    mv	a1, s2
    call	asmx_literal
    li	a1, 46
    sb	a1, 0(s4)
    beqz	a0, .LBB2_12
# %bb.10:                               # %next.77
    lbu	a0, 1(s2)
    lbu	a1, 2(s2)
    lbu	a2, 3(s2)
    lbu	a3, 0(s2)
    lbu	a4, 5(s2)
    lbu	a5, 6(s2)
    lbu	a6, 7(s2)
    lbu	a7, 4(s2)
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
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    srli	a4, s0, 32
    srli	a5, s0, 40
    srli	a6, s0, 48
    srli	a7, s0, 56
    sb	a4, 68(s2)
    sb	a5, 69(s2)
    sb	a6, 70(s2)
    sb	a7, 71(s2)
    sb	s0, 64(s2)
    sb	a1, 65(s2)
    sb	a2, 66(s2)
    sb	a3, 67(s2)
    call	asmx_arm_fp_name
    j	.LBB2_12
.LBB2_11:
    li	a0, 0
.LBB2_12:                               # %common.ret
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
    .size	neon_arranged_register, .Lfunc_end2-neon_arranged_register
    .cfi_endproc
                                        # -- End function
    .globl	neon_memory                     # -- Begin function neon_memory
    .p2align	1
    .type	neon_memory,@function
neon_memory:                            # @neon_memory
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
    mv	s2, a2
    mv	s0, a1
    li	a1, 8
    beq	a3, a1, .LBB3_2
# %bb.1:                                # %entry
    li	a1, 6
    bne	a3, a1, .LBB3_17
.LBB3_2:                                # %next.102
    lbu	a1, 9(s2)
    lbu	a2, 8(s2)
    lbu	a5, 13(s2)
    lbu	a6, 14(s2)
    lbu	a7, 15(s2)
    lbu	t0, 12(s2)
    lbu	t1, 10(s2)
    lbu	t2, 11(s2)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a2, a2, a5
    or	a1, a6, a1
    slli	a2, a2, 32
    or	a2, a2, a1
    lbu	s4, 0(a2)
    addi	a5, s4, -100
    li	a6, 15
    li	a1, 0
    bltu	a6, a5, .LBB3_18
# %bb.3:                                # %next.102
    lui	a6, 10
    addi	a6, a6, 1
    srl	a5, a6, a5
    andi	a5, a5, 1
    beqz	a5, .LBB3_18
# %bb.4:                                # %next.120
    mv	s7, a3
    mv	s6, a0
    mv	s5, a4
    addi	a0, a2, 1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB3_17
# %bb.5:                                # %next.129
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
    call	asmx_arm_fp_name
    beqz	a0, .LBB3_17
# %bb.6:                                # %next.136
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
    bne	a1, a2, .LBB3_17
# %bb.7:                                # %next.144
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 91
    bne	a1, a2, .LBB3_17
# %bb.8:                                # %next.152
    mv	s1, a0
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
    mv	a2, s0
    call	asmx_arm_register
    beqz	a0, .LBB3_17
# %bb.9:                                # %next.162
    li	a1, 6
    bne	s7, a1, .LBB3_11
# %bb.10:
    mv	a2, s7
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(neon_zero)
    ld	s3, %pcrel_lo(.Lpcrel_hi1)(a1)
    j	.LBB3_13
.LBB3_11:                               # %next.165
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB3_17
# %bb.12:                               # %next.173
    lbu	a1, 49(s2)
    lbu	a2, 48(s2)
    lbu	a3, 53(s2)
    lbu	a4, 54(s2)
    lbu	a5, 55(s2)
    lbu	a6, 52(s2)
    lbu	a7, 50(s2)
    lbu	t0, 51(s2)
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
    addi	a2, a2, -35
    seqz	s3, a2
    add	s3, s3, a1
    mv	s8, a0
    mv	a0, s3
    mv	a1, s0
    call	asmx_literal
    mv	a2, s7
    mv	a1, a0
    mv	a0, s8
    beqz	a1, .LBB3_18
.LBB3_13:                               # %bb.close
    slli	a2, a2, 3
    add	a2, a2, s2
    lbu	a1, -7(a2)
    lbu	a3, -8(a2)
    lbu	a4, -3(a2)
    lbu	a5, -2(a2)
    lbu	a6, -1(a2)
    lbu	a7, -4(a2)
    lbu	t0, -6(a2)
    lbu	a2, -5(a2)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a2, a2, 24
    or	a2, a2, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a1, 0(a1)
    li	a2, 93
    bne	a1, a2, .LBB3_17
# %bb.14:                               # %next.200
    li	a1, 113
    bne	s4, a1, .LBB3_19
# %bb.15:                               # %bb.packed
    mv	a1, s6
    beqz	s5, .LBB3_29
# %bb.16:                               # %next.249
    mv	s2, a0
    mv	a0, a1
    mv	a1, s0
    mv	a2, s1
    li	a3, 0
    call	asmx_arm_vector_low
    mv	a1, a0
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(neon_store)
    ld	a2, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a6, s1
    j	.LBB3_30
.LBB3_17:
    li	a1, 0
.LBB3_18:                               # %common.ret
    mv	a0, a1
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
.LBB3_19:                               # %next.202
    .cfi_restore_state
    li	a5, 115
    mv	a4, s5
    mv	a2, s6
    beq	s4, a5, .LBB3_21
# %bb.20:                               # %next.202
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(neon_scalar_load_wide)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    j	.LBB3_22
.LBB3_21:
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(neon_scalar_load_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
.LBB3_22:                               # %next.202
    mv	a3, s1
    beq	s4, a5, .LBB3_24
# %bb.23:                               # %next.202
.Lpcrel_hi5:
    auipc	a5, %got_pcrel_hi(neon_scalar_store_wide)
    ld	t0, %pcrel_lo(.Lpcrel_hi5)(a5)
    j	.LBB3_25
.LBB3_24:
.Lpcrel_hi4:
    auipc	a5, %got_pcrel_hi(neon_scalar_store_word)
    ld	t0, %pcrel_lo(.Lpcrel_hi4)(a5)
.LBB3_25:                               # %next.202
    srli	a5, a3, 8
    srli	a6, a3, 16
    srli	a7, a3, 24
    srli	t1, a3, 32
    srli	t2, a3, 40
    srli	t3, a3, 48
    srli	t4, a3, 56
    beqz	a4, .LBB3_27
# %bb.26:                               # %next.202
    mv	a1, t0
.LBB3_27:                               # %next.202
    sb	t1, 12(s0)
    sb	t2, 13(s0)
    sb	t3, 14(s0)
    sb	t4, 15(s0)
    sb	a3, 8(s0)
    sb	a5, 9(s0)
    sb	a6, 10(s0)
    sb	a7, 11(s0)
    srli	a3, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    srli	t1, a0, 56
    sb	a6, 20(s0)
    sb	a7, 21(s0)
    sb	t0, 22(s0)
    sb	t1, 23(s0)
    sb	a0, 16(s0)
    sb	a3, 17(s0)
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    srli	a0, s3, 8
    srli	a3, s3, 16
    srli	a4, s3, 24
    srli	a5, s3, 32
    srli	a6, s3, 40
    srli	a7, s3, 48
    srli	t0, s3, 56
    sb	a5, 28(s0)
    sb	a6, 29(s0)
    sb	a7, 30(s0)
    sb	t0, 31(s0)
    sb	s3, 24(s0)
    sb	a0, 25(s0)
    sb	a3, 26(s0)
    sb	a4, 27(s0)
    mv	a0, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 1
    bnez	s5, .LBB3_18
# %bb.28:                               # %next.237
    li	a3, 2
    j	.LBB3_33
.LBB3_29:
.Lpcrel_hi6:
    auipc	a2, %got_pcrel_hi(neon_load)
    ld	a2, %pcrel_lo(.Lpcrel_hi6)(a2)
    mv	a6, s3
    mv	s3, a0
    mv	s2, s1
.LBB3_30:                               # %bb.exchange
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(neon_qword)
    ld	a3, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	s4, a1
    mv	a0, a1
    mv	a1, s0
    mv	a4, s2
    mv	a5, s3
    li	a7, 0
    call	asmx_expand_native_vector
    snez	a1, a0
    bnez	s5, .LBB3_18
# %bb.31:                               # %bb.exchange
    beqz	a0, .LBB3_18
# %bb.32:                               # %next.296
    mv	a0, s4
    call	strlen
    add	a0, a0, s4
    li	a3, 1
.LBB3_33:                               # %common.ret
    mv	a1, s0
    mv	a2, s1
    call	asmx_arm_vector_low
    li	a1, 1
    j	.LBB3_18
.Lfunc_end3:
    .size	neon_memory, .Lfunc_end3-neon_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_packed           # -- Begin function asmx_lower_arm_packed
    .p2align	1
    .type	asmx_lower_arm_packed,@function
asmx_lower_arm_packed:                  # @asmx_lower_arm_packed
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
    li	a4, 4
    bgeu	a3, a4, .LBB4_3
.LBB4_1:
    li	a0, 0
.LBB4_2:                                # %common.ret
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
.LBB4_3:                                # %next.320
    .cfi_restore_state
    .cfi_remember_state
    mv	s2, a3
    mv	s1, a0
    mv	s0, a1
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a3, 5(a2)
    lbu	a4, 6(a2)
    lbu	a5, 7(a2)
    lbu	a6, 4(a2)
    lbu	a7, 2(a2)
    mv	s3, a2
    lbu	a2, 3(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a2, a2, 24
    or	a2, a2, a7
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s5, a1, a0
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(neon_ldr)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB4_5
# %bb.4:                                # %bb.load
    mv	a0, s1
    mv	a1, s0
    mv	a2, s3
    mv	a3, s2
    li	a4, 0
    j	.LBB4_7
.LBB4_5:                                # %next.330
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(neon_str)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB4_8
# %bb.6:                                # %bb.store
    li	a4, 1
    mv	a0, s1
    mv	a1, s0
    mv	a2, s3
    mv	a3, s2
.LBB4_7:                                # %bb.load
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
    tail	neon_memory
.LBB4_8:                                # %next.6.i.preheader
    .cfi_restore_state
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(neon_codes)
    ld	s4, %pcrel_lo(.Lpcrel_hi11)(a0)
.LBB4_9:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s5
    mv	a1, s4
    call	asmx_streq
    bnez	a0, .LBB4_11
# %bb.10:                               # %next.13.i
                                        #   in Loop: Header=BB4_9 Depth=1
    lbu	a0, 10(s4)
    addi	s4, s4, 10
    bnez	a0, .LBB4_9
    j	.LBB4_2
.LBB4_11:                               # %neon_find.exit
    beqz	s4, .LBB4_1
# %bb.12:                               # %next.347
    lbu	s5, 9(s4)
    andi	s7, s5, 6
    beqz	s7, .LBB4_14
# %bb.13:                               # %next.347
    li	a2, 4
    j	.LBB4_15
.LBB4_14:
    li	a2, 6
.LBB4_15:                               # %next.347
    mv	a1, s0
    mv	a0, s3
    bne	s2, a2, .LBB4_1
# %bb.16:                               # %next.369
    lbu	a2, 17(a0)
    lbu	a3, 16(a0)
    lbu	a4, 21(a0)
    lbu	a5, 22(a0)
    lbu	a6, 23(a0)
    lbu	a7, 20(a0)
    lbu	t0, 18(a0)
    lbu	t1, 19(a0)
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
    bne	a2, a3, .LBB4_1
# %bb.17:                               # %next.377
    lbu	a2, 13(a0)
    lbu	a3, 9(a0)
    lbu	a4, 8(a0)
    lbu	a5, 12(a0)
    lbu	a6, 14(a0)
    lbu	a7, 15(a0)
    lbu	t0, 10(a0)
    lbu	a0, 11(a0)
    slli	a3, a3, 8
    slli	a2, a2, 8
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a7, a6
    lbu	s2, 8(s4)
    slli	t0, t0, 16
    slli	a0, a0, 24
    or	a0, a0, t0
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    call	neon_arranged_register
    beqz	a0, .LBB4_2
# %bb.18:                               # %next.386
    sd	s2, 8(sp)                       # 8-byte Folded Spill
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    lbu	a2, 24(s3)
    lbu	a3, 25(s3)
    lbu	a4, 28(s3)
    lbu	a5, 29(s3)
    lbu	a6, 30(s3)
    lbu	a7, 31(s3)
    mv	a1, s0
    lbu	t0, 64(s0)
    sd	t0, 16(sp)                      # 8-byte Folded Spill
    lbu	s10, 65(s0)
    lbu	s8, 66(s0)
    lbu	s9, 67(s0)
    lbu	t0, 26(s3)
    lbu	a0, 27(s3)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    lbu	s11, 68(s0)
    lbu	s4, 69(s0)
    lbu	s6, 70(s0)
    lbu	s2, 71(s0)
    slli	t0, t0, 16
    slli	a0, a0, 24
    or	a0, a0, t0
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    call	neon_arranged_register
    beqz	a0, .LBB4_2
# %bb.19:                               # %next.397
    slli	s10, s10, 8
    slli	s8, s8, 16
    slli	s9, s9, 24
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    or	a1, s10, a1
    or	a2, s9, s8
    slli	s4, s4, 8
    or	a1, a1, a2
    or	a3, s4, s11
    slli	s6, s6, 16
    slli	s2, s2, 24
    or	a4, s2, s6
    lbu	a5, 65(s0)
    lbu	a6, 68(s0)
    lbu	a7, 69(s0)
    or	a3, a3, a4
    lbu	a4, 64(s0)
    lbu	t0, 66(s0)
    lbu	t1, 67(s0)
    lbu	t2, 70(s0)
    lbu	t3, 71(s0)
    slli	a5, a5, 8
    slli	a7, a7, 8
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a3, a3, 32
    slli	t0, t0, 16
    slli	t2, t2, 16
    slli	t3, t3, 24
    slli	t1, t1, 24
    or	a6, t3, t2
    or	a7, t1, t0
    or	a5, a6, a5
    or	a4, a7, a4
    slli	a5, a5, 32
    or	s8, a3, a1
    or	a4, a4, a5
    bne	a4, s8, .LBB4_1
# %bb.20:                               # %next.404
    mv	a2, s0
    mv	s4, a0
    ld	s2, 8(sp)                       # 8-byte Folded Reload
    beqz	s7, .LBB4_24
.LBB4_21:                               # %bb.evaluate
    li	a1, 5
    bne	s2, a1, .LBB4_27
# %bb.22:                               # %bb.evaluate
    bne	a0, s4, .LBB4_27
# %bb.23:                               # %bb.zero
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(neon_clear_both)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s1
    ld	a3, 0(sp)                       # 8-byte Folded Reload
    call	asmx_render
    j	.LBB4_36
.LBB4_24:                               # %next.407
    lbu	a3, 33(s3)
    lbu	a4, 32(s3)
    lbu	a5, 37(s3)
    lbu	a6, 38(s3)
    lbu	a7, 39(s3)
    lbu	t0, 36(s3)
    lbu	t1, 34(s3)
    lbu	t2, 35(s3)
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
    bne	a3, a4, .LBB4_1
# %bb.25:                               # %next.415
    mv	a1, s3
    mv	s3, a0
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
    call	neon_arranged_register
    beqz	a0, .LBB4_2
# %bb.26:                               # %next.424
    mv	s4, a0
    mv	a2, s0
    lbu	a0, 65(s0)
    lbu	a1, 64(s0)
    lbu	a3, 69(s0)
    lbu	a4, 70(s0)
    lbu	a5, 71(s0)
    lbu	a6, 68(s0)
    lbu	a7, 66(s0)
    lbu	t0, 67(s0)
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
    or	a1, a1, a0
    mv	a0, s3
    bne	a1, s8, .LBB4_1
    j	.LBB4_21
.LBB4_27:                               # %next.441
    andi	a4, s5, 1
    andi	a3, s5, 8
    mv	a1, s1
    beqz	a4, .LBB4_29
# %bb.28:                               # %next.441
    li	s7, 12
    j	.LBB4_30
.LBB4_29:
    li	s7, 4
.LBB4_30:                               # %next.441
.Lpcrel_hi12:
    auipc	a4, %got_pcrel_hi(neon_portable)
    ld	s6, %pcrel_lo(.Lpcrel_hi12)(a4)
    slli	a4, s2, 3
    mv	s1, a0
    mv	s3, s4
    beqz	a3, .LBB4_32
# %bb.31:                               # %next.441
    mv	s1, s4
    mv	s3, a0
.LBB4_32:                               # %next.441
    andi	s5, s5, 2
    add	s6, s6, a4
    add	s7, s7, s8
    mv	s2, a0
    mv	a0, a1
    mv	a1, a2
    mv	a2, s1
    li	a3, 0
    call	asmx_arm_vector_low
    mv	s8, a0
    beq	s2, s4, .LBB4_34
# %bb.33:                               # %next.470
    mv	a0, s8
    mv	a1, s0
    mv	a2, s3
    li	a3, 0
    call	asmx_arm_vector_low
    mv	s8, a0
.LBB4_34:                               # %bb.expand
    mv	a0, s8
    mv	a1, s0
    mv	a2, s6
    mv	a3, s7
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    mv	a4, s2
    mv	a5, s1
    mv	a6, s3
    mv	a7, s5
    call	asmx_expand_native_vector
    beqz	a0, .LBB4_2
# %bb.35:                               # %next.497
    mv	a0, s8
    call	strlen
    add	a0, a0, s8
    li	a3, 1
    mv	a1, s0
    mv	a2, s2
    call	asmx_arm_vector_low
.LBB4_36:                               # %common.ret
    li	a0, 1
    j	.LBB4_2
.Lfunc_end4:
    .size	asmx_lower_arm_packed, .Lfunc_end4-asmx_lower_arm_packed
    .cfi_endproc
                                        # -- End function
    .type	neon_codes,@object              # @neon_codes
    .section	.rodata,"a",@progbits
    .globl	neon_codes
neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"
    .size	neon_codes, 171

    .type	neon_portable,@object           # @neon_portable
    .globl	neon_portable
neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"
    .size	neon_portable, 88

    .type	neon_layouts,@object            # @neon_layouts
    .globl	neon_layouts
neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"
    .size	neon_layouts, 161

    .type	neon_ldr,@object                # @neon_ldr
    .globl	neon_ldr
neon_ldr:
    .asciz	"ldr"
    .size	neon_ldr, 4

    .type	neon_str,@object                # @neon_str
    .globl	neon_str
neon_str:
    .asciz	"str"
    .size	neon_str, 4

    .type	neon_load,@object               # @neon_load
    .globl	neon_load
neon_load:
    .asciz	"vload"
    .size	neon_load, 6

    .type	neon_store,@object              # @neon_store
    .globl	neon_store
neon_store:
    .asciz	"vstore"
    .size	neon_store, 7

    .type	neon_qword,@object              # @neon_qword
    .globl	neon_qword
neon_qword:
    .asciz	"i64x2"
    .size	neon_qword, 6

    .type	neon_zero,@object               # @neon_zero
    .globl	neon_zero
neon_zero:
    .asciz	"0"
    .size	neon_zero, 2

    .type	neon_scalar_load_word,@object   # @neon_scalar_load_word
    .globl	neon_scalar_load_word
neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"
    .size	neon_scalar_load_word, 23

    .type	neon_scalar_load_wide,@object   # @neon_scalar_load_wide
    .globl	neon_scalar_load_wide
neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"
    .size	neon_scalar_load_wide, 23

    .type	neon_scalar_store_word,@object  # @neon_scalar_store_word
    .globl	neon_scalar_store_word
neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"
    .size	neon_scalar_store_word, 24

    .type	neon_scalar_store_wide,@object  # @neon_scalar_store_wide
    .globl	neon_scalar_store_wide
neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"
    .size	neon_scalar_store_wide, 24

    .type	neon_clear_both,@object         # @neon_clear_both
    .globl	neon_clear_both
neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"
    .size	neon_clear_both, 40

    .section	".note.GNU-stack","",@progbits
