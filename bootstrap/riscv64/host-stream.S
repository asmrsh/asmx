    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	stream_open                     # -- Begin function stream_open
    .p2align	1
    .type	stream_open,@function
stream_open:                            # @stream_open
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
    lui	a0, 1
    addi	a0, a0, 24
    call	malloc
    beqz	a0, .LBB0_2
# %bb.1:                                # %next.4
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    sb	s0, 0(a0)
    sb	a1, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
.LBB0_2:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	stream_open, .Lfunc_end0-stream_open
    .cfi_endproc
                                        # -- End function
    .globl	stream_own                      # -- Begin function stream_own
    .p2align	1
    .type	stream_own,@function
stream_own:                             # @stream_own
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
    call	asmx_linux_errno
    beqz	a0, .LBB1_2
.LBB1_1:                                # %common.ret
    li	a0, 0
    j	.LBB1_4
.LBB1_2:                                # %next.16
    lui	a0, 1
    addi	a0, a0, 24
    call	malloc
    beqz	a0, .LBB1_5
# %bb.3:                                # %stream_open.exit
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    sb	s0, 0(a0)
    sb	a1, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
.LBB1_4:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB1_5:                                # %next.21
    .cfi_restore_state
    li	a0, 2
    mv	a1, s0
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    j	.LBB1_1
.Lfunc_end1:
    .size	stream_own, .Lfunc_end1-stream_own
    .cfi_endproc
                                        # -- End function
    .globl	fdopen                          # -- Begin function fdopen
    .p2align	1
    .type	fdopen,@function
fdopen:                                 # @fdopen
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
    lui	a0, 1
    addi	a0, a0, 24
    call	malloc
    beqz	a0, .LBB2_2
# %bb.1:                                # %next.4.i
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    sb	s0, 0(a0)
    sb	a1, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
.LBB2_2:                                # %stream_open.exit
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	fdopen, .Lfunc_end2-fdopen
    .cfi_endproc
                                        # -- End function
    .globl	fopen                           # -- Begin function fopen
    .p2align	1
    .type	fopen,@function
fopen:                                  # @fopen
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
    .cfi_remember_state
    mv	s0, a0
    lbu	a0, 0(a1)
    li	a1, 119
    lui	s1, 128
    bne	a0, a1, .LBB3_2
# %bb.1:
    addi	s1, s1, 577
.LBB3_2:                                # %entry
    li	s2, -4
.LBB3_3:                                # %bb.again
                                        # =>This Inner Loop Header: Depth=1
    li	a0, 6
    li	a1, -100
    li	a4, 438
    mv	a2, s0
    mv	a3, s1
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s2, .LBB3_3
# %bb.4:                                # %next.62
    mv	s0, a0
    call	asmx_linux_errno
    beqz	a0, .LBB3_6
.LBB3_5:                                # %stream_own.exit
    li	a0, 0
    j	.LBB3_8
.LBB3_6:                                # %next.16.i
    lui	a0, 1
    addi	a0, a0, 24
    call	malloc
    beqz	a0, .LBB3_9
# %bb.7:                                # %stream_open.exit.i
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    sb	s0, 0(a0)
    sb	a1, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
.LBB3_8:                                # %stream_own.exit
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
.LBB3_9:                                # %next.21.i
    .cfi_restore_state
    li	a0, 2
    mv	a1, s0
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    j	.LBB3_5
.Lfunc_end3:
    .size	fopen, .Lfunc_end3-fopen
    .cfi_endproc
                                        # -- End function
    .globl	tmpfile                         # -- Begin function tmpfile
    .p2align	1
    .type	tmpfile,@function
