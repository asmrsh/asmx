    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_scan_line                  # -- Begin function asmx_scan_line
    .p2align	1
    .type	asmx_scan_line,@function
asmx_scan_line:                         # @asmx_scan_line
# %bb.0:                                # %entry
    li	a4, 0
    tail	asmx_scan_mode
.Lfunc_end0:
    .size	asmx_scan_line, .Lfunc_end0-asmx_scan_line
                                        # -- End function
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function asmx_scan_mode
.LCPI1_0:
    .quad	11258999068688403               # 0x28000000040013
    .text
    .globl	asmx_scan_mode
    .p2align	1
    .type	asmx_scan_mode,@function
asmx_scan_mode:                         # @asmx_scan_mode
# %bb.0:                                # %entry
    mv	a5, a0
    lui	a0, 1
    addi	a6, a0, -96
    li	a0, -1
    bltu	a6, a1, .LBB1_43
# %bb.1:                                # %bb.scan.preheader
    beqz	a1, .LBB1_42
# %bb.2:                                # %next.29.lr.ph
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
    li	a7, 0
    li	a6, 0
    li	s4, 0
    li	s7, 0
    li	s3, 0
    li	s5, 0
    neg	t0, a1
    li	t1, 1
    li	t2, 34
    li	t3, 35
    li	t4, 95
    li	t5, 84
    li	t6, 53
    li	s0, 47
    li	s1, 92
    li	s2, 1
    j	.LBB1_5
.LBB1_3:                                # %bb.string_open
                                        #   in Loop: Header=BB1_5 Depth=1
    li	s8, 0
    add	s4, a7, a2
    addi	a7, a7, 1
    sb	s6, 0(s4)
    li	s7, 1
    li	s4, 1
.LBB1_4:                                # %bb.advance
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	s2, s2, 1
    add	s6, t0, s2
    addi	a5, a5, 1
    beq	s6, t1, .LBB1_44
.LBB1_5:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    lbu	s6, 0(a5)
    beqz	s6, .LBB1_48
# %bb.6:                                # %next.34
                                        #   in Loop: Header=BB1_5 Depth=1
    beqz	s7, .LBB1_10
# %bb.7:                                # %bb.string_byte
                                        #   in Loop: Header=BB1_5 Depth=1
    add	s7, a7, a2
    sb	s6, 0(s7)
    addi	s9, a7, 1
    li	s7, 1
    beqz	s3, .LBB1_19
.LBB1_8:                                #   in Loop: Header=BB1_5 Depth=1
    li	s3, 0
    li	s8, 0
.LBB1_9:                                # %bb.advance
                                        #   in Loop: Header=BB1_5 Depth=1
    mv	a7, s9
    j	.LBB1_4
.LBB1_10:                               # %next.36
                                        #   in Loop: Header=BB1_5 Depth=1
    beqz	a4, .LBB1_22
# %bb.11:                               # %bb.slash_comment
                                        #   in Loop: Header=BB1_5 Depth=1
    xori	s7, a4, 3
    xori	s8, s6, 33
    or	s7, s7, s8
    beqz	s7, .LBB1_45
# %bb.12:                               # %bb.slash_comment
                                        #   in Loop: Header=BB1_5 Depth=1
    xori	s7, a4, 2
    xori	s8, s6, 64
    or	s7, s7, s8
    seqz	s7, s7
    bnez	s7, .LBB1_45
# %bb.13:                               # %next.60
                                        #   in Loop: Header=BB1_5 Depth=1
    beq	s6, t2, .LBB1_31
# %bb.14:                               # %next.60
                                        #   in Loop: Header=BB1_5 Depth=1
    bne	s6, s0, .LBB1_24
# %bb.15:                               # %next.64
                                        #   in Loop: Header=BB1_5 Depth=1
    bgeu	s2, a1, .LBB1_17
# %bb.16:                               # %next.71
                                        #   in Loop: Header=BB1_5 Depth=1
    lbu	s5, 1(a5)
    beq	s5, s0, .LBB1_45
.LBB1_17:                               #   in Loop: Header=BB1_5 Depth=1
    li	s5, 0
.LBB1_18:                               # %next.125
                                        #   in Loop: Header=BB1_5 Depth=1
    bnez	s4, .LBB1_35
    j	.LBB1_33
.LBB1_19:                               # %next.178
                                        #   in Loop: Header=BB1_5 Depth=1
    beq	s6, s1, .LBB1_38
# %bb.20:                               # %next.178
                                        #   in Loop: Header=BB1_5 Depth=1
    bne	s6, t2, .LBB1_8
# %bb.21:                               # %next.186
                                        #   in Loop: Header=BB1_5 Depth=1
    li	s3, 0
    li	s7, 0
    li	s4, 0
    add	s9, s9, a2
    sb	zero, 0(s9)
    addi	a7, a7, 2
    j	.LBB1_37
.LBB1_22:                               # %next.38
                                        #   in Loop: Header=BB1_5 Depth=1
    beq	s6, t2, .LBB1_31
