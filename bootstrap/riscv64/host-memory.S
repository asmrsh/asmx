    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	malloc                          # -- Begin function malloc
    .p2align	1
    .type	malloc,@function
malloc:                                 # @malloc
    .cfi_startproc
# %bb.0:                                # %entry
    li	a1, -17
    bgeu	a1, a0, .LBB0_2
# %bb.1:
    li	a0, 0
    ret
.LBB0_2:                                # %next.7
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    addi	s0, a0, 16
    li	a0, 4
    li	a3, 3
    li	a4, 34
    li	a5, -1
    li	a1, 0
    mv	a2, s0
    li	a6, 0
    call	asmx_linux_call
    mv	s1, a0
    call	asmx_linux_errno
    beqz	a0, .LBB0_4
# %bb.3:
    li	a0, 0
    j	.LBB0_5
.LBB0_4:                                # %next.21
    srli	a0, s0, 8
    srli	a1, s0, 16
    srli	a2, s0, 24
    srli	a3, s0, 32
    srli	a4, s0, 40
    srli	a5, s0, 48
    srli	a6, s0, 56
    sb	a3, 4(s1)
    sb	a4, 5(s1)
    sb	a5, 6(s1)
    sb	a6, 7(s1)
    sb	s0, 0(s1)
    sb	a0, 1(s1)
    sb	a1, 2(s1)
    sb	a2, 3(s1)
    addi	a0, s1, 16
.LBB0_5:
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
    .size	malloc, .Lfunc_end0-malloc
    .cfi_endproc
                                        # -- End function
    .globl	free                            # -- Begin function free
    .p2align	1
    .type	free,@function
free:                                   # @free
    .cfi_startproc
# %bb.0:                                # %entry
    beqz	a0, .LBB1_2
# %bb.1:                                # %next.32
    lbu	a1, -15(a0)
    lbu	a2, -11(a0)
    lbu	a3, -12(a0)
    lbu	a4, -16(a0)
    lbu	a5, -14(a0)
    lbu	a6, -13(a0)
    lbu	a7, -10(a0)
    lbu	t0, -9(a0)
    slli	a1, a1, 8
    slli	a2, a2, 8
    or	a4, a4, a1
    or	a2, a2, a3
    addi	a1, a0, -16
    slli	a5, a5, 16
    slli	a7, a7, 16
    slli	t0, t0, 24
    slli	a6, a6, 24
    or	a0, t0, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a3, a3, a4
    slli	a0, a0, 32
    or	a2, a0, a3
    li	a0, 5
    li	a3, 0
    li	a4, 0
    li	a5, 0
    li	a6, 0
    tail	asmx_linux_call
.LBB1_2:                                # %bb.done
    ret
.Lfunc_end1:
    .size	free, .Lfunc_end1-free
    .cfi_endproc
                                        # -- End function
    .globl	asmx_size_product               # -- Begin function asmx_size_product
    .p2align	1
    .type	asmx_size_product,@function
asmx_size_product:                      # @asmx_size_product
# %bb.0:                                # %entry
    srli	a2, a0, 32
    srli	a3, a1, 32
    snez	a4, a2
    snez	a5, a3
    and	a4, a4, a5
    bnez	a4, .LBB2_3
# %bb.1:                                # %next.57
    slli	a4, a0, 32
    slli	a5, a1, 32
    srli	a4, a4, 32
    srli	a5, a5, 32
    mul	a2, a5, a2
    mul	a3, a3, a4
    or	a6, a2, a3
    srli	a6, a6, 32
    bnez	a6, .LBB2_3
# %bb.2:                                # %next.77
    mul	a4, a5, a4
    mul	a0, a1, a0
    srli	a4, a4, 32
    add	a2, a2, a3
    add	a2, a2, a4
    srli	a2, a2, 32
    snez	a1, a2
    addi	a1, a1, -1
    and	a0, a0, a1
    ret
.LBB2_3:
    li	a0, 0
    ret
.Lfunc_end2:
    .size	asmx_size_product, .Lfunc_end2-asmx_size_product
                                        # -- End function
    .globl	calloc                          # -- Begin function calloc
    .p2align	1
    .type	calloc,@function
calloc:                                 # @calloc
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
    .cfi_remember_state
    srli	a2, a0, 32
    srli	a3, a1, 32
    snez	a4, a2
    snez	a5, a3
    and	a4, a4, a5
    bnez	a4, .LBB3_3
