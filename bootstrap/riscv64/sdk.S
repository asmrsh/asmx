    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	sdk_append_flags                # -- Begin function sdk_append_flags
    .p2align	1
    .type	sdk_append_flags,@function
sdk_append_flags:                       # @sdk_append_flags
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
    mv	s3, a1
    lbu	a1, 0(a1)
    mv	s2, a0
    beqz	a1, .LBB0_3
# %bb.1:                                # %next.7.preheader
    mv	s0, a3
    mv	s1, a2
.LBB0_2:                                # %next.7
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s3
    mv	a2, s1
    mv	a3, s0
    call	append_host_pointer
    mv	s2, a0
    mv	a0, s3
    call	strlen
    add	a0, a0, s3
    lbu	a1, 1(a0)
    addi	s3, a0, 1
    bnez	a1, .LBB0_2
.LBB0_3:                                # %bb.done
    mv	a0, s2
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
.Lfunc_end0:
    .size	sdk_append_flags, .Lfunc_end0-sdk_append_flags
    .cfi_endproc
                                        # -- End function
    .globl	sdk_run                         # -- Begin function sdk_run
    .p2align	1
    .type	sdk_run,@function
sdk_run:                                # @sdk_run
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
    .cfi_remember_state
    mv	s0, a4
    mv	s1, a3
    mv	s2, a2
    mv	s3, a1
    mv	s4, a0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(sdk_quiet)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    call	getenv
    beqz	a0, .LBB1_3
# %bb.1:                                # %next.37
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(sdk_null)
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(sdk_write)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    call	fopen
    beqz	a0, .LBB1_4
# %bb.2:                                # %bb.run
    mv	s5, a0
    mv	a0, s4
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    mv	a4, s5
    mv	a5, s0
    call	asmx_host_process
    mv	s0, a0
    mv	a0, s5
    call	fclose
    mv	a0, s0
    j	.LBB1_5
.LBB1_3:                                # %bb.run.thread
    mv	a0, s4
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    li	a4, 0
    mv	a5, s0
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
    tail	asmx_host_process
.LBB1_4:                                # %common.ret
    .cfi_restore_state
    li	a0, 1
.LBB1_5:                                # %common.ret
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
.Lfunc_end1:
    .size	sdk_run, .Lfunc_end1-sdk_run
    .cfi_endproc
                                        # -- End function
    .globl	sdk_emit_files                  # -- Begin function sdk_emit_files
    .p2align	1
    .type	sdk_emit_files,@function
sdk_emit_files:                         # @sdk_emit_files
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -176
    .cfi_def_cfa_offset 176
    sd	ra, 168(sp)                     # 8-byte Folded Spill
    sd	s0, 160(sp)                     # 8-byte Folded Spill
    sd	s1, 152(sp)                     # 8-byte Folded Spill
    sd	s2, 144(sp)                     # 8-byte Folded Spill
    sd	s3, 136(sp)                     # 8-byte Folded Spill
    sd	s4, 128(sp)                     # 8-byte Folded Spill
    sd	s5, 120(sp)                     # 8-byte Folded Spill
    sd	s6, 112(sp)                     # 8-byte Folded Spill
    sd	s7, 104(sp)                     # 8-byte Folded Spill
    sd	s8, 96(sp)                      # 8-byte Folded Spill
    sd	s9, 88(sp)                      # 8-byte Folded Spill
    sd	s10, 80(sp)                     # 8-byte Folded Spill
    sd	s11, 72(sp)                     # 8-byte Folded Spill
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
    mv	s0, a4
    mv	s1, a3
    mv	s2, a2
    mv	s3, a1
    mv	s4, a0
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(sdk_names)
    srli	a1, s4, 8
    sd	a1, 64(sp)                      # 8-byte Folded Spill
    srli	a1, s4, 16
    sd	a1, 56(sp)                      # 8-byte Folded Spill
    ld	s5, %pcrel_lo(.Lpcrel_hi3)(a0)
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(sdk_path)
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(sdk_write)
    ld	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi5)(a1)
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    srli	a0, s4, 24
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 32
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 40
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 48
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    srli	s7, s4, 56
    li	s6, 3
