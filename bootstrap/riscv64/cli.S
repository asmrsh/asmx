    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_cli_lookup                 # -- Begin function asmx_cli_lookup
    .p2align	1
    .type	asmx_cli_lookup,@function
asmx_cli_lookup:                        # @asmx_cli_lookup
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
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(cli_extern)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_2
# %bb.1:
    li	a0, 100
    j	.LBB0_10
.LBB0_2:                                # %next.8
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(cli_extern_data)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_4
# %bb.3:
    li	a0, 101
    j	.LBB0_10
.LBB0_4:                                # %next.16
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(cli_indirect)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_6
# %bb.5:
    li	a0, 102
    j	.LBB0_10
.LBB0_6:                                # %next.29.preheader
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(cli_options)
    ld	s1, %pcrel_lo(.Lpcrel_hi3)(a0)
.LBB0_7:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_9
# %bb.8:                                # %next.36
                                        #   in Loop: Header=BB0_7 Depth=1
    lbu	a1, 24(s1)
    addi	s1, s1, 24
    bnez	a1, .LBB0_7
    j	.LBB0_10
.LBB0_9:                                # %bb.found
    lbu	a0, 16(s1)
.LBB0_10:                               # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_cli_lookup, .Lfunc_end0-asmx_cli_lookup
    .cfi_endproc
                                        # -- End function
    .globl	asmx_cli_architecture           # -- Begin function asmx_cli_architecture
    .p2align	1
    .type	asmx_cli_architecture,@function
asmx_cli_architecture:                  # @asmx_cli_architecture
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
    mv	s1, a0
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(cli_architectures)
    ld	s2, %pcrel_lo(.Lpcrel_hi4)(a0)
    li	s0, 0
.LBB1_1:                                # %next.52
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB1_4
# %bb.2:                                # %next.59
                                        #   in Loop: Header=BB1_1 Depth=1
    lbu	a0, 16(s2)
    addi	s2, s2, 16
    addi	s0, s0, 1
    bnez	a0, .LBB1_1
# %bb.3:
    li	s0, -1
.LBB1_4:                                # %common.ret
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
.Lfunc_end1:
    .size	asmx_cli_architecture, .Lfunc_end1-asmx_cli_architecture
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_triple              # -- Begin function asmx_native_triple
    .p2align	1
    .type	asmx_native_triple,@function
asmx_native_triple:                     # @asmx_native_triple
# %bb.0:                                # %entry
    li	a1, 15
    addi	a0, a0, -1
    bltu	a1, a0, .LBB2_2
# %bb.1:                                # %switch.lookup
.Lpcrel_hi5:
    auipc	a1, %pcrel_hi(.Lswitch.table.asmx_target_triple)
    slli	a0, a0, 3
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi5)
    add	a0, a0, a1
    ld	a0, 0(a0)
    ret
.LBB2_2:
    li	a0, 0
    ret
.Lfunc_end2:
    .size	asmx_native_triple, .Lfunc_end2-asmx_native_triple
                                        # -- End function
    .globl	asmx_target_triple              # -- Begin function asmx_target_triple
    .p2align	1
    .type	asmx_target_triple,@function
asmx_target_triple:                     # @asmx_target_triple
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
    mv	s0, a0
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(cli_architectures)
    ld	s1, %pcrel_lo(.Lpcrel_hi7)(a0)
.Lpcrel_hi6:
    auipc	a0, %pcrel_hi(.Lswitch.table.asmx_target_triple)
    addi	a0, a0, %pcrel_lo(.Lpcrel_hi6)
    addi	s2, a0, -8
    li	s3, -1
.LBB3_1:                                # %next.52.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB3_3
# %bb.2:                                # %next.59.i
                                        #   in Loop: Header=BB3_1 Depth=1
    lbu	a0, 16(s1)
    addi	s1, s1, 16
    addi	s2, s2, 8
    addi	s3, s3, 1
    bnez	a0, .LBB3_1
    j	.LBB3_5
.LBB3_3:                                # %asmx_cli_architecture.exit
    li	a0, 15
    bltu	a0, s3, .LBB3_5
# %bb.4:                                # %switch.lookup
    ld	s0, 0(s2)
