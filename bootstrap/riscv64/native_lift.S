    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	lift_emit                       # -- Begin function lift_emit
    .p2align	1
    .type	lift_emit,@function
lift_emit:                              # @lift_emit
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    mv	a2, a0
    mv	a0, a1
    mv	a1, a2
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end0:
    .size	lift_emit, .Lfunc_end0-lift_emit
                                        # -- End function
    .globl	lift_gcc_marker                 # -- Begin function lift_gcc_marker
    .p2align	1
    .type	lift_gcc_marker,@function
lift_gcc_marker:                        # @lift_gcc_marker
# %bb.0:                                # %entry
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 2(a0)
    lbu	a5, 3(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    slli	a2, a2, 48
    or	a4, a4, a5
    srli	a2, a2, 48
    or	a2, a2, a4
    slli	a2, a2, 32
    lui	a3, 271461
    srli	a2, a2, 32
    addi	a3, a3, -978
    xor	a3, a3, a2
    xori	a4, a1, 1
    or	a3, a3, a4
    beqz	a3, .LBB1_2
# %bb.1:                                # %entry
    lui	a3, 283749
    addi	a3, a3, -978
    xor	a2, a2, a3
    xori	a1, a1, 2
    or	a1, a1, a2
    snez	a1, a1
    bnez	a1, .LBB1_6
.LBB1_2:                                # %next.33
    lbu	a1, 4(a0)
    addi	a1, a1, -58
    zext.b	a1, a1
    li	a2, 246
    bltu	a1, a2, .LBB1_6
# %bb.3:                                # %bb.digits.preheader
    addi	a0, a0, 5
    li	a1, 10
.LBB1_4:                                # %bb.digits
                                        # =>This Inner Loop Header: Depth=1
    lbu	a2, 0(a0)
    beqz	a2, .LBB1_7
# %bb.5:                                # %next.49
                                        #   in Loop: Header=BB1_4 Depth=1
    addi	a2, a2, -48
    zext.b	a2, a2
    addi	a0, a0, 1
    bltu	a2, a1, .LBB1_4
.LBB1_6:
    li	a0, 0
    ret
.LBB1_7:
    li	a0, 1
    ret
.Lfunc_end1:
    .size	lift_gcc_marker, .Lfunc_end1-lift_gcc_marker
                                        # -- End function
    .globl	asmx_lift_native                # -- Begin function asmx_lift_native
    .p2align	1
    .type	asmx_lift_native,@function
asmx_lift_native:                       # @asmx_lift_native
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -464
    .cfi_def_cfa_offset 464
    sd	ra, 456(sp)                     # 8-byte Folded Spill
    sd	s0, 448(sp)                     # 8-byte Folded Spill
    sd	s1, 440(sp)                     # 8-byte Folded Spill
    sd	s2, 432(sp)                     # 8-byte Folded Spill
    sd	s3, 424(sp)                     # 8-byte Folded Spill
    sd	s4, 416(sp)                     # 8-byte Folded Spill
    sd	s5, 408(sp)                     # 8-byte Folded Spill
    sd	s6, 400(sp)                     # 8-byte Folded Spill
    sd	s7, 392(sp)                     # 8-byte Folded Spill
    sd	s8, 384(sp)                     # 8-byte Folded Spill
    sd	s9, 376(sp)                     # 8-byte Folded Spill
    sd	s10, 368(sp)                    # 8-byte Folded Spill
    sd	s11, 360(sp)                    # 8-byte Folded Spill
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
    sd	a5, 312(sp)                     # 8-byte Folded Spill
    sd	a4, 328(sp)                     # 8-byte Folded Spill
    mv	s2, a3
    mv	s1, a2
    mv	s3, a1
    sd	a0, 320(sp)                     # 8-byte Folded Spill
    call	tmpfile
    bnez	a0, .LBB2_1
    j	.LBB2_211
.LBB2_1:                                # %next.66
    mv	s4, a0
    lbu	a1, 8(s2)
    lbu	a2, 9(s2)
    lbu	a3, 10(s2)
    lbu	a4, 11(s2)
    lbu	a5, 12(s2)
    lbu	a6, 13(s2)
    lbu	a7, 14(s2)
    lbu	t0, 15(s2)
    lui	a0, 2
    slli	a2, a2, 8
    slli	a3, a3, 16
    or	a1, a1, a2
    slli	a4, a4, 24
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a6, a5
    or	a5, t0, a7
    or	a3, a3, a4
    or	a2, a2, a5
    or	a1, a1, a3
    slli	a2, a2, 32
    addi	t1, a0, 32
    or	s9, a2, a1
    add	a1, s9, t1
    sb	zero, 964(a1)
    sb	zero, 965(a1)
    sb	zero, 966(a1)
    sb	zero, 967(a1)
    sb	zero, 960(a1)
    sb	zero, 961(a1)
    sb	zero, 962(a1)
    sd	a1, 296(sp)                     # 8-byte Folded Spill
    sb	zero, 963(a1)
    lbu	a1, 41(s2)
    lbu	a2, 45(s2)
    lbu	a3, 44(s2)
    lbu	a4, 40(s2)
    lbu	a5, 42(s2)
    lbu	a6, 43(s2)
    lbu	a7, 46(s2)
    lbu	t0, 47(s2)
    slli	a1, a1, 8
    slli	a2, a2, 8
    or	a1, a1, a4
    or	a2, a2, a3
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    lbu	a7, 72(s3)
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a2, a2, 32
    or	a1, a1, a2
    sd	a1, 352(sp)                     # 8-byte Folded Spill
    addi	a1, a7, -2
    li	a2, 16
    andi	a3, a7, 254
    seqz	a4, a1
    sd	a7, 336(sp)                     # 8-byte Folded Spill
    sd	a4, 40(sp)                      # 8-byte Folded Spill
    sd	a3, 24(sp)                      # 8-byte Folded Spill
    sd	t1, 288(sp)                     # 8-byte Folded Spill
    bne	a7, a2, .LBB2_3
# %bb.2:                                # %next.66
    li	a1, 3
    j	.LBB2_4
.LBB2_3:
    addi	a1, a3, -4
    seqz	a1, a1
    slli	a1, a1, 1
    or	a1, a1, a4
.LBB2_4:                                # %next.66
    sd	a1, 304(sp)                     # 8-byte Folded Spill
    lbu	a1, 52(s2)
    sd	a1, 248(sp)                     # 8-byte Folded Spill
    lbu	a1, 53(s2)
    sd	a1, 192(sp)                     # 8-byte Folded Spill
    lbu	a1, 54(s2)
    sd	a1, 216(sp)                     # 8-byte Folded Spill
    lbu	a1, 55(s2)
    sd	a1, 208(sp)                     # 8-byte Folded Spill
    lbu	a1, 36(s2)
    sd	a1, 256(sp)                     # 8-byte Folded Spill
    lbu	a1, 37(s2)
    sd	a1, 200(sp)                     # 8-byte Folded Spill
    lbu	a1, 38(s2)
    sd	a1, 240(sp)                     # 8-byte Folded Spill
    lbu	a1, 39(s2)
    sd	a1, 224(sp)                     # 8-byte Folded Spill
    lbu	a1, 17(s1)
    lbu	a2, 68(s3)
    sd	a2, 184(sp)                     # 8-byte Folded Spill
    lbu	a2, 69(s3)
    sd	a2, 152(sp)                     # 8-byte Folded Spill
    lbu	a2, 70(s3)
    sd	a2, 176(sp)                     # 8-byte Folded Spill
    lbu	a2, 71(s3)
    sd	a2, 168(sp)                     # 8-byte Folded Spill
    lbu	a2, 16(s1)
    lbu	a3, 18(s1)
    lbu	a4, 19(s1)
    slli	a1, a1, 8
    lbu	a5, 48(s2)
    sd	a5, 160(sp)                     # 8-byte Folded Spill
    lbu	a5, 49(s2)
    sd	a5, 144(sp)                     # 8-byte Folded Spill
    lbu	a5, 50(s2)
    sd	a5, 136(sp)                     # 8-byte Folded Spill
    lbu	a5, 51(s2)
    sd	a5, 128(sp)                     # 8-byte Folded Spill
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    lbu	a2, 20(s1)
    lbu	a5, 21(s1)
    lbu	a6, 22(s1)
    lbu	a7, 23(s1)
    or	a3, a3, a4
    lbu	a4, 32(s2)
    sd	a4, 112(sp)                     # 8-byte Folded Spill
    lbu	a4, 33(s2)
    sd	a4, 72(sp)                      # 8-byte Folded Spill
    lbu	a4, 34(s2)
    sd	a4, 64(sp)                      # 8-byte Folded Spill
    lbu	s11, 35(s2)
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a2, a5
    or	a4, a7, a6
    or	a2, a2, a4
    lbu	a4, 64(s3)
    sd	a4, 56(sp)                      # 8-byte Folded Spill
    lbu	s0, 65(s3)
    lbu	s5, 66(s3)
    lbu	s6, 67(s3)
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    lbu	a4, 73(s3)
    sd	a4, 32(sp)                      # 8-byte Folded Spill
    sb	zero, 160(s1)
    sb	zero, 161(s1)
    sb	zero, 162(s1)
    sb	zero, 163(s1)
    sb	zero, 164(s1)
    sb	zero, 165(s1)
    sb	zero, 166(s1)
    sb	zero, 167(s1)
    sb	zero, 168(s1)
    sb	zero, 169(s1)
    sb	zero, 170(s1)
    sb	zero, 171(s1)
    sb	zero, 172(s1)
    sb	zero, 173(s1)
    sb	zero, 174(s1)
    sb	zero, 175(s1)
    lbu	a4, 0(s2)
    sd	a4, 88(sp)                      # 8-byte Folded Spill
    lbu	s7, 1(s2)
    lbu	s10, 2(s2)
    lbu	a4, 3(s2)
    sd	a4, 48(sp)                      # 8-byte Folded Spill
    lbu	a4, 4(s2)
    sd	a4, 120(sp)                     # 8-byte Folded Spill
    lbu	a4, 5(s2)
    sd	a4, 80(sp)                      # 8-byte Folded Spill
    lbu	a4, 6(s2)
    sd	a4, 104(sp)                     # 8-byte Folded Spill
    lbu	a4, 7(s2)
    sd	a4, 96(sp)                      # 8-byte Folded Spill
    or	a1, a1, a3
    slli	a2, a2, 32
    or	s2, a2, a1
    ld	a1, 352(sp)                     # 8-byte Folded Reload
    add	a0, a0, a1
    sd	a0, 344(sp)                     # 8-byte Folded Spill
    beqz	s2, .LBB2_9
# %bb.5:
    li	s3, -1
.LBB2_6:                                # %next.127
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s2
    ld	a1, 336(sp)                     # 8-byte Folded Reload
    call	asmx_native_word_contract
    bnez	a0, .LBB2_7
    j	.LBB2_204
.LBB2_7:                                # %next.134
                                        #   in Loop: Header=BB2_6 Depth=1
    ld	s8, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s8
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    mv	a2, s2
    call	asmx_native_extern_line
    mv	a0, s8
    mv	a1, s4
    call	fputs
    bne	a0, s3, .LBB2_8
    j	.LBB2_204
.LBB2_8:                                # %next.148
                                        #   in Loop: Header=BB2_6 Depth=1
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    bnez	s2, .LBB2_6
.LBB2_9:                                # %bb.next_line.preheader
    sd	zero, 264(sp)                   # 8-byte Folded Spill
    sd	zero, 16(sp)                    # 8-byte Folded Spill
    sd	zero, 0(sp)                     # 8-byte Folded Spill
    li	s2, 0
    li	s3, 0
    sd	zero, 272(sp)                   # 8-byte Folded Spill
    sd	zero, 232(sp)                   # 8-byte Folded Spill
    ld	a0, 192(sp)                     # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 248(sp)                     # 8-byte Folded Reload
    or	a0, a0, a1
    ld	a1, 216(sp)                     # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 208(sp)                     # 8-byte Folded Reload
    slli	a2, a2, 24
    or	a1, a1, a2
    ld	a2, 200(sp)                     # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	a3, 256(sp)                     # 8-byte Folded Reload
    or	a2, a2, a3
    ld	a3, 240(sp)                     # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 224(sp)                     # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 152(sp)                     # 8-byte Folded Reload
    slli	a5, a5, 8
    or	a3, a3, a4
    ld	a4, 184(sp)                     # 8-byte Folded Reload
    or	a4, a4, a5
    ld	a5, 176(sp)                     # 8-byte Folded Reload
    slli	a5, a5, 16
    ld	a6, 168(sp)                     # 8-byte Folded Reload
    slli	a6, a6, 24
    or	a5, a6, a5
    ld	a6, 144(sp)                     # 8-byte Folded Reload
    slli	a6, a6, 8
    ld	a7, 136(sp)                     # 8-byte Folded Reload
    slli	a7, a7, 16
    ld	t0, 128(sp)                     # 8-byte Folded Reload
    slli	t0, t0, 24
    ld	t1, 160(sp)                     # 8-byte Folded Reload
    or	a6, a6, t1
    or	a7, t0, a7
    or	a0, a0, a1
    ld	s8, 72(sp)                      # 8-byte Folded Reload
    slli	s8, s8, 8
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    slli	s11, s11, 24
    ld	t0, 112(sp)                     # 8-byte Folded Reload
    or	t0, s8, t0
    or	a1, s11, a1
    or	a2, a2, a3
    slli	s0, s0, 8
    slli	s5, s5, 16
    slli	s6, s6, 24
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    or	a3, a3, s0
    or	t1, s6, s5
    or	a4, a4, a5
    ld	t3, 336(sp)                     # 8-byte Folded Reload
    addi	a5, t3, -3
    addi	t2, t3, -11
    or	a6, a7, a6
    slli	a0, a0, 32
    or	a1, a1, t0
    slli	a2, a2, 32
    or	a3, t1, a3
    slli	a4, a4, 32
    seqz	t0, a5
    seqz	a5, t2
    addi	a7, t3, -14
    or	a0, a0, a6
    sd	a0, 176(sp)                     # 8-byte Folded Spill
    or	a1, a1, a2
    sd	a1, 240(sp)                     # 8-byte Folded Spill
    or	a3, a3, a4
    sd	a3, 192(sp)                     # 8-byte Folded Spill
    seqz	a0, a7
    sd	a0, 216(sp)                     # 8-byte Folded Spill
    sd	t0, 208(sp)                     # 8-byte Folded Spill
    or	a0, t0, a5
    sd	a0, 224(sp)                     # 8-byte Folded Spill
    slli	s7, s7, 8
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    or	a0, s7, a0
    slli	s10, s10, 16
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 24
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	a3, 104(sp)                     # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 96(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 120(sp)                     # 8-byte Folded Reload
    or	a2, a2, a5
    or	a3, a3, a4
    or	a1, a1, s10
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    sd	a0, 200(sp)                     # 8-byte Folded Spill
    sltiu	a0, t3, 12
    ld	a1, 352(sp)                     # 8-byte Folded Reload
    ld	a2, 288(sp)                     # 8-byte Folded Reload
    add	a1, a1, a2
    sd	a1, 288(sp)                     # 8-byte Folded Spill
    xori	a0, a0, 1
    sd	a0, 184(sp)                     # 8-byte Folded Spill
    li	s5, -1
    lui	a0, 1
    addi	a0, a0, -2036
    sd	a0, 168(sp)                     # 8-byte Folded Spill
    lui	a0, 6
    addi	a0, a0, 611
    sd	a0, 160(sp)                     # 8-byte Folded Spill
    sd	s4, 280(sp)                     # 8-byte Folded Spill
.LBB2_10:                               # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    mv	s8, s3
    ld	a0, 320(sp)                     # 8-byte Folded Reload
    mv	a1, s9
    ld	a2, 304(sp)                     # 8-byte Folded Reload
    ld	a3, 328(sp)                     # 8-byte Folded Reload
    ld	a4, 312(sp)                     # 8-byte Folded Reload
    call	asmx_host_tokenize
    bne	a0, s5, .LBB2_11
    j	.LBB2_209
.LBB2_11:                               # %bb.next_line
                                        #   in Loop: Header=BB2_10 Depth=1
    beqz	a0, .LBB2_205
# %bb.12:                               # %next.167
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 25(s9)
    lbu	a1, 26(s9)
    lbu	a2, 29(s9)
    lbu	a3, 24(s9)
    lbu	a4, 27(s9)
    lbu	a5, 28(s9)
    lbu	a6, 30(s9)
    lbu	a7, 31(s9)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 8
    or	a0, a0, a3
    slli	a4, a4, 24
    or	a2, a2, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a3, a7, a6
    lbu	a5, 793(s9)
    or	a1, a1, a4
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    lbu	a1, 792(s9)
    lbu	a3, 794(s9)
    lbu	a4, 795(s9)
    slli	a5, a5, 8
    lbu	a6, 796(s9)
    lbu	a7, 797(s9)
    lbu	t0, 798(s9)
    lbu	t1, 799(s9)
    or	a0, a0, a2
    or	a1, a1, a5
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a4, a7, a6
    or	a2, t1, t0
    or	a1, a1, a3
    or	t2, a2, a4
    ld	t1, 296(sp)                     # 8-byte Folded Reload
    lbu	a2, 960(t1)
    lbu	a3, 961(t1)
    lbu	a4, 962(t1)
    lbu	a5, 963(t1)
    lbu	a6, 964(t1)
    lbu	a7, 965(t1)
    lbu	t0, 966(t1)
    lbu	t1, 967(t1)
    slli	t2, t2, 32
    slli	a3, a3, 8
    or	a3, a3, a2
    slli	a4, a4, 16
    slli	a5, a5, 24
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a7, a7, a6
    or	t0, t1, t0
    or	a4, a4, a5
    or	s0, t0, a7
    or	a3, a3, a4
    slli	a4, s0, 32
    or	a5, t2, a1
    or	s11, a4, a3
    srli	s10, s11, 8
    srli	s6, s11, 16
    srli	s4, s11, 24
    srliw	s3, s0, 8
    srliw	s5, s0, 16
    srliw	s7, s0, 24
    sb	a6, 148(s1)
    sb	s3, 149(s1)
    sb	s5, 150(s1)
    sb	s7, 151(s1)
    sb	a2, 144(s1)
    sb	s10, 145(s1)
    sb	s6, 146(s1)
    sb	s4, 147(s1)
    ld	a1, 288(sp)                     # 8-byte Folded Reload
    sb	zero, 4(a1)
    sb	zero, 5(a1)
    sb	zero, 6(a1)
    sb	zero, 7(a1)
    sb	zero, 0(a1)
    sb	zero, 1(a1)
    sb	zero, 2(a1)
    sb	zero, 3(a1)
    beqz	s2, .LBB2_16
# %bb.13:                               # %bb.delay_slot
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(lift_nop)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    mv	s0, a5
    call	asmx_streq
    mv	a3, s0
    addi	a1, s0, -1
    seqz	a1, a1
    and	a0, a0, a1
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    li	s5, -1
    li	a1, 3
    bgeu	a1, s2, .LBB2_19
# %bb.14:                               # %bb.sparc_slot
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 5
    bne	s2, a1, .LBB2_33
# %bb.15:                               # %bb.sparc_restore
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s1
    call	asmx_sparc_restore
    li	a1, 1
    beq	a0, a1, .LBB2_35
    j	.LBB2_209
.LBB2_16:                               # %next.180
                                        #   in Loop: Header=BB2_10 Depth=1
    sd	a0, 256(sp)                     # 8-byte Folded Spill
    addi	a0, s9, 24
    mv	a1, a5
    ld	a2, 264(sp)                     # 8-byte Folded Reload
    mv	s2, a5
    call	asmx_native_data_line
    beqz	a0, .LBB2_28
# %bb.17:                               # %next.180
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s5, -1
    bne	a0, s5, .LBB2_18
    j	.LBB2_214
.LBB2_18:                               # %next.193
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s2, 0
    addi	a0, a0, -1
    seqz	a0, a0
    sd	a0, 264(sp)                     # 8-byte Folded Spill
    mv	s3, s8
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    j	.LBB2_10
.LBB2_19:                               # %next.536
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 1
    beq	s2, a1, .LBB2_40
# %bb.20:                               # %bb.mips_slot
                                        #   in Loop: Header=BB2_10 Depth=1
    bnez	a0, .LBB2_24
# %bb.21:                               # %next.544
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 0(sp)                       # 8-byte Folded Reload
    beqz	a0, .LBB2_209
# %bb.22:                               # %next.546
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a5, 1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	a4, 240(sp)                     # 8-byte Folded Reload
    ld	a6, 16(sp)                      # 8-byte Folded Reload
    ld	a7, 216(sp)                     # 8-byte Folded Reload
    call	asmx_lower_mips_o32
    li	a1, 1
    bne	a0, a1, .LBB2_209
# %bb.23:                               # %next.566
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s4
    call	fputs
    beq	a0, s5, .LBB2_209
.LBB2_24:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s0, 0
    addi	a0, s2, -2
    seqz	s8, a0
    addi	s8, s8, 1
    li	a0, 2
    bne	s2, a0, .LBB2_43
# %bb.25:                               # %bb.delayed_transfer
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a7, 232(sp)                     # 8-byte Folded Reload
    beqz	a7, .LBB2_43
# %bb.26:                               # %next.582
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 17(a7)
    lbu	a1, 16(a7)
    lbu	a2, 21(a7)
    lbu	a3, 22(a7)
    lbu	a4, 23(a7)
    lbu	a5, 20(a7)
    lbu	a6, 18(a7)
    lbu	a7, 19(a7)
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
    li	a1, 6
    beq	a0, a1, .LBB2_51
# %bb.27:                               # %next.582
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 240(sp)                     # 8-byte Folded Reload
    j	.LBB2_52
.LBB2_28:                               # %bb.text_line
                                        #   in Loop: Header=BB2_10 Depth=1
    sd	s2, 248(sp)                     # 8-byte Folded Spill
    ld	s2, 336(sp)                     # 8-byte Folded Reload
    li	a0, 1
    bne	s2, a0, .LBB2_44
# %bb.29:                               # %bb.text_line
                                        #   in Loop: Header=BB2_10 Depth=1
    bne	s8, a0, .LBB2_44
# %bb.30:                               # %next.204
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s9, 24
    ld	a1, 248(sp)                     # 8-byte Folded Reload
    mv	a2, s1
    call	asmx_x86_frame_registers
    beqz	a0, .LBB2_213
# %bb.31:                               # %next.213
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 169(s1)
    lbu	a1, 168(s1)
    lbu	a2, 173(s1)
    lbu	a3, 174(s1)
    lbu	a4, 175(s1)
    lbu	a5, 172(s1)
    lbu	a6, 170(s1)
    lbu	a7, 171(s1)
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
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB2_62
.LBB2_32:                               # %bb.x86_setcc
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	s0, 248(sp)                     # 8-byte Folded Reload
    mv	a3, s0
    addi	a4, s1, 40
    mv	a5, s1
    call	asmx_lower_x86_setcc
    mv	a3, s0
    mv	s0, s3
    li	s5, -1
    ld	a2, 256(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_79
    j	.LBB2_71
.LBB2_33:                               # %next.592
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_36
# %bb.34:                               # %next.594
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a5, 1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s1
    ld	a6, 240(sp)                     # 8-byte Folded Reload
    call	asmx_lower_sparc
    li	a1, 1
    bne	a0, a1, .LBB2_209
.LBB2_35:                               # %next.623
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s4
    call	fputs
    beq	a0, s5, .LBB2_209
.LBB2_36:                               # %bb.sparc_transfer
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 5
    bltu	a0, s2, .LBB2_42
# %bb.37:                               # %bb.sparc_return
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(lift_sparc_return)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
    li	s8, 2
    ld	t0, 232(sp)                     # 8-byte Folded Reload
    beqz	t0, .LBB2_52
# %bb.38:                               # %next.637
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a1, 17(t0)
    lbu	a2, 16(t0)
    lbu	a3, 21(t0)
    lbu	a4, 22(t0)
    lbu	a5, 23(t0)
    lbu	a6, 20(t0)
    lbu	a7, 18(t0)
    lbu	t0, 19(t0)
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
    or	a2, a2, a1
    li	a1, 6
    bne	a2, a1, .LBB2_49
# %bb.39:                               #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(lift_void_return)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    j	.LBB2_52
.LBB2_40:                               # %next.540
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s2, 0
    mv	s3, s8
.LBB2_41:                               # %next.540
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_10
    j	.LBB2_210
.LBB2_42:                               # %bb.sparc_branch
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s8, 1
    li	s0, 0
    li	a0, 7
    beq	s2, a0, .LBB2_67
.LBB2_43:                               #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 240(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_44:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 2
    bne	s2, a1, .LBB2_56
# %bb.45:                               # %bb.try_arm_tls
                                        #   in Loop: Header=BB2_10 Depth=1
    bne	s8, a0, .LBB2_56
# %bb.46:                               # %next.289
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s9, 24
    ld	a1, 248(sp)                     # 8-byte Folded Reload
    mv	a2, s1
    ld	a3, 344(sp)                     # 8-byte Folded Reload
    call	asmx_arm_frame_registers
    beqz	a0, .LBB2_213
# %bb.47:                               # %next.300
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	s3, 344(sp)                     # 8-byte Folded Reload
    mv	a1, s3
    addi	s4, s9, 24
    mv	a2, s4
    ld	s6, 248(sp)                     # 8-byte Folded Reload
    mv	a3, s6
    mv	a4, s1
    call	asmx_lower_arm_tls_pointer
    beqz	a0, .LBB2_68
# %bb.48:                               #   in Loop: Header=BB2_10 Depth=1
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    li	s5, -1
    j	.LBB2_78
.LBB2_49:                               # %next.643
                                        #   in Loop: Header=BB2_10 Depth=1
    andi	a1, a2, -2
    li	a3, 4
    bne	a1, a3, .LBB2_52
# %bb.50:                               # %next.649
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s2, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s2
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    call	asmx_sparc_float_return
    li	s0, 0
    mv	a0, s2
    j	.LBB2_53
.LBB2_51:                               #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(lift_void_return)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
.LBB2_52:                               #   in Loop: Header=BB2_10 Depth=1
    li	s0, 0
.LBB2_53:                               # %bb.emit
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a1, s4
    call	fputs
    mv	s2, s0
.LBB2_54:                               # %bb.emit
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	s3, s8
.LBB2_55:                               # %bb.emit
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    bne	a0, s5, .LBB2_10
    j	.LBB2_210
.LBB2_56:                               # %bb.try_rv32_pointer
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s8, -1
    seqz	a0, a0
    ld	a1, 224(sp)                     # 8-byte Folded Reload
    and	a0, a0, a1
    beqz	a0, .LBB2_58
# %bb.57:                               # %next.318
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s9, 24
    ld	a1, 248(sp)                     # 8-byte Folded Reload
    mv	a2, s1
    ld	a3, 208(sp)                     # 8-byte Folded Reload
    call	asmx_rv_frame_registers
    beqz	a0, .LBB2_213
.LBB2_58:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s0, 0
    li	a0, 11
    bne	s2, a0, .LBB2_69
# %bb.59:                               # %bb.rv32_pointer
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    li	s5, -1
    li	a0, 1
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    ld	a2, 256(sp)                     # 8-byte Folded Reload
    bne	s8, a0, .LBB2_71
# %bb.60:                               # %next.334
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	a4, 16(sp)                      # 8-byte Folded Reload
    mv	a5, s1
    call	asmx_lower_rv32_pointer
    bnez	a0, .LBB2_78
# %bb.61:                               #   in Loop: Header=BB2_10 Depth=1
    li	s0, 0
    j	.LBB2_70
.LBB2_62:                               # %next.217
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	s5, 344(sp)                     # 8-byte Folded Reload
    mv	a1, s5
    addi	s6, s9, 24
    mv	a2, s6
    ld	s7, 248(sp)                     # 8-byte Folded Reload
    mv	a3, s7
    mv	a4, s1
    call	asmx_lower_x86_tls_dynamic
    bnez	a0, .LBB2_66
# %bb.63:                               # %next.230
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s5
    mv	a2, s6
    mv	a3, s7
    mv	a4, s1
    call	asmx_lower_x86_tls_module
    bnez	a0, .LBB2_66
# %bb.64:                               # %next.243
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s5
    mv	a2, s6
    mv	a3, s7
    mv	a4, s1
    call	asmx_lower_x86_tls_initial
    bnez	a0, .LBB2_66
# %bb.65:                               # %next.256
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s5
    mv	a2, s6
    mv	a3, s7
    mv	a4, s1
    call	asmx_lower_x86_tls_pointer
    beqz	a0, .LBB2_32
.LBB2_66:                               #   in Loop: Header=BB2_10 Depth=1
    li	s5, -1
    j	.LBB2_78
.LBB2_67:                               # %next.661
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s1, 40
    sb	zero, 4(a0)
    sb	zero, 5(a0)
    sb	zero, 6(a0)
    sb	zero, 7(a0)
    sb	zero, 0(a0)
    sb	zero, 1(a0)
    sb	zero, 2(a0)
    sb	zero, 3(a0)
    ld	a0, 240(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_68:                               # %bb.arm_reservation
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s3
    mv	a2, s4
    mv	a3, s6
    mv	a4, s1
    call	asmx_lower_arm_reservation
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    li	s5, -1
    mv	a3, s6
    ld	a2, 256(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_79
    j	.LBB2_74
.LBB2_69:                               #   in Loop: Header=BB2_10 Depth=1
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    li	s5, -1
.LBB2_70:                               # %next.354
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    ld	a2, 256(sp)                     # 8-byte Folded Reload
.LBB2_71:                               # %next.354
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s8, -1
    seqz	a0, a0
    ld	a1, 224(sp)                     # 8-byte Folded Reload
    and	a0, a0, a1
    beqz	a0, .LBB2_73
# %bb.72:                               # %next.359
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s1
    mv	a5, s2
    call	asmx_lower_rv_reservation
    ld	a2, 256(sp)                     # 8-byte Folded Reload
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_79
.LBB2_73:                               # %bb.pointers
                                        #   in Loop: Header=BB2_10 Depth=1
    beqz	s0, .LBB2_75
.LBB2_74:                               # %bb.arm_symbol
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s1
    call	asmx_lower_arm_address
    j	.LBB2_78
.LBB2_75:                               # %next.392
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 3
    bne	s2, a0, .LBB2_82
# %bb.76:                               # %next.392
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    bne	s8, a0, .LBB2_82
# %bb.77:                               # %next.397
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s1
    call	asmx_lower_rv_address
.LBB2_78:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a2, 256(sp)                     # 8-byte Folded Reload
.LBB2_79:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_10 Depth=1
    beqz	a0, .LBB2_82
# %bb.80:                               # %bb.symbol_status
                                        #   in Loop: Header=BB2_10 Depth=1
    beq	a0, s5, .LBB2_209
# %bb.81:                               # %next.425
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    mv	a1, s4
    call	fputs
    li	s2, 0
    j	.LBB2_54
.LBB2_82:                               # %bb.labels
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(lift_globl)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, a2
    mv	s0, a2
    call	asmx_streq
    bnez	a0, .LBB2_84
# %bb.83:                               # %next.440
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(lift_global)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB2_92
.LBB2_84:                               # %bb.global_label
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 2
    ld	a0, 248(sp)                     # 8-byte Folded Reload
    bne	a0, a1, .LBB2_209
# %bb.85:                               # %next.668
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    beqz	s6, .LBB2_89
# %bb.86:                               # %next.670
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 32(sp)                      # 8-byte Folded Reload
    bnez	a0, .LBB2_210
# %bb.87:                               # %next.670
                                        #   in Loop: Header=BB2_10 Depth=1
    bne	s8, a1, .LBB2_210
# %bb.88:                               # %next.676
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s6
    call	free
    li	s3, 0
    j	.LBB2_90
.LBB2_89:                               #   in Loop: Header=BB2_10 Depth=1
    mv	s3, s8
.LBB2_90:                               # %bb.copy_name
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 33(s9)
    lbu	a1, 32(s9)
    lbu	a2, 37(s9)
    lbu	a3, 38(s9)
    lbu	a4, 39(s9)
    lbu	a5, 36(s9)
    lbu	a6, 34(s9)
    lbu	a7, 35(s9)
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
    mv	a0, s6
    call	asmx_is_identifier
    beqz	a0, .LBB2_204
# %bb.91:                               # %next.685
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s6
    call	strdup
    li	s2, 0
    li	s6, 0
    sd	a0, 272(sp)                     # 8-byte Folded Spill
    bnez	a0, .LBB2_10
    j	.LBB2_210
.LBB2_92:                               # %next.448
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 2
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    bne	a3, a0, .LBB2_103
# %bb.93:                               # %next.452
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 33(s9)
    lbu	a1, 32(s9)
    lbu	a2, 37(s9)
    lbu	t0, 38(s9)
    lbu	a4, 39(s9)
    lbu	a5, 36(s9)
    lbu	a6, 34(s9)
    lbu	a7, 35(s9)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 8
    slli	t0, t0, 16
    slli	a4, a4, 24
    or	a2, a2, a5
    or	a4, a4, t0
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a1, 58
    bne	a0, a1, .LBB2_103
# %bb.94:                               # %bb.label
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    beqz	s8, .LBB2_132
# %bb.95:                               # %next.692
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a1, s8
    call	lift_gcc_marker
    li	s2, 0
    mv	s3, s8
    bnez	a0, .LBB2_10
# %bb.96:                               # %next.699
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(lift_end)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    li	a2, 10
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    call	strncmp
    beqz	a0, .LBB2_159
# %bb.97:                               # %bb.block
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 48(s1)
    bnez	a0, .LBB2_209
# %bb.98:                               # %next.716
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    sb	a0, 49(s1)
    sb	zero, 44(s1)
    sb	zero, 45(s1)
    sb	zero, 46(s1)
    sb	zero, 47(s1)
    sb	zero, 40(s1)
    sb	zero, 41(s1)
    sb	zero, 42(s1)
    sb	zero, 43(s1)
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    call	asmx_native_label
    mv	s3, a0
    ld	a0, 336(sp)                     # 8-byte Folded Reload
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    beqz	s3, .LBB2_209
# %bb.99:                               # %next.725
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 11
    bltu	a1, a0, .LBB2_102
# %bb.100:                              # %next.725
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a1, 168(sp)                     # 8-byte Folded Reload
    srl	a0, a1, a0
    andi	a0, a0, 1
    beqz	a0, .LBB2_102
# %bb.101:                              # %next.730
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s1
    ld	a1, 256(sp)                     # 8-byte Folded Reload
    call	asmx_reservation_label
    beqz	a0, .LBB2_209
.LBB2_102:                              # %bb.emit_block
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(lift_block)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s0
    ld	a2, 344(sp)                     # 8-byte Folded Reload
    mv	a3, s3
    call	asmx_render
    mv	a0, s0
    mv	a1, s4
    call	fputs
    j	.LBB2_131
.LBB2_103:                              # %bb.metadata
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    lbu	a0, 0(a0)
    li	a1, 46
    bne	a0, a1, .LBB2_114
# %bb.104:                              # %next.466
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    li	a1, 14
    bne	a0, a1, .LBB2_106
# %bb.105:                              # %next.468
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s9, 24
    mv	a1, a3
    ld	a2, 0(sp)                       # 8-byte Folded Reload
    call	asmx_mips_o32_reorder
    sd	a0, 0(sp)                       # 8-byte Folded Spill
.LBB2_106:                              # %bb.known_metadata
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 16
    bne	s2, a0, .LBB2_108
# %bb.107:                              # %next.477
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    call	asmx_sparc_metadata
    li	s2, 0
    mv	s3, s8
    bnez	a0, .LBB2_10
.LBB2_108:                              # %bb.general_metadata
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    call	asmx_native_metadata
    li	s2, 0
    mv	s3, s8
    bnez	a0, .LBB2_10
# %bb.109:                              # %next.487
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(lift_section)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB2_209
# %bb.110:                              # %next.487
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 2
    ld	a1, 248(sp)                     # 8-byte Folded Reload
    bne	s8, a0, .LBB2_209
# %bb.111:                              # %next.487
                                        #   in Loop: Header=BB2_10 Depth=1
    bltu	a1, a0, .LBB2_209
# %bb.112:                              # %next.503
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 33(s9)
    lbu	a1, 32(s9)
    lbu	a2, 37(s9)
    lbu	a3, 38(s9)
    lbu	a4, 39(s9)
    lbu	a5, 36(s9)
    lbu	a6, 34(s9)
    lbu	a7, 35(s9)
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
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(lift_gnu_stack)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s6
    call	asmx_streq
    li	s2, 0
    li	s3, 2
    bnez	a0, .LBB2_10
# %bb.113:                              # %next.513
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(lift_quoted_stack)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s6
    call	asmx_streq
    li	s2, 0
    j	.LBB2_41
.LBB2_114:                              # %bb.opcode
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    bne	s8, a0, .LBB2_209
# %bb.115:                              # %next.849
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    li	a0, 3
    bgeu	a0, s2, .LBB2_124
.LBB2_116:                              # %bb.registers
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, s2, -1
    li	a1, 15
    bltu	a1, a0, .LBB2_160
# %bb.117:                              # %bb.registers
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi11:
    auipc	a1, %pcrel_hi(.LJTI2_0)
    slli	a0, a0, 2
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi11)
    add	a0, a0, a1
    lw	a0, 0(a0)
    add	a0, a0, a1
    jr	a0
.LBB2_118:                              # %bb.maybe_rv_float
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s2
    call	asmx_lower_rv_atomic
    bnez	a0, .LBB2_178
# %bb.119:                              # %next.1075
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 3
    bne	s2, a0, .LBB2_121
# %bb.120:                              # %next.1079
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    call	asmx_lower_rv_float
    bnez	a0, .LBB2_178
.LBB2_121:                              # %bb.integer_risc
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	s0, 248(sp)                     # 8-byte Folded Reload
    mv	a3, s0
    mv	a4, s2
    call	asmx_lower_data_address
    bnez	a0, .LBB2_178
# %bb.122:                              # %next.1103
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s0
    mv	a4, s2
    call	asmx_lower_risc_integer
    bnez	a0, .LBB2_178
# %bb.123:                              # %next.1116
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s0
    ld	a4, 336(sp)                     # 8-byte Folded Reload
    call	asmx_lower_risc_full
    j	.LBB2_178
.LBB2_124:                              # %next.853
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s4
    addi	a1, s9, 24
    mv	a2, a3
    mv	a3, s2
    mv	a4, s1
    mv	a5, s0
    call	asmx_lift_tail
    bltz	a0, .LBB2_209
# %bb.125:                              # %next.870
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s2, 0
    li	s3, 2
    bnez	a0, .LBB2_10
# %bb.126:                              # %next.872
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s2, 336(sp)                     # 8-byte Folded Reload
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    li	a0, 1
    ld	a2, 248(sp)                     # 8-byte Folded Reload
    bne	s2, a0, .LBB2_130
# %bb.127:                              # %next.876
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 256(sp)                     # 8-byte Folded Reload
    lbu	a0, 0(a0)
    li	a1, 106
    bne	a0, a1, .LBB2_130
# %bb.128:                              # %next.882
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 48(s1)
    bnez	a0, .LBB2_209
# %bb.129:                              # %next.886
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    sb	a0, 49(s1)
.LBB2_130:                              # %bb.stack
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s4
    addi	a1, s9, 24
    mv	a3, s2
    mv	a4, s1
    mv	a5, s0
    call	asmx_lift_stack
    beqz	a0, .LBB2_153
.LBB2_131:                              # %bb.stack
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s2, 0
    li	s3, 1
    j	.LBB2_55
.LBB2_132:                              # %bb.function_entry
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    bnez	s6, .LBB2_137
# %bb.133:                              # %next.756
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	s3, a0
    lbu	a0, 32(sp)                      # 8-byte Folded Reload
    bnez	a0, .LBB2_135
# %bb.134:                              # %next.758
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s3
    mv	a1, s1
    call	asmx_get_native_signature
    ld	s3, 256(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB2_204
.LBB2_135:                              # %bb.implicit_entry
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s3
    call	asmx_is_identifier
    beqz	a0, .LBB2_204
# %bb.136:                              # %next.770
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s3
    call	strdup
    mv	s6, a0
    mv	a0, s3
    beqz	s6, .LBB2_210
.LBB2_137:                              # %bb.match_entry
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a1, s6
    call	asmx_streq
    beqz	a0, .LBB2_210
# %bb.138:                              # %next.782
                                        #   in Loop: Header=BB2_10 Depth=1
    sd	s6, 272(sp)                     # 8-byte Folded Spill
    mv	a0, s6
    mv	a1, s1
    call	asmx_get_native_signature
    sd	a0, 232(sp)                     # 8-byte Folded Spill
    beqz	a0, .LBB2_145
# %bb.139:                              # %next.789
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	s3, a0
    lbu	a0, 9(a0)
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
    bnez	a0, .LBB2_209
# %bb.140:                              # %next.793
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s3
    mv	a1, s2
    call	asmx_native_word_contract
    beqz	a0, .LBB2_209
# %bb.141:                              # %next.800
                                        #   in Loop: Header=BB2_10 Depth=1
    sb	zero, 12(s3)
    sb	zero, 13(s3)
    sb	zero, 14(s3)
    sb	zero, 15(s3)
    li	a0, 1
    sb	a0, 8(s3)
    sb	zero, 9(s3)
    sb	zero, 10(s3)
    sb	zero, 11(s3)
    lbu	a0, 9(s1)
    lbu	a1, 8(s1)
    lbu	a2, 10(s1)
    lbu	a3, 11(s1)
    lbu	a4, 13(s1)
    lbu	a5, 14(s1)
    lbu	a6, 15(s1)
    lbu	a7, 12(s1)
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
    or	a0, a0, a1
    addi	a0, a0, -1
    srli	a1, a0, 32
    srli	a2, a0, 8
    srli	a3, a0, 24
    srli	a4, a0, 16
    srli	a5, a0, 40
    srli	a6, a0, 56
    srli	a7, a0, 48
    sb	a1, 12(s1)
    sb	a5, 13(s1)
    sb	a7, 14(s1)
    sb	a6, 15(s1)
    sb	a0, 8(s1)
    sb	a2, 9(s1)
    sb	a4, 10(s1)
    sb	a3, 11(s1)
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 2(s3)
    lbu	a3, 3(s3)
    slli	a0, a0, 8
    lbu	a4, 5(s3)
    or	a0, a0, a1
    lbu	a1, 4(s3)
    lbu	a5, 6(s3)
    lbu	a6, 7(s3)
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    or	a0, a0, a2
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
    lbu	a3, 17(s3)
    lbu	a4, 20(s3)
    lbu	a5, 21(s3)
    or	a1, a1, a2
    lbu	a2, 16(s3)
    lbu	a6, 18(s3)
    lbu	a7, 19(s3)
    lbu	t0, 22(s3)
    lbu	t1, 23(s3)
    slli	a3, a3, 8
    slli	a5, a5, 8
    or	a2, a2, a3
    or	a4, a4, a5
    slli	a1, a1, 32
    slli	a6, a6, 16
    slli	t0, t0, 16
    slli	t1, t1, 24
    slli	a7, a7, 24
    or	a3, t1, t0
    or	a5, a7, a6
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a0, a0, a1
    sd	a0, 192(sp)                     # 8-byte Folded Spill
    or	a0, a3, a2
    j	.LBB2_147
.LBB2_142:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	a4, 240(sp)                     # 8-byte Folded Reload
    li	a5, 0
    ld	a6, 16(sp)                      # 8-byte Folded Reload
    ld	a7, 216(sp)                     # 8-byte Folded Reload
    call	asmx_lower_mips_o32
    mv	s8, a0
    li	s3, 1
    li	a0, 3
    beq	s8, a0, .LBB2_170
# %bb.143:                              # %bb.mips_o32
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s2, 2
    li	a0, 4
    beq	s8, a0, .LBB2_10
    j	.LBB2_179
.LBB2_144:                              # %bb.arm
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s2
    call	asmx_lower_arm32
    j	.LBB2_178
.LBB2_145:                              # %bb.positional_arity
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 32(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB2_209
# %bb.146:                              #   in Loop: Header=BB2_10 Depth=1
    li	a0, 0
.LBB2_147:                              # %bb.function_header
                                        #   in Loop: Header=BB2_10 Depth=1
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 156(s1)
    sb	a5, 157(s1)
    sb	a6, 158(s1)
    sb	a7, 159(s1)
    sb	a0, 152(s1)
    sb	a1, 153(s1)
    sb	a2, 154(s1)
    sb	a3, 155(s1)
    mv	a0, s1
    call	asmx_reset_native_stack
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    li	a1, 14
    bne	a0, a1, .LBB2_149
# %bb.148:                              # %next.822
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    mv	a0, s3
    call	asmx_mips_o32_pointer_mask
    j	.LBB2_151
.LBB2_149:                              # %bb.rv32_header
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    li	a0, 11
    bne	s2, a0, .LBB2_152
# %bb.150:                              # %next.827
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s3
    call	asmx_rv32_pointer_mask
.LBB2_151:                              # %bb.write_header
                                        #   in Loop: Header=BB2_10 Depth=1
    sd	a0, 16(sp)                      # 8-byte Folded Spill
.LBB2_152:                              # %bb.write_header
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s4
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    mv	a1, s6
    mv	a2, s2
    ld	a3, 192(sp)                     # 8-byte Folded Reload
    mv	a4, s3
    mv	a5, s0
    call	asmx_native_header
    li	s2, 0
    li	s3, 1
    beqz	a0, .LBB2_10
    j	.LBB2_210
.LBB2_153:                              # %next.907
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    ld	a2, 256(sp)                     # 8-byte Folded Reload
    bne	s2, a0, .LBB2_164
.LBB2_154:                              # %bb.x86_registers
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	s2, 344(sp)                     # 8-byte Folded Reload
    mv	a1, s2
    addi	s3, s9, 24
    mv	a2, s3
    mv	a4, s1
    mv	s6, a3
    call	asmx_lower_x86_division
    bnez	a0, .LBB2_178
# %bb.155:                              # %next.959
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    mv	a1, s2
    mv	a2, s3
    mv	a3, s6
    addi	a4, s1, 40
    call	asmx_lower_x86_atomic
    bnez	a0, .LBB2_178
# %bb.156:                              # %next.972
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 176(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s6
    call	asmx_lower_x86_packed
    bnez	a0, .LBB2_169
# %bb.157:                              # %next.983
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s6
    addi	a4, s1, 40
    call	asmx_lower_x86_float
    bnez	a0, .LBB2_178
# %bb.158:                              # %next.996
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	a3, 248(sp)                     # 8-byte Folded Reload
    addi	a4, s1, 40
    call	asmx_lower_x86_full
    j	.LBB2_178
.LBB2_159:                              # %next.708
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s2, 0
    li	s3, 2
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    beq	s8, s3, .LBB2_10
    j	.LBB2_210
.LBB2_160:                              # %bb.other
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s2
    call	asmx_lower_other
    j	.LBB2_178
.LBB2_161:                              # %bb.i386
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    ld	a4, 192(sp)                     # 8-byte Folded Reload
    addi	a5, s1, 40
    call	asmx_lower_i386
    j	.LBB2_178
.LBB2_162:                              # %bb.sparc_registers
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a4, s1
    li	a5, 0
    ld	a6, 240(sp)                     # 8-byte Folded Reload
    call	asmx_lower_sparc
    li	a1, 3
    bltu	a0, a1, .LBB2_178
# %bb.163:                              # %next.1204
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	s2, a0, 1
    li	s3, 1
    mv	a1, a0
    mv	a0, s0
    mv	s0, s2
    li	s8, 1
    li	a2, 4
    bgeu	a2, a1, .LBB2_10
    j	.LBB2_53
.LBB2_164:                              # %next.909
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 0(a2)
    zext.b	a0, a0
    li	a1, 2
    bne	s2, a1, .LBB2_171
# %bb.165:                              # %bb.arm_control
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 98
    beq	a0, a1, .LBB2_173
# %bb.166:                              # %switch.early.test
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a0, a0, 48
    srli	a0, a0, 48
    ld	a1, 160(sp)                     # 8-byte Folded Reload
    beq	a0, a1, .LBB2_173
# %bb.167:                              # %switch.early.test
                                        #   in Loop: Header=BB2_10 Depth=1
    lui	a1, 6
    addi	a1, a1, 628
    beq	a0, a1, .LBB2_173
.LBB2_168:                              # %next.1018
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 176(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	s2, a3
    call	asmx_lower_arm_packed
    beqz	a0, .LBB2_175
.LBB2_169:                              #   in Loop: Header=BB2_10 Depth=1
    mv	s3, a0
    ld	a0, 176(sp)                     # 8-byte Folded Reload
    mv	a1, s4
    call	fputs
    li	s2, 0
    j	.LBB2_55
.LBB2_170:                              #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    mv	s0, s8
    li	s8, 1
    j	.LBB2_53
.LBB2_171:                              # %bb.control_check
                                        #   in Loop: Header=BB2_10 Depth=1
    addi	a0, a0, -98
    li	a1, 8
    bltu	a1, a0, .LBB2_116
# %bb.172:                              # %bb.control_check
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a1, 259
    srl	a0, a1, a0
    andi	a0, a0, 1
    beqz	a0, .LBB2_116
.LBB2_173:                              # %next.939
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 48(s1)
    bnez	a0, .LBB2_209
# %bb.174:                              # %next.943
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    sb	a0, 49(s1)
    j	.LBB2_116
.LBB2_175:                              # %next.1029
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s2
    call	asmx_lower_arm_atomic
    bnez	a0, .LBB2_178
# %bb.176:                              # %next.1040
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s2
    call	asmx_lower_arm_flags
    bnez	a0, .LBB2_178
# %bb.177:                              # %next.1051
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    addi	a2, s9, 24
    mv	a3, s2
    call	asmx_lower_arm_float
    ld	s2, 336(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB2_121
.LBB2_178:                              # %bb.status
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	s8, a0
.LBB2_179:                              # %bb.status
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 2
    beq	s8, a0, .LBB2_182
# %bb.180:                              # %bb.status
                                        #   in Loop: Header=BB2_10 Depth=1
    beqz	s8, .LBB2_209
# %bb.181:                              #   in Loop: Header=BB2_10 Depth=1
    li	s0, 0
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_182:                              # %next.1217
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 25(s1)
    lbu	a1, 24(s1)
    lbu	a2, 29(s1)
    lbu	a3, 30(s1)
    lbu	a4, 31(s1)
    lbu	a5, 28(s1)
    lbu	a6, 26(s1)
    lbu	a7, 27(s1)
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
    ld	s2, 336(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_209
# %bb.183:                              # %next.1221
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 50(s1)
    beqz	a0, .LBB2_209
# %bb.184:                              # %next.1225
                                        #   in Loop: Header=BB2_10 Depth=1
    li	s8, 2
    ld	a7, 232(sp)                     # 8-byte Folded Reload
    beqz	a7, .LBB2_194
# %bb.185:                              # %next.1229
                                        #   in Loop: Header=BB2_10 Depth=1
    lbu	a0, 17(a7)
    lbu	a1, 16(a7)
    lbu	a2, 21(a7)
    lbu	a3, 22(a7)
    lbu	a4, 23(a7)
    lbu	a5, 20(a7)
    lbu	a6, 18(a7)
    lbu	a7, 19(a7)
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
    li	a0, 6
    bne	s6, a0, .LBB2_187
# %bb.186:                              #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(lift_void_return)
    ld	a0, %pcrel_lo(.Lpcrel_hi12)(a0)
    ld	s0, 184(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_187:                              # %next.1235
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 11
    bne	s2, a0, .LBB2_190
# %bb.188:                              # %next.1235
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 1
    bne	s6, a0, .LBB2_190
# %bb.189:                              #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(lift_rv32_return)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    ld	s0, 184(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_190:                              # %next.1242
                                        #   in Loop: Header=BB2_10 Depth=1
    andi	a0, s6, 6
    addi	a0, a0, -4
    sltiu	s0, s6, 7
    snez	a0, a0
    and	a0, a0, s0
    bnez	a0, .LBB2_194
# %bb.191:                              # %bb.typed_result
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s2
    li	a1, 0
    mv	a2, s6
    call	asmx_native_fp_register
    mv	s3, a0
    li	a0, 1
    bne	s2, a0, .LBB2_195
# %bb.192:                              # %bb.x86_result
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s2, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s2
    li	a1, 4
    beq	s6, a1, .LBB2_198
# %bb.193:                              # %next.1299
                                        #   in Loop: Header=BB2_10 Depth=1
    xori	s6, s0, 1
    slli	s6, s6, 1
    li	a0, 0
    call	asmx_x86_packed_name
    mv	a2, a0
    mv	a0, s2
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    mv	a3, s6
    call	asmx_x86_sync_low
    j	.LBB2_198
.LBB2_194:                              #   in Loop: Header=BB2_10 Depth=1
    ld	a0, 352(sp)                     # 8-byte Folded Reload
    ld	s0, 184(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_195:                              # %next.1262
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 2
    bne	s2, a0, .LBB2_199
# %bb.196:                              # %next.1262
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 6
    bgeu	a0, s6, .LBB2_199
# %bb.197:                              # %bb.arm_result
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s2, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s2
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    mv	a2, s3
    li	a3, 0
    call	asmx_arm_vector_low
.LBB2_198:                              # %bb.x86_return
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(lift_typed_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    ld	a2, 344(sp)                     # 8-byte Folded Reload
    mv	a3, s3
    call	asmx_render
    mv	a0, s2
    ld	s0, 184(sp)                     # 8-byte Folded Reload
    j	.LBB2_53
.LBB2_199:                              # %next.1267
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 3
    bne	s2, a0, .LBB2_202
# %bb.200:                              # %next.1267
                                        #   in Loop: Header=BB2_10 Depth=1
    li	a0, 4
    bne	s6, a0, .LBB2_202
# %bb.201:                              # %bb.boxed_return
                                        #   in Loop: Header=BB2_10 Depth=1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    mv	a2, s3
    call	asmx_rv_return_float
    j	.LBB2_203
.LBB2_202:                              # %next.1276
                                        #   in Loop: Header=BB2_10 Depth=1
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(lift_typed_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	a2, 344(sp)                     # 8-byte Folded Reload
    mv	a3, s3
    call	asmx_render
.LBB2_203:                              # %bb.emit
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a0, s0
    ld	s0, 184(sp)                     # 8-byte Folded Reload
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    li	s5, -1
    j	.LBB2_53
.LBB2_204:
    li	s6, 0
    j	.LBB2_210
.LBB2_205:                              # %bb.done
    lbu	a0, 177(s1)
    lbu	a1, 178(s1)
    lbu	a2, 179(s1)
    lbu	a3, 176(s1)
    lbu	a4, 180(s1)
    lbu	a5, 181(s1)
    lbu	a6, 182(s1)
    lbu	a7, 183(s1)
    slli	a0, a0, 8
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
    lbu	a2, 184(s1)
    lbu	a3, 185(s1)
    lbu	a5, 188(s1)
    lbu	a6, 189(s1)
    lbu	a7, 190(s1)
    lbu	t0, 191(s1)
    or	a1, a1, a4
    lbu	a4, 186(s1)
    lbu	t1, 187(s1)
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
    or	a1, a1, a3
    slli	a1, a1, 32
    or	a0, a0, a2
    or	a0, a0, a1
    bnez	a0, .LBB2_209
# %bb.206:                              # %next.1349
    lbu	a0, 161(s1)
    lbu	a1, 160(s1)
    lbu	a2, 165(s1)
    lbu	a3, 166(s1)
    lbu	a4, 167(s1)
    lbu	a5, 164(s1)
    lbu	a6, 162(s1)
    lbu	a7, 163(s1)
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
    bnez	a0, .LBB2_209
# %bb.207:                              # %next.1353
    lbu	a0, 169(s1)
    lbu	a1, 168(s1)
    lbu	a2, 173(s1)
    lbu	a3, 174(s1)
    lbu	a4, 175(s1)
    lbu	a5, 172(s1)
    lbu	a6, 170(s1)
    lbu	a7, 171(s1)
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
    bnez	a0, .LBB2_209
# %bb.208:                              # %next.1357
    lbu	a0, 89(s1)
    lbu	a1, 88(s1)
    lbu	a2, 93(s1)
    lbu	a3, 94(s1)
    lbu	a4, 95(s1)
    lbu	a5, 92(s1)
    lbu	a6, 90(s1)
    lbu	a7, 91(s1)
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
    beqz	a0, .LBB2_215
.LBB2_209:
    ld	s6, 272(sp)                     # 8-byte Folded Reload
.LBB2_210:                              # %bb.release
    mv	a0, s1
    call	asmx_clear_x86_tls
    mv	a0, s1
    call	asmx_clear_reservation
    mv	a0, s1
    call	asmx_clear_addresses
    mv	a0, s6
    call	free
    mv	a0, s4
    call	fclose
.LBB2_211:                              # %common.ret
    li	s4, 0
.LBB2_212:                              # %common.ret
    mv	a0, s4
    ld	ra, 456(sp)                     # 8-byte Folded Reload
    ld	s0, 448(sp)                     # 8-byte Folded Reload
    ld	s1, 440(sp)                     # 8-byte Folded Reload
    ld	s2, 432(sp)                     # 8-byte Folded Reload
    ld	s3, 424(sp)                     # 8-byte Folded Reload
    ld	s4, 416(sp)                     # 8-byte Folded Reload
    ld	s5, 408(sp)                     # 8-byte Folded Reload
    ld	s6, 400(sp)                     # 8-byte Folded Reload
    ld	s7, 392(sp)                     # 8-byte Folded Reload
    ld	s8, 384(sp)                     # 8-byte Folded Reload
    ld	s9, 376(sp)                     # 8-byte Folded Reload
    ld	s10, 368(sp)                    # 8-byte Folded Reload
    ld	s11, 360(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 464
    .cfi_def_cfa_offset 0
    ret
.LBB2_213:                              # %bb.unsaved_register
    .cfi_restore_state
    ld	a2, 344(sp)                     # 8-byte Folded Reload
    sb	s11, 0(a2)
    sb	s10, 1(a2)
    sb	s6, 2(a2)
    sb	s4, 3(a2)
    sb	s0, 4(a2)
    sb	s3, 5(a2)
    sb	s5, 6(a2)
    sb	s7, 7(a2)
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(lift_unsaved)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    li	a3, 0
    call	asmx_render
    srli	a0, s0, 8
    srli	a1, s0, 16
    srli	a2, s0, 24
    srli	a3, s0, 32
    srli	a4, s0, 40
    srli	a5, s0, 48
    srli	a6, s0, 56
    ld	a7, 200(sp)                     # 8-byte Folded Reload
    sb	a3, 156(a7)
    sb	a4, 157(a7)
    sb	a5, 158(a7)
    sb	a6, 159(a7)
    sb	s0, 152(a7)
    sb	a0, 153(a7)
    sb	a1, 154(a7)
    sb	a2, 155(a7)
.LBB2_214:                              # %bb.release
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    ld	s4, 280(sp)                     # 8-byte Folded Reload
    j	.LBB2_210
.LBB2_215:                              # %next.1361
    lbu	a0, 65(s1)
    lbu	a1, 66(s1)
    lbu	a2, 67(s1)
    lbu	a3, 64(s1)
    lbu	a4, 68(s1)
    lbu	a5, 69(s1)
    lbu	a6, 70(s1)
    lbu	a7, 71(s1)
    slli	a0, a0, 8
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
    lbu	a2, 72(s1)
    lbu	a3, 73(s1)
    lbu	a5, 76(s1)
    lbu	a6, 77(s1)
    lbu	a7, 78(s1)
    lbu	t0, 79(s1)
    or	a1, a1, a4
    lbu	a4, 74(s1)
    lbu	t1, 75(s1)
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
    or	a1, a1, a3
    slli	a1, a1, 32
    or	a0, a0, a2
    or	a0, a0, a1
    bnez	a0, .LBB2_209
# %bb.216:                              # %next.1361
    bnez	s2, .LBB2_209
# %bb.217:                              # %next.1361
    li	a0, 2
    bne	s8, a0, .LBB2_209
# %bb.218:                              # %next.1376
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
    ld	s6, 272(sp)                     # 8-byte Folded Reload
    bnez	a0, .LBB2_210
# %bb.219:                              # %bb.seen_externals.preheader
    lbu	a0, 17(s1)
    lbu	a1, 16(s1)
    lbu	a2, 21(s1)
    lbu	a3, 22(s1)
    lbu	a4, 23(s1)
    lbu	a5, 20(s1)
    lbu	a6, 18(s1)
    lbu	a7, 19(s1)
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
    ld	t2, 8(sp)                       # 8-byte Folded Reload
    ld	t3, 336(sp)                     # 8-byte Folded Reload
    beqz	a1, .LBB2_223
# %bb.220:                              # %next.1384.preheader
    li	a0, 3
.LBB2_221:                              # %next.1384
                                        # =>This Inner Loop Header: Depth=1
    lbu	a2, 9(a1)
    lbu	a3, 8(a1)
    lbu	a4, 13(a1)
    lbu	a5, 14(a1)
    lbu	a6, 15(a1)
    lbu	a7, 12(a1)
    lbu	t0, 10(a1)
    lbu	t1, 11(a1)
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
    beq	a2, a0, .LBB2_210
# %bb.222:                              # %next.1390
                                        #   in Loop: Header=BB2_221 Depth=1
    lbu	a2, 33(a1)
    lbu	a3, 32(a1)
    lbu	a4, 37(a1)
    lbu	a5, 38(a1)
    lbu	a6, 39(a1)
    lbu	a7, 36(a1)
    lbu	t0, 34(a1)
    lbu	a1, 35(a1)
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
    bnez	a1, .LBB2_221
.LBB2_223:                              # %bb.verify
    lbu	a0, 17(t2)
    lbu	a1, 18(t2)
    lbu	a2, 19(t2)
    lbu	a3, 16(t2)
    lbu	a4, 21(t2)
    lbu	a5, 22(t2)
    lbu	a6, 23(t2)
    lbu	a7, 20(t2)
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
    slli	a1, a3, 32
    lbu	a2, 96(t2)
    lbu	a3, 97(t2)
    lbu	a4, 100(t2)
    lbu	a5, 101(t2)
    lbu	a6, 102(t2)
    lbu	a7, 103(t2)
    or	a1, a1, a0
    lbu	a0, 98(t2)
    lbu	t0, 99(t2)
    slli	a3, a3, 8
    or	a2, a2, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    slli	a0, a0, 16
    slli	t0, t0, 24
    or	a0, t0, a0
    or	a3, a3, a4
    or	a0, a0, a2
    slli	a3, a3, 32
    or	a3, a3, a0
    ld	a0, 288(sp)                     # 8-byte Folded Reload
    addi	a4, a0, 32
    ld	a0, 320(sp)                     # 8-byte Folded Reload
    mv	a2, t3
    ld	a5, 328(sp)                     # 8-byte Folded Reload
    ld	a6, 200(sp)                     # 8-byte Folded Reload
    call	asmx_verify_native
    bnez	a0, .LBB2_210
# %bb.224:                              # %next.1415
    mv	a0, s4
    li	a1, 0
    li	a2, 0
    call	fseek
    bnez	a0, .LBB2_210
# %bb.225:                              # %next.1422
    mv	a0, s6
    call	free
    j	.LBB2_212
.Lfunc_end2:
    .size	asmx_lift_native, .Lfunc_end2-asmx_lift_native
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .word	.LBB2_154-.LJTI2_0
    .word	.LBB2_168-.LJTI2_0
    .word	.LBB2_118-.LJTI2_0
    .word	.LBB2_144-.LJTI2_0
    .word	.LBB2_144-.LJTI2_0
    .word	.LBB2_160-.LJTI2_0
    .word	.LBB2_160-.LJTI2_0
    .word	.LBB2_160-.LJTI2_0
    .word	.LBB2_160-.LJTI2_0
    .word	.LBB2_161-.LJTI2_0
    .word	.LBB2_118-.LJTI2_0
    .word	.LBB2_160-.LJTI2_0
    .word	.LBB2_160-.LJTI2_0
    .word	.LBB2_142-.LJTI2_0
    .word	.LBB2_142-.LJTI2_0
    .word	.LBB2_162-.LJTI2_0
                                        # -- End function
    .type	lift_globl,@object              # @lift_globl
    .globl	lift_globl
lift_globl:
    .asciz	".globl"
    .size	lift_globl, 7

    .type	lift_global,@object             # @lift_global
    .globl	lift_global
lift_global:
    .asciz	".global"
    .size	lift_global, 8

    .type	lift_end,@object                # @lift_end
    .globl	lift_end
lift_end:
    .asciz	".Lfunc_end"
    .size	lift_end, 11

    .type	lift_section,@object            # @lift_section
    .globl	lift_section
lift_section:
    .asciz	".section"
    .size	lift_section, 9

    .type	lift_gnu_stack,@object          # @lift_gnu_stack
    .globl	lift_gnu_stack
lift_gnu_stack:
    .asciz	".note.GNU-stack"
    .size	lift_gnu_stack, 16

    .type	lift_quoted_stack,@object       # @lift_quoted_stack
    .globl	lift_quoted_stack
lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""
    .size	lift_quoted_stack, 18

    .type	lift_nop,@object                # @lift_nop
    .globl	lift_nop
lift_nop:
    .asciz	"nop"
    .size	lift_nop, 4

    .type	lift_block,@object              # @lift_block
    .globl	lift_block
lift_block:
    .asciz	"asmx_bb_#s:\n"
    .size	lift_block, 13

    .type	lift_void_return,@object        # @lift_void_return
    .globl	lift_void_return
lift_void_return:
    .asciz	"    ret\n"
    .size	lift_void_return, 9

    .type	lift_typed_return,@object       # @lift_typed_return
    .globl	lift_typed_return
lift_typed_return:
    .asciz	"    ret #s\n"
    .size	lift_typed_return, 12

    .type	lift_rv32_return,@object        # @lift_rv32_return
    .globl	lift_rv32_return
lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"
    .size	lift_rv32_return, 148

    .type	lift_sparc_return,@object       # @lift_sparc_return
    .globl	lift_sparc_return
lift_sparc_return:
    .asciz	"    ret o0\n"
    .size	lift_sparc_return, 12

    .type	lift_unsaved,@object            # @lift_unsaved
    .globl	lift_unsaved
lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"
    .size	lift_unsaved, 67

    .section	".note.GNU-stack","",@progbits
