    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_elf_word                   # -- Begin function asmx_elf_word
    .p2align	1
    .type	asmx_elf_word,@function
asmx_elf_word:                          # @asmx_elf_word
# %bb.0:                                # %entry
    mv	a4, a0
    snez	a5, a3
    addi	a3, a2, -1
    addi	a5, a5, -1
    add	a0, a0, a1
    and	a6, a5, a3
    add	a0, a0, a6
    lbu	a0, 0(a0)
    li	a7, 2
    bltu	a2, a7, .LBB0_3
# %bb.1:                                # %next.27.preheader
    add	a6, a6, a1
    ori	a1, a5, 1
    add	a2, a6, a4
    add	a2, a2, a1
.LBB0_2:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a2)
    slli	a0, a0, 8
    addi	a3, a3, -1
    or	a0, a0, a4
    add	a2, a2, a1
    bnez	a3, .LBB0_2
.LBB0_3:                                # %bb.result
    ret
.Lfunc_end0:
    .size	asmx_elf_word, .Lfunc_end0-asmx_elf_word
                                        # -- End function
    .globl	asmx_elf_header                 # -- Begin function asmx_elf_header
    .p2align	1
    .type	asmx_elf_header,@function
asmx_elf_header:                        # @asmx_elf_header
# %bb.0:                                # %entry
    li	a3, 52
    bgeu	a1, a3, .LBB1_2
# %bb.1:
    li	a0, 0
    ret
.LBB1_2:                                # %next.42
    addi	sp, sp, -32
    sd	s0, 24(sp)                      # 8-byte Folded Spill
    sd	s1, 16(sp)                      # 8-byte Folded Spill
    sd	s2, 8(sp)                       # 8-byte Folded Spill
    sd	s3, 0(sp)                       # 8-byte Folded Spill
    lbu	a3, 1(a0)
    lbu	a4, 0(a0)
    lbu	a5, 2(a0)
    lbu	a6, 3(a0)
    slli	a3, a3, 8
    or	a3, a3, a4
    slliw	a4, a5, 16
    slliw	a5, a6, 24
    or	a4, a4, a5
    slli	a3, a3, 48
    srli	a3, a3, 48
    lui	a5, 287940
    or	a3, a3, a4
    addi	a4, a5, 1407
    bne	a3, a4, .LBB1_17
# %bb.3:                                # %next.48
    lbu	a5, 5(a0)
    addi	a3, a5, -3
    zext.b	a3, a3
    li	a4, 254
    bltu	a3, a4, .LBB1_17
# %bb.4:                                # %next.58
    lbu	a4, 6(a0)
    li	a3, 1
    bne	a4, a3, .LBB1_17
# %bb.5:                                # %next.66
    zext.b	t1, a5
    addi	t1, t1, -2
    snez	t3, t1
    neg	a4, t3
    add	a6, a0, t3
    ori	t0, a4, 1
    lbu	a4, 16(a6)
    add	t2, a6, t0
    lbu	a7, 16(t2)
    slli	a4, a4, 8
    or	a4, a4, a7
    bne	a4, a3, .LBB1_17
# %bb.6:                                # %next.77
    lbu	a7, 4(a0)
    lbu	a3, 18(a6)
    lbu	a4, 18(t2)
    zext.b	t4, a7
    li	t5, 2
    beq	t4, t5, .LBB1_10
# %bb.7:                                # %next.77
    li	t5, 1
    bne	t4, t5, .LBB1_17
# %bb.8:                                # %next.92
    lbu	a6, 46(a6)
    lbu	t2, 46(t2)
    slli	a6, a6, 8
    or	t2, a6, t2
    li	a6, 40
    bne	t2, a6, .LBB1_17
# %bb.9:                                # %next.117
    seqz	t1, t1
    addi	t1, t1, -1
    andi	t1, t1, 3
    add	t1, t1, a0
    add	t2, t1, t0
    lbu	t4, 32(t1)
    lbu	t5, 32(t2)
    add	t2, t2, t0
    lbu	t6, 32(t2)
    add	t2, t2, t0
    lbu	t2, 32(t2)
    slli	t4, t4, 16
    slli	t5, t5, 8
    or	t4, t4, t5
    or	t4, t4, t6
    slli	t4, t4, 8
    addi	t6, t1, 36
    or	t5, t4, t2
    li	t1, 50
    li	t4, 48
    j	.LBB1_13
