    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	n64_convert_word                # -- Begin function n64_convert_word
    .p2align	1
    .type	n64_convert_word,@function
n64_convert_word:                       # @n64_convert_word
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a5, a2
    mv	a2, a1
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(n64_plain_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    beqz	a4, .LBB0_10
# %bb.1:                                # %next.6
    li	a4, 8
    blt	a4, a3, .LBB0_5
# %bb.2:                                # %next.6
    li	a4, 7
    beq	a3, a4, .LBB0_8
# %bb.3:                                # %next.6
    li	a4, 8
    bne	a3, a4, .LBB0_10
# %bb.4:                                # %bb.halves
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(n64_reverse_halves)
.Lpcrel_hi4:
    auipc	a4, %got_pcrel_hi(n64_half)
    ld	a3, %pcrel_lo(.Lpcrel_hi3)(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a4)
    j	.LBB0_9
.LBB0_5:                                # %next.6
    li	a4, 9
    beq	a3, a4, .LBB0_7
# %bb.6:                                # %next.6
    li	a4, 11
    bne	a3, a4, .LBB0_10
.LBB0_7:                                # %bb.words
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(n64_reverse_words)
.Lpcrel_hi6:
    auipc	a4, %got_pcrel_hi(n64_word)
    ld	a3, %pcrel_lo(.Lpcrel_hi5)(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a4)
    j	.LBB0_9
.LBB0_8:
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(n64_reverse_bytes)
.Lpcrel_hi2:
    auipc	a4, %got_pcrel_hi(n64_byte)
    ld	a3, %pcrel_lo(.Lpcrel_hi1)(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a4)
.LBB0_9:                                # %bb.reversed
    srli	a4, a1, 8
    srli	a6, a1, 16
    srli	a7, a1, 24
    srli	t0, a1, 32
    srli	t1, a1, 40
    srli	t2, a1, 48
    srli	t3, a1, 56
    sb	t0, 20(a2)
    sb	t1, 21(a2)
    sb	t2, 22(a2)
    sb	t3, 23(a2)
    sb	a1, 16(a2)
    sb	a4, 17(a2)
    sb	a6, 18(a2)
    sb	a7, 19(a2)
    srli	a4, a3, 8
    srli	a6, a3, 16
    srli	a7, a3, 24
    srli	t0, a3, 32
    srli	t1, a3, 40
    srli	t2, a3, 48
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(n64_reverse_word)
    srli	t3, a3, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    sb	t0, 28(a2)
    sb	t1, 29(a2)
    sb	t2, 30(a2)
    sb	t3, 31(a2)
    sb	a3, 24(a2)
    sb	a4, 25(a2)
    sb	a6, 26(a2)
    sb	a7, 27(a2)
.LBB0_10:                               # %common.ret
    mv	a3, a5
    tail	asmx_render
.Lfunc_end0:
    .size	n64_convert_word, .Lfunc_end0-n64_convert_word
    .cfi_endproc
                                        # -- End function
    .globl	asmx_receive_n64_vector         # -- Begin function asmx_receive_n64_vector
    .p2align	1
    .type	asmx_receive_n64_vector,@function
asmx_receive_n64_vector:                # @asmx_receive_n64_vector
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -208
    .cfi_def_cfa_offset 208
    sd	ra, 200(sp)                     # 8-byte Folded Spill
    sd	s0, 192(sp)                     # 8-byte Folded Spill
    sd	s1, 184(sp)                     # 8-byte Folded Spill
    sd	s2, 176(sp)                     # 8-byte Folded Spill
    sd	s3, 168(sp)                     # 8-byte Folded Spill
    sd	s4, 160(sp)                     # 8-byte Folded Spill
    sd	s5, 152(sp)                     # 8-byte Folded Spill
    sd	s6, 144(sp)                     # 8-byte Folded Spill
    sd	s7, 136(sp)                     # 8-byte Folded Spill
    sd	s8, 128(sp)                     # 8-byte Folded Spill
    sd	s9, 120(sp)                     # 8-byte Folded Spill
    sd	s10, 112(sp)                    # 8-byte Folded Spill
    sd	s11, 104(sp)                    # 8-byte Folded Spill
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
    mv	s3, a7
    mv	s0, a6
    mv	s1, a5
    sd	a4, 88(sp)                      # 8-byte Folded Spill
    mv	s4, a3
    sd	a2, 72(sp)                      # 8-byte Folded Spill
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    sd	a1, 80(sp)                      # 8-byte Folded Spill
    mv	a0, a1
    call	asmx_is_identifier
    li	a1, 1
    beqz	a0, .LBB1_19
# %bb.1:                                # %next.57
    li	s5, 0
    lbu	a0, 9(s1)
    lbu	a1, 8(s1)
    lbu	a2, 10(s1)
    lbu	a3, 11(s1)
    slli	a0, a0, 8
    lbu	a4, 12(s1)
    lbu	a5, 13(s1)
    lbu	a6, 14(s1)
    sd	s1, 64(sp)                      # 8-byte Folded Spill
    lbu	a7, 15(s1)
    lbu	t0, 1(s0)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    or	a0, a0, a2
    or	a1, a1, a4
    slli	a1, a1, 32
    lui	a2, 2
    or	a0, a0, a1
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    add	s10, s3, a2
    addi	a2, a2, 8
    lui	a0, 3
    add	s2, s3, a2
    addi	s0, a0, 32
    add	s8, s3, s0
    srli	a2, s4, 8
    srli	a3, s4, 16
    srli	a4, s4, 24
    srli	a5, s4, 32
    srli	a6, s4, 40
    srli	a7, s4, 48
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(n64_extract_word)
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(n64_symbol_slot)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a1)
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    srli	s6, s4, 56
    zext.b	a0, t0
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	a7, 24(sp)                      # 8-byte Folded Spill
    sd	s8, 16(sp)                      # 8-byte Folded Spill
