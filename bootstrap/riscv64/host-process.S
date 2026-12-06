    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_posix_start                # -- Begin function asmx_posix_start
    .p2align	1
    .type	asmx_posix_start,@function
asmx_posix_start:                       # @asmx_posix_start
    .cfi_startproc
# %bb.0:                                # %entry
.Lpcrel_hi0:
    auipc	a3, %got_pcrel_hi(linux_environment)
    srli	a4, a2, 8
    ld	a3, %pcrel_lo(.Lpcrel_hi0)(a3)
    srli	a5, a2, 16
    srli	a6, a2, 24
    srli	a7, a2, 32
    srli	t0, a2, 40
    srli	t1, a2, 48
    srli	t2, a2, 56
    sb	a7, 4(a3)
    sb	t0, 5(a3)
    sb	t1, 6(a3)
    sb	t2, 7(a3)
    sb	a2, 0(a3)
    sb	a4, 1(a3)
    sb	a5, 2(a3)
    sb	a6, 3(a3)
    tail	main
.Lfunc_end0:
    .size	asmx_posix_start, .Lfunc_end0-asmx_posix_start
    .cfi_endproc
                                        # -- End function
    .globl	__errno_location                # -- Begin function __errno_location
    .p2align	1
    .type	__errno_location,@function
__errno_location:                       # @__errno_location
# %bb.0:                                # %entry
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    ret
.Lfunc_end1:
    .size	__errno_location, .Lfunc_end1-__errno_location
                                        # -- End function
    .globl	linux_set_errno                 # -- Begin function linux_set_errno
    .p2align	1
    .type	linux_set_errno,@function
linux_set_errno:                        # @linux_set_errno
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    li	a2, 4
    mv	a1, s0
    call	append_host_pointer
    li	a0, 0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	linux_set_errno, .Lfunc_end2-linux_set_errno
    .cfi_endproc
                                        # -- End function
    .globl	asmx_linux_errno                # -- Begin function asmx_linux_errno
    .p2align	1
    .type	asmx_linux_errno,@function
asmx_linux_errno:                       # @asmx_linux_errno
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    lui	a1, 1048575
    bltu	a1, a0, .LBB3_2
# %bb.1:
    li	s0, 0
    j	.LBB3_3
.LBB3_2:                                # %next.33
    neg	s0, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi3)(a0)
    li	a2, 4
    mv	a1, s0
    call	append_host_pointer
.LBB3_3:                                # %common.ret
    sext.w	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end3:
    .size	asmx_linux_errno, .Lfunc_end3-asmx_linux_errno
    .cfi_endproc
                                        # -- End function
    .globl	fork                            # -- Begin function fork
    .p2align	1
    .type	fork,@function
fork:                                   # @fork
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    li	a0, 7
    li	a1, 17
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    lui	a1, 1048575
    bgeu	a1, a0, .LBB4_2
# %bb.1:                                # %asmx_linux_errno.exit
    neg	s0, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi4)(a0)
    li	a2, 4
    mv	a1, s0
    call	append_host_pointer
    li	a0, -1
.LBB4_2:
    sext.w	a0, a0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	fork, .Lfunc_end4-fork
    .cfi_endproc
                                        # -- End function
    .globl	waitpid                         # -- Begin function waitpid
    .p2align	1
    .type	waitpid,@function
waitpid:                                # @waitpid
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	a4, a1
    slli	a2, a2, 32
    slli	a0, a0, 32
    srli	a1, a0, 32
    srli	a3, a2, 32
    li	a0, 8
    mv	a2, a4
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    lui	a1, 1048575
    bgeu	a1, a0, .LBB5_2
# %bb.1:                                # %asmx_linux_errno.exit
    neg	s0, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi5)(a0)
    li	a2, 4
    mv	a1, s0
    call	append_host_pointer
    li	a0, -1
.LBB5_2:
    sext.w	a0, a0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end5:
    .size	waitpid, .Lfunc_end5-waitpid
    .cfi_endproc
                                        # -- End function
    .globl	dup2                            # -- Begin function dup2
    .p2align	1
    .type	dup2,@function
dup2:                                   # @dup2
    .cfi_startproc
# %bb.0:                                # %entry
    beq	a0, a1, .LBB6_4
# %bb.1:                                # %next.86
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    slli	a1, a1, 32
    slli	a0, a0, 32
    srli	a2, a1, 32
    srli	a1, a0, 32
    li	a0, 9
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    lui	a1, 1048575
    bgeu	a1, a0, .LBB6_3
# %bb.2:                                # %asmx_linux_errno.exit
    neg	s0, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
    li	a2, 4
    mv	a1, s0
    call	append_host_pointer
    li	a0, -1
.LBB6_3:
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
.LBB6_4:                                # %common.ret
    sext.w	a0, a0
    ret
