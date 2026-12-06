    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_vector_table               # -- Begin function asmx_vector_table
    .p2align	1
    .type	asmx_vector_table,@function
asmx_vector_table:                      # @asmx_vector_table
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
    mv	s0, a0
    lbu	a0, 0(a0)
    beqz	a0, .LBB0_4
# %bb.1:                                # %next.6.preheader
    mv	s1, a2
    mv	s2, a1
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    add	s0, s0, s1
    lbu	a0, 0(s0)
    bnez	a0, .LBB0_2
.LBB0_4:
    li	s0, 0
.LBB0_5:                                # %common.ret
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
.Lfunc_end0:
    .size	asmx_vector_table, .Lfunc_end0-asmx_vector_table
    .cfi_endproc
                                        # -- End function
    .globl	asmx_vector_short               # -- Begin function asmx_vector_short
    .p2align	1
    .type	asmx_vector_short,@function
asmx_vector_short:                      # @asmx_vector_short
# %bb.0:                                # %entry
    li	a1, 97
.LBB1_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lbu	a2, 0(a0)
    beqz	a2, .LBB1_4
# %bb.2:                                # %next.25
                                        #   in Loop: Header=BB1_1 Depth=1
    addi	a1, a1, -1
    addi	a0, a0, 1
    bnez	a1, .LBB1_1
# %bb.3:
    li	a0, 0
    ret
.LBB1_4:
    li	a0, 1
    ret
.Lfunc_end1:
    .size	asmx_vector_short, .Lfunc_end1-asmx_vector_short
                                        # -- End function
    .globl	asmx_expand_native_vector       # -- Begin function asmx_expand_native_vector
    .p2align	1
    .type	asmx_expand_native_vector,@function