.LBB1_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    sb	s4, 0(s10)
    mv	s1, a2
    sb	a2, 1(s10)
    mv	s7, a3
    sb	a3, 2(s10)
    mv	s11, a4
    sb	a4, 3(s10)
    mv	s9, a5
    sb	a5, 4(s10)
    mv	s0, a6
    sb	a6, 5(s10)
    sb	a7, 6(s10)
    sb	s6, 7(s10)
    sb	zero, 4(s2)
    sb	zero, 5(s2)
    sb	zero, 6(s2)
    sb	zero, 7(s2)
    sb	s5, 0(s2)
    sb	zero, 1(s2)
    sb	zero, 2(s2)
    sb	zero, 3(s2)
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB1_4
# %bb.3:                                # %bb.parameter
                                        #   in Loop: Header=BB1_2 Depth=1
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(n64_named_operand)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    mv	a0, s8
    mv	a2, s10
    ld	a3, 72(sp)                      # 8-byte Folded Reload
    j	.LBB1_5
.LBB1_4:                                # %next.76
                                        #   in Loop: Header=BB1_2 Depth=1
    mv	a0, s3
    ld	a1, 0(sp)                       # 8-byte Folded Reload
    mv	a2, s10
    ld	a3, 72(sp)                      # 8-byte Folded Reload
    call	asmx_render
    mv	s3, a0
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(n64_raw_operand)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    mv	a0, s8
    mv	a2, s10
    li	a3, 0