.LBB3_5:                                # %asmx_native_triple.exit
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
.Lfunc_end3:
    .size	asmx_target_triple, .Lfunc_end3-asmx_target_triple
    .cfi_endproc
                                        # -- End function
    .globl	cli_has_prefix                  # -- Begin function cli_has_prefix
    .p2align	1
    .type	cli_has_prefix,@function
cli_has_prefix:                         # @cli_has_prefix
# %bb.0:                                # %entry
    mv	a2, a0
    lbu	a3, 0(a1)
    li	a0, 1
    beqz	a3, .LBB4_4
# %bb.1:                                # %next.136.preheader
    addi	a1, a1, 1
.LBB4_2:                                # %next.136
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a2)
    zext.b	a3, a3
    bne	a4, a3, .LBB4_5
# %bb.3:                                # %next.143
                                        #   in Loop: Header=BB4_2 Depth=1
    lbu	a3, 0(a1)
    addi	a2, a2, 1
    addi	a1, a1, 1
    bnez	a3, .LBB4_2
.LBB4_4:                                # %common.ret
    ret
.LBB4_5:
    li	a0, 0
    ret
.Lfunc_end4:
    .size	cli_has_prefix, .Lfunc_end4-cli_has_prefix
                                        # -- End function
    .globl	asmx_target_class               # -- Begin function asmx_target_class
    .p2align	1
    .type	asmx_target_class,@function
asmx_target_class:                      # @asmx_target_class
# %bb.0:                                # %entry
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(prefix_powerpc)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    addi	a1, a1, 1
    li	a3, 112
    mv	a2, a0
.LBB5_1:                                # %next.136.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a2)
    zext.b	a3, a3
    bne	a4, a3, .LBB5_4
# %bb.2:                                # %next.143.i
                                        #   in Loop: Header=BB5_1 Depth=1
    lbu	a3, 0(a1)
    addi	a2, a2, 1
    addi	a1, a1, 1
    bnez	a3, .LBB5_1
# %bb.3:
    li	a0, 1
    ret
.LBB5_4:                                # %next.136.i10.preheader
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(prefix_mips64)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    addi	a1, a1, 1
    li	a3, 109
    mv	a2, a0
.LBB5_5:                                # %next.136.i10
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a2)
    zext.b	a3, a3
    bne	a4, a3, .LBB5_8
# %bb.6:                                # %next.143.i19
                                        #   in Loop: Header=BB5_5 Depth=1
    lbu	a3, 0(a1)
    addi	a2, a2, 1
    addi	a1, a1, 1
    bnez	a3, .LBB5_5
# %bb.7:
    li	a0, 2
    ret
.LBB5_8:                                # %next.136.i27.preheader
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(prefix_thumb)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    addi	a1, a1, 1
    li	a3, 116
    mv	a2, a0
.LBB5_9:                                # %next.136.i27
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a2)
    zext.b	a3, a3
    bne	a4, a3, .LBB5_12
# %bb.10:                               # %next.143.i36
                                        #   in Loop: Header=BB5_9 Depth=1
    lbu	a3, 0(a1)
    addi	a2, a2, 1
    addi	a1, a1, 1
    bnez	a3, .LBB5_9
# %bb.11:
    li	a0, 3
    ret
.LBB5_12:                               # %next.136.i44.preheader
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(prefix_sparc)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    addi	a1, a1, 1
    li	a2, 115
.LBB5_13:                               # %next.136.i44
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    zext.b	a2, a2
    bne	a3, a2, .LBB5_16
# %bb.14:                               # %next.143.i53
                                        #   in Loop: Header=BB5_13 Depth=1
    lbu	a2, 0(a1)
    addi	a0, a0, 1
    addi	a1, a1, 1
    bnez	a2, .LBB5_13
# %bb.15:
    li	a0, 4
    ret
.LBB5_16:
    li	a0, 0
    ret
.Lfunc_end5:
    .size	asmx_target_class, .Lfunc_end5-asmx_target_class
                                        # -- End function
    .globl	asmx_cli                        # -- Begin function asmx_cli
    .p2align	1
    .type	asmx_cli,@function
