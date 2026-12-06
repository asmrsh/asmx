    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_rv_fp_name                 # -- Begin function asmx_rv_fp_name
    .p2align	1
    .type	asmx_rv_fp_name,@function
asmx_rv_fp_name:                        # @asmx_rv_fp_name
# %bb.0:                                # %entry
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(rv_fp_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    slli	a2, a0, 3
    sub	a2, a2, a0
    sltiu	a0, a0, 32
    add	a1, a1, a2
    neg	a0, a0
    and	a0, a0, a1
    ret
.Lfunc_end0:
    .size	asmx_rv_fp_name, .Lfunc_end0-asmx_rv_fp_name
                                        # -- End function
    .globl	asmx_rv_fp_register             # -- Begin function asmx_rv_fp_register
    .p2align	1
    .type	asmx_rv_fp_register,@function
asmx_rv_fp_register:                    # @asmx_rv_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    lbu	a2, 0(a0)
    li	a3, 102
    bne	a2, a3, .LBB1_13
# %bb.1:                                # %next.21
    mv	s0, a1
    lbu	a1, 1(a0)
    li	a2, 116
    beq	a1, a2, .LBB1_11
# %bb.2:                                # %next.21
    li	a2, 115
    beq	a1, a2, .LBB1_7
# %bb.3:                                # %next.21
    li	a2, 97
    bne	a1, a2, .LBB1_14
# %bb.4:                                # %bb.argument
    addi	a0, a0, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB1_20
# %bb.5:                                # %next.35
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
    li	a1, 7
    bltu	a1, a0, .LBB1_13
# %bb.6:                                # %next.41
    addi	a0, a0, 10
    j	.LBB1_19
.LBB1_7:                                # %bb.saved
    addi	a0, a0, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB1_20
# %bb.8:                                # %next.52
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
    li	a1, 11
    bltu	a1, a0, .LBB1_13
# %bb.9:                                # %next.58
    li	a1, 2
    bltu	a0, a1, .LBB1_17
# %bb.10:                               # %next.58
    li	a1, 16
    j	.LBB1_18
.LBB1_11:                               # %bb.temporary
    addi	a0, a0, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB1_20
# %bb.12:                               # %next.74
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
    li	a1, 11
    bgeu	a1, a0, .LBB1_16
.LBB1_13:
    li	a0, 0
    j	.LBB1_20
.LBB1_14:                               # %bb.raw
    addi	a0, a0, 1
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB1_20
# %bb.15:                               # %next.94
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
    j	.LBB1_19
.LBB1_16:                               # %next.80
    sltiu	a1, a0, 8
    addi	a1, a1, -1
    andi	a1, a1, 20
    j	.LBB1_18
.LBB1_17:
    li	a1, 8
.LBB1_18:                               # %bb.name
    add	a0, a0, a1
.LBB1_19:                               # %bb.name
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(rv_fp_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    slli	a2, a0, 3
    sub	a2, a2, a0
    sltiu	a0, a0, 32
    add	a1, a1, a2
    neg	a0, a0
    and	a0, a0, a1
.LBB1_20:                               # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	asmx_rv_fp_register, .Lfunc_end1-asmx_rv_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_box_float               # -- Begin function asmx_rv_box_float
    .p2align	1
    .type	asmx_rv_box_float,@function
asmx_rv_box_float:                      # @asmx_rv_box_float
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a3, a2
    mv	a2, a1
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(rv_fp_box)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    tail	asmx_render
.Lfunc_end2:
    .size	asmx_rv_box_float, .Lfunc_end2-asmx_rv_box_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_return_float            # -- Begin function asmx_rv_return_float
    .p2align	1
    .type	asmx_rv_return_float,@function
asmx_rv_return_float:                   # @asmx_rv_return_float
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	a3, a2
    mv	s0, a1
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(rv_fp_unbox0)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    mv	a2, s0
    call	asmx_render
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(rv_fp_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    mv	a2, s0
    li	a3, 0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end3:
    .size	asmx_rv_return_float, .Lfunc_end3-asmx_rv_return_float
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_rounding                  # -- Begin function rv_fp_rounding
    .p2align	1
    .type	rv_fp_rounding,@function
rv_fp_rounding:                         # @rv_fp_rounding
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_remember_state
    mv	s0, a0
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(rv_fp_rne)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB4_2
# %bb.1:                                # %common.ret
    li	a0, 1
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB4_2:                                # %next.150
    .cfi_restore_state
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(rv_fp_dyn)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    tail	asmx_streq
.Lfunc_end4:
    .size	rv_fp_rounding, .Lfunc_end4-rv_fp_rounding
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_canonicalize              # -- Begin function rv_fp_canonicalize
    .p2align	1
    .type	rv_fp_canonicalize,@function
rv_fp_canonicalize:                     # @rv_fp_canonicalize
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a5, a3
    mv	a4, a1
    beqz	a3, .LBB5_2
# %bb.1:                                # %entry
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(rv_fp_f32)
    ld	a3, %pcrel_lo(.Lpcrel_hi8)(a1)
    j	.LBB5_3
.LBB5_2:
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(rv_fp_f64)
    ld	a3, %pcrel_lo(.Lpcrel_hi7)(a1)
.LBB5_3:                                # %entry
    srli	a1, a2, 8
    srli	a6, a2, 16
    srli	a7, a2, 24
    srli	t0, a2, 32
    srli	t1, a2, 40
    srli	t2, a2, 48
    srli	t3, a2, 56
    beqz	a5, .LBB5_5
# %bb.4:                                # %entry
.Lpcrel_hi10:
    auipc	a5, %got_pcrel_hi(rv_fp_nan32)
    ld	a5, %pcrel_lo(.Lpcrel_hi10)(a5)
    j	.LBB5_6
.LBB5_5:
.Lpcrel_hi9:
    auipc	a5, %got_pcrel_hi(rv_fp_nan64)
    ld	a5, %pcrel_lo(.Lpcrel_hi9)(a5)
.LBB5_6:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	s0, 24(sp)                      # 8-byte Folded Spill
    sd	s1, 16(sp)                      # 8-byte Folded Spill
    sd	s2, 8(sp)                       # 8-byte Folded Spill
    sd	s3, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset s0, -8
    .cfi_offset s1, -16
    .cfi_offset s2, -24
    .cfi_offset s3, -32
    srli	t4, a5, 8
    srli	t5, a5, 16
    srli	t6, a5, 24
    srli	s0, a5, 32
    srli	s1, a5, 40
    srli	s2, a5, 48
    srli	s3, a5, 56
    sb	t0, 12(a4)
    sb	t1, 13(a4)
    sb	t2, 14(a4)
    sb	t3, 15(a4)
.Lpcrel_hi11:
    auipc	t0, %got_pcrel_hi(rv_fp_canonical)
    sb	a2, 8(a4)
    sb	a1, 9(a4)
    sb	a6, 10(a4)
    sb	a7, 11(a4)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(t0)
    sb	s0, 20(a4)
    sb	s1, 21(a4)
    sb	s2, 22(a4)
    sb	s3, 23(a4)
    sb	a5, 16(a4)
    sb	t4, 17(a4)
    mv	a2, a4
    sb	t5, 18(a4)
    sb	t6, 19(a4)
    ld	s0, 24(sp)                      # 8-byte Folded Reload
    ld	s1, 16(sp)                      # 8-byte Folded Reload
    ld	s2, 8(sp)                       # 8-byte Folded Reload
    ld	s3, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end5:
    .size	rv_fp_canonicalize, .Lfunc_end5-rv_fp_canonicalize
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_memory                    # -- Begin function rv_fp_memory
    .p2align	1
    .type	rv_fp_memory,@function
rv_fp_memory:                           # @rv_fp_memory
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
    mv	s0, a1
    li	a1, 7
    bne	a3, a1, .LBB6_8
# %bb.1:                                # %next.203
    mv	s3, a2
    mv	s6, a0
    mv	s4, a4
    mv	s5, a5
    lbu	a0, 9(a2)
    lbu	a1, 8(a2)
    lbu	a2, 13(a2)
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
    mv	a1, s0
    call	asmx_rv_fp_register
    beqz	a0, .LBB6_9
# %bb.2:                                # %next.212
    mv	s1, a0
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
    or	s2, a2, a0
    mv	a0, s2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB6_9
# %bb.3:                                # %next.221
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
    li	a1, 40
    bne	a0, a1, .LBB6_8
# %bb.4:                                # %next.229
    lbu	a0, 49(s3)
    lbu	a1, 48(s3)
    lbu	a2, 53(s3)
    lbu	a3, 54(s3)
    lbu	a4, 55(s3)
    lbu	a5, 52(s3)
    lbu	a6, 50(s3)
    lbu	a7, 51(s3)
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
    li	a1, 41
    bne	a0, a1, .LBB6_8
# %bb.5:                                # %next.237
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
    call	asmx_rv_register
    beqz	a0, .LBB6_9
# %bb.6:                                # %next.244
    srli	a1, s1, 8
    srli	a2, s1, 16
    srli	a3, s1, 24
    srli	a4, s1, 32
    srli	a5, s1, 40
    srli	a6, s1, 48
    srli	a7, s1, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s1, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	a0, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    mv	a1, s4
    beqz	s4, .LBB6_10
# %bb.7:                                # %next.244
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(rv_fp_load32)
    ld	a2, %pcrel_lo(.Lpcrel_hi13)(a0)
    j	.LBB6_11
.LBB6_8:
    li	a0, 0
.LBB6_9:                                # %common.ret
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
.LBB6_10:
    .cfi_restore_state
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(rv_fp_load64)
    ld	a2, %pcrel_lo(.Lpcrel_hi12)(a0)
.LBB6_11:                               # %next.244
    mv	a3, s5
    mv	a0, s6
    beqz	a1, .LBB6_13
# %bb.12:                               # %next.244
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(rv_fp_store32)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    j	.LBB6_14
.LBB6_13:
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(rv_fp_store64)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
.LBB6_14:                               # %next.244
    beqz	a3, .LBB6_16
# %bb.15:                               # %next.244
    mv	a1, a2
.LBB6_16:                               # %next.244
    mv	a2, s0
    mv	a3, s2
    call	asmx_render
    mv	a2, a0
    and	a1, s5, s4
    li	a0, 1
    beqz	a1, .LBB6_9
# %bb.17:                               # %next.280
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(rv_fp_box)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    li	a0, 1
    j	.LBB6_9
.Lfunc_end6:
    .size	rv_fp_memory, .Lfunc_end6-rv_fp_memory
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_integer_type              # -- Begin function rv_fp_integer_type
    .p2align	1
    .type	rv_fp_integer_type,@function
rv_fp_integer_type:                     # @rv_fp_integer_type
# %bb.0:                                # %entry
    lbu	a1, 0(a0)
    li	a2, 108
    beq	a1, a2, .LBB7_2
# %bb.1:                                # %entry
    li	a2, 119
    bne	a1, a2, .LBB7_5
.LBB7_2:                                # %next.301
    lbu	a0, 1(a0)
    addi	a0, a0, -117
    li	a2, 119
    seqz	a0, a0
    beq	a1, a2, .LBB7_4
# %bb.3:                                # %next.301
    li	a1, 3
    add	a0, a0, a1
    ret
.LBB7_4:
    li	a1, 1
    add	a0, a0, a1
    ret
.LBB7_5:
    li	a0, 0
    ret
.Lfunc_end7:
    .size	rv_fp_integer_type, .Lfunc_end7-rv_fp_integer_type
                                        # -- End function
    .globl	rv_fp_integer_convert           # -- Begin function rv_fp_integer_convert
    .p2align	1
    .type	rv_fp_integer_convert,@function
rv_fp_integer_convert:                  # @rv_fp_integer_convert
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
    lbu	s2, 5(a4)
    li	a5, 114
    li	s0, 0
    blt	a5, s2, .LBB8_3
# %bb.1:                                # %entry
    li	a5, 100
    beq	s2, a5, .LBB8_7
# %bb.2:                                # %entry
    li	a5, 108
    beq	s2, a5, .LBB8_5
    j	.LBB8_41
.LBB8_3:                                # %entry
    li	a5, 115
    beq	s2, a5, .LBB8_7
# %bb.4:                                # %entry
    li	a5, 119
    bne	s2, a5, .LBB8_41
.LBB8_5:                                # %rv_fp_integer_type.exit
    lbu	a5, 6(a4)
    addi	a5, a5, -117
    li	a6, 119
    seqz	s4, a5
    beq	s2, a6, .LBB8_11
# %bb.6:                                # %rv_fp_integer_type.exit
    li	a5, 3
    j	.LBB8_12
.LBB8_7:                                # %bb.decode_integer_source
    lbu	a5, 7(a4)
    li	a6, 119
    beq	a5, a6, .LBB8_9
# %bb.8:                                # %bb.decode_integer_source
    li	a7, 108
    bne	a5, a7, .LBB8_40
.LBB8_9:                                # %rv_fp_integer_type.exit114
    lbu	a4, 8(a4)
    addi	a4, a4, -117
    seqz	s4, a4
    beq	a5, a6, .LBB8_14
# %bb.10:                               # %rv_fp_integer_type.exit114
    li	a4, 3
    j	.LBB8_15
.LBB8_11:
    li	a5, 1
.LBB8_12:                               # %rv_fp_integer_type.exit
    add	s4, s4, a5
    andi	a5, s4, 1
    xori	a6, a5, 7
    add	a6, a6, a4
    lbu	a6, 0(a6)
    li	a7, 46
    bne	a6, a7, .LBB8_40
# %bb.13:                               # %next.349
    sub	a4, a4, a5
    lbu	a4, 8(a4)
    j	.LBB8_16
.LBB8_14:
    li	a4, 1
.LBB8_15:                               # %rv_fp_integer_type.exit114
    add	s4, s4, a4
    mv	a4, s2
.LBB8_16:                               # %bb.precision_kind
    zext.b	s5, a4
    li	a4, 115
    beq	s5, a4, .LBB8_18
# %bb.17:                               # %bb.precision_kind
    li	a5, 100
    bne	s5, a5, .LBB8_40
.LBB8_18:                               # %next.371
    beq	s5, a4, .LBB8_23
# %bb.19:                               # %next.371
.Lpcrel_hi18:
    auipc	a4, %got_pcrel_hi(rv_fp_f64)
    ld	s0, %pcrel_lo(.Lpcrel_hi18)(a4)
    li	a4, 6
    beq	a3, a4, .LBB8_24
.LBB8_20:                               # %next.385
    li	a4, 115
    beq	s2, a4, .LBB8_22
# %bb.21:                               # %next.385
    li	a4, 100
    bne	s2, a4, .LBB8_40
.LBB8_22:                               # %next.387
    mv	s7, a0
    li	a0, 4
    beq	a3, a0, .LBB8_30
    j	.LBB8_40
.LBB8_23:
.Lpcrel_hi17:
    auipc	a4, %got_pcrel_hi(rv_fp_f32)
    ld	s0, %pcrel_lo(.Lpcrel_hi17)(a4)
    li	a4, 6
    bne	a3, a4, .LBB8_20
.LBB8_24:                               # %bb.rounding
    lbu	a3, 33(a2)
    lbu	a4, 32(a2)
    lbu	a5, 37(a2)
    lbu	a6, 38(a2)
    lbu	a7, 39(a2)
    lbu	t0, 36(a2)
    lbu	t1, 34(a2)
    lbu	t2, 35(a2)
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
    bne	a3, a4, .LBB8_40
# %bb.25:                               # %next.399
    mv	s7, a0
    mv	s3, a1
    lbu	a0, 41(a2)
    lbu	a1, 40(a2)
    lbu	a3, 42(a2)
    lbu	a4, 43(a2)
    slli	a0, a0, 8
    lbu	a5, 45(a2)
    lbu	a6, 46(a2)
    lbu	a7, 47(a2)
    mv	s6, a2
    lbu	a2, 44(a2)
    or	a0, a0, a1
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a2, a5
    or	a1, a7, a6
    or	a0, a0, a3
    or	a1, a1, a2
    slli	a1, a1, 32
    li	a2, 100
    or	s1, a1, a0
    beq	s2, a2, .LBB8_27
# %bb.26:                               # %next.399
    li	a0, 115
    bne	s2, a0, .LBB8_29
.LBB8_27:                               # %bb.nearest
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(rv_fp_rne)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s1
    call	asmx_streq
    mv	a1, s3
    mv	a2, s6
    bnez	a0, .LBB8_30
# %bb.28:                               # %rv_fp_rounding.exit
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(rv_fp_dyn)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    mv	a0, s1
    call	asmx_streq
    mv	a2, s6
    mv	a1, s3
    bnez	a0, .LBB8_30
    j	.LBB8_40
.LBB8_29:                               # %next.403
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(rv_fp_rtz)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, s1
    call	asmx_streq
    mv	a1, s3
    mv	a2, s6
    beqz	a0, .LBB8_40
.LBB8_30:                               # %bb.operands
    lbu	a0, 9(a2)
    lbu	a3, 10(a2)
    lbu	a4, 8(a2)
    lbu	a5, 11(a2)
    lbu	a6, 12(a2)
    lbu	a7, 13(a2)
    lbu	t0, 14(a2)
    lbu	t1, 15(a2)
    slli	a0, a0, 8
    slli	a3, a3, 16
    slli	a5, a5, 24
    or	a0, a0, a4
    or	a3, a3, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	a4, 24(a2)
    lbu	a5, 25(a2)
    or	a6, a7, a6
    or	a7, t1, t0
    or	a0, a0, a3
    or	a3, a7, a6
    lbu	a6, 26(a2)
    lbu	a7, 27(a2)
    slli	a5, a5, 8
    lbu	t0, 29(a2)
    or	a4, a4, a5
    lbu	a5, 28(a2)
    lbu	t1, 30(a2)
    lbu	a2, 31(a2)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a6, a7, a6
    slli	t0, t0, 8
    or	a4, a6, a4
    or	a5, t0, a5
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    andi	s6, s4, 1
    slli	a3, a3, 32
    or	a2, a2, a5
    slli	a2, a2, 32
    li	a5, 100
    or	a0, a0, a3
    or	s3, a2, a4
    beq	s2, a5, .LBB8_32
# %bb.31:                               # %bb.operands
    li	a2, 115
    bne	s2, a2, .LBB8_36
.LBB8_32:                               # %bb.from_integer
    mv	s1, a1
    call	asmx_rv_fp_register
    beqz	a0, .LBB8_40
# %bb.33:                               # %next.543
    mv	s2, a0
    mv	a0, s3
    call	asmx_rv_register
    beqz	a0, .LBB8_40
# %bb.34:                               # %next.548
    mv	a3, a0
    li	a0, 2
    bgeu	a0, s4, .LBB8_42
# %bb.35:
    mv	a0, s7
    j	.LBB8_46
.LBB8_36:                               # %next.422
    mv	s1, a1
    call	asmx_rv_register
    beqz	a0, .LBB8_40
# %bb.37:                               # %next.427
    mv	s2, a0
    mv	a0, s3
    mv	a1, s1
    call	asmx_rv_fp_register
    beqz	a0, .LBB8_40
# %bb.38:                               # %next.434
    mv	a3, a0
    lbu	a0, 0(s2)
    li	a1, 48
    bne	a0, a1, .LBB8_52
# %bb.39:                               # %bb.nop_result
    sb	zero, 0(s7)
    li	s0, 1
    j	.LBB8_41
.LBB8_40:
    li	s0, 0
.LBB8_41:                               # %common.ret
    mv	a0, s0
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
.LBB8_42:                               # %next.550
    .cfi_restore_state
    mv	a0, s7
    beqz	s6, .LBB8_44
# %bb.43:                               # %next.550
.Lpcrel_hi37:
    auipc	a1, %got_pcrel_hi(rv_fp_sign_integer)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a1)
    j	.LBB8_45
.LBB8_44:
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(rv_fp_zero_integer)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a1)
.LBB8_45:                               # %next.550
    mv	a2, s1
    call	asmx_render
.Lpcrel_hi38:
    auipc	a1, %got_pcrel_hi(rv_fp_integer)
    ld	a3, %pcrel_lo(.Lpcrel_hi38)(a1)
.LBB8_46:                               # %bb.to_float
    srli	a1, s2, 8
    srli	a4, s2, 16
    srli	a5, s2, 24
    srli	a6, s2, 32
    srli	a7, s2, 40
    srli	t0, s2, 48
    srli	t1, s2, 56
    beqz	s6, .LBB8_48
# %bb.47:                               # %bb.to_float
.Lpcrel_hi40:
    auipc	a2, %got_pcrel_hi(rv_fp_signed)
    ld	t2, %pcrel_lo(.Lpcrel_hi40)(a2)
    j	.LBB8_49
.LBB8_48:
.Lpcrel_hi39:
    auipc	a2, %got_pcrel_hi(rv_fp_unsigned)
    ld	t2, %pcrel_lo(.Lpcrel_hi39)(a2)
.LBB8_49:                               # %bb.to_float
    mv	a2, s1
    srli	t3, t2, 8
    srli	t4, t2, 16
    srli	t5, t2, 24
    srli	t6, t2, 32
    srli	s3, t2, 40
    srli	s4, t2, 48
    srli	s6, t2, 56
    sb	t6, 4(s1)
    sb	s3, 5(s1)
    sb	s4, 6(s1)
    sb	s6, 7(s1)
    sb	t2, 0(s1)
    sb	t3, 1(s1)
    sb	t4, 2(s1)
    sb	t5, 3(s1)
    sb	a6, 12(s1)
    sb	a7, 13(s1)
    sb	t0, 14(s1)
    sb	t1, 15(s1)
    sb	s2, 8(s1)
    sb	a1, 9(s1)
    sb	a4, 10(s1)
    sb	a5, 11(s1)
    srli	a1, a3, 8
    srli	a4, a3, 16
    srli	a5, a3, 24
    srli	a6, a3, 32
    srli	a7, a3, 40
    srli	t0, a3, 48
    srli	t1, a3, 56
    sb	a6, 20(s1)
    sb	a7, 21(s1)
    sb	t0, 22(s1)
    sb	t1, 23(s1)
    sb	a3, 16(s1)
    sb	a1, 17(s1)
    sb	a4, 18(s1)
    sb	a5, 19(s1)
.Lpcrel_hi41:
    auipc	a1, %got_pcrel_hi(rv_fp_arithmetic0)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a1)
    mv	a3, s0
    call	asmx_render
    li	a1, 115
    li	s0, 1
    bne	s5, a1, .LBB8_41
