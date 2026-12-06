    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_hex_word                   # -- Begin function asmx_hex_word
    .p2align	1
    .type	asmx_hex_word,@function
asmx_hex_word:                          # @asmx_hex_word
# %bb.0:                                # %entry
    li	a4, 10
    lbu	a1, 0(a0)
    addi	a2, a1, -48
    bltu	a2, a4, .LBB0_3
# %bb.1:                                # %next.9
    ori	a2, a1, 32
    addi	a3, a2, -103
    li	a5, -6
    lui	a1, 16
    bltu	a3, a5, .LBB0_13
# %bb.2:                                # %next.17
    addi	a2, a2, -87
.LBB0_3:                                # %bb.combine
    lbu	a1, 1(a0)
    addi	a3, a1, -48
    bltu	a3, a4, .LBB0_6
# %bb.4:                                # %next.9.1
    ori	a3, a1, 32
    addi	a4, a3, -103
    li	a5, -6
    lui	a1, 16
    bltu	a4, a5, .LBB0_13
# %bb.5:                                # %next.17.1
    addi	a3, a3, -87
.LBB0_6:                                # %bb.combine.1
    lbu	a1, 2(a0)
    addi	a4, a1, -48
    li	a5, 10
    bltu	a4, a5, .LBB0_9
# %bb.7:                                # %next.9.2
    ori	a4, a1, 32
    addi	a6, a4, -103
    li	a7, -6
    lui	a1, 16
    bltu	a6, a7, .LBB0_13
# %bb.8:                                # %next.17.2
    addi	a4, a4, -87
.LBB0_9:                                # %bb.combine.2
    lbu	a1, 3(a0)
    addi	a0, a1, -48
    bltu	a0, a5, .LBB0_12
# %bb.10:                               # %next.9.3
    ori	a0, a1, 32
    addi	a5, a0, -103
    li	a6, -6
    lui	a1, 16
    bltu	a5, a6, .LBB0_13
# %bb.11:                               # %next.17.3
    addi	a0, a0, -87
.LBB0_12:                               # %bb.combine.3
    slli	a2, a2, 8
    slli	a3, a3, 4
    or	a2, a2, a3
    or	a2, a2, a4
    slli	a1, a2, 4
    or	a1, a1, a0
.LBB0_13:                               # %common.ret
    mv	a0, a1
    ret
.Lfunc_end0:
    .size	asmx_hex_word, .Lfunc_end0-asmx_hex_word
                                        # -- End function
    .globl	asmx_decode_string              # -- Begin function asmx_decode_string
    .p2align	1
    .type	asmx_decode_string,@function
asmx_decode_string:                     # @asmx_decode_string
# %bb.0:                                # %entry
    addi	sp, sp, -112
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
    lbu	a2, 0(a0)
    li	a3, 34
    bne	a2, a3, .LBB1_2
# %bb.1:                                # %bb.scan.preheader
    lbu	ra, 1(a0)
    li	a3, 32
    bgeu	ra, a3, .LBB1_4
.LBB1_2:                                # %bb.invalid
    li	a2, -1
.LBB1_3:                                # %common.ret
    mv	a0, a2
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
    addi	sp, sp, 112
    ret
.LBB1_4:                                # %next.51.lr.ph
    li	t6, 0
    li	a2, 0
    addi	a4, a0, 1
    addi	a5, a1, 1
    li	s11, 1
    li	a6, 92
    li	a7, 83
.Lpcrel_hi0:
    auipc	t0, %pcrel_hi(.LJTI1_0)
    addi	t0, t0, %pcrel_lo(.Lpcrel_hi0)
    lui	t2, 1048562
    li	t1, 10
    addi	t2, t2, 1024
    li	s1, -6
    li	s2, 128
    li	s3, 34
    li	s4, 205
    li	s5, 240
    li	s6, 224
    lui	s8, 8
    li	s7, 63
    addi	s8, s8, -32
    li	s9, 16
    li	s10, 864