asmx_cli:                               # @asmx_cli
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
    .cfi_remember_state
    mv	s0, a4
    mv	s1, a3
    mv	s2, a2
    mv	s3, a1
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(cli_clang_default)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
.Lpcrel_hi13:
    auipc	t0, %got_pcrel_hi(cli_emit_default)
    srli	t1, a1, 56
    ld	t0, %pcrel_lo(.Lpcrel_hi13)(t0)
    sb	a5, 20(s2)
    sb	a6, 21(s2)
    sb	a7, 22(s2)
    sb	t1, 23(s2)
    sb	a1, 16(s2)
    sb	a2, 17(s2)
    sb	a3, 18(s2)
    sb	a4, 19(s2)
    srli	a1, t0, 8
    srli	a2, t0, 16
    srli	a3, t0, 24
    srli	a4, t0, 32
    srli	a5, t0, 40
    srli	a6, t0, 48
    srli	a7, t0, 56
    sb	a4, 60(s2)
    sb	a5, 61(s2)
    sb	a6, 62(s2)
    sb	a7, 63(s2)
    li	s10, 2
    sb	t0, 56(s2)
    sb	a1, 57(s2)
    sb	a2, 58(s2)
    sb	a3, 59(s2)
    bne	a0, s10, .LBB6_5
# %bb.1:                                # %next.204
    mv	s5, a0
    mv	a0, s3
    mv	a1, s1
    mv	a2, s1
    mv	a3, s0
    call	asmx_elf_word
    mv	s4, a0
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(cli_help)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    mv	a0, s4
    call	asmx_streq
    bnez	a0, .LBB6_63
# %bb.2:                                # %next.221
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(cli_help_short)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, s4
    call	asmx_streq
    bnez	a0, .LBB6_63
# %bb.3:                                # %next.229
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(cli_version)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    mv	a0, s4
    call	asmx_streq
    mv	a1, a0
    mv	a0, s5
    beqz	a1, .LBB6_6
# %bb.4:
    li	s10, 3
    j	.LBB6_63
.LBB6_5:                                # %bb.argument.preheader
    bltu	a0, s10, .LBB6_61
.LBB6_6:                                # %next.242.lr.ph
    slli	a0, a0, 32
    srli	s8, a0, 32
    li	s9, 45
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(cli_stop)
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(cli_extern)
    ld	s5, %pcrel_lo(.Lpcrel_hi17)(a0)
    ld	a0, %pcrel_lo(.Lpcrel_hi18)(a1)
    sd	a0, 48(sp)                      # 8-byte Folded Spill
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(cli_extern_data)
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(cli_indirect)
    ld	a0, %pcrel_lo(.Lpcrel_hi19)(a0)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi20)(a1)
    sd	a0, 16(sp)                      # 8-byte Folded Spill
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(cli_options)
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(cli_architectures)
    ld	a0, %pcrel_lo(.Lpcrel_hi21)(a0)
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi23)(a1)
    sd	a0, 8(sp)                       # 8-byte Folded Spill
.Lpcrel_hi22:
    auipc	a0, %pcrel_hi(.LJTI6_0)
    addi	a0, a0, %pcrel_lo(.Lpcrel_hi22)
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    li	s6, 61
    li	s7, 1
.LBB6_7:                                # %next.242
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_16 Depth 2
                                        #     Child Loop BB6_32 Depth 2
                                        #     Child Loop BB6_35 Depth 2
                                        #     Child Loop BB6_48 Depth 2
    mul	a1, s7, s1
    mv	a0, s3
    mv	a2, s1
    mv	a3, s0
    call	asmx_elf_word
    mv	s4, a0
    lbu	a0, 0(a0)
    bne	a0, s9, .LBB6_11
# %bb.8:                                # %next.260
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s5
    mv	a1, s4
    call	asmx_streq
    beqz	a0, .LBB6_14
# %bb.9:                                # %bb.last_input
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	a0, s7, 2
    bne	a0, s8, .LBB6_62
# %bb.10:                               # %next.429
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	s7, s7, 1
    mul	a1, s7, s1
    mv	a0, s3
    mv	a2, s1
    mv	a3, s0
    call	asmx_elf_word
    mv	s4, a0
.LBB6_11:                               # %bb.input
                                        #   in Loop: Header=BB6_7 Depth=1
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
    bnez	a0, .LBB6_62