# %bb.50:                               # %next.593
.Lpcrel_hi42:
    auipc	a1, %got_pcrel_hi(rv_fp_box)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a1)
.LBB8_51:                               # %common.ret
    mv	a2, s1
    mv	a3, s2
    call	asmx_render
    j	.LBB8_41
.LBB8_52:                               # %next.440
    li	a1, 115
    mv	a0, s7
    bne	s5, a1, .LBB8_54
# %bb.53:                               # %next.442
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(rv_fp_unbox0)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
    mv	a2, s1
    call	asmx_render
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(rv_fp_value0)
    ld	a3, %pcrel_lo(.Lpcrel_hi23)(a1)
.LBB8_54:                               # %bb.to_integer
    beqz	s6, .LBB8_56
# %bb.55:                               # %bb.to_integer
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(rv_fp_sat_signed32)
    ld	a2, %pcrel_lo(.Lpcrel_hi25)(a1)
    j	.LBB8_57
.LBB8_56:
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(rv_fp_sat_unsigned32)
    ld	a2, %pcrel_lo(.Lpcrel_hi24)(a1)
.LBB8_57:                               # %bb.to_integer
    mv	s3, s1
    beqz	s6, .LBB8_59
# %bb.58:                               # %bb.to_integer
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(rv_fp_sat_signed64)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    j	.LBB8_60
.LBB8_59:
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(rv_fp_sat_unsigned64)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
.LBB8_60:                               # %bb.to_integer
    li	s5, 2
    bltu	s5, s4, .LBB8_62