.LBB2_1:                                # %bb.file
                                        # =>This Inner Loop Header: Depth=1
    sb	s4, 8(s2)
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    sb	a0, 9(s2)
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    sb	a0, 10(s2)
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    sb	a0, 11(s2)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    sb	a0, 12(s2)
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    sb	a0, 13(s2)
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    sb	a0, 14(s2)
    sb	s7, 15(s2)
    mv	a0, s3
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    mv	a2, s2
    mv	a3, s5
    call	asmx_render
    beqz	s6, .LBB2_6
# %bb.2:                                # %next.95
                                        #   in Loop: Header=BB2_1 Depth=1
    mv	a0, s3
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    call	fopen
    beqz	a0, .LBB2_7
# %bb.3:                                # %next.103
                                        #   in Loop: Header=BB2_1 Depth=1
    mv	s8, a0
    li	a2, 8
    mv	a0, s1
    li	a1, 0
    mv	a3, s0
    call	asmx_elf_word
    mv	s9, a0
    li	a1, 8
    li	a2, 8
    mv	a0, s1
    mv	a3, s0
    call	asmx_elf_word
    mv	s10, a0
    li	a1, 1
    mv	a0, s9
    mv	a2, s10
    mv	a3, s8
    li	s9, 1
    call	fwrite
    mv	s11, a0
    mv	a0, s8
    call	fclose
    bnez	a0, .LBB2_8
# %bb.4:                                # %next.103
                                        #   in Loop: Header=BB2_1 Depth=1
    bne	s10, s11, .LBB2_8
# %bb.5:                                # %next.140
                                        #   in Loop: Header=BB2_1 Depth=1
    mv	a0, s5
    call	strlen
    addi	s1, s1, 16
    add	a0, a0, s5
    addi	s5, a0, 1
    addi	s6, s6, -1
    addi	s3, s3, 1024
    j	.LBB2_1
.LBB2_6:
    li	s9, 0
    j	.LBB2_8
.LBB2_7:
    li	s9, 1
.LBB2_8:                                # %common.ret
    mv	a0, s9
    ld	ra, 168(sp)                     # 8-byte Folded Reload
    ld	s0, 160(sp)                     # 8-byte Folded Reload
    ld	s1, 152(sp)                     # 8-byte Folded Reload
    ld	s2, 144(sp)                     # 8-byte Folded Reload
    ld	s3, 136(sp)                     # 8-byte Folded Reload
    ld	s4, 128(sp)                     # 8-byte Folded Reload
    ld	s5, 120(sp)                     # 8-byte Folded Reload
    ld	s6, 112(sp)                     # 8-byte Folded Reload
    ld	s7, 104(sp)                     # 8-byte Folded Reload
    ld	s8, 96(sp)                      # 8-byte Folded Reload
    ld	s9, 88(sp)                      # 8-byte Folded Reload
    ld	s10, 80(sp)                     # 8-byte Folded Reload
    ld	s11, 72(sp)                     # 8-byte Folded Reload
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
    addi	sp, sp, 176
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	sdk_emit_files, .Lfunc_end2-sdk_emit_files
    .cfi_endproc
                                        # -- End function
    .globl	sdk_compile                     # -- Begin function sdk_compile
    .p2align	1
    .type	sdk_compile,@function
sdk_compile:                            # @sdk_compile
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
    mv	s1, a5
    mv	s2, a4
    mv	s0, a3
    mv	s5, a2
    mv	s3, a1
    mv	s7, a0
    lbu	a0, 17(a0)
    lbu	a1, 18(s7)
    lbu	a2, 19(s7)
    lbu	a3, 16(s7)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 20(s7)
    lbu	a5, 21(s7)
    lbu	a6, 22(s7)
    lbu	a7, 23(s7)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 9(s7)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 8(s7)
    lbu	a5, 10(s7)
    lbu	a6, 11(s7)
    slli	a1, a1, 8
    lbu	a7, 12(s7)
    lbu	t0, 13(s7)
    lbu	t1, 14(s7)
    lbu	t2, 15(s7)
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
    or	s6, a4, a1
    mv	a0, s0
    mv	a1, s4
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(sdk_no_config)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(sdk_target)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    mv	a1, s6
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(sdk_base_flags)
    ld	s6, %pcrel_lo(.Lpcrel_hi8)(a1)
    mv	s8, a0