# %bb.12:                               # %next.445
                                        #   in Loop: Header=BB6_7 Depth=1
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 4(s2)
    sb	a4, 5(s2)
    sb	a5, 6(s2)
    sb	a6, 7(s2)
    sb	s4, 0(s2)
    sb	a0, 1(s2)
    sb	a1, 2(s2)
    sb	a2, 3(s2)
.LBB6_13:                               # %bb.next
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	s7, s7, 1
    bltu	s7, s8, .LBB6_7
    j	.LBB6_61
.LBB6_14:                               # %next.268
                                        #   in Loop: Header=BB6_7 Depth=1
    lbu	a0, 1(s4)
    beqz	a0, .LBB6_11
# %bb.15:                               # %bb.split.preheader
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	s9, s4
    lbu	a0, 0(s4)
    beqz	a0, .LBB6_18
.LBB6_16:                               # %bb.split
                                        #   Parent Loop BB6_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    beq	a0, s6, .LBB6_20
# %bb.17:                               # %next.281
                                        #   in Loop: Header=BB6_16 Depth=2
    addi	s9, s9, 1
    lbu	a0, 0(s9)
    bnez	a0, .LBB6_16
.LBB6_18:                               # %bb.separate
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s4
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    beqz	a0, .LBB6_24
# %bb.19:                               #   in Loop: Header=BB6_7 Depth=1
    li	s5, 45
    li	s11, 100
    j	.LBB6_40
.LBB6_20:                               # %bb.attached
                                        #   in Loop: Header=BB6_7 Depth=1
    sb	zero, 0(s9)
    mv	a0, s4
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB6_22
# %bb.21:                               #   in Loop: Header=BB6_7 Depth=1
    li	s11, 100
    j	.LBB6_28
.LBB6_22:                               # %next.8.i
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s4
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB6_26
# %bb.23:                               #   in Loop: Header=BB6_7 Depth=1
    li	s11, 101
    j	.LBB6_28
.LBB6_24:                               # %next.8.i90
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s4
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    li	s5, 45
    beqz	a0, .LBB6_29
# %bb.25:                               #   in Loop: Header=BB6_7 Depth=1
    li	s11, 101
    j	.LBB6_40
.LBB6_26:                               # %next.16.i
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s4
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB6_31
# %bb.27:                               #   in Loop: Header=BB6_7 Depth=1
    li	s11, 102
.LBB6_28:                               # %asmx_cli_lookup.exit.thread
                                        #   in Loop: Header=BB6_7 Depth=1
    sb	s6, 0(s9)
    addi	s9, s9, 1
    j	.LBB6_43
.LBB6_29:                               # %next.16.i93
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s4
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB6_34
# %bb.30:                               #   in Loop: Header=BB6_7 Depth=1
    li	s11, 102
    j	.LBB6_40
.LBB6_31:                               # %next.29.i.preheader
                                        #   in Loop: Header=BB6_7 Depth=1
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(cli_options)
    ld	s10, %pcrel_lo(.Lpcrel_hi24)(a0)
.LBB6_32:                               # %next.29.i
                                        #   Parent Loop BB6_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	a0, s4
    mv	a1, s10
    call	asmx_streq
    bnez	a0, .LBB6_37
# %bb.33:                               # %next.36.i
                                        #   in Loop: Header=BB6_32 Depth=2
    lbu	a0, 24(s10)
    addi	s10, s10, 24
    bnez	a0, .LBB6_32
    j	.LBB6_64
.LBB6_34:                               # %next.29.i96.preheader
                                        #   in Loop: Header=BB6_7 Depth=1
    ld	s10, 0(sp)                      # 8-byte Folded Reload
.LBB6_35:                               # %next.29.i96
                                        #   Parent Loop BB6_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	a0, s4
    mv	a1, s10
    call	asmx_streq
    bnez	a0, .LBB6_39
# %bb.36:                               # %next.36.i106
                                        #   in Loop: Header=BB6_35 Depth=2
    li	s11, 0
    lbu	a0, 24(s10)
    addi	s10, s10, 24
    bnez	a0, .LBB6_35
    j	.LBB6_40
.LBB6_37:                               # %asmx_cli_lookup.exit
                                        #   in Loop: Header=BB6_7 Depth=1
    lbu	s11, 16(s10)
    sb	s6, 0(s9)
    beqz	s11, .LBB6_62
