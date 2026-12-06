    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function symbol_hash
.LCPI0_0:
    .quad	-3750763034362895579            # 0xcbf29ce484222325
    .text
    .globl	symbol_hash
    .p2align	1
    .type	symbol_hash,@function
symbol_hash:                            # @symbol_hash
# %bb.0:                                # %entry
    mv	a1, a0
    lbu	a2, 0(a0)
.Lpcrel_hi0:
    auipc	a0, %pcrel_hi(.LCPI0_0)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    beqz	a2, .LBB0_3
# %bb.1:                                # %next.4.preheader
    li	a3, 1
    slli	a3, a3, 40
    addi	a1, a1, 1
    addi	a3, a3, 435
.LBB0_2:                                # %next.4
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a2, a2
    xor	a0, a0, a2
    mul	a0, a0, a3
    lbu	a2, 0(a1)
    addi	a1, a1, 1
    bnez	a2, .LBB0_2
.LBB0_3:                                # %bb.done
    ret
.Lfunc_end0:
    .size	symbol_hash, .Lfunc_end0-symbol_hash
                                        # -- End function
    .globl	symbol_bucket                   # -- Begin function symbol_bucket
    .p2align	1
    .type	symbol_bucket,@function
symbol_bucket:                          # @symbol_bucket
# %bb.0:                                # %entry
    lbu	a2, 9(a0)
    lbu	a3, 10(a0)
    lbu	a4, 13(a0)
    lbu	a5, 8(a0)
    lbu	a6, 11(a0)
    lbu	a7, 12(a0)
    lbu	t0, 14(a0)
    lbu	t1, 15(a0)
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 8
    or	a2, a2, a5
    slli	a6, a6, 24
    or	a4, a4, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    lbu	a7, 1(a0)
    or	a3, a6, a3
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    lbu	a3, 0(a0)
    lbu	a5, 2(a0)
    lbu	a6, 3(a0)
    slli	a7, a7, 8
    lbu	t0, 4(a0)
    lbu	t1, 5(a0)
    lbu	t2, 6(a0)
    lbu	a0, 7(a0)
    or	a2, a2, a4
    or	a3, a7, a3
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a6, a5
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	a0, a0, 24
    or	a5, t1, t0
    or	a0, a0, t2
    or	a3, a3, a4
    or	a0, a0, a5
    slli	a0, a0, 32
    and	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 3
    add	a0, a0, a1
    ret
.Lfunc_end1:
    .size	symbol_bucket, .Lfunc_end1-symbol_bucket
                                        # -- End function
    .globl	symbol_link                     # -- Begin function symbol_link
    .p2align	1
    .type	symbol_link,@function