.LBB1_10:                               # %bb.elf64
    li	t4, 64
    bltu	a1, t4, .LBB1_17
# %bb.11:                               # %next.135
    lbu	a6, 58(a6)
    lbu	t2, 58(t2)
    slli	a6, a6, 8
    or	a6, a6, t2
    bne	a6, t4, .LBB1_17
# %bb.12:                               # %next.160
    seqz	a6, t1
    addi	a6, a6, -1
    andi	t1, a6, 7
    add	t1, t1, a0
    lbu	t2, 40(t1)
    add	t1, t1, t0
    lbu	t4, 40(t1)
    add	t1, t1, t0
    add	t5, t1, t0
    lbu	t1, 40(t1)
    lbu	t6, 40(t5)
    add	t5, t5, t0
    slli	t2, t2, 16
    lbu	s0, 40(t5)
    slli	t4, t4, 8
    or	t2, t2, t4
    add	t5, t5, t0
    or	t1, t2, t1
    lbu	t2, 40(t5)
    add	t5, t5, t0
    slli	t6, t6, 8
    or	t4, t6, s0
    lbu	t6, 40(t5)
    add	t5, t5, t0
    slli	t1, t1, 16
    or	t1, t1, t4
    lbu	t4, 40(t5)
    slli	t2, t2, 8
    slli	t1, t1, 16
    or	t2, t2, t6
    andi	a6, a6, 3
    or	t1, t1, t2
    add	a6, a6, a0
    slli	t1, t1, 8
    addi	t6, a6, 48
    or	t5, t1, t4
    li	a6, 64
    li	t1, 62
    li	t4, 60
.LBB1_13:                               # %bb.validate
    add	t1, t1, a0
    add	t2, t1, t3
    lbu	t1, 0(t2)
    add	t2, t2, t0
    lbu	t2, 0(t2)
    slli	s0, t1, 8
    or	s1, s0, t2
    li	s0, 0
    beqz	s1, .LBB1_20
# %bb.14:                               # %bb.validate
    add	a0, a0, t4
    add	a0, a0, t3
    lbu	t3, 0(a0)
    add	a0, a0, t0
    lbu	t4, 0(a0)
    slli	a0, t3, 8
    or	s2, a0, t4
    bgeu	s1, s2, .LBB1_20
# %bb.15:                               # %bb.validate
    mv	a0, s0
    bltu	a1, t5, .LBB1_18
# %bb.16:                               # %next.186
    mul	a0, a6, s2
    sub	a1, a1, t5
    bgeu	a1, a0, .LBB1_19
.LBB1_17:
    li	a0, 0
.LBB1_18:
    ld	s0, 24(sp)                      # 8-byte Folded Reload
    ld	s1, 16(sp)                      # 8-byte Folded Reload
    ld	s2, 8(sp)                       # 8-byte Folded Reload
    ld	s3, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
    ret