# %bb.1:                                # %next.57.i
    slli	a4, a0, 32
    slli	a5, a1, 32
    srli	a4, a4, 32
    srli	a5, a5, 32
    mul	a2, a5, a2
    mul	a3, a3, a4
    or	a6, a2, a3
    srli	a6, a6, 32
    bnez	a6, .LBB3_3
# %bb.2:                                # %next.77.i
    mul	a4, a5, a4
    mul	a5, a1, a0
    srli	a4, a4, 32
    add	a2, a2, a3
    add	a2, a2, a4
    srli	a2, a2, 32
    snez	a2, a2
    addi	a2, a2, -1
    and	s0, a2, a5
    bnez	a0, .LBB3_4
    j	.LBB3_6
.LBB3_3:
    li	s0, 0
    beqz	a0, .LBB3_6
.LBB3_4:                                # %asmx_size_product.exit
    beqz	a1, .LBB3_6
# %bb.5:                                # %asmx_size_product.exit
    beqz	s0, .LBB3_8
.LBB3_6:                                # %next.116
    li	a0, -17
    bltu	a0, s0, .LBB3_8
# %bb.7:                                # %next.7.i
    addi	s0, s0, 16
    li	a0, 4
    li	a3, 3
    li	a4, 34
    li	a5, -1
    li	a1, 0
    mv	a2, s0
    li	a6, 0
    call	asmx_linux_call
    mv	s1, a0
    call	asmx_linux_errno
    beqz	a0, .LBB3_10
.LBB3_8:
    li	a0, 0
.LBB3_9:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.LBB3_10:                               # %next.21.i
    .cfi_restore_state
    srli	a0, s0, 8
    srli	a1, s0, 16
    srli	a2, s0, 24
    srli	a3, s0, 32
    srli	a4, s0, 40
    srli	a5, s0, 48
    srli	a6, s0, 56
    sb	a3, 4(s1)
    sb	a4, 5(s1)
    sb	a5, 6(s1)
    sb	a6, 7(s1)
    sb	s0, 0(s1)
    sb	a0, 1(s1)
    sb	a1, 2(s1)
    sb	a2, 3(s1)
    addi	a0, s1, 16
    j	.LBB3_9
.Lfunc_end3:
    .size	calloc, .Lfunc_end3-calloc
    .cfi_endproc
                                        # -- End function
    .globl	memcpy                          # -- Begin function memcpy
    .p2align	1
    .type	memcpy,@function
memcpy:                                 # @memcpy
# %bb.0:                                # %entry
    beqz	a2, .LBB4_3
# %bb.1:                                # %next.130.preheader
    add	a2, a2, a0
    mv	a3, a0
.LBB4_2:                                # %next.130
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a1)
    sb	a4, 0(a3)
    addi	a3, a3, 1
    addi	a1, a1, 1
    bne	a3, a2, .LBB4_2
.LBB4_3:                                # %bb.done
    ret
.Lfunc_end4:
    .size	memcpy, .Lfunc_end4-memcpy
                                        # -- End function
    .globl	memset                          # -- Begin function memset
    .p2align	1
    .type	memset,@function
memset:                                 # @memset
# %bb.0:                                # %entry
    beqz	a2, .LBB5_3
# %bb.1:                                # %next.149.lr.ph
    slli	a1, a1, 56
    srai	a1, a1, 56
    add	a2, a2, a0
    mv	a3, a0
.LBB5_2:                                # %next.149
                                        # =>This Inner Loop Header: Depth=1
    sb	a1, 0(a3)
    addi	a3, a3, 1
    bne	a3, a2, .LBB5_2
.LBB5_3:                                # %bb.done
    ret
.Lfunc_end5:
    .size	memset, .Lfunc_end5-memset
                                        # -- End function
    .globl	strlen                          # -- Begin function strlen
    .p2align	1
    .type	strlen,@function
strlen:                                 # @strlen
# %bb.0:                                # %entry
    li	a1, 0
.LBB6_1:                                # %bb.loop
                                        # =>This Inner Loop Header: Depth=1
    add	a2, a0, a1
    lbu	a2, 0(a2)
    addi	a1, a1, 1
    bnez	a2, .LBB6_1
# %bb.2:                                # %bb.done
    addi	a0, a1, -1
    ret
.Lfunc_end6:
    .size	strlen, .Lfunc_end6-strlen
                                        # -- End function
    .globl	strdup                          # -- Begin function strdup
    .p2align	1
    .type	strdup,@function
strdup:                                 # @strdup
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
    li	s3, 0
