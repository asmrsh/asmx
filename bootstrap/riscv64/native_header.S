    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_native_fp_register         # -- Begin function asmx_native_fp_register
    .p2align	1
    .type	asmx_native_fp_register,@function
asmx_native_fp_register:                # @asmx_native_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    li	a3, 1
    beq	a0, a3, .LBB0_5
# %bb.1:                                # %entry
    li	a3, 3
    beq	a0, a3, .LBB0_4
# %bb.2:                                # %entry
    li	a3, 16
    bne	a0, a3, .LBB0_7
# %bb.3:                                # %bb.sparc_fp
    mv	a0, a1
    mv	a1, a2
    tail	asmx_sparc_fp_argument
.LBB0_4:                                # %bb.riscv
    addi	a0, a1, 10
    tail	asmx_rv_fp_name
.LBB0_5:                                # %bb.sse
    li	a0, 6
    bgeu	a0, a2, .LBB0_8
# %bb.6:                                # %bb.packed
    mv	a0, a1
    tail	asmx_x86_packed_name
.LBB0_7:                                # %next.14
    mv	a0, a1
    tail	asmx_arm_fp_name
.LBB0_8:                                # %next.23
    mv	a0, a1
    mv	a1, a2
    tail	asmx_x86_fp_name
.Lfunc_end0:
    .size	asmx_native_fp_register, .Lfunc_end0-asmx_native_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_parameter           # -- Begin function asmx_native_parameter
    .p2align	1
    .type	asmx_native_parameter,@function
asmx_native_parameter:                  # @asmx_native_parameter
# %bb.0:                                # %entry
    li	a2, 16
    bne	a0, a2, .LBB1_3
# %bb.1:                                # %bb.sparc_out
    li	a0, 5
    bltu	a0, a1, .LBB1_10
# %bb.2:                                # %next.105
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(native_out_parameters)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    j	.LBB1_6
.LBB1_3:                                # %next.55
    andi	a2, a0, -2
    li	a3, 14
    bne	a2, a3, .LBB1_7
# %bb.4:                                # %bb.mips_o32
    li	a0, 3
    bltu	a0, a1, .LBB1_10
# %bb.5:                                # %next.93
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(native_o32_parameters)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
.LBB1_6:                                # %common.ret
    slli	a1, a1, 2
    add	a0, a0, a1
    ret
.LBB1_7:                                # %next.61
    addi	a0, a0, -1
    sltiu	a2, a0, 13
    sltiu	a3, a1, 8
    and	a2, a2, a3
    beqz	a2, .LBB1_10
# %bb.8:                                # %next.72
.Lpcrel_hi0:
    auipc	a2, %got_pcrel_hi(native_arguments)
    ld	a2, %pcrel_lo(.Lpcrel_hi0)(a2)
    slli	a0, a0, 5
    slli	a1, a1, 2
    add	a0, a0, a1
    add	a0, a0, a2
    lbu	a1, 0(a0)
    beqz	a1, .LBB1_10
# %bb.9:                                # %common.ret
    ret
.LBB1_10:                               # %bb.missing
    li	a0, 0
    ret
.Lfunc_end1:
    .size	asmx_native_parameter, .Lfunc_end1-asmx_native_parameter
                                        # -- End function
    .globl	asmx_native_header              # -- Begin function asmx_native_header
    .p2align	1
    .type	asmx_native_header,@function
asmx_native_header:                     # @asmx_native_header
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
    mv	s1, a5
    mv	s5, a4
    mv	s3, a3
    mv	s4, a2
    mv	a3, a1
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    lui	a0, 2
    add	a0, a0, a5
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    beqz	a4, .LBB2_2
# %bb.1:                                # %next.128
    lbu	a0, 17(s5)
    lbu	a1, 16(s5)
    lbu	a2, 21(s5)
    lbu	a4, 22(s5)
    lbu	a5, 23(s5)
    lbu	a6, 20(s5)
    lbu	a7, 18(s5)
    lbu	t0, 19(s5)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a2, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, t0, a7
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s6, a1, a0
    j	.LBB2_3