.LBB1_19:                               # %next.197
    add	a0, t6, t0
    lbu	a1, 0(t6)
    add	s0, a0, t0
    lbu	t6, 0(a0)
    add	a0, s0, t0
    lbu	t0, 0(s0)
    lbu	s0, 0(a0)
    sb	zero, 4(a2)
    sb	zero, 5(a2)
    sb	zero, 6(a2)
    sb	zero, 7(a2)
    sb	a7, 0(a2)
    sb	zero, 1(a2)
    sb	zero, 2(a2)
    sb	zero, 3(a2)
    sb	zero, 12(a2)
    sb	zero, 13(a2)
    sb	zero, 14(a2)
    sb	zero, 15(a2)
    sb	a5, 8(a2)
    sb	zero, 9(a2)
    sb	zero, 10(a2)
    sb	zero, 11(a2)
    li	a0, 1
    sb	zero, 20(a2)
    sb	zero, 21(a2)
    sb	zero, 22(a2)
    sb	zero, 23(a2)
    sb	a0, 16(a2)
    sb	zero, 17(a2)
    sb	zero, 18(a2)
    sb	zero, 19(a2)
    sb	zero, 28(a2)
    sb	zero, 29(a2)
    sb	zero, 30(a2)
    sb	zero, 31(a2)
    sb	a4, 24(a2)
    sb	a3, 25(a2)
    sb	zero, 26(a2)
    sb	zero, 27(a2)
    srli	a3, t5, 8
    srli	a4, t5, 16
    srli	a5, t5, 24
    srli	a7, t5, 32
    srli	s1, t5, 40
    srli	s2, t5, 48
    srli	s3, t5, 56
    sb	a7, 36(a2)
    sb	s1, 37(a2)
    sb	s2, 38(a2)
    sb	s3, 39(a2)
    sb	t5, 32(a2)
    sb	a3, 33(a2)
    sb	a4, 34(a2)
    sb	a5, 35(a2)
    sb	zero, 44(a2)
    sb	zero, 45(a2)
    sb	zero, 46(a2)
    sb	zero, 47(a2)
    sb	s0, 40(a2)
    sb	t0, 41(a2)
    sb	t6, 42(a2)
    sb	a1, 43(a2)
    sb	zero, 52(a2)
    sb	zero, 53(a2)
    sb	zero, 54(a2)
    sb	zero, 55(a2)
    sb	a6, 48(a2)
    sb	zero, 49(a2)
    sb	zero, 50(a2)
    sb	zero, 51(a2)
    sb	zero, 60(a2)
    sb	zero, 61(a2)
    sb	zero, 62(a2)
    sb	zero, 63(a2)
    sb	t4, 56(a2)
    sb	t3, 57(a2)
    sb	zero, 58(a2)
    sb	zero, 59(a2)
    sb	zero, 68(a2)
    sb	zero, 69(a2)
    sb	zero, 70(a2)
    sb	zero, 71(a2)
    sb	t2, 64(a2)
    sb	t1, 65(a2)
    sb	zero, 66(a2)
    sb	zero, 67(a2)
    j	.LBB1_18
.LBB1_20:
    mv	a0, s0
    j	.LBB1_18
.Lfunc_end1:
    .size	asmx_elf_header, .Lfunc_end1-asmx_elf_header
                                        # -- End function
    .globl	asmx_elf_section                # -- Begin function asmx_elf_section
    .p2align	1
    .type	asmx_elf_section,@function
asmx_elf_section:                       # @asmx_elf_section
# %bb.0:                                # %entry
    addi	sp, sp, -192
    sd	ra, 184(sp)                     # 8-byte Folded Spill
    sd	s0, 176(sp)                     # 8-byte Folded Spill
    sd	s1, 168(sp)                     # 8-byte Folded Spill
    sd	s2, 160(sp)                     # 8-byte Folded Spill
    sd	s3, 152(sp)                     # 8-byte Folded Spill
    sd	s4, 144(sp)                     # 8-byte Folded Spill
    sd	s5, 136(sp)                     # 8-byte Folded Spill
    sd	s6, 128(sp)                     # 8-byte Folded Spill
    sd	s7, 120(sp)                     # 8-byte Folded Spill
    sd	s8, 112(sp)                     # 8-byte Folded Spill
    sd	s9, 104(sp)                     # 8-byte Folded Spill
    sd	s10, 96(sp)                     # 8-byte Folded Spill
    sd	s11, 88(sp)                     # 8-byte Folded Spill
    lbu	t4, 57(a2)
    lbu	a5, 56(a2)
    lbu	a6, 61(a2)
    lbu	a7, 62(a2)
    lbu	t0, 63(a2)
    lbu	t1, 60(a2)
    lbu	t2, 58(a2)
    lbu	t3, 59(a2)
    slli	t4, t4, 8
    or	t4, t4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a5, a6, a5
    or	a6, a7, t4
    slli	a5, a5, 32
    or	a5, a5, a6
    bgeu	a3, a5, .LBB2_22