.LBB3_1:                                # %next.7.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s8
    mv	a1, s6
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    mv	s8, a0
    mv	a0, s6
    call	strlen
    add	a0, a0, s6
    lbu	a1, 1(a0)
    addi	s6, a0, 1
    bnez	a1, .LBB3_1
# %bb.2:                                # %sdk_append_flags.exit
    lbu	a0, 41(s7)
    lbu	a1, 40(s7)
    lbu	a2, 45(s7)
    lbu	a3, 46(s7)
    lbu	a4, 47(s7)
    lbu	a5, 44(s7)
    lbu	a6, 42(s7)
    lbu	a7, 43(s7)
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
    beqz	a0, .LBB3_5
# %bb.3:                                # %next.216
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(sdk_sysroot)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    call	asmx_prefix_option
    beqz	a0, .LBB3_10
# %bb.4:                                # %next.224
    mv	s6, a0
    mv	a0, s8
    mv	a1, s6
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    mv	s8, a0
    j	.LBB3_6
.LBB3_5:
    li	s6, 0
.LBB3_6:                                # %bb.abi
    lbu	a0, 104(s7)
    li	a1, 1
    beq	a0, a1, .LBB3_12
# %bb.7:                                # %bb.abi
    li	a1, 3
    beq	a0, a1, .LBB3_11
# %bb.8:                                # %bb.abi
    li	a1, 2
    bne	a0, a1, .LBB3_14
# %bb.9:                                # %bb.mips
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(sdk_mips)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    j	.LBB3_13
.LBB3_10:
    li	s0, 1
    j	.LBB3_24
.LBB3_11:                               # %bb.thumb
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(sdk_thumb)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    j	.LBB3_13
.LBB3_12:
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(sdk_power)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB3_13:                               # %bb.append_abi
    mv	a0, s8
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    mv	s8, a0
.LBB3_14:                               # %bb.defines
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(sdk_defines)
    ld	s9, %pcrel_lo(.Lpcrel_hi13)(a0)
    addi	s7, s0, 448
    srli	s5, s5, 13
    li	s10, 13
    j	.LBB3_16
.LBB3_15:                               # %bb.advance
                                        #   in Loop: Header=BB3_16 Depth=1
    mv	a0, s9
    call	strlen
    addi	s10, s10, -1
    add	a0, a0, s9
    addi	s9, a0, 1
    srli	s5, s5, 1
    beqz	s10, .LBB3_18
.LBB3_16:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    andi	a0, s5, 1
    beqz	a0, .LBB3_15
# %bb.17:                               # %next.259
                                        #   in Loop: Header=BB3_16 Depth=1
    mv	a0, s8
    mv	a1, s9
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    mv	s8, a0
    j	.LBB3_15
.LBB3_18:                               # %bb.compile
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(sdk_output)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    mv	a0, s8
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    addi	a1, s3, 2047
    addi	a1, a1, 1025
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
    li	a1, 0
    mv	a2, s2
    mv	a3, s1
    call	append_host_pointer
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(sdk_quiet)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    call	getenv
    beqz	a0, .LBB3_21
# %bb.19:                               # %next.37.i
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(sdk_null)
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(sdk_write)
    ld	a0, %pcrel_lo(.Lpcrel_hi16)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    call	fopen
    beqz	a0, .LBB3_22
# %bb.20:                               # %bb.run.i
    mv	s1, a0
    mv	a0, s4
    mv	a1, s0
    li	a2, 0
    li	a3, 0
    mv	a4, s1
    mv	a5, s7
    call	asmx_host_process
    mv	s0, a0
    mv	a0, s1
    call	fclose
    j	.LBB3_23
