    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_prefix_option              # -- Begin function asmx_prefix_option
    .p2align	1
    .type	asmx_prefix_option,@function
asmx_prefix_option:                     # @asmx_prefix_option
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
    mv	s1, a1
    mv	s0, a0
    mv	a0, a1
    call	strlen
    mv	s2, a0
    mv	a0, s0
    call	strlen
    addi	s3, a0, 1
    add	a0, s3, s2
    bgeu	a0, s3, .LBB0_2
# %bb.1:
    li	a0, 0
    j	.LBB0_4
.LBB0_2:                                # %next.17
    call	malloc
    beqz	a0, .LBB0_4
# %bb.3:                                # %next.22
    mv	s4, a0
    mv	a1, s1
    mv	a2, s2
    call	memcpy
    add	a0, s4, s2
    mv	a1, s0
    mv	a2, s3
    call	memcpy
    mv	a0, s4
.LBB0_4:                                # %common.ret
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
    .size	asmx_prefix_option, .Lfunc_end0-asmx_prefix_option
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_arch_flag             # -- Begin function asmx_host_arch_flag
    .p2align	1
    .type	asmx_host_arch_flag,@function
asmx_host_arch_flag:                    # @asmx_host_arch_flag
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
    beqz	a1, .LBB1_2
# %bb.1:                                # %entry
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(host_mcpu_prefix)
    ld	s1, %pcrel_lo(.Lpcrel_hi1)(a0)
    j	.LBB1_3
.LBB1_2:
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(host_march_prefix)
    ld	s1, %pcrel_lo(.Lpcrel_hi0)(a0)
.LBB1_3:                                # %entry
    mv	a0, s1
    call	strlen
    mv	s2, a0
    mv	a0, s0
    call	strlen
    addi	s3, a0, 1
    add	a0, s3, s2
    bgeu	a0, s3, .LBB1_5
# %bb.4:
    li	a0, 0
    j	.LBB1_7
.LBB1_5:                                # %next.17.i
    call	malloc
    beqz	a0, .LBB1_7
# %bb.6:                                # %next.22.i
    mv	s4, a0
    mv	a1, s1
    mv	a2, s2
    call	memcpy
    add	a0, s4, s2
    mv	a1, s0
    mv	a2, s3
    call	memcpy
    mv	a0, s4
.LBB1_7:                                # %asmx_prefix_option.exit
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
.Lfunc_end1:
    .size	asmx_host_arch_flag, .Lfunc_end1-asmx_host_arch_flag
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_stat_paths            # -- Begin function asmx_host_stat_paths
    .p2align	1
    .type	asmx_host_stat_paths,@function
asmx_host_stat_paths:                   # @asmx_host_stat_paths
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
    mv	s3, a3
    mv	s0, a2
    mv	s6, a1
    mv	a1, a2
    call	stat
    beqz	a0, .LBB2_2
# %bb.1:
    li	a0, -1
    j	.LBB2_6
.LBB2_2:                                # %next.68
    lbu	s4, 0(s3)
    lbu	s5, 1(s3)
    lbu	s1, 2(s3)
    lbu	s2, 3(s3)
    lbu	s3, 4(s3)
    mv	a0, s0
    mv	a1, s4
    mv	a2, s5
    mv	a3, s3
    call	asmx_elf_word
    mv	s8, a0
    mv	a0, s0
    mv	a1, s1
    mv	a2, s2
    mv	a3, s3
    call	asmx_elf_word
    mv	s7, a0
    mv	a0, s6
    mv	a1, s0
    call	stat
    bnez	a0, .LBB2_5
# %bb.3:                                # %next.103
    mv	a0, s0
    mv	a1, s4
    mv	a2, s5
    mv	a3, s3
    call	asmx_elf_word
    bne	a0, s8, .LBB2_5
# %bb.4:                                # %next.117
    mv	a0, s0
    mv	a1, s1
    mv	a2, s2
    mv	a3, s3
    call	asmx_elf_word
    xor	a0, s7, a0
    seqz	a0, a0
    j	.LBB2_6
.LBB2_5:
    li	a0, 0
.LBB2_6:                                # %common.ret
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
.Lfunc_end2:
    .size	asmx_host_stat_paths, .Lfunc_end2-asmx_host_stat_paths
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_copy_stream           # -- Begin function asmx_host_copy_stream
    .p2align	1
    .type	asmx_host_copy_stream,@function
asmx_host_copy_stream:                  # @asmx_host_copy_stream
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
    mv	s1, a2
    mv	s3, a1
    mv	s2, a0