# %bb.1:                                # %next.238
    sd	a1, 0(sp)                       # 8-byte Folded Spill
    lbu	a1, 49(a2)
    lbu	a5, 50(a2)
    lbu	a6, 53(a2)
    lbu	a7, 48(a2)
    lbu	t0, 51(a2)
    lbu	t1, 52(a2)
    lbu	t2, 54(a2)
    lbu	t3, 55(a2)
    slli	a1, a1, 8
    slli	a5, a5, 16
    slli	a6, a6, 8
    or	a1, a1, a7
    slli	t0, t0, 24
    or	a6, a6, t1
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    lbu	t1, 33(a2)
    or	a5, t0, a5
    or	a6, a7, a6
    or	a1, a1, a5
    slli	a6, a6, 32
    lbu	a5, 32(a2)
    lbu	a7, 34(a2)
    lbu	t0, 35(a2)
    slli	t1, t1, 8
    lbu	t2, 36(a2)
    lbu	t3, 37(a2)
    lbu	t4, 38(a2)
    lbu	t5, 39(a2)
    or	a1, a6, a1
    or	a5, t1, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a6, t0, a7
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	a7, t3, t2
    or	t0, t5, t4
    or	a7, t0, a7
    lbu	t0, 9(a2)
    or	a5, a6, a5
    slli	a7, a7, 32
    or	t3, a7, a5
    mul	s1, a1, a3
    lbu	a1, 8(a2)
    lbu	a6, 10(a2)
    lbu	a7, 11(a2)
    slli	t0, t0, 8
    lbu	t1, 12(a2)
    lbu	t2, 13(a2)
    lbu	t4, 14(a2)
    lbu	t5, 15(a2)
    add	a5, a0, t3
    or	a1, t0, a1
    add	a3, s1, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    slli	t2, t2, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t0, t2, t1
    or	t1, t5, t4
    lbu	t2, 0(a2)
    lbu	t4, 1(a2)
    or	a6, a7, a6
    or	a7, t1, t0
    or	a1, a6, a1
    slli	a7, a7, 32
    or	a1, a7, a1
    lbu	a6, 2(a2)
    lbu	a7, 3(a2)
    slli	t4, t4, 8
    addi	a1, a1, -2
    or	t0, t4, t2
    lbu	t1, 4(a2)
    lbu	t2, 5(a2)
    lbu	t4, 6(a2)
    lbu	a2, 7(a2)
    slli	a6, a6, 16
    slli	a7, a7, 24
    seqz	a1, a1
    or	a6, a7, a6
    or	a6, a6, t0
    slli	t2, t2, 8
    slli	t4, t4, 16
    slli	a2, a2, 24
    or	a7, t2, t1
    or	a2, a2, t4
    or	a2, a2, a7
    addi	a1, a1, -1
    slli	a2, a2, 32
    andi	t2, a1, 3
    add	t2, t2, a3
    ori	ra, a1, 1
    or	a6, a2, a6
    add	t4, t2, ra
    add	t0, t4, ra
    li	a2, 2
    add	t1, t0, ra
    beq	a6, a2, .LBB2_3
# %bb.2:                                # %next.238
    li	a7, 4
    j	.LBB2_4
.LBB2_3:
    li	a7, 8
.LBB2_4:                                # %next.238
    lbu	a2, 0(t2)
    sd	a2, 48(sp)                      # 8-byte Folded Spill
    lbu	t5, 4(t2)
    lbu	a2, 0(t4)
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    lbu	t6, 4(t4)
    lbu	a2, 0(t0)
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    lbu	s0, 4(t0)
    addi	t0, a7, -1
    lbu	a2, 0(t1)
    sd	a2, 8(sp)                       # 8-byte Folded Spill
    lbu	a2, 4(t1)
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    and	t1, a1, t0
    add	a1, a3, t1
    add	t3, t3, ra
    lbu	s2, 8(a1)
    add	a2, t3, a0
    add	a2, a2, t1
    add	a2, a2, s1
    addi	t4, a2, 8
.LBB2_5:                                # %next.27.i99
                                        # =>This Inner Loop Header: Depth=1
    lbu	s9, 0(t4)
    mv	s5, s2
    slli	s6, s2, 8
    addi	t0, t0, -1
    or	s2, s6, s9
    add	t4, t4, ra
    bnez	t0, .LBB2_5