# %bb.61:                               # %bb.to_integer
    mv	a1, a2
.LBB8_62:                               # %bb.to_integer
    srli	a2, a1, 8
    srli	a4, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a6, 4(s3)
    sb	a7, 5(s3)
    sb	t0, 6(s3)
    sb	t1, 7(s3)
    sb	a1, 0(s3)
    sb	a2, 1(s3)
    sb	a4, 2(s3)
    sb	a5, 3(s3)
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 12(s3)
    sb	a6, 13(s3)
    sb	a7, 14(s3)
    sb	t0, 15(s3)
    sb	s2, 8(s3)
    sb	a1, 9(s3)
    sb	a2, 10(s3)
    sb	a4, 11(s3)
    srli	a1, a3, 8
    srli	a2, a3, 16
    srli	a4, a3, 24
    srli	a5, a3, 32
    srli	a6, a3, 40
    srli	a7, a3, 48
    srli	t0, a3, 56
    sb	a5, 20(s3)
    sb	a6, 21(s3)
    sb	a7, 22(s3)
    sb	t0, 23(s3)
    sb	a3, 16(s3)
    sb	a1, 17(s3)
    sb	a2, 18(s3)
    sb	a4, 19(s3)
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(rv_fp_check_nan)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s3
    mv	a3, s0
    call	asmx_render
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(rv_fp_arithmetic0)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    mv	a2, s3
    mv	a3, s0
    call	asmx_render
    beqz	s6, .LBB8_64