.LBB7_1:                                # %bb.loop.i
                                        # =>This Inner Loop Header: Depth=1
    mv	s2, s3
    add	a1, a0, s3
    lbu	a1, 0(a1)
    addi	s3, s3, 1
    bnez	a1, .LBB7_1
# %bb.2:                                # %strlen.exit
    li	a1, -17
    bltu	a1, s3, .LBB7_4
# %bb.3:                                # %next.7.i
    mv	s4, a0
    addi	s0, s2, 17
    li	a0, 4
    li	a3, 3
    li	a4, 34
    li	a5, -1
    li	a1, 0
    mv	a2, s0
    li	a6, 0
    call	asmx_linux_call
    mv	s1, a0
    call	asmx_linux_errno
    beqz	a0, .LBB7_6
.LBB7_4:
    li	a0, 0
.LBB7_5:                                # %bb.done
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
.LBB7_6:                                # %malloc.exit
    .cfi_restore_state
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    srli	a0, s0, 32
    srli	a4, s0, 40
    srli	a5, s0, 48
    srli	a6, s0, 56
    sb	a0, 4(s1)
    sb	a4, 5(s1)
    sb	a5, 6(s1)
    sb	a6, 7(s1)
    addi	a0, s1, 16
    sb	s0, 0(s1)
    sb	a1, 1(s1)
    sb	a2, 2(s1)
    sb	a3, 3(s1)
    beqz	a0, .LBB7_5
# %bb.7:                                # %next.178
    beqz	s3, .LBB7_5
# %bb.8:                                # %next.130.i.preheader
    add	a1, s2, s1
    addi	a1, a1, 17
    mv	a2, a0
.LBB7_9:                                # %next.130.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(s4)
    sb	a3, 0(a2)
    addi	a2, a2, 1
    addi	s4, s4, 1
    bne	a2, a1, .LBB7_9
    j	.LBB7_5
.Lfunc_end7:
    .size	strdup, .Lfunc_end7-strdup
    .cfi_endproc
                                        # -- End function
    .globl	strncmp                         # -- Begin function strncmp
    .p2align	1
    .type	strncmp,@function
strncmp:                                # @strncmp
# %bb.0:                                # %entry
    beqz	a2, .LBB8_5
# %bb.1:                                # %next.195.preheader
    addi	a3, a2, -1
.LBB8_2:                                # %next.195
                                        # =>This Inner Loop Header: Depth=1
    lbu	a5, 0(a0)
    lbu	a2, 0(a1)
    bne	a5, a2, .LBB8_6
# %bb.3:                                # %next.206
                                        #   in Loop: Header=BB8_2 Depth=1
    li	a2, 0
    beqz	a5, .LBB8_5
# %bb.4:                                # %next.206
                                        #   in Loop: Header=BB8_2 Depth=1
    mv	a4, a3
    addi	a3, a3, -1
    addi	a1, a1, 1
    addi	a0, a0, 1
    bnez	a4, .LBB8_2
.LBB8_5:                                # %common.ret
    mv	a0, a2
    ret
.LBB8_6:                                # %bb.result
    sub	a0, a5, a2
    ret
.Lfunc_end8:
    .size	strncmp, .Lfunc_end8-strncmp
                                        # -- End function
    .globl	strchr                          # -- Begin function strchr
    .p2align	1
    .type	strchr,@function
strchr:                                 # @strchr
# %bb.0:                                # %entry
    lbu	a2, 0(a0)
    zext.b	a1, a1
    beq	a2, a1, .LBB9_4
# %bb.1:                                # %next.224.preheader
    addi	a3, a0, 1
.LBB9_2:                                # %next.224
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a2, a2
    beqz	a2, .LBB9_5
# %bb.3:                                # %bb.loop
                                        #   in Loop: Header=BB9_2 Depth=1
    mv	a0, a3
    lbu	a2, 0(a3)
    addi	a3, a3, 1
    bne	a2, a1, .LBB9_2
.LBB9_4:                                # %common.ret
    ret
.LBB9_5:
    li	a0, 0
    ret
.Lfunc_end9:
    .size	strchr, .Lfunc_end9-strchr
                                        # -- End function
    .globl	strcspn                         # -- Begin function strcspn
    .p2align	1
    .type	strcspn,@function
strcspn:                                # @strcspn
# %bb.0:                                # %entry
    lbu	a5, 0(a0)
    beqz	a5, .LBB10_6