# %bb.38:                               #   in Loop: Header=BB6_7 Depth=1
    addi	s9, s9, 1
    j	.LBB6_43
.LBB6_39:                               # %bb.found.i100
                                        #   in Loop: Header=BB6_7 Depth=1
    lbu	s11, 16(s10)
.LBB6_40:                               # %asmx_cli_lookup.exit112
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	s7, s7, 1
    bgeu	s7, s8, .LBB6_62
# %bb.41:                               # %next.302
                                        #   in Loop: Header=BB6_7 Depth=1
    mul	a1, s7, s1
    mv	a0, s3
    mv	a2, s1
    mv	a3, s0
    call	asmx_elf_word
    mv	s9, a0
    lbu	a0, 0(a0)
    li	s10, 0
    beq	a0, s5, .LBB6_63
# %bb.42:                               # %next.302
                                        #   in Loop: Header=BB6_7 Depth=1
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    beqz	s11, .LBB6_63
.LBB6_43:                               # %next.322
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	a0, s11, -96
    li	a1, 6
    bltu	a1, a0, .LBB6_46
# %bb.44:                               # %next.322
                                        #   in Loop: Header=BB6_7 Depth=1
    slli	a0, a0, 2
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    add	a0, a0, a1
    lw	a0, 0(a0)
    add	a0, a0, a1
    jr	a0
.LBB6_45:                               # %bb.source_signature
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	a0, s11, -100
    seqz	a1, a0
    mv	a0, s9
    call	asmx_native_signature_cli
    li	s9, 45
    beqz	a0, .LBB6_13
    j	.LBB6_62
.LBB6_46:                               # %next.350
                                        #   in Loop: Header=BB6_7 Depth=1
    add	s11, s11, s2
    srli	a0, s9, 8
    srli	a1, s9, 16
    srli	a2, s9, 24
    srli	a3, s9, 32
    srli	a4, s9, 40
    srli	a5, s9, 48
    srli	a6, s9, 56
    sb	a3, 4(s11)
    sb	a4, 5(s11)
    sb	a5, 6(s11)
    sb	a6, 7(s11)
    sb	s9, 0(s11)
    sb	a0, 1(s11)
    sb	a1, 2(s11)
    sb	a2, 3(s11)
    li	s9, 45
    j	.LBB6_13
.LBB6_47:                               # %next.52.i.preheader
                                        #   in Loop: Header=BB6_7 Depth=1
    li	s4, 0
    ld	s11, 8(sp)                      # 8-byte Folded Reload
.LBB6_48:                               # %next.52.i
                                        #   Parent Loop BB6_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	a0, s9
    mv	a1, s11
    call	asmx_streq
    bnez	a0, .LBB6_57
# %bb.49:                               # %next.59.i
                                        #   in Loop: Header=BB6_48 Depth=2
    li	s10, 0
    lbu	a0, 16(s11)
    addi	s11, s11, 16
    addi	s4, s4, -1
    bnez	a0, .LBB6_48
    j	.LBB6_63
.LBB6_50:                               # %bb.source_arity
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s9
    addi	s4, s2, 64
    mv	a1, s4
    call	asmx_literal
    beqz	a0, .LBB6_62
# %bb.51:                               # %next.373
                                        #   in Loop: Header=BB6_7 Depth=1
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
    or	a0, a0, a2
    li	a1, 8
    bltu	a1, a0, .LBB6_62
# %bb.52:                               # %next.379
                                        #   in Loop: Header=BB6_7 Depth=1
    li	a0, 1
    sb	a0, 73(s2)
    li	s9, 45
    j	.LBB6_13
.LBB6_53:                               # %bb.source_data
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s9
    call	asmx_native_external_data_cli
    li	s9, 45
    beqz	a0, .LBB6_13
    j	.LBB6_62
.LBB6_54:                               # %bb.indirect_signature
                                        #   in Loop: Header=BB6_7 Depth=1
    mv	a0, s9
    call	asmx_native_indirect_cli
    li	s9, 45
    beqz	a0, .LBB6_13
    j	.LBB6_62
.LBB6_55:                               # %bb.os_runtime
                                        #   in Loop: Header=BB6_7 Depth=1
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(cli_system)
    ld	a0, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a1, s9
    call	asmx_streq
    beqz	a0, .LBB6_59