.LBB2_2:
    li	s6, 0
.LBB2_3:                                # %bb.header
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(native_open)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s1
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    call	asmx_render
    andi	a1, s4, -6
    addi	a2, a1, -10
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    beqz	s3, .LBB2_39
# %bb.4:                                # %next.156.lr.ph
    li	s7, 0
    li	s0, 0
    li	s8, 0
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(native_arguments)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    seqz	a2, a2
    andi	a3, s4, -2
    sd	a3, 64(sp)                      # 8-byte Folded Spill
    addi	a3, s4, -1
    lui	s9, 2
    slli	a3, a3, 5
    or	a2, s6, a2
    sd	a2, 72(sp)                      # 8-byte Folded Spill
    add	a1, a1, a3
    sd	a1, 32(sp)                      # 8-byte Folded Spill
    add	s9, s9, s1
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(native_rv32_pair_names)
    ld	s2, %pcrel_lo(.Lpcrel_hi5)(a1)
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(native_out_parameters)
    li	s11, 16
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    sd	a1, 56(sp)                      # 8-byte Folded Spill
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(native_parameter)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    sd	a1, 48(sp)                      # 8-byte Folded Spill
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(native_o32_parameters)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    sd	a1, 40(sp)                      # 8-byte Folded Spill
    j	.LBB2_9
.LBB2_5:                                # %bb.riscv.i
                                        #   in Loop: Header=BB2_9 Depth=1
    addi	a0, s8, 10
    call	asmx_rv_fp_name
    mv	s1, a0
    beqz	a0, .LBB2_38
.LBB2_6:                                # %next.231
                                        #   in Loop: Header=BB2_9 Depth=1
    addi	s8, s8, 1
.LBB2_7:                                # %bb.typed_parameter
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a0, s10
    call	asmx_type_name
    mv	a3, a0
    srli	a0, s1, 8
    srli	a1, s1, 16
    srli	a2, s1, 24
    srli	a4, s1, 32
    srli	a5, s1, 40
    srli	a6, s1, 48
    srli	a7, s1, 56
    sb	a4, 12(s9)
    sb	a5, 13(s9)
    sb	a6, 14(s9)
    sb	a7, 15(s9)
    sb	s1, 8(s9)
    sb	a0, 9(s9)
    sb	a1, 10(s9)
    sb	a2, 11(s9)
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(native_typed_parameter)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s11
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    call	asmx_render
    li	s11, 16
.LBB2_8:                                # %bb.advance
                                        #   in Loop: Header=BB2_9 Depth=1
    addi	s7, s7, 1
    addi	s2, s2, 10
    beq	s3, s7, .LBB2_39
.LBB2_9:                                # %next.156
                                        # =>This Inner Loop Header: Depth=1
    beqz	s7, .LBB2_11
# %bb.10:                               # %next.158
                                        #   in Loop: Header=BB2_9 Depth=1
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(native_separator)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    li	a3, 0
    call	asmx_render
.LBB2_11:                               # %bb.parameter_name
                                        #   in Loop: Header=BB2_9 Depth=1
    beqz	s6, .LBB2_17
# %bb.12:                               # %bb.explicit_type
                                        #   in Loop: Header=BB2_9 Depth=1
    add	a1, s5, s7
    lbu	s10, 24(a1)
    li	a1, 3
    bgeu	a1, s10, .LBB2_18
# %bb.13:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	s11, a0
    li	a1, 1
    beq	s4, a1, .LBB2_32
# %bb.14:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_9 Depth=1
    li	a1, 3
    beq	s4, a1, .LBB2_5
# %bb.15:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a0, s7
    li	a1, 16
    bne	s4, a1, .LBB2_34
# %bb.16:                               # %bb.sparc_fp.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a1, s10
    call	asmx_sparc_fp_argument
    mv	s1, a0
    bnez	a0, .LBB2_6
    j	.LBB2_38