# %bb.6:                                # %asmx_elf_word.exit112
    add	t4, a7, a3
    add	a2, t4, t1
    lbu	t0, 8(a2)
    add	a2, t1, a7
    add	a2, a2, t3
    add	a0, a0, s1
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    add	a2, a2, a0
    addi	s4, a7, -1
    addi	s7, a2, 8
.LBB2_7:                                # %next.27.i123
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s7)
    mv	s2, t0
    slli	s3, t0, 8
    addi	s4, s4, -1
    or	t0, s3, a0
    add	s7, s7, ra
    bnez	s4, .LBB2_7
# %bb.8:                                # %asmx_elf_word.exit136
    add	t0, a7, a7
    add	a1, a1, t0
    lbu	s4, 8(a1)
    add	s11, t1, ra
    slli	s10, a7, 1
    add	s11, s11, a5
    add	a1, s1, s10
    add	a2, s11, a1
    addi	a1, a7, -1
    addi	a2, a2, 8
.LBB2_9:                                # %next.27.i147
                                        # =>This Inner Loop Header: Depth=1
    lbu	s8, 0(a2)
    mv	a5, s4
    slli	s7, s4, 8
    addi	a1, a1, -1
    or	s4, s7, s8
    add	a2, a2, ra
    bnez	a1, .LBB2_9
# %bb.10:                               # %asmx_elf_word.exit160
    sd	t3, 64(sp)                      # 8-byte Folded Spill
    add	t0, t0, t1
    sd	t4, 56(sp)                      # 8-byte Folded Spill
    add	t0, t0, t4
    lbu	a1, 8(t0)
    add	s1, s1, s11
    add	s10, s10, a7
    add	a2, s1, s10
    addi	s1, a7, -1
    addi	a2, a2, 8
.LBB2_11:                               # %next.27.i171
                                        # =>This Inner Loop Header: Depth=1
    lbu	s11, 0(a2)
    mv	t0, a1
    slli	s10, a1, 8
    addi	s1, s1, -1
    or	a1, s10, s11
    add	a2, a2, ra
    bnez	s1, .LBB2_11
# %bb.12:                               # %asmx_elf_word.exit184
    mv	t4, t6
    zext.b	a2, t6
    zext.b	s1, s0
    mv	t3, t5
    slli	t5, t5, 24
    slli	s1, s1, 8
    li	t6, 2
    or	t5, t5, s1
    sd	t5, 40(sp)                      # 8-byte Folded Spill
    slli	a2, a2, 16
    sd	a2, 32(sp)                      # 8-byte Folded Spill
    beq	a6, t6, .LBB2_14
# %bb.13:                               # %asmx_elf_word.exit184
    li	s1, 24
    j	.LBB2_15
.LBB2_14:
    li	s1, 40