.LBB1_5:                                # %next.51
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_19 Depth 2
                                        #     Child Loop BB1_67 Depth 2
    zext.b	s0, ra
    beq	s0, a6, .LBB1_9
# %bb.6:                                # %next.51
                                        #   in Loop: Header=BB1_5 Depth=1
    beq	s0, s3, .LBB1_69
# %bb.7:                                # %next.59
                                        #   in Loop: Header=BB1_5 Depth=1
    slli	t3, ra, 56
    bltz	t3, .LBB1_12
# %bb.8:                                #   in Loop: Header=BB1_5 Depth=1
    mv	s0, s11
    j	.LBB1_45
.LBB1_9:                                # %bb.escaped
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	s0, t6, 2
    add	s11, s0, a0
    lbu	ra, 0(s11)
    addi	t3, ra, -34
    bltu	a7, t3, .LBB1_2
# %bb.10:                               # %bb.escaped
                                        #   in Loop: Header=BB1_5 Depth=1
    slli	t3, t3, 2
    add	t3, t3, t0
    lw	t3, 0(t3)
    add	t3, t3, t0
    jr	t3
.LBB1_11:                               # %bb.escape_b
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 8
    j	.LBB1_45
.LBB1_12:                               # %bb.utf8
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	ra, ra, 11
    zext.b	t3, ra
    bltu	t3, s4, .LBB1_2
# %bb.13:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    li	t6, 1
    bltu	s0, s5, .LBB1_16
# %bb.14:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 7
    lui	t5, 16
    bltu	s0, s6, .LBB1_17
.LBB1_15:                               #   in Loop: Header=BB1_5 Depth=1
    sltiu	t3, s0, 240
    xori	t6, t3, 3
    j	.LBB1_18
.LBB1_16:                               #   in Loop: Header=BB1_5 Depth=1
    li	ra, 15
    slli	t5, t6, 11
    bgeu	s0, s6, .LBB1_15
.LBB1_17:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 31
    li	t5, 128
.LBB1_18:                               # %next.183
                                        #   in Loop: Header=BB1_5 Depth=1
    and	ra, ra, s0
    add	s0, t6, s11
    add	s11, s11, a4
.LBB1_19:                               # %bb.utf8_more
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	t3, 0(s11)
    addi	t3, t3, -128
    bltu	s7, t3, .LBB1_2
# %bb.20:                               # %next.208
                                        #   in Loop: Header=BB1_19 Depth=2
    mv	t4, ra
    slli	ra, ra, 6
    addi	t6, t6, -1
    or	ra, t3, ra
    addi	s11, s11, 1
    bnez	t6, .LBB1_19
# %bb.21:                               # %next.217
                                        #   in Loop: Header=BB1_5 Depth=1
    bltu	ra, t5, .LBB1_2
# %bb.22:                               # %next.217
                                        #   in Loop: Header=BB1_5 Depth=1
    srli	t3, ra, 16
    bltu	s9, t3, .LBB1_2
# %bb.23:                               # %next.217
                                        #   in Loop: Header=BB1_5 Depth=1
    and	t3, t4, s8
    beq	t3, s10, .LBB1_2
# %bb.24:                               # %bb.encode
                                        #   in Loop: Header=BB1_5 Depth=1
    bltu	ra, s2, .LBB1_45
.LBB1_25:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    srli	t3, ra, 16
    beqz	t3, .LBB1_64
.LBB1_26:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    li	t4, 240
    li	t5, 18
    srli	t3, ra, 11
    beqz	t3, .LBB1_65
    j	.LBB1_66
.LBB1_27:                               # %bb.escape_f
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 12
    j	.LBB1_45
.LBB1_28:                               # %bb.escape_u
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 1(s11)
    addi	s0, t3, -48
    bltu	s0, t1, .LBB1_31