# %bb.56:                               # %bb.system_runtime
                                        #   in Loop: Header=BB6_7 Depth=1
    sb	zero, 74(s2)
    li	s9, 45
    j	.LBB6_13
.LBB6_57:                               # %asmx_cli_architecture.exit
                                        #   in Loop: Header=BB6_7 Depth=1
    li	a0, 1
    beq	s4, a0, .LBB6_62
# %bb.58:                               # %next.361
                                        #   in Loop: Header=BB6_7 Depth=1
    neg	a0, s4
    sb	a0, 72(s2)
    li	s9, 45
    j	.LBB6_13
.LBB6_59:                               # %next.408
                                        #   in Loop: Header=BB6_7 Depth=1
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(cli_external)
    ld	a0, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a1, s9
    call	asmx_streq
    li	s9, 45
    beqz	a0, .LBB6_62
# %bb.60:                               # %next.416
                                        #   in Loop: Header=BB6_7 Depth=1
    li	a0, 1
    sb	a0, 74(s2)
    j	.LBB6_13
.LBB6_61:
    li	s10, 1
    j	.LBB6_63
.LBB6_62:
    li	s10, 0
.LBB6_63:                               # %common.ret
    mv	a0, s10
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
.LBB6_64:                               # %asmx_cli_lookup.exit.thread117
    .cfi_restore_state
    li	s10, 0
    li	a0, 61
    sb	a0, 0(s9)
    j	.LBB6_63
.Lfunc_end6:
    .size	asmx_cli, .Lfunc_end6-asmx_cli
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI6_0:
    .word	.LBB6_47-.LJTI6_0
    .word	.LBB6_50-.LJTI6_0
    .word	.LBB6_45-.LJTI6_0
    .word	.LBB6_55-.LJTI6_0
    .word	.LBB6_45-.LJTI6_0
    .word	.LBB6_53-.LJTI6_0
    .word	.LBB6_54-.LJTI6_0
                                        # -- End function
    .type	cli_options,@object             # @cli_options
    .globl	cli_options
cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	cli_options, 288

    .type	cli_architectures,@object       # @cli_architectures
    .globl	cli_architectures
cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"
    .size	cli_architectures, 273

    .type	cli_help,@object                # @cli_help
    .globl	cli_help
cli_help:
    .asciz	"--help"
    .size	cli_help, 7

    .type	cli_help_short,@object          # @cli_help_short
    .globl	cli_help_short
cli_help_short:
    .asciz	"-h"
    .size	cli_help_short, 3

    .type	cli_version,@object             # @cli_version
    .globl	cli_version
cli_version:
    .asciz	"--version"
    .size	cli_version, 10

    .type	cli_stop,@object                # @cli_stop
    .globl	cli_stop
cli_stop:
    .asciz	"--"
    .size	cli_stop, 3

    .type	cli_clang_default,@object       # @cli_clang_default
    .globl	cli_clang_default
cli_clang_default:
    .asciz	"clang"
    .size	cli_clang_default, 6

    .type	cli_emit_default,@object        # @cli_emit_default
    .globl	cli_emit_default
cli_emit_default:
    .asciz	"asm"
    .size	cli_emit_default, 4

    .type	cli_system,@object              # @cli_system
    .globl	cli_system
cli_system:
    .asciz	"system"
    .size	cli_system, 7

    .type	cli_external,@object            # @cli_external
    .globl	cli_external
cli_external:
    .asciz	"external"
    .size	cli_external, 9

    .type	cli_extern,@object              # @cli_extern
    .globl	cli_extern
cli_extern:
    .asciz	"--extern"
    .size	cli_extern, 9

    .type	cli_extern_data,@object         # @cli_extern_data
    .globl	cli_extern_data
cli_extern_data:
    .asciz	"--extern-data"
    .size	cli_extern_data, 14

    .type	cli_indirect,@object            # @cli_indirect
    .globl	cli_indirect
cli_indirect:
    .asciz	"--indirect"
    .size	cli_indirect, 11

    .type	triple_x86_64,@object           # @triple_x86_64
    .globl	triple_x86_64
triple_x86_64:
    .asciz	"x86_64-linux-gnu"
    .size	triple_x86_64, 17

    .type	triple_aarch64,@object          # @triple_aarch64
    .globl	triple_aarch64