.LBB2_15:                               # %asmx_elf_word.exit184
    ld	a2, 8(sp)                       # 8-byte Folded Reload
    sb	a2, 0(a4)
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    sb	a2, 1(a4)
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    sb	a2, 2(a4)
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    sb	a2, 3(a4)
    srli	a2, s6, 16
    sb	s9, 16(a4)
    srli	a6, s6, 32
    sb	s5, 17(a4)
    srli	t5, s6, 40
    sb	a6, 20(a4)
    srli	a6, s6, 48
    sb	t5, 21(a4)
    srli	t5, s6, 56
    sb	a6, 22(a4)
    sb	t5, 23(a4)
    srli	a6, s6, 24
    sb	a2, 18(a4)
    sb	a6, 19(a4)
    srli	a2, s3, 32
    sb	a0, 24(a4)
    srli	a0, s3, 40
    sb	a2, 28(a4)
    srli	a2, s3, 48
    sb	a0, 29(a4)
    srli	a0, s3, 56
    sb	a2, 30(a4)
    sb	s0, 9(a4)
    sb	t4, 10(a4)
    sb	t3, 11(a4)
    ld	s9, 80(sp)                      # 8-byte Folded Reload
    sb	s9, 8(a4)
    sb	zero, 4(a4)
    sb	zero, 5(a4)
    sb	zero, 6(a4)
    sb	zero, 7(a4)
    sb	zero, 12(a4)
    sb	zero, 13(a4)
    sb	zero, 14(a4)
    sb	zero, 15(a4)
    sb	a0, 31(a4)
    srli	a0, s3, 16
    srli	a2, s3, 24
    sb	s2, 25(a4)
    sb	a0, 26(a4)
    sb	a2, 27(a4)
    srli	a0, s7, 16
    srli	a2, s7, 32
    srli	a6, s7, 40
    sb	a2, 36(a4)
    srli	a2, s7, 48
    sb	a6, 37(a4)
    srli	a6, s7, 24
    srli	t5, s7, 56
    sb	a2, 38(a4)
    sb	t5, 39(a4)
    sb	s8, 32(a4)
    sb	a5, 33(a4)
    sb	a0, 34(a4)
    sb	a6, 35(a4)
    srli	a0, s10, 16
    srli	a2, s10, 24
    srli	a5, s10, 32
    srli	a6, s10, 40
    srli	t5, s10, 48
    srli	t6, s10, 56
    add	t2, t2, s1
    sb	a5, 44(a4)
    sb	a6, 45(a4)
    sb	t5, 46(a4)
    sb	t6, 47(a4)
    add	a5, t2, ra
    add	a6, a5, ra
    sb	s11, 40(a4)
    sb	t0, 41(a4)
    sb	a0, 42(a4)
    sb	a2, 43(a4)
    add	a2, a6, ra
    lbu	t6, 0(t2)
    lbu	a0, 4(t2)
    lbu	s0, 0(a5)
    lbu	a5, 4(a5)
    lbu	s2, 0(a6)
    lbu	a6, 4(a6)
    add	t0, s1, a3
    lbu	s3, 0(a2)
    lbu	t5, 4(a2)
    add	t0, t0, t1
    lbu	s7, 8(t0)
    add	s6, t1, s1
    ld	t3, 64(sp)                      # 8-byte Folded Reload
    add	t3, t3, s6
    ld	a2, 40(sp)                      # 8-byte Folded Reload
    ld	t0, 32(sp)                      # 8-byte Folded Reload
    or	s5, t0, a2
    ld	a2, 72(sp)                      # 8-byte Folded Reload
    add	a2, a2, t3
    addi	s8, a7, -1
    addi	a2, a2, 8
.LBB2_16:                               # %next.27.i241
                                        # =>This Inner Loop Header: Depth=1
    lbu	t2, 0(a2)
    mv	t0, s7
    slli	t3, s7, 8
    addi	s8, s8, -1
    or	s7, t3, t2
    add	a2, a2, ra
    bnez	s8, .LBB2_16
# %bb.17:                               # %asmx_elf_word.exit254
    ld	t4, 56(sp)                      # 8-byte Folded Reload
    add	t4, t4, s1
    add	t1, t1, t4
    lbu	t4, 8(t1)
    add	a2, a7, ra
    add	a2, a2, s6
    add	a2, a2, a3
    addi	s1, a7, -1
    addi	a2, a2, 8
.LBB2_18:                               # %next.27.i265
                                        # =>This Inner Loop Header: Depth=1
    lbu	a7, 0(a2)
    mv	a3, t4
    slli	t1, t4, 8
    addi	s1, s1, -1
    or	t4, t1, a7
    add	a2, a2, ra
    bnez	s1, .LBB2_18