# %bb.29:                               # %next.9.i
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.30:                               # %next.17.i
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	s0, t3, -87
.LBB1_31:                               # %bb.combine.i
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 2(s11)
    addi	t5, t3, -48
    bltu	t5, t1, .LBB1_34
# %bb.32:                               # %next.9.1.i
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.33:                               # %next.17.1.i
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	t5, t3, -87
.LBB1_34:                               # %bb.combine.1.i
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 3(s11)
    addi	ra, t3, -48
    bltu	ra, t1, .LBB1_37
# %bb.35:                               # %next.9.2.i
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.36:                               # %next.17.2.i
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	ra, t3, -87
.LBB1_37:                               # %bb.combine.2.i
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 4(s11)
    addi	t4, t3, -48
    bltu	t4, t1, .LBB1_40
# %bb.38:                               # %next.9.3.i
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.39:                               # %next.17.3.i
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	t4, t3, -87
.LBB1_40:                               # %asmx_hex_word.exit
                                        #   in Loop: Header=BB1_5 Depth=1
    slli	s0, s0, 8
    slli	t5, t5, 4
    or	t3, t5, s0
    or	t3, t3, ra
    slli	t3, t3, 4
    or	ra, t4, t3
    add	t3, ra, t2
    addi	s0, t3, 1024
    li	t3, 2047
    bgeu	t3, s0, .LBB1_47
# %bb.41:                               #   in Loop: Header=BB1_5 Depth=1
    addi	s0, t6, 6
    bgeu	ra, s2, .LBB1_25
    j	.LBB1_45
.LBB1_42:                               # %bb.escape_r
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 13
    j	.LBB1_45
.LBB1_43:                               # %bb.escape_n
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 10
    j	.LBB1_45
.LBB1_44:                               # %bb.escape_t
                                        #   in Loop: Header=BB1_5 Depth=1
    li	ra, 9
.LBB1_45:                               # %bb.emit_byte
                                        #   in Loop: Header=BB1_5 Depth=1
    add	t3, a2, a1
    addi	a2, a2, 1
    sb	ra, 0(t3)
.LBB1_46:                               # %bb.scan.backedge
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	s11, s0, 1
    add	t3, s11, a0
    lbu	ra, 0(t3)
    mv	t6, s0
    bgeu	ra, a3, .LBB1_5
    j	.LBB1_2
.LBB1_47:                               # %next.130
                                        #   in Loop: Header=BB1_5 Depth=1
    srli	t3, ra, 10
    li	t4, 54
    bltu	t4, t3, .LBB1_2
# %bb.48:                               # %next.134
                                        #   in Loop: Header=BB1_5 Depth=1
    add	s11, a0, t6
    lbu	t3, 7(s11)
    bne	t3, a6, .LBB1_2
# %bb.49:                               # %next.143
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 8(s11)
    li	t4, 117
    bne	t3, t4, .LBB1_2
# %bb.50:                               # %next.152
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 9(s11)
    addi	ra, t3, -48
    bltu	ra, t1, .LBB1_53
# %bb.51:                               # %next.9.i101
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.52:                               # %next.17.i104
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	ra, t3, -87
.LBB1_53:                               # %bb.combine.i106
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 10(s11)
    addi	t5, t3, -48
    bltu	t5, t1, .LBB1_56
# %bb.54:                               # %next.9.1.i115
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.55:                               # %next.17.1.i118
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	t5, t3, -87
.LBB1_56:                               # %bb.combine.1.i120
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 11(s11)
    addi	t4, t3, -48
    bltu	t4, t1, .LBB1_59
# %bb.57:                               # %next.9.2.i129
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, s1, .LBB1_2
# %bb.58:                               # %next.17.2.i132
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	t4, t3, -87
.LBB1_59:                               # %bb.combine.2.i134
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	t3, 12(s11)
    addi	s11, t3, -48
    bltu	s11, t1, .LBB1_62