.Lfunc_end6:
    .size	dup2, .Lfunc_end6-dup2
    .cfi_endproc
                                        # -- End function
    .globl	_exit                           # -- Begin function _exit
    .p2align	1
    .type	_exit,@function
_exit:                                  # @_exit
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a1, a0
    li	a0, 11
    slli	a1, a1, 32
    srli	a1, a1, 32
    li	a2, 0
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    tail	asmx_linux_call
.Lfunc_end7:
    .size	_exit, .Lfunc_end7-_exit
    .cfi_endproc
                                        # -- End function
    .globl	getenv                          # -- Begin function getenv
    .p2align	1
    .type	getenv,@function
getenv:                                 # @getenv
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
    mv	s0, a0
    call	strlen
    mv	s1, a0
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(linux_environment)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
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
    or	s3, a2, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	s2, a0, 32
    li	a2, 8
    mv	a0, s3
    li	a1, 0
    mv	a3, s2
    call	asmx_elf_word
    beqz	a0, .LBB8_6
# %bb.1:                                # %next.133.preheader
    mv	s4, a0
    addi	s3, s3, 8
    li	s5, 61
    j	.LBB8_3
.LBB8_2:                                # %bb.next.backedge
                                        #   in Loop: Header=BB8_3 Depth=1
    li	a2, 8
    mv	a0, s3
    li	a1, 0
    mv	a3, s2
    call	asmx_elf_word
    mv	s4, a0
    addi	s3, s3, 8
    beqz	a0, .LBB8_6
.LBB8_3:                                # %next.133
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    mv	a1, s0
    mv	a2, s1
    call	strncmp
    bnez	a0, .LBB8_2
# %bb.4:                                # %next.144
                                        #   in Loop: Header=BB8_3 Depth=1
    add	a0, s4, s1
    lbu	a1, 0(a0)
    bne	a1, s5, .LBB8_2
# %bb.5:                                # %next.151
    addi	a0, a0, 1
.LBB8_6:                                # %common.ret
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
.Lfunc_end8:
    .size	getenv, .Lfunc_end8-getenv
    .cfi_endproc
                                        # -- End function
    .globl	execvp                          # -- Begin function execvp
    .p2align	1
    .type	execvp,@function
execvp:                                 # @execvp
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
    mv	s7, a1
    mv	s1, a0
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(linux_environment)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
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
    or	s8, a2, a0
    li	a1, 47
    mv	a0, s1
    call	strchr
    beqz	a0, .LBB9_3
# %bb.1:                                # %bb.direct
    li	a0, 10
    mv	a1, s1
    mv	a2, s7
    mv	a3, s8
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    lui	a1, 1048575
    addi	a1, a1, 1
    bltu	a0, a1, .LBB9_23
# %bb.2:                                # %next.33.i42
    neg	s7, a0
    j	.LBB9_22
.LBB9_3:                                # %next.170
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(linux_path_name)
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    call	getenv
    beqz	a0, .LBB9_5
# %bb.4:                                # %next.170
    mv	s3, a0
    j	.LBB9_6
.LBB9_5:
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(linux_default_path)
    ld	s3, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB9_6:                                # %next.170
    mv	a0, s3
    call	strlen
    mv	s4, a0
    mv	a0, s1
    call	strlen
    addi	a0, a0, 1
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    add	a0, a0, s4
    addi	a0, a0, 1
    call	malloc
    beqz	a0, .LBB9_23
# %bb.7:                                # %bb.entry.preheader
    mv	s4, a0
    li	s9, 0
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(linux_errno)
    lui	s11, 1048575
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    addi	s11, s11, 1
    lui	s10, 258
    addi	s10, s10, 4
    sd	s10, 0(sp)                      # 8-byte Folded Spill
    li	s0, 58
.LBB9_8:                                # %bb.entry
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB9_9 Depth 2
    li	s2, 0
    mv	a0, s3
    lbu	s6, 0(s3)
    beqz	s6, .LBB9_11
.LBB9_9:                                # %bb.scan
                                        #   Parent Loop BB9_8 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    beq	s6, s0, .LBB9_11
# %bb.10:                               # %next.206
                                        #   in Loop: Header=BB9_9 Depth=2
    addi	s2, s2, -1
    addi	a0, a0, 1
    lbu	s6, 0(a0)
    bnez	s6, .LBB9_9
.LBB9_11:                               # %bb.candidate
                                        #   in Loop: Header=BB9_8 Depth=1
    mv	a0, s4
    beqz	s2, .LBB9_13
# %bb.12:                               # %next.211
                                        #   in Loop: Header=BB9_8 Depth=1
    neg	a2, s2
    mv	a0, s4
    mv	a1, s3
    call	memcpy
    sub	a0, s4, s2
    li	a1, 47
    sb	a1, 0(a0)
    addi	a0, s4, 1
    sub	a0, a0, s2