# %bb.19:                               # %asmx_elf_word.exit278
    zext.b	a2, s9
    or	a2, s5, a2
    sb	zero, 52(a4)
    sb	zero, 53(a4)
    sb	zero, 54(a4)
    sb	zero, 55(a4)
    sb	s3, 48(a4)
    sb	s2, 49(a4)
    sb	s0, 50(a4)
    sb	t6, 51(a4)
    sb	zero, 60(a4)
    sb	zero, 61(a4)
    sb	zero, 62(a4)
    sb	zero, 63(a4)
    sb	t5, 56(a4)
    sb	a6, 57(a4)
    sb	a5, 58(a4)
    sb	a0, 59(a4)
    srli	a0, t3, 16
    srli	a5, t3, 24
    srli	a6, t3, 32
    srli	t4, t3, 40
    srli	t5, t3, 48
    srli	t3, t3, 56
    sb	a6, 68(a4)
    sb	t4, 69(a4)
    sb	t5, 70(a4)
    sb	t3, 71(a4)
    sb	t2, 64(a4)
    sb	t0, 65(a4)
    sb	a0, 66(a4)
    sb	a5, 67(a4)
    srli	a0, t1, 16
    srli	a5, t1, 24
    srli	a6, t1, 32
    srli	t0, t1, 40
    srli	t2, t1, 48
    srli	t1, t1, 56
    sb	a6, 76(a4)
    sb	t0, 77(a4)
    sb	t2, 78(a4)
    sb	t1, 79(a4)
    li	a6, 8
    sb	a7, 72(a4)
    sb	a3, 73(a4)
    sb	a0, 74(a4)
    sb	a5, 75(a4)
    li	a0, 1
    beq	a2, a6, .LBB2_23
# %bb.20:                               # %next.393
    ld	a2, 0(sp)                       # 8-byte Folded Reload
    bltu	a2, s4, .LBB2_22
# %bb.21:                               # %next.393
    sub	a2, a2, s4
    bgeu	a2, a1, .LBB2_23
.LBB2_22:                               # %bb.invalid
    li	a0, 0
.LBB2_23:                               # %common.ret
    ld	ra, 184(sp)                     # 8-byte Folded Reload
    ld	s0, 176(sp)                     # 8-byte Folded Reload
    ld	s1, 168(sp)                     # 8-byte Folded Reload
    ld	s2, 160(sp)                     # 8-byte Folded Reload
    ld	s3, 152(sp)                     # 8-byte Folded Reload
    ld	s4, 144(sp)                     # 8-byte Folded Reload
    ld	s5, 136(sp)                     # 8-byte Folded Reload
    ld	s6, 128(sp)                     # 8-byte Folded Reload
    ld	s7, 120(sp)                     # 8-byte Folded Reload
    ld	s8, 112(sp)                     # 8-byte Folded Reload
    ld	s9, 104(sp)                     # 8-byte Folded Reload
    ld	s10, 96(sp)                     # 8-byte Folded Reload
    ld	s11, 88(sp)                     # 8-byte Folded Reload
    addi	sp, sp, 192
    ret
.Lfunc_end2:
    .size	asmx_elf_section, .Lfunc_end2-asmx_elf_section
                                        # -- End function
    .globl	asmx_elf_string                 # -- Begin function asmx_elf_string
    .p2align	1
    .type	asmx_elf_string,@function
asmx_elf_string:                        # @asmx_elf_string
# %bb.0:                                # %entry
    bgeu	a2, a1, .LBB3_4
# %bb.1:                                # %next.417.preheader
    sub	a1, a1, a2
    add	a3, a2, a0
.LBB3_2:                                # %next.417
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a3)
    beqz	a4, .LBB3_5
# %bb.3:                                # %bb.scan
                                        #   in Loop: Header=BB3_2 Depth=1
    addi	a1, a1, -1
    addi	a3, a3, 1
    bnez	a1, .LBB3_2
.LBB3_4:
    li	a0, 0
    ret
.LBB3_5:                                # %bb.valid
    add	a0, a0, a2
    ret
.Lfunc_end3:
    .size	asmx_elf_string, .Lfunc_end3-asmx_elf_string
                                        # -- End function
    .globl	asmx_validate_native_elf        # -- Begin function asmx_validate_native_elf
    .p2align	1
    .type	asmx_validate_native_elf,@function
asmx_validate_native_elf:               # @asmx_validate_native_elf
# %bb.0:                                # %entry
    addi	sp, sp, -64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    mv	s0, a3
    addi	s5, a2, -1
    li	a3, 15
    bltu	a3, s5, .LBB4_9
# %bb.1:                                # %next.441
    mv	s4, a2
    mv	s1, a4
    mv	s3, a0
    mv	s2, a1
    mv	a2, s0
    call	asmx_elf_header
    beqz	a0, .LBB4_10