# %bb.23:                               # %next.38
                                        #   in Loop: Header=BB1_5 Depth=1
    beq	s6, t3, .LBB1_45
.LBB1_24:                               # %next.84
                                        #   in Loop: Header=BB1_5 Depth=1
    addi	s7, s6, -40
    addi	s5, s6, -41
    seqz	s8, s7
    seqz	s5, s5
    addi	s9, s6, -44
    seqz	s9, s9
    addi	s10, s6, -58
    addi	s11, s6, -91
    addi	ra, s6, -93
    seqz	s11, s11
    seqz	ra, ra
    or	s8, s8, s11
    or	s5, s5, ra
    seqz	s10, s10
    or	s5, s5, s8
    or	s9, s10, s9
    addi	s8, s6, -9
    or	s5, s9, s5
    bltu	t5, s8, .LBB1_18
# %bb.25:                               # %next.84
                                        #   in Loop: Header=BB1_5 Depth=1
.Lpcrel_hi0:
    auipc	s9, %pcrel_hi(.LJTI1_0)
    slli	s8, s8, 2
    addi	s9, s9, %pcrel_lo(.Lpcrel_hi0)
    add	s8, s8, s9
    lw	s8, 0(s8)
    add	s8, s8, s9
    jr	s8
.LBB1_26:                               # %bb.delimiter
                                        #   in Loop: Header=BB1_5 Depth=1
    beqz	s4, .LBB1_28
# %bb.27:                               # %next.193
                                        #   in Loop: Header=BB1_5 Depth=1
    add	s4, a7, a2
    addi	a7, a7, 1
    sb	zero, 0(s4)
.LBB1_28:                               # %bb.delimiter_ready
                                        #   in Loop: Header=BB1_5 Depth=1
    li	s8, 1
    bltu	t6, s7, .LBB1_41
# %bb.29:                               # %bb.delimiter_ready
                                        #   in Loop: Header=BB1_5 Depth=1
.Lpcrel_hi1:
    auipc	s4, %pcrel_hi(.LCPI1_0)
    ld	s4, %pcrel_lo(.Lpcrel_hi1)(s4)
    srl	s4, s4, s7
    andi	s4, s4, 1
    beqz	s4, .LBB1_40
# %bb.30:                               #   in Loop: Header=BB1_5 Depth=1
    li	s4, 0
    li	s5, 1
    j	.LBB1_33
.LBB1_31:                               # %bb.string_start
                                        #   in Loop: Header=BB1_5 Depth=1
    bnez	s4, .LBB1_48
# %bb.32:                               #   in Loop: Header=BB1_5 Depth=1
    li	s4, 1
.LBB1_33:                               # %bb.start_token
                                        #   in Loop: Header=BB1_5 Depth=1
    bltu	t4, a6, .LBB1_48
# %bb.34:                               # %next.131
                                        #   in Loop: Header=BB1_5 Depth=1
    slli	s7, a6, 1
    add	s7, s7, a3
    srli	s8, a7, 8
    sb	a7, 0(s7)
    sb	s8, 1(s7)
    addi	a6, a6, 1
    bnez	s4, .LBB1_3
.LBB1_35:                               #   in Loop: Header=BB1_5 Depth=1
    mv	s8, a7
    add	a7, a7, a2
    sb	s6, 0(a7)
    addi	a7, s8, 1
    li	s7, 0
    beqz	s5, .LBB1_39
# %bb.36:                               # %next.157
                                        #   in Loop: Header=BB1_5 Depth=1
    li	s4, 0
    add	s5, a7, a2
    addi	a7, s8, 2
    sb	zero, 0(s5)
    li	s5, 1
.LBB1_37:                               # %bb.advance
                                        #   in Loop: Header=BB1_5 Depth=1
    li	s8, 1
    j	.LBB1_4
.LBB1_38:                               # %bb.string_escape
                                        #   in Loop: Header=BB1_5 Depth=1
    li	s8, 0
    li	s3, 1
    li	s7, 1
    j	.LBB1_9
.LBB1_39:                               #   in Loop: Header=BB1_5 Depth=1
    li	s8, 1
    li	s4, 1
    j	.LBB1_4
.LBB1_40:                               #   in Loop: Header=BB1_5 Depth=1
    li	s5, 0
    li	s7, 0
    j	.LBB1_4
.LBB1_41:                               #   in Loop: Header=BB1_5 Depth=1
    li	s5, 0
    li	s7, 0
    li	s4, 0
    j	.LBB1_4
.LBB1_42:
    li	a0, 0
.LBB1_43:                               # %common.ret
    ret
.LBB1_44:                               # %bb.finish
    beqz	s8, .LBB1_48
.LBB1_45:                               # %next.204
    beqz	s4, .LBB1_47
# %bb.46:                               # %next.206
    add	a2, a2, a7
    sb	zero, 0(a2)
.LBB1_47:
    mv	a0, a6
.LBB1_48:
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
.Lfunc_end1:
    .size	asmx_scan_mode, .Lfunc_end1-asmx_scan_mode
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
    .word	.LBB1_18-.LJTI1_0
    .word	.LBB1_26-.LJTI1_0
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