.LBB3_1:                                # %bb.read
                                        # =>This Inner Loop Header: Depth=1
    li	a1, 1
    mv	a0, s1
    mv	a2, s0
    mv	a3, s2
    call	fread
    beqz	a0, .LBB3_4
# %bb.2:                                # %next.147
                                        #   in Loop: Header=BB3_1 Depth=1
    mv	s4, a0
    li	a1, 1
    mv	a0, s1
    mv	a2, s4
    mv	a3, s3
    call	fwrite
    beq	a0, s4, .LBB3_1
# %bb.3:                                # %common.ret
    li	a0, 1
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
.LBB3_4:                                # %bb.finished
    .cfi_restore_state
    mv	a0, s2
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
    tail	ferror
.Lfunc_end3:
    .size	asmx_host_copy_stream, .Lfunc_end3-asmx_host_copy_stream
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_snapshot              # -- Begin function asmx_host_snapshot
    .p2align	1
    .type	asmx_host_snapshot,@function
asmx_host_snapshot:                     # @asmx_host_snapshot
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
    mv	s2, a2
    mv	s3, a1
    mv	s1, a0
    call	tmpfile
    beqz	a0, .LBB4_7
# %bb.1:                                # %next.172
    mv	s0, a0
.LBB4_2:                                # %bb.read.i
                                        # =>This Inner Loop Header: Depth=1
    li	a1, 1
    mv	a0, s3
    mv	a2, s2
    mv	a3, s1
    call	fread
    beqz	a0, .LBB4_4
# %bb.3:                                # %next.147.i
                                        #   in Loop: Header=BB4_2 Depth=1
    mv	s4, a0
    li	a1, 1
    mv	a0, s3
    mv	a2, s4
    mv	a3, s0
    call	fwrite
    beq	a0, s4, .LBB4_2
    j	.LBB4_6
.LBB4_4:                                # %asmx_host_copy_stream.exit
    mv	a0, s1
    call	ferror
    bnez	a0, .LBB4_6
# %bb.5:                                # %next.183
    mv	a0, s0
    li	a1, 0
    li	a2, 0
    call	fseek
    beqz	a0, .LBB4_8
.LBB4_6:                                # %bb.close_output
    mv	a0, s0
    call	fclose
.LBB4_7:                                # %common.ret
    li	s0, 0
.LBB4_8:                                # %common.ret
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
.Lfunc_end4:
    .size	asmx_host_snapshot, .Lfunc_end4-asmx_host_snapshot
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_validate_object       # -- Begin function asmx_host_validate_object
    .p2align	1
    .type	asmx_host_validate_object,@function
asmx_host_validate_object:              # @asmx_host_validate_object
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
    mv	s1, a4
    mv	s0, a3
    mv	s2, a2
    mv	s4, a1
    mv	s7, a0
    li	a2, 2
    li	a1, 0
    call	fseek
    li	s3, 1
    bnez	a0, .LBB5_8
# %bb.1:                                # %next.208
    mv	a0, s7
    call	ftell
    mv	s5, a0
    li	a0, 64
    blt	s5, a0, .LBB5_8
# %bb.2:                                # %next.215
    mv	a0, s7
    li	a1, 0
    li	a2, 0
    call	fseek
    bnez	a0, .LBB5_8
# %bb.3:                                # %next.222
    mv	a0, s5
    call	malloc
    beqz	a0, .LBB5_8
# %bb.4:                                # %next.227
    mv	s6, a0
    li	a1, 1
    mv	a2, s5
    mv	a3, s7
    li	s3, 1
    call	fread
    bne	a0, s5, .LBB5_7
# %bb.5:                                # %next.240
    mv	a0, s6
    mv	a1, s5
    mv	a2, s4
    mv	a3, s2
    mv	a4, s0
    call	asmx_validate_native_elf
    beqz	a0, .LBB5_7
# %bb.6:                                # %next.253
    mv	a0, s6
    mv	a1, s5
    mv	a2, s2
    mv	a3, s1
    mv	a4, s0
    call	asmx_emit_native_elf_data
    mv	s3, a0
.LBB5_7:                                # %bb.release
    mv	a0, s6
    call	free
.LBB5_8:                                # %common.ret
    sext.w	a0, s3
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
.Lfunc_end5:
    .size	asmx_host_validate_object, .Lfunc_end5-asmx_host_validate_object
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_tokenize              # -- Begin function asmx_host_tokenize
    .p2align	1
    .type	asmx_host_tokenize,@function