.LBB2_17:                               #   in Loop: Header=BB2_9 Depth=1
    li	s10, 2
.LBB2_18:                               # %bb.integer_parameter
                                        #   in Loop: Header=BB2_9 Depth=1
    bne	s4, s11, .LBB2_20
# %bb.19:                               # %bb.sparc_out.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a1, s7
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    li	a2, 5
    bgeu	a2, s7, .LBB2_22
    j	.LBB2_38
.LBB2_20:                               # %next.55.i
                                        #   in Loop: Header=BB2_9 Depth=1
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    li	a2, 14
    bne	a1, a2, .LBB2_26
# %bb.21:                               # %bb.mips_o32.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a1, s0
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    li	a2, 3
    bltu	a2, s0, .LBB2_38
.LBB2_22:                               # %asmx_native_parameter.exit
                                        #   in Loop: Header=BB2_9 Depth=1
    slli	a1, a1, 2
    add	s1, s1, a1
    beqz	s1, .LBB2_38
.LBB2_23:                               # %bb.ordinary_parameter
                                        #   in Loop: Header=BB2_9 Depth=1
    addi	s0, s0, 1
    ld	a1, 72(sp)                      # 8-byte Folded Reload
    beqz	a1, .LBB2_25
# %bb.24:                               #   in Loop: Header=BB2_9 Depth=1
    mv	s11, a0
    j	.LBB2_7
.LBB2_25:                               # %next.208
                                        #   in Loop: Header=BB2_9 Depth=1
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    mv	a3, s1
    call	asmx_render
    j	.LBB2_8
.LBB2_26:                               # %next.61.i
                                        #   in Loop: Header=BB2_9 Depth=1
    li	a1, 1
    addi	a2, s4, -1
    li	a3, 12
    bltu	a3, a2, .LBB2_104
# %bb.27:                               # %next.61.i
                                        #   in Loop: Header=BB2_9 Depth=1
    li	a2, 7
    bltu	a2, s0, .LBB2_104
# %bb.28:                               # %next.72.i
                                        #   in Loop: Header=BB2_9 Depth=1
    slli	s1, s0, 2
    ld	a2, 32(sp)                      # 8-byte Folded Reload
    add	s1, s1, a2
    lbu	a2, 0(s1)
    beqz	a2, .LBB2_104
# %bb.29:                               # %next.189
                                        #   in Loop: Header=BB2_9 Depth=1
    li	a1, 11
    bne	s4, a1, .LBB2_23
# %bb.30:                               # %next.189
                                        #   in Loop: Header=BB2_9 Depth=1
    li	a1, 1
    bne	s10, a1, .LBB2_23
# %bb.31:                               # %next.198
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	s11, a0
    addi	s0, s0, 2
    li	s10, 1
    mv	s1, s2
    j	.LBB2_7
.LBB2_32:                               # %bb.sse.i
                                        #   in Loop: Header=BB2_9 Depth=1
    li	a0, 6
    bgeu	a0, s10, .LBB2_37
# %bb.33:                               # %bb.packed.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a0, s8
    call	asmx_x86_packed_name
    mv	s1, a0
    bnez	a0, .LBB2_6
    j	.LBB2_38
.LBB2_34:                               # %next.14.i
                                        #   in Loop: Header=BB2_9 Depth=1
    beq	s4, a1, .LBB2_36
# %bb.35:                               # %next.14.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a0, s8
.LBB2_36:                               # %next.14.i
                                        #   in Loop: Header=BB2_9 Depth=1
    call	asmx_arm_fp_name
    mv	s1, a0
    bnez	a0, .LBB2_6
    j	.LBB2_38
.LBB2_37:                               # %next.23.i
                                        #   in Loop: Header=BB2_9 Depth=1
    mv	a0, s8
    mv	a1, s10
    call	asmx_x86_fp_name
    mv	s1, a0
    bnez	a0, .LBB2_6
.LBB2_38:
    li	a1, 1
    j	.LBB2_104