.LBB9_13:                               # %bb.append
                                        #   in Loop: Header=BB9_8 Depth=1
    mv	a1, s1
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    call	memcpy
    li	a0, 10
    mv	a1, s4
    mv	a2, s7
    mv	s5, s8
    mv	a3, s8
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    bltu	a0, s11, .LBB9_19
# %bb.14:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB9_8 Depth=1
    mv	s8, a0
    mv	s10, s7
    neg	s7, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
    li	a2, 4
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    mv	a1, s7
    call	append_host_pointer
    li	a0, 20
    bltu	a0, s7, .LBB9_21
# %bb.15:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB9_8 Depth=1
    ld	a0, 0(sp)                       # 8-byte Folded Reload
    srl	a0, a0, s7
    andi	a0, a0, 1
    beqz	a0, .LBB9_21
# %bb.16:                               # %bb.next
                                        #   in Loop: Header=BB9_8 Depth=1
    addi	s8, s8, 13
    seqz	a0, s8
    sub	s3, s3, s2
    or	s9, s9, a0
    addi	s3, s3, 1
    mv	s7, s10
    mv	s8, s5
    bnez	s6, .LBB9_8
# %bb.17:                               # %bb.exhausted
    beqz	s9, .LBB9_20
# %bb.18:                               # %bb.exhausted
    li	s7, 13
    j	.LBB9_21
.LBB9_19:
    li	s7, 0
    j	.LBB9_21
.LBB9_20:
    li	s7, 2
.LBB9_21:                               # %bb.release
    mv	a0, s4
    call	free
.LBB9_22:                               # %bb.failed.sink.split
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi12)(a0)
    li	a2, 4
    mv	a1, s7
    call	append_host_pointer
.LBB9_23:                               # %bb.failed
    li	a0, -1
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
.Lfunc_end9:
    .size	execvp, .Lfunc_end9-execvp
    .cfi_endproc
                                        # -- End function
    .globl	stat                            # -- Begin function stat
    .p2align	1
    .type	stat,@function
stat:                                   # @stat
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
    mv	a3, a1
    mv	a2, a0
    li	a0, 12
    li	a1, -100
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    mv	s0, a0
    lui	s2, 1048575
    addi	a0, s2, 1
    bltu	s0, a0, .LBB10_2
# %bb.1:                                # %next.33.i
    neg	s1, s0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    li	a2, 4
    mv	a1, s1
    call	append_host_pointer
.LBB10_2:                               # %asmx_linux_errno.exit
    sltu	a0, s2, s0
    neg	a0, a0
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
.Lfunc_end10:
    .size	stat, .Lfunc_end10-stat
    .cfi_endproc
                                        # -- End function
    .globl	unlink                          # -- Begin function unlink
    .p2align	1
    .type	unlink,@function
unlink:                                 # @unlink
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
    mv	a2, a0
    li	a0, 13
    li	a1, -100
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    mv	s0, a0
    lui	s2, 1048575
    addi	a0, s2, 1
    bltu	s0, a0, .LBB11_2
# %bb.1:                                # %next.33.i
    neg	s1, s0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi14)(a0)
    li	a2, 4
    mv	a1, s1
    call	append_host_pointer
.LBB11_2:                               # %asmx_linux_errno.exit
    sltu	a0, s2, s0
    neg	a0, a0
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
.Lfunc_end11:
    .size	unlink, .Lfunc_end11-unlink
    .cfi_endproc
                                        # -- End function
    .globl	rmdir                           # -- Begin function rmdir
    .p2align	1
    .type	rmdir,@function
rmdir:                                  # @rmdir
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
    mv	a2, a0
    li	a0, 13
    li	a1, -100
    li	a3, 512
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    mv	s0, a0
    lui	s2, 1048575
    addi	a0, s2, 1
    bltu	s0, a0, .LBB12_2
# %bb.1:                                # %next.33.i
    neg	s1, s0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    li	a2, 4
    mv	a1, s1
    call	append_host_pointer
.LBB12_2:                               # %asmx_linux_errno.exit
    sltu	a0, s2, s0
    neg	a0, a0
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
.Lfunc_end12:
    .size	rmdir, .Lfunc_end12-rmdir
    .cfi_endproc
                                        # -- End function
    .globl	mkdtemp                         # -- Begin function mkdtemp
    .p2align	1
    .type	mkdtemp,@function
mkdtemp:                                # @mkdtemp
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
    mv	s0, a0
    call	strlen
    li	a1, 6
    bgeu	a0, a1, .LBB13_3
.LBB13_1:
    li	a0, 0