# %bb.60:                               # %next.9.3.i145
                                        #   in Loop: Header=BB1_5 Depth=1
    ori	t3, t3, 32
    addi	s11, t3, -103
    bltu	s11, s1, .LBB1_2
# %bb.61:                               # %next.17.3.i148
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	s11, t3, -87
.LBB1_62:                               # %asmx_hex_word.exit155
                                        #   in Loop: Header=BB1_5 Depth=1
    slli	ra, ra, 8
    slli	t5, t5, 4
    or	t3, t5, ra
    or	t3, t3, t4
    slli	t3, t3, 4
    or	t3, s11, t3
    add	t3, t3, t2
    li	t4, 1023
    bltu	t4, t3, .LBB1_2
# %bb.63:                               # %bb.encode.thread
                                        #   in Loop: Header=BB1_5 Depth=1
    slli	s0, s0, 10
    add	t3, t3, s0
    addi	s0, t6, 12
    lui	ra, 16
    add	ra, ra, t3
    srli	t3, ra, 16
    bnez	t3, .LBB1_26
.LBB1_64:                               #   in Loop: Header=BB1_5 Depth=1
    li	t4, 224
    li	t5, 12
    srli	t3, ra, 11
    bnez	t3, .LBB1_66
.LBB1_65:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    li	t4, 192
    li	t5, 6
.LBB1_66:                               # %next.236
                                        #   in Loop: Header=BB1_5 Depth=1
    srl	t3, ra, t5
    or	t3, t3, t4
    add	t4, a2, a1
    addi	t5, t5, -6
    sb	t3, 0(t4)
    not	t4, a2
    add	a2, a2, a5
.LBB1_67:                               # %bb.emit_rest
                                        #   Parent Loop BB1_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    andi	t3, t5, 62
    addi	t5, t5, -6
    srl	t3, ra, t3
    andi	t3, t3, 63
    addi	t3, t3, 128
    sb	t3, 0(a2)
    addi	t4, t4, -1
    addi	a2, a2, 1
    bne	t5, s1, .LBB1_67
# %bb.68:                               # %bb.scan.backedge.loopexit
                                        #   in Loop: Header=BB1_5 Depth=1
    neg	a2, t4
    j	.LBB1_46
.LBB1_69:                               # %bb.finish
    add	a0, a0, t6
    lbu	a0, 2(a0)
    bnez	a0, .LBB1_2
    j	.LBB1_3
.Lfunc_end1:
    .size	asmx_decode_string, .Lfunc_end1-asmx_decode_string
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .word	.LBB1_45-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_45-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_45-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_11-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_27-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_43-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_42-.LJTI1_0
    .word	.LBB1_2-.LJTI1_0
    .word	.LBB1_44-.LJTI1_0
    .word	.LBB1_28-.LJTI1_0
                                        # -- End function
    .text
    .globl	asmx_is_data_name               # -- Begin function asmx_is_data_name
    .p2align	1
    .type	asmx_is_data_name,@function
asmx_is_data_name:                      # @asmx_is_data_name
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
    lbu	s1, 0(a0)
    mv	a0, s1
    call	asmx_character_classes
    addi	a1, s1, -46
    andi	a0, a0, 2
    seqz	a1, a1
    or	a0, a0, a1
    beqz	a0, .LBB2_5
# %bb.1:                                # %bb.scan.preheader
    addi	s1, s0, 1
.LBB2_2:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    lbu	s0, 0(s1)
    beqz	s0, .LBB2_4
# %bb.3:                                # %next.305
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a0, s0
    call	asmx_character_classes
    addi	a1, s0, -46
    andi	a0, a0, 3
    seqz	a1, a1
    or	a0, a0, a1
    addi	s1, s1, 1
    bnez	a0, .LBB2_2
    j	.LBB2_5
.LBB2_4:
    li	a0, 1
.LBB2_5:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	asmx_is_data_name, .Lfunc_end2-asmx_is_data_name
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
