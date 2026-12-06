    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	driver_diagnostic               # -- Begin function driver_diagnostic
    .p2align	1
    .type	driver_diagnostic,@function
driver_diagnostic:                      # @driver_diagnostic
# %bb.0:                                # %entry
    addi	sp, sp, -32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    mv	s0, a0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(driver_write_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    li	a0, 2
    call	fdopen
    beqz	a0, .LBB0_2
# %bb.1:                                # %next.7
    mv	s1, a0
    mv	a0, s0
    mv	a1, s1
    call	fputs
    mv	a0, s1
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    tail	fflush
.LBB0_2:                                # %bb.done
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    ret
.Lfunc_end0:
    .size	driver_diagnostic, .Lfunc_end0-driver_diagnostic
                                        # -- End function
    .globl	asmx_host_main                  # -- Begin function asmx_host_main
    .p2align	1
    .type	asmx_host_main,@function
asmx_host_main:                         # @asmx_host_main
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
    mv	s2, a5
    mv	s0, a4
    mv	a4, a3
    mv	s1, a2
    mv	a2, s0
    mv	a3, s1
    call	asmx_cli
    beqz	a0, .LBB1_40
# %bb.1:                                # %entry
    li	a1, 2
    beq	a0, a1, .LBB1_4
# %bb.2:                                # %entry
    li	a1, 3
    bne	a0, a1, .LBB1_6
# %bb.3:                                # %bb.print_version
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(driver_version)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    j	.LBB1_5
.LBB1_4:                                # %bb.print_help
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(driver_usage)
    ld	a0, %pcrel_lo(.Lpcrel_hi12)(a0)
.LBB1_5:                                # %common.ret
    call	puts
    li	a0, 0
    j	.LBB1_44
.LBB1_6:                                # %next.42
    lbu	s3, 72(s0)
    lbu	s4, 73(s0)
    call	asmx_native_option_flags
    zext.b	a1, s3
    slli	a2, a0, 32
    andi	a3, a0, 1
    srli	a0, a2, 32
    zext.b	a2, s4
    bnez	a3, .LBB1_10
# %bb.7:                                # %bb.positional_arity
    snez	a3, a1
    bne	a2, a3, .LBB1_40
# %bb.8:                                # %next.62
    li	a2, 1
    bne	a1, a2, .LBB1_24
# %bb.9:                                # %next.66
    lbu	a3, 65(s0)
    lbu	a4, 64(s0)
    lbu	a5, 69(s0)
    lbu	a6, 70(s0)
    lbu	a7, 71(s0)
    lbu	t0, 68(s0)
    lbu	t1, 66(s0)
    lbu	t2, 67(s0)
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
    li	a4, 6
    bgeu	a4, a3, .LBB1_12
    j	.LBB1_40
.LBB1_10:                               # %next.51
    snez	a2, a2
    seqz	a3, a1
    or	a2, a2, a3
    bnez	a2, .LBB1_40
# %bb.11:
    li	a2, 1
.LBB1_12:                               # %next.81
    andi	a0, a0, 2
    beqz	a0, .LBB1_15
# %bb.13:                               # %next.85
    li	a0, 16
    bltu	a0, a1, .LBB1_40
# %bb.14:                               # %next.85
    lui	a0, 16
    addi	a0, a0, 14
    srl	a0, a0, a1
    andi	a0, a0, 1
    beqz	a0, .LBB1_40
.LBB1_15:                               # %bb.source_arch
    lbu	a0, 33(s0)
    lbu	a3, 32(s0)
    lbu	a4, 37(s0)
    lbu	a5, 38(s0)
    lbu	a6, 39(s0)
    lbu	a7, 36(s0)
    lbu	t0, 34(s0)
    lbu	t1, 35(s0)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a0, a0, a5
    slli	a3, a3, 32
    or	a0, a0, a3
    beqz	a0, .LBB1_19
# %bb.16:                               # %next.100
    beqz	a2, .LBB1_40
# %bb.17:                               # %next.102
    andi	a2, s3, 254
    addi	a2, a2, -6
    addi	a1, a1, -16
    seqz	a2, a2
    seqz	a1, a1
    or	a1, a1, a2
    call	asmx_host_arch_flag
    beqz	a0, .LBB1_40
# %bb.18:                               # %next.118
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 100(s0)
    sb	a5, 101(s0)
    sb	a6, 102(s0)
    sb	a7, 103(s0)
    sb	a0, 96(s0)
    sb	a1, 97(s0)
    sb	a2, 98(s0)
    sb	a3, 99(s0)
.LBB1_19:                               # %bb.paths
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
    or	s3, a2, a0
    beqz	s3, .LBB1_40
# %bb.20:                               # %next.125
    lbu	a0, 9(s0)
    lbu	a1, 10(s0)
    lbu	a2, 11(s0)
    lbu	a3, 8(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 12(s0)
    lbu	a5, 13(s0)
    lbu	a6, 14(s0)
    lbu	a7, 15(s0)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 57(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 56(s0)
    lbu	a5, 58(s0)
    lbu	a6, 59(s0)
    slli	a1, a1, 8
    lbu	a7, 60(s0)
    lbu	t0, 61(s0)
    lbu	t1, 62(s0)
    lbu	t2, 63(s0)
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a4, t0, a7
    or	a5, t2, t1
    or	a4, a4, a5
    slli	a2, a2, 32
    or	a1, a1, a3
    slli	a4, a4, 32
    or	s4, a2, a0
    or	s5, a4, a1
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(driver_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB1_25
# %bb.21:                               # %bb.target_flags
    lbu	a0, 25(s0)
    lbu	a1, 24(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    lbu	a5, 28(s0)
    lbu	a6, 26(s0)
    lbu	a7, 27(s0)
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
    bnez	s4, .LBB1_29
# %bb.22:                               # %next.159
    bnez	s5, .LBB1_40
# %bb.23:
    li	s4, 0
    j	.LBB1_34
.LBB1_24:                               # %bb.external_signatures
    slli	a2, a0, 61
    seqz	a4, a1
    srli	a2, a2, 63
    and	a4, a4, a2
    mv	a2, a3
    beqz	a4, .LBB1_12
    j	.LBB1_40
.LBB1_25:                               # %next.137
    beqz	s4, .LBB1_40
# %bb.26:                               # %next.139
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(driver_obj)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s5
    call	asmx_streq
    bnez	a0, .LBB1_28
# %bb.27:                               # %next.147
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(driver_asm)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB1_40
.LBB1_28:                               # %bb.target_flags.thread
    lbu	a0, 25(s0)
    lbu	a1, 24(s0)
    lbu	a2, 29(s0)
    lbu	a3, 30(s0)
    lbu	a4, 31(s0)
    lbu	a5, 28(s0)
    lbu	a6, 26(s0)
    lbu	a7, 27(s0)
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
.LBB1_29:                               # %bb.normalize
    mv	a0, s4
    call	asmx_target_triple
    mv	s4, a0
    lbu	a0, 74(s0)
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s4, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    bnez	a0, .LBB1_31
# %bb.30:                               # %next.171
    call	asmx_set_system_os
.LBB1_31:                               # %bb.classify
    mv	a0, s4
    call	asmx_target_class
    sb	a0, 104(s0)
    beqz	s5, .LBB1_34
# %bb.32:                               # %next.179
    addi	a1, a0, -1
    addi	a0, a0, -4
    seqz	a1, a1
    seqz	a0, a0
    or	a1, a1, a0
    mv	a0, s5
    call	asmx_host_arch_flag
    beqz	a0, .LBB1_40
# %bb.33:                               # %next.193
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 92(s0)
    sb	a5, 93(s0)
    sb	a6, 94(s0)
    sb	a7, 95(s0)
    sb	a0, 88(s0)
    sb	a1, 89(s0)
    sb	a2, 90(s0)
    sb	a3, 91(s0)
.LBB1_34:                               # %bb.open_input
    lbu	a0, 49(s0)
    lbu	a1, 48(s0)
    lbu	a2, 53(s0)
    lbu	a3, 54(s0)
    lbu	a4, 55(s0)
    lbu	a5, 52(s0)
    lbu	a6, 50(s0)
    lbu	a7, 51(s0)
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
    beqz	s6, .LBB1_37
# %bb.35:                               # %next.200
    mv	a0, s3
    mv	a1, s6
    call	asmx_host_path_status
    li	a1, -1
    beq	a0, a1, .LBB1_40
# %bb.36:                               # %next.200
    bnez	a0, .LBB1_45
.LBB1_37:                               # %bb.read_source
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(driver_read_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s3
    call	fopen
    beqz	a0, .LBB1_40
# %bb.38:                               # %next.219
    mv	s5, a0
    li	a1, 0
    li	a2, 0
    call	fseek
    beqz	a0, .LBB1_47
# %bb.39:                               # %bb.close_input
    mv	a0, s5
    call	fclose
.LBB1_40:                               # %bb.unsupported
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(driver_quiet)
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    call	getenv
    mv	a1, a0
    li	a0, 125
    bnez	a1, .LBB1_44
# %bb.41:                               # %next.326
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(driver_write_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    li	a0, 2
    call	fdopen
    beqz	a0, .LBB1_43
# %bb.42:                               # %next.7.i
    mv	s0, a0
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(driver_unsupported)
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    li	a1, 76
    li	a2, 1
    mv	a3, s0
    call	fwrite
    mv	a0, s0
    call	fflush
.LBB1_43:
    li	a0, 125
.LBB1_44:                               # %common.ret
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
.LBB1_45:                               # %bb.same_file
    .cfi_restore_state
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(driver_same_file)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
.LBB1_46:                               # %next.314
    call	driver_diagnostic
    li	a0, 1
    j	.LBB1_44
.LBB1_47:                               # %next.226
    lui	a2, 2
    mv	a0, s5
    mv	a1, s2
    call	asmx_host_snapshot
    mv	s7, a0
    mv	a0, s5
    call	fclose
    beqz	s7, .LBB1_40
# %bb.48:                               # %next.237
    mv	a0, s7
    call	asmx_host_compile_source
    beqz	a0, .LBB1_53
# %bb.49:                               # %next.242
    mv	s5, a0
    li	a1, 0
    li	a2, 0
    call	fseek
    bnez	a0, .LBB1_60
# %bb.50:                               # %next.249
    bnez	s4, .LBB1_59
# %bb.51:                               # %bb.copy_ir
    beqz	s6, .LBB1_55
# %bb.52:                               # %next.271
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(driver_write_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s6
    call	fopen
    j	.LBB1_56
.LBB1_53:                               # %bb.invalid_source
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(driver_quiet)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    call	getenv
    bnez	a0, .LBB1_43
# %bb.54:                               # %next.311
    call	asmx_host_compile_diagnostic
    bnez	a0, .LBB1_46
    j	.LBB1_40
.LBB1_55:                               # %bb.stdout
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(driver_write_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    li	a0, 1
    call	fdopen
.LBB1_56:                               # %bb.copy
    mv	s0, a0
    beqz	a0, .LBB1_60
# %bb.57:                               # %next.282
    lui	a3, 2
    mv	a0, s5
    mv	a1, s0
    mv	a2, s2
    call	asmx_host_copy_stream
    bnez	a0, .LBB1_60
# %bb.58:                               # %next.292
    mv	a0, s0
    call	fflush
    beqz	a0, .LBB1_44
    j	.LBB1_60
.LBB1_59:                               # %next.251
    lbu	a0, 89(s0)
    lbu	a1, 88(s0)
    lbu	a2, 93(s0)
    lbu	a3, 94(s0)
    lbu	a4, 95(s0)
    lbu	a5, 92(s0)
    lbu	a6, 90(s0)
    lbu	a7, 91(s0)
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
    addi	a3, s0, 112
    mv	a0, s5
    mv	a1, s0
    mv	a4, s1
    call	asmx_host_codegen
    lbu	a0, 17(s0)
    lbu	a1, 16(s0)
    lbu	a2, 21(s0)
    lbu	a3, 22(s0)
    lbu	a4, 23(s0)
    lbu	a5, 20(s0)
    lbu	a6, 18(s0)
    lbu	a7, 19(s0)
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
.LBB1_60:                               # %bb.io_error
    mv	a0, s3
    call	perror
    li	a0, 1
    j	.LBB1_44
.Lfunc_end1:
    .size	asmx_host_main, .Lfunc_end1-asmx_host_main
    .cfi_endproc
                                        # -- End function
    .type	driver_usage,@object            # @driver_usage
    .section	.rodata,"a",@progbits
    .globl	driver_usage
driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"
    .size	driver_usage, 1113

    .type	driver_version,@object          # @driver_version
    .globl	driver_version
driver_version:
    .asciz	"asmx 0.1.0"
    .size	driver_version, 11

    .type	driver_quiet,@object            # @driver_quiet
    .globl	driver_quiet
driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	driver_quiet, 24

    .type	driver_unsupported,@object      # @driver_unsupported
    .globl	driver_unsupported
driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"
    .size	driver_unsupported, 77

    .type	driver_same_file,@object        # @driver_same_file
    .globl	driver_same_file
driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"
    .size	driver_same_file, 40

    .type	driver_read_mode,@object        # @driver_read_mode
    .globl	driver_read_mode
driver_read_mode:
    .asciz	"r"
    .size	driver_read_mode, 2

    .type	driver_write_mode,@object       # @driver_write_mode
    .globl	driver_write_mode
driver_write_mode:
    .asciz	"wb"
    .size	driver_write_mode, 3

    .type	driver_ir,@object               # @driver_ir
    .globl	driver_ir
driver_ir:
    .asciz	"ir"
    .size	driver_ir, 3

    .type	driver_asm,@object              # @driver_asm
    .globl	driver_asm
driver_asm:
    .asciz	"asm"
    .size	driver_asm, 4

    .type	driver_obj,@object              # @driver_obj
    .globl	driver_obj
driver_obj:
    .asciz	"obj"
    .size	driver_obj, 4

    .section	".note.GNU-stack","",@progbits
