    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	rv_address_delimiter            # -- Begin function rv_address_delimiter
    .p2align	1
    .type	rv_address_delimiter,@function
rv_address_delimiter:                   # @rv_address_delimiter
# %bb.0:                                # %entry
    slli	a1, a1, 3
    add	a0, a0, a1
    lbu	a1, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	a0, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a0, a0, 24
    or	a0, a0, t0
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
    lbu	a0, 0(a0)
    xor	a0, a0, a2
    seqz	a0, a0
    ret
.Lfunc_end0:
    .size	rv_address_delimiter, .Lfunc_end0-rv_address_delimiter
                                        # -- End function
    .globl	asmx_address_register           # -- Begin function asmx_address_register
    .p2align	1
    .type	asmx_address_register,@function
asmx_address_register:                  # @asmx_address_register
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
    mv	s1, a1
    addi	s2, a0, 64
.LBB1_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    mv	s0, s2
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
    or	s2, a2, a0
    beqz	s2, .LBB1_3
# %bb.2:                                # %next.22
                                        #   in Loop: Header=BB1_1 Depth=1
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB1_1
    j	.LBB1_4
.LBB1_3:
    li	s0, 0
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
    .size	asmx_address_register, .Lfunc_end1-asmx_address_register
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_discard              # -- Begin function rv_address_discard
    .p2align	1
    .type	rv_address_discard,@function