# %bb.63:                               # %bb.to_integer
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(rv_fp_signed_max32)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
    j	.LBB8_65
.LBB8_64:
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(rv_fp_unsigned_max32)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a1)
.LBB8_65:                               # %bb.to_integer
    beqz	s6, .LBB8_67
# %bb.66:                               # %bb.to_integer
.Lpcrel_hi33:
    auipc	a2, %got_pcrel_hi(rv_fp_signed_max64)
    ld	a3, %pcrel_lo(.Lpcrel_hi33)(a2)
    j	.LBB8_68
.LBB8_67:
.Lpcrel_hi32:
    auipc	a2, %got_pcrel_hi(rv_fp_unsigned_max64)
    ld	a3, %pcrel_lo(.Lpcrel_hi32)(a2)
.LBB8_68:                               # %bb.to_integer
    bltu	s5, s4, .LBB8_70
# %bb.69:                               # %bb.to_integer
    mv	a3, a1
.LBB8_70:                               # %bb.to_integer
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(rv_fp_saturate_nan)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a1)
    mv	a2, s1
    call	asmx_render
    li	s0, 1
    bltu	s5, s4, .LBB8_41
# %bb.71:                               # %next.526
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(rv_fp_sign_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
    j	.LBB8_51
.Lfunc_end8:
    .size	rv_fp_integer_convert, .Lfunc_end8-rv_fp_integer_convert
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_float             # -- Begin function asmx_lower_rv_float
    .p2align	1
    .type	asmx_lower_rv_float,@function
asmx_lower_rv_float:                    # @asmx_lower_rv_float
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
    li	a4, 4
    bltu	a3, a4, .LBB9_96
# %bb.1:                                # %next.613
    lbu	a4, 1(a2)
    lbu	a5, 0(a2)
    lbu	a6, 5(a2)
    lbu	a7, 6(a2)
    lbu	t0, 7(a2)
    lbu	t1, 4(a2)
    lbu	t2, 2(a2)
    lbu	t3, 3(a2)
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
    or	s7, a5, a4
    lbu	a4, 0(s7)
    li	a5, 102
    bne	a4, a5, .LBB9_96
# %bb.2:                                # %next.621
    lbu	a4, 17(a2)
    lbu	a5, 16(a2)
    lbu	a6, 21(a2)
    lbu	a7, 22(a2)
    lbu	t0, 23(a2)
    lbu	t1, 20(a2)
    lbu	t2, 18(a2)
    lbu	t3, 19(a2)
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
    li	a5, 44
    bne	a4, a5, .LBB9_96
# %bb.3:                                # %next.629
    mv	s6, a3
    mv	s1, a0
    mv	s0, a1
    lbu	a0, 9(a2)
    lbu	a1, 10(a2)
    lbu	a3, 11(a2)
    lbu	a4, 8(a2)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a3, a3, 24
    lbu	a5, 12(a2)
    lbu	a6, 13(a2)
    lbu	a7, 14(a2)
    lbu	t0, 15(a2)
    or	a0, a0, a4
    or	a1, a1, a3
    or	a0, a0, a1
    slli	a6, a6, 8
    lbu	a1, 25(a2)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, a5
    or	a4, t0, a7
    lbu	a5, 24(a2)
    lbu	a6, 26(a2)
    lbu	a7, 27(a2)
    slli	a1, a1, 8
    lbu	t0, 28(a2)
    lbu	t1, 29(a2)
    lbu	t2, 30(a2)
    mv	s4, a2
    lbu	a2, 31(a2)
    or	a3, a3, a4
    or	a1, a1, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a7, a6
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	a2, a2, 24
    or	a5, t1, t0
    or	a2, a2, t2
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a1, a1, a4
    slli	a2, a2, 32
    or	s3, a3, a0
    or	s5, a2, a1
.Lpcrel_hi43:
    auipc	a0, %got_pcrel_hi(rv_fp_to_d)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_5
# %bb.4:
    li	s2, 0
    li	a0, 4
    bne	s6, a0, .LBB9_96
    j	.LBB9_7
.LBB9_5:                                # %next.642
.Lpcrel_hi44:
    auipc	a0, %got_pcrel_hi(rv_fp_to_s)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_11
# %bb.6:
    li	s2, 1
    li	a0, 4
    bne	s6, a0, .LBB9_96
.LBB9_7:                                # %next.1070
    mv	a1, s0
    mv	a0, s3
    call	asmx_rv_fp_register
    mv	s3, a0
    mv	a0, s5
    call	asmx_rv_register
    mv	a3, a0
    li	s4, 1
    li	a0, 0
    beqz	s3, .LBB9_97
.LBB9_8:                                # %bb.bit_move
    beqz	a3, .LBB9_97
# %bb.9:                                # %next.1094
    mv	a2, s1
    lbu	a0, 0(s3)
    li	a1, 48
    bne	a0, a1, .LBB9_15
.LBB9_10:                               # %bb.nop_result
    sb	zero, 0(a2)
    j	.LBB9_22
.LBB9_11:                               # %next.650
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(rv_fp_from_d)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	s2, a0
    bnez	a0, .LBB9_13
# %bb.12:                               # %next.658
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(rv_fp_from_s)
    ld	a1, %pcrel_lo(.Lpcrel_hi46)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_23
.LBB9_13:                               # %bb.bits_to_integer
    li	a0, 4
    bne	s6, a0, .LBB9_96
# %bb.14:                               # %next.1082
    snez	s4, s2
    mv	a0, s3
    call	asmx_rv_register
    mv	s3, a0
    mv	a0, s5
    mv	a1, s0
    call	asmx_rv_fp_register
    mv	a3, a0
    li	s2, 0
    li	a0, 0
    bnez	s3, .LBB9_8
    j	.LBB9_97
.LBB9_15:                               # %next.1100
    bnez	s4, .LBB9_17
# %bb.16:                               # %next.1100
.Lpcrel_hi74:
    auipc	a0, %got_pcrel_hi(rv_fp_mov32)
    ld	a1, %pcrel_lo(.Lpcrel_hi74)(a0)
    j	.LBB9_18
.LBB9_17:
.Lpcrel_hi73:
    auipc	a0, %got_pcrel_hi(rv_fp_mov)
    ld	a1, %pcrel_lo(.Lpcrel_hi73)(a0)
.LBB9_18:                               # %next.1100
    srli	a0, s3, 8
    srli	a5, s3, 16
    srli	a6, s3, 24
    srli	a7, s3, 32
    srli	t0, s3, 40
    srli	t1, s3, 48
    srli	t2, s3, 56
    sb	a7, 12(s0)
    sb	t0, 13(s0)
    sb	t1, 14(s0)
    sb	t2, 15(s0)
    sb	s3, 8(s0)
    sb	a0, 9(s0)
    sb	a5, 10(s0)
    sb	a6, 11(s0)
    mv	a0, a2
    mv	a2, s0
    call	asmx_render
.LBB9_19:                               # %bb.box
    mv	a2, a0
.LBB9_20:                               # %bb.box
    li	a0, 1
    beqz	s2, .LBB9_97
# %bb.21:                               # %next.993
.Lpcrel_hi72:
    auipc	a0, %got_pcrel_hi(rv_fp_box)
    ld	a1, %pcrel_lo(.Lpcrel_hi72)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s3
    call	asmx_render
.LBB9_22:                               # %common.ret
    li	a0, 1
    j	.LBB9_97
.LBB9_23:                               # %next.666
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(rv_fp_ext)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a0, s7
    call	asmx_streq
    mv	s8, a0
    beqz	a0, .LBB9_25
# %bb.24:
    li	s2, 0
    j	.LBB9_27
.LBB9_25:                               # %next.674
.Lpcrel_hi48:
    auipc	a0, %got_pcrel_hi(rv_fp_trunc)
    ld	a1, %pcrel_lo(.Lpcrel_hi48)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_35
# %bb.26:
    li	s2, 1
.LBB9_27:                               # %bb.extend
    li	a0, 4
    mv	a1, s0
    beq	s6, a0, .LBB9_31
# %bb.28:                               # %bb.extend
    li	a0, 6
    bne	s6, a0, .LBB9_96
# %bb.29:                               # %next.1126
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
    bne	a0, a1, .LBB9_96
# %bb.30:                               # %next.1134
    lbu	a0, 41(s4)
    lbu	a1, 40(s4)
    lbu	a2, 45(s4)
    lbu	a3, 46(s4)
    lbu	a4, 47(s4)
    lbu	a5, 44(s4)
    lbu	a6, 42(s4)
    lbu	a7, 43(s4)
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
    call	rv_fp_rounding
    mv	a1, s0
    beqz	a0, .LBB9_97
.LBB9_31:                               # %bb.cast
    mv	a0, s3
    call	asmx_rv_fp_register
    beqz	a0, .LBB9_97
# %bb.32:                               # %next.1148
    mv	s3, a0
    mv	a0, s5
    mv	a1, s0
    call	asmx_rv_fp_register
    beqz	a0, .LBB9_97
# %bb.33:                               # %next.1155
    mv	a3, a0
    beqz	s8, .LBB9_38
# %bb.34:                               # %next.1157
.Lpcrel_hi76:
    auipc	a0, %got_pcrel_hi(rv_fp_unbox0)
    ld	a1, %pcrel_lo(.Lpcrel_hi76)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
.Lpcrel_hi77:
    auipc	a1, %got_pcrel_hi(rv_fp_value0)
.Lpcrel_hi78:
    auipc	a2, %got_pcrel_hi(rv_fp_extend)
    ld	a3, %pcrel_lo(.Lpcrel_hi77)(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi78)(a2)
    j	.LBB9_39
.LBB9_35:                               # %next.682
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(rv_fp_convert)
    ld	a1, %pcrel_lo(.Lpcrel_hi49)(a0)
    li	a2, 5
    mv	a0, s7
    call	strncmp
    beqz	a0, .LBB9_41
# %bb.36:                               # %next.691
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(rv_fp_flw)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_42
# %bb.37:                               # %bb.load_single
    li	a4, 1
    li	a5, 1
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s6
    j	.LBB9_49
.LBB9_38:
.Lpcrel_hi75:
    auipc	a0, %got_pcrel_hi(rv_fp_narrow)
    ld	a1, %pcrel_lo(.Lpcrel_hi75)(a0)
    mv	a0, s1
.LBB9_39:                               # %bb.cast_conversion
    srli	a2, s3, 8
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
    sb	a2, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
    mv	a2, s0
    call	asmx_render
.LBB9_40:                               # %bb.box
    mv	a1, s0
    mv	a2, s3
    mv	a3, s2
    call	rv_fp_canonicalize
    j	.LBB9_19
.LBB9_41:                               # %bb.conversion
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s6
    mv	a4, s7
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
    tail	rv_fp_integer_convert
.LBB9_42:                               # %next.699
    .cfi_restore_state
    .cfi_remember_state
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(rv_fp_fld)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_44
# %bb.43:                               # %bb.load_double
    li	a5, 1
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s6
    li	a4, 0
    j	.LBB9_49
.LBB9_44:                               # %next.707
.Lpcrel_hi52:
    auipc	a0, %got_pcrel_hi(rv_fp_fsw)
    ld	a1, %pcrel_lo(.Lpcrel_hi52)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_46
# %bb.45:                               # %bb.store_single
    li	a4, 1
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s6
    j	.LBB9_48
.LBB9_46:                               # %next.715
.Lpcrel_hi53:
    auipc	a0, %got_pcrel_hi(rv_fp_fsd)
    ld	a1, %pcrel_lo(.Lpcrel_hi53)(a0)
    mv	a0, s7
    call	asmx_streq
    beqz	a0, .LBB9_50
# %bb.47:                               # %bb.store_double
    mv	a0, s1
    mv	a1, s0
    mv	a2, s4
    mv	a3, s6
    li	a4, 0
.LBB9_48:                               # %bb.store_single
    li	a5, 0
.LBB9_49:                               # %bb.store_single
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
    tail	rv_fp_memory
.LBB9_50:                               # %next.728.preheader
    .cfi_restore_state
.Lpcrel_hi54:
    auipc	a0, %got_pcrel_hi(rv_fp_operations)
    ld	s2, %pcrel_lo(.Lpcrel_hi54)(a0)
.Lpcrel_hi55:
    auipc	a0, %got_pcrel_hi(rv_fp_s)
.Lpcrel_hi56:
    auipc	a1, %got_pcrel_hi(rv_fp_d)
    ld	s8, %pcrel_lo(.Lpcrel_hi55)(a0)
    ld	s9, %pcrel_lo(.Lpcrel_hi56)(a1)
    addi	s11, s2, 18
    j	.LBB9_52
.LBB9_51:                               # %bb.advance
                                        #   in Loop: Header=BB9_52 Depth=1
    li	a0, 0
    lbu	a1, 0(s11)
    mv	s2, s11
    addi	s11, s11, 18
    beqz	a1, .LBB9_97
.LBB9_52:                               # %next.728
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    call	strlen
    mv	s10, a0
    mv	a0, s7
    mv	a1, s2
    mv	a2, s10
    call	strncmp
    bnez	a0, .LBB9_51
# %bb.53:                               # %next.740
                                        #   in Loop: Header=BB9_52 Depth=1
    add	s10, s10, s7
    mv	a0, s10
    mv	a1, s8
    call	asmx_streq
    mv	s2, a0
    bnez	a0, .LBB9_55
# %bb.54:                               # %next.751
                                        #   in Loop: Header=BB9_52 Depth=1
    mv	a0, s10
    mv	a1, s9
    call	asmx_streq
    beqz	a0, .LBB9_51
.LBB9_55:                               # %bb.prepare
    lbu	s9, -2(s11)
    lbu	s7, -1(s11)
    slli	a0, s9, 1
    addi	a1, a0, 2
    bne	s6, a1, .LBB9_58
.LBB9_56:                               # %bb.destination
    mv	a0, s3
    andi	s8, s7, 8
    bnez	s8, .LBB9_62
# %bb.57:                               # %next.812
    mv	a1, s0
    call	asmx_rv_fp_register
    j	.LBB9_63
.LBB9_58:                               # %next.776
    addi	a2, a0, 4
    li	a0, 0
    bne	s6, a2, .LBB9_97
# %bb.59:                               # %next.776
    andi	a2, s7, 2
    beqz	a2, .LBB9_97
# %bb.60:                               # %next.787
    slli	a0, a1, 3
    add	a0, a0, s4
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
    li	a2, 44
    bne	a1, a2, .LBB9_96
# %bb.61:                               # %next.798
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
    call	rv_fp_rounding
    bnez	a0, .LBB9_56
    j	.LBB9_97
.LBB9_62:                               # %bb.integer_result
    call	asmx_rv_register
.LBB9_63:                               # %bb.first_operand
    mv	s3, a0
    beqz	a0, .LBB9_96
# %bb.64:                               # %next.822
    lbu	a0, 0(s3)
    li	a1, 48
    mv	a2, s1
    beq	a0, a1, .LBB9_10
# %bb.65:                               # %next.828
    mv	a0, s5
    mv	a1, s0
    call	asmx_rv_fp_register
    beqz	a0, .LBB9_97
# %bb.66:                               # %next.835
    mv	s5, a0
    li	a0, 1
    bne	s9, a0, .LBB9_69
# %bb.67:                               # %bb.normalize.thread
    beqz	s2, .LBB9_73
# %bb.68:                               # %next.879.thread
.Lpcrel_hi57:
    auipc	a0, %got_pcrel_hi(rv_fp_unbox0)
    ld	a1, %pcrel_lo(.Lpcrel_hi57)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s5
    call	asmx_render
    mv	s1, a0
    li	s4, 0
.Lpcrel_hi58:
    auipc	a0, %got_pcrel_hi(rv_fp_value0)
    ld	s5, %pcrel_lo(.Lpcrel_hi58)(a0)
    j	.LBB9_74
.LBB9_69:                               # %next.839
    lbu	a1, 33(s4)
    lbu	a2, 32(s4)
    lbu	a3, 37(s4)
    lbu	a4, 38(s4)
    lbu	a5, 39(s4)
    lbu	a6, 36(s4)
    lbu	a7, 34(s4)
    lbu	a0, 35(s4)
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
    li	a1, 44
    bne	a0, a1, .LBB9_96
# %bb.70:                               # %next.847
    lbu	a1, 41(s4)
    lbu	a2, 40(s4)
    lbu	a3, 45(s4)
    lbu	a4, 46(s4)
    lbu	a5, 47(s4)
    lbu	a6, 44(s4)
    lbu	a7, 42(s4)
    lbu	a0, 43(s4)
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
    call	asmx_rv_fp_register
    beqz	a0, .LBB9_97
# %bb.71:                               # %next.856
    mv	s6, a0
    li	a0, 2
    bne	s9, a0, .LBB9_91
# %bb.72:
    li	s4, 0
    j	.LBB9_93
.LBB9_73:
    li	s4, 0
.LBB9_74:                               # %bb.arithmetic
    li	s6, 0
.LBB9_75:                               # %bb.arithmetic
    addi	s11, s11, -10
    srli	a1, s11, 8
    srli	a2, s11, 16
    srli	a3, s11, 24
    srli	a4, s11, 32
    srli	a5, s11, 40
    srli	a6, s11, 48
    srli	a7, s11, 56
    sb	a4, 4(s0)
    sb	a5, 5(s0)
    sb	a6, 6(s0)
    sb	a7, 7(s0)
    sb	s11, 0(s0)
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
    srli	a1, s6, 8
    srli	a2, s6, 16
    srli	a3, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a6, s6, 48
    srli	a7, s6, 56
    sb	a4, 28(s0)
    sb	a5, 29(s0)
    sb	a6, 30(s0)
    sb	a7, 31(s0)
    andi	a4, s7, 4
    sb	s6, 24(s0)
    sb	a1, 25(s0)
    sb	a2, 26(s0)
    sb	a3, 27(s0)
    bnez	a4, .LBB9_78
# %bb.76:                               # %next.938
    beqz	s2, .LBB9_79
# %bb.77:                               # %next.938
.Lpcrel_hi66:
    auipc	a0, %got_pcrel_hi(rv_fp_f32)
    ld	a3, %pcrel_lo(.Lpcrel_hi66)(a0)
    j	.LBB9_80
.LBB9_78:                               # %bb.same_precision_move
.Lpcrel_hi71:
    auipc	a0, %got_pcrel_hi(rv_fp_mov)
    ld	a1, %pcrel_lo(.Lpcrel_hi71)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s5
    j	.LBB9_87
.LBB9_79:
.Lpcrel_hi65:
    auipc	a0, %got_pcrel_hi(rv_fp_f64)
    ld	a3, %pcrel_lo(.Lpcrel_hi65)(a0)
.LBB9_80:                               # %next.938
    beqz	s4, .LBB9_82
# %bb.81:                               # %next.938
.Lpcrel_hi68:
    auipc	a0, %got_pcrel_hi(rv_fp_arithmetic2)
    ld	a1, %pcrel_lo(.Lpcrel_hi68)(a0)
    j	.LBB9_83
.LBB9_82:
.Lpcrel_hi67:
    auipc	a0, %got_pcrel_hi(rv_fp_arithmetic1)
    ld	a1, %pcrel_lo(.Lpcrel_hi67)(a0)
.LBB9_83:                               # %next.938
    bnez	s6, .LBB9_85
# %bb.84:
.Lpcrel_hi69:
    auipc	a0, %got_pcrel_hi(rv_fp_arithmetic0)
    ld	a1, %pcrel_lo(.Lpcrel_hi69)(a0)
.LBB9_85:                               # %next.938
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    mv	a2, a0
    beqz	s4, .LBB9_88
# %bb.86:                               # %next.956
.Lpcrel_hi70:
    auipc	a0, %got_pcrel_hi(rv_fp_arithmetic3)
    ld	a1, %pcrel_lo(.Lpcrel_hi70)(a0)
    mv	a0, a2
    mv	a2, s0
    mv	a3, s4
.LBB9_87:                               # %bb.finalize
    call	asmx_render
    mv	a2, a0
.LBB9_88:                               # %bb.finalize
    bnez	s8, .LBB9_22
# %bb.89:                               # %next.978
    andi	a0, s7, 1
    beqz	a0, .LBB9_20
# %bb.90:                               # %next.982
    mv	a0, a2
    j	.LBB9_40
.LBB9_91:                               # %next.860
    lbu	a1, 49(s4)
    lbu	a2, 48(s4)
    lbu	a3, 53(s4)
    lbu	a4, 54(s4)
    lbu	a5, 55(s4)
    lbu	a6, 52(s4)
    lbu	a7, 50(s4)
    lbu	a0, 51(s4)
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
    li	a1, 44
    bne	a0, a1, .LBB9_96
# %bb.92:                               # %next.868
    lbu	a0, 57(s4)
    lbu	a1, 56(s4)
    lbu	a2, 61(s4)
    lbu	a3, 62(s4)
    lbu	a4, 63(s4)
    lbu	a5, 60(s4)
    lbu	a6, 58(s4)
    lbu	a7, 59(s4)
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
    call	asmx_rv_fp_register
    mv	s4, a0
    beqz	a0, .LBB9_97
.LBB9_93:                               # %bb.normalize
    beqz	s2, .LBB9_75
# %bb.94:                               # %next.879
.Lpcrel_hi59:
    auipc	a0, %got_pcrel_hi(rv_fp_unbox0)
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s5
    call	asmx_render
.Lpcrel_hi60:
    auipc	a1, %got_pcrel_hi(rv_fp_unbox1)
    ld	a1, %pcrel_lo(.Lpcrel_hi60)(a1)
    mv	a2, s0
    mv	a3, s6
    call	asmx_render
.Lpcrel_hi61:
    auipc	a1, %got_pcrel_hi(rv_fp_value0)
.Lpcrel_hi62:
    auipc	a2, %got_pcrel_hi(rv_fp_value1)
    ld	s5, %pcrel_lo(.Lpcrel_hi61)(a1)
    ld	s6, %pcrel_lo(.Lpcrel_hi62)(a2)
    mv	s1, a0
    beqz	s4, .LBB9_75
# %bb.95:                               # %next.905
.Lpcrel_hi63:
    auipc	a0, %got_pcrel_hi(rv_fp_unbox2)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s4
    call	asmx_render
.Lpcrel_hi64:
    auipc	a1, %got_pcrel_hi(rv_fp_value2)
    ld	s4, %pcrel_lo(.Lpcrel_hi64)(a1)
    mv	s1, a0
    j	.LBB9_75
.LBB9_96:
    li	a0, 0
.LBB9_97:                               # %common.ret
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
    .size	asmx_lower_rv_float, .Lfunc_end9-asmx_lower_rv_float
    .cfi_endproc
                                        # -- End function
    .type	rv_fp_operations,@object        # @rv_fp_operations
    .section	.rodata,"a",@progbits
    .globl	rv_fp_operations
rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"
    .size	rv_fp_operations, 217

    .type	rv_fp_names,@object             # @rv_fp_names
    .globl	rv_fp_names
rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"
    .size	rv_fp_names, 224

    .type	rv_fp_rne,@object               # @rv_fp_rne
    .globl	rv_fp_rne
rv_fp_rne:
    .asciz	"rne"
    .size	rv_fp_rne, 4

    .type	rv_fp_dyn,@object               # @rv_fp_dyn
    .globl	rv_fp_dyn
rv_fp_dyn:
    .asciz	"dyn"
    .size	rv_fp_dyn, 4

    .type	rv_fp_f32,@object               # @rv_fp_f32
    .globl	rv_fp_f32
rv_fp_f32:
    .asciz	".f32"
    .size	rv_fp_f32, 5

    .type	rv_fp_f64,@object               # @rv_fp_f64
    .globl	rv_fp_f64
rv_fp_f64:
    .asciz	".f64"
    .size	rv_fp_f64, 5

    .type	rv_fp_s,@object                 # @rv_fp_s
    .globl	rv_fp_s
rv_fp_s:
    .asciz	".s"
    .size	rv_fp_s, 3

    .type	rv_fp_d,@object                 # @rv_fp_d
    .globl	rv_fp_d
rv_fp_d:
    .asciz	".d"
    .size	rv_fp_d, 3

    .type	rv_fp_box,@object               # @rv_fp_box
    .globl	rv_fp_box
rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"
    .size	rv_fp_box, 35

    .type	rv_fp_unbox0,@object            # @rv_fp_unbox0
    .globl	rv_fp_unbox0
rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox0, 140

    .type	rv_fp_unbox1,@object            # @rv_fp_unbox1
    .globl	rv_fp_unbox1
rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox1, 140

    .type	rv_fp_unbox2,@object            # @rv_fp_unbox2
    .globl	rv_fp_unbox2
rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox2, 140

    .type	rv_fp_value0,@object            # @rv_fp_value0
    .globl	rv_fp_value0
rv_fp_value0:
    .asciz	"__asmx_rv_fp0"
    .size	rv_fp_value0, 14

    .type	rv_fp_value1,@object            # @rv_fp_value1
    .globl	rv_fp_value1
rv_fp_value1:
    .asciz	"__asmx_rv_fp1"
    .size	rv_fp_value1, 14

    .type	rv_fp_value2,@object            # @rv_fp_value2
    .globl	rv_fp_value2
rv_fp_value2:
    .asciz	"__asmx_rv_fp2"
    .size	rv_fp_value2, 14

    .type	rv_fp_arithmetic0,@object       # @rv_fp_arithmetic0
    .globl	rv_fp_arithmetic0
rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"
    .size	rv_fp_arithmetic0, 17

    .type	rv_fp_arithmetic1,@object       # @rv_fp_arithmetic1
    .globl	rv_fp_arithmetic1
rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"
    .size	rv_fp_arithmetic1, 21

    .type	rv_fp_arithmetic2,@object       # @rv_fp_arithmetic2
    .globl	rv_fp_arithmetic2
rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "
    .size	rv_fp_arithmetic2, 22

    .type	rv_fp_arithmetic3,@object       # @rv_fp_arithmetic3
    .globl	rv_fp_arithmetic3
rv_fp_arithmetic3:
    .asciz	"#s\n"
    .size	rv_fp_arithmetic3, 4

    .type	rv_fp_canonical,@object         # @rv_fp_canonical
    .globl	rv_fp_canonical
rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"
    .size	rv_fp_canonical, 74

    .type	rv_fp_nan32,@object             # @rv_fp_nan32
    .globl	rv_fp_nan32
rv_fp_nan32:
    .asciz	"0x7fc00000"
    .size	rv_fp_nan32, 11

    .type	rv_fp_nan64,@object             # @rv_fp_nan64
    .globl	rv_fp_nan64
rv_fp_nan64:
    .asciz	"0x7ff8000000000000"
    .size	rv_fp_nan64, 19

    .type	rv_fp_mov,@object               # @rv_fp_mov
    .globl	rv_fp_mov
rv_fp_mov:
    .asciz	"    mov #b, #s\n"
    .size	rv_fp_mov, 16

    .type	rv_fp_mov32,@object             # @rv_fp_mov32
    .globl	rv_fp_mov32
rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"
    .size	rv_fp_mov32, 19

    .type	rv_fp_to_d,@object              # @rv_fp_to_d
    .globl	rv_fp_to_d
rv_fp_to_d:
    .asciz	"fmv.d.x"
    .size	rv_fp_to_d, 8

    .type	rv_fp_to_s,@object              # @rv_fp_to_s
    .globl	rv_fp_to_s
rv_fp_to_s:
    .asciz	"fmv.w.x"
    .size	rv_fp_to_s, 8

    .type	rv_fp_from_d,@object            # @rv_fp_from_d
    .globl	rv_fp_from_d
rv_fp_from_d:
    .asciz	"fmv.x.d"
    .size	rv_fp_from_d, 8

    .type	rv_fp_from_s,@object            # @rv_fp_from_s
    .globl	rv_fp_from_s
rv_fp_from_s:
    .asciz	"fmv.x.w"
    .size	rv_fp_from_s, 8

    .type	rv_fp_ext,@object               # @rv_fp_ext
    .globl	rv_fp_ext
rv_fp_ext:
    .asciz	"fcvt.d.s"
    .size	rv_fp_ext, 9

    .type	rv_fp_trunc,@object             # @rv_fp_trunc
    .globl	rv_fp_trunc
rv_fp_trunc:
    .asciz	"fcvt.s.d"
    .size	rv_fp_trunc, 9

    .type	rv_fp_extend,@object            # @rv_fp_extend
    .globl	rv_fp_extend
rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"
    .size	rv_fp_extend, 22

    .type	rv_fp_narrow,@object            # @rv_fp_narrow
    .globl	rv_fp_narrow
rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"
    .size	rv_fp_narrow, 24

    .type	rv_fp_return,@object            # @rv_fp_return
    .globl	rv_fp_return
rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"
    .size	rv_fp_return, 23

    .type	rv_fp_flw,@object               # @rv_fp_flw
    .globl	rv_fp_flw
rv_fp_flw:
    .asciz	"flw"
    .size	rv_fp_flw, 4

    .type	rv_fp_fld,@object               # @rv_fp_fld
    .globl	rv_fp_fld
rv_fp_fld:
    .asciz	"fld"
    .size	rv_fp_fld, 4

    .type	rv_fp_fsw,@object               # @rv_fp_fsw
    .globl	rv_fp_fsw
rv_fp_fsw:
    .asciz	"fsw"
    .size	rv_fp_fsw, 4

    .type	rv_fp_fsd,@object               # @rv_fp_fsd
    .globl	rv_fp_fsd
rv_fp_fsd:
    .asciz	"fsd"
    .size	rv_fp_fsd, 4

    .type	rv_fp_load32,@object            # @rv_fp_load32
    .globl	rv_fp_load32
rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"
    .size	rv_fp_load32, 23

    .type	rv_fp_load64,@object            # @rv_fp_load64
    .globl	rv_fp_load64
rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"
    .size	rv_fp_load64, 23

    .type	rv_fp_store32,@object           # @rv_fp_store32
    .globl	rv_fp_store32
rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"
    .size	rv_fp_store32, 24

    .type	rv_fp_store64,@object           # @rv_fp_store64
    .globl	rv_fp_store64
rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"
    .size	rv_fp_store64, 24

    .type	rv_fp_convert,@object           # @rv_fp_convert
    .globl	rv_fp_convert
rv_fp_convert:
    .asciz	"fcvt."
    .size	rv_fp_convert, 6

    .type	rv_fp_rtz,@object               # @rv_fp_rtz
    .globl	rv_fp_rtz
rv_fp_rtz:
    .asciz	"rtz"
    .size	rv_fp_rtz, 4

    .type	rv_fp_signed,@object            # @rv_fp_signed
    .globl	rv_fp_signed
rv_fp_signed:
    .asciz	"sitofp"
    .size	rv_fp_signed, 7

    .type	rv_fp_unsigned,@object          # @rv_fp_unsigned
    .globl	rv_fp_unsigned
rv_fp_unsigned:
    .asciz	"uitofp"
    .size	rv_fp_unsigned, 7

    .type	rv_fp_sat_signed32,@object      # @rv_fp_sat_signed32
    .globl	rv_fp_sat_signed32
rv_fp_sat_signed32:
    .asciz	"fptosi32"
    .size	rv_fp_sat_signed32, 9

    .type	rv_fp_sat_unsigned32,@object    # @rv_fp_sat_unsigned32
    .globl	rv_fp_sat_unsigned32
rv_fp_sat_unsigned32:
    .asciz	"fptoui32"
    .size	rv_fp_sat_unsigned32, 9

    .type	rv_fp_sat_signed64,@object      # @rv_fp_sat_signed64
    .globl	rv_fp_sat_signed64
rv_fp_sat_signed64:
    .asciz	"fptosi"
    .size	rv_fp_sat_signed64, 7

    .type	rv_fp_sat_unsigned64,@object    # @rv_fp_sat_unsigned64
    .globl	rv_fp_sat_unsigned64
rv_fp_sat_unsigned64:
    .asciz	"fptoui"
    .size	rv_fp_sat_unsigned64, 7

    .type	rv_fp_signed_max32,@object      # @rv_fp_signed_max32
    .globl	rv_fp_signed_max32
rv_fp_signed_max32:
    .asciz	"0x7fffffff"
    .size	rv_fp_signed_max32, 11

    .type	rv_fp_unsigned_max32,@object    # @rv_fp_unsigned_max32
    .globl	rv_fp_unsigned_max32
rv_fp_unsigned_max32:
    .asciz	"0xffffffff"
    .size	rv_fp_unsigned_max32, 11

    .type	rv_fp_signed_max64,@object      # @rv_fp_signed_max64
    .globl	rv_fp_signed_max64
rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"
    .size	rv_fp_signed_max64, 19

    .type	rv_fp_unsigned_max64,@object    # @rv_fp_unsigned_max64
    .globl	rv_fp_unsigned_max64
rv_fp_unsigned_max64:
    .asciz	"-1"
    .size	rv_fp_unsigned_max64, 3

    .type	rv_fp_zero_integer,@object      # @rv_fp_zero_integer
    .globl	rv_fp_zero_integer
rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"
    .size	rv_fp_zero_integer, 29

    .type	rv_fp_sign_integer,@object      # @rv_fp_sign_integer
    .globl	rv_fp_sign_integer
rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"
    .size	rv_fp_sign_integer, 30

    .type	rv_fp_integer,@object           # @rv_fp_integer
    .globl	rv_fp_integer
rv_fp_integer:
    .asciz	"__asmx_rv_int"
    .size	rv_fp_integer, 14

    .type	rv_fp_check_nan,@object         # @rv_fp_check_nan
    .globl	rv_fp_check_nan
rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"
    .size	rv_fp_check_nan, 37

    .type	rv_fp_saturate_nan,@object      # @rv_fp_saturate_nan
    .globl	rv_fp_saturate_nan
rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"
    .size	rv_fp_saturate_nan, 38

    .type	rv_fp_sign_result,@object       # @rv_fp_sign_result
    .globl	rv_fp_sign_result
rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"
    .size	rv_fp_sign_result, 19

    .section	".note.GNU-stack","",@progbits