# %bb.2:                                # %next.450
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(native_elf_machine)
    lbu	a1, 25(s0)
    lbu	a2, 24(s0)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    slli	a3, s5, 1
    lbu	a4, 26(s0)
    lbu	a5, 27(s0)
    slli	a1, a1, 8
    add	a0, a0, a3
    or	a1, a1, a2
    lbu	a2, 0(a0)
    lbu	a0, 1(a0)
    lbu	a3, 28(s0)
    lbu	a6, 29(s0)
    lbu	a7, 30(s0)
    lbu	t0, 31(s0)
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a6, a3
    or	a3, t0, a7
    slli	a0, a0, 48
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a2, a2, 32
    srli	a0, a0, 48
    or	a1, a1, a2
    bne	a1, a0, .LBB4_9
# %bb.3:                                # %next.463
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(native_elf_layout)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
    slli	s5, s5, 2
    lbu	a1, 0(s0)
    lbu	a2, 1(s0)
    lbu	a3, 5(s0)
    lbu	a4, 4(s0)
    lbu	a5, 6(s0)
    lbu	a6, 7(s0)
    add	a0, a0, s5
    lbu	a7, 2(s0)
    lbu	t0, 3(s0)
    slli	a2, a2, 8
    slli	a3, a3, 8
    or	a1, a1, a2
    or	a3, a3, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
    lbu	a4, 0(a0)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, t0, a7
    or	a2, a2, a3
    or	a1, a1, a5
    slli	a2, a2, 32
    or	a1, a1, a2
    bne	a1, a4, .LBB4_9
# %bb.4:                                # %next.478
    lbu	a1, 13(s0)
    lbu	a2, 9(s0)
    lbu	a3, 8(s0)
    lbu	a4, 12(s0)
    lbu	a5, 14(s0)
    lbu	a6, 15(s0)
    lbu	a7, 10(s0)
    lbu	t0, 11(s0)
    slli	a2, a2, 8
    slli	a1, a1, 8
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a6, a5
    lbu	a4, 1(a0)
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, t0, a7
    or	a1, a1, a3
    or	a2, a2, a5
    slli	a1, a1, 32
    or	a1, a1, a2
    bne	a1, a4, .LBB4_9
# %bb.5:                                # %next.487
    lbu	a1, 41(s0)
    lbu	a2, 40(s0)
    lbu	a3, 42(s0)
    lbu	a4, 43(s0)
    lbu	a5, 45(s0)
    lbu	a6, 44(s0)
    lbu	a7, 46(s0)
    lbu	t0, 47(s0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a2, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
    lbu	a5, 2(a0)
    lbu	a6, 3(a0)
    or	a2, a2, a4
    or	a1, a1, a3
    slli	a0, a2, 32
    or	a0, a0, a1
    and	a5, a5, a0
    bne	a5, a6, .LBB4_9
# %bb.6:                                # %next.501
    andi	a1, s4, 30
    lui	a2, 15
    and	a0, a0, a2
    lui	a2, 1
    addi	a1, a1, -14
    xor	a0, a0, a2
    seqz	a1, a1
    snez	a0, a0
    and	a0, a0, a1
    bnez	a0, .LBB4_9
# %bb.7:                                # %bb.section_names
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
    or	a3, a2, a0
    mv	a0, s3
    mv	a1, s2
    mv	a2, s0
    mv	a4, s1
    call	asmx_elf_section
    beqz	a0, .LBB4_10
# %bb.8:                                # %next.530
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
    addi	a0, a0, -3
    seqz	a0, a0
    j	.LBB4_10
.LBB4_9:
    li	a0, 0
.LBB4_10:                               # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 64
    ret
.Lfunc_end4:
    .size	asmx_validate_native_elf, .Lfunc_end4-asmx_validate_native_elf
                                        # -- End function
    .type	native_elf_machine,@object      # @native_elf_machine
    .section	.rodata,"a",@progbits
    .globl	native_elf_machine
native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"
    .size	native_elf_machine, 32

    .type	native_elf_layout,@object       # @native_elf_layout
    .globl	native_elf_layout
native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"
    .size	native_elf_layout, 64

    .section	".note.GNU-stack","",@progbits