tmpfile:                                # @tmpfile
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(stream_temp_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    li	a0, 15
    li	a2, 1
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    mv	s0, a0
    call	asmx_linux_errno
    mv	a1, a0
    li	a0, 0
    bnez	a1, .LBB4_4
# %bb.1:                                # %next.16.i
    lui	a0, 1
    addi	a0, a0, 24
    call	malloc
    beqz	a0, .LBB4_3
# %bb.2:                                # %stream_open.exit.i
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    sb	s0, 0(a0)
    sb	a1, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
    j	.LBB4_4
.LBB4_3:                                # %next.21.i
    li	a0, 2
    mv	a1, s0
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    li	a0, 0
.LBB4_4:                                # %stream_own.exit
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	tmpfile, .Lfunc_end4-tmpfile
    .cfi_endproc
                                        # -- End function
    .globl	fileno                          # -- Begin function fileno
    .p2align	1
    .type	fileno,@function
fileno:                                 # @fileno
# %bb.0:                                # %entry
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slliw	a2, a3, 16
    slliw	a0, a0, 24
    slli	a1, a1, 48
    or	a0, a0, a2
    srli	a1, a1, 48
    or	a0, a0, a1
    ret
.Lfunc_end5:
    .size	fileno, .Lfunc_end5-fileno
                                        # -- End function
    .globl	ferror                          # -- Begin function ferror
    .p2align	1
    .type	ferror,@function
ferror:                                 # @ferror
# %bb.0:                                # %entry
    lbu	a1, 5(a0)
    lbu	a2, 4(a0)
    lbu	a3, 6(a0)
    lbu	a0, 7(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slliw	a2, a3, 16
    slliw	a0, a0, 24
    slli	a1, a1, 48
    or	a0, a0, a2
    srli	a1, a1, 48
    or	a0, a0, a1
    ret
.Lfunc_end6:
    .size	ferror, .Lfunc_end6-ferror
                                        # -- End function
    .globl	fclose                          # -- Begin function fclose
    .p2align	1
    .type	fclose,@function
fclose:                                 # @fclose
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
    lbu	a0, 1(a0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	a1, a0, 32
    li	a0, 2
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    call	asmx_linux_errno
    mv	s1, a0
    mv	a0, s0
    call	free
    seqz	a0, s1
    addi	a0, a0, -1
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end7:
    .size	fclose, .Lfunc_end7-fclose
    .cfi_endproc
                                        # -- End function
    .globl	fflush                          # -- Begin function fflush
    .p2align	1
    .type	fflush,@function
fflush:                                 # @fflush
# %bb.0:                                # %entry
    li	a0, 0
    ret
.Lfunc_end8:
    .size	fflush, .Lfunc_end8-fflush
                                        # -- End function
    .globl	fseek                           # -- Begin function fseek
    .p2align	1
    .type	fseek,@function
fseek:                                  # @fseek
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	a4, a1
    mv	s0, a0
    slli	a3, a2, 32
    lbu	a0, 1(a0)
    lbu	a1, 0(s0)
    lbu	a5, 2(s0)
    lbu	a6, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a0, a0, 48
    or	a1, a6, a5
    srli	a0, a0, 48
    or	a0, a0, a1
    slli	a0, a0, 32
    li	a5, 1
    srli	a3, a3, 32
    srli	a1, a0, 32
    bne	a2, a5, .LBB9_2
# %bb.1:                                # %next.124
    lbu	a0, 9(s0)
    lbu	a2, 10(s0)
    lbu	a5, 11(s0)
    lbu	a6, 8(s0)
    lbu	a7, 13(s0)
    lbu	t0, 14(s0)
    lbu	t1, 15(s0)
    lbu	t2, 12(s0)
    slli	a0, a0, 8
    slli	a2, a2, 16
    slli	a5, a5, 24
    or	a0, a0, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    or	a2, a2, a5
    or	a5, a7, a6
    or	a0, a0, a2
    slli	a5, a5, 32
    lbu	a2, 16(s0)
    lbu	a6, 17(s0)
    lbu	a7, 20(s0)
    lbu	t0, 21(s0)
    lbu	t1, 22(s0)
    lbu	t2, 23(s0)
    or	a0, a0, a5
    lbu	a5, 18(s0)
    lbu	t3, 19(s0)
    slli	a6, a6, 8
    or	a2, a6, a2
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t0, a7
    or	a7, t2, t1
    slli	a5, a5, 16
    slli	t3, t3, 24
    or	a5, t3, a5
    or	a6, a7, a6
    or	a2, a2, a5
    slli	a6, a6, 32
    or	a2, a6, a2
    add	a0, a0, a4
    sub	a4, a0, a2
.LBB9_2:                                # %bb.seek
    li	a0, 3
    mv	a2, a4
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    call	asmx_linux_errno
    beqz	a0, .LBB9_4
# %bb.3:
    li	a0, -1
    j	.LBB9_5
.LBB9_4:                                # %next.150
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    sb	zero, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    sb	zero, 20(s0)
    sb	zero, 21(s0)
    sb	zero, 22(s0)
    sb	zero, 23(s0)
    sb	zero, 16(s0)
    sb	zero, 17(s0)
    sb	zero, 18(s0)
    sb	zero, 19(s0)
.LBB9_5:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end9:
    .size	fseek, .Lfunc_end9-fseek
    .cfi_endproc
                                        # -- End function
    .globl	ftell                           # -- Begin function ftell
    .p2align	1
    .type	ftell,@function
ftell:                                  # @ftell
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
    lbu	a0, 1(a0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	a1, a0, 32
    li	a0, 3
    li	a3, 1
    li	a2, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    mv	s1, a0
    call	asmx_linux_errno
    beqz	a0, .LBB10_2
# %bb.1:
    li	a0, -1
    j	.LBB10_3
.LBB10_2:                               # %next.173
    lbu	a0, 9(s0)
    lbu	a1, 10(s0)
    lbu	a2, 11(s0)
    lbu	a3, 8(s0)
    lbu	a4, 13(s0)
    lbu	a5, 14(s0)
    lbu	a6, 15(s0)
    lbu	a7, 12(s0)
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
    lbu	a1, 16(s0)
    lbu	a2, 17(s0)
    lbu	a4, 20(s0)
    lbu	a5, 21(s0)
    lbu	a6, 22(s0)
    lbu	a7, 23(s0)
    or	a0, a0, a3
    lbu	a3, 18(s0)
    lbu	t0, 19(s0)
    slli	a2, a2, 8
    or	a1, a1, a2
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    slli	a3, a3, 16
    slli	t0, t0, 24
    or	a3, t0, a3
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    add	a0, a0, s1
    sub	a0, a0, a1
.LBB10_3:                               # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end10:
    .size	ftell, .Lfunc_end10-ftell
    .cfi_endproc
                                        # -- End function
    .globl	stream_refill                   # -- Begin function stream_refill
    .p2align	1
    .type	stream_refill,@function
stream_refill:                          # @stream_refill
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
    li	s3, -4
    lbu	a0, 1(a0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	s1, a0, 32
    addi	s2, s0, 24
.LBB11_1:                               # %bb.retry
                                        # =>This Inner Loop Header: Depth=1
    lui	a3, 1
    li	a0, 0
    mv	a1, s1
    mv	a2, s2
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s3, .LBB11_1
# %bb.2:                                # %next.205
    mv	s1, a0
    call	asmx_linux_errno
    beqz	a0, .LBB11_4
# %bb.3:                                # %bb.failed
    mv	a1, a0
    li	a0, 0
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    sb	a1, 4(s0)
    sb	a2, 5(s0)
    sb	a3, 6(s0)
    sb	a4, 7(s0)
    j	.LBB11_5
.LBB11_4:                               # %next.210
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    sb	zero, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    mv	a0, s1
    srli	a1, s1, 8
    srli	a2, s1, 16
    srli	a3, s1, 24
    srli	a4, s1, 32
    srli	a5, s1, 40
    srli	a6, s1, 48
    srli	a7, s1, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s1, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
.LBB11_5:                               # %common.ret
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
.Lfunc_end11:
    .size	stream_refill, .Lfunc_end11-stream_refill
    .cfi_endproc
                                        # -- End function
    .globl	stream_next                     # -- Begin function stream_next
    .p2align	1
    .type	stream_next,@function
stream_next:                            # @stream_next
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
    mv	s0, a0
    lbu	a0, 9(a0)
    lbu	a1, 10(s0)
    lbu	a2, 8(s0)
    lbu	a3, 11(s0)
    lbu	a4, 12(s0)
    lbu	a5, 13(s0)
    lbu	a6, 14(s0)
    lbu	a7, 15(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a3, a3, 24
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a5, a5, 8
    or	a0, a0, a1
    lbu	a1, 17(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 16(s0)
    lbu	a5, 18(s0)
    lbu	a6, 19(s0)
    slli	a1, a1, 8
    lbu	a7, 20(s0)
    lbu	t0, 21(s0)
    lbu	t1, 22(s0)
    lbu	t2, 23(s0)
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
    or	a0, a0, a2
    or	a1, a1, a4
    bgeu	a0, a1, .LBB12_3
# %bb.1:                                # %entry.bb.read_crit_edge
    addi	s1, s0, 24
.LBB12_2:                               # %bb.read
    add	s1, s1, a0
    addi	a1, a0, 1
    lbu	a0, 0(s1)
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	a1, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    j	.LBB12_8
.LBB12_3:                               # %next.231
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	s2, a0, 32
    addi	s1, s0, 24
    li	s3, -4
.LBB12_4:                               # %bb.retry.i
                                        # =>This Inner Loop Header: Depth=1
    lui	a3, 1
    li	a0, 0
    mv	a1, s2
    mv	a2, s1
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s3, .LBB12_4
# %bb.5:                                # %next.205.i
    mv	s2, a0
    call	asmx_linux_errno
    beqz	a0, .LBB12_9
# %bb.6:                                # %stream_refill.exit.thread
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    sb	a0, 4(s0)
    sb	a1, 5(s0)
    sb	a2, 6(s0)
    sb	a3, 7(s0)
.LBB12_7:
    li	a0, -1
.LBB12_8:                               # %common.ret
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
.LBB12_9:                               # %stream_refill.exit
    .cfi_restore_state
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    sb	zero, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s2, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    bnez	s2, .LBB12_2
    j	.LBB12_7
.Lfunc_end12:
    .size	stream_next, .Lfunc_end12-stream_next
    .cfi_endproc
                                        # -- End function
    .globl	stream_items                    # -- Begin function stream_items
    .p2align	1
    .type	stream_items,@function
stream_items:                           # @stream_items
# %bb.0:                                # %entry
    li	a2, 1
    bne	a1, a2, .LBB13_2
# %bb.1:
    ret
.LBB13_2:                               # %next.255
    bgeu	a0, a1, .LBB13_4
# %bb.3:
    li	a0, 0
    ret
.LBB13_4:                               # %bb.grow.preheader
    li	a3, 1
    srli	a2, a0, 1
    bltu	a2, a1, .LBB13_6
.LBB13_5:                               # %next.268
                                        # =>This Inner Loop Header: Depth=1
    slli	a1, a1, 1
    slli	a3, a3, 1
    bgeu	a2, a1, .LBB13_5
.LBB13_6:                               # %bb.step.preheader
    li	a2, 0
.LBB13_7:                               # %bb.step
                                        # =>This Inner Loop Header: Depth=1
    sltu	a4, a0, a1
    addi	a4, a4, -1
    and	a5, a4, a3
    and	a4, a4, a1
    srli	a3, a3, 1
    or	a2, a2, a5
    sub	a0, a0, a4
    srli	a1, a1, 1
    bnez	a3, .LBB13_7
# %bb.8:                                # %common.ret
    mv	a0, a2
    ret
.Lfunc_end13:
    .size	stream_items, .Lfunc_end13-stream_items
                                        # -- End function
    .globl	fread                           # -- Begin function fread
    .p2align	1
    .type	fread,@function
fread:                                  # @fread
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
    mv	s2, a3
    mv	s1, a2
    mv	s0, a1
    mv	s3, a0
    mv	a0, a1
    mv	a1, a2
    call	asmx_size_product
    beqz	a0, .LBB14_13
# %bb.1:                                # %bb.next.preheader
    mv	s4, a0
    li	s7, 0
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
    or	a1, a1, a3
    addi	s5, s2, 24
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s9, a1, a0
    li	s8, -4
    j	.LBB14_3
.LBB14_2:                               # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    add	a1, s5, s9
    add	a0, s7, s3
    mv	a2, s6
    call	memcpy
    add	s9, s9, s6
    srli	a0, s9, 8
    srli	a1, s9, 16
    srli	a2, s9, 24
    srli	a3, s9, 32
    srli	a4, s9, 40
    srli	a5, s9, 48
    srli	a6, s9, 56
    sb	a3, 12(s2)
    sb	a4, 13(s2)
    sb	a5, 14(s2)
    sb	a6, 15(s2)
    add	s7, s7, s6
    sb	s9, 8(s2)
    sb	a0, 9(s2)
    sb	a1, 10(s2)
    sb	a2, 11(s2)
    bgeu	s7, s4, .LBB14_14
.LBB14_3:                               # %bb.next
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB14_5 Depth 2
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
    bltu	s9, a0, .LBB14_8
# %bb.4:                                # %next.313
                                        #   in Loop: Header=BB14_3 Depth=1
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    lbu	a2, 2(s2)
    lbu	a3, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	s6, a0, 32
.LBB14_5:                               # %bb.retry.i
                                        #   Parent Loop BB14_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lui	a3, 1
    li	a0, 0
    mv	a1, s6
    mv	a2, s5
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s8, .LBB14_5
# %bb.6:                                # %next.205.i
                                        #   in Loop: Header=BB14_3 Depth=1
    mv	s6, a0
    call	asmx_linux_errno
    bnez	a0, .LBB14_10
# %bb.7:                                # %stream_refill.exit
                                        #   in Loop: Header=BB14_3 Depth=1
    li	s9, 0
    sb	zero, 12(s2)
    sb	zero, 13(s2)
    sb	zero, 14(s2)
    sb	zero, 15(s2)
    sb	zero, 8(s2)
    sb	zero, 9(s2)
    sb	zero, 10(s2)
    sb	zero, 11(s2)
    mv	a0, s6
    srli	a1, s6, 8
    srli	a2, s6, 16
    srli	a3, s6, 24
    srli	a4, s6, 32
    srli	a5, s6, 40
    srli	a6, s6, 48
    srli	a7, s6, 56
    sb	a4, 20(s2)
    sb	a5, 21(s2)
    sb	a6, 22(s2)
    sb	a7, 23(s2)
    sb	s6, 16(s2)
    sb	a1, 17(s2)
    sb	a2, 18(s2)
    sb	a3, 19(s2)
    beqz	s6, .LBB14_11
.LBB14_8:                               # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    sub	a1, s4, s7
    sub	s6, a0, s9
    bltu	s6, a1, .LBB14_2
# %bb.9:                                # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    mv	s6, a1
    j	.LBB14_2
.LBB14_10:                              # %stream_refill.exit.thread
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    sb	a0, 4(s2)
    sb	a1, 5(s2)
    sb	a2, 6(s2)
    sb	a3, 7(s2)
.LBB14_11:                              # %bb.partial
    li	a0, 1
    beq	s0, a0, .LBB14_15
# %bb.12:                               # %next.255.i
    bgeu	s7, s0, .LBB14_16
.LBB14_13:
    li	s1, 0
.LBB14_14:                              # %common.ret
    mv	a0, s1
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
.LBB14_15:
    .cfi_restore_state
    mv	s1, s7
    j	.LBB14_14
.LBB14_16:                              # %bb.grow.preheader.i
    li	a0, 1
    srli	a1, s7, 1
    bltu	a1, s0, .LBB14_18
.LBB14_17:                              # %next.268.i
                                        # =>This Inner Loop Header: Depth=1
    slli	s0, s0, 1
    slli	a0, a0, 1
    bgeu	a1, s0, .LBB14_17
.LBB14_18:                              # %bb.step.i.preheader
    li	s1, 0
.LBB14_19:                              # %bb.step.i
                                        # =>This Inner Loop Header: Depth=1
    sltu	a1, s7, s0
    addi	a1, a1, -1
    and	a2, a1, a0
    and	a1, a1, s0
    srli	a0, a0, 1
    or	s1, s1, a2
    sub	s7, s7, a1
    srli	s0, s0, 1
    bnez	a0, .LBB14_19
    j	.LBB14_14
.Lfunc_end14:
    .size	fread, .Lfunc_end14-fread
    .cfi_endproc
                                        # -- End function
    .globl	stream_write                    # -- Begin function stream_write
    .p2align	1
    .type	stream_write,@function
stream_write:                           # @stream_write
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
    beqz	a2, .LBB15_8
# %bb.1:                                # %bb.next.outer.split.preheader
    mv	s1, a2
    mv	s2, a1
    li	s0, 0
    slli	a0, a0, 32
    srli	s3, a0, 32
    li	s6, -4
    mv	s4, a2
.LBB15_2:                               # %bb.next.outer.split
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_3 Depth 2
    add	s5, s0, s2
.LBB15_3:                               # %bb.next
                                        #   Parent Loop BB15_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    mv	a1, s3
    mv	a2, s5
    mv	a3, s4
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s6, .LBB15_3
# %bb.4:                                # %next.396
                                        #   in Loop: Header=BB15_2 Depth=1
    mv	s4, a0
    call	asmx_linux_errno
    beqz	s4, .LBB15_9
# %bb.5:                                # %next.396
                                        #   in Loop: Header=BB15_2 Depth=1
    bnez	a0, .LBB15_9
# %bb.6:                                # %bb.next.outer
                                        #   in Loop: Header=BB15_2 Depth=1
    add	s0, s0, s4
    sub	s4, s1, s0
    bne	s1, s0, .LBB15_2
# %bb.7:
    mv	s0, s1
    j	.LBB15_9
.LBB15_8:
    li	s0, 0
.LBB15_9:                               # %bb.done
    mv	a0, s0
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
.Lfunc_end15:
    .size	stream_write, .Lfunc_end15-stream_write
    .cfi_endproc
                                        # -- End function
    .globl	fwrite                          # -- Begin function fwrite
    .p2align	1
    .type	fwrite,@function
fwrite:                                 # @fwrite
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
    mv	s2, a3
    mv	s1, a2
    mv	s0, a1
    mv	s3, a0
    mv	a0, a1
    mv	a1, a2
    call	asmx_size_product
    beqz	a0, .LBB16_10
# %bb.1:                                # %next.419
    mv	s4, a0
    li	s8, 0
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    lbu	a2, 2(s2)
    lbu	a3, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	s5, a0, 32
    li	s9, -4
    mv	s6, s4
.LBB16_2:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB16_3 Depth 2
    add	s7, s8, s3
.LBB16_3:                               # %bb.next.i
                                        #   Parent Loop BB16_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    mv	a1, s5
    mv	a2, s7
    mv	a3, s6
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s9, .LBB16_3
# %bb.4:                                # %next.396.i
                                        #   in Loop: Header=BB16_2 Depth=1
    mv	s6, a0
    call	asmx_linux_errno
    beqz	s6, .LBB16_7
# %bb.5:                                # %next.396.i
                                        #   in Loop: Header=BB16_2 Depth=1
    bnez	a0, .LBB16_7
# %bb.6:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB16_2 Depth=1
    add	s8, s8, s6
    sub	s6, s4, s8
    bne	s4, s8, .LBB16_2
    j	.LBB16_11
.LBB16_7:                               # %stream_write.exit
    beq	s8, s4, .LBB16_11
# %bb.8:                                # %bb.partial
    li	a0, 1
    sb	a0, 4(s2)
    sb	zero, 5(s2)
    sb	zero, 6(s2)
    sb	zero, 7(s2)
    beq	s0, a0, .LBB16_12
# %bb.9:                                # %next.255.i
    bgeu	s8, s0, .LBB16_13
.LBB16_10:
    li	s1, 0
.LBB16_11:                              # %common.ret
    mv	a0, s1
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
.LBB16_12:
    .cfi_restore_state
    mv	s1, s8
    j	.LBB16_11
.LBB16_13:                              # %bb.grow.preheader.i
    li	a0, 1
    srli	a1, s8, 1
    bltu	a1, s0, .LBB16_15
.LBB16_14:                              # %next.268.i
                                        # =>This Inner Loop Header: Depth=1
    slli	s0, s0, 1
    slli	a0, a0, 1
    bgeu	a1, s0, .LBB16_14
.LBB16_15:                              # %bb.step.i.preheader
    li	s1, 0
.LBB16_16:                              # %bb.step.i
                                        # =>This Inner Loop Header: Depth=1
    sltu	a1, s8, s0
    addi	a1, a1, -1
    and	a2, a1, a0
    and	a1, a1, s0
    srli	a0, a0, 1
    or	s1, s1, a2
    sub	s8, s8, a1
    srli	s0, s0, 1
    bnez	a0, .LBB16_16
    j	.LBB16_11
.Lfunc_end16:
    .size	fwrite, .Lfunc_end16-fwrite
    .cfi_endproc
                                        # -- End function
    .globl	fputs                           # -- Begin function fputs
    .p2align	1
    .type	fputs,@function
fputs:                                  # @fputs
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
    mv	s1, a1
    mv	s2, a0
    call	strlen
    mv	s0, a0
    li	a0, 1
    mv	a1, s0
    call	asmx_size_product
    beqz	a0, .LBB17_7
# %bb.1:                                # %next.419.i
    mv	s3, a0
    li	s7, 0
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 2(s1)
    lbu	a3, 3(s1)
    slli	a0, a0, 8
    slli	a2, a2, 16
    or	a0, a0, a1
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    mv	s8, s0
    srli	s4, a0, 32
    li	s9, -4
    mv	s5, s3
.LBB17_2:                               # %bb.next.outer.split.i.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB17_3 Depth 2
    add	s6, s7, s2
.LBB17_3:                               # %bb.next.i.i
                                        #   Parent Loop BB17_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    mv	a1, s4
    mv	a2, s6
    mv	a3, s5
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s9, .LBB17_3
# %bb.4:                                # %next.396.i.i
                                        #   in Loop: Header=BB17_2 Depth=1
    mv	s5, a0
    call	asmx_linux_errno
    beqz	s5, .LBB17_8
# %bb.5:                                # %next.396.i.i
                                        #   in Loop: Header=BB17_2 Depth=1
    bnez	a0, .LBB17_8
# %bb.6:                                # %bb.next.outer.i.i
                                        #   in Loop: Header=BB17_2 Depth=1
    add	s7, s7, s5
    sub	s5, s3, s7
    bne	s3, s7, .LBB17_2
    j	.LBB17_10
.LBB17_7:
    li	s8, 0
    j	.LBB17_10
.LBB17_8:                               # %stream_write.exit.i
    beq	s7, s3, .LBB17_10
# %bb.9:                                # %bb.partial.i
    li	a0, 1
    sb	a0, 4(s1)
    sb	zero, 5(s1)
    sb	zero, 6(s1)
    sb	zero, 7(s1)
    mv	s8, s7
.LBB17_10:                              # %fwrite.exit
    xor	a0, s8, s0
    seqz	a0, a0
    addi	a0, a0, -1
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
.Lfunc_end17:
    .size	fputs, .Lfunc_end17-fputs
    .cfi_endproc
                                        # -- End function
    .globl	puts                            # -- Begin function puts
    .p2align	1
    .type	puts,@function
puts:                                   # @puts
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
    mv	s1, a0
    call	strlen
    mv	s0, a0
    li	s4, 0
    beqz	a0, .LBB18_7
# %bb.1:                                # %bb.next.outer.split.i.preheader
    li	s5, -4
    mv	s2, s0
.LBB18_2:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_3 Depth 2
    add	s3, s4, s1
.LBB18_3:                               # %bb.next.i
                                        #   Parent Loop BB18_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    li	a1, 1
    mv	a2, s3
    mv	a3, s2
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s5, .LBB18_3
# %bb.4:                                # %next.396.i
                                        #   in Loop: Header=BB18_2 Depth=1
    mv	s2, a0
    call	asmx_linux_errno
    beqz	s2, .LBB18_7
# %bb.5:                                # %next.396.i
                                        #   in Loop: Header=BB18_2 Depth=1
    bnez	a0, .LBB18_7
# %bb.6:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB18_2 Depth=1
    add	s4, s4, s2
    sub	s2, s0, s4
    bne	s0, s4, .LBB18_2
    j	.LBB18_8
.LBB18_7:                               # %stream_write.exit
    bne	s4, s0, .LBB18_16
.LBB18_8:                               # %bb.next.outer.split.i4.preheader
    li	s2, 0
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(stream_newline)
    ld	s3, %pcrel_lo(.Lpcrel_hi1)(a0)
    li	s4, 1
    li	s5, -4
    li	s0, 1
.LBB18_9:                               # %bb.next.outer.split.i4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_10 Depth 2
    add	s1, s2, s3
.LBB18_10:                              # %bb.next.i8
                                        #   Parent Loop BB18_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    li	a1, 1
    mv	a2, s1
    mv	a3, s0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s5, .LBB18_10
# %bb.11:                               # %next.396.i11
                                        #   in Loop: Header=BB18_9 Depth=1
    mv	s0, a0
    call	asmx_linux_errno
    beqz	s0, .LBB18_14
# %bb.12:                               # %next.396.i11
                                        #   in Loop: Header=BB18_9 Depth=1
    bnez	a0, .LBB18_14
# %bb.13:                               # %bb.next.outer.i16
                                        #   in Loop: Header=BB18_9 Depth=1
    add	s2, s2, s0
    sub	s0, s4, s2
    bne	s2, s4, .LBB18_9
    j	.LBB18_15
.LBB18_14:                              # %stream_write.exit21
    beqz	s2, .LBB18_16
.LBB18_15:
    li	a0, 0
    j	.LBB18_17
.LBB18_16:                              # %bb.failed
    li	a0, -1
.LBB18_17:                              # %common.ret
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
.Lfunc_end18:
    .size	puts, .Lfunc_end18-puts
    .cfi_endproc
                                        # -- End function
    .globl	perror                          # -- Begin function perror
    .p2align	1
    .type	perror,@function
perror:                                 # @perror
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
    mv	s1, a0
    call	__errno_location
    mv	s0, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
    li	a2, 4
    mv	a0, s0
    li	a1, 0
    call	asmx_elf_word
    mv	s0, a0
    bnez	s1, .LBB19_2
# %bb.1:
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(stream_error_name)
    ld	s1, %pcrel_lo(.Lpcrel_hi2)(a0)
.LBB19_2:                               # %entry
    mv	a0, s1
    call	strlen
    beqz	a0, .LBB19_9
# %bb.3:                                # %bb.next.outer.split.i.preheader
    mv	s2, a0
    li	s5, 0
    li	s6, -4
    mv	s3, a0
.LBB19_4:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_5 Depth 2
    add	s4, s5, s1
.LBB19_5:                               # %bb.next.i
                                        #   Parent Loop BB19_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    li	a1, 2
    mv	a2, s4
    mv	a3, s3
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s6, .LBB19_5
# %bb.6:                                # %next.396.i
                                        #   in Loop: Header=BB19_4 Depth=1
    mv	s3, a0
    call	asmx_linux_errno
    beqz	s3, .LBB19_9
# %bb.7:                                # %next.396.i
                                        #   in Loop: Header=BB19_4 Depth=1
    bnez	a0, .LBB19_9
# %bb.8:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB19_4 Depth=1
    add	s5, s5, s3
    sub	s3, s2, s5
    bne	s2, s5, .LBB19_4
.LBB19_9:                               # %bb.next.outer.split.i9.preheader
    li	s3, 0
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(stream_error_label)
    ld	s4, %pcrel_lo(.Lpcrel_hi3)(a0)
    li	s5, 8
    li	s6, -4
    li	s1, 8
.LBB19_10:                              # %bb.next.outer.split.i9
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_11 Depth 2
    add	s2, s3, s4
.LBB19_11:                              # %bb.next.i13
                                        #   Parent Loop BB19_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    li	a1, 2
    mv	a2, s2
    mv	a3, s1
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s6, .LBB19_11
# %bb.12:                               # %next.396.i16
                                        #   in Loop: Header=BB19_10 Depth=1
    mv	s1, a0
    call	asmx_linux_errno
    beqz	s1, .LBB19_15
# %bb.13:                               # %next.396.i16
                                        #   in Loop: Header=BB19_10 Depth=1
    bnez	a0, .LBB19_15
# %bb.14:                               # %bb.next.outer.i21
                                        #   in Loop: Header=BB19_10 Depth=1
    add	s3, s3, s1
    sub	s1, s5, s3
    bne	s3, s5, .LBB19_10
.LBB19_15:                              # %stream_write.exit26
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(stream_diagnostic)
    ld	s1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s1
    mv	a1, s0
    call	asmx_append_integer
    li	a1, 10
    sub	s3, a0, s1
    addi	s3, s3, 1
    sb	a1, 0(a0)
    beqz	s3, .LBB19_22
# %bb.16:                               # %bb.next.outer.split.i28.preheader
    li	s4, 0
    li	s5, -4
    mv	s0, s3
.LBB19_17:                              # %bb.next.outer.split.i28
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_18 Depth 2
    add	s2, s4, s1
.LBB19_18:                              # %bb.next.i32
                                        #   Parent Loop BB19_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a0, 1
    li	a1, 2
    mv	a2, s2
    mv	a3, s0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s5, .LBB19_18
# %bb.19:                               # %next.396.i35
                                        #   in Loop: Header=BB19_17 Depth=1
    mv	s0, a0
    call	asmx_linux_errno
    beqz	s0, .LBB19_22
# %bb.20:                               # %next.396.i35
                                        #   in Loop: Header=BB19_17 Depth=1
    bnez	a0, .LBB19_22
# %bb.21:                               # %bb.next.outer.i40
                                        #   in Loop: Header=BB19_17 Depth=1
    add	s4, s4, s0
    sub	s0, s3, s4
    bne	s3, s4, .LBB19_17
.LBB19_22:                              # %stream_write.exit45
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
.Lfunc_end19:
    .size	perror, .Lfunc_end19-perror
    .cfi_endproc
                                        # -- End function
    .globl	fgets                           # -- Begin function fgets
    .p2align	1
    .type	fgets,@function
fgets:                                  # @fgets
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
    beqz	a1, .LBB20_14
# %bb.1:                                # %next.546
    mv	s0, a0
    slli	a1, a1, 32
    srli	a1, a1, 32
    addi	s5, a1, -1
    beqz	s5, .LBB20_10
# %bb.2:                                # %next.553.preheader
    mv	s1, a2
    li	s4, 0
    addi	s2, a2, 24
    li	s6, 10
    li	s7, -4
.LBB20_3:                               # %next.553
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB20_5 Depth 2
    lbu	a0, 9(s1)
    lbu	a1, 10(s1)
    lbu	a2, 11(s1)
    lbu	a3, 8(s1)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 12(s1)
    lbu	a5, 13(s1)
    lbu	a6, 14(s1)
    lbu	a7, 15(s1)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 17(s1)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 16(s1)
    lbu	a5, 18(s1)
    lbu	a6, 19(s1)
    slli	a1, a1, 8
    lbu	a7, 20(s1)
    lbu	t0, 21(s1)
    lbu	t1, 22(s1)
    lbu	t2, 23(s1)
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
    or	a0, a0, a2
    or	a1, a1, a4
    bltu	a0, a1, .LBB20_8
# %bb.4:                                # %next.231.i
                                        #   in Loop: Header=BB20_3 Depth=1
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 2(s1)
    lbu	a3, 3(s1)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	s3, a0, 32
.LBB20_5:                               # %bb.retry.i.i
                                        #   Parent Loop BB20_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lui	a3, 1
    li	a0, 0
    mv	a1, s3
    mv	a2, s2
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s7, .LBB20_5
# %bb.6:                                # %next.205.i.i
                                        #   in Loop: Header=BB20_3 Depth=1
    mv	s3, a0
    call	asmx_linux_errno
    bnez	a0, .LBB20_12
# %bb.7:                                # %stream_refill.exit.i
                                        #   in Loop: Header=BB20_3 Depth=1
    sb	zero, 12(s1)
    sb	zero, 13(s1)
    sb	zero, 14(s1)
    sb	zero, 15(s1)
    sb	zero, 8(s1)
    sb	zero, 9(s1)
    sb	zero, 10(s1)
    sb	zero, 11(s1)
    srli	a1, s3, 8
    srli	a2, s3, 16
    srli	a3, s3, 24
    srli	a4, s3, 32
    srli	a5, s3, 40
    srli	a6, s3, 48
    srli	a7, s3, 56
    sb	a4, 20(s1)
    sb	a5, 21(s1)
    sb	a6, 22(s1)
    sb	a7, 23(s1)
    sb	s3, 16(s1)
    sb	a1, 17(s1)
    sb	a2, 18(s1)
    sb	a3, 19(s1)
    beqz	s3, .LBB20_13
.LBB20_8:                               # %stream_next.exit
                                        #   in Loop: Header=BB20_3 Depth=1
    add	a1, a0, s2
    addi	a0, a0, 1
    lbu	a1, 0(a1)
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 12(s1)
    sb	a6, 13(s1)
    sb	a7, 14(s1)
    sb	t0, 15(s1)
    sb	a0, 8(s1)
    sb	a2, 9(s1)
    sb	a3, 10(s1)
    sb	a4, 11(s1)
    add	a0, s4, s0
    sb	a1, 0(a0)
    addi	s4, s4, 1
    beq	a1, s6, .LBB20_11
# %bb.9:                                # %bb.next
                                        #   in Loop: Header=BB20_3 Depth=1
    bne	s4, s5, .LBB20_3
.LBB20_10:
    mv	s4, s5
.LBB20_11:                              # %bb.terminate
    add	s4, s4, s0
    sb	zero, 0(s4)
    j	.LBB20_15
.LBB20_12:                              # %stream_refill.exit.thread.i
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    sb	a0, 4(s1)
    sb	a1, 5(s1)
    sb	a2, 6(s1)
    sb	a3, 7(s1)
.LBB20_13:                              # %bb.eof
    bnez	s4, .LBB20_11
.LBB20_14:
    li	s0, 0
.LBB20_15:                              # %common.ret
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
.Lfunc_end20:
    .size	fgets, .Lfunc_end20-fgets
    .cfi_endproc
                                        # -- End function
    .globl	getline                         # -- Begin function getline
    .p2align	1
    .type	getline,@function
getline:                                # @getline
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
    mv	s0, a2
    mv	s1, a1
    mv	s2, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	s4, a0, 32
    li	a2, 8
    mv	a0, s2
    li	a1, 0
    mv	a3, s4
    call	asmx_elf_word
    mv	s5, a0
    li	a2, 8
    mv	a0, s1
    li	a1, 0
    mv	a3, s4
    call	asmx_elf_word
    li	s3, 0
    seqz	a1, s5
    addi	a1, a1, -1
    addi	s6, s0, 24
    and	s7, a1, a0
    li	s9, 10
    li	s11, -4
    j	.LBB21_2
.LBB21_1:                               # %bb.append
                                        #   in Loop: Header=BB21_2 Depth=1
    add	a0, s5, s3
    zext.b	a1, s10
    sb	s10, 0(a0)
    addi	s3, s3, 1
    beq	a1, s9, .LBB21_18
.LBB21_2:                               # %bb.next
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB21_4 Depth 2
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
    lbu	a1, 17(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 16(s0)
    lbu	a5, 18(s0)
    lbu	a6, 19(s0)
    slli	a1, a1, 8
    lbu	a7, 20(s0)
    lbu	t0, 21(s0)
    lbu	t1, 22(s0)
    lbu	t2, 23(s0)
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
    or	a0, a0, a2
    or	a1, a1, a4
    bltu	a0, a1, .LBB21_7
# %bb.3:                                # %next.231.i
                                        #   in Loop: Header=BB21_2 Depth=1
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    slli	a0, a0, 32
    srli	s8, a0, 32
.LBB21_4:                               # %bb.retry.i.i
                                        #   Parent Loop BB21_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lui	a3, 1
    li	a0, 0
    mv	a1, s8
    mv	a2, s6
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beq	a0, s11, .LBB21_4
# %bb.5:                                # %next.205.i.i
                                        #   in Loop: Header=BB21_2 Depth=1
    mv	s8, a0
    call	asmx_linux_errno
    bnez	a0, .LBB21_16
# %bb.6:                                # %stream_refill.exit.i
                                        #   in Loop: Header=BB21_2 Depth=1
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    sb	zero, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    srli	a1, s8, 8
    srli	a2, s8, 16
    srli	a3, s8, 24
    srli	a4, s8, 32
    srli	a5, s8, 40
    srli	a6, s8, 48
    srli	a7, s8, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s8, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
    beqz	s8, .LBB21_17
.LBB21_7:                               # %stream_next.exit
                                        #   in Loop: Header=BB21_2 Depth=1
    add	a1, a0, s6
    addi	a2, a0, 1
    lbu	s10, 0(a1)
    srli	a1, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a0, a2, 32
    srli	a5, a2, 40
    srli	a6, a2, 48
    srli	a7, a2, 56
    sb	a0, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    addi	a0, s3, 2
    sb	a2, 8(s0)
    sb	a1, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    li	s8, -1
    beqz	a0, .LBB21_19
# %bb.8:                                # %next.613
                                        #   in Loop: Header=BB21_2 Depth=1
    bgeu	s7, a0, .LBB21_1
# %bb.9:                                # %next.618
                                        #   in Loop: Header=BB21_2 Depth=1
    bltz	s7, .LBB21_19
# %bb.10:                               # %next.625
                                        #   in Loop: Header=BB21_2 Depth=1
    slli	s7, s7, 1
    bltu	a0, s7, .LBB21_12
# %bb.11:                               # %next.625
                                        #   in Loop: Header=BB21_2 Depth=1
    mv	s7, a0
.LBB21_12:                              # %next.625
                                        #   in Loop: Header=BB21_2 Depth=1
    li	a0, 128
    bltu	a0, s7, .LBB21_14
# %bb.13:                               # %next.625
                                        #   in Loop: Header=BB21_2 Depth=1
    li	s7, 128
.LBB21_14:                              # %next.625
                                        #   in Loop: Header=BB21_2 Depth=1
    mv	a0, s7
    call	malloc
    beqz	a0, .LBB21_19
# %bb.15:                               # %next.642
                                        #   in Loop: Header=BB21_2 Depth=1
    mv	s9, a0
    mv	a1, s5
    mv	a2, s3
    call	memcpy
    mv	a0, s5
    call	free
    li	a2, 8
    mv	a0, s2
    mv	a1, s9
    mv	a3, s4
    call	append_host_pointer
    li	a2, 8
    mv	a0, s1
    mv	a1, s7
    mv	a3, s4
    call	append_host_pointer
    mv	s5, s9
    li	s9, 10
    j	.LBB21_1
.LBB21_16:                              # %stream_refill.exit.thread.i
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    sb	a0, 4(s0)
    sb	a1, 5(s0)
    sb	a2, 6(s0)
    sb	a3, 7(s0)
.LBB21_17:                              # %bb.eof
    beqz	s3, .LBB21_20
.LBB21_18:                              # %bb.terminate
    add	s5, s5, s3
    sb	zero, 0(s5)
    mv	s8, s3
.LBB21_19:                              # %common.ret
    mv	a0, s8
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
.LBB21_20:
    .cfi_restore_state
    li	s8, -1
    j	.LBB21_19
.Lfunc_end21:
    .size	getline, .Lfunc_end21-getline
    .cfi_endproc
                                        # -- End function
    .type	stream_temp_name,@object        # @stream_temp_name
    .section	.rodata,"a",@progbits
    .globl	stream_temp_name
stream_temp_name:
    .asciz	"asmx"
    .size	stream_temp_name, 5

    .type	stream_newline,@object          # @stream_newline
    .globl	stream_newline
stream_newline:
    .asciz	"\n"
    .size	stream_newline, 2

    .type	stream_error_label,@object      # @stream_error_label
    .globl	stream_error_label
stream_error_label:
    .asciz	": errno "
    .size	stream_error_label, 9

    .type	stream_error_name,@object       # @stream_error_name
    .globl	stream_error_name
stream_error_name:
    .asciz	"asmx"
    .size	stream_error_name, 5

    .type	stream_diagnostic,@object       # @stream_diagnostic
    .bss
    .globl	stream_diagnostic
stream_diagnostic:
    .zero	32
    .size	stream_diagnostic, 32

    .section	".note.GNU-stack","",@progbits