triple_aarch64:
    .asciz	"aarch64-linux-gnu"
    .size	triple_aarch64, 18

    .type	triple_riscv64,@object          # @triple_riscv64
    .globl	triple_riscv64
triple_riscv64:
    .asciz	"riscv64-linux-gnu"
    .size	triple_riscv64, 18

    .type	triple_armv7,@object            # @triple_armv7
    .globl	triple_armv7
triple_armv7:
    .asciz	"armv7-linux-gnueabihf"
    .size	triple_armv7, 22

    .type	triple_thumbv7,@object          # @triple_thumbv7
    .globl	triple_thumbv7
triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"
    .size	triple_thumbv7, 24

    .type	triple_powerpc64le,@object      # @triple_powerpc64le
    .globl	triple_powerpc64le
triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"
    .size	triple_powerpc64le, 22

    .type	triple_powerpc64,@object        # @triple_powerpc64
    .globl	triple_powerpc64
triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"
    .size	triple_powerpc64, 20

    .type	triple_s390x,@object            # @triple_s390x
    .globl	triple_s390x
triple_s390x:
    .asciz	"s390x-linux-gnu"
    .size	triple_s390x, 16

    .type	triple_loongarch64,@object      # @triple_loongarch64
    .globl	triple_loongarch64
triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"
    .size	triple_loongarch64, 22

    .type	triple_i386,@object             # @triple_i386
    .globl	triple_i386
triple_i386:
    .asciz	"i386-linux-gnu"
    .size	triple_i386, 15

    .type	triple_riscv32,@object          # @triple_riscv32
    .globl	triple_riscv32
triple_riscv32:
    .asciz	"riscv32-linux-gnu"
    .size	triple_riscv32, 18

    .type	triple_mips64,@object           # @triple_mips64
    .globl	triple_mips64
triple_mips64:
    .asciz	"mips64-linux-gnuabi64"
    .size	triple_mips64, 22

    .type	triple_mips64el,@object         # @triple_mips64el
    .globl	triple_mips64el
triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"
    .size	triple_mips64el, 24

    .type	triple_mips,@object             # @triple_mips
    .globl	triple_mips
triple_mips:
    .asciz	"mips-linux-gnu"
    .size	triple_mips, 15

    .type	triple_mipsel,@object           # @triple_mipsel
    .globl	triple_mipsel
triple_mipsel:
    .asciz	"mipsel-linux-gnu"
    .size	triple_mipsel, 17

    .type	triple_sparc,@object            # @triple_sparc
    .globl	triple_sparc
triple_sparc:
    .asciz	"sparcv9-linux-gnu"
    .size	triple_sparc, 18

    .type	prefix_powerpc,@object          # @prefix_powerpc
    .globl	prefix_powerpc
prefix_powerpc:
    .asciz	"powerpc64"
    .size	prefix_powerpc, 10

    .type	prefix_mips64,@object           # @prefix_mips64
    .globl	prefix_mips64
prefix_mips64:
    .asciz	"mips64"
    .size	prefix_mips64, 7

    .type	prefix_thumb,@object            # @prefix_thumb
    .globl	prefix_thumb
prefix_thumb:
    .asciz	"thumb"
    .size	prefix_thumb, 6

    .type	prefix_sparc,@object            # @prefix_sparc
    .globl	prefix_sparc
prefix_sparc:
    .asciz	"sparc"
    .size	prefix_sparc, 6

    .type	.Lswitch.table.asmx_target_triple,@object # @switch.table.asmx_target_triple
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_target_triple:
    .quad	triple_x86_64
    .quad	triple_aarch64
    .quad	triple_riscv64
    .quad	triple_armv7
    .quad	triple_thumbv7
    .quad	triple_powerpc64le
    .quad	triple_powerpc64
    .quad	triple_s390x
    .quad	triple_loongarch64
    .quad	triple_i386
    .quad	triple_riscv32
    .quad	triple_mips64
    .quad	triple_mips64el
    .quad	triple_mips
    .quad	triple_mipsel
    .quad	triple_sparc
    .size	.Lswitch.table.asmx_target_triple, 128

    .section	".note.GNU-stack","",@progbits