asmx_host_tokenize:                     # @asmx_host_tokenize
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
    mv	s3, a4
    mv	s4, a3
    mv	s6, a2
    mv	s2, a1
    mv	s5, a0
    addi	s7, a1, 8
    addi	s0, a1, 800
    addi	a0, a3, -4
    seqz	a0, a0
    li	a1, -1
    addi	a0, a0, -1
    srli	a1, a1, 32
    or	s9, a0, a1
    lui	s10, 2
    addi	s1, s2, 992
    add	s10, s10, s2
.LBB6_1:                                # %bb.read
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s7
    mv	a2, s5
    call	getline
    beq	s9, a0, .LBB6_7
# %bb.2:                                # %next.296
                                        #   in Loop: Header=BB6_1 Depth=1
    mv	s8, a0
    srli	a0, a0, 8
    srli	a1, s8, 16
    srli	a2, s8, 24
    lbu	a3, 992(s10)
    lbu	a4, 993(s10)
    lbu	a5, 994(s10)
    lbu	a6, 995(s10)
    lbu	a7, 996(s10)
    lbu	t0, 997(s10)
    lbu	t1, 998(s10)
    lbu	t2, 999(s10)
    srli	t3, s8, 32
    slli	a4, a4, 8
    or	a3, a3, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a4, t0, a7
    or	a7, t2, t1
    or	a5, a6, a5
    or	a4, a7, a4
    or	a3, a3, a5
    slli	a4, a4, 32
    srli	a5, s8, 40
    or	a3, a3, a4
    srli	a4, s8, 48
    addi	a3, a3, 1
    srli	a6, s8, 56
    srli	a7, a3, 16
    srli	t0, a3, 32
    srli	t1, a3, 8
    srli	t2, a3, 24
    srli	t4, a3, 40
    srli	t5, a3, 56
    srli	t6, a3, 48
    sb	t0, 996(s10)
    sb	t4, 997(s10)
    sb	t6, 998(s10)
    sb	t5, 999(s10)
    sb	a3, 992(s10)
    sb	t1, 993(s10)
    sb	a7, 994(s10)
    sb	t2, 995(s10)
    sb	t3, 20(s2)
    sb	a5, 21(s2)
    sb	a4, 22(s2)
    sb	a6, 23(s2)
    sb	s8, 16(s2)
    sb	a0, 17(s2)
    sb	a1, 18(s2)
    sb	a2, 19(s2)
    mv	a0, s2
    li	a1, 0
    mv	a2, s4
    mv	a3, s3
    call	asmx_elf_word
    mv	a1, s8
    mv	a2, s1
    mv	a3, s0
    mv	a4, s6
    call	asmx_scan_mode
    beqz	a0, .LBB6_1
# %bb.3:                                # %next.296
    li	a1, -1
    beq	a0, a1, .LBB6_8
# %bb.4:                                # %next.331
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 796(s2)
    sb	a5, 797(s2)
    sb	a6, 798(s2)
    sb	a7, 799(s2)
    sb	a0, 792(s2)
    sb	a1, 793(s2)
    sb	a2, 794(s2)
    sb	a3, 795(s2)
    addi	s2, s2, 24