.LBB3_21:                               # %bb.run.thread.i
    mv	a0, s4
    mv	a1, s0
    li	a2, 0
    li	a3, 0
    li	a4, 0
    mv	a5, s7
    call	asmx_host_process
    mv	s0, a0
    j	.LBB3_23
.LBB3_22:
    li	s0, 1
.LBB3_23:                               # %sdk_run.exit
    mv	a0, s6
    call	free
.LBB3_24:                               # %common.ret
    mv	a0, s0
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
.Lfunc_end3:
    .size	sdk_compile, .Lfunc_end3-sdk_compile
    .cfi_endproc
                                        # -- End function
    .globl	sdk_validate_imports            # -- Begin function sdk_validate_imports
    .p2align	1
    .type	sdk_validate_imports,@function
sdk_validate_imports:                   # @sdk_validate_imports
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
    mv	s1, a2
    mv	s2, a1
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(sdk_read)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    call	fopen
    beqz	a0, .LBB4_12
# %bb.1:                                # %bb.next.preheader
    mv	s0, a0
    lui	a1, 2
    mv	a0, s1
    mv	a2, s0
    call	fgets
    beqz	a0, .LBB4_10
# %bb.2:                                # %next.351.preheader
    mv	s6, a0
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(sdk_external)
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(sdk_symbol_end)
.Lpcrel_hi21:
    auipc	a2, %got_pcrel_hi(sdk_declare)
    ld	s3, %pcrel_lo(.Lpcrel_hi19)(a0)
    ld	s4, %pcrel_lo(.Lpcrel_hi20)(a1)
    ld	s5, %pcrel_lo(.Lpcrel_hi21)(a2)
    li	s7, 64
    j	.LBB4_5
.LBB4_3:                                # %bb.declaration
                                        #   in Loop: Header=BB4_5 Depth=1
    li	a2, 8
    mv	a0, s6
    mv	a1, s5
    call	strncmp
    beqz	a0, .LBB4_7
.LBB4_4:                                # %bb.next.backedge
                                        #   in Loop: Header=BB4_5 Depth=1
    lui	a1, 2
    mv	a0, s1
    mv	a2, s0
    call	fgets
    mv	s6, a0
    beqz	a0, .LBB4_10
.LBB4_5:                                # %next.351
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s6)
    bne	a0, s7, .LBB4_3
# %bb.6:                                # %next.357
                                        #   in Loop: Header=BB4_5 Depth=1
    mv	a0, s6
    mv	a1, s3
    call	strstr
    beqz	a0, .LBB4_4
.LBB4_7:                                # %bb.name
                                        #   in Loop: Header=BB4_5 Depth=1
    li	a1, 64
    mv	a0, s6
    call	strchr
    beqz	a0, .LBB4_4
# %bb.8:                                # %next.380
                                        #   in Loop: Header=BB4_5 Depth=1
    addi	s6, a0, 1
    mv	a0, s6
    mv	a1, s4
    call	strcspn
    add	a0, a0, s6
    sb	zero, 0(a0)
    mv	a0, s6
    mv	a1, s2
    call	asmx_symbols_find
    beqz	a0, .LBB4_4
# %bb.9:
    li	s1, 1
    j	.LBB4_11
.LBB4_10:                               # %bb.eof
    mv	a0, s0
    call	ferror
    slli	a0, a0, 32
    srli	s1, a0, 32
.LBB4_11:                               # %bb.close
    mv	a0, s0
    call	fclose
    slli	a0, a0, 32
    srli	a0, a0, 32
    or	a0, a0, s1
    j	.LBB4_13
.LBB4_12:
    li	a0, 1
.LBB4_13:                               # %common.ret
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
.Lfunc_end4:
    .size	sdk_validate_imports, .Lfunc_end4-sdk_validate_imports
    .cfi_endproc
                                        # -- End function
    .globl	asmx_link_sdk                   # -- Begin function asmx_link_sdk
    .p2align	1
    .type	asmx_link_sdk,@function