symbol_link:                            # @symbol_link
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
    mv	s0, a2
    lbu	a2, 9(a1)
    lbu	a3, 10(a1)
    lbu	a4, 13(a1)
    lbu	a5, 8(a1)
    lbu	a6, 11(a1)
    lbu	a7, 12(a1)
    lbu	t0, 14(a1)
    lbu	t1, 15(a1)
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 8
    or	a2, a2, a5
    slli	a6, a6, 24
    or	a4, a4, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    lbu	a7, 1(a1)
    or	a3, a6, a3
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    lbu	a3, 0(a1)
    lbu	a5, 2(a1)
    lbu	a6, 3(a1)
    slli	a7, a7, 8
    lbu	t0, 4(a1)
    lbu	t1, 5(a1)
    lbu	t2, 6(a1)
    lbu	a1, 7(a1)
    or	a2, a2, a4
    or	a3, a7, a3
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a6, a5
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	a1, a1, 24
    or	a5, t1, t0
    or	a1, a1, t2
    or	a3, a3, a4
    or	a1, a1, a5
    slli	a1, a1, 32
    and	a2, a2, s0
    or	a1, a1, a3
    slli	a2, a2, 3
    add	s1, a2, a1
    lbu	a1, 1(s1)
    lbu	a2, 0(s1)
    lbu	a3, 5(s1)
    lbu	a4, 6(s1)
    lbu	a5, 7(s1)
    lbu	a6, 4(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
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
    or	s3, a2, a1
    beqz	s3, .LBB2_5
# %bb.1:                                # %next.41.preheader
    mv	s2, a0
    j	.LBB2_3
.LBB2_2:                                # %bb.advance
                                        #   in Loop: Header=BB2_3 Depth=1
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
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
    addi	s1, s3, 8
    or	s3, a2, a0
    beqz	s3, .LBB2_5
.LBB2_3:                                # %next.41
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 17(s3)
    lbu	a1, 16(s3)
    lbu	a2, 21(s3)
    lbu	a3, 22(s3)
    lbu	a4, 23(s3)
    lbu	a5, 20(s3)
    lbu	a6, 18(s3)
    lbu	a7, 19(s3)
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
    bne	a0, s0, .LBB2_2
# %bb.4:                                # %next.48
                                        #   in Loop: Header=BB2_3 Depth=1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    mv	a1, s2
    call	asmx_streq
    beqz	a0, .LBB2_2
.LBB2_5:                                # %bb.found
    mv	a0, s1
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
.Lfunc_end2:
    .size	symbol_link, .Lfunc_end2-symbol_link
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function asmx_symbols_find
.LCPI3_0:
    .quad	-3750763034362895579            # 0xcbf29ce484222325
    .text
    .globl	asmx_symbols_find
    .p2align	1
    .type	asmx_symbols_find,@function
asmx_symbols_find:                      # @asmx_symbols_find
    .cfi_startproc
# %bb.0:                                # %entry
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    beqz	a1, .LBB3_12
# %bb.1:                                # %next.67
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
    lbu	a0, 0(a0)
.Lpcrel_hi1:
    auipc	a2, %pcrel_hi(.LCPI3_0)
    ld	s1, %pcrel_lo(.Lpcrel_hi1)(a2)
    beqz	a0, .LBB3_4
# %bb.2:                                # %next.4.i.preheader
    li	a2, 1
    slli	a3, a2, 40
    addi	a2, s0, 1
    addi	a3, a3, 435
.LBB3_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a0, a0
    xor	a0, a0, s1
    mul	s1, a0, a3
    lbu	a0, 0(a2)
    addi	a2, a2, 1
    bnez	a0, .LBB3_3
.LBB3_4:                                # %symbol_hash.exit
    lbu	a0, 9(a1)
    lbu	a2, 10(a1)
    lbu	a3, 13(a1)
    lbu	a4, 8(a1)
    lbu	a5, 11(a1)
    lbu	a6, 12(a1)
    lbu	a7, 14(a1)
    lbu	t0, 15(a1)
    slli	a0, a0, 8
    slli	a2, a2, 16
    slli	a3, a3, 8
    or	a0, a0, a4
    slli	a5, a5, 24
    or	a3, a3, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
    lbu	a6, 1(a1)
    or	a2, a2, a5
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    lbu	a2, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 3(a1)
    slli	a6, a6, 8
    lbu	a7, 4(a1)
    lbu	t0, 5(a1)
    lbu	t1, 6(a1)
    lbu	a1, 7(a1)
    or	a0, a0, a3
    or	a2, a6, a2
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	a1, a1, 24
    or	a3, t0, a7
    or	a1, a1, t1
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a1, a1, 32
    and	a0, a0, s1
    or	a1, a1, a2
    slli	a0, a0, 3
    add	s2, a0, a1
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
    j	.LBB3_6
.LBB3_5:                                # %bb.advance.i
                                        #   in Loop: Header=BB3_6 Depth=1
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 13(s3)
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
    addi	s2, s3, 8
.LBB3_6:                                # %symbol_hash.exit
                                        # =>This Inner Loop Header: Depth=1
    or	s3, a2, a0
    beqz	s3, .LBB3_10
# %bb.7:                                # %next.41.i
                                        #   in Loop: Header=BB3_6 Depth=1
    lbu	a0, 17(s3)
    lbu	a1, 16(s3)
    lbu	a2, 21(s3)
    lbu	a3, 22(s3)
    lbu	a4, 23(s3)
    lbu	a5, 20(s3)
    lbu	a6, 18(s3)
    lbu	a7, 19(s3)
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
    bne	a0, s1, .LBB3_5
# %bb.8:                                # %next.48.i
                                        #   in Loop: Header=BB3_6 Depth=1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    call	asmx_streq
    beqz	a0, .LBB3_5
# %bb.9:                                # %next.48.i.symbol_link.exit.loopexit_crit_edge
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
    j	.LBB3_11
.LBB3_10:
    li	a0, 0
.LBB3_11:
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
.LBB3_12:
    li	a0, 0
    ret
.Lfunc_end3:
    .size	asmx_symbols_find, .Lfunc_end3-asmx_symbols_find
    .cfi_endproc
                                        # -- End function
    .globl	symbol_table                    # -- Begin function symbol_table
    .p2align	1
    .type	symbol_table,@function
symbol_table:                           # @symbol_table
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
    li	a0, 1
    li	a1, 24
    call	calloc
    beqz	a0, .LBB4_4
# %bb.1:                                # %next.88
    mv	s1, a0
    li	a0, 8
    li	a1, 8
    call	calloc
    beqz	a0, .LBB4_3
# %bb.2:                                # %next.93
    mv	a1, a0
    mv	a0, s1
    srli	a2, s1, 8
    srli	a3, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    srli	t1, a1, 8
    srli	t2, a1, 16
    srli	t3, a1, 24
    srli	t4, a1, 32
    srli	t5, a1, 40
    srli	t6, a1, 48
    srli	s1, a1, 56
    sb	t4, 4(a0)
    sb	t5, 5(a0)
    sb	t6, 6(a0)
    sb	s1, 7(a0)
    sb	a1, 0(a0)
    sb	t1, 1(a0)
    sb	t2, 2(a0)
    sb	t3, 3(a0)
    sb	zero, 12(a0)
    sb	zero, 13(a0)
    sb	zero, 14(a0)
    sb	zero, 15(a0)
    li	a1, 7
    sb	a1, 8(a0)
    sb	zero, 9(a0)
    sb	zero, 10(a0)
    sb	zero, 11(a0)
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	a0, 0(s0)
    sb	a2, 1(s0)
    sb	a3, 2(s0)
    sb	a4, 3(s0)
    j	.LBB4_4
.LBB4_3:                                # %bb.release
    mv	a0, s1
    call	free
    li	a0, 0
.LBB4_4:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	symbol_table, .Lfunc_end4-symbol_table
    .cfi_endproc
                                        # -- End function
    .globl	symbol_grow                     # -- Begin function symbol_grow
    .p2align	1
    .type	symbol_grow,@function
symbol_grow:                            # @symbol_grow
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
    lui	a1, 131072
    addi	a1, a1, -2
    bltu	a1, s0, .LBB5_6
# %bb.1:                                # %next.112
    mv	s1, a0
    slli	s2, s0, 1
    addi	a0, s2, 2
    li	a1, 8
    call	calloc
    beqz	a0, .LBB5_6
# %bb.2:                                # %next.122
    li	a2, 0
    lbu	a1, 1(s1)
    lbu	a3, 0(s1)
    srli	a4, a0, 56
    srli	a5, a0, 48
    srli	a6, a0, 40
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
    lbu	t1, 5(s1)
    slli	a1, a1, 8
    or	a1, a1, a3
    lbu	a3, 4(s1)
    lbu	t2, 6(s1)
    lbu	t3, 7(s1)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a7, t0, a7
    slli	t1, t1, 8
    srli	t0, a0, 32
    or	a3, t1, a3
    slli	t2, t2, 16
    slli	t3, t3, 24
    srli	t1, a0, 24
    or	t2, t3, t2
    srli	t3, a0, 16
    or	a3, t2, a3
    or	a1, a7, a1
    slli	a3, a3, 32
    srli	a7, a0, 8
    mv	t2, a0
    or	a0, a3, a1
    sb	t2, 0(s1)
    sb	a7, 1(s1)
    sb	t3, 2(s1)
    sb	t1, 3(s1)
    sb	t0, 4(s1)
    sb	a6, 5(s1)
    sb	a5, 6(s1)
    sb	a4, 7(s1)
    ori	a1, s2, 1
    srli	a3, s0, 7
    srli	a4, s0, 15
    srli	a5, s0, 23
    sb	zero, 12(s1)
    sb	zero, 13(s1)
    sb	zero, 14(s1)
    sb	zero, 15(s1)
    sb	a1, 8(s1)
    sb	a3, 9(s1)
    sb	a4, 10(s1)
    sb	a5, 11(s1)
    j	.LBB5_4
.LBB5_3:                                # %bb.advance
                                        #   in Loop: Header=BB5_4 Depth=1
    addi	a2, a1, 1
    beq	a1, s0, .LBB5_7
.LBB5_4:                                # %next.137
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_5 Depth 2
    mv	a1, a2
    slli	a2, a2, 3
    add	a2, a2, a0
    lbu	a3, 1(a2)
    lbu	a4, 0(a2)
    lbu	a5, 5(a2)
    lbu	a6, 6(a2)
    lbu	a7, 7(a2)
    lbu	t0, 4(a2)
    lbu	t1, 2(a2)
    lbu	a2, 3(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    or	a2, a2, a4
    beqz	a2, .LBB5_3
.LBB5_5:                                # %next.144
                                        #   Parent Loop BB5_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a7, 9(a2)
    lbu	t0, 10(a2)
    lbu	t1, 11(a2)
    lbu	t2, 8(a2)
    srli	a3, a2, 56
    srli	a4, a2, 48
    srli	a5, a2, 40
    srli	a6, a2, 32
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	t3, 13(a2)
    lbu	t4, 14(a2)
    lbu	t5, 12(a2)
    lbu	t6, 15(a2)
    or	t2, a7, t2
    or	t0, t1, t0
    srli	a7, a2, 24
    or	t0, t0, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t6, t6, 24
    lbu	t1, 17(a2)
    or	t2, t3, t5
    or	t3, t6, t4
    lbu	t4, 16(a2)
    lbu	t5, 18(a2)
    lbu	t6, 19(a2)
    lbu	s2, 21(a2)
    slli	s3, t1, 8
    lbu	s4, 20(a2)
    lbu	s5, 22(a2)
    lbu	s6, 23(a2)
    or	t1, t3, t2
    or	t2, s3, t4
    slli	t5, t5, 16
    slli	s2, s2, 8
    slli	t6, t6, 24
    or	t3, s2, s4
    slli	s5, s5, 16
    slli	s6, s6, 24
    or	t4, s6, s5
    lbu	s2, 9(s1)
    or	t5, t6, t5
    or	t3, t4, t3
    or	t2, t5, t2
    slli	t3, t3, 32
    lbu	t4, 8(s1)
    lbu	t5, 10(s1)
    lbu	t6, 11(s1)
    slli	s2, s2, 8
    lbu	s3, 12(s1)
    lbu	s4, 13(s1)
    lbu	s5, 14(s1)
    lbu	s6, 15(s1)
    or	t2, t3, t2
    or	t3, s2, t4
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t4, t6, t5
    slli	s4, s4, 8
    slli	s5, s5, 16
    slli	s6, s6, 24
    lbu	t5, 0(s1)
    lbu	t6, 1(s1)
    or	s2, s4, s3
    or	s3, s6, s5
    or	t3, t4, t3
    or	t4, s3, s2
    slli	t4, t4, 32
    lbu	s2, 2(s1)
    lbu	s3, 3(s1)
    slli	t6, t6, 8
    or	t3, t4, t3
    or	t4, t6, t5
    lbu	t5, 4(s1)
    lbu	t6, 5(s1)
    lbu	s4, 6(s1)
    lbu	s5, 7(s1)
    slli	s2, s2, 16
    slli	s3, s3, 24
    srli	s6, a2, 16
    or	s2, s3, s2
    srli	s3, a2, 8
    slli	t6, t6, 8
    slli	s4, s4, 16
    slli	s5, s5, 24
    or	t5, t6, t5
    or	t6, s5, s4
    or	t4, s2, t4
    or	t5, t6, t5
    slli	t5, t5, 32
    and	t2, t3, t2
    or	t3, t5, t4
    slli	t2, t2, 3
    slli	t1, t1, 32
    add	t2, t2, t3
    or	t0, t1, t0
    lbu	t1, 4(t2)
    lbu	t3, 5(t2)
    lbu	t4, 6(t2)
    lbu	t5, 7(t2)
    lbu	t6, 0(t2)
    lbu	s2, 1(t2)
    lbu	s4, 2(t2)
    lbu	s5, 3(t2)
    sb	t1, 12(a2)
    sb	t3, 13(a2)
    sb	t4, 14(a2)
    sb	t5, 15(a2)
    sb	t6, 8(a2)
    sb	s2, 9(a2)
    sb	s4, 10(a2)
    sb	s5, 11(a2)
    sb	a2, 0(t2)
    sb	s3, 1(t2)
    sb	s6, 2(t2)
    sb	a7, 3(t2)
    sb	a6, 4(t2)
    sb	a5, 5(t2)
    sb	a4, 6(t2)
    sb	a3, 7(t2)
    mv	a2, t0
    bnez	t0, .LBB5_5
    j	.LBB5_3
.LBB5_6:                                # %bb.done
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
.LBB5_7:                                # %bb.release
    .cfi_restore_state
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
    tail	free
.Lfunc_end5:
    .size	symbol_grow, .Lfunc_end5-symbol_grow
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function asmx_symbols_insert
.LCPI6_0:
    .quad	-3750763034362895579            # 0xcbf29ce484222325
    .text
    .globl	asmx_symbols_insert
    .p2align	1
    .type	asmx_symbols_insert,@function
asmx_symbols_insert:                    # @asmx_symbols_insert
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
    .cfi_remember_state
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	t1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	s0, a3, a2
    mv	s1, a0
    beqz	s0, .LBB6_17
.LBB6_1:                                # %bb.search
    lbu	a0, 0(s1)
.Lpcrel_hi2:
    auipc	a1, %pcrel_hi(.LCPI6_0)
    ld	s2, %pcrel_lo(.Lpcrel_hi2)(a1)
    beqz	a0, .LBB6_4
# %bb.2:                                # %next.4.i.preheader
    li	a1, 1
    slli	a2, a1, 40
    addi	a1, s1, 1
    addi	a2, a2, 435
.LBB6_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a0, a0
    xor	a0, s2, a0
    mul	s2, a0, a2
    lbu	a0, 0(a1)
    addi	a1, a1, 1
    bnez	a0, .LBB6_3
.LBB6_4:                                # %symbol_hash.exit
    lbu	a0, 9(s0)
    lbu	a1, 10(s0)
    lbu	a2, 13(s0)
    lbu	a3, 8(s0)
    lbu	a4, 11(s0)
    lbu	a5, 12(s0)
    lbu	a6, 14(s0)
    lbu	a7, 15(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 8
    or	a0, a0, a3
    slli	a4, a4, 24
    or	a2, a2, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    lbu	a5, 1(s0)
    or	a1, a1, a4
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    lbu	a1, 0(s0)
    lbu	a3, 2(s0)
    lbu	a4, 3(s0)
    slli	a5, a5, 8
    lbu	a6, 4(s0)
    lbu	a7, 5(s0)
    lbu	t0, 6(s0)
    lbu	t1, 7(s0)
    or	a0, a0, a2
    or	a1, a1, a5
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, a6
    or	a4, t1, t0
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a2, a2, 32
    and	a0, a0, s2
    or	a1, a1, a2
    slli	a0, a0, 3
    add	s3, a0, a1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    j	.LBB6_6
.LBB6_5:                                # %bb.advance.i
                                        #   in Loop: Header=BB6_6 Depth=1
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    addi	s3, s4, 8
.LBB6_6:                                # %symbol_hash.exit
                                        # =>This Inner Loop Header: Depth=1
    or	s4, a2, a0
    beqz	s4, .LBB6_10
# %bb.7:                                # %next.41.i
                                        #   in Loop: Header=BB6_6 Depth=1
    lbu	a0, 17(s4)
    lbu	a1, 16(s4)
    lbu	a2, 21(s4)
    lbu	a3, 22(s4)
    lbu	a4, 23(s4)
    lbu	a5, 20(s4)
    lbu	a6, 18(s4)
    lbu	a7, 19(s4)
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
    bne	a0, s2, .LBB6_5
# %bb.8:                                # %next.48.i
                                        #   in Loop: Header=BB6_6 Depth=1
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
    mv	a1, s1
    call	asmx_streq
    beqz	a0, .LBB6_5
# %bb.9:                                # %symbol_link.exit
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    bnez	a0, .LBB6_22
.LBB6_10:                               # %next.191
    li	a0, 24
    call	malloc
    beqz	a0, .LBB6_22
# %bb.11:                               # %next.195
    lbu	a1, 9(s0)
    lbu	a2, 10(s0)
    lbu	a3, 11(s0)
    lbu	a4, 8(s0)
    lbu	a5, 13(s0)
    lbu	a6, 14(s0)
    lbu	a7, 15(s0)
    lbu	t0, 12(s0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    or	a2, a2, a3
    or	a4, a4, a5
    or	a1, a1, a2
    slli	a4, a4, 32
    lbu	a2, 16(s0)
    lbu	a3, 17(s0)
    lbu	a5, 20(s0)
    lbu	a6, 21(s0)
    lbu	a7, 22(s0)
    lbu	t0, 23(s0)
    or	s4, a4, a1
    lbu	a1, 18(s0)
    lbu	a4, 19(s0)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, a5
    or	a5, t0, a7
    slli	a1, a1, 16
    slli	a4, a4, 24
    or	a1, a1, a4
    or	a3, a3, a5
    or	a1, a1, a2
    slli	a3, a3, 32
    or	s3, a3, a1
    lui	a1, 131072
    sltu	a2, s4, s3
    addi	a1, a1, -2
    xori	a2, a2, 1
    sltu	a1, a1, s4
    or	a1, a1, a2
    bnez	a1, .LBB6_21
# %bb.12:                               # %next.112.i
    slli	s6, s4, 1
    addi	a2, s6, 2
    li	a1, 8
    mv	s5, a0
    mv	a0, a2
    call	calloc
    mv	a1, a0
    mv	a0, s5
    beqz	a1, .LBB6_21
# %bb.13:                               # %next.122.i
    li	a2, 0
    lbu	a0, 1(s0)
    lbu	a3, 0(s0)
    srli	a4, a1, 32
    srli	a5, a1, 8
    srli	a6, a1, 24
    lbu	a7, 2(s0)
    lbu	t0, 3(s0)
    lbu	t1, 5(s0)
    slli	a0, a0, 8
    or	a0, a0, a3
    lbu	a3, 4(s0)
    lbu	t2, 6(s0)
    lbu	t3, 7(s0)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a7, t0, a7
    slli	t1, t1, 8
    srli	t0, a1, 16
    or	a3, t1, a3
    slli	t2, t2, 16
    slli	t3, t3, 24
    srli	t1, a1, 40
    or	t2, t3, t2
    srli	t3, a1, 56
    or	a3, t2, a3
    or	a0, a7, a0
    slli	a3, a3, 32
    srli	a7, a1, 48
    or	a0, a0, a3
    sb	a4, 4(s0)
    sb	t1, 5(s0)
    sb	a7, 6(s0)
    sb	t3, 7(s0)
    sb	a1, 0(s0)
    sb	a5, 1(s0)
    sb	t0, 2(s0)
    sb	a6, 3(s0)
    ori	a1, s6, 1
    srli	a3, s4, 7
    srli	a4, s4, 15
    srli	a5, s4, 23
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    sb	a1, 8(s0)
    sb	a3, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
    j	.LBB6_15
.LBB6_14:                               # %bb.advance.i39
                                        #   in Loop: Header=BB6_15 Depth=1
    addi	a2, a1, 1
    beq	a1, s4, .LBB6_20
.LBB6_15:                               # %next.137.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_16 Depth 2
    mv	a1, a2
    slli	a2, a2, 3
    add	a2, a2, a0
    lbu	a3, 1(a2)
    lbu	a4, 0(a2)
    lbu	a5, 5(a2)
    lbu	a6, 6(a2)
    lbu	a7, 7(a2)
    lbu	t0, 4(a2)
    lbu	t1, 2(a2)
    lbu	a2, 3(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    or	a2, a2, a4
    beqz	a2, .LBB6_14
.LBB6_16:                               # %next.144.i
                                        #   Parent Loop BB6_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a7, 9(a2)
    lbu	t0, 10(a2)
    lbu	t1, 11(a2)
    lbu	t2, 8(a2)
    srli	a3, a2, 56
    srli	a4, a2, 48
    srli	a5, a2, 40
    srli	a6, a2, 32
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	t3, 13(a2)
    lbu	t4, 14(a2)
    lbu	t5, 12(a2)
    lbu	t6, 15(a2)
    or	t2, a7, t2
    or	t0, t1, t0
    srli	a7, a2, 24
    or	t0, t0, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t6, t6, 24
    lbu	t1, 17(a2)
    or	t2, t3, t5
    or	t3, t6, t4
    lbu	t4, 16(a2)
    lbu	t5, 18(a2)
    lbu	t6, 19(a2)
    lbu	s6, 21(a2)
    slli	s7, t1, 8
    lbu	s8, 20(a2)
    lbu	s9, 22(a2)
    lbu	s10, 23(a2)
    or	t1, t3, t2
    or	t2, s7, t4
    slli	t5, t5, 16
    slli	s6, s6, 8
    slli	t6, t6, 24
    or	t3, s6, s8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	t4, s10, s9
    lbu	s6, 9(s0)
    or	t5, t6, t5
    or	t3, t4, t3
    or	t2, t5, t2
    slli	t3, t3, 32
    lbu	t4, 8(s0)
    lbu	t5, 10(s0)
    lbu	t6, 11(s0)
    slli	s6, s6, 8
    lbu	s7, 12(s0)
    lbu	s8, 13(s0)
    lbu	s9, 14(s0)
    lbu	s10, 15(s0)
    or	t2, t3, t2
    or	t3, s6, t4
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t4, t6, t5
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    lbu	t5, 0(s0)
    lbu	t6, 1(s0)
    or	s6, s8, s7
    or	s7, s10, s9
    or	t3, t4, t3
    or	t4, s7, s6
    slli	t4, t4, 32
    lbu	s6, 2(s0)
    lbu	s7, 3(s0)
    slli	t6, t6, 8
    or	t3, t4, t3
    or	t4, t6, t5
    lbu	t5, 4(s0)
    lbu	t6, 5(s0)
    lbu	s8, 6(s0)
    lbu	s9, 7(s0)
    slli	s6, s6, 16
    slli	s7, s7, 24
    srli	s10, a2, 16
    or	s6, s7, s6
    srli	s7, a2, 8
    slli	t6, t6, 8
    slli	s8, s8, 16
    slli	s9, s9, 24
    or	t5, t6, t5
    or	t6, s9, s8
    or	t4, s6, t4
    or	t5, t6, t5
    slli	t5, t5, 32
    and	t2, t3, t2
    or	t3, t5, t4
    slli	t2, t2, 3
    slli	t1, t1, 32
    add	t2, t2, t3
    or	t0, t1, t0
    lbu	t1, 4(t2)
    lbu	t3, 5(t2)
    lbu	t4, 6(t2)
    lbu	t5, 7(t2)
    lbu	t6, 0(t2)
    lbu	s6, 1(t2)
    lbu	s8, 2(t2)
    lbu	s9, 3(t2)
    sb	t1, 12(a2)
    sb	t3, 13(a2)
    sb	t4, 14(a2)
    sb	t5, 15(a2)
    sb	t6, 8(a2)
    sb	s6, 9(a2)
    sb	s8, 10(a2)
    sb	s9, 11(a2)
    sb	a2, 0(t2)
    sb	s7, 1(t2)
    sb	s10, 2(t2)
    sb	a7, 3(t2)
    sb	a6, 4(t2)
    sb	a5, 5(t2)
    sb	a4, 6(t2)
    sb	a3, 7(t2)
    mv	a2, t0
    bnez	t0, .LBB6_16
    j	.LBB6_14
.LBB6_17:                               # %next.172
    mv	s2, a1
    li	a0, 1
    li	a1, 24
    call	calloc
    beqz	a0, .LBB6_22
# %bb.18:                               # %next.88.i
    mv	s0, a0
    li	a0, 8
    li	a1, 8
    call	calloc
    beqz	a0, .LBB6_23
# %bb.19:                               # %symbol_table.exit
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    srli	a4, s0, 32
    srli	a5, s0, 40
    srli	a6, s0, 48
    srli	a7, s0, 56
    srli	t0, a0, 8
    srli	t1, a0, 16
    srli	t2, a0, 24
    srli	t3, a0, 32
    srli	t4, a0, 40
    srli	t5, a0, 48
    srli	t6, a0, 56
    sb	t3, 4(s0)
    sb	t4, 5(s0)
    sb	t5, 6(s0)
    sb	t6, 7(s0)
    sb	a0, 0(s0)
    sb	t0, 1(s0)
    sb	t1, 2(s0)
    sb	t2, 3(s0)
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    li	a0, 7
    sb	a0, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    sb	a4, 4(s2)
    sb	a5, 5(s2)
    sb	a6, 6(s2)
    sb	a7, 7(s2)
    sb	s0, 0(s2)
    sb	a1, 1(s2)
    sb	a2, 2(s2)
    sb	a3, 3(s2)
    j	.LBB6_1
.LBB6_20:                               # %bb.release.i40
    call	free
    mv	a0, s5
.LBB6_21:                               # %bb.place
    srli	a1, s1, 8
    lbu	a2, 9(s0)
    lbu	a4, 8(s0)
    lbu	a5, 10(s0)
    lbu	a6, 11(s0)
    lbu	a7, 13(s0)
    lbu	t0, 12(s0)
    lbu	t1, 14(s0)
    lbu	t2, 15(s0)
    slli	a2, a2, 8
    srli	a3, s1, 32
    or	a2, a2, a4
    slli	a5, a5, 16
    slli	a7, a7, 8
    slli	a6, a6, 24
    or	a4, a7, t0
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t2, t1
    lbu	t0, 1(s0)
    or	a5, a6, a5
    or	a4, a7, a4
    or	a2, a2, a5
    slli	a4, a4, 32
    lbu	a5, 0(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
    slli	t0, t0, 8
    lbu	t1, 4(s0)
    lbu	t2, 5(s0)
    lbu	t3, 6(s0)
    lbu	t4, 7(s0)
    or	a2, a2, a4
    or	a4, t0, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a5, a7, a6
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	a6, t2, t1
    or	a7, t4, t3
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a5, a5, 32
    and	a2, a2, s2
    or	a4, a4, a5
    slli	a2, a2, 3
    srli	a5, s1, 40
    add	a2, a2, a4
    lbu	a4, 0(a2)
    lbu	a6, 1(a2)
    lbu	a7, 2(a2)
    lbu	t0, 3(a2)
    lbu	t1, 4(a2)
    lbu	t2, 5(a2)
    lbu	t3, 6(a2)
    lbu	t4, 7(a2)
    sb	a3, 4(a0)
    srli	a3, s1, 48
    sb	a5, 5(a0)
    srli	a5, s1, 16
    sb	a1, 1(a0)
    srli	a1, s1, 24
    sb	a5, 2(a0)
    sb	a1, 3(a0)
    sb	s1, 0(a0)
    srli	s1, s1, 56
    sb	a3, 6(a0)
    sb	s1, 7(a0)
    sb	t1, 12(a0)
    sb	t2, 13(a0)
    sb	t3, 14(a0)
    sb	t4, 15(a0)
    sb	a4, 8(a0)
    sb	a6, 9(a0)
    sb	a7, 10(a0)
    srli	a1, s2, 32
    sb	t0, 11(a0)
    srli	a3, s2, 40
    sb	a1, 20(a0)
    srli	a1, s2, 48
    sb	a3, 21(a0)
    srli	a3, s2, 56
    sb	a1, 22(a0)
    srli	a1, s2, 8
    sb	a3, 23(a0)
    srli	a3, s2, 16
    sb	a1, 17(a0)
    sb	s2, 16(a0)
    srli	a1, s2, 24
    sb	a3, 18(a0)
    srli	a3, a0, 32
    sb	a1, 19(a0)
    srli	a1, a0, 40
    sb	a3, 4(a2)
    srli	a3, a0, 48
    sb	a1, 5(a2)
    srli	a1, a0, 56
    sb	a3, 6(a2)
    srli	a3, a0, 8
    sb	a1, 7(a2)
    srli	a1, a0, 16
    sb	a3, 1(a2)
    srli	a3, a0, 24
    sb	a1, 2(a2)
    addi	s3, s3, 1
    sb	a0, 0(a2)
    sb	a3, 3(a2)
    srli	a1, s3, 32
    srli	a2, s3, 40
    sb	a1, 20(s0)
    srli	a1, s3, 48
    sb	a2, 21(s0)
    srli	a2, s3, 56
    sb	a1, 22(s0)
    srli	a1, s3, 8
    sb	a2, 23(s0)
    srli	a2, s3, 16
    sb	a1, 17(s0)
    sb	s3, 16(s0)
    srli	a1, s3, 24
    sb	a2, 18(s0)
    sb	a1, 19(s0)
.LBB6_22:                               # %common.ret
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
.LBB6_23:                               # %bb.release.i
    .cfi_restore_state
    mv	a0, s0
    call	free
    li	a0, 0
    j	.LBB6_22
.Lfunc_end6:
    .size	asmx_symbols_insert, .Lfunc_end6-asmx_symbols_insert
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function asmx_symbols_remove
.LCPI7_0:
    .quad	-3750763034362895579            # 0xcbf29ce484222325
    .text
    .globl	asmx_symbols_remove
    .p2align	1
    .type	asmx_symbols_remove,@function
asmx_symbols_remove:                    # @asmx_symbols_remove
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
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	s1, a3, a1
    beqz	s1, .LBB7_11
# %bb.1:                                # %next.241
    mv	s0, a0
    lbu	a0, 0(a0)
.Lpcrel_hi3:
    auipc	a1, %pcrel_hi(.LCPI7_0)
    ld	s2, %pcrel_lo(.Lpcrel_hi3)(a1)
    beqz	a0, .LBB7_4
# %bb.2:                                # %next.4.i.preheader
    li	a1, 1
    slli	a2, a1, 40
    addi	a1, s0, 1
    addi	a2, a2, 435
.LBB7_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    zext.b	a0, a0
    xor	a0, s2, a0
    mul	s2, a0, a2
    lbu	a0, 0(a1)
    addi	a1, a1, 1
    bnez	a0, .LBB7_3
.LBB7_4:                                # %symbol_hash.exit
    lbu	a0, 9(s1)
    lbu	a1, 10(s1)
    lbu	a2, 13(s1)
    lbu	a3, 8(s1)
    lbu	a4, 11(s1)
    lbu	a5, 12(s1)
    lbu	a6, 14(s1)
    lbu	a7, 15(s1)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 8
    or	a0, a0, a3
    slli	a4, a4, 24
    or	a2, a2, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    lbu	a5, 1(s1)
    or	a1, a1, a4
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    lbu	a1, 0(s1)
    lbu	a3, 2(s1)
    lbu	a4, 3(s1)
    slli	a5, a5, 8
    lbu	a6, 4(s1)
    lbu	a7, 5(s1)
    lbu	t0, 6(s1)
    lbu	t1, 7(s1)
    or	a0, a0, a2
    or	a1, a1, a5
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, a6
    or	a4, t1, t0
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a2, a2, 32
    and	a0, a0, s2
    or	a1, a1, a2
    slli	a0, a0, 3
    add	s3, a0, a1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    j	.LBB7_6
.LBB7_5:                                # %bb.advance.i
                                        #   in Loop: Header=BB7_6 Depth=1
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 13(s4)
    lbu	a3, 14(s4)
    lbu	a4, 15(s4)
    lbu	a5, 12(s4)
    lbu	a6, 10(s4)
    lbu	a7, 11(s4)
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
    addi	s3, s4, 8
.LBB7_6:                                # %symbol_hash.exit
                                        # =>This Inner Loop Header: Depth=1
    or	s4, a2, a0
    beqz	s4, .LBB7_11
# %bb.7:                                # %next.41.i
                                        #   in Loop: Header=BB7_6 Depth=1
    lbu	a0, 17(s4)
    lbu	a1, 16(s4)
    lbu	a2, 21(s4)
    lbu	a3, 22(s4)
    lbu	a4, 23(s4)
    lbu	a5, 20(s4)
    lbu	a6, 18(s4)
    lbu	a7, 19(s4)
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
    bne	a0, s2, .LBB7_5
# %bb.8:                                # %next.48.i
                                        #   in Loop: Header=BB7_6 Depth=1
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
    mv	a1, s0
    call	asmx_streq
    beqz	a0, .LBB7_5
# %bb.9:                                # %symbol_link.exit
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    beqz	a0, .LBB7_11
# %bb.10:                               # %next.255
    lbu	a1, 12(a0)
    lbu	a2, 13(a0)
    lbu	a3, 14(a0)
    lbu	a4, 15(a0)
    lbu	a5, 8(a0)
    lbu	a6, 9(a0)
    lbu	a7, 10(a0)
    lbu	t0, 11(a0)
    sb	a1, 4(s3)
    sb	a2, 5(s3)
    sb	a3, 6(s3)
    sb	a4, 7(s3)
    sb	a5, 0(s3)
    sb	a6, 1(s3)
    sb	a7, 2(s3)
    sb	t0, 3(s3)
    lbu	a1, 17(s1)
    lbu	a2, 16(s1)
    lbu	a3, 18(s1)
    lbu	a4, 19(s1)
    lbu	a5, 21(s1)
    lbu	a6, 22(s1)
    lbu	a7, 23(s1)
    lbu	t0, 20(s1)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a5, t0
    or	a5, a7, a6
    or	a3, a3, a4
    or	a2, a2, a5
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    addi	a1, a1, -1
    srli	a2, a1, 32
    srli	a3, a1, 8
    srli	a4, a1, 24
    srli	a5, a1, 16
    srli	a6, a1, 40
    srli	a7, a1, 56
    srli	t0, a1, 48
    sb	a2, 20(s1)
    sb	a6, 21(s1)
    sb	t0, 22(s1)
    sb	a7, 23(s1)
    sb	a1, 16(s1)
    sb	a3, 17(s1)
    sb	a5, 18(s1)
    sb	a4, 19(s1)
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
    tail	free
.LBB7_11:                               # %bb.done
    .cfi_restore_state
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
.Lfunc_end7:
    .size	asmx_symbols_remove, .Lfunc_end7-asmx_symbols_remove
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_discard            # -- Begin function asmx_symbols_discard
    .p2align	1
    .type	asmx_symbols_discard,@function
asmx_symbols_discard:                   # @asmx_symbols_discard
# %bb.0:                                # %entry
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	t1, 3(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	t0, a3, a2
    beqz	t0, .LBB8_8
# %bb.1:                                # %next.275
    addi	sp, sp, -128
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
    mv	s1, a1
    li	s4, 0
    sb	zero, 4(a0)
    sb	zero, 5(a0)
    sb	zero, 6(a0)
    sb	zero, 7(a0)
    sb	zero, 0(a0)
    sb	zero, 1(a0)
    sb	zero, 2(a0)
    sb	zero, 3(a0)
    lbu	a0, 1(t0)
    lbu	a1, 0(t0)
    lbu	a2, 2(t0)
    lbu	a3, 3(t0)
    lbu	a4, 5(t0)
    lbu	a5, 6(t0)
    lbu	a6, 7(t0)
    lbu	a7, 4(t0)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    lbu	a2, 8(t0)
    lbu	a3, 9(t0)
    lbu	a4, 12(t0)
    lbu	a5, 13(t0)
    lbu	a6, 14(t0)
    lbu	a7, 15(t0)
    or	a0, a0, a1
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    lbu	a0, 10(t0)
    sd	t0, 0(sp)                       # 8-byte Folded Spill
    lbu	a1, 11(t0)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    slli	a0, a0, 16
    slli	a1, a1, 24
    or	a0, a0, a1
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    li	s6, -1
    j	.LBB8_3
.LBB8_2:                                # %bb.advance
                                        #   in Loop: Header=BB8_3 Depth=1
    addi	s4, s4, 1
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    bltu	a0, s4, .LBB8_7
.LBB8_3:                                # %next.288
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_5 Depth 2
    slli	a0, s4, 3
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    add	a0, a0, a1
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
    bnez	s3, .LBB8_5
    j	.LBB8_2
.LBB8_4:                                # %bb.release_entry
                                        #   in Loop: Header=BB8_5 Depth=2
    slli	s5, s5, 8
    slli	s0, s0, 16
    slli	s2, s2, 24
    or	a0, s5, s8
    slli	s11, s11, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	a1, s11, s7
    or	a2, s10, s9
    or	a3, s2, s0
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s0, a1, a0
    mv	a0, s3
    call	free
    mv	s3, s0
    beqz	s0, .LBB8_2
.LBB8_5:                                # %next.295
                                        #   Parent Loop BB8_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	s8, 8(s3)
    lbu	s5, 9(s3)
    lbu	s0, 10(s3)
    lbu	s2, 11(s3)
    lbu	s7, 12(s3)
    lbu	s11, 13(s3)
    lbu	s9, 14(s3)
    lbu	s10, 15(s3)
    beq	s1, s6, .LBB8_4
# %bb.6:                                # %next.299
                                        #   in Loop: Header=BB8_5 Depth=2
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    sub	a0, a0, s1
    call	free
    j	.LBB8_4
.LBB8_7:                                # %bb.release
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    call	free
    ld	a0, 0(sp)                       # 8-byte Folded Reload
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
    addi	sp, sp, 128
    tail	free
.LBB8_8:                                # %bb.done
    ret
.Lfunc_end8:
    .size	asmx_symbols_discard, .Lfunc_end8-asmx_symbols_discard
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
