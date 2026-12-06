    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_host_replace               # -- Begin function asmx_host_replace
    .p2align	1
    .type	asmx_host_replace,@function
asmx_host_replace:                      # @asmx_host_replace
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
    mv	s0, a1
    mv	s1, a0
    mv	a0, a2
    call	fileno
    li	a1, 0
    call	dup2
    li	a1, -1
    beq	a0, a1, .LBB0_2
# %bb.1:                                # %next.14
    mv	a0, s1
    mv	a1, s0
    call	execvp
.LBB0_2:                                # %bb.error
    li	a0, 1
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
    .size	asmx_host_replace, .Lfunc_end0-asmx_host_replace
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_process               # -- Begin function asmx_host_process
    .p2align	1
    .type	asmx_host_process,@function
asmx_host_process:                      # @asmx_host_process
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
    mv	s3, a5
    mv	s2, a4
    mv	s5, a3
    mv	s6, a2
    mv	s0, a1
    mv	s1, a0
    li	a0, 1
    call	htonl
    mv	s7, a0
    call	fork
    mv	s4, a0
    li	a0, -1
    beq	s4, a0, .LBB1_14
# %bb.1:                                # %entry
    bnez	s4, .LBB1_10
# %bb.2:                                # %bb.redirect_input
    beqz	s6, .LBB1_4
# %bb.3:                                # %next.72
    mv	a0, s6
    call	fileno
    li	a1, 0
    call	dup2
    li	a1, -1
    beq	a0, a1, .LBB1_9
.LBB1_4:                                # %bb.redirect_output
    beqz	s5, .LBB1_6
# %bb.5:                                # %next.85
    mv	a0, s5
    call	fileno
    li	a1, 1
    call	dup2
    li	a1, -1
    beq	a0, a1, .LBB1_9
.LBB1_6:                                # %bb.redirect_errors
    beqz	s2, .LBB1_8
# %bb.7:                                # %next.98
    mv	a0, s2
    call	fileno
    li	a1, 2
    call	dup2
    li	a1, -1
    beq	a0, a1, .LBB1_9
.LBB1_8:                                # %bb.execute
    mv	a0, s1
    mv	a1, s0
    call	execvp
.LBB1_9:                                # %bb.child_error
    li	a0, 1
    call	_exit
    j	.LBB1_13
.LBB1_10:                               # %bb.wait.preheader
    addi	s7, s7, -1
    seqz	s0, s7
    li	s1, 4
.LBB1_11:                               # %bb.wait
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    mv	a1, s3
    li	a2, 0
    call	waitpid
    beq	a0, s4, .LBB1_15
# %bb.12:                               # %next.48
                                        #   in Loop: Header=BB1_11 Depth=1
    call	__errno_location
    li	a2, 4
    li	a1, 0
    mv	a3, s0
    call	asmx_elf_word
    beq	a0, s1, .LBB1_11
.LBB1_13:
    li	s4, -1
.LBB1_14:                               # %common.ret
    mv	a0, s4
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
.LBB1_15:                               # %bb.result
    .cfi_restore_state
    li	a2, 4
    mv	a0, s3
    li	a1, 0
    mv	a3, s0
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
    tail	asmx_elf_word
.Lfunc_end1:
    .size	asmx_host_process, .Lfunc_end1-asmx_host_process
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