.LBB6_5:                                # %bb.resolve
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 1(s0)
    lbu	a2, 0(s0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    srli	a1, a1, 48
    add	a1, a1, s1
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 4(s2)
    sb	a6, 5(s2)
    sb	a7, 6(s2)
    sb	t0, 7(s2)
    sb	a1, 0(s2)
    sb	a2, 1(s2)
    sb	a3, 2(s2)
    sb	a4, 3(s2)
    addi	a0, a0, -1
    addi	s2, s2, 8
    addi	s0, s0, 2
    bnez	a0, .LBB6_5
# %bb.6:
    li	a0, 1
    j	.LBB6_9
.LBB6_7:                                # %bb.eof
    mv	a0, s5
    call	ferror
    beqz	a0, .LBB6_9
.LBB6_8:                                # %bb.error
    li	a0, -1
.LBB6_9:                                # %common.ret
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
.Lfunc_end6:
    .size	asmx_host_tokenize, .Lfunc_end6-asmx_host_tokenize
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_vector_source         # -- Begin function asmx_host_vector_source
    .p2align	1
    .type	asmx_host_vector_source,@function
asmx_host_vector_source:                # @asmx_host_vector_source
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
    mv	s1, a5
    mv	s2, a4
    mv	s3, a3
    mv	s4, a2
    mv	s5, a1
    mv	s6, a0
    call	tmpfile
    beqz	a0, .LBB7_13
# %bb.1:                                # %next.374
    mv	s0, a0
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(reserved_vector_name)
    ld	s7, %pcrel_lo(.Lpcrel_hi2)(a0)
    addi	s10, s5, 24
.LBB7_2:                                # %bb.next_line
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_5 Depth 2
    mv	a0, s6
    mv	a1, s5
    li	a2, 0
    mv	a3, s2
    mv	a4, s1
    call	asmx_host_tokenize
    li	a1, -1
    beq	a0, a1, .LBB7_12
# %bb.3:                                # %bb.next_line
                                        #   in Loop: Header=BB7_2 Depth=1
    beqz	a0, .LBB7_11
# %bb.4:                                # %next.393
                                        #   in Loop: Header=BB7_2 Depth=1
    lbu	a0, 793(s5)
    lbu	a1, 792(s5)
    lbu	a2, 797(s5)
    lbu	a3, 798(s5)
    lbu	a4, 799(s5)
    lbu	a5, 796(s5)
    lbu	a6, 794(s5)
    lbu	a7, 795(s5)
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
    seqz	s9, s11
    add	s9, s9, s11
    mv	s8, s10
.LBB7_5:                                # %bb.scan_names
                                        #   Parent Loop BB7_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a0, 1(s8)
    lbu	a1, 0(s8)
    lbu	a2, 5(s8)
    lbu	a3, 6(s8)
    lbu	a4, 7(s8)
    lbu	a5, 4(s8)
    lbu	a6, 2(s8)
    lbu	a7, 3(s8)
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
    li	a2, 7
    mv	a1, s7
    call	strncmp
    beqz	a0, .LBB7_12
# %bb.6:                                # %next.408
                                        #   in Loop: Header=BB7_5 Depth=2
    addi	s9, s9, -1
    addi	s8, s8, 8
    bnez	s9, .LBB7_5
# %bb.7:                                # %next.415
                                        #   in Loop: Header=BB7_2 Depth=1
    lbu	a0, 1(s10)
    lbu	a1, 0(s10)
    lbu	a2, 5(s10)
    lbu	a3, 6(s10)
    lbu	a4, 7(s10)
    lbu	a5, 4(s10)
    lbu	a6, 2(s10)
    lbu	a7, 3(s10)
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
    li	a1, 118
    bne	a0, a1, .LBB7_10
# %bb.8:                                # %next.423
                                        #   in Loop: Header=BB7_2 Depth=1
    mv	a0, s4
    mv	a1, s3
    mv	a2, s10
    mv	a3, s11
    call	asmx_vector_expand
    beqz	a0, .LBB7_10
# %bb.9:                                # %next.434
                                        #   in Loop: Header=BB7_2 Depth=1
    mv	a0, s4
    mv	a1, s0
    call	fputs
    li	a1, -1
    bne	a0, a1, .LBB7_2
    j	.LBB7_12
.LBB7_10:                               # %bb.copy
                                        #   in Loop: Header=BB7_2 Depth=1
    mv	a0, s5
    li	a1, 0
    mv	a2, s2
    mv	a3, s1
    call	asmx_elf_word
    lbu	a1, 17(s5)
    lbu	a2, 16(s5)
    lbu	a3, 21(s5)
    lbu	a4, 22(s5)
    lbu	a5, 23(s5)
    lbu	a6, 20(s5)
    lbu	a7, 18(s5)
    lbu	t0, 19(s5)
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
    or	s9, a2, a1
    li	a1, 1
    mv	a2, s9
    mv	a3, s0
    call	fwrite
    beq	s9, a0, .LBB7_2
    j	.LBB7_12
.LBB7_11:                               # %bb.finish
    mv	a0, s0
    li	a1, 0
    li	a2, 0
    call	fseek
    beqz	a0, .LBB7_14
.LBB7_12:                               # %bb.close_output
    mv	a0, s0
    call	fclose
.LBB7_13:                               # %common.ret
    li	s0, 0
.LBB7_14:                               # %common.ret
    mv	a0, s0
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
.Lfunc_end7:
    .size	asmx_host_vector_source, .Lfunc_end7-asmx_host_vector_source
    .cfi_endproc
                                        # -- End function
    .type	reserved_vector_name,@object    # @reserved_vector_name
    .section	.rodata,"a",@progbits
    .globl	reserved_vector_name
reserved_vector_name:
    .asciz	"__asmx_"
    .size	reserved_vector_name, 8

    .type	host_march_prefix,@object       # @host_march_prefix
    .globl	host_march_prefix
host_march_prefix:
    .asciz	"-march="
    .size	host_march_prefix, 8

    .type	host_mcpu_prefix,@object        # @host_mcpu_prefix
    .globl	host_mcpu_prefix
host_mcpu_prefix:
    .asciz	"-mcpu="
    .size	host_mcpu_prefix, 7

    .section	".note.GNU-stack","",@progbits