.LBB2_39:                               # %bb.return_type
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    seqz	a1, a1
    snez	a2, s6
    or	a1, a1, a2
    beqz	a1, .LBB2_48
# %bb.40:                               # %bb.prologue
    mv	s1, a0
    bnez	s6, .LBB2_42
# %bb.41:                               # %bb.prologue
    li	s6, 2
.LBB2_42:                               # %bb.prologue
    mv	a0, s6
    call	asmx_type_name
    mv	a3, a0
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(native_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	a0, s1
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    call	asmx_render
    li	a1, 16
    bne	s4, a1, .LBB2_77
# %bb.43:                               # %bb.sparc_argument.preheader
    beqz	s3, .LBB2_103
# %bb.44:                               # %next.498.lr.ph
    li	s1, 0
    li	s4, 0
    li	s0, 5
    j	.LBB2_46
.LBB2_45:                               # %bb.next_sparc
                                        #   in Loop: Header=BB2_46 Depth=1
    addi	s4, s4, 1
    addi	s1, s1, 2
    beq	s3, s4, .LBB2_103
.LBB2_46:                               # %next.498
                                        # =>This Inner Loop Header: Depth=1
    add	a1, s5, s4
    lbu	a1, 24(a1)
    bne	a1, s0, .LBB2_45
# %bb.47:                               # %next.507
                                        #   in Loop: Header=BB2_46 Depth=1
    li	a1, 5
    mv	s6, a0
    mv	a0, s4
    call	asmx_sparc_fp_argument
    mv	a4, a0
    li	a3, 64
    mv	a0, s6
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    mv	a2, s1
    call	asmx_sparc_float_write
    j	.LBB2_45
.LBB2_48:                               # %next.291.thread
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(native_close)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    li	a3, 0
    call	asmx_render
.LBB2_49:                               # %next.305
    snez	a1, s5
    andi	s0, s4, -2
    addi	a2, s4, -3
    addi	a3, s0, -4
    seqz	a2, a2
    seqz	a3, a3
    and	a1, a1, a2
    or	a1, a1, a3
    snez	a2, s3
    and	a1, a1, a2
    beqz	a1, .LBB2_103
# %bb.50:                               # %next.326.lr.ph
    li	s2, 0
    li	s7, 0
    li	s6, 0
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(native_arguments)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
    slli	a2, s4, 5
    li	s8, 4
    li	s9, 7
.Lpcrel_hi17:
    auipc	a3, %got_pcrel_hi(native_narrow)
    ld	s11, %pcrel_lo(.Lpcrel_hi17)(a3)
    add	a1, a1, a2
    addi	s10, a1, -32
    sd	s10, 72(sp)                     # 8-byte Folded Spill
    j	.LBB2_53
.LBB2_51:                               #   in Loop: Header=BB2_53 Depth=1
    li	s9, 7
.LBB2_52:                               # %bb.next_parameter
                                        #   in Loop: Header=BB2_53 Depth=1
    addi	s2, s2, 1
    addi	s10, s10, 4
    beq	s3, s2, .LBB2_103
.LBB2_53:                               # %next.326
                                        # =>This Inner Loop Header: Depth=1
    bne	s0, s8, .LBB2_57
# %bb.54:                               # %next.61.i204
                                        #   in Loop: Header=BB2_53 Depth=1
    bltu	s9, s2, .LBB2_62
# %bb.55:                               # %next.72.i209
                                        #   in Loop: Header=BB2_53 Depth=1
    lbu	a1, 0(s10)
    beqz	a1, .LBB2_62
# %bb.56:                               #   in Loop: Header=BB2_53 Depth=1
    mv	a3, s10
    j	.LBB2_63
.LBB2_57:                               # %next.328
                                        #   in Loop: Header=BB2_53 Depth=1
    add	a1, s5, s2
    lbu	s1, 24(a1)
    li	a1, 3
    bgeu	a1, s1, .LBB2_65
# %bb.58:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	s9, a0
    li	a1, 1
    beq	s4, a1, .LBB2_71
# %bb.59:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_53 Depth=1
    li	a1, 3
    beq	s4, a1, .LBB2_70
# %bb.60:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_53 Depth=1
    li	a0, 16
    bne	s4, a0, .LBB2_73
# %bb.61:                               # %bb.sparc_fp.i196
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a0, s6
    mv	a1, s1
    call	asmx_sparc_fp_argument
    j	.LBB2_75
.LBB2_62:                               # %bb.missing.i217
                                        #   in Loop: Header=BB2_53 Depth=1
    li	a3, 0
.LBB2_63:                               # %bb.expand
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a1, s11
.LBB2_64:                               # %bb.expand
                                        #   in Loop: Header=BB2_53 Depth=1
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    call	asmx_render
    j	.LBB2_52
.LBB2_65:                               # %next.61.i159
                                        #   in Loop: Header=BB2_53 Depth=1
    bltu	s9, s7, .LBB2_67
# %bb.66:                               # %next.72.i164
                                        #   in Loop: Header=BB2_53 Depth=1
    slli	a3, s7, 2
    ld	a1, 72(sp)                      # 8-byte Folded Reload
    add	a3, a3, a1
    lbu	a1, 0(a3)
    bnez	a1, .LBB2_68
.LBB2_67:                               # %bb.missing.i172
                                        #   in Loop: Header=BB2_53 Depth=1
    li	a3, 0
.LBB2_68:                               # %asmx_native_parameter.exit185
                                        #   in Loop: Header=BB2_53 Depth=1
    addi	s7, s7, 1
    li	a1, 2
    bne	s1, a1, .LBB2_52
# %bb.69:                               #   in Loop: Header=BB2_53 Depth=1
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(native_sign_extend)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    j	.LBB2_64
.LBB2_70:                               # %bb.riscv.i186
                                        #   in Loop: Header=BB2_53 Depth=1
    addi	a0, s6, 10
    call	asmx_rv_fp_name
    j	.LBB2_75
.LBB2_71:                               # %bb.sse.i190
                                        #   in Loop: Header=BB2_53 Depth=1
    li	a0, 6
    bgeu	a0, s1, .LBB2_74
# %bb.72:                               # %asmx_native_fp_register.exit200.thread
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a0, s6
    call	asmx_x86_packed_name
    addi	s6, s6, 1
    mv	a0, s9
    li	s9, 7
    j	.LBB2_52
.LBB2_73:                               # %next.14.i198
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a0, s6
    call	asmx_arm_fp_name
    j	.LBB2_75
.LBB2_74:                               # %next.23.i192
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a0, s6
    mv	a1, s1
    call	asmx_x86_fp_name
.LBB2_75:                               # %asmx_native_fp_register.exit200
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a2, a0
    addi	s6, s6, 1
    mv	a0, s9
    bne	s1, s8, .LBB2_51
# %bb.76:                               # %next.362
                                        #   in Loop: Header=BB2_53 Depth=1
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    call	asmx_rv_box_float
    j	.LBB2_51
.LBB2_77:                               # %next.284
    addi	a1, s4, -11
    snez	a1, a1
    seqz	a2, s5
    or	a1, a1, a2
    bnez	a1, .LBB2_89
# %bb.78:                               # %bb.rv32_argument.preheader
    beqz	s3, .LBB2_103
# %bb.79:                               # %next.446.lr.ph
    li	s1, 0
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(native_rv32_pair_names)
    lui	a2, 2
    ld	s4, %pcrel_lo(.Lpcrel_hi13)(a1)
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(native_arguments)
.Lpcrel_hi15:
    auipc	a3, %got_pcrel_hi(native_rv32_split)
    ld	s0, %pcrel_lo(.Lpcrel_hi14)(a1)
    ld	s6, %pcrel_lo(.Lpcrel_hi15)(a3)
    addi	a2, a2, 8
    addi	s5, s5, 24
    ld	s2, 24(sp)                      # 8-byte Folded Reload
    add	s2, s2, a2
    li	s7, 1
    li	s8, 7
    j	.LBB2_81
.LBB2_80:                               # %bb.next_rv32
                                        #   in Loop: Header=BB2_81 Depth=1
    addi	s3, s3, -1
    addi	s4, s4, 10
    addi	s5, s5, 1
    mv	s1, a2
    beqz	s3, .LBB2_103
.LBB2_81:                               # %next.446
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(s5)
    addi	a2, s1, 1
    bne	a1, s7, .LBB2_80
# %bb.82:                               # %next.61.i234
                                        #   in Loop: Header=BB2_81 Depth=1
    bltu	s8, s1, .LBB2_85
# %bb.83:                               # %next.72.i239
                                        #   in Loop: Header=BB2_81 Depth=1
    slli	a1, s1, 2
    add	a1, a1, s0
    lbu	a3, 320(a1)
    beqz	a3, .LBB2_85
# %bb.84:                               #   in Loop: Header=BB2_81 Depth=1
    addi	a3, a1, 320
    j	.LBB2_86
.LBB2_85:                               # %asmx_native_parameter.exit260.thread335
                                        #   in Loop: Header=BB2_81 Depth=1
    li	a3, 0
.LBB2_86:                               # %next.61.i264
                                        #   in Loop: Header=BB2_81 Depth=1
    li	a1, 1
    bltu	s8, a2, .LBB2_104
# %bb.87:                               # %next.72.i269
                                        #   in Loop: Header=BB2_81 Depth=1
    slli	a2, a2, 2
    add	a2, a2, s0
    lbu	a4, 320(a2)
    beqz	a4, .LBB2_104
# %bb.88:                               # %next.469
                                        #   in Loop: Header=BB2_81 Depth=1
    addi	a1, a2, 320
    srli	a2, a3, 8
    srli	a4, a3, 16
    srli	a5, a3, 24
    srli	a6, a3, 32
    srli	a7, a3, 40
    srli	t0, a3, 48
    srli	t1, a3, 56
    sb	a6, 4(s2)
    sb	a7, 5(s2)
    sb	t0, 6(s2)
    sb	t1, 7(s2)
    sb	a3, 0(s2)
    sb	a2, 1(s2)
    sb	a4, 2(s2)
    sb	a5, 3(s2)
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 12(s2)
    sb	a6, 13(s2)
    sb	a7, 14(s2)
    sb	t0, 15(s2)
    sb	a1, 8(s2)
    sb	a2, 9(s2)
    sb	a3, 10(s2)
    sb	a4, 11(s2)
    mv	a1, s6
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    mv	a3, s4
    call	asmx_render
    addi	a2, s1, 2
    j	.LBB2_80
.LBB2_89:                               # %next.291
    addi	a1, s4, -3
    li	a2, -2
    bltu	a1, a2, .LBB2_49
# %bb.90:                               # %bb.alias_parameter.preheader
    beqz	s3, .LBB2_103
# %bb.91:                               # %next.391.lr.ph
    li	s6, 0
    addi	s5, s5, 24
    li	s0, 4
    add	s2, s5, s3
    li	s7, 2
    li	s8, 7
    li	s9, 6
    j	.LBB2_96
.LBB2_92:                               # %next.406
                                        #   in Loop: Header=BB2_96 Depth=1
    li	s1, 1
.LBB2_93:                               # %next.406
                                        #   in Loop: Header=BB2_96 Depth=1
    mv	a0, s6
    call	asmx_x86_packed_name
    mv	a2, a0
    mv	a0, s3
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    mv	a3, s1
    call	asmx_x86_sync_low
.LBB2_94:                               # %bb.next_float
                                        #   in Loop: Header=BB2_96 Depth=1
    addi	s6, s6, 1
.LBB2_95:                               # %bb.next_alias
                                        #   in Loop: Header=BB2_96 Depth=1
    addi	s5, s5, 1
    beq	s5, s2, .LBB2_103
.LBB2_96:                               # %next.391
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(s5)
    bltu	a1, s0, .LBB2_95
# %bb.97:                               # %next.400
                                        #   in Loop: Header=BB2_96 Depth=1
    bne	s4, s7, .LBB2_100
# %bb.98:                               # %bb.arm_alias
                                        #   in Loop: Header=BB2_96 Depth=1
    bltu	a1, s8, .LBB2_94
# %bb.99:                               # %next.426
                                        #   in Loop: Header=BB2_96 Depth=1
    mv	s1, a0
    mv	a0, s6
    call	asmx_arm_fp_name
    mv	a2, a0
    li	a3, 1
    mv	a0, s1
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    call	asmx_arm_vector_low
    j	.LBB2_94
.LBB2_100:                              # %next.402
                                        #   in Loop: Header=BB2_96 Depth=1
    beq	a1, s0, .LBB2_94
# %bb.101:                              # %next.406
                                        #   in Loop: Header=BB2_96 Depth=1
    mv	s3, a0
    bgeu	s9, a1, .LBB2_92
# %bb.102:                              #   in Loop: Header=BB2_96 Depth=1
    li	s1, 3
    j	.LBB2_93
.LBB2_103:                              # %bb.emit
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	a1, a0
.LBB2_104:                              # %common.ret
    mv	a0, a1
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
.Lfunc_end2:
    .size	asmx_native_header, .Lfunc_end2-asmx_native_header
    .cfi_endproc
                                        # -- End function
    .globl	native_rv32_pair                # -- Begin function native_rv32_pair
    .p2align	1
    .type	native_rv32_pair,@function
native_rv32_pair:                       # @native_rv32_pair
# %bb.0:                                # %entry
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(native_rv32_pair_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    slli	a2, a0, 1
    slli	a0, a0, 3
    add	a0, a0, a2
    add	a0, a0, a1
    ret
.Lfunc_end3:
    .size	native_rv32_pair, .Lfunc_end3-native_rv32_pair
                                        # -- End function
    .type	native_arguments,@object        # @native_arguments
    .section	.rodata,"a",@progbits
    .globl	native_arguments
native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"
    .size	native_arguments, 416

    .type	native_open,@object             # @native_open
    .globl	native_open
native_open:
    .asciz	".func #s("
    .size	native_open, 10

    .type	native_o32_parameters,@object   # @native_o32_parameters
    .globl	native_o32_parameters
native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"
    .size	native_o32_parameters, 16

    .type	native_out_parameters,@object   # @native_out_parameters
    .globl	native_out_parameters
native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"
    .size	native_out_parameters, 24

    .type	native_rv32_pair_names,@object  # @native_rv32_pair_names
    .globl	native_rv32_pair_names
native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"
    .size	native_rv32_pair_names, 80

    .type	native_rv32_split,@object       # @native_rv32_split
    .globl	native_rv32_split
native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"
    .size	native_rv32_split, 38

    .type	native_separator,@object        # @native_separator
    .globl	native_separator
native_separator:
    .asciz	", "
    .size	native_separator, 3

    .type	native_parameter,@object        # @native_parameter
    .globl	native_parameter
native_parameter:
    .asciz	"#s"
    .size	native_parameter, 3

    .type	native_typed_parameter,@object  # @native_typed_parameter
    .globl	native_typed_parameter
native_typed_parameter:
    .asciz	"#b:#s"
    .size	native_typed_parameter, 6

    .type	native_result,@object           # @native_result
    .globl	native_result
native_result:
    .asciz	") -> #s\n"
    .size	native_result, 9

    .type	native_close,@object            # @native_close
    .globl	native_close
native_close:
    .asciz	")\n"
    .size	native_close, 3

    .type	native_narrow,@object           # @native_narrow
    .globl	native_narrow
native_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	native_narrow, 18

    .type	native_sign_extend,@object      # @native_sign_extend
    .globl	native_sign_extend
native_sign_extend:
    .asciz	"    mov32s #s, #s\n"
    .size	native_sign_extend, 19

    .section	".note.GNU-stack","",@progbits