asmx_link_sdk:                          # @asmx_link_sdk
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
    .cfi_remember_state
    mv	s10, a7
    mv	s6, a6
    mv	s1, a5
    mv	s2, a4
    mv	s7, a3
    mv	s3, a2
    mv	s8, a1
    mv	s5, a0
    lui	s0, 1
    addi	s9, s0, 32
    add	s9, s9, a5
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(sdk_folder_template)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, a5
    mv	a2, s9
    li	a3, 0
    call	asmx_render
    mv	a0, s1
    call	mkdtemp
    beqz	a0, .LBB5_7
# %bb.1:                                # %next.440
    mv	s4, a0
    sd	s8, 32(sp)                      # 8-byte Folded Spill
    sd	s7, 40(sp)                      # 8-byte Folded Spill
    sd	s6, 48(sp)                      # 8-byte Folded Spill
    sd	s5, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    addi	s8, s1, 32
    addi	a0, s9, 448
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    addi	a0, s0, -2016
    sb	zero, 32(s1)
    sb	zero, 1056(s1)
    add	a1, s1, a0
    sd	s1, 64(sp)                      # 8-byte Folded Spill
    addi	a0, s1, 2047
    sb	zero, 33(a0)
    addi	a0, a1, 1024
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    sd	a1, 72(sp)                      # 8-byte Folded Spill
    sb	zero, 1024(a1)
    srli	a0, s4, 8
    sd	a0, 128(sp)                     # 8-byte Folded Spill
    srli	a0, s4, 16
    sd	a0, 120(sp)                     # 8-byte Folded Spill
    srli	a0, s4, 24
    sd	a0, 112(sp)                     # 8-byte Folded Spill
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(sdk_names)
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(sdk_path)
    ld	s6, %pcrel_lo(.Lpcrel_hi23)(a0)
    ld	a0, %pcrel_lo(.Lpcrel_hi24)(a1)
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    srli	a0, s4, 32
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 40
    sd	a0, 88(sp)                      # 8-byte Folded Spill
    srli	s1, s4, 48
    srli	s3, s4, 56
    li	s7, 3
    sd	s8, 80(sp)                      # 8-byte Folded Spill
.LBB5_2:                                # %bb.file.i
                                        # =>This Inner Loop Header: Depth=1
    sb	s4, 8(s9)
    ld	a0, 128(sp)                     # 8-byte Folded Reload
    sb	a0, 9(s9)
    ld	a0, 120(sp)                     # 8-byte Folded Reload
    sb	a0, 10(s9)
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    sb	a0, 11(s9)
    ld	a0, 96(sp)                      # 8-byte Folded Reload
    sb	a0, 12(s9)
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    sb	a0, 13(s9)
    sb	s1, 14(s9)
    sb	s3, 15(s9)
    mv	a0, s8
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    mv	a2, s9
    mv	a3, s6
    call	asmx_render
    beqz	s7, .LBB5_8
# %bb.3:                                # %next.95.i
                                        #   in Loop: Header=BB5_2 Depth=1
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(sdk_write)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s8
    call	fopen
    beqz	a0, .LBB5_11
# %bb.4:                                # %next.103.i
                                        #   in Loop: Header=BB5_2 Depth=1
    mv	s11, a0
    li	a2, 8
    mv	a0, s2
    li	a1, 0
    mv	a3, s10
    call	asmx_elf_word
    mv	s5, a0
    li	a1, 8
    li	a2, 8
    mv	a0, s2
    mv	s0, s10
    mv	a3, s10
    call	asmx_elf_word
    mv	s10, a0
    li	a1, 1
    mv	a0, s5
    mv	a2, s10
    mv	a3, s11
    call	fwrite
    mv	s5, a0
    mv	a0, s11
    call	fclose
    li	s11, 0
    bnez	a0, .LBB5_12
# %bb.5:                                # %next.103.i
                                        #   in Loop: Header=BB5_2 Depth=1
    bne	s10, s5, .LBB5_12