.LBB13_2:                               # %common.ret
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
.LBB13_3:                               # %next.352
    .cfi_restore_state
    add	s5, s0, a0
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(linux_random)
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(linux_temp_alphabet)
    ld	s1, %pcrel_lo(.Lpcrel_hi16)(a0)
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(linux_errno)
    ld	s6, %pcrel_lo(.Lpcrel_hi17)(a1)
    ld	s2, %pcrel_lo(.Lpcrel_hi18)(a0)
    li	s7, 127
    lui	s9, 1048575
    li	s8, 8
    addi	s9, s9, 1
    li	s10, -17
    li	s11, -4
.LBB13_4:                               # %next.363
                                        # =>This Inner Loop Header: Depth=1
    li	a0, 16
    li	a2, 8
    mv	a1, s1
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    bne	a0, s8, .LBB13_8
# %bb.5:                                # %bb.randomize
                                        #   in Loop: Header=BB13_4 Depth=1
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
    slli	a3, a3, 16
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a2, a7, 24
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    or	a2, a2, a0
    slli	a1, a1, 32
    or	a1, a1, a2
    andi	a4, a1, 63
    add	a4, a4, s6
    lbu	a4, 0(a4)
    slli	a0, a0, 52
    srli	a0, a0, 58
    sb	a4, -6(s5)
    add	a0, a0, s6
    lbu	a0, 0(a0)
    slli	a2, a2, 46
    srli	a2, a2, 58
    sb	a0, -5(s5)
    add	a2, a2, s6
    lbu	a0, 0(a2)
    srli	a3, a3, 18
    sb	a0, -4(s5)
    add	a3, a3, s6
    lbu	a0, 0(a3)
    andi	a2, a7, 63
    sb	a0, -3(s5)
    add	a2, a2, s6
    lbu	a0, 0(a2)
    slli	a1, a1, 28
    srli	a1, a1, 58
    sb	a0, -2(s5)
    add	a1, a1, s6
    lbu	a0, 0(a1)
    sb	a0, -1(s5)
    li	a0, 14
    li	a1, -100
    li	a3, 448
    mv	a2, s0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    call	asmx_linux_call
    beqz	a0, .LBB13_12
# %bb.6:                                # %next.415
                                        #   in Loop: Header=BB13_4 Depth=1
    mv	s3, a0
    bltu	a0, s9, .LBB13_1
# %bb.7:                                # %asmx_linux_errno.exit25
                                        #   in Loop: Header=BB13_4 Depth=1
    neg	s4, s3
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
    li	a2, 4
    mv	a0, s2
    mv	a1, s4
    call	append_host_pointer
    li	a0, 0
    beq	s3, s10, .LBB13_10
    j	.LBB13_2
.LBB13_8:                               # %next.378
                                        #   in Loop: Header=BB13_4 Depth=1
    bltu	a0, s9, .LBB13_1
# %bb.9:                                # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB13_4 Depth=1
    neg	s3, a0
    mv	s4, a0
    call	asmx_host_big_endian
    slli	a0, a0, 32
    srli	a3, a0, 32
    li	a2, 4
    mv	a0, s2
    mv	a1, s3
    call	append_host_pointer
    li	a0, 0
    bne	s4, s11, .LBB13_2
.LBB13_10:                              # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB13_4 Depth=1
    beqz	s7, .LBB13_2
# %bb.11:                               # %next.363.backedge
                                        #   in Loop: Header=BB13_4 Depth=1
    addi	s7, s7, -1
    j	.LBB13_4
.LBB13_12:
    mv	a0, s0
    j	.LBB13_2
.Lfunc_end13:
    .size	mkdtemp, .Lfunc_end13-mkdtemp
    .cfi_endproc
                                        # -- End function
    .type	linux_environment,@object       # @linux_environment
    .bss
    .globl	linux_environment
linux_environment:
    .zero	8
    .size	linux_environment, 8

    .type	linux_errno,@object             # @linux_errno
    .globl	linux_errno
linux_errno:
    .zero	4
    .size	linux_errno, 4

    .type	linux_random,@object            # @linux_random
    .globl	linux_random
linux_random:
    .zero	8
    .size	linux_random, 8

    .type	linux_path_name,@object         # @linux_path_name
    .section	.rodata,"a",@progbits
    .globl	linux_path_name
linux_path_name:
    .asciz	"PATH"
    .size	linux_path_name, 5

    .type	linux_default_path,@object      # @linux_default_path
    .globl	linux_default_path
linux_default_path:
    .asciz	"/bin:/usr/bin"
    .size	linux_default_path, 14

    .type	linux_temp_alphabet,@object     # @linux_temp_alphabet
    .globl	linux_temp_alphabet
linux_temp_alphabet:
    .asciz	"0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_-"
    .size	linux_temp_alphabet, 65

    .section	".note.GNU-stack","",@progbits