rv_address_discard:                     # @rv_address_discard
# %bb.0:                                # %entry
    addi	sp, sp, -32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    mv	s0, a0
    lbu	a0, 17(a0)
    lbu	a1, 18(s0)
    lbu	a2, 16(s0)
    lbu	a3, 19(s0)
    lbu	a4, 20(s0)
    lbu	a5, 21(s0)
    lbu	a6, 22(s0)
    lbu	a7, 23(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a3, a3, 24
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a5, a5, 8
    or	a0, a0, a1
    lbu	a1, 25(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 24(s0)
    lbu	a5, 26(s0)
    lbu	a6, 27(s0)
    slli	a1, a1, 8
    lbu	a7, 28(s0)
    lbu	t0, 29(s0)
    lbu	t1, 30(s0)
    lbu	t2, 31(s0)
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
    or	s1, a4, a1
    call	free
    mv	a0, s1
    call	free
    mv	a0, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    tail	free
.Lfunc_end2:
    .size	rv_address_discard, .Lfunc_end2-rv_address_discard
                                        # -- End function
    .globl	asmx_discard_address            # -- Begin function asmx_discard_address
    .p2align	1
    .type	asmx_discard_address,@function
asmx_discard_address:                   # @asmx_discard_address
# %bb.0:                                # %entry
    addi	sp, sp, -32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    lbu	a1, 1(a0)
    lbu	a2, 2(a0)
    lbu	a3, 3(a0)
    lbu	a4, 0(a0)
    lbu	a5, 5(a0)
    lbu	a6, 6(a0)
    lbu	a7, 7(a0)
    lbu	t0, 4(a0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a5, a5, 8
    or	a1, a1, a4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    or	a2, a2, a3
    or	a4, a4, a5
    or	a1, a1, a2
    slli	a4, a4, 32
    or	s0, a4, a1
    lbu	a1, 4(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 0(s0)
    lbu	a6, 1(s0)
    lbu	a7, 2(s0)
    lbu	t0, 3(s0)
    sb	a1, 4(a0)
    sb	a2, 5(a0)
    sb	a3, 6(a0)
    sb	a4, 7(a0)
    sb	a5, 0(a0)
    sb	a6, 1(a0)
    sb	a7, 2(a0)
    sb	t0, 3(a0)
    lbu	a0, 17(s0)
    lbu	a1, 18(s0)
    lbu	a2, 19(s0)
    lbu	a3, 16(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 20(s0)
    lbu	a5, 21(s0)
    lbu	a6, 22(s0)
    lbu	a7, 23(s0)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 25(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 24(s0)
    lbu	a5, 26(s0)
    lbu	a6, 27(s0)
    slli	a1, a1, 8
    lbu	a7, 28(s0)
    lbu	t0, 29(s0)
    lbu	t1, 30(s0)
    lbu	t2, 31(s0)
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a2, a2, 32
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a3, t0, a7
    or	a4, t2, t1
    or	a5, a6, a5
    or	a3, a3, a4
    or	a1, a1, a5
    slli	a3, a3, 32
    or	a0, a0, a2
    or	s1, a3, a1
    call	free
    mv	a0, s1
    call	free
    mv	a0, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    tail	free
.Lfunc_end3:
    .size	asmx_discard_address, .Lfunc_end3-asmx_discard_address
                                        # -- End function
    .globl	asmx_remember_address           # -- Begin function asmx_remember_address
    .p2align	1
    .type	asmx_remember_address,@function
asmx_remember_address:                  # @asmx_remember_address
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
    mv	s1, a3
    mv	s3, a2
    mv	s0, a0
    mv	s2, a1
    addi	s4, a0, 64
.LBB4_1:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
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
    or	s4, a2, a0
    beqz	s4, .LBB4_4
# %bb.2:                                # %next.22.i
                                        #   in Loop: Header=BB4_1 Depth=1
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB4_1
.LBB4_3:                                # %common.ret
    li	a0, 0
    j	.LBB4_7
.LBB4_4:                                # %next.67
    mv	a0, s3
    call	strdup
    beqz	a0, .LBB4_7
# %bb.5:                                # %next.72
    mv	s3, a0
    li	a0, 40
    call	malloc
    beqz	a0, .LBB4_8
# %bb.6:                                # %next.76
    lbu	t1, 64(s0)
    lbu	t2, 65(s0)
    lbu	t3, 66(s0)
    lbu	t4, 67(s0)
    lbu	t5, 68(s0)
    lbu	t6, 69(s0)
    lbu	s4, 70(s0)
    lbu	s5, 71(s0)
    lbu	a1, 72(s0)
    lbu	a2, 73(s0)
    lbu	a3, 74(s0)
    lbu	a4, 75(s0)
    lbu	a5, 76(s0)
    lbu	a6, 77(s0)
    lbu	a7, 78(s0)
    lbu	t0, 79(s0)
    sb	t5, 4(a0)
    sb	t6, 5(a0)
    sb	s4, 6(a0)
    sb	s5, 7(a0)
    sb	t1, 0(a0)
    sb	t2, 1(a0)
    sb	t3, 2(a0)
    sb	t4, 3(a0)
    srli	t1, s2, 32
    srli	t2, s2, 40
    sb	t1, 12(a0)
    srli	t1, s2, 48
    sb	t2, 13(a0)
    srli	t2, s2, 56
    sb	t1, 14(a0)
    srli	t1, s2, 8
    sb	t2, 15(a0)
    srli	t2, s2, 16
    sb	t1, 9(a0)
    sb	s2, 8(a0)
    srli	t1, s2, 24
    sb	t2, 10(a0)
    srli	t2, s3, 32
    sb	t1, 11(a0)
    srli	t1, s3, 40
    sb	t2, 20(a0)
    srli	t2, s3, 48
    sb	t1, 21(a0)
    srli	t1, s3, 56
    sb	t2, 22(a0)
    srli	t2, s3, 8
    sb	t1, 23(a0)
    srli	t1, s3, 16
    sb	t2, 17(a0)
    sb	s3, 16(a0)
    srli	t2, s3, 24
    sb	t1, 18(a0)
    sb	t2, 19(a0)
    sb	a5, 28(a0)
    sb	a6, 29(a0)
    sb	a7, 30(a0)
    sb	t0, 31(a0)
    sb	a1, 24(a0)
    sb	a2, 25(a0)
    sb	a3, 26(a0)
    sb	a4, 27(a0)
    srli	a1, s1, 32
    srli	a2, s1, 40
    sb	a1, 36(a0)
    srli	a1, s1, 48
    sb	a2, 37(a0)
    srli	a2, s1, 56
    sb	a1, 38(a0)
    srli	a1, s1, 8
    sb	a2, 39(a0)
    srli	a2, s1, 16
    sb	a1, 33(a0)
    sb	s1, 32(a0)
    srli	s1, s1, 24
    sb	a2, 34(a0)
    srli	a1, a0, 32
    sb	s1, 35(a0)
    srli	a2, a0, 40
    sb	a1, 68(s0)
    srli	a1, a0, 48
    sb	a2, 69(s0)
    srli	a2, a0, 56
    sb	a1, 70(s0)
    srli	a1, a0, 8
    sb	a2, 71(s0)
    srli	a2, a0, 16
    sb	a1, 65(s0)
    sb	a0, 64(s0)
    srli	a0, a0, 24
    sb	a2, 66(s0)
    sb	a0, 67(s0)
    sb	zero, 76(s0)
    sb	zero, 77(s0)
    sb	zero, 78(s0)
    sb	zero, 79(s0)
    sb	zero, 72(s0)
    sb	zero, 73(s0)
    sb	zero, 74(s0)
    sb	zero, 75(s0)
    li	a0, 1
.LBB4_7:                                # %common.ret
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
.LBB4_8:                                # %bb.release
    .cfi_restore_state
    mv	a0, s3
    call	free
    j	.LBB4_3
.Lfunc_end4:
    .size	asmx_remember_address, .Lfunc_end4-asmx_remember_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_clear_addresses            # -- Begin function asmx_clear_addresses
    .p2align	1
    .type	asmx_clear_addresses,@function
asmx_clear_addresses:                   # @asmx_clear_addresses
# %bb.0:                                # %entry
    addi	sp, sp, -32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    mv	s1, a0
    lbu	a0, 73(a0)
    lbu	a1, 72(s1)
    lbu	a2, 77(s1)
    lbu	a3, 78(s1)
    lbu	a4, 79(s1)
    lbu	a5, 76(s1)
    lbu	a6, 74(s1)
    lbu	a7, 75(s1)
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
    call	free
    lbu	a0, 65(s1)
    lbu	a1, 64(s1)
    lbu	a2, 66(s1)
    lbu	a3, 67(s1)
    slli	a0, a0, 8
    lbu	a4, 69(s1)
    lbu	a5, 70(s1)
    lbu	a6, 71(s1)
    lbu	a7, 68(s1)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    sb	zero, 76(s1)
    sb	zero, 77(s1)
    sb	zero, 78(s1)
    sb	zero, 79(s1)
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    sb	zero, 72(s1)
    sb	zero, 73(s1)
    sb	zero, 74(s1)
    sb	zero, 75(s1)
    or	s0, a1, a0
    sb	zero, 64(s1)
    sb	zero, 65(s1)
    sb	zero, 66(s1)
    sb	zero, 67(s1)
    sb	zero, 68(s1)
    sb	zero, 69(s1)
    sb	zero, 70(s1)
    sb	zero, 71(s1)
    beqz	s0, .LBB5_2
.LBB5_1:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s0)
    lbu	a1, 2(s0)
    lbu	a2, 0(s0)
    lbu	a3, 3(s0)
    lbu	a4, 4(s0)
    lbu	a5, 5(s0)
    lbu	a6, 6(s0)
    lbu	a7, 7(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a3, a3, 24
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    lbu	a2, 16(s0)
    lbu	a3, 17(s0)
    lbu	t0, 18(s0)
    lbu	t1, 19(s0)
    or	a4, a4, a5
    or	a5, a7, a6
    or	a0, a0, a1
    or	a4, a4, a5
    slli	a4, a4, 32
    slli	a3, a3, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	a1, 20(s0)
    lbu	a5, 21(s0)
    lbu	a6, 22(s0)
    lbu	a7, 23(s0)
    or	a2, a2, a3
    or	a3, t1, t0
    or	s2, a4, a0
    or	a2, a2, a3
    slli	a5, a5, 8
    lbu	a0, 25(s0)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a1, a5
    or	a3, a7, a6
    lbu	a4, 24(s0)
    lbu	a5, 26(s0)
    lbu	a6, 27(s0)
    slli	a0, a0, 8
    lbu	a7, 28(s0)
    lbu	t0, 29(s0)
    lbu	t1, 30(s0)
    lbu	t2, 31(s0)
    or	a1, a1, a3
    or	a0, a0, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a4, t0, a7
    or	a5, t2, t1
    or	a4, a4, a5
    slli	a1, a1, 32
    or	a3, a3, a0
    slli	a4, a4, 32
    or	a0, a1, a2
    or	s1, a4, a3
    call	free
    mv	a0, s1
    call	free
    mv	a0, s0
    call	free
    mv	s0, s2
    bnez	s2, .LBB5_1
.LBB5_2:                                # %bb.done
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    ret
.Lfunc_end5:
    .size	asmx_clear_addresses, .Lfunc_end5-asmx_clear_addresses
                                        # -- End function
    .globl	rv_address_high                 # -- Begin function rv_address_high
    .p2align	1
    .type	rv_address_high,@function
rv_address_high:                        # @rv_address_high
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
    li	a6, 7
    li	a0, -1
    bne	a3, a6, .LBB6_19
# %bb.1:                                # %next.132
    lbu	a3, 17(a2)
    lbu	a6, 16(a2)
    lbu	a7, 21(a2)
    lbu	t0, 22(a2)
    lbu	t1, 23(a2)
    lbu	t2, 20(a2)
    lbu	t3, 18(a2)
    lbu	t4, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a3, t0, a3
    slli	a6, a6, 32
    or	a3, a6, a3
    lbu	a3, 0(a3)
    li	a6, 44
    bne	a3, a6, .LBB6_19
# %bb.2:                                # %next.139
    lbu	a3, 33(a2)
    lbu	a6, 32(a2)
    lbu	a7, 37(a2)
    lbu	t0, 38(a2)
    lbu	t1, 39(a2)
    lbu	t2, 36(a2)
    lbu	t3, 34(a2)
    lbu	t4, 35(a2)
    slli	a3, a3, 8
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a3, t0, a3
    slli	a6, a6, 32
    or	a3, a6, a3
    lbu	a3, 0(a3)
    li	a6, 40
    bne	a3, a6, .LBB6_19
# %bb.3:                                # %next.146
    lbu	a3, 49(a2)
    lbu	a6, 48(a2)
    lbu	a7, 53(a2)
    lbu	t0, 54(a2)
    lbu	t1, 55(a2)
    lbu	t2, 52(a2)
    lbu	t3, 50(a2)
    lbu	t4, 51(a2)
    slli	a3, a3, 8
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a3, t0, a3
    slli	a6, a6, 32
    or	a3, a6, a3
    lbu	a3, 0(a3)
    li	a6, 41
    bne	a3, a6, .LBB6_19
# %bb.4:                                # %next.153
    mv	s2, a4
    mv	s0, a1
    lbu	a0, 25(a2)
    lbu	a1, 24(a2)
    lbu	a3, 29(a2)
    lbu	a4, 30(a2)
    lbu	a6, 31(a2)
    lbu	a7, 28(a2)
    lbu	t0, 26(a2)
    mv	s5, a2
    lbu	a2, 27(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a6, a6, 24
    or	a1, a3, a7
    or	a3, a6, a4
    slli	t0, t0, 16
    slli	a2, a2, 24
    or	a2, a2, t0
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s3, a1, a0
    beqz	a5, .LBB6_7
# %bb.5:                                # %bb.absolute_high
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(rv_address_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB6_9
# %bb.6:
    li	s3, 3
    j	.LBB6_13
.LBB6_7:                                # %next.157
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(rv_address_got_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB6_11
# %bb.8:
    li	s3, 1
    j	.LBB6_13
.LBB6_9:                                # %next.181
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(rv_address_tprel_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB6_18
# %bb.10:
    li	s3, 5
    j	.LBB6_13
.LBB6_11:                               # %next.165
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(rv_address_pcrel_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB6_18
# %bb.12:
    li	s3, 2
.LBB6_13:                               # %bb.operand
    lbu	a1, 9(s5)
    lbu	a2, 8(s5)
    lbu	a3, 13(s5)
    lbu	a4, 14(s5)
    lbu	a5, 15(s5)
    lbu	a6, 12(s5)
    lbu	a7, 10(s5)
    lbu	a0, 11(s5)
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
    or	a0, a0, a2
    call	asmx_rv_register
    beqz	a0, .LBB6_18
# %bb.14:                               # %next.196
    mv	s4, a0
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB6_18
# %bb.15:                               # %next.202
    lbu	a0, 41(s5)
    lbu	a1, 40(s5)
    lbu	a2, 45(s5)
    lbu	a3, 46(s5)
    lbu	a4, 47(s5)
    lbu	a5, 44(s5)
    lbu	a6, 42(s5)
    lbu	a7, 43(s5)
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
    mv	a0, s5
    call	asmx_is_data_name
    beqz	a0, .LBB6_18
# %bb.16:                               # %next.209
    mv	a0, s2
    mv	a1, s4
    mv	a2, s5
    mv	a3, s3
    call	asmx_remember_address
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB6_19
# %bb.17:                               # %next.220
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(rv_address_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s1
    mv	a2, s0
    mv	a3, s4
    call	asmx_render
    li	a0, 1
    j	.LBB6_19
.LBB6_18:
    li	a0, -1
.LBB6_19:                               # %common.ret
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
.Lfunc_end6:
    .size	rv_address_high, .Lfunc_end6-rv_address_high
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_tls_add              # -- Begin function rv_address_tls_add
    .p2align	1
    .type	rv_address_tls_add,@function
rv_address_tls_add:                     # @rv_address_tls_add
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
    mv	s2, a3
    mv	s3, a2
    mv	s1, a1
    mv	s0, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(rv_address_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    call	asmx_streq
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB7_20
# %bb.1:                                # %next.246
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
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
    or	a1, a1, a2
    lbu	a2, 0(a1)
    li	a1, 44
    bne	a2, a1, .LBB7_20
# %bb.2:                                # %next.253
    lbu	a2, 33(s3)
    lbu	a3, 32(s3)
    lbu	a4, 37(s3)
    lbu	a5, 38(s3)
    lbu	a6, 39(s3)
    lbu	a7, 36(s3)
    lbu	t0, 34(s3)
    lbu	t1, 35(s3)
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
    or	a2, a2, a3
    lbu	a2, 0(a2)
    bne	a2, a1, .LBB7_20
# %bb.3:                                # %next.260
    lbu	a1, 49(s3)
    lbu	a2, 48(s3)
    lbu	a3, 53(s3)
    lbu	a4, 54(s3)
    lbu	a5, 55(s3)
    lbu	a6, 52(s3)
    lbu	a7, 50(s3)
    lbu	t0, 51(s3)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB7_20
# %bb.4:                                # %next.267
    lbu	a1, 65(s3)
    lbu	a2, 64(s3)
    lbu	a3, 69(s3)
    lbu	a4, 70(s3)
    lbu	a5, 71(s3)
    lbu	a6, 68(s3)
    lbu	a7, 66(s3)
    lbu	t0, 67(s3)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 40
    bne	a1, a2, .LBB7_20
# %bb.5:                                # %next.274
    lbu	a1, 81(s3)
    lbu	a2, 80(s3)
    lbu	a3, 85(s3)
    lbu	a4, 86(s3)
    lbu	a5, 87(s3)
    lbu	a6, 84(s3)
    lbu	a7, 82(s3)
    lbu	t0, 83(s3)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 41
    bne	a1, a2, .LBB7_20
# %bb.6:                                # %next.281
    lbu	a0, 57(s3)
    lbu	a1, 56(s3)
    lbu	a2, 61(s3)
    lbu	a3, 62(s3)
    lbu	a4, 63(s3)
    lbu	a5, 60(s3)
    lbu	a6, 58(s3)
    lbu	a7, 59(s3)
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
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(rv_address_tprel_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    call	asmx_streq
    beqz	a0, .LBB7_19
# %bb.7:                                # %next.291
    lbu	a0, 41(s3)
    lbu	a1, 40(s3)
    lbu	a2, 45(s3)
    lbu	a3, 46(s3)
    lbu	a4, 47(s3)
    lbu	a5, 44(s3)
    lbu	a6, 42(s3)
    lbu	a7, 43(s3)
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
    or	s4, a2, a0
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(rv_address_tp)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s4
    call	asmx_streq
    bnez	a0, .LBB7_9
# %bb.8:                                # %next.301
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(rv_address_x4)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB7_19
.LBB7_9:                                # %bb.high_register
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 29(s3)
    lbu	a3, 30(s3)
    lbu	a4, 31(s3)
    lbu	a5, 28(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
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
    call	asmx_rv_register
    beqz	a0, .LBB7_19
# %bb.10:                               # %next.316
    mv	s4, a0
    addi	s6, s2, 64
    mv	s7, s6
.LBB7_11:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    mv	s5, s7
    lbu	a0, 1(s7)
    lbu	a1, 0(s7)
    lbu	a2, 5(s7)
    lbu	a3, 6(s7)
    lbu	a4, 7(s7)
    lbu	a5, 4(s7)
    lbu	a6, 2(s7)
    lbu	a7, 3(s7)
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
    or	s7, a2, a0
    beqz	s7, .LBB7_19
# %bb.12:                               # %next.22.i
                                        #   in Loop: Header=BB7_11 Depth=1
    lbu	a0, 9(s7)
    lbu	a1, 8(s7)
    lbu	a2, 13(s7)
    lbu	a3, 14(s7)
    lbu	a4, 15(s7)
    lbu	a5, 12(s7)
    lbu	a6, 10(s7)
    lbu	a7, 11(s7)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB7_11
# %bb.13:                               # %next.323
    lbu	a0, 1(s5)
    lbu	a1, 2(s5)
    lbu	a2, 3(s5)
    lbu	a3, 0(s5)
    lbu	a4, 5(s5)
    lbu	a5, 6(s5)
    lbu	a6, 7(s5)
    lbu	a7, 4(s5)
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
    or	s7, a3, a0
    lbu	a0, 33(s7)
    lbu	a1, 32(s7)
    lbu	a2, 37(s7)
    lbu	a3, 38(s7)
    lbu	a4, 39(s7)
    lbu	a5, 36(s7)
    lbu	a6, 34(s7)
    lbu	a7, 35(s7)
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
    li	a1, 5
    bne	a0, a1, .LBB7_19
# %bb.14:                               # %next.331
    lbu	a0, 17(s7)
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
    lbu	a1, 73(s3)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 72(s3)
    lbu	a5, 74(s3)
    lbu	a6, 75(s3)
    slli	a1, a1, 8
    lbu	a7, 76(s3)
    lbu	t0, 77(s3)
    lbu	t1, 78(s3)
    lbu	t2, 79(s3)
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
    or	s5, a2, a0
    or	a0, a4, a1
    mv	a1, s5
    call	asmx_streq
    beqz	a0, .LBB7_19
# %bb.15:                               # %next.342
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
    or	a0, a0, a2
    call	asmx_rv_register
    beqz	a0, .LBB7_19
# %bb.16:                               # %next.349
    mv	s3, a0
    lbu	a1, 0(a0)
    li	a2, 48
    li	a0, -1
    beq	a1, a2, .LBB7_20
# %bb.17:                               # %next.355
    bne	s3, s4, .LBB7_21
# %bb.18:                               # %bb.joined
    sb	zero, 36(s7)
    sb	zero, 37(s7)
    sb	zero, 38(s7)
    sb	zero, 39(s7)
    li	a0, 6
    sb	a0, 32(s7)
    sb	zero, 33(s7)
    sb	zero, 34(s7)
    sb	zero, 35(s7)
    sb	zero, 0(s0)
    j	.LBB7_26
.LBB7_19:
    li	a0, -1
.LBB7_20:                               # %common.ret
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
.LBB7_21:                               # %next.360
    .cfi_restore_state
    li	a3, 6
    mv	a0, s2
    mv	a1, s3
    mv	a2, s5
    call	asmx_remember_address
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB7_20
.LBB7_22:                               # %bb.next.i98
                                        # =>This Inner Loop Header: Depth=1
    mv	s2, s6
    lbu	a0, 1(s6)
    lbu	a1, 0(s6)
    lbu	a2, 5(s6)
    lbu	a3, 6(s6)
    lbu	a4, 7(s6)
    lbu	a5, 4(s6)
    lbu	a6, 2(s6)
    lbu	a7, 3(s6)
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
    beqz	s6, .LBB7_24
# %bb.23:                               # %next.22.i103
                                        #   in Loop: Header=BB7_22 Depth=1
    lbu	a0, 9(s6)
    lbu	a1, 8(s6)
    lbu	a2, 13(s6)
    lbu	a3, 14(s6)
    lbu	a4, 15(s6)
    lbu	a5, 12(s6)
    lbu	a6, 10(s6)
    lbu	a7, 11(s6)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB7_22
    j	.LBB7_25
.LBB7_24:
    li	s2, 0
.LBB7_25:                               # %asmx_address_register.exit110
    mv	a0, s2
    call	asmx_discard_address
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(rv_address_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s0
    mv	a2, s1
    mv	a3, s3
    call	asmx_render
.LBB7_26:                               # %common.ret
    li	a0, 1
    j	.LBB7_20
.Lfunc_end7:
    .size	rv_address_tls_add, .Lfunc_end7-rv_address_tls_add
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_low                  # -- Begin function rv_address_low
    .p2align	1
    .type	rv_address_low,@function
rv_address_low:                         # @rv_address_low
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -224
    .cfi_def_cfa_offset 224
    sd	ra, 216(sp)                     # 8-byte Folded Spill
    sd	s0, 208(sp)                     # 8-byte Folded Spill
    sd	s1, 200(sp)                     # 8-byte Folded Spill
    sd	s2, 192(sp)                     # 8-byte Folded Spill
    sd	s3, 184(sp)                     # 8-byte Folded Spill
    sd	s4, 176(sp)                     # 8-byte Folded Spill
    sd	s5, 168(sp)                     # 8-byte Folded Spill
    sd	s6, 160(sp)                     # 8-byte Folded Spill
    sd	s7, 152(sp)                     # 8-byte Folded Spill
    sd	s8, 144(sp)                     # 8-byte Folded Spill
    sd	s9, 136(sp)                     # 8-byte Folded Spill
    sd	s10, 128(sp)                    # 8-byte Folded Spill
    sd	s11, 120(sp)                    # 8-byte Folded Spill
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
    mv	s3, a4
    mv	s2, a3
    mv	s4, a2
    mv	s0, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
    or	s5, a2, a0
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(rv_address_addi)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB8_15
# %bb.1:                                # %bb.add_shape
    li	a2, 9
    li	a1, -1
    bne	s2, a2, .LBB8_51
# %bb.2:                                # %next.464
    lbu	a2, 33(s4)
    lbu	a3, 32(s4)
    lbu	a4, 37(s4)
    lbu	a5, 38(s4)
    lbu	a6, 39(s4)
    lbu	a7, 36(s4)
    lbu	t0, 34(s4)
    lbu	t1, 35(s4)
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
    or	a2, a2, a3
    lbu	a2, 0(a2)
    li	a3, 44
    bne	a2, a3, .LBB8_51
# %bb.3:                                # %next.471
    li	s2, 0
    li	s6, 0
    addi	a2, s4, 24
    li	s9, 40
    mv	s11, a0
.LBB8_4:                                # %bb.apply
    lbu	a1, 17(s4)
    lbu	a3, 16(s4)
    lbu	a4, 21(s4)
    lbu	a5, 22(s4)
    lbu	a6, 23(s4)
    lbu	a7, 20(s4)
    lbu	t0, 18(s4)
    lbu	t1, 19(s4)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a1, a1, a5
    slli	a3, a3, 32
    or	a1, a1, a3
    lbu	a3, 0(a1)
    li	a4, 44
    li	a1, -1
    bne	a3, a4, .LBB8_51
# %bb.5:                                # %next.480
    addi	s5, s4, 8
    add	a3, s5, s9
    lbu	a4, 1(a3)
    lbu	a5, 0(a3)
    lbu	a6, 5(a3)
    lbu	a7, 6(a3)
    lbu	t0, 7(a3)
    lbu	t1, 4(a3)
    lbu	t2, 2(a3)
    lbu	a3, 3(a3)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	a3, a3, 24
    or	a3, a3, t2
    or	a5, a6, a5
    or	a3, a3, a4
    slli	a5, a5, 32
    or	a3, a3, a5
    lbu	a3, 0(a3)
    li	a4, 40
    bne	a3, a4, .LBB8_51
# %bb.6:                                # %next.490
    add	s9, s9, s4
    lbu	a3, 25(s9)
    lbu	a4, 24(s9)
    lbu	a5, 29(s9)
    lbu	a6, 30(s9)
    lbu	a7, 31(s9)
    lbu	t0, 28(s9)
    lbu	t1, 26(s9)
    lbu	t2, 27(s9)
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
    lbu	a3, 0(a3)
    li	a4, 41
    bne	a3, a4, .LBB8_51
# %bb.7:                                # %next.500
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a3, 5(a2)
    lbu	a4, 6(a2)
    lbu	a5, 7(a2)
    lbu	a6, 4(a2)
    lbu	a7, 2(a2)
    lbu	a2, 3(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a2, a2, 24
    or	a2, a2, a7
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    call	asmx_rv_register
    beqz	a0, .LBB8_19
# %bb.8:                                # %next.505
    mv	s4, a0
    addi	s8, s3, 64
    mv	s7, s8
.LBB8_9:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    mv	s3, s7
    lbu	a0, 1(s7)
    lbu	a1, 0(s7)
    lbu	a2, 5(s7)
    lbu	a3, 6(s7)
    lbu	a4, 7(s7)
    lbu	a5, 4(s7)
    lbu	a6, 2(s7)
    lbu	a7, 3(s7)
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
    or	s7, a2, a0
    beqz	s7, .LBB8_19
# %bb.10:                               # %next.22.i
                                        #   in Loop: Header=BB8_9 Depth=1
    lbu	a0, 9(s7)
    lbu	a1, 8(s7)
    lbu	a2, 13(s7)
    lbu	a3, 14(s7)
    lbu	a4, 15(s7)
    lbu	a5, 12(s7)
    lbu	a6, 10(s7)
    lbu	a7, 11(s7)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB8_9
# %bb.11:                               # %next.512
    lbu	a0, 1(s3)
    lbu	a1, 2(s3)
    lbu	a2, 3(s3)
    lbu	a3, 0(s3)
    lbu	a4, 5(s3)
    lbu	a5, 6(s3)
    lbu	a6, 7(s3)
    lbu	a7, 4(s3)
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
    or	a0, a0, a3
    lbu	a1, 33(a0)
    lbu	a2, 32(a0)
    lbu	a3, 37(a0)
    lbu	a4, 38(a0)
    lbu	a5, 39(a0)
    lbu	a6, 36(a0)
    lbu	a7, 34(a0)
    lbu	t0, 35(a0)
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
    or	a3, a2, a1
    li	a1, 5
    beq	a3, a1, .LBB8_19
# %bb.12:                               # %next.512
    addi	a1, a3, -1
    seqz	a4, a1
    and	a2, s11, a4
    li	a1, -1
    bnez	a2, .LBB8_51
# %bb.13:                               # %next.540
    li	a1, 3
    beq	a3, a1, .LBB8_26
# %bb.14:                               # %next.540
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(rv_address_pcrel_lo)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    j	.LBB8_27
.LBB8_15:                               # %next.409
    li	a2, 10
    li	a1, -1
    bne	s2, a2, .LBB8_51
# %bb.16:                               # %next.418.preheader
    mv	s6, a0
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(rv_address_access)
    ld	s2, %pcrel_lo(.Lpcrel_hi11)(a0)
.LBB8_17:                               # %next.418
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    mv	a1, s5
    call	asmx_streq
    bnez	a0, .LBB8_20
# %bb.18:                               # %next.425
                                        #   in Loop: Header=BB8_17 Depth=1
    lbu	a0, 8(s2)
    addi	s2, s2, 8
    bnez	a0, .LBB8_17
.LBB8_19:
    li	a1, -1
    j	.LBB8_51
.LBB8_20:                               # %bb.load_shape
    lbu	a4, 6(s2)
    andi	a3, a4, 8
    beqz	a3, .LBB8_22
# %bb.21:                               # %bb.load_shape
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(rv_address_store_widths)
    ld	s2, %pcrel_lo(.Lpcrel_hi13)(a0)
    j	.LBB8_23
.LBB8_22:
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(rv_address_widths)
    ld	s2, %pcrel_lo(.Lpcrel_hi12)(a0)
.LBB8_23:                               # %bb.load_shape
    mv	a0, s6
    li	a1, -1
    lbu	a2, 57(s4)
    lbu	a5, 56(s4)
    lbu	a6, 61(s4)
    lbu	a7, 62(s4)
    lbu	t0, 63(s4)
    lbu	t1, 60(s4)
    lbu	t2, 58(s4)
    lbu	t3, 59(s4)
    slli	a2, a2, 8
    or	a2, a2, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a2, a7, a2
    slli	a5, a5, 32
    or	a2, a2, a5
    lbu	a2, 0(a2)
    li	a5, 40
    bne	a2, a5, .LBB8_51
# %bb.24:                               # %next.451
    lbu	a2, 73(s4)
    lbu	a5, 72(s4)
    lbu	a6, 77(s4)
    lbu	a7, 78(s4)
    lbu	t0, 79(s4)
    lbu	t1, 76(s4)
    lbu	t2, 74(s4)
    lbu	t3, 75(s4)
    slli	a2, a2, 8
    or	a2, a2, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a2, a7, a2
    slli	a5, a5, 32
    or	a2, a2, a5
    lbu	a2, 0(a2)
    li	a5, 41
    bne	a2, a5, .LBB8_51
# %bb.25:                               # %next.458
    slli	a1, a4, 2
    addi	a2, s4, 64
    andi	a1, a1, 28
    snez	s11, a4
    add	s2, s2, a1
    snez	s6, a3
    li	s9, 24
    j	.LBB8_4
.LBB8_26:
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(rv_address_lo)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
.LBB8_27:                               # %next.540
    li	a2, 6
    sd	a3, 104(sp)                     # 8-byte Folded Spill
    sd	a4, 0(sp)                       # 8-byte Folded Spill
    bne	a3, a2, .LBB8_29
# %bb.28:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(rv_address_tprel_lo)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB8_29:                               # %next.540
    lbu	a2, 20(a0)
    sd	a2, 96(sp)                      # 8-byte Folded Spill
    lbu	a2, 21(a0)
    sd	a2, 88(sp)                      # 8-byte Folded Spill
    lbu	a2, 22(a0)
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    lbu	a2, 23(a0)
    sd	a2, 72(sp)                      # 8-byte Folded Spill
    lbu	a2, 28(a0)
    sd	a2, 64(sp)                      # 8-byte Folded Spill
    lbu	a2, 29(a0)
    sd	a2, 56(sp)                      # 8-byte Folded Spill
    lbu	a2, 30(a0)
    sd	a2, 48(sp)                      # 8-byte Folded Spill
    lbu	a2, 31(a0)
    sd	a2, 40(sp)                      # 8-byte Folded Spill
    lbu	a2, 0(s9)
    lbu	a3, 1(s9)
    lbu	a4, 4(s9)
    lbu	a5, 5(s9)
    lbu	a6, 6(s9)
    lbu	a7, 7(s9)
    lbu	s4, 16(a0)
    lbu	s7, 17(a0)
    lbu	s11, 18(a0)
    lbu	s10, 19(a0)
    lbu	t0, 2(s9)
    lbu	t1, 3(s9)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    lbu	a5, 24(a0)
    sd	a5, 32(sp)                      # 8-byte Folded Spill
    lbu	a5, 25(a0)
    sd	a5, 24(sp)                      # 8-byte Folded Spill
    lbu	a5, 26(a0)
    sd	a5, 16(sp)                      # 8-byte Folded Spill
    lbu	a0, 27(a0)
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a0, t1, t0
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a0, a0, a3
    call	asmx_streq
    beqz	a0, .LBB8_19
# %bb.30:                               # %next.563
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 72(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    slli	s7, s7, 8
    slli	s11, s11, 16
    slli	s10, s10, 24
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    or	a0, a0, a3
    or	a1, a1, a2
    or	a2, s7, s4
    or	a3, s10, s11
    or	a0, a0, a1
    lbu	a1, 16(s9)
    lbu	a4, 17(s9)
    or	a2, a2, a3
    slli	a0, a0, 32
    or	s10, a0, a2
    ld	s7, 104(sp)                     # 8-byte Folded Reload
    addi	a0, s7, -6
    lbu	a2, 18(s9)
    lbu	a3, 19(s9)
    slli	a4, a4, 8
    seqz	a0, a0
    or	a1, a1, a4
    lbu	a4, 20(s9)
    lbu	a5, 21(s9)
    lbu	a6, 22(s9)
    lbu	a7, 23(s9)
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    addi	a3, s7, -3
    seqz	a3, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a5, a7, a6
    or	a1, a1, a2
    or	a4, a4, a5
    slli	a4, a4, 32
    or	a3, a3, a0
    or	a0, a4, a1
    mv	a1, s10
    bnez	a3, .LBB8_32
# %bb.31:                               # %next.563
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 8
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 16
    ld	a3, 40(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 24
    ld	a4, 24(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 8
    ld	a5, 16(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 16
    ld	a6, 8(sp)                       # 8-byte Folded Reload
    slli	a6, a6, 24
    ld	a7, 64(sp)                      # 8-byte Folded Reload
    or	a1, a1, a7
    or	a2, a2, a3
    ld	a3, 32(sp)                      # 8-byte Folded Reload
    or	a3, a3, a4
    or	a4, a6, a5
    or	a1, a1, a2
    or	a3, a3, a4
    slli	a1, a1, 32
    or	a1, a1, a3
.LBB8_32:                               # %next.563
    call	asmx_streq
    beqz	a0, .LBB8_19
# %bb.33:                               # %next.582
    lbu	a0, 1(s5)
    lbu	a1, 0(s5)
    lbu	a2, 5(s5)
    lbu	a3, 6(s5)
    lbu	a4, 7(s5)
    lbu	a5, 4(s5)
    lbu	a6, 2(s5)
    lbu	a7, 3(s5)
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
    call	asmx_rv_register
    beqz	a0, .LBB8_19
# %bb.34:                               # %next.589
    mv	s5, a0
    lbu	a0, 0(a0)
    addi	a0, a0, -48
    snez	a0, a0
    or	a0, a0, s6
    andi	a0, a0, 1
    li	a1, -1
    beqz	a0, .LBB8_51
.LBB8_35:                               # %bb.next.i150
                                        # =>This Inner Loop Header: Depth=1
    mv	s4, s8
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
    or	s8, a2, a0
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    beqz	s8, .LBB8_38
# %bb.36:                               # %next.22.i155
                                        #   in Loop: Header=BB8_35 Depth=1
    lbu	a0, 9(s8)
    lbu	a1, 8(s8)
    lbu	a2, 13(s8)
    lbu	a3, 14(s8)
    lbu	a4, 15(s8)
    lbu	a5, 12(s8)
    lbu	a6, 10(s8)
    lbu	a7, 11(s8)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s5
    call	asmx_streq
    li	a1, -1
    beqz	a0, .LBB8_35
# %bb.37:                               # %asmx_address_register.exit162
    xor	a0, s4, s3
    snez	a0, a0
    or	a2, s6, a0
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    bnez	a2, .LBB8_51
.LBB8_38:                               # %next.623
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    ld	a4, 0(sp)                       # 8-byte Folded Reload
    or	a0, a0, a4
    sb	s5, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    beqz	a0, .LBB8_41
# %bb.39:                               # %bb.output_address
    li	a0, 6
    beq	s7, a0, .LBB8_43
# %bb.40:                               # %bb.output_address
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(rv_address_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    j	.LBB8_44
.LBB8_41:                               # %next.631
    li	a0, 6
    beq	s7, a0, .LBB8_45
# %bb.42:                               # %next.631
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(rv_address_memory)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
    j	.LBB8_46
.LBB8_43:
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(rv_address_tls_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
.LBB8_44:                               # %bb.output_address
    mv	a0, s1
    mv	a2, s0
    mv	a3, s10
    j	.LBB8_50
.LBB8_45:
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(rv_address_tls_memory)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
.LBB8_46:                               # %next.631
    mv	a0, s1
    mv	a2, s0
    mv	a3, s10
    call	asmx_render
    bnez	s6, .LBB8_48
# %bb.47:                               # %next.631
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(rv_address_read)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
    j	.LBB8_49
.LBB8_48:
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(rv_address_write)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
.LBB8_49:                               # %next.631
    mv	a2, s0
    mv	a3, s2
.LBB8_50:                               # %bb.release
    call	asmx_render
    mv	a0, s3
    call	asmx_discard_address
    li	a1, 1
.LBB8_51:                               # %common.ret
    mv	a0, a1
    ld	ra, 216(sp)                     # 8-byte Folded Reload
    ld	s0, 208(sp)                     # 8-byte Folded Reload
    ld	s1, 200(sp)                     # 8-byte Folded Reload
    ld	s2, 192(sp)                     # 8-byte Folded Reload
    ld	s3, 184(sp)                     # 8-byte Folded Reload
    ld	s4, 176(sp)                     # 8-byte Folded Reload
    ld	s5, 168(sp)                     # 8-byte Folded Reload
    ld	s6, 160(sp)                     # 8-byte Folded Reload
    ld	s7, 152(sp)                     # 8-byte Folded Reload
    ld	s8, 144(sp)                     # 8-byte Folded Reload
    ld	s9, 136(sp)                     # 8-byte Folded Reload
    ld	s10, 128(sp)                    # 8-byte Folded Reload
    ld	s11, 120(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 224
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end8:
    .size	rv_address_low, .Lfunc_end8-rv_address_low
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_safe_alu             # -- Begin function rv_address_safe_alu
    .p2align	1
    .type	rv_address_safe_alu,@function
rv_address_safe_alu:                    # @rv_address_safe_alu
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
    mv	s1, a0
    li	a0, 4
    li	s0, -1
    bltu	a1, a0, .LBB9_9
# %bb.1:                                # %next.687
    mv	s4, a2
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
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi23:
    auipc	a4, %got_pcrel_hi(rv_address_safe)
    slli	a7, a7, 24
    ld	s2, %pcrel_lo(.Lpcrel_hi23)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s3, a1, a0
.LBB9_2:                                # %next.694
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB9_4
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB9_2 Depth=1
    lbu	a0, 8(s2)
    addi	s2, s2, 8
    bnez	a0, .LBB9_2
    j	.LBB9_9
.LBB9_4:                                # %bb.destination
    lbu	a0, 9(s1)
    lbu	a1, 8(s1)
    lbu	a2, 13(s1)
    lbu	a3, 14(s1)
    lbu	a4, 15(s1)
    lbu	a5, 12(s1)
    lbu	a6, 10(s1)
    lbu	a7, 11(s1)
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
    call	asmx_rv_register
    beqz	a0, .LBB9_9
# %bb.5:                                # %next.710
    mv	s1, a0
    addi	s2, s4, 64
.LBB9_6:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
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
    or	s2, a2, a0
    beqz	s2, .LBB9_8
# %bb.7:                                # %next.22.i
                                        #   in Loop: Header=BB9_6 Depth=1
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s1
    call	asmx_streq
    beqz	a0, .LBB9_6
    j	.LBB9_9
.LBB9_8:
    li	s0, 0
.LBB9_9:                                # %common.ret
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
.Lfunc_end9:
    .size	rv_address_safe_alu, .Lfunc_end9-rv_address_safe_alu
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_rv_address           # -- Begin function asmx_lower_rv_address
    .p2align	1
    .type	asmx_lower_rv_address,@function
asmx_lower_rv_address:                  # @asmx_lower_rv_address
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
    mv	s4, a3
    mv	s2, a2
    mv	s3, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 2(a2)
    lbu	a2, 3(a2)
    lbu	a3, 0(s2)
    slli	a0, a0, 8
    lbu	a4, 4(s2)
    lbu	a5, 5(s2)
    lbu	a6, 6(s2)
    lbu	a7, 7(s2)
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    lbu	a2, 72(s0)
    lbu	a3, 73(s0)
    lbu	a5, 76(s0)
    lbu	a6, 77(s0)
    lbu	a7, 78(s0)
    lbu	t0, 79(s0)
    or	a1, a1, a4
    lbu	a4, 74(s0)
    lbu	t1, 75(s0)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, a5
    or	a5, t0, a7
    slli	a4, a4, 16
    slli	t1, t1, 24
    or	a4, t1, a4
    or	a3, a3, a5
    or	a2, a2, a4
    slli	a3, a3, 32
    slli	a1, a1, 32
    or	a2, a2, a3
    or	a0, a0, a1
    beqz	a2, .LBB10_7
# %bb.1:                                # %bb.relative_high
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(rv_address_auipc)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    call	asmx_streq
    addi	s4, s4, -7
    snez	a0, a0
    seqz	a1, s4
    and	a1, a1, a0
    li	a0, -1
    beqz	a1, .LBB10_48
# %bb.2:                                # %next.132.i
    lbu	a1, 17(s2)
    lbu	a2, 16(s2)
    lbu	a3, 21(s2)
    lbu	a4, 22(s2)
    lbu	a5, 23(s2)
    lbu	a6, 20(s2)
    lbu	a7, 18(s2)
    lbu	t0, 19(s2)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB10_48
# %bb.3:                                # %next.139.i
    lbu	a1, 33(s2)
    lbu	a2, 32(s2)
    lbu	a3, 37(s2)
    lbu	a4, 38(s2)
    lbu	a5, 39(s2)
    lbu	a6, 36(s2)
    lbu	a7, 34(s2)
    lbu	t0, 35(s2)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 40
    bne	a1, a2, .LBB10_48
# %bb.4:                                # %next.146.i
    lbu	a1, 49(s2)
    lbu	a2, 48(s2)
    lbu	a3, 53(s2)
    lbu	a4, 54(s2)
    lbu	a5, 55(s2)
    lbu	a6, 52(s2)
    lbu	a7, 50(s2)
    lbu	t0, 51(s2)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 41
    bne	a1, a2, .LBB10_48
# %bb.5:                                # %next.153.i
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
    or	s4, a2, a0
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(rv_address_got_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB10_28
# %bb.6:
    li	s4, 1
    j	.LBB10_30
.LBB10_7:                               # %next.730
    li	a1, 7
    beq	s4, a1, .LBB10_13
# %bb.8:                                # %next.730
    li	a1, 2
    bne	s4, a1, .LBB10_19
# %bb.9:                                # %next.734
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(rv_address_anchor)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    li	a2, 10
    mv	s5, a0
    call	strncmp
    bnez	a0, .LBB10_19
# %bb.10:                               # %next.743
    lbu	a1, 9(s2)
    lbu	a2, 8(s2)
    lbu	a3, 13(s2)
    lbu	a4, 14(s2)
    lbu	a5, 15(s2)
    lbu	a6, 12(s2)
    lbu	a7, 10(s2)
    lbu	t0, 11(s2)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 58
    bne	a1, a2, .LBB10_19
# %bb.11:                               # %next.750
    mv	a0, s5
    call	strdup
    beqz	a0, .LBB10_47
# %bb.12:                               # %next.755
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 76(s0)
    sb	a5, 77(s0)
    sb	a6, 78(s0)
    sb	a7, 79(s0)
    sb	a0, 72(s0)
    sb	a1, 73(s0)
    sb	a2, 74(s0)
    sb	a3, 75(s0)
    sb	zero, 0(s1)
    li	a0, 1
    j	.LBB10_48
.LBB10_13:                              # %next.787
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(rv_address_lui)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    call	asmx_streq
    beqz	a0, .LBB10_19
# %bb.14:                               # %next.132.i49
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
    lbu	a1, 0(a0)
    li	a2, 44
    li	a0, -1
    bne	a1, a2, .LBB10_48
# %bb.15:                               # %next.139.i57
    lbu	a1, 33(s2)
    lbu	a2, 32(s2)
    lbu	a3, 37(s2)
    lbu	a4, 38(s2)
    lbu	a5, 39(s2)
    lbu	a6, 36(s2)
    lbu	a7, 34(s2)
    lbu	t0, 35(s2)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 40
    bne	a1, a2, .LBB10_48
# %bb.16:                               # %next.146.i65
    lbu	a1, 49(s2)
    lbu	a2, 48(s2)
    lbu	a3, 53(s2)
    lbu	a4, 54(s2)
    lbu	a5, 55(s2)
    lbu	a6, 52(s2)
    lbu	a7, 50(s2)
    lbu	t0, 51(s2)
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 41
    bne	a1, a2, .LBB10_48
# %bb.17:                               # %next.153.i73
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
    or	s4, a2, a0
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(rv_address_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB10_40
# %bb.18:
    li	s4, 3
    j	.LBB10_42
.LBB10_19:                              # %bb.maybe_low
    lbu	a0, 65(s0)
    lbu	a1, 64(s0)
    lbu	a2, 69(s0)
    lbu	a3, 70(s0)
    lbu	a4, 71(s0)
    lbu	a5, 68(s0)
    lbu	a6, 66(s0)
    lbu	a7, 67(s0)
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
    beqz	a0, .LBB10_48
# %bb.20:                               # %next.813
    li	a0, 11
    bne	s4, a0, .LBB10_22
# %bb.21:                               # %bb.join_tls
    mv	a0, s1
    mv	a1, s3
    mv	a2, s2
    mv	a3, s0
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
    tail	rv_address_tls_add
.LBB10_22:                              # %next.817
    .cfi_restore_state
    .cfi_remember_state
    addi	a0, s4, -9
    li	a1, 2
    bgeu	a0, a1, .LBB10_24
# %bb.23:                               # %bb.apply_low
    mv	a0, s1
    mv	a1, s3
    mv	a2, s2
    mv	a3, s4
    mv	a4, s0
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
    tail	rv_address_low
.LBB10_24:                              # %next.826
    .cfi_restore_state
    .cfi_remember_state
    li	a1, 4
    li	a0, -1
    bltu	s4, a1, .LBB10_48
# %bb.25:                               # %next.687.i
    lbu	a0, 1(s2)
    lbu	a1, 5(s2)
    lbu	a2, 0(s2)
    lbu	a3, 2(s2)
    lbu	a4, 4(s2)
    lbu	a5, 6(s2)
    lbu	a6, 7(s2)
    lbu	a7, 3(s2)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi33:
    auipc	a4, %got_pcrel_hi(rv_address_safe)
    slli	a7, a7, 24
    ld	s1, %pcrel_lo(.Lpcrel_hi33)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    addi	s3, s0, 64
    or	s0, a1, a0
.LBB10_26:                              # %next.694.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB10_36
# %bb.27:                               # %bb.next.i
                                        #   in Loop: Header=BB10_26 Depth=1
    lbu	a0, 8(s1)
    addi	s1, s1, 8
    bnez	a0, .LBB10_26
    j	.LBB10_47
.LBB10_28:                              # %next.165.i
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(rv_address_pcrel_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB10_47
# %bb.29:
    li	s4, 2
.LBB10_30:                              # %bb.operand.i
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    call	asmx_rv_register
    beqz	a0, .LBB10_47
# %bb.31:                               # %next.196.i
    mv	s5, a0
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB10_47
# %bb.32:                               # %next.202.i
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    or	s2, a2, a0
    mv	a0, s2
    call	asmx_is_data_name
    beqz	a0, .LBB10_47
# %bb.33:                               # %next.209.i
    mv	a0, s0
    mv	a1, s5
    mv	a2, s2
    mv	a3, s4
    call	asmx_remember_address
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB10_48
# %bb.34:                               # %next.220.i
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(rv_address_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a0)
.LBB10_35:                              # %common.ret
    mv	a0, s1
    mv	a2, s3
    mv	a3, s5
    call	asmx_render
    li	a0, 1
    j	.LBB10_48
.LBB10_36:                              # %bb.destination.i
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    call	asmx_rv_register
    beqz	a0, .LBB10_47
# %bb.37:                               # %bb.next.i.i.preheader
    mv	s0, a0
.LBB10_38:                              # %bb.next.i.i
                                        # =>This Inner Loop Header: Depth=1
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
    or	s3, a2, a0
    beqz	s3, .LBB10_49
# %bb.39:                               # %next.22.i.i
                                        #   in Loop: Header=BB10_38 Depth=1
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB10_38
    j	.LBB10_47
.LBB10_40:                              # %next.181.i
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(rv_address_tprel_hi)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB10_47
# %bb.41:
    li	s4, 5
.LBB10_42:                              # %bb.operand.i77
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    call	asmx_rv_register
    beqz	a0, .LBB10_47
# %bb.43:                               # %next.196.i84
    mv	s5, a0
    lbu	a0, 0(a0)
    li	a1, 48
    beq	a0, a1, .LBB10_47
# %bb.44:                               # %next.202.i89
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    or	s2, a2, a0
    mv	a0, s2
    call	asmx_is_data_name
    beqz	a0, .LBB10_47
# %bb.45:                               # %next.209.i95
    mv	a0, s0
    mv	a1, s5
    mv	a2, s2
    mv	a3, s4
    call	asmx_remember_address
    mv	a1, a0
    li	a0, -1
    beqz	a1, .LBB10_48
# %bb.46:                               # %next.220.i98
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(rv_address_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    j	.LBB10_35
.LBB10_47:
    li	a0, -1
.LBB10_48:                              # %common.ret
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
.LBB10_49:
    .cfi_restore_state
    li	a0, 0
    j	.LBB10_48
.Lfunc_end10:
    .size	asmx_lower_rv_address, .Lfunc_end10-asmx_lower_rv_address
    .cfi_endproc
                                        # -- End function
    .type	rv_address_anchor,@object       # @rv_address_anchor
    .section	.rodata,"a",@progbits
    .globl	rv_address_anchor
rv_address_anchor:
    .asciz	".Lpcrel_hi"
    .size	rv_address_anchor, 11

    .type	rv_address_auipc,@object        # @rv_address_auipc
    .globl	rv_address_auipc
rv_address_auipc:
    .asciz	"auipc"
    .size	rv_address_auipc, 6

    .type	rv_address_lui,@object          # @rv_address_lui
    .globl	rv_address_lui
rv_address_lui:
    .asciz	"lui"
    .size	rv_address_lui, 4

    .type	rv_address_add,@object          # @rv_address_add
    .globl	rv_address_add
rv_address_add:
    .asciz	"add"
    .size	rv_address_add, 4

    .type	rv_address_addi,@object         # @rv_address_addi
    .globl	rv_address_addi
rv_address_addi:
    .asciz	"addi"
    .size	rv_address_addi, 5

    .type	rv_address_got_hi,@object       # @rv_address_got_hi
    .globl	rv_address_got_hi
rv_address_got_hi:
    .asciz	"%got_pcrel_hi"
    .size	rv_address_got_hi, 14

    .type	rv_address_pcrel_hi,@object     # @rv_address_pcrel_hi
    .globl	rv_address_pcrel_hi
rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"
    .size	rv_address_pcrel_hi, 10

    .type	rv_address_pcrel_lo,@object     # @rv_address_pcrel_lo
    .globl	rv_address_pcrel_lo
rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"
    .size	rv_address_pcrel_lo, 10

    .type	rv_address_hi,@object           # @rv_address_hi
    .globl	rv_address_hi
rv_address_hi:
    .asciz	"%hi"
    .size	rv_address_hi, 4

    .type	rv_address_lo,@object           # @rv_address_lo
    .globl	rv_address_lo
rv_address_lo:
    .asciz	"%lo"
    .size	rv_address_lo, 4

    .type	rv_address_tprel_hi,@object     # @rv_address_tprel_hi
    .globl	rv_address_tprel_hi
rv_address_tprel_hi:
    .asciz	"%tprel_hi"
    .size	rv_address_tprel_hi, 10

    .type	rv_address_tprel_add,@object    # @rv_address_tprel_add
    .globl	rv_address_tprel_add
rv_address_tprel_add:
    .asciz	"%tprel_add"
    .size	rv_address_tprel_add, 11

    .type	rv_address_tprel_lo,@object     # @rv_address_tprel_lo
    .globl	rv_address_tprel_lo
rv_address_tprel_lo:
    .asciz	"%tprel_lo"
    .size	rv_address_tprel_lo, 10

    .type	rv_address_tp,@object           # @rv_address_tp
    .globl	rv_address_tp
rv_address_tp:
    .asciz	"tp"
    .size	rv_address_tp, 3

    .type	rv_address_x4,@object           # @rv_address_x4
    .globl	rv_address_x4
rv_address_x4:
    .asciz	"x4"
    .size	rv_address_x4, 3

    .type	rv_address_access,@object       # @rv_address_access
    .globl	rv_address_access
rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"
    .size	rv_address_access, 89

    .type	rv_address_safe,@object         # @rv_address_safe
    .globl	rv_address_safe
rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"
    .size	rv_address_safe, 153

    .type	rv_address_widths,@object       # @rv_address_widths
    .globl	rv_address_widths
rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"
    .size	rv_address_widths, 28

    .type	rv_address_store_widths,@object # @rv_address_store_widths
    .globl	rv_address_store_widths
rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"
    .size	rv_address_store_widths, 16

    .type	rv_address_value,@object        # @rv_address_value
    .globl	rv_address_value
rv_address_value:
    .asciz	"    addr #b, #s\n"
    .size	rv_address_value, 17

    .type	rv_address_memory,@object       # @rv_address_memory
    .globl	rv_address_memory
rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_memory, 30

    .type	rv_address_tls_value,@object    # @rv_address_tls_value
    .globl	rv_address_tls_value
rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	rv_address_tls_value, 27

    .type	rv_address_tls_memory,@object   # @rv_address_tls_memory
    .globl	rv_address_tls_memory
rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_tls_memory, 40

    .type	rv_address_read,@object         # @rv_address_read
    .globl	rv_address_read
rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"
    .size	rv_address_read, 35

    .type	rv_address_write,@object        # @rv_address_write
    .globl	rv_address_write
rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"
    .size	rv_address_write, 36

    .type	rv_address_kill,@object         # @rv_address_kill
    .globl	rv_address_kill
rv_address_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	rv_address_kill, 19

    .section	".note.GNU-stack","",@progbits