# %bb.6:                                # %next.140.i
                                        #   in Loop: Header=BB5_2 Depth=1
    mv	a0, s6
    call	strlen
    addi	s2, s2, 16
    add	a0, a0, s6
    addi	s6, a0, 1
    addi	s7, s7, -1
    addi	s8, s8, 1024
    mv	s10, s0
    j	.LBB5_2
.LBB5_7:
    li	s11, 0
    j	.LBB5_21
.LBB5_8:                                # %next.461
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    ld	a2, 40(sp)                      # 8-byte Folded Reload
    mv	a3, s9
    ld	s1, 48(sp)                      # 8-byte Folded Reload
    mv	a4, s1
    mv	a5, s10
    call	sdk_compile
    bnez	a0, .LBB5_11
# %bb.9:                                # %next.476
    ld	s8, 24(sp)                      # 8-byte Folded Reload
    addi	a1, s8, 104
    ld	s0, 72(sp)                      # 8-byte Folded Reload
    addi	a0, s0, 1024
    addi	a2, s9, 456
    call	sdk_validate_imports
    bnez	a0, .LBB5_11
# %bb.10:                               # %next.489
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    mv	a0, s6
    li	a1, 0
    li	a2, 0
    call	fseek
    beqz	a0, .LBB5_22
.LBB5_11:                               # %bb.cleanup
    li	s11, 0
.LBB5_12:                               # %bb.cleanup
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    lbu	a1, 0(a0)
    beqz	a1, .LBB5_14
# %bb.13:                               # %next.590
    call	unlink