.LBB1_5:                                # %bb.convert
                                        #   in Loop: Header=BB1_2 Depth=1
    call	asmx_render
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(n64_plain_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a0)
    ld	a0, 48(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB1_15
# %bb.6:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    li	a2, 8
    blt	a2, a0, .LBB1_10
# %bb.7:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    li	a2, 7
    beq	a0, a2, .LBB1_13
# %bb.8:                                # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    li	a2, 8
    bne	a0, a2, .LBB1_15
# %bb.9:                                # %bb.halves.i
                                        #   in Loop: Header=BB1_2 Depth=1
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(n64_reverse_halves)
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(n64_half)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
    j	.LBB1_14
.LBB1_10:                               # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    li	a2, 9
    beq	a0, a2, .LBB1_12
# %bb.11:                               # %next.6.i
                                        #   in Loop: Header=BB1_2 Depth=1
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    li	a2, 11
    bne	a0, a2, .LBB1_15
.LBB1_12:                               # %bb.words.i
                                        #   in Loop: Header=BB1_2 Depth=1
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(n64_reverse_words)
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(n64_word)
    ld	a0, %pcrel_lo(.Lpcrel_hi17)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    j	.LBB1_14
.LBB1_13:                               #   in Loop: Header=BB1_2 Depth=1
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(n64_reverse_bytes)
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(n64_byte)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
.LBB1_14:                               # %bb.reversed.i
                                        #   in Loop: Header=BB1_2 Depth=1
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 12(s2)
    sb	a6, 13(s2)
    sb	a7, 14(s2)
    sb	t0, 15(s2)
    sb	a1, 8(s2)
    sb	a2, 9(s2)
    sb	a3, 10(s2)
    sb	a4, 11(s2)
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(n64_reverse_word)
    srli	t0, a0, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    sb	a5, 20(s2)
    sb	a6, 21(s2)
    sb	a7, 22(s2)
    sb	t0, 23(s2)
    sb	a0, 16(s2)
    sb	a2, 17(s2)
    sb	a3, 18(s2)
    sb	a4, 19(s2)
.LBB1_15:                               # %n64_convert_word.exit
                                        #   in Loop: Header=BB1_2 Depth=1
    mv	a0, s3
    mv	a2, s10
    mv	a3, s8
    call	asmx_render
    mv	s3, a0
    sb	zero, 4(s10)
    sb	zero, 5(s10)
    sb	zero, 6(s10)
    sb	zero, 7(s10)
    sb	s5, 0(s10)
    sb	zero, 1(s10)
    sb	zero, 2(s10)
    sb	zero, 3(s10)
    addi	s8, s2, 24
    mv	a0, s8
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    mv	a2, s10
    ld	a3, 80(sp)                      # 8-byte Folded Reload
    call	asmx_render
    mv	a0, s8
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    ld	a2, 208(sp)
    call	asmx_write_register
    beqz	a0, .LBB1_18
# %bb.16:                               # %next.138
                                        #   in Loop: Header=BB1_2 Depth=1
    sb	s4, 0(s10)
    sb	s1, 1(s10)
    sb	s7, 2(s10)
    sb	s11, 3(s10)
    sb	s9, 4(s10)
    sb	s0, 5(s10)
    sd	s5, 96(sp)                      # 8-byte Folded Spill
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    sb	s5, 6(s10)
    sb	s6, 7(s10)
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(n64_store_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s3
    mv	a2, s10
    mv	a3, s8
    call	asmx_render
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    mv	a0, s3
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    call	fputs
    mv	a7, s5
    mv	a6, s0
    mv	a5, s9
    mv	a4, s11
    mv	a3, s7
    ld	a1, 96(sp)                      # 8-byte Folded Reload
    not	a1, a1
    sltiu	a2, a0, -1
    and	a1, a1, a2
    mv	a2, s1
    li	s5, 1
    ld	s8, 16(sp)                      # 8-byte Folded Reload
    bnez	a1, .LBB1_2
# %bb.17:                               # %common.ret.loopexit.split.loop.exit33
    addi	a0, a0, 1
    seqz	a1, a0
    j	.LBB1_19
.LBB1_18:
    li	a1, 1
.LBB1_19:                               # %common.ret
    mv	a0, a1
    ld	ra, 200(sp)                     # 8-byte Folded Reload
    ld	s0, 192(sp)                     # 8-byte Folded Reload
    ld	s1, 184(sp)                     # 8-byte Folded Reload
    ld	s2, 176(sp)                     # 8-byte Folded Reload
    ld	s3, 168(sp)                     # 8-byte Folded Reload
    ld	s4, 160(sp)                     # 8-byte Folded Reload
    ld	s5, 152(sp)                     # 8-byte Folded Reload
    ld	s6, 144(sp)                     # 8-byte Folded Reload
    ld	s7, 136(sp)                     # 8-byte Folded Reload
    ld	s8, 128(sp)                     # 8-byte Folded Reload
    ld	s9, 120(sp)                     # 8-byte Folded Reload
    ld	s10, 112(sp)                    # 8-byte Folded Reload
    ld	s11, 104(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 208
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	asmx_receive_n64_vector, .Lfunc_end1-asmx_receive_n64_vector
    .cfi_endproc
                                        # -- End function
    .globl	asmx_send_n64_vector            # -- Begin function asmx_send_n64_vector
    .p2align	1
    .type	asmx_send_n64_vector,@function
asmx_send_n64_vector:                   # @asmx_send_n64_vector
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -208
    .cfi_def_cfa_offset 208
    sd	ra, 200(sp)                     # 8-byte Folded Spill
    sd	s0, 192(sp)                     # 8-byte Folded Spill
    sd	s1, 184(sp)                     # 8-byte Folded Spill
    sd	s2, 176(sp)                     # 8-byte Folded Spill
    sd	s3, 168(sp)                     # 8-byte Folded Spill
    sd	s4, 160(sp)                     # 8-byte Folded Spill
    sd	s5, 152(sp)                     # 8-byte Folded Spill
    sd	s6, 144(sp)                     # 8-byte Folded Spill
    sd	s7, 136(sp)                     # 8-byte Folded Spill
    sd	s8, 128(sp)                     # 8-byte Folded Spill
    sd	s9, 120(sp)                     # 8-byte Folded Spill
    sd	s10, 112(sp)                    # 8-byte Folded Spill
    sd	s11, 104(sp)                    # 8-byte Folded Spill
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
    sd	a6, 96(sp)                      # 8-byte Folded Spill
    mv	s8, a5
    mv	s6, a4
    mv	s2, a3
    mv	s3, a2
    mv	s5, a0
    sd	a1, 88(sp)                      # 8-byte Folded Spill
    mv	a0, a1
    call	asmx_is_identifier
    beqz	a0, .LBB2_16
# %bb.1:                                # %next.180
    li	s9, 0
    lbu	a0, 8(s2)
    lbu	a1, 9(s2)
    lbu	a2, 10(s2)
    lbu	a3, 11(s2)
    lbu	a4, 12(s2)
    lbu	a5, 13(s2)
    lbu	a6, 14(s2)
    lbu	a7, 15(s2)
    lbu	t0, 1(s6)
    slli	a1, a1, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    lui	a0, 2
    add	s7, s8, a0
    addi	a0, a0, 8
    add	s0, s8, a0
    lui	a0, 3
    addi	s10, a0, 32
    add	s10, s10, s8
    srli	a0, s3, 8
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    srli	a0, s3, 16
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    srli	a0, s3, 24
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    srli	a0, s3, 32
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    srli	a0, s3, 40
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, s3, 48
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, s3, 56
    sd	a0, 24(sp)                      # 8-byte Folded Spill
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(n64_symbol_slot)
    ld	s11, %pcrel_lo(.Lpcrel_hi21)(a0)
    zext.b	a0, t0
    sd	a0, 16(sp)                      # 8-byte Folded Spill
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(n64_plain_word)
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(n64_reverse_bytes)
    ld	s4, %pcrel_lo(.Lpcrel_hi22)(a0)
    ld	a0, %pcrel_lo(.Lpcrel_hi23)(a1)
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    li	s6, 1
.LBB2_2:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    sb	zero, 4(s7)
    sb	zero, 5(s7)
    sb	zero, 6(s7)
    sb	zero, 7(s7)
    sb	s9, 0(s7)
    sb	zero, 1(s7)
    sb	zero, 2(s7)
    sb	zero, 3(s7)
    addi	s1, s0, 24
    mv	a0, s1
    mv	a1, s11
    mv	a2, s7
    ld	a3, 88(sp)                      # 8-byte Folded Reload
    call	asmx_render
    mv	a0, s1
    mv	a1, s10
    mv	a2, s2
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB2_16
# %bb.3:                                # %next.214
                                        #   in Loop: Header=BB2_2 Depth=1
    sb	s3, 0(s7)
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    sb	a0, 1(s7)
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    sb	a0, 2(s7)
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    sb	a0, 3(s7)
    ld	a0, 48(sp)                      # 8-byte Folded Reload
    sb	a0, 4(s7)
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    sb	a0, 5(s7)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    sb	a0, 6(s7)
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    sb	a0, 7(s7)
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	s9, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    mv	a1, s4
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB2_13
# %bb.4:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    li	a0, 8
    blt	a0, s5, .LBB2_8
# %bb.5:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    li	a0, 7
    beq	s5, a0, .LBB2_11
# %bb.6:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a1, s4
    li	a0, 8
    bne	s5, a0, .LBB2_13
# %bb.7:                                # %bb.halves.i
                                        #   in Loop: Header=BB2_2 Depth=1
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(n64_reverse_halves)
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(n64_half)
    ld	a0, %pcrel_lo(.Lpcrel_hi25)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    j	.LBB2_12
.LBB2_8:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    li	a0, 9
    beq	s5, a0, .LBB2_10
# %bb.9:                                # %next.6.i
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a1, s4
    li	a0, 11
    bne	s5, a0, .LBB2_13
.LBB2_10:                               # %bb.words.i
                                        #   in Loop: Header=BB2_2 Depth=1
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(n64_reverse_words)
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(n64_word)
    ld	a0, %pcrel_lo(.Lpcrel_hi27)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    j	.LBB2_12
.LBB2_11:                               #   in Loop: Header=BB2_2 Depth=1
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(n64_byte)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    ld	a0, 8(sp)                       # 8-byte Folded Reload
.LBB2_12:                               # %bb.reversed.i
                                        #   in Loop: Header=BB2_2 Depth=1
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
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(n64_reverse_word)
    srli	t0, a0, 56
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    sb	a5, 20(s0)
    sb	a6, 21(s0)
    sb	a7, 22(s0)
    sb	t0, 23(s0)
    sb	a0, 16(s0)
    sb	a2, 17(s0)
    sb	a3, 18(s0)
    sb	a4, 19(s0)
.LBB2_13:                               # %n64_convert_word.exit
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a0, s8
    mv	a2, s7
    mv	a3, s10
    call	asmx_render
    mv	a0, s8
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB2_16
# %bb.14:                               # %next.240
                                        #   in Loop: Header=BB2_2 Depth=1
    andi	a0, s6, 1
    li	s9, 1
    li	s6, 0
    bnez	a0, .LBB2_2
# %bb.15:                               # %next.246
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(n64_pack_words)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a0)
    mv	a0, s8
    mv	a2, s7
    li	a3, 0
    call	asmx_render
    mv	a0, s8
    ld	a1, 80(sp)                      # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    j	.LBB2_17
.LBB2_16:
    li	a0, 1
.LBB2_17:                               # %common.ret
    ld	ra, 200(sp)                     # 8-byte Folded Reload
    ld	s0, 192(sp)                     # 8-byte Folded Reload
    ld	s1, 184(sp)                     # 8-byte Folded Reload
    ld	s2, 176(sp)                     # 8-byte Folded Reload
    ld	s3, 168(sp)                     # 8-byte Folded Reload
    ld	s4, 160(sp)                     # 8-byte Folded Reload
    ld	s5, 152(sp)                     # 8-byte Folded Reload
    ld	s6, 144(sp)                     # 8-byte Folded Reload
    ld	s7, 136(sp)                     # 8-byte Folded Reload
    ld	s8, 128(sp)                     # 8-byte Folded Reload
    ld	s9, 120(sp)                     # 8-byte Folded Reload
    ld	s10, 112(sp)                    # 8-byte Folded Reload
    ld	s11, 104(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 208
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	asmx_send_n64_vector, .Lfunc_end2-asmx_send_n64_vector
    .cfi_endproc
                                        # -- End function
    .globl	asmx_n64_parameter              # -- Begin function asmx_n64_parameter
    .p2align	1
    .type	asmx_n64_parameter,@function
asmx_n64_parameter:                     # @asmx_n64_parameter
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
    mv	s0, a4
    mv	s2, a3
    mv	s5, a2
    mv	s3, a1
    mv	s1, a0
    lui	s4, 2
    add	s4, s4, a4
    beqz	a2, .LBB3_2
# %bb.1:                                # %next.275
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(n64_comma)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a0)
    mv	a0, s0
    mv	a2, s4
    li	a3, 0
    call	asmx_render
    j	.LBB3_3
.LBB3_2:
    mv	a0, s0
.LBB3_3:                                # %bb.padding
    lbu	a1, 2(s2)
    andi	a1, a1, 1
    beqz	a1, .LBB3_5
# %bb.4:                                # %next.290
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 4(s4)
    sb	a5, 5(s4)
    sb	a6, 6(s4)
    sb	a7, 7(s4)
    sb	s5, 0(s4)
    sb	a1, 1(s4)
    sb	a2, 2(s4)
    sb	a3, 3(s4)
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(n64_parameter_padding)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
    mv	a2, s4
    li	a3, 0
    call	asmx_render
.LBB3_5:                                # %bb.pair
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(n64_parameter_pair)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    mv	a2, s4
    mv	a3, s3
    call	asmx_render
    sb	zero, 2(s2)
    mv	a0, s0
    mv	a1, s1
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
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
.Lfunc_end3:
    .size	asmx_n64_parameter, .Lfunc_end3-asmx_n64_parameter
    .cfi_endproc
                                        # -- End function
    .globl	asmx_n64_argument               # -- Begin function asmx_n64_argument
    .p2align	1
    .type	asmx_n64_argument,@function
asmx_n64_argument:                      # @asmx_n64_argument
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
    mv	s0, a4
    mv	s2, a3
    mv	s4, a1
    mv	s1, a0
    lui	s3, 2
    add	s3, s3, a4
    beqz	a2, .LBB4_2
# %bb.1:                                # %next.333
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(n64_comma)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    mv	a0, s0
    mv	a2, s3
    li	a3, 0
    call	asmx_render
    j	.LBB4_3
.LBB4_2:
    mv	a0, s0
.LBB4_3:                                # %bb.padding
    lbu	a1, 2(s2)
    andi	a1, a1, 1
    beqz	a1, .LBB4_5
# %bb.4:                                # %next.348
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(n64_argument_padding)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
    mv	a2, s3
    li	a3, 0
    call	asmx_render
.LBB4_5:                                # %bb.pair
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 4(s3)
    sb	a5, 5(s3)
    sb	a6, 6(s3)
    sb	a7, 7(s3)
    sb	s4, 0(s3)
    sb	a1, 1(s3)
    sb	a2, 2(s3)
    sb	a3, 3(s3)
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(n64_argument_pair)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a1)
    mv	a2, s3
    li	a3, 0
    call	asmx_render
    sb	zero, 2(s2)
    mv	a0, s0
    mv	a1, s1
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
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
    .size	asmx_n64_argument, .Lfunc_end4-asmx_n64_argument
    .cfi_endproc
                                        # -- End function
    .type	n64_byte,@object                # @n64_byte
    .section	.rodata,"a",@progbits
    .globl	n64_byte
n64_byte:
    .asciz	"<8 x i8>"
    .size	n64_byte, 9

    .type	n64_half,@object                # @n64_half
    .globl	n64_half
n64_half:
    .asciz	"<4 x i16>"
    .size	n64_half, 10

    .type	n64_word,@object                # @n64_word
    .globl	n64_word
n64_word:
    .asciz	"<2 x i32>"
    .size	n64_word, 10

    .type	n64_reverse_bytes,@object       # @n64_reverse_bytes
    .globl	n64_reverse_bytes
n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_bytes, 67

    .type	n64_reverse_halves,@object      # @n64_reverse_halves
    .globl	n64_reverse_halves
n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_halves, 39

    .type	n64_reverse_words,@object       # @n64_reverse_words
    .globl	n64_reverse_words
n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	n64_reverse_words, 25

    .type	n64_plain_word,@object          # @n64_plain_word
    .globl	n64_plain_word
n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"
    .size	n64_plain_word, 32

    .type	n64_reverse_word,@object        # @n64_reverse_word
    .globl	n64_reverse_word
n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"
    .size	n64_reverse_word, 145

    .type	n64_symbol_slot,@object         # @n64_symbol_slot
    .globl	n64_symbol_slot
n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	n64_symbol_slot, 15

    .type	n64_extract_word,@object        # @n64_extract_word
    .globl	n64_extract_word
n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"
    .size	n64_extract_word, 50

    .type	n64_raw_operand,@object         # @n64_raw_operand
    .globl	n64_raw_operand
n64_raw_operand:
    .asciz	"%mraw.#0.#1"
    .size	n64_raw_operand, 12

    .type	n64_named_operand,@object       # @n64_named_operand
    .globl	n64_named_operand
n64_named_operand:
    .asciz	"#s.#1"
    .size	n64_named_operand, 6

    .type	n64_store_word,@object          # @n64_store_word
    .globl	n64_store_word
n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"
    .size	n64_store_word, 37

    .type	n64_pack_words,@object          # @n64_pack_words
    .globl	n64_pack_words
n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"
    .size	n64_pack_words, 142

    .type	n64_comma,@object               # @n64_comma
    .globl	n64_comma
n64_comma:
    .asciz	", "
    .size	n64_comma, 3

    .type	n64_parameter_padding,@object   # @n64_parameter_padding
    .globl	n64_parameter_padding
n64_parameter_padding:
    .asciz	"i64 %padding.#0, "
    .size	n64_parameter_padding, 18

    .type	n64_argument_padding,@object    # @n64_argument_padding
    .globl	n64_argument_padding
n64_argument_padding:
    .asciz	"i64 undef, "
    .size	n64_argument_padding, 12

    .type	n64_parameter_pair,@object      # @n64_parameter_pair
    .globl	n64_parameter_pair
n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"
    .size	n64_parameter_pair, 37

    .type	n64_argument_pair,@object       # @n64_argument_pair
    .globl	n64_argument_pair
n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"
    .size	n64_argument_pair, 45

    .section	".note.GNU-stack","",@progbits