asmx_expand_native_vector:              # @asmx_expand_native_vector
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -304
    .cfi_def_cfa_offset 304
    sd	ra, 296(sp)                     # 8-byte Folded Spill
    sd	s0, 288(sp)                     # 8-byte Folded Spill
    sd	s1, 280(sp)                     # 8-byte Folded Spill
    sd	s2, 272(sp)                     # 8-byte Folded Spill
    sd	s3, 264(sp)                     # 8-byte Folded Spill
    sd	s4, 256(sp)                     # 8-byte Folded Spill
    sd	s5, 248(sp)                     # 8-byte Folded Spill
    sd	s6, 240(sp)                     # 8-byte Folded Spill
    sd	s7, 232(sp)                     # 8-byte Folded Spill
    sd	s8, 224(sp)                     # 8-byte Folded Spill
    sd	s9, 216(sp)                     # 8-byte Folded Spill
    sd	s10, 208(sp)                    # 8-byte Folded Spill
    sd	s11, 200(sp)                    # 8-byte Folded Spill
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
    sd	a7, 184(sp)                     # 8-byte Folded Spill
    mv	s2, a6
    mv	s3, a5
    mv	s5, a4
    mv	s6, a1
    sd	a0, 192(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 8
    sd	a0, 176(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 16
    sd	a0, 168(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 24
    sd	a0, 160(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 32
    sd	a0, 152(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 40
    sd	a0, 144(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 48
    sd	a0, 136(sp)                     # 8-byte Folded Spill
    srli	a0, a6, 56
    sd	a0, 128(sp)                     # 8-byte Folded Spill
    srli	a0, a5, 8
    sd	a0, 120(sp)                     # 8-byte Folded Spill
    srli	a0, a5, 16
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    srli	a0, a5, 24
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    srli	a0, a5, 32
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 40
    sd	a0, 88(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 48
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    srli	a0, a5, 56
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    srli	a0, a4, 8
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    srli	a0, a4, 16
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    srli	a0, a4, 24
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, a4, 32
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, a2, 32
    srli	a1, a2, 40
    sb	a0, 4(s6)
    srli	a0, a2, 48
    sb	a1, 5(s6)
    srli	a1, a2, 56
    sb	a0, 6(s6)
    srli	a0, a2, 8
    sb	a1, 7(s6)
    srli	a1, a2, 16
    sb	a2, 0(s6)
    sb	a0, 1(s6)
    srli	a0, a4, 40
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    srli	a2, a2, 24
    sb	a1, 2(s6)
    srli	a0, a4, 48
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    sb	a2, 3(s6)
    srli	a0, a4, 56
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    addi	s7, s6, 144
    srli	s0, s7, 8
    srli	s9, s7, 16
    srli	s10, s7, 24
    srli	s1, s7, 32
    srli	s8, s7, 40
    srli	s11, s7, 48
    srli	s4, s7, 56
    addi	a0, s6, 80
    sd	a0, 64(sp)                      # 8-byte Folded Spill
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(vector_native_token)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s7
    mv	a2, s6
    call	asmx_render
    sb	s1, 84(s6)
    sb	s8, 85(s6)
    sb	s11, 86(s6)
    sb	s4, 87(s6)
    sb	s7, 80(s6)
    sb	s0, 81(s6)
    sb	s9, 82(s6)
    sb	s10, 83(s6)
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(vector_native_comma)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    ld	a2, 32(sp)                      # 8-byte Folded Reload
    sb	a2, 92(s6)
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    sb	a2, 93(s6)
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    sb	a2, 94(s6)
    ld	a2, 8(sp)                       # 8-byte Folded Reload
    sb	a2, 95(s6)
    slli	a2, a0, 48
    sb	s5, 88(s6)
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    sb	a3, 89(s6)
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    sb	a3, 90(s6)
    ld	a3, 40(sp)                      # 8-byte Folded Reload
    sb	a3, 91(s6)
    srli	a2, a2, 56
    srliw	a3, a0, 16
    srliw	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 100(s6)
    sb	a6, 101(s6)
    sb	a7, 102(s6)
    sb	t0, 103(s6)
    sb	a0, 96(s6)
    sb	a2, 97(s6)
    sb	a3, 98(s6)
    sb	a4, 99(s6)
    ld	t1, 96(sp)                      # 8-byte Folded Reload
    sb	t1, 108(s6)
    ld	t1, 88(sp)                      # 8-byte Folded Reload
    sb	t1, 109(s6)
    ld	t1, 80(sp)                      # 8-byte Folded Reload
    sb	t1, 110(s6)
    ld	t1, 72(sp)                      # 8-byte Folded Reload
    sb	t1, 111(s6)
    sb	s3, 104(s6)
    ld	t1, 120(sp)                     # 8-byte Folded Reload
    sb	t1, 105(s6)
    ld	t1, 112(sp)                     # 8-byte Folded Reload
    sb	t1, 106(s6)
    ld	t1, 104(sp)                     # 8-byte Folded Reload
    sb	t1, 107(s6)
    sb	a5, 116(s6)
    sb	a6, 117(s6)
    sb	a7, 118(s6)
    sb	t0, 119(s6)
    sb	a0, 112(s6)
    sb	a2, 113(s6)
    sb	a3, 114(s6)
    sb	a4, 115(s6)
    ld	a0, 152(sp)                     # 8-byte Folded Reload
    sb	a0, 124(s6)
    ld	a0, 144(sp)                     # 8-byte Folded Reload
    sb	a0, 125(s6)
    ld	a0, 136(sp)                     # 8-byte Folded Reload
    sb	a0, 126(s6)
    ld	a0, 128(sp)                     # 8-byte Folded Reload
    sb	a0, 127(s6)
    sb	s2, 120(s6)
    ld	a0, 176(sp)                     # 8-byte Folded Reload
    sb	a0, 121(s6)
    ld	a0, 168(sp)                     # 8-byte Folded Reload
    sb	a0, 122(s6)
    ld	a0, 160(sp)                     # 8-byte Folded Reload
    sb	a0, 123(s6)
    ld	a0, 184(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB2_2
# %bb.1:                                # %entry
    li	a3, 4
    j	.LBB2_3
.LBB2_2:
    li	a3, 6
.LBB2_3:                                # %entry
    ld	a0, 192(sp)                     # 8-byte Folded Reload
    mv	a1, s6
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    ld	ra, 296(sp)                     # 8-byte Folded Reload
    ld	s0, 288(sp)                     # 8-byte Folded Reload
    ld	s1, 280(sp)                     # 8-byte Folded Reload
    ld	s2, 272(sp)                     # 8-byte Folded Reload
    ld	s3, 264(sp)                     # 8-byte Folded Reload
    ld	s4, 256(sp)                     # 8-byte Folded Reload
    ld	s5, 248(sp)                     # 8-byte Folded Reload
    ld	s6, 240(sp)                     # 8-byte Folded Reload
    ld	s7, 232(sp)                     # 8-byte Folded Reload
    ld	s8, 224(sp)                     # 8-byte Folded Reload
    ld	s9, 216(sp)                     # 8-byte Folded Reload
    ld	s10, 208(sp)                    # 8-byte Folded Reload
    ld	s11, 200(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 304
    .cfi_def_cfa_offset 0
    tail	asmx_vector_expand
.Lfunc_end2:
    .size	asmx_expand_native_vector, .Lfunc_end2-asmx_expand_native_vector
    .cfi_endproc
                                        # -- End function
    .globl	asmx_vector_expand              # -- Begin function asmx_vector_expand
    .p2align	1
    .type	asmx_vector_expand,@function
asmx_vector_expand:                     # @asmx_vector_expand
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -720
    .cfi_def_cfa_offset 720
    sd	ra, 712(sp)                     # 8-byte Folded Spill
    sd	s0, 704(sp)                     # 8-byte Folded Spill
    sd	s1, 696(sp)                     # 8-byte Folded Spill
    sd	s2, 688(sp)                     # 8-byte Folded Spill
    sd	s3, 680(sp)                     # 8-byte Folded Spill
    sd	s4, 672(sp)                     # 8-byte Folded Spill
    sd	s5, 664(sp)                     # 8-byte Folded Spill
    sd	s6, 656(sp)                     # 8-byte Folded Spill
    sd	s7, 648(sp)                     # 8-byte Folded Spill
    sd	s8, 640(sp)                     # 8-byte Folded Spill
    sd	s9, 632(sp)                     # 8-byte Folded Spill
    sd	s10, 624(sp)                    # 8-byte Folded Spill
    sd	s11, 616(sp)                    # 8-byte Folded Spill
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
    lbu	a4, 1(a2)
    lbu	a5, 0(a2)
    lbu	a6, 5(a2)
    lbu	a7, 6(a2)
    lbu	t0, 7(a2)
    lbu	t1, 4(a2)
    lbu	t2, 2(a2)
    lbu	t3, 3(a2)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a4, a7, a4
    slli	a5, a5, 32
    or	s2, a5, a4
    lbu	a4, 0(s2)
    li	a5, 118
    bne	a4, a5, .LBB3_2
# %bb.1:                                # %next.102
    li	a4, 4
    bgeu	a3, a4, .LBB3_4
.LBB3_2:
    li	a1, 0
.LBB3_3:                                # %common.ret
    mv	a0, a1
    ld	ra, 712(sp)                     # 8-byte Folded Reload
    ld	s0, 704(sp)                     # 8-byte Folded Reload
    ld	s1, 696(sp)                     # 8-byte Folded Reload
    ld	s2, 688(sp)                     # 8-byte Folded Reload
    ld	s3, 680(sp)                     # 8-byte Folded Reload
    ld	s4, 672(sp)                     # 8-byte Folded Reload
    ld	s5, 664(sp)                     # 8-byte Folded Reload
    ld	s6, 656(sp)                     # 8-byte Folded Reload
    ld	s7, 648(sp)                     # 8-byte Folded Reload
    ld	s8, 640(sp)                     # 8-byte Folded Reload
    ld	s9, 632(sp)                     # 8-byte Folded Reload
    ld	s10, 624(sp)                    # 8-byte Folded Reload
    ld	s11, 616(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 720
    .cfi_def_cfa_offset 0
    ret
.LBB3_4:                                # %next.117.preheader
    .cfi_restore_state
    lbu	a4, 9(a2)
    lbu	a5, 8(a2)
    lbu	a6, 13(a2)
    lbu	a7, 14(a2)
    lbu	t0, 15(a2)
    lbu	t1, 12(a2)
    lbu	t2, 10(a2)
    lbu	t3, 11(a2)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a4, a7, a4
    slli	a5, a5, 32
    or	s1, a5, a4
    addi	s3, s2, 1
    li	a4, 46
    sd	a1, 608(sp)                     # 8-byte Folded Spill
    mv	s4, a0
    mv	s5, a2
    mv	s8, a3
.LBB3_5:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    lbu	s9, 0(s3)
    beqz	s9, .LBB3_10
# %bb.6:                                # %next.113
                                        #   in Loop: Header=BB3_5 Depth=1
    mv	a0, s3
    addi	s3, s3, 1
    bne	s9, a4, .LBB3_5
# %bb.7:                                # %bb.get_shape
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(vector_shapes)
    ld	s0, %pcrel_lo(.Lpcrel_hi2)(a1)
    sb	zero, 0(a0)
    addi	s0, s0, 8
.LBB3_8:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    addi	a0, s0, -8
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB3_18
# %bb.9:                                # %next.13.i
                                        #   in Loop: Header=BB3_8 Depth=1
    lbu	a0, 4(s0)
    addi	s0, s0, 12
    bnez	a0, .LBB3_8
    j	.LBB3_2
.LBB3_10:
    li	s11, 0
    li	s0, 0
    li	s10, 0
    li	s7, 0
    li	s3, 2
.LBB3_11:                               # %bb.get_operation
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(vector_operations)
    ld	s6, %pcrel_lo(.Lpcrel_hi3)(a0)
.LBB3_12:                               # %next.6.i465
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s6
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB3_14
# %bb.13:                               # %next.13.i470
                                        #   in Loop: Header=BB3_12 Depth=1
    lbu	a0, 48(s6)
    addi	s6, s6, 48
    bnez	a0, .LBB3_12
    j	.LBB3_15
.LBB3_14:                               # %asmx_vector_table.exit476
    bnez	s6, .LBB3_25
.LBB3_15:                               # %next.6.i477.preheader
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(vector_extended)
    ld	s6, %pcrel_lo(.Lpcrel_hi4)(a0)
.LBB3_16:                               # %next.6.i477
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s6
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB3_20
# %bb.17:                               # %next.13.i482
                                        #   in Loop: Header=BB3_16 Depth=1
    lbu	a0, 48(s6)
    addi	s6, s6, 48
    bnez	a0, .LBB3_16
    j	.LBB3_21
.LBB3_18:                               # %asmx_vector_table.exit
    li	a0, 8
    beq	s0, a0, .LBB3_2
# %bb.19:                               # %next.132
    lbu	s7, 0(s0)
    lbu	s10, 1(s0)
    lbu	a0, 2(s0)
    mul	a1, s10, s7
    addi	a0, a0, -102
    srli	s3, a1, 6
    seqz	s11, a0
    mv	s0, s3
    j	.LBB3_11
.LBB3_20:                               # %asmx_vector_table.exit488
    bnez	s6, .LBB3_25
.LBB3_21:                               # %next.6.i489.preheader
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(vector_arithmetic)
    ld	s6, %pcrel_lo(.Lpcrel_hi5)(a0)
.LBB3_22:                               # %next.6.i489
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s6
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB3_24
# %bb.23:                               # %next.13.i494
                                        #   in Loop: Header=BB3_22 Depth=1
    lbu	a0, 48(s6)
    addi	s6, s6, 48
    bnez	a0, .LBB3_22
    j	.LBB3_2
.LBB3_24:                               # %asmx_vector_table.exit500
    beqz	s6, .LBB3_2
.LBB3_25:                               # %bb.classify
    sd	s7, 600(sp)                     # 8-byte Folded Spill
    lbu	s7, 44(s6)
    li	a0, 108
    beq	s7, a0, .LBB3_27
# %bb.26:                               # %bb.classify
    li	a0, 115
    bne	s7, a0, .LBB3_32
.LBB3_27:                               # %bb.memory
    li	a0, 6
    bne	s8, a0, .LBB3_2
# %bb.28:                               # %next.1019
    lbu	a0, 17(s5)
    lbu	a1, 16(s5)
    lbu	a2, 21(s5)
    lbu	a3, 22(s5)
    lbu	a4, 23(s5)
    lbu	a5, 20(s5)
    lbu	a6, 18(s5)
    lbu	a7, 19(s5)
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
    li	a0, 44
    bne	a1, a0, .LBB3_2
# %bb.29:                               # %next.1027
    lbu	a1, 33(s5)
    lbu	a2, 32(s5)
    lbu	a3, 37(s5)
    lbu	a4, 38(s5)
    lbu	a5, 39(s5)
    lbu	a6, 36(s5)
    lbu	a7, 34(s5)
    lbu	t0, 35(s5)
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
    bne	a1, a0, .LBB3_2
# %bb.30:                               # %next.1035
    lbu	a0, 25(s5)
    lbu	a1, 26(s5)
    lbu	a2, 27(s5)
    lbu	a3, 24(s5)
    lbu	a4, 29(s5)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a5, 28(s5)
    lbu	a6, 30(s5)
    lbu	a7, 31(s5)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a4, a4, 8
    or	a4, a4, a5
    lbu	a1, 41(s5)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    lbu	a3, 40(s5)
    lbu	a5, 42(s5)
    lbu	a6, 43(s5)
    or	a2, a2, a4
    slli	a1, a1, 8
    lbu	a4, 44(s5)
    lbu	a7, 45(s5)
    lbu	t0, 46(s5)
    lbu	t1, 47(s5)
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a1, a3
    or	a3, a6, a5
    or	a1, a1, a3
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a3, a7, a4
    or	a4, t1, t0
    slli	a2, a2, 32
    or	a3, a3, a4
    slli	a3, a3, 32
    li	a4, 108
    or	a0, a0, a2
    or	s5, a3, a1
    beq	s7, a4, .LBB3_41
# %bb.31:                               # %next.1035
    mv	s2, s5
    mv	s5, a0
    j	.LBB3_42
.LBB3_32:                               # %next.182
    beqz	s9, .LBB3_2
# %bb.33:                               # %next.184
    mv	a0, s1
    call	asmx_is_identifier
    beqz	a0, .LBB3_2
# %bb.34:                               # %bb.next.i.preheader
    li	a5, 97
    mv	a6, s1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    mv	a0, s4
    mv	a4, s5
    mv	a3, s8
.LBB3_35:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a6)
    beqz	a1, .LBB3_37
# %bb.36:                               # %next.25.i
                                        #   in Loop: Header=BB3_35 Depth=1
    li	a1, 0
    addi	a5, a5, -1
    addi	a6, a6, 1
    bnez	a5, .LBB3_35
    j	.LBB3_3
.LBB3_37:                               # %next.194
    lbu	a1, 17(a4)
    lbu	a5, 16(a4)
    lbu	a6, 21(a4)
    lbu	a7, 22(a4)
    lbu	t0, 23(a4)
    lbu	t1, 20(a4)
    lbu	t2, 18(a4)
    lbu	t3, 19(a4)
    slli	a1, a1, 8
    or	a1, a1, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a1, a7, a1
    slli	a5, a5, 32
    or	a1, a1, a5
    lbu	a1, 0(a1)
    li	a5, 44
    bne	a1, a5, .LBB3_2
# %bb.38:                               # %next.202
    lbu	a1, 25(a4)
    lbu	a5, 24(a4)
    lbu	a6, 29(a4)
    lbu	a7, 30(a4)
    lbu	t0, 31(a4)
    lbu	t1, 28(a4)
    lbu	t2, 26(a4)
    lbu	a4, 27(a4)
    slli	a1, a1, 8
    or	a1, a1, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	a4, a4, 24
    or	a4, a4, t2
    or	a5, a6, a5
    or	a1, a1, a4
    slli	a5, a5, 32
    or	a5, a5, a1
    li	a4, 97
    sd	a5, 536(sp)                     # 8-byte Folded Spill
.LBB3_39:                               # %bb.next.i502
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a5)
    beqz	a1, .LBB3_49
# %bb.40:                               # %next.25.i509
                                        #   in Loop: Header=BB3_39 Depth=1
    li	a1, 0
    addi	a4, a4, -1
    addi	a5, a5, 1
    bnez	a4, .LBB3_39
    j	.LBB3_3
.LBB3_41:
    mv	s2, s1
    mv	s1, a0
.LBB3_42:                               # %next.1035
    mv	a0, s2
    call	asmx_is_identifier
    beqz	a0, .LBB3_2
# %bb.43:                               # %bb.next.i562.preheader
    li	a3, 97
    mv	a4, s2
    ld	a2, 608(sp)                     # 8-byte Folded Reload
.LBB3_44:                               # %bb.next.i562
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a4)
    beqz	a1, .LBB3_46
# %bb.45:                               # %next.25.i569
                                        #   in Loop: Header=BB3_44 Depth=1
    li	a1, 0
    addi	a3, a3, -1
    addi	a4, a4, 1
    bnez	a3, .LBB3_44
    j	.LBB3_3
.LBB3_46:                               # %bb.next.i574.preheader
    li	a3, 97
    mv	a4, s1
.LBB3_47:                               # %bb.next.i574
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a4)
    beqz	a1, .LBB3_54
# %bb.48:                               # %next.25.i581
                                        #   in Loop: Header=BB3_47 Depth=1
    li	a1, 0
    addi	a3, a3, -1
    addi	a4, a4, 1
    bnez	a3, .LBB3_47
    j	.LBB3_3
.LBB3_49:                               # %next.209
    li	a1, 112
    bne	s7, a1, .LBB3_57
# %bb.50:                               # %bb.splat
    li	a5, 0
    sd	zero, 456(sp)                   # 8-byte Folded Spill
    li	s3, 0
    sd	zero, 472(sp)                   # 8-byte Folded Spill
    sd	zero, 480(sp)                   # 8-byte Folded Spill
    li	a4, 4
    li	a1, 0
    bne	a3, a4, .LBB3_3
.LBB3_51:                               # %bb.initialize
    sd	a5, 376(sp)                     # 8-byte Folded Spill
    sd	s0, 384(sp)                     # 8-byte Folded Spill
    beqz	s0, .LBB3_82
# %bb.52:                               # %next.566.lr.ph
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(vector_init)
    ld	s4, %pcrel_lo(.Lpcrel_hi11)(a1)
    li	s0, 0
    ld	s2, 384(sp)                     # 8-byte Folded Reload
    ld	s8, 536(sp)                     # 8-byte Folded Reload
.LBB3_53:                               # %next.566
                                        # =>This Inner Loop Header: Depth=1
    srli	a1, s0, 8
    sb	zero, 4(a2)
    sb	zero, 5(a2)
    sb	zero, 6(a2)
    sb	zero, 7(a2)
    sb	s0, 0(a2)
    sb	a1, 1(a2)
    sb	zero, 2(a2)
    sb	zero, 3(a2)
    mv	a1, s4
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    li	a3, 0
    call	asmx_render
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    addi	s0, s0, 1
    bne	s2, s0, .LBB3_53
    j	.LBB3_83
.LBB3_54:                               # %bb.next.i586.preheader
    li	a3, 97
    mv	a4, s5
.LBB3_55:                               # %bb.next.i586
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a4)
    beqz	a1, .LBB3_65
# %bb.56:                               # %next.25.i593
                                        #   in Loop: Header=BB3_55 Depth=1
    li	a1, 0
    addi	a3, a3, -1
    addi	a4, a4, 1
    bnez	a3, .LBB3_55
    j	.LBB3_3
.LBB3_57:                               # %next.213
    ld	a0, 536(sp)                     # 8-byte Folded Reload
    call	asmx_is_identifier
    beqz	a0, .LBB3_2
# %bb.58:                               # %next.218
    li	a3, 117
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    bne	s7, a3, .LBB3_71
# %bb.59:                               # %bb.unary_shape
    mv	a0, s4
    li	a5, 0
    sd	zero, 456(sp)                   # 8-byte Folded Spill
    li	s3, 0
    sd	zero, 480(sp)                   # 8-byte Folded Spill
    li	a3, 4
    li	a1, 0
    bne	s8, a3, .LBB3_3
.LBB3_60:                               # %bb.find_operation
    li	a1, 32
    ld	a3, 600(sp)                     # 8-byte Folded Reload
    bne	a3, a1, .LBB3_62
# %bb.61:
    li	a1, 20
.LBB3_62:                               # %bb.find_operation
    bnez	s11, .LBB3_64
# %bb.63:                               # %bb.find_operation
    li	a1, 12
.LBB3_64:                               # %bb.find_operation
    add	a1, a1, s6
    sd	a1, 472(sp)                     # 8-byte Folded Spill
    lbu	a1, 0(a1)
    bnez	a1, .LBB3_51
    j	.LBB3_3
.LBB3_65:                               # %next.1067
    srli	a1, s1, 8
    srli	a3, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    sb	a5, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    sb	s1, 0(a2)
    sb	a1, 1(a2)
    sb	a3, 2(a2)
    sb	a4, 3(a2)
    srli	a1, s5, 8
    srli	a3, s5, 16
    srli	a4, s5, 24
    srli	a5, s5, 32
    srli	a6, s5, 40
    srli	a7, s5, 48
    srli	t0, s5, 56
    sb	a5, 12(a2)
    sb	a6, 13(a2)
    sb	a7, 14(a2)
    sb	t0, 15(a2)
    sb	s5, 8(a2)
    sb	a1, 9(a2)
    sb	a3, 10(a2)
    sb	a4, 11(a2)
.Lpcrel_hi38:
    auipc	a1, %got_pcrel_hi(vector_pointer)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a1)
    mv	a0, s4
    li	a3, 0
    call	asmx_render
    li	a1, 108
    beq	s7, a1, .LBB3_67
# %bb.66:                               # %next.1067
.Lpcrel_hi40:
    auipc	a1, %got_pcrel_hi(vector_store)
    ld	s1, %pcrel_lo(.Lpcrel_hi40)(a1)
    j	.LBB3_68
.LBB3_67:
.Lpcrel_hi39:
    auipc	a1, %got_pcrel_hi(vector_load)
    ld	s1, %pcrel_lo(.Lpcrel_hi39)(a1)
.LBB3_68:                               # %next.1067
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    bnez	s3, .LBB3_69
    j	.LBB3_161
.LBB3_69:                               # %next.1095.lr.ph
    li	s4, 0
    srli	s5, s2, 8
    srli	s6, s2, 16
    srli	s8, s2, 24
    srli	s9, s2, 32
    srli	s10, s2, 40
    srli	s11, s2, 48
    srli	s0, s2, 56
.LBB3_70:                               # %next.1095
                                        # =>This Inner Loop Header: Depth=1
    sb	s2, 0(a2)
    sb	s5, 1(a2)
    sb	s6, 2(a2)
    sb	s8, 3(a2)
    sb	s9, 4(a2)
    sb	s10, 5(a2)
    sb	s11, 6(a2)
    sb	s0, 7(a2)
    srli	a1, s4, 8
    sb	zero, 12(a2)
    sb	zero, 13(a2)
    sb	zero, 14(a2)
    sb	zero, 15(a2)
    sb	s4, 8(a2)
    sb	a1, 9(a2)
    sb	zero, 10(a2)
    sb	zero, 11(a2)
    slli	a1, s4, 3
    srli	a3, s4, 5
    sb	zero, 20(a2)
    sb	zero, 21(a2)
    sb	zero, 22(a2)
    sb	zero, 23(a2)
    sb	a1, 16(a2)
    sb	a3, 17(a2)
    sb	zero, 18(a2)
    sb	zero, 19(a2)
    mv	a1, s1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    li	a3, 0
    call	asmx_render
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    addi	s4, s4, 1
    bne	s3, s4, .LBB3_70
    j	.LBB3_157
.LBB3_71:                               # %next.222
    li	a0, 6
    bltu	s8, a0, .LBB3_2
# %bb.72:                               # %next.226
    mv	a1, s5
    lbu	a0, 33(s5)
    lbu	a2, 32(s5)
    lbu	a3, 37(s5)
    lbu	a4, 38(s5)
    lbu	a5, 39(s5)
    lbu	a6, 36(s5)
    lbu	a7, 34(s5)
    lbu	t0, 35(s5)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    lbu	a0, 0(a0)
    li	a2, 44
    bne	a0, a2, .LBB3_2
# %bb.73:                               # %next.234
    sd	s0, 384(sp)                     # 8-byte Folded Spill
    lbu	a0, 41(a1)
    lbu	a2, 40(a1)
    lbu	a3, 42(a1)
    lbu	a4, 43(a1)
    slli	a0, a0, 8
    lbu	a5, 45(a1)
    lbu	a6, 46(a1)
    lbu	a7, 47(a1)
    lbu	a1, 44(a1)
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a1, a5
    or	a2, a7, a6
    or	a0, a0, a3
    or	a1, a1, a2
    slli	a1, a1, 32
    li	a2, 103
    or	a0, a0, a1
    sd	a0, 480(sp)                     # 8-byte Folded Spill
    blt	a2, s7, .LBB3_121
# %bb.74:                               # %next.234
    li	a0, 101
    beq	s7, a0, .LBB3_136
# %bb.75:                               # %next.234
    li	a0, 102
    bne	s7, a0, .LBB3_127
# %bb.76:                               # %bb.fma_shape
    li	a0, 8
    bne	s8, a0, .LBB3_2
# %bb.77:                               # %next.278
    lbu	a1, 49(s5)
    lbu	a2, 48(s5)
    lbu	a3, 53(s5)
    lbu	a4, 54(s5)
    lbu	a5, 55(s5)
    lbu	a6, 52(s5)
    lbu	a7, 50(s5)
    lbu	a0, 51(s5)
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB3_2
# %bb.78:                               # %next.286
    lbu	a1, 57(s5)
    lbu	a2, 56(s5)
    lbu	a3, 61(s5)
    lbu	a4, 62(s5)
    lbu	a5, 63(s5)
    lbu	a6, 60(s5)
    lbu	a7, 58(s5)
    lbu	a0, 59(s5)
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
    mv	s3, a0
    call	asmx_is_identifier
    beqz	a0, .LBB3_2
# %bb.79:                               # %bb.next.i514.preheader
    li	a0, 97
    mv	a2, s3
.LBB3_80:                               # %bb.next.i514
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a2)
    bnez	a1, .LBB3_81
    j	.LBB3_162
.LBB3_81:                               # %next.25.i521
                                        #   in Loop: Header=BB3_80 Depth=1
    li	a1, 0
    addi	a0, a0, -1
    addi	a2, a2, 1
    bnez	a0, .LBB3_80
    j	.LBB3_3
.LBB3_82:
    ld	s8, 536(sp)                     # 8-byte Folded Reload
.LBB3_83:                               # %bb.lane_loop.preheader
    bnez	s10, .LBB3_84
    j	.LBB3_153
.LBB3_84:                               # %next.585.lr.ph
    mv	a4, s3
    li	s3, 0
    ld	a2, 600(sp)                     # 8-byte Folded Reload
    addi	a1, a2, -64
    srli	s4, s8, 8
    seqz	a1, a1
    srli	a3, s8, 16
    sd	a3, 528(sp)                     # 8-byte Folded Spill
    addi	a1, a1, -1
    srli	a3, s8, 24
    sd	a3, 520(sp)                     # 8-byte Folded Spill
    srl	a1, a1, a2
    srli	a3, s8, 32
    sd	a3, 512(sp)                     # 8-byte Folded Spill
    sll	a1, a1, a2
    srli	a3, s8, 40
    sd	a3, 504(sp)                     # 8-byte Folded Spill
    not	a3, a1
    srli	a1, s8, 48
    sd	a1, 496(sp)                     # 8-byte Folded Spill
    srli	a1, s8, 56
    sd	a1, 488(sp)                     # 8-byte Folded Spill
    srli	a1, a3, 8
    sd	a1, 592(sp)                     # 8-byte Folded Spill
    srli	a1, a3, 16
    sd	a1, 584(sp)                     # 8-byte Folded Spill
    srli	a1, a3, 24
    sd	a1, 576(sp)                     # 8-byte Folded Spill
    srli	a1, a3, 32
    sd	a1, 568(sp)                     # 8-byte Folded Spill
    srli	a1, a3, 40
    sd	a1, 560(sp)                     # 8-byte Folded Spill
    srli	a1, a3, 48
    sd	a1, 552(sp)                     # 8-byte Folded Spill
    li	a1, 64
    mv	s0, a3
    srli	a3, a3, 56
    sd	a3, 544(sp)                     # 8-byte Folded Spill
    sub	a5, a1, a2
    srli	a1, a5, 8
    sd	a1, 304(sp)                     # 8-byte Folded Spill
    srli	a1, a5, 16
    sd	a1, 296(sp)                     # 8-byte Folded Spill
    srli	a1, a5, 24
    sd	a1, 288(sp)                     # 8-byte Folded Spill
    srli	a1, a5, 32
    sd	a1, 280(sp)                     # 8-byte Folded Spill
    srli	a1, a5, 40
    sd	a1, 272(sp)                     # 8-byte Folded Spill
    xori	a1, s7, 113
    srli	a3, a5, 48
    sd	a3, 264(sp)                     # 8-byte Folded Spill
    or	a1, a1, s11
    addi	a2, a2, -1
    li	a3, 1
    sd	a5, 312(sp)                     # 8-byte Folded Spill
    srli	a5, a5, 56
    sd	a5, 256(sp)                     # 8-byte Folded Spill
    sll	a3, a3, a2
    ld	a2, 472(sp)                     # 8-byte Folded Reload
    srli	a5, a2, 8
    sd	a5, 440(sp)                     # 8-byte Folded Spill
    snez	a1, a1
    sd	a1, 192(sp)                     # 8-byte Folded Spill
    addi	s5, s5, 56
    srli	a1, a2, 16
    sd	a1, 432(sp)                     # 8-byte Folded Spill
    srli	a1, a2, 24
    sd	a1, 424(sp)                     # 8-byte Folded Spill
    srli	a1, a2, 32
    sd	a1, 416(sp)                     # 8-byte Folded Spill
    srli	a1, a2, 40
    sd	a1, 408(sp)                     # 8-byte Folded Spill
    srli	a1, a2, 48
    sd	a1, 400(sp)                     # 8-byte Folded Spill
    srli	a2, a2, 56
    sd	a2, 392(sp)                     # 8-byte Folded Spill
    ld	a1, 456(sp)                     # 8-byte Folded Reload
    srli	a2, a1, 8
    sd	a2, 368(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 16
    sd	a2, 360(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 24
    sd	a2, 352(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 32
    sd	a2, 344(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 40
    sd	a2, 336(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 48
    sd	a2, 328(sp)                     # 8-byte Folded Spill
    srli	a1, a1, 56
    sd	a1, 320(sp)                     # 8-byte Folded Spill
    ld	a1, 480(sp)                     # 8-byte Folded Reload
    srli	a2, a1, 8
    sd	a2, 248(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 16
    sd	a2, 240(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 24
    sd	a2, 232(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 32
    sd	a2, 224(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 40
    sd	a2, 216(sp)                     # 8-byte Folded Spill
    srli	a2, a1, 48
    sd	a2, 208(sp)                     # 8-byte Folded Spill
    srli	a1, a1, 56
    sd	a1, 200(sp)                     # 8-byte Folded Spill
    addi	a1, a3, -1
    srli	a2, a3, 8
    sd	a2, 104(sp)                     # 8-byte Folded Spill
    srli	a2, a3, 16
    sd	a2, 96(sp)                      # 8-byte Folded Spill
    srli	a2, a3, 24
    sd	a2, 88(sp)                      # 8-byte Folded Spill
    srli	a2, a3, 32
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    srli	a2, a3, 40
    sd	a2, 72(sp)                      # 8-byte Folded Spill
    srli	a2, a3, 48
    sd	a2, 64(sp)                      # 8-byte Folded Spill
    sd	a3, 120(sp)                     # 8-byte Folded Spill
    srli	a3, a3, 56
    sd	a3, 56(sp)                      # 8-byte Folded Spill
    srli	a2, a1, 8
    sd	a2, 48(sp)                      # 8-byte Folded Spill
    srli	a2, a1, 16
    sd	a2, 40(sp)                      # 8-byte Folded Spill
    srli	a2, a1, 24
    sd	a2, 32(sp)                      # 8-byte Folded Spill
    srli	a2, a1, 32
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    srli	a2, a1, 40
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    srli	a2, a1, 48
    sd	a2, 8(sp)                       # 8-byte Folded Spill
    sd	a1, 112(sp)                     # 8-byte Folded Spill
    srli	a1, a1, 56
    sd	a1, 0(sp)                       # 8-byte Folded Spill
    srli	a1, a4, 8
    sd	a1, 176(sp)                     # 8-byte Folded Spill
    srli	a1, a4, 16
    sd	a1, 168(sp)                     # 8-byte Folded Spill
    srli	a1, a4, 24
    sd	a1, 160(sp)                     # 8-byte Folded Spill
    srli	a1, a4, 32
    sd	a1, 152(sp)                     # 8-byte Folded Spill
    srli	a1, a4, 40
    sd	a1, 144(sp)                     # 8-byte Folded Spill
    srli	a1, a4, 48
    sd	a1, 136(sp)                     # 8-byte Folded Spill
    sd	a4, 184(sp)                     # 8-byte Folded Spill
    srli	a4, a4, 56
    sd	a4, 128(sp)                     # 8-byte Folded Spill
    slli	a1, s10, 1
    sd	a1, 448(sp)                     # 8-byte Folded Spill
    mv	s11, s10
    sd	s4, 464(sp)                     # 8-byte Folded Spill
    j	.LBB3_88
.LBB3_85:                               # %bb.make_splat
                                        #   in Loop: Header=BB3_88 Depth=1
    mv	s9, a3
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    sb	s8, 0(a2)
    sb	s4, 1(a2)
    ld	a1, 528(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 520(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 512(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 504(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 496(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 488(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(vector_broadcast)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
.LBB3_86:                               # %bb.pack
                                        #   in Loop: Header=BB3_88 Depth=1
    li	a3, 0
    call	asmx_render
.LBB3_87:                               # %bb.pack
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    sb	s0, 0(a2)
    ld	a1, 592(sp)                     # 8-byte Folded Reload
    sb	a1, 1(a2)
    ld	a1, 584(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 576(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 568(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 560(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 552(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 544(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
    sb	zero, 12(a2)
    sb	zero, 13(a2)
    sb	zero, 14(a2)
    sb	zero, 15(a2)
    sb	s2, 8(a2)
    sb	zero, 9(a2)
    sb	zero, 10(a2)
    sb	zero, 11(a2)
    sb	zero, 20(a2)
    sb	zero, 21(a2)
    sb	zero, 22(a2)
    sb	zero, 23(a2)
    sb	s9, 16(a2)
    sb	s6, 17(a2)
    sb	zero, 18(a2)
    sb	zero, 19(a2)
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(vector_pack)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a1)
    li	a3, 0
    call	asmx_render
    addi	s11, s11, -1
    addi	s5, s5, 16
    ld	a1, 600(sp)                     # 8-byte Folded Reload
    add	s3, s3, a1
    beqz	s11, .LBB3_153
.LBB3_88:                               # %next.585
                                        # =>This Inner Loop Header: Depth=1
    srli	a3, s3, 6
    andi	s2, s3, 63
    srli	s6, s3, 14
    li	a1, 112
    beq	s7, a1, .LBB3_85
# %bb.89:                               # %next.596
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    li	a1, 104
    bne	s7, a1, .LBB3_96
# %bb.90:                               # %bb.shuffle_lane
                                        #   in Loop: Header=BB3_88 Depth=1
    mv	s9, a3
    mv	s8, a0
    lbu	a0, -7(s5)
    lbu	a1, -8(s5)
    lbu	a3, -3(s5)
    lbu	a4, -2(s5)
    lbu	a5, -1(s5)
    lbu	a6, -4(s5)
    lbu	a7, -6(s5)
    lbu	t0, -5(s5)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a1, a1, a4
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB3_2
# %bb.91:                               # %next.888
                                        #   in Loop: Header=BB3_88 Depth=1
    lbu	a0, 1(s5)
    lbu	a1, 0(s5)
    lbu	a3, 5(s5)
    lbu	a4, 6(s5)
    lbu	a5, 7(s5)
    lbu	a6, 4(s5)
    lbu	a7, 2(s5)
    lbu	t0, 3(s5)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a1, a1, a4
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    mv	a1, a2
    call	asmx_literal
    beqz	a0, .LBB3_2
# %bb.92:                               # %next.900
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	s4, 608(sp)                     # 8-byte Folded Reload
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
    or	a2, a2, a0
    ld	a1, 448(sp)                     # 8-byte Folded Reload
    bgeu	a2, a1, .LBB3_2
# %bb.93:                               # %next.909
                                        #   in Loop: Header=BB3_88 Depth=1
    mv	a0, s8
    ld	s8, 536(sp)                     # 8-byte Folded Reload
    mv	a1, s8
    bltu	a2, s10, .LBB3_95
# %bb.94:                               # %next.909
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a1, 480(sp)                     # 8-byte Folded Reload
.LBB3_95:                               # %next.909
                                        #   in Loop: Header=BB3_88 Depth=1
    sltu	a3, a2, s10
    srli	a4, a1, 8
    addi	a3, a3, -1
    srli	a5, a1, 16
    and	a3, a3, s10
    srli	a6, a1, 24
    sub	a2, a2, a3
    srli	a3, a1, 32
    ld	a7, 600(sp)                     # 8-byte Folded Reload
    mul	a2, a2, a7
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a3, 4(s4)
    sb	a7, 5(s4)
    sb	t0, 6(s4)
    sb	t1, 7(s4)
    sb	a1, 0(s4)
    sb	a4, 1(s4)
    sb	a5, 2(s4)
    sb	a6, 3(s4)
    srli	a1, a2, 6
    srli	a3, a2, 14
    sb	zero, 12(s4)
    sb	zero, 13(s4)
    sb	zero, 14(s4)
    sb	zero, 15(s4)
    sb	a1, 8(s4)
    sb	a3, 9(s4)
    sb	zero, 10(s4)
    sb	zero, 11(s4)
    andi	a1, a2, 63
    sb	zero, 20(s4)
    sb	zero, 21(s4)
    sb	zero, 22(s4)
    sb	zero, 23(s4)
    sb	a1, 16(s4)
    sb	zero, 17(s4)
    sb	zero, 18(s4)
    sb	zero, 19(s4)
    sb	s0, 24(s4)
    ld	a1, 592(sp)                     # 8-byte Folded Reload
    sb	a1, 25(s4)
    ld	a1, 584(sp)                     # 8-byte Folded Reload
    sb	a1, 26(s4)
    ld	a1, 576(sp)                     # 8-byte Folded Reload
    sb	a1, 27(s4)
    ld	a1, 568(sp)                     # 8-byte Folded Reload
    sb	a1, 28(s4)
    ld	a1, 560(sp)                     # 8-byte Folded Reload
    sb	a1, 29(s4)
    ld	a1, 552(sp)                     # 8-byte Folded Reload
    sb	a1, 30(s4)
    ld	a1, 544(sp)                     # 8-byte Folded Reload
    sb	a1, 31(s4)
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(vector_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(vector_shuffle_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    ld	s4, 464(sp)                     # 8-byte Folded Reload
    j	.LBB3_87
.LBB3_96:                               # %next.600
                                        #   in Loop: Header=BB3_88 Depth=1
    sb	s8, 0(a2)
    sb	s4, 1(a2)
    ld	a1, 528(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 520(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 512(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 504(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 496(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 488(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
    sb	zero, 12(a2)
    sb	zero, 13(a2)
    sb	zero, 14(a2)
    sb	zero, 15(a2)
    mv	s9, a3
    sb	a3, 8(a2)
    sb	s6, 9(a2)
    sb	zero, 10(a2)
    sb	zero, 11(a2)
    sb	zero, 20(a2)
    sb	zero, 21(a2)
    sb	zero, 22(a2)
    sb	zero, 23(a2)
    sb	s2, 16(a2)
    sb	zero, 17(a2)
    sb	zero, 18(a2)
    sb	zero, 19(a2)
    sb	s0, 24(a2)
    ld	a1, 592(sp)                     # 8-byte Folded Reload
    sb	a1, 25(a2)
    ld	a1, 584(sp)                     # 8-byte Folded Reload
    sb	a1, 26(a2)
    ld	a1, 576(sp)                     # 8-byte Folded Reload
    sb	a1, 27(a2)
    ld	a1, 568(sp)                     # 8-byte Folded Reload
    sb	a1, 28(a2)
    ld	a1, 560(sp)                     # 8-byte Folded Reload
    sb	a1, 29(a2)
    ld	a1, 552(sp)                     # 8-byte Folded Reload
    sb	a1, 30(a2)
    ld	a1, 544(sp)                     # 8-byte Folded Reload
    sb	a1, 31(a2)
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(vector_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    li	a3, 0
    call	asmx_render
    li	a1, 81
    blt	a1, s7, .LBB3_99
# %bb.97:                               # %next.600
                                        #   in Loop: Header=BB3_88 Depth=1
    li	a1, 65
    beq	s7, a1, .LBB3_107
# %bb.98:                               # %next.600
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    li	a1, 76
    beq	s7, a1, .LBB3_102
    j	.LBB3_104
.LBB3_99:                               # %next.600
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    li	a1, 82
    beq	s7, a1, .LBB3_102
# %bb.100:                              # %next.600
                                        #   in Loop: Header=BB3_88 Depth=1
    li	a1, 117
    bne	s7, a1, .LBB3_104
# %bb.101:                              # %bb.unary_lane
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a1, 472(sp)                     # 8-byte Folded Reload
    sb	a1, 0(a2)
    ld	a1, 440(sp)                     # 8-byte Folded Reload
    sb	a1, 1(a2)
    ld	a1, 432(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 424(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 416(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 408(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 400(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 392(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(vector_unary)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
    j	.LBB3_86
.LBB3_102:                              # %next.783
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a1, 376(sp)                     # 8-byte Folded Reload
    beqz	a1, .LBB3_108
# %bb.103:                              # %bb.zero_lane
                                        #   in Loop: Header=BB3_88 Depth=1
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(vector_zero_lane)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    j	.LBB3_86
.LBB3_104:                              # %next.639
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a1, 480(sp)                     # 8-byte Folded Reload
    sb	a1, 0(a2)
    ld	a1, 248(sp)                     # 8-byte Folded Reload
    sb	a1, 1(a2)
    ld	a1, 240(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 232(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 224(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 216(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 208(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 200(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(vector_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    li	a3, 0
    call	asmx_render
    li	a1, 110
    bne	s7, a1, .LBB3_109
# %bb.105:                              # %next.697.thread
                                        #   in Loop: Header=BB3_88 Depth=1
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(vector_invert_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    ld	s4, 608(sp)                     # 8-byte Folded Reload
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    ld	a1, 472(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 440(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 432(sp)                     # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 424(sp)                     # 8-byte Folded Reload
    sb	a1, 3(s4)
    ld	a1, 416(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 408(sp)                     # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 400(sp)                     # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 392(sp)                     # 8-byte Folded Reload
    sb	a1, 7(s4)
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(vector_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
.LBB3_106:                              # %bb.pack
                                        #   in Loop: Header=BB3_88 Depth=1
    mv	a2, s4
    ld	s4, 464(sp)                     # 8-byte Folded Reload
    j	.LBB3_86
.LBB3_107:                              # %bb.arithmetic_shift
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	s4, 608(sp)                     # 8-byte Folded Reload
    ld	a1, 312(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 304(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 296(sp)                     # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 288(sp)                     # 8-byte Folded Reload
    sb	a1, 3(s4)
    ld	a1, 280(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 272(sp)                     # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 264(sp)                     # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 256(sp)                     # 8-byte Folded Reload
    sb	a1, 7(s4)
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(vector_extend_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    mv	a2, s4
    ld	s4, 464(sp)                     # 8-byte Folded Reload
.LBB3_108:                              # %bb.bounded_shift
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a1, 472(sp)                     # 8-byte Folded Reload
    sb	a1, 0(a2)
    ld	a1, 440(sp)                     # 8-byte Folded Reload
    sb	a1, 1(a2)
    ld	a1, 432(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 424(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 416(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 408(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 400(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 392(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
    ld	a1, 456(sp)                     # 8-byte Folded Reload
    sb	a1, 8(a2)
    ld	a1, 368(sp)                     # 8-byte Folded Reload
    sb	a1, 9(a2)
    ld	a1, 360(sp)                     # 8-byte Folded Reload
    sb	a1, 10(a2)
    ld	a1, 352(sp)                     # 8-byte Folded Reload
    sb	a1, 11(a2)
    ld	a1, 344(sp)                     # 8-byte Folded Reload
    sb	a1, 12(a2)
    ld	a1, 336(sp)                     # 8-byte Folded Reload
    sb	a1, 13(a2)
    ld	a1, 328(sp)                     # 8-byte Folded Reload
    sb	a1, 14(a2)
    ld	a1, 320(sp)                     # 8-byte Folded Reload
    sb	a1, 15(a2)
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(vector_shift)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    j	.LBB3_86
.LBB3_109:                              # %next.655
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a1, 192(sp)                     # 8-byte Folded Reload
    beqz	a1, .LBB3_113
# %bb.110:                              # %bb.binary_lane
                                        #   in Loop: Header=BB3_88 Depth=1
    li	a1, 102
    bne	s7, a1, .LBB3_115
# %bb.111:                              # %bb.fused_lane
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	s4, 608(sp)                     # 8-byte Folded Reload
    ld	a1, 184(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 176(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 168(sp)                     # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 160(sp)                     # 8-byte Folded Reload
    sb	a1, 3(s4)
    ld	a1, 152(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 144(sp)                     # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 136(sp)                     # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 128(sp)                     # 8-byte Folded Reload
    sb	a1, 7(s4)
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(vector_third)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    ld	a1, 416(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 408(sp)                     # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 400(sp)                     # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 392(sp)                     # 8-byte Folded Reload
    sb	a1, 7(s4)
    ld	a1, 472(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 440(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 432(sp)                     # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 424(sp)                     # 8-byte Folded Reload
    sb	a1, 3(s4)
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(vector_fma_lane)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
.LBB3_112:                              #   in Loop: Header=BB3_88 Depth=1
    ld	s8, 536(sp)                     # 8-byte Folded Reload
    ld	s4, 464(sp)                     # 8-byte Folded Reload
    j	.LBB3_87
.LBB3_113:                              # %next.697.thread652
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	s4, 608(sp)                     # 8-byte Folded Reload
    ld	a1, 312(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 304(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 296(sp)                     # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 288(sp)                     # 8-byte Folded Reload
    sb	a1, 3(s4)
    ld	a1, 280(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 272(sp)                     # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 264(sp)                     # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 256(sp)                     # 8-byte Folded Reload
    sb	a1, 7(s4)
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(vector_extend_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(vector_extend_right)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    ld	a1, 416(sp)                     # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 408(sp)                     # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 400(sp)                     # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 392(sp)                     # 8-byte Folded Reload
    sb	a1, 7(s4)
    ld	a1, 472(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 440(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 432(sp)                     # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 424(sp)                     # 8-byte Folded Reload
    sb	a1, 3(s4)
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(vector_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    ld	s4, 464(sp)                     # 8-byte Folded Reload
.LBB3_114:                              # %bb.compare_lane
                                        #   in Loop: Header=BB3_88 Depth=1
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(vector_mask_lane)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    j	.LBB3_86
.LBB3_115:                              # %next.697
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    ld	a1, 472(sp)                     # 8-byte Folded Reload
    sb	a1, 0(a2)
    ld	a1, 440(sp)                     # 8-byte Folded Reload
    sb	a1, 1(a2)
    ld	a1, 432(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 424(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 416(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 408(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 400(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 392(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(vector_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    li	a3, 0
    call	asmx_render
    addi	a1, s7, -83
    li	a2, 30
    bltu	a2, a1, .LBB3_112
# %bb.116:                              # %next.697
                                        #   in Loop: Header=BB3_88 Depth=1
.Lpcrel_hi21:
    auipc	a2, %pcrel_hi(.LJTI3_0)
    slli	a1, a1, 2
    addi	a2, a2, %pcrel_lo(.Lpcrel_hi21)
    add	a1, a1, a2
    lw	a3, 0(a1)
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(vector_sadd_delta)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a1)
    add	a2, a2, a3
    ld	s8, 536(sp)                     # 8-byte Folded Reload
    ld	s4, 464(sp)                     # 8-byte Folded Reload
    jr	a2
.LBB3_117:                              # %bb.saturate_ssub
                                        #   in Loop: Header=BB3_88 Depth=1
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(vector_ssub_delta)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
.LBB3_118:                              # %bb.saturate_signed
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	s4, 608(sp)                     # 8-byte Folded Reload
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    ld	a1, 120(sp)                     # 8-byte Folded Reload
    sb	a1, 0(s4)
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    sb	a1, 1(s4)
    ld	a1, 96(sp)                      # 8-byte Folded Reload
    sb	a1, 2(s4)
    ld	a1, 88(sp)                      # 8-byte Folded Reload
    sb	a1, 3(s4)
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    sb	a1, 4(s4)
    ld	a1, 72(sp)                      # 8-byte Folded Reload
    sb	a1, 5(s4)
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    sb	a1, 6(s4)
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    sb	a1, 7(s4)
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    sb	a1, 8(s4)
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    sb	a1, 9(s4)
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    sb	a1, 10(s4)
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    sb	a1, 11(s4)
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    sb	a1, 12(s4)
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    sb	a1, 13(s4)
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    sb	a1, 14(s4)
    ld	a1, 0(sp)                       # 8-byte Folded Reload
    sb	a1, 15(s4)
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(vector_signed_sat)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
    j	.LBB3_106
.LBB3_119:                              # %bb.saturate_uadd
                                        #   in Loop: Header=BB3_88 Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    sb	s0, 0(a2)
    ld	a1, 592(sp)                     # 8-byte Folded Reload
    sb	a1, 1(a2)
    ld	a1, 584(sp)                     # 8-byte Folded Reload
    sb	a1, 2(a2)
    ld	a1, 576(sp)                     # 8-byte Folded Reload
    sb	a1, 3(a2)
    ld	a1, 568(sp)                     # 8-byte Folded Reload
    sb	a1, 4(a2)
    ld	a1, 560(sp)                     # 8-byte Folded Reload
    sb	a1, 5(a2)
    ld	a1, 552(sp)                     # 8-byte Folded Reload
    sb	a1, 6(a2)
    ld	a1, 544(sp)                     # 8-byte Folded Reload
    sb	a1, 7(a2)
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(vector_uadd_sat)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    j	.LBB3_86
.LBB3_120:                              # %bb.saturate_usub
                                        #   in Loop: Header=BB3_88 Depth=1
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(vector_usub_sat)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a1)
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    j	.LBB3_86
.LBB3_121:                              # %next.234
    li	a0, 104
    beq	s7, a0, .LBB3_141
# %bb.122:                              # %next.234
    li	a0, 105
    bne	s7, a0, .LBB3_127
# %bb.123:                              # %bb.insert
    li	a0, 8
    beq	s8, a0, .LBB3_124
    j	.LBB3_2
.LBB3_124:                              # %bb.next.i550.preheader
    li	a2, 97
    ld	a3, 480(sp)                     # 8-byte Folded Reload
    mv	a0, s5
.LBB3_125:                              # %bb.next.i550
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a3)
    beqz	a1, .LBB3_146
# %bb.126:                              # %next.25.i557
                                        #   in Loop: Header=BB3_125 Depth=1
    li	a1, 0
    addi	a2, a2, -1
    addi	a3, a3, 1
    bnez	a2, .LBB3_125
    j	.LBB3_3
.LBB3_127:                              # %next.252
    li	a0, 6
    beq	s8, a0, .LBB3_128
    j	.LBB3_2
.LBB3_128:                              # %next.256
    addi	a0, s7, -65
    li	a1, 17
    li	s3, 0
    bltu	a1, a0, .LBB3_162
# %bb.129:                              # %next.256
    lui	a1, 33
    addi	a1, a1, -2047
    srl	a0, a1, a0
    andi	a0, a0, 1
    beqz	a0, .LBB3_162
# %bb.130:                              # %bb.shift_shape
    ld	a0, 480(sp)                     # 8-byte Folded Reload
    ld	a1, 608(sp)                     # 8-byte Folded Reload
    call	asmx_literal
    bnez	a0, .LBB3_131
    j	.LBB3_2
.LBB3_131:                              # %next.315
    ld	a0, 608(sp)                     # 8-byte Folded Reload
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
    or	a0, a0, a2
    sd	a0, 456(sp)                     # 8-byte Folded Spill
    beqz	a0, .LBB3_133
# %bb.132:                              # %next.315
    ld	a0, 480(sp)                     # 8-byte Folded Reload
    lbu	a0, 0(a0)
    zext.b	a0, a0
    li	a1, 45
    bne	a0, a1, .LBB3_133
    j	.LBB3_2
.LBB3_133:                              # %next.328
    ld	a1, 600(sp)                     # 8-byte Folded Reload
    ld	a2, 456(sp)                     # 8-byte Folded Reload
    sltu	a0, a2, a1
    bltu	a2, a1, .LBB3_135
# %bb.134:
    ld	a1, 600(sp)                     # 8-byte Folded Reload
    addi	a1, a1, -1
    sd	a1, 456(sp)                     # 8-byte Folded Spill
.LBB3_135:                              # %next.328
    li	s3, 0
    xori	a5, a0, 1
    j	.LBB3_168
.LBB3_136:                              # %bb.extract
    li	a0, 6
    beq	s8, a0, .LBB3_137
    j	.LBB3_2
.LBB3_137:                              # %next.376
    ld	a0, 480(sp)                     # 8-byte Folded Reload
    ld	a1, 608(sp)                     # 8-byte Folded Reload
    call	asmx_literal
    bnez	a0, .LBB3_138
    j	.LBB3_2
.LBB3_138:                              # %next.383
    ld	a0, 608(sp)                     # 8-byte Folded Reload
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
    or	a0, a0, a2
    bltu	a0, s10, .LBB3_139
    j	.LBB3_2
.LBB3_139:                              # %next.390
    ld	s0, 600(sp)                     # 8-byte Folded Reload
    mul	a0, a0, s0
    srli	a1, s1, 8
    srli	a3, s1, 16
    srli	a4, s1, 24
    srli	a5, s1, 32
    srli	a6, s1, 40
    srli	a7, s1, 48
    srli	t0, s1, 56
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    sb	a5, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    srli	a5, a0, 6
    sb	s1, 0(a2)
    sb	a1, 1(a2)
    sb	a3, 2(a2)
    sb	a4, 3(a2)
    ld	s9, 536(sp)                     # 8-byte Folded Reload
    srli	a1, s9, 8
    srli	a3, s9, 16
    srli	a4, s9, 24
    srli	a6, s9, 32
    srli	a7, s9, 40
    srli	t0, s9, 48
    srli	t1, s9, 56
    sb	a6, 12(a2)
    sb	a7, 13(a2)
    sb	t0, 14(a2)
    sb	t1, 15(a2)
    sb	s9, 8(a2)
    sb	a1, 9(a2)
    sb	a3, 10(a2)
    sb	a4, 11(a2)
    srli	a1, a0, 14
    sb	zero, 20(a2)
    sb	zero, 21(a2)
    sb	zero, 22(a2)
    sb	zero, 23(a2)
    sb	a5, 16(a2)
    sb	a1, 17(a2)
    sb	zero, 18(a2)
    sb	zero, 19(a2)
    andi	a0, a0, 63
    sb	zero, 28(a2)
    sb	zero, 29(a2)
    sb	zero, 30(a2)
    sb	zero, 31(a2)
    sb	a0, 24(a2)
    sb	zero, 25(a2)
    sb	zero, 26(a2)
    sb	zero, 27(a2)
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(vector_extract)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s4
    li	a3, 0
    call	asmx_render
    li	a1, 64
    beq	s0, a1, .LBB3_161
# %bb.140:                              # %next.422
    li	a1, -1
    ld	a2, 600(sp)                     # 8-byte Folded Reload
    sll	a1, a1, a2
    not	a1, a1
    srli	a3, a1, 8
    srli	a4, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    sb	a6, 12(a2)
    sb	a7, 13(a2)
    sb	t0, 14(a2)
    sb	t1, 15(a2)
    sb	a1, 8(a2)
    sb	a3, 9(a2)
    sb	a4, 10(a2)
    sb	a5, 11(a2)
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(vector_extract_mask)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    j	.LBB3_160
.LBB3_141:                              # %bb.shuffle
    slli	a0, s10, 1
    addi	a0, a0, 6
    beq	s8, a0, .LBB3_142
    j	.LBB3_2
.LBB3_142:                              # %next.362
    ld	a0, 480(sp)                     # 8-byte Folded Reload
    call	asmx_is_identifier
    bnez	a0, .LBB3_143
    j	.LBB3_2
.LBB3_143:                              # %bb.next.i538.preheader
    li	a3, 97
    ld	a4, 480(sp)                     # 8-byte Folded Reload
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    mv	a0, s4
    ld	s0, 384(sp)                     # 8-byte Folded Reload
.LBB3_144:                              # %bb.next.i538
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a4)
    beqz	a1, .LBB3_166
# %bb.145:                              # %next.25.i545
                                        #   in Loop: Header=BB3_144 Depth=1
    li	a1, 0
    addi	a3, a3, -1
    addi	a4, a4, 1
    bnez	a3, .LBB3_144
    j	.LBB3_3
.LBB3_146:                              # %next.447
    lbu	a1, 49(a0)
    lbu	a2, 48(a0)
    lbu	a3, 53(a0)
    lbu	a4, 54(a0)
    lbu	a5, 55(a0)
    lbu	a6, 52(a0)
    lbu	a7, 50(a0)
    lbu	a0, 51(a0)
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
    lbu	a0, 0(a0)
    li	a1, 44
    beq	a0, a1, .LBB3_147
    j	.LBB3_2
.LBB3_147:                              # %next.455
    lbu	a0, 57(s5)
    lbu	a1, 56(s5)
    lbu	a2, 61(s5)
    lbu	a3, 62(s5)
    lbu	a4, 63(s5)
    lbu	a5, 60(s5)
    lbu	a6, 58(s5)
    lbu	a7, 59(s5)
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
    ld	a1, 608(sp)                     # 8-byte Folded Reload
    call	asmx_literal
    bnez	a0, .LBB3_148
    j	.LBB3_2
.LBB3_148:                              # %next.464
    ld	a0, 608(sp)                     # 8-byte Folded Reload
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
    or	s9, a2, a0
    bltu	s9, s10, .LBB3_149
    j	.LBB3_2
.LBB3_149:                              # %bb.insert_copy.preheader
    ld	a0, 384(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB3_152
# %bb.150:                              # %next.476.lr.ph
    li	s3, 0
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(vector_insert_copy)
    ld	a1, 536(sp)                     # 8-byte Folded Reload
    srli	a2, a1, 8
    sd	a2, 592(sp)                     # 8-byte Folded Spill
    ld	s5, %pcrel_lo(.Lpcrel_hi8)(a0)
    srli	s6, a1, 16
    srli	s8, a1, 24
    srli	s0, a1, 32
    srli	s10, a1, 40
    srli	s11, a1, 48
    srli	s2, a1, 56
.LBB3_151:                              # %next.476
                                        # =>This Inner Loop Header: Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    ld	a0, 536(sp)                     # 8-byte Folded Reload
    sb	a0, 0(a2)
    ld	a0, 592(sp)                     # 8-byte Folded Reload
    sb	a0, 1(a2)
    sb	s6, 2(a2)
    sb	s8, 3(a2)
    sb	s0, 4(a2)
    sb	s10, 5(a2)
    sb	s11, 6(a2)
    sb	s2, 7(a2)
    srli	a0, s3, 8
    sb	zero, 12(a2)
    sb	zero, 13(a2)
    sb	zero, 14(a2)
    sb	zero, 15(a2)
    sb	s3, 8(a2)
    sb	a0, 9(a2)
    sb	zero, 10(a2)
    sb	zero, 11(a2)
    mv	a0, s4
    mv	a1, s5
    li	a3, 0
    call	asmx_render
    addi	s3, s3, 1
    mv	s4, a0
    ld	a0, 384(sp)                     # 8-byte Folded Reload
    bne	a0, s3, .LBB3_151
.LBB3_152:                              # %bb.insert_lane
    ld	a2, 600(sp)                     # 8-byte Folded Reload
    addi	a0, a2, -64
    seqz	a0, a0
    addi	a0, a0, -1
    srl	a0, a0, a2
    mul	a1, s9, a2
    sll	a0, a0, a2
    not	s8, a0
    srli	a0, s8, 8
    sd	a0, 600(sp)                     # 8-byte Folded Spill
    srli	a0, s8, 16
    sd	a0, 592(sp)                     # 8-byte Folded Spill
    srli	a0, s8, 24
    sd	a0, 584(sp)                     # 8-byte Folded Spill
    srli	s6, s8, 32
    srli	s9, s8, 40
    srli	s10, s8, 48
    srli	s11, s8, 56
    srli	s3, a1, 6
    sll	a0, s8, a1
    andi	s0, a1, 63
    not	a0, a0
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    srli	s5, a1, 14
    ld	s2, 608(sp)                     # 8-byte Folded Reload
    sb	zero, 4(s2)
    sb	zero, 5(s2)
    sb	zero, 6(s2)
    sb	zero, 7(s2)
    sb	s3, 0(s2)
    sb	s5, 1(s2)
    sb	zero, 2(s2)
    sb	zero, 3(s2)
    sb	a5, 12(s2)
    sb	a6, 13(s2)
    sb	a7, 14(s2)
    sb	t0, 15(s2)
    sb	a0, 8(s2)
    sb	a2, 9(s2)
    sb	a3, 10(s2)
    sb	a4, 11(s2)
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(vector_insert_clear)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s4
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    ld	t0, 480(sp)                     # 8-byte Folded Reload
    srli	a1, t0, 8
    srli	a2, t0, 16
    srli	a3, t0, 24
    srli	a4, t0, 32
    srli	a5, t0, 40
    srli	a6, t0, 48
    srli	a7, t0, 56
    sb	a4, 4(s2)
    sb	a5, 5(s2)
    sb	a6, 6(s2)
    sb	a7, 7(s2)
    sb	t0, 0(s2)
    sb	a1, 1(s2)
    sb	a2, 2(s2)
    sb	a3, 3(s2)
    sb	s6, 12(s2)
    sb	s9, 13(s2)
    sb	s10, 14(s2)
    sb	s11, 15(s2)
    sb	s8, 8(s2)
    ld	a1, 600(sp)                     # 8-byte Folded Reload
    sb	a1, 9(s2)
    ld	a1, 592(sp)                     # 8-byte Folded Reload
    sb	a1, 10(s2)
    ld	a1, 584(sp)                     # 8-byte Folded Reload
    sb	a1, 11(s2)
    sb	zero, 20(s2)
    sb	zero, 21(s2)
    sb	zero, 22(s2)
    sb	zero, 23(s2)
    sb	s0, 16(s2)
    sb	zero, 17(s2)
    sb	zero, 18(s2)
    sb	zero, 19(s2)
    sb	zero, 28(s2)
    sb	zero, 29(s2)
    sb	zero, 30(s2)
    sb	zero, 31(s2)
    sb	s3, 24(s2)
    sb	s5, 25(s2)
    sb	zero, 26(s2)
    sb	zero, 27(s2)
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(vector_insert_value)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
.LBB3_153:                              # %bb.result_start
    ld	s11, 384(sp)                    # 8-byte Folded Reload
    beqz	s11, .LBB3_161
# %bb.154:                              # %next.998.lr.ph
    li	s0, 0
.Lpcrel_hi37:
    auipc	a1, %got_pcrel_hi(vector_result)
    srli	s3, s1, 8
    ld	s2, %pcrel_lo(.Lpcrel_hi37)(a1)
    srli	s4, s1, 16
    srli	s5, s1, 24
    srli	s6, s1, 32
    srli	s8, s1, 40
    srli	s9, s1, 48
    srli	s10, s1, 56
.LBB3_155:                              # %next.998
                                        # =>This Inner Loop Header: Depth=1
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    sb	s1, 0(a2)
    sb	s3, 1(a2)
    sb	s4, 2(a2)
    sb	s5, 3(a2)
    sb	s6, 4(a2)
    sb	s8, 5(a2)
    sb	s9, 6(a2)
    sb	s10, 7(a2)
    srli	a1, s0, 8
    sb	zero, 12(a2)
    sb	zero, 13(a2)
    sb	zero, 14(a2)
    sb	zero, 15(a2)
    sb	s0, 8(a2)
    sb	a1, 9(a2)
    sb	zero, 10(a2)
    sb	zero, 11(a2)
    mv	a1, s2
    li	a3, 0
    call	asmx_render
    addi	s0, s0, 1
    bne	s11, s0, .LBB3_155
# %bb.156:
    mv	s2, s1
    mv	s3, s11
    ld	a2, 608(sp)                     # 8-byte Folded Reload
.LBB3_157:                              # %bb.clear_high
    li	a3, 115
    li	a1, 1
    bne	s7, a3, .LBB3_158
    j	.LBB3_3
.LBB3_158:                              # %bb.clear_high
    li	a3, 1
    beq	s3, a3, .LBB3_159
    j	.LBB3_3
.LBB3_159:                              # %next.1124
    srli	a1, s2, 8
    srli	a3, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 4(a2)
    sb	a6, 5(a2)
    sb	a7, 6(a2)
    sb	t0, 7(a2)
    sb	s2, 0(a2)
    sb	a1, 1(a2)
    sb	a3, 2(a2)
    sb	a4, 3(a2)
.Lpcrel_hi41:
    auipc	a1, %got_pcrel_hi(vector_clear_high)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a1)
.LBB3_160:                              # %common.ret
    li	a3, 0
    call	asmx_render
.LBB3_161:                              # %common.ret
    li	a1, 1
    j	.LBB3_3
.LBB3_162:                              # %bb.right_register
    ld	a0, 480(sp)                     # 8-byte Folded Reload
    call	asmx_is_identifier
    bnez	a0, .LBB3_163
    j	.LBB3_2
.LBB3_163:                              # %bb.next.i526.preheader
    li	a0, 97
    ld	a2, 480(sp)                     # 8-byte Folded Reload
.LBB3_164:                              # %bb.next.i526
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 0(a2)
    beqz	a1, .LBB3_167
# %bb.165:                              # %next.25.i533
                                        #   in Loop: Header=BB3_164 Depth=1
    li	a1, 0
    addi	a0, a0, -1
    addi	a2, a2, 1
    bnez	a0, .LBB3_164
    j	.LBB3_3
.LBB3_166:
    li	a5, 0
    sd	zero, 456(sp)                   # 8-byte Folded Spill
    li	s3, 0
    sd	zero, 472(sp)                   # 8-byte Folded Spill
    j	.LBB3_51
.LBB3_167:
    li	a5, 0
    sd	zero, 456(sp)                   # 8-byte Folded Spill
.LBB3_168:                              # %bb.find_operation
    ld	a2, 608(sp)                     # 8-byte Folded Reload
    mv	a0, s4
    ld	s0, 384(sp)                     # 8-byte Folded Reload
    j	.LBB3_60
.Lfunc_end3:
    .size	asmx_vector_expand, .Lfunc_end3-asmx_vector_expand
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .word	.LBB3_117-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_118-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_119-.LJTI3_0
    .word	.LBB3_120-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_114-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_87-.LJTI3_0
    .word	.LBB3_114-.LJTI3_0
                                        # -- End function
    .type	vector_shapes,@object           # @vector_shapes
    .globl	vector_shapes
vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_shapes, 228

    .type	vector_operations,@object       # @vector_operations
    .globl	vector_operations
vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_operations, 672

    .type	vector_extended,@object         # @vector_extended
    .globl	vector_extended
vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_extended, 528

    .type	vector_arithmetic,@object       # @vector_arithmetic
    .globl	vector_arithmetic
vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_arithmetic, 432

    .type	vector_pointer,@object          # @vector_pointer
    .globl	vector_pointer
vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"
    .size	vector_pointer, 28

    .type	vector_load,@object             # @vector_load
    .globl	vector_load
vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"
    .size	vector_load, 43

    .type	vector_store,@object            # @vector_store
    .globl	vector_store
vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"
    .size	vector_store, 44

    .type	vector_clear_high,@object       # @vector_clear_high
    .globl	vector_clear_high
vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"
    .size	vector_clear_high, 26

    .type	vector_native_token,@object     # @vector_native_token
    .globl	vector_native_token
vector_native_token:
    .asciz	"#a.#s"
    .size	vector_native_token, 6

    .type	vector_native_comma,@object     # @vector_native_comma
    .globl	vector_native_comma
vector_native_comma:
    .asciz	","
    .size	vector_native_comma, 2

    .type	vector_init,@object             # @vector_init
    .globl	vector_init
vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"
    .size	vector_init, 26

    .type	vector_left,@object             # @vector_left
    .globl	vector_left
vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"
    .size	vector_left, 73

    .type	vector_right,@object            # @vector_right
    .globl	vector_right
vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"
    .size	vector_right, 73

    .type	vector_binary,@object           # @vector_binary
    .globl	vector_binary
vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"
    .size	vector_binary, 42

    .type	vector_broadcast,@object        # @vector_broadcast
    .globl	vector_broadcast
vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"
    .size	vector_broadcast, 25

    .type	vector_pack,@object             # @vector_pack
    .globl	vector_pack
vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"
    .size	vector_pack, 124

    .type	vector_result,@object           # @vector_result
    .globl	vector_result
vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"
    .size	vector_result, 39

    .type	vector_extract,@object          # @vector_extract
    .globl	vector_extract
vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"
    .size	vector_extract, 33

    .type	vector_extract_mask,@object     # @vector_extract_mask
    .globl	vector_extract_mask
vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"
    .size	vector_extract_mask, 20

    .type	vector_insert_copy,@object      # @vector_insert_copy
    .globl	vector_insert_copy
vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"
    .size	vector_insert_copy, 39

    .type	vector_insert_clear,@object     # @vector_insert_clear
    .globl	vector_insert_clear
vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"
    .size	vector_insert_clear, 42

    .type	vector_insert_value,@object     # @vector_insert_value
    .globl	vector_insert_value
vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"
    .size	vector_insert_value, 115

    .type	vector_shuffle_value,@object    # @vector_shuffle_value
    .globl	vector_shuffle_value
vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"
    .size	vector_shuffle_value, 32

    .type	vector_unary,@object            # @vector_unary
    .globl	vector_unary
vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"
    .size	vector_unary, 31

    .type	vector_shift,@object            # @vector_shift
    .globl	vector_shift
vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"
    .size	vector_shift, 35

    .type	vector_zero_lane,@object        # @vector_zero_lane
    .globl	vector_zero_lane
vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"
    .size	vector_zero_lane, 24

    .type	vector_fma_lane,@object         # @vector_fma_lane
    .globl	vector_fma_lane
vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"
    .size	vector_fma_lane, 53

    .type	vector_third,@object            # @vector_third
    .globl	vector_third
vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"
    .size	vector_third, 73

    .type	vector_invert_right,@object     # @vector_invert_right
    .globl	vector_invert_right
vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"
    .size	vector_invert_right, 34

    .type	vector_extend_left,@object      # @vector_extend_left
    .globl	vector_extend_left
vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"
    .size	vector_extend_left, 68

    .type	vector_extend_right,@object     # @vector_extend_right
    .globl	vector_extend_right
vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"
    .size	vector_extend_right, 68

    .type	vector_mask_lane,@object        # @vector_mask_lane
    .globl	vector_mask_lane
vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"
    .size	vector_mask_lane, 37

    .type	vector_uadd_sat,@object         # @vector_uadd_sat
    .globl	vector_uadd_sat
vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"
    .size	vector_uadd_sat, 182

    .type	vector_usub_sat,@object         # @vector_usub_sat
    .globl	vector_usub_sat
vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"
    .size	vector_usub_sat, 95

    .type	vector_sadd_delta,@object       # @vector_sadd_delta
    .globl	vector_sadd_delta
vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"
    .size	vector_sadd_delta, 85

    .type	vector_ssub_delta,@object       # @vector_ssub_delta
    .globl	vector_ssub_delta
vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"
    .size	vector_ssub_delta, 83

    .type	vector_signed_sat,@object       # @vector_signed_sat
    .globl	vector_signed_sat
vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"
    .size	vector_signed_sat, 223

    .section	".note.GNU-stack","",@progbits