.LBB5_14:                               # %bb.next_path
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    lbu	a0, 1056(a1)
    ld	s0, 72(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB5_16
# %bb.15:                               # %next.590.1
    addi	a0, a1, 1056
    call	unlink
.LBB5_16:                               # %bb.next_path.1
    lbu	a0, 0(s0)
    beqz	a0, .LBB5_18
# %bb.17:                               # %next.590.2
    mv	a0, s0
    call	unlink
.LBB5_18:                               # %bb.next_path.2
    lbu	a0, 1024(s0)
    beqz	a0, .LBB5_20
# %bb.19:                               # %next.590.3
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    call	unlink
.LBB5_20:                               # %bb.next_path.3
    mv	a0, s4
    call	rmdir
.LBB5_21:                               # %common.ret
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
.LBB5_22:                               # %next.496
    .cfi_restore_state
    call	tmpfile
    beqz	a0, .LBB5_11
# %bb.23:                               # %next.499
    mv	s11, a0
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(sdk_link_command)
    ld	s2, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s9
    mv	a1, s2
    mv	a2, s1
    mv	a3, s10
    call	append_host_pointer
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(sdk_link_flags)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    mv	a2, s1
    mv	a3, s10
    call	sdk_append_flags
    addi	a1, s0, 1024
    mv	a2, s1
    mv	a3, s10
    call	append_host_pointer
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(sdk_output)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s1
    mv	a3, s10
    call	append_host_pointer
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(sdk_stdio)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    mv	a2, s1
    mv	a3, s10
    call	append_host_pointer
    li	a1, 0
    mv	a2, s1
    mv	a3, s10
    call	append_host_pointer
    mv	a0, s2
    mv	a1, s9
    mv	a2, s6
    mv	a3, s11
    ld	a4, 8(sp)                       # 8-byte Folded Reload
    call	sdk_run
    beqz	a0, .LBB5_25
# %bb.24:                               # %bb.close_output
    mv	a0, s11
    call	fclose
    j	.LBB5_11
.LBB5_25:                               # %next.569
    srli	s0, s11, 8
    srli	s1, s11, 16
    srli	s2, s11, 24
    srli	s3, s11, 32
    srli	s7, s11, 40
    srli	s5, s11, 48
    mv	a0, s6
    srli	s6, s11, 56
    call	fclose
    sb	s3, 4(s8)
    sb	s7, 5(s8)
    sb	s5, 6(s8)
    sb	s6, 7(s8)
    sb	s11, 0(s8)
    sb	s0, 1(s8)
    sb	s1, 2(s8)
    sb	s2, 3(s8)
    j	.LBB5_12
.Lfunc_end5:
    .size	asmx_link_sdk, .Lfunc_end5-asmx_link_sdk
    .cfi_endproc
                                        # -- End function
    .type	sdk_folder_template,@object     # @sdk_folder_template
    .section	.rodata,"a",@progbits
    .globl	sdk_folder_template
sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"
    .size	sdk_folder_template, 21

    .type	sdk_path,@object                # @sdk_path
    .globl	sdk_path
sdk_path:
    .asciz	"#b/#s"
    .size	sdk_path, 6

    .type	sdk_names,@object               # @sdk_names
    .globl	sdk_names
sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"
    .size	sdk_names, 48

    .type	sdk_base_flags,@object          # @sdk_base_flags
    .globl	sdk_base_flags
sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"
    .size	sdk_base_flags, 75

    .type	sdk_defines,@object             # @sdk_defines
    .globl	sdk_defines
sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"
    .size	sdk_defines, 255

    .type	sdk_no_config,@object           # @sdk_no_config
    .globl	sdk_no_config
sdk_no_config:
    .asciz	"--no-default-config"
    .size	sdk_no_config, 20

    .type	sdk_target,@object              # @sdk_target
    .globl	sdk_target
sdk_target:
    .asciz	"-target"
    .size	sdk_target, 8

    .type	sdk_output,@object              # @sdk_output
    .globl	sdk_output
sdk_output:
    .asciz	"-o"
    .size	sdk_output, 3

    .type	sdk_mips,@object                # @sdk_mips
    .globl	sdk_mips
sdk_mips:
    .asciz	"-mabi=64"
    .size	sdk_mips, 9

    .type	sdk_power,@object               # @sdk_power
    .globl	sdk_power
sdk_power:
    .asciz	"-mabi=elfv2"
    .size	sdk_power, 12

    .type	sdk_thumb,@object               # @sdk_thumb
    .globl	sdk_thumb
sdk_thumb:
    .asciz	"-mthumb"
    .size	sdk_thumb, 8

    .type	sdk_sysroot,@object             # @sdk_sysroot
    .globl	sdk_sysroot
sdk_sysroot:
    .asciz	"--sysroot="
    .size	sdk_sysroot, 11

    .type	sdk_link_command,@object        # @sdk_link_command
    .globl	sdk_link_command
sdk_link_command:
    .asciz	"llvm-link"
    .size	sdk_link_command, 10

    .type	sdk_link_flags,@object          # @sdk_link_flags
    .globl	sdk_link_flags
sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"
    .size	sdk_link_flags, 20

    .type	sdk_stdio,@object               # @sdk_stdio
    .globl	sdk_stdio
sdk_stdio:
    .asciz	"-"
    .size	sdk_stdio, 2

    .type	sdk_read,@object                # @sdk_read
    .globl	sdk_read
sdk_read:
    .asciz	"r"
    .size	sdk_read, 2

    .type	sdk_write,@object               # @sdk_write
    .globl	sdk_write
sdk_write:
    .asciz	"wb"
    .size	sdk_write, 3

    .type	sdk_quiet,@object               # @sdk_quiet
    .globl	sdk_quiet
sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	sdk_quiet, 24

    .type	sdk_null,@object                # @sdk_null
    .globl	sdk_null
sdk_null:
    .asciz	"/dev/null"
    .size	sdk_null, 10

    .type	sdk_external,@object            # @sdk_external
    .globl	sdk_external
sdk_external:
    .asciz	" external "
    .size	sdk_external, 11

    .type	sdk_declare,@object             # @sdk_declare
    .globl	sdk_declare
sdk_declare:
    .asciz	"declare "
    .size	sdk_declare, 9

    .type	sdk_symbol_end,@object          # @sdk_symbol_end
    .globl	sdk_symbol_end
sdk_symbol_end:
    .asciz	" ()=,"
    .size	sdk_symbol_end, 6

    .section	".note.GNU-stack","",@progbits