# %bb.1:                                # %next.238.lr.ph
    mv	a2, a0
    li	a0, 0
    lbu	a3, 0(a1)
    addi	a1, a1, 1
    zext.b	a4, a3
.LBB10_2:                               # %next.238
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB10_3 Depth 2
    zext.b	a5, a5
    mv	a6, a1
    mv	a7, a3
    beq	a4, a5, .LBB10_7
.LBB10_3:                               # %next.224.i
                                        #   Parent Loop BB10_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    zext.b	a7, a7
    beqz	a7, .LBB10_5
# %bb.4:                                # %bb.loop.i
                                        #   in Loop: Header=BB10_3 Depth=2
    lbu	a7, 0(a6)
    addi	a6, a6, 1
    bne	a7, a5, .LBB10_3
    j	.LBB10_7
.LBB10_5:                               # %next.245
                                        #   in Loop: Header=BB10_2 Depth=1
    addi	a0, a0, 1
    add	a5, a0, a2
    lbu	a5, 0(a5)
    bnez	a5, .LBB10_2
    j	.LBB10_7
.LBB10_6:
    li	a0, 0
.LBB10_7:                               # %bb.done
    ret
.Lfunc_end10:
    .size	strcspn, .Lfunc_end10-strcspn
                                        # -- End function
    .globl	strstr                          # -- Begin function strstr
    .p2align	1
    .type	strstr,@function
strstr:                                 # @strstr
# %bb.0:                                # %entry
    li	a2, 2
    mv	a3, a1
.LBB11_1:                               # %bb.loop.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a3)
    addi	a2, a2, -1
    addi	a3, a3, 1
    bnez	a4, .LBB11_1
# %bb.2:                                # %strlen.exit
    li	a3, 1
    bne	a2, a3, .LBB11_4
.LBB11_3:                               # %common.ret
    ret
.LBB11_4:                               # %bb.loop.preheader
    lbu	a3, 0(a0)
    beqz	a3, .LBB11_12
# %bb.5:                                # %next.195.i.preheader.preheader
    neg	a2, a2
    mv	a3, a0
.LBB11_6:                               # %next.195.i.preheader
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB11_7 Depth 2
    mv	a0, a3
    mv	a4, a1
    mv	a5, a2
.LBB11_7:                               # %next.195.i
                                        #   Parent Loop BB11_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a6, 0(a0)
    lbu	a7, 0(a4)
    bne	a6, a7, .LBB11_10
# %bb.8:                                # %next.206.i
                                        #   in Loop: Header=BB11_7 Depth=2
    beqz	a5, .LBB11_11
# %bb.9:                                # %next.206.i
                                        #   in Loop: Header=BB11_7 Depth=2
    addi	a5, a5, -1
    addi	a4, a4, 1
    addi	a0, a0, 1
    bnez	a6, .LBB11_7
    j	.LBB11_11
.LBB11_10:                              # %next.269
                                        #   in Loop: Header=BB11_6 Depth=1
    li	a0, 0
    lbu	a4, 1(a3)
    addi	a3, a3, 1
    bnez	a4, .LBB11_6
    j	.LBB11_3
.LBB11_11:                              # %bb.done.loopexit
    mv	a0, a3
    ret
.LBB11_12:
    li	a0, 0
    ret
.Lfunc_end11:
    .size	strstr, .Lfunc_end11-strstr
                                        # -- End function
    .globl	asmx_host_big_endian            # -- Begin function asmx_host_big_endian
    .p2align	1
    .type	asmx_host_big_endian,@function
asmx_host_big_endian:                   # @asmx_host_big_endian
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    call	asmx_host_assets
    lbu	a0, 36(a0)
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end12:
    .size	asmx_host_big_endian, .Lfunc_end12-asmx_host_big_endian
    .cfi_endproc
                                        # -- End function
    .globl	htonl                           # -- Begin function htonl
    .p2align	1
    .type	htonl,@function
htonl:                                  # @htonl
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
    call	asmx_host_assets
    lbu	a0, 36(a0)
    bnez	a0, .LBB13_2
# %bb.1:
    lui	a0, 16
    srli	a1, s0, 8
    addi	a0, a0, -256
    and	a1, a1, a0
    srliw	a2, s0, 24
    and	a0, a0, s0
    slli	a0, a0, 8
    slliw	a3, s0, 24
    or	a1, a1, a2
    or	a0, a0, a3
    or	s0, a0, a1
.LBB13_2:                               # %entry
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end13:
    .size	htonl, .Lfunc_end13-htonl
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
