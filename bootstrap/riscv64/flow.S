    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_graph_facts                # -- Begin function asmx_graph_facts
    .p2align	1
    .type	asmx_graph_facts,@function
asmx_graph_facts:                       # @asmx_graph_facts
# %bb.0:                                # %entry
    beqz	a1, .LBB0_3
# %bb.1:                                # %next.3.preheader
    li	a2, 1
.LBB0_2:                                # %next.3
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 9(a1)
    lbu	a4, 10(a1)
    lbu	a5, 11(a1)
    lbu	a6, 8(a1)
    lbu	a7, 13(a1)
    lbu	t0, 14(a1)
    lbu	t1, 15(a1)
    lbu	t2, 12(a1)
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    or	a4, a4, a5
    or	a5, a7, a6
    or	a3, a3, a4
    slli	a5, a5, 32
    or	a3, a3, a5
    srli	a4, a3, 3
    andi	a4, a4, -8
    add	a4, a4, a0
    lbu	a5, 1(a4)
    lbu	a6, 0(a4)
    lbu	a7, 2(a4)
    lbu	t0, 3(a4)
    lbu	t1, 4(a4)
    lbu	t2, 5(a4)
    lbu	t3, 6(a4)
    lbu	t4, 7(a4)
    slli	a5, a5, 8
    or	a5, a5, a6
    sll	a3, a2, a3
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a6, t0, a7
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	a7, t2, t1
    or	t0, t4, t3
    or	a5, a6, a5
    or	a6, t0, a7
    slli	a6, a6, 32
    or	a3, a3, a5
    or	a3, a3, a6
    srli	a5, a3, 16
    srli	a6, a3, 32
    srli	a7, a3, 8
    srli	t0, a3, 24
    srli	t1, a3, 40
    srli	t2, a3, 56
    srli	t3, a3, 48
    sb	a6, 4(a4)
    sb	t1, 5(a4)
    sb	t3, 6(a4)
    sb	t2, 7(a4)
    sb	a3, 0(a4)
    sb	a7, 1(a4)
    sb	a5, 2(a4)
    sb	t0, 3(a4)
    lbu	a3, 1(a1)
    lbu	a4, 0(a1)
    lbu	a5, 2(a1)
    lbu	a6, 3(a1)
    lbu	a7, 5(a1)
    lbu	t0, 6(a1)
    lbu	t1, 7(a1)
    lbu	a1, 4(a1)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a1, a7, a1
    or	a4, t1, t0
    or	a5, a6, a5
    or	a1, a1, a4
    or	a3, a3, a5
    slli	a1, a1, 32
    or	a1, a1, a3
    bnez	a1, .LBB0_2
.LBB0_3:                                # %bb.done
    li	a0, 0
    ret
.Lfunc_end0:
    .size	asmx_graph_facts, .Lfunc_end0-asmx_graph_facts
                                        # -- End function
    .globl	asmx_graph_effects              # -- Begin function asmx_graph_effects
    .p2align	1
    .type	asmx_graph_effects,@function
asmx_graph_effects:                     # @asmx_graph_effects
# %bb.0:                                # %entry
    beqz	a2, .LBB1_10
# %bb.1:                                # %next.31.preheader
    addi	sp, sp, -32
    sd	s0, 24(sp)                      # 8-byte Folded Spill
    sd	s1, 16(sp)                      # 8-byte Folded Spill
    sd	s2, 8(sp)                       # 8-byte Folded Spill
    li	a3, 1
    j	.LBB1_4
.LBB1_2:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    or	a5, a6, a7
    srli	a6, a5, 8
    srli	a7, a5, 16
    srli	t0, a5, 24
    srli	t1, a5, 32
    srli	t2, a5, 40
    srli	t3, a5, 48
    srli	t4, a5, 56
    sb	t1, 4(a4)
    sb	t2, 5(a4)
    sb	t3, 6(a4)
    sb	t4, 7(a4)
    sb	a5, 0(a4)
    sb	a6, 1(a4)
    sb	a7, 2(a4)
    sb	t0, 3(a4)
.LBB1_3:                                # %bb.advance
                                        #   in Loop: Header=BB1_4 Depth=1
    lbu	a4, 1(a2)
    lbu	a5, 0(a2)
    lbu	a6, 5(a2)
    lbu	a7, 6(a2)
    lbu	t0, 7(a2)
    lbu	t1, 4(a2)
    lbu	t2, 2(a2)
    lbu	a2, 3(a2)
    slli	a4, a4, 8
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a5, a6, t1
    or	a6, t0, a7
    slli	t2, t2, 16
    slli	a2, a2, 24
    or	a2, a2, t2
    or	a5, a6, a5
    or	a2, a2, a4
    slli	a5, a5, 32
    or	a2, a2, a5
    beqz	a2, .LBB1_9
.LBB1_4:                                # %next.31
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 9(a2)
    lbu	a5, 10(a2)
    lbu	a6, 11(a2)
    lbu	a7, 8(a2)
    lbu	t0, 13(a2)
    lbu	t1, 14(a2)
    lbu	t2, 15(a2)
    lbu	t3, 12(a2)
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a4, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    or	a5, a6, a5
    or	a6, t0, a7
    or	a4, a4, a5
    slli	a6, a6, 32
    or	a6, a6, a4
    srli	a4, a6, 3
    andi	a5, a4, -8
    add	a4, a5, a0
    lbu	a7, 1(a4)
    lbu	t0, 2(a4)
    lbu	t1, 3(a4)
    lbu	t2, 0(a4)
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	t3, 4(a4)
    lbu	t4, 5(a4)
    lbu	t5, 6(a4)
    lbu	t6, 7(a4)
    or	a7, a7, t2
    or	t0, t1, t0
    or	a7, t0, a7
    add	a5, a5, a1
    slli	t4, t4, 8
    lbu	t0, 1(a5)
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t1, t4, t3
    or	t2, t6, t5
    lbu	t3, 0(a5)
    lbu	t4, 2(a5)
    lbu	t5, 3(a5)
    slli	t0, t0, 8
    lbu	t6, 4(a5)
    lbu	s0, 5(a5)
    lbu	s1, 6(a5)
    lbu	s2, 7(a5)
    or	t1, t2, t1
    or	t0, t0, t3
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t5, t4
    slli	s0, s0, 8
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	t3, s0, t6
    or	t4, s2, s1
    or	t3, t4, t3
    slli	t1, t1, 32
    or	t0, t2, t0
    slli	t3, t3, 32
    or	a7, t1, a7
    or	t0, t3, t0
    sll	a6, a3, a6
    or	t1, t0, a7
    and	t1, t1, a6
    bnez	t1, .LBB1_3
# %bb.5:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    lbu	t1, 17(a2)
    lbu	t2, 16(a2)
    lbu	t3, 21(a2)
    lbu	t4, 22(a2)
    lbu	t5, 23(a2)
    lbu	t6, 20(a2)
    lbu	s0, 18(a2)
    lbu	s1, 19(a2)
    slli	t1, t1, 8
    or	t1, t1, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    slli	s0, s0, 16
    slli	s1, s1, 24
    or	s0, s0, s1
    or	t2, t3, t2
    or	t1, s0, t1
    slli	t2, t2, 32
    or	t1, t2, t1
    beqz	t1, .LBB1_7
# %bb.6:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    mv	a7, t0
.LBB1_7:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    beqz	t1, .LBB1_2
# %bb.8:                                # %next.55
                                        #   in Loop: Header=BB1_4 Depth=1
    mv	a4, a5
    j	.LBB1_2
.LBB1_9:
    ld	s0, 24(sp)                      # 8-byte Folded Reload
    ld	s1, 16(sp)                      # 8-byte Folded Reload
    ld	s2, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 32
.LBB1_10:                               # %bb.done
    li	a0, 0
    ret
.Lfunc_end1:
    .size	asmx_graph_effects, .Lfunc_end1-asmx_graph_effects
                                        # -- End function
    .globl	asmx_graph_validate             # -- Begin function asmx_graph_validate
    .p2align	1
    .type	asmx_graph_validate,@function
asmx_graph_validate:                    # @asmx_graph_validate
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
    slli	a4, a2, 3
    slli	a5, a2, 5
    beqz	a1, .LBB2_14
# %bb.1:                                # %next.87.lr.ph
    li	a7, -57
    add	a6, a4, a3
    srli	a7, a7, 3
    li	t0, 1
    mv	t1, a1
    j	.LBB2_3
.LBB2_2:                                # %asmx_graph_facts.exit
                                        #   in Loop: Header=BB2_3 Depth=1
    lbu	t2, 1(t1)
    lbu	t3, 0(t1)
    lbu	t4, 5(t1)
    lbu	t5, 6(t1)
    lbu	t6, 7(t1)
    lbu	s0, 4(t1)
    lbu	s1, 2(t1)
    lbu	t1, 3(t1)
    slli	t2, t2, 8
    or	t2, t2, t3
    slli	t4, t4, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t3, t4, s0
    or	t4, t6, t5
    slli	s1, s1, 16
    slli	t1, t1, 24
    or	t1, t1, s1
    or	t3, t4, t3
    or	t1, t1, t2
    slli	t3, t3, 32
    or	t1, t3, t1
    beqz	t1, .LBB2_14
.LBB2_3:                                # %next.87
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_7 Depth 2
                                        #     Child Loop BB2_13 Depth 2
    lbu	t2, 9(t1)
    lbu	t3, 10(t1)
    lbu	t4, 8(t1)
    lbu	t5, 11(t1)
    lbu	t6, 12(t1)
    lbu	s0, 13(t1)
    lbu	s1, 14(t1)
    lbu	s2, 15(t1)
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t5, t5, 24
    or	t2, t2, t4
    or	t3, t5, t3
    slli	s0, s0, 8
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	t4, s0, t6
    or	t5, s2, s1
    or	t2, t3, t2
    or	t3, t5, t4
    lbu	t4, 24(t1)
    lbu	t5, 25(t1)
    slli	t3, t3, 32
    lbu	t6, 28(t1)
    lbu	s0, 29(t1)
    lbu	s1, 30(t1)
    lbu	s2, 31(t1)
    lbu	s3, 26(t1)
    lbu	s4, 27(t1)
    slli	t5, t5, 8
    or	t2, t3, t2
    or	t3, t5, t4
    mul	t2, t2, a5
    slli	s0, s0, 8
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	t4, s0, t6
    or	t5, s2, s1
    slli	s3, s3, 16
    slli	s4, s4, 24
    or	t6, s4, s3
    or	t4, t5, t4
    or	t5, t6, t3
    slli	t4, t4, 32
    add	t3, a6, t2
    or	t5, t4, t5
    add	t2, t3, a4
    beqz	t5, .LBB2_12
# %bb.4:                                # %next.31.i.preheader
                                        #   in Loop: Header=BB2_3 Depth=1
    add	t4, t2, a4
    j	.LBB2_7
.LBB2_5:                                # %next.55.i
                                        #   in Loop: Header=BB2_7 Depth=2
    or	s0, s2, s1
    srli	s1, s0, 8
    srli	s2, s0, 16
    srli	s3, s0, 24
    srli	s4, s0, 32
    srli	s5, s0, 40
    srli	s6, s0, 48
    srli	s7, s0, 56
    sb	s4, 4(t6)
    sb	s5, 5(t6)
    sb	s6, 6(t6)
    sb	s7, 7(t6)
    sb	s0, 0(t6)
    sb	s1, 1(t6)
    sb	s2, 2(t6)
    sb	s3, 3(t6)
.LBB2_6:                                # %bb.advance.i
                                        #   in Loop: Header=BB2_7 Depth=2
    lbu	t6, 1(t5)
    lbu	s0, 0(t5)
    lbu	s1, 5(t5)
    lbu	s2, 6(t5)
    lbu	s3, 7(t5)
    lbu	s4, 4(t5)
    lbu	s5, 2(t5)
    lbu	t5, 3(t5)
    slli	t6, t6, 8
    or	t6, t6, s0
    slli	s1, s1, 8
    slli	s2, s2, 16
    slli	s3, s3, 24
    or	s0, s1, s4
    or	s1, s3, s2
    slli	s5, s5, 16
    slli	t5, t5, 24
    or	t5, t5, s5
    or	s0, s0, s1
    or	t5, t5, t6
    slli	s0, s0, 32
    or	t5, s0, t5
    beqz	t5, .LBB2_12
.LBB2_7:                                # %next.31.i
                                        #   Parent Loop BB2_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	t6, 9(t5)
    lbu	s0, 10(t5)
    lbu	s1, 11(t5)
    lbu	s2, 8(t5)
    lbu	s3, 13(t5)
    lbu	s4, 14(t5)
    lbu	s5, 15(t5)
    lbu	s6, 12(t5)
    slli	t6, t6, 8
    slli	s0, s0, 16
    slli	s1, s1, 24
    or	t6, t6, s2
    slli	s3, s3, 8
    slli	s4, s4, 16
    slli	s5, s5, 24
    or	s2, s3, s6
    or	s3, s5, s4
    or	s0, s0, s1
    or	s1, s3, s2
    or	t6, s0, t6
    slli	s1, s1, 32
    or	s1, s1, t6
    srli	t6, s1, 3
    and	s0, t6, a7
    add	t6, s0, t3
    lbu	s2, 1(t6)
    lbu	s3, 2(t6)
    lbu	s4, 3(t6)
    lbu	s5, 0(t6)
    slli	s2, s2, 8
    slli	s3, s3, 16
    slli	s4, s4, 24
    lbu	s6, 4(t6)
    lbu	s7, 5(t6)
    lbu	s8, 6(t6)
    lbu	s9, 7(t6)
    or	s2, s2, s5
    or	s3, s4, s3
    or	s2, s3, s2
    add	s0, s0, t4
    slli	s7, s7, 8
    lbu	s3, 1(s0)
    slli	s8, s8, 16
    slli	s9, s9, 24
    or	s4, s7, s6
    or	s5, s9, s8
    lbu	s6, 0(s0)
    lbu	s7, 2(s0)
    lbu	s8, 3(s0)
    slli	s3, s3, 8
    lbu	s9, 4(s0)
    lbu	s10, 5(s0)
    lbu	s11, 6(s0)
    lbu	ra, 7(s0)
    or	s4, s5, s4
    or	s3, s3, s6
    slli	s7, s7, 16
    slli	s8, s8, 24
    or	s5, s8, s7
    slli	s10, s10, 8
    slli	s11, s11, 16
    slli	ra, ra, 24
    or	s6, s10, s9
    or	s7, ra, s11
    or	s6, s7, s6
    slli	s4, s4, 32
    or	s3, s5, s3
    slli	s6, s6, 32
    or	s2, s4, s2
    or	s3, s6, s3
    sll	s1, t0, s1
    or	s4, s3, s2
    and	s4, s4, s1
    bnez	s4, .LBB2_6
# %bb.8:                                # %next.55.i
                                        #   in Loop: Header=BB2_7 Depth=2
    lbu	s4, 17(t5)
    lbu	s5, 16(t5)
    lbu	s6, 21(t5)
    lbu	s7, 22(t5)
    lbu	s8, 23(t5)
    lbu	s9, 20(t5)
    lbu	s10, 18(t5)
    lbu	s11, 19(t5)
    slli	s4, s4, 8
    or	s4, s4, s5
    slli	s6, s6, 8
    slli	s7, s7, 16
    slli	s8, s8, 24
    or	s5, s6, s9
    or	s6, s8, s7
    slli	s10, s10, 16
    slli	s11, s11, 24
    or	s7, s11, s10
    or	s5, s6, s5
    or	s4, s7, s4
    slli	s5, s5, 32
    or	s4, s5, s4
    beqz	s4, .LBB2_10
# %bb.9:                                # %next.55.i
                                        #   in Loop: Header=BB2_7 Depth=2
    mv	s2, s3
.LBB2_10:                               # %next.55.i
                                        #   in Loop: Header=BB2_7 Depth=2
    beqz	s4, .LBB2_5
# %bb.11:                               # %next.55.i
                                        #   in Loop: Header=BB2_7 Depth=2
    mv	t6, s0
    j	.LBB2_5
.LBB2_12:                               # %asmx_graph_effects.exit
                                        #   in Loop: Header=BB2_3 Depth=1
    lbu	t3, 33(t1)
    lbu	t4, 32(t1)
    lbu	t5, 37(t1)
    lbu	t6, 38(t1)
    lbu	s0, 39(t1)
    lbu	s1, 36(t1)
    lbu	s2, 34(t1)
    lbu	s3, 35(t1)
    slli	t3, t3, 8
    or	t3, t3, t4
    slli	t5, t5, 8
    slli	t6, t6, 16
    slli	s0, s0, 24
    or	t4, t5, s1
    or	t5, s0, t6
    slli	s2, s2, 16
    slli	s3, s3, 24
    or	t6, s3, s2
    or	t4, t5, t4
    or	t3, t6, t3
    slli	t4, t4, 32
    or	t3, t4, t3
    beqz	t3, .LBB2_2
.LBB2_13:                               # %next.3.i
                                        #   Parent Loop BB2_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	t4, 9(t3)
    lbu	t5, 10(t3)
    lbu	t6, 11(t3)
    lbu	s0, 8(t3)
    lbu	s1, 13(t3)
    lbu	s2, 14(t3)
    lbu	s3, 15(t3)
    lbu	s4, 12(t3)
    slli	t4, t4, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t4, t4, s0
    slli	s1, s1, 8
    slli	s2, s2, 16
    slli	s3, s3, 24
    or	s0, s1, s4
    or	s1, s3, s2
    or	t5, t6, t5
    or	s0, s0, s1
    or	t4, t5, t4
    slli	s0, s0, 32
    or	t4, s0, t4
    srli	t5, t4, 3
    and	t5, t5, a7
    add	t5, t5, t2
    lbu	t6, 1(t5)
    lbu	s0, 0(t5)
    lbu	s1, 2(t5)
    lbu	s2, 3(t5)
    lbu	s3, 4(t5)
    lbu	s4, 5(t5)
    lbu	s5, 6(t5)
    lbu	s6, 7(t5)
    slli	t6, t6, 8
    or	t6, t6, s0
    sll	t4, t0, t4
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	s0, s2, s1
    slli	s4, s4, 8
    slli	s5, s5, 16
    slli	s6, s6, 24
    or	s1, s4, s3
    or	s2, s6, s5
    or	t6, s0, t6
    or	s0, s2, s1
    slli	s0, s0, 32
    or	t4, t4, t6
    or	t4, t4, s0
    srli	t6, t4, 16
    srli	s0, t4, 32
    srli	s1, t4, 8
    srli	s2, t4, 24
    srli	s3, t4, 40
    srli	s4, t4, 56
    srli	s5, t4, 48
    sb	s0, 4(t5)
    sb	s3, 5(t5)
    sb	s5, 6(t5)
    sb	s4, 7(t5)
    sb	t4, 0(t5)
    sb	s1, 1(t5)
    sb	t6, 2(t5)
    sb	s2, 3(t5)
    lbu	t4, 1(t3)
    lbu	t5, 0(t3)
    lbu	t6, 2(t3)
    lbu	s0, 3(t3)
    lbu	s1, 5(t3)
    lbu	s2, 6(t3)
    lbu	s3, 7(t3)
    lbu	t3, 4(t3)
    slli	t4, t4, 8
    or	t4, t4, t5
    slli	t6, t6, 16
    slli	s0, s0, 24
    slli	s1, s1, 8
    slli	s2, s2, 16
    slli	s3, s3, 24
    or	t3, s1, t3
    or	t5, s3, s2
    or	t6, s0, t6
    or	t3, t5, t3
    or	t4, t6, t4
    slli	t3, t3, 32
    or	t3, t3, t4
    bnez	t3, .LBB2_13
    j	.LBB2_2
.LBB2_14:                               # %bb.entry_prepare
    sb	zero, 44(a0)
    sb	zero, 45(a0)
    sb	zero, 46(a0)
    sb	zero, 47(a0)
    li	a6, 1
    sb	a6, 40(a0)
    sb	zero, 41(a0)
    sb	zero, 42(a0)
    sb	zero, 43(a0)
    beqz	a4, .LBB2_18
# %bb.15:                               # %next.137.preheader
    li	a6, 0
    lbu	a7, 9(a0)
    lbu	t0, 8(a0)
    lbu	t1, 13(a0)
    lbu	t2, 14(a0)
    lbu	t3, 15(a0)
    lbu	t4, 12(a0)
    lbu	t5, 10(a0)
    lbu	a0, 11(a0)
    slli	a7, a7, 8
    or	a7, a7, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	a0, a0, 24
    or	a0, a0, t5
    or	t0, t1, t0
    or	a0, a0, a7
    slli	t0, t0, 32
    or	a0, t0, a0
    mul	a0, a0, a5
    add	a0, a0, a3
    li	a7, -1
.LBB2_16:                               # %next.137
                                        # =>This Inner Loop Header: Depth=1
    add	t0, a0, a6
    addi	a6, a6, 8
    sb	a7, 4(t0)
    sb	a7, 5(t0)
    sb	a7, 6(t0)
    sb	a7, 7(t0)
    sb	a7, 0(t0)
    sb	a7, 1(t0)
    sb	a7, 2(t0)
    sb	a7, 3(t0)
    bltu	a6, a4, .LBB2_16
    j	.LBB2_18
.LBB2_17:                               # %bb.next_step
                                        #   in Loop: Header=BB2_18 Depth=1
    beqz	a0, .LBB2_29
.LBB2_18:                               # %bb.step
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_21 Depth 2
                                        #       Child Loop BB2_25 Depth 3
                                        #         Child Loop BB2_27 Depth 4
    beqz	a1, .LBB2_35
# %bb.19:                               # %next.145.preheader
                                        #   in Loop: Header=BB2_18 Depth=1
    li	a0, 0
    mv	a6, a1
    j	.LBB2_21
.LBB2_20:                               # %bb.advance
                                        #   in Loop: Header=BB2_21 Depth=2
    lbu	a7, 1(a6)
    lbu	t0, 0(a6)
    lbu	t1, 5(a6)
    lbu	t2, 6(a6)
    lbu	t3, 7(a6)
    lbu	t4, 4(a6)
    lbu	t5, 2(a6)
    lbu	a6, 3(a6)
    slli	a7, a7, 8
    or	a7, a7, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	a6, a6, 24
    or	a6, a6, t5
    or	t0, t1, t0
    or	a6, a6, a7
    slli	t0, t0, 32
    or	a6, t0, a6
    beqz	a6, .LBB2_17
.LBB2_21:                               # %next.145
                                        #   Parent Loop BB2_18 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB2_25 Depth 3
                                        #         Child Loop BB2_27 Depth 4
    lbu	a7, 41(a6)
    lbu	t0, 40(a6)
    lbu	t1, 45(a6)
    lbu	t2, 46(a6)
    lbu	t3, 47(a6)
    lbu	t4, 44(a6)
    lbu	t5, 42(a6)
    lbu	t6, 43(a6)
    slli	a7, a7, 8
    or	a7, a7, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t6, t5
    or	t0, t1, t0
    or	a7, t2, a7
    slli	t0, t0, 32
    or	a7, t0, a7
    beqz	a7, .LBB2_20
# %bb.22:                               # %next.149
                                        #   in Loop: Header=BB2_21 Depth=2
    lbu	a7, 17(a6)
    lbu	t0, 16(a6)
    lbu	t1, 21(a6)
    lbu	t2, 22(a6)
    lbu	t3, 23(a6)
    lbu	t4, 20(a6)
    lbu	t5, 18(a6)
    lbu	t6, 19(a6)
    slli	a7, a7, 8
    or	a7, a7, t0
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t0, t1, t4
    or	t1, t3, t2
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t6, t5
    or	t0, t1, t0
    or	a7, t2, a7
    slli	t0, t0, 32
    or	a7, t0, a7
    beqz	a7, .LBB2_20
# %bb.23:                               # %next.169.preheader
                                        #   in Loop: Header=BB2_21 Depth=2
    lbu	t0, 9(a6)
    lbu	t1, 8(a6)
    lbu	t2, 13(a6)
    lbu	t3, 14(a6)
    lbu	t4, 15(a6)
    lbu	t5, 12(a6)
    lbu	t6, 10(a6)
    lbu	s0, 11(a6)
    slli	t0, t0, 8
    or	t0, t0, t1
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t1, t2, t5
    or	t2, t4, t3
    slli	t6, t6, 16
    slli	s0, s0, 24
    or	t3, s0, t6
    or	t1, t2, t1
    or	t0, t3, t0
    slli	t1, t1, 32
    or	t0, t1, t0
    slli	t1, t0, 5
    mul	t0, t0, a5
    addi	t1, t1, 24
    mul	t2, a2, t1
    add	t0, t0, a3
    add	t1, t0, a4
    add	t2, t2, a3
    j	.LBB2_25
.LBB2_24:                               # %bb.visit_edge.loopexit
                                        #   in Loop: Header=BB2_25 Depth=3
    lbu	t3, 1(a7)
    lbu	t4, 0(a7)
    lbu	t5, 5(a7)
    lbu	t6, 6(a7)
    lbu	s0, 7(a7)
    lbu	s1, 4(a7)
    lbu	s2, 2(a7)
    lbu	a7, 3(a7)
    slli	t3, t3, 8
    or	t3, t3, t4
    slli	t5, t5, 8
    slli	t6, t6, 16
    slli	s0, s0, 24
    or	t4, t5, s1
    or	t5, s0, t6
    slli	s2, s2, 16
    slli	a7, a7, 24
    or	a7, a7, s2
    or	t4, t5, t4
    or	a7, a7, t3
    slli	t4, t4, 32
    or	a7, t4, a7
    beqz	a7, .LBB2_20
.LBB2_25:                               # %next.169
                                        #   Parent Loop BB2_18 Depth=1
                                        #     Parent Loop BB2_21 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB2_27 Depth 4
    lbu	t3, 9(a7)
    lbu	t4, 10(a7)
    lbu	t5, 11(a7)
    lbu	t6, 8(a7)
    lbu	s0, 13(a7)
    lbu	s1, 14(a7)
    lbu	s2, 15(a7)
    lbu	s3, 12(a7)
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t3, t3, t6
    slli	s0, s0, 8
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	t6, s0, s3
    or	s0, s2, s1
    or	t4, t5, t4
    or	t5, s0, t6
    or	t3, t4, t3
    slli	t5, t5, 32
    or	t4, t5, t3
    lbu	t3, 41(t4)
    lbu	t5, 40(t4)
    lbu	t6, 45(t4)
    lbu	s0, 46(t4)
    lbu	s1, 47(t4)
    lbu	s2, 44(t4)
    lbu	s3, 42(t4)
    lbu	s4, 43(t4)
    slli	t3, t3, 8
    or	t3, t3, t5
    slli	t6, t6, 8
    slli	s0, s0, 16
    slli	s1, s1, 24
    or	t5, t6, s2
    or	s0, s0, s1
    slli	s3, s3, 16
    slli	s4, s4, 24
    or	t6, s4, s3
    or	t5, s0, t5
    or	t3, t6, t3
    slli	t5, t5, 32
    or	t3, t5, t3
    addi	t3, t3, -1
    snez	t3, t3
    or	a0, a0, t3
    li	t3, 1
    sb	t3, 40(t4)
    sb	zero, 41(t4)
    sb	zero, 42(t4)
    sb	zero, 43(t4)
    sb	zero, 44(t4)
    sb	zero, 45(t4)
    sb	zero, 46(t4)
    sb	zero, 47(t4)
    beqz	a4, .LBB2_24
# %bb.26:                               # %next.193.preheader
                                        #   in Loop: Header=BB2_25 Depth=3
    li	t3, 0
    lbu	t5, 9(t4)
    lbu	t6, 8(t4)
    lbu	s0, 13(t4)
    lbu	s1, 14(t4)
    lbu	s2, 15(t4)
    lbu	s3, 12(t4)
    lbu	s4, 10(t4)
    lbu	t4, 11(t4)
    slli	t5, t5, 8
    or	t5, t5, t6
    slli	s0, s0, 8
    slli	s1, s1, 16
    slli	s2, s2, 24
    or	t6, s0, s3
    or	s0, s2, s1
    slli	s4, s4, 16
    slli	t4, t4, 24
    or	t4, t4, s4
    or	t6, s0, t6
    or	t4, t4, t5
    slli	t6, t6, 32
    or	t4, t6, t4
    mul	t4, t4, a5
    add	t4, t4, a3
.LBB2_27:                               # %next.193
                                        #   Parent Loop BB2_18 Depth=1
                                        #     Parent Loop BB2_21 Depth=2
                                        #       Parent Loop BB2_25 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
    add	t5, t1, t3
    lbu	t6, 1(t5)
    lbu	s0, 2(t5)
    lbu	s1, 0(t5)
    lbu	s2, 3(t5)
    lbu	s3, 4(t5)
    lbu	s4, 5(t5)
    lbu	s5, 6(t5)
    lbu	t5, 7(t5)
    slli	t6, t6, 8
    slli	s0, s0, 16
    slli	s2, s2, 24
    or	t6, t6, s1
    or	s0, s2, s0
    slli	s4, s4, 8
    slli	s5, s5, 16
    add	s1, t0, t3
    slli	t5, t5, 24
    lbu	s2, 1(s1)
    or	s3, s4, s3
    or	t5, t5, s5
    or	t6, s0, t6
    or	t5, t5, s3
    lbu	s0, 0(s1)
    lbu	s3, 2(s1)
    lbu	s4, 3(s1)
    slli	s2, s2, 8
    lbu	s5, 4(s1)
    lbu	s6, 5(s1)
    lbu	s7, 6(s1)
    lbu	s1, 7(s1)
    slli	t5, t5, 32
    or	s0, s2, s0
    slli	s3, s3, 16
    slli	s4, s4, 24
    or	s2, s4, s3
    slli	s6, s6, 8
    slli	s7, s7, 16
    slli	s1, s1, 24
    or	s3, s6, s5
    or	s1, s1, s7
    or	s1, s1, s3
    add	s3, t2, t3
    lbu	s4, 0(s3)
    lbu	s5, 1(s3)
    or	s2, s2, s0
    slli	s1, s1, 32
    or	s0, t5, t6
    or	t5, s1, s2
    lbu	t6, 2(s3)
    lbu	s1, 3(s3)
    slli	s5, s5, 8
    lbu	s2, 5(s3)
    or	s4, s5, s4
    lbu	s5, 4(s3)
    lbu	s6, 6(s3)
    lbu	s3, 7(s3)
    slli	t6, t6, 16
    slli	s1, s1, 24
    or	t6, s1, t6
    slli	s2, s2, 8
    or	s1, t6, s4
    or	s2, s2, s5
    slli	s6, s6, 16
    slli	s3, s3, 24
    or	s3, s3, s6
    add	t6, t4, t3
    lbu	s4, 0(t6)
    lbu	s5, 1(t6)
    lbu	s6, 4(t6)
    lbu	s7, 5(t6)
    lbu	s8, 6(t6)
    lbu	s9, 7(t6)
    or	s2, s3, s2
    lbu	s3, 2(t6)
    lbu	s10, 3(t6)
    slli	s5, s5, 8
    or	s4, s5, s4
    slli	s7, s7, 8
    slli	s8, s8, 16
    slli	s9, s9, 24
    or	s5, s7, s6
    or	s6, s9, s8
    not	s0, s0
    slli	s2, s2, 32
    slli	s3, s3, 16
    slli	s10, s10, 24
    or	s3, s10, s3
    or	s5, s6, s5
    or	s3, s3, s4
    slli	s5, s5, 32
    or	s1, s2, s1
    or	s2, s5, s3
    and	t5, t5, s0
    or	s0, s1, s2
    or	t5, t5, s0
    srli	s0, t5, 32
    srli	s1, t5, 8
    srli	s3, t5, 24
    srli	s4, t5, 40
    srli	s5, t5, 56
    srli	s6, t5, 48
    xor	s2, s2, t5
    srli	s7, t5, 16
    snez	s2, s2
    or	a0, a0, s2
    sb	s0, 4(t6)
    sb	s4, 5(t6)
    sb	s6, 6(t6)
    sb	s5, 7(t6)
    addi	t3, t3, 8
    sb	t5, 0(t6)
    sb	s1, 1(t6)
    sb	s7, 2(t6)
    sb	s3, 3(t6)
    bltu	t3, a4, .LBB2_27
    j	.LBB2_24
.LBB2_28:                               # %bb.check_next
                                        #   in Loop: Header=BB2_29 Depth=1
    lbu	a0, 1(a1)
    lbu	a6, 0(a1)
    lbu	a7, 5(a1)
    lbu	t0, 6(a1)
    lbu	t1, 7(a1)
    lbu	t2, 4(a1)
    lbu	t3, 2(a1)
    lbu	a1, 3(a1)
    slli	a0, a0, 8
    or	a0, a0, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	a1, a1, 24
    or	a1, a1, t3
    or	a6, a7, a6
    or	a0, a0, a1
    slli	a1, a6, 32
    or	a1, a1, a0
    beqz	a1, .LBB2_35
.LBB2_29:                               # %next.237
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_33 Depth 2
    lbu	a0, 41(a1)
    lbu	a6, 40(a1)
    lbu	a7, 45(a1)
    lbu	t0, 46(a1)
    lbu	t1, 47(a1)
    lbu	t2, 44(a1)
    lbu	t3, 42(a1)
    lbu	t4, 43(a1)
    slli	a0, a0, 8
    or	a0, a0, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a0, t0, a0
    slli	a6, a6, 32
    or	a0, a6, a0
    beqz	a0, .LBB2_28
# %bb.30:                               # %next.241
                                        #   in Loop: Header=BB2_29 Depth=1
    lbu	a0, 49(a1)
    lbu	a6, 48(a1)
    lbu	a7, 53(a1)
    lbu	t0, 54(a1)
    lbu	t1, 55(a1)
    lbu	t2, 52(a1)
    lbu	t3, 50(a1)
    lbu	t4, 51(a1)
    slli	a0, a0, 8
    or	a0, a0, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a0, t0, a0
    slli	a6, a6, 32
    or	a0, a6, a0
    bnez	a0, .LBB2_43
# %bb.31:                               # %next.245
                                        #   in Loop: Header=BB2_29 Depth=1
    beqz	a4, .LBB2_28
# %bb.32:                               # %next.264.preheader
                                        #   in Loop: Header=BB2_29 Depth=1
    li	a0, 0
    lbu	a6, 9(a1)
    lbu	a7, 8(a1)
    lbu	t0, 13(a1)
    lbu	t1, 14(a1)
    lbu	t2, 15(a1)
    lbu	t3, 12(a1)
    lbu	t4, 10(a1)
    lbu	t5, 11(a1)
    slli	a6, a6, 8
    or	a6, a6, a7
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a7, t0, t3
    or	t0, t2, t1
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t5, t4
    or	a7, t0, a7
    or	a6, t1, a6
    slli	a7, a7, 32
    or	a6, a7, a6
    slli	a7, a6, 5
    addi	a7, a7, 16
    mul	a6, a6, a5
    mul	t0, a2, a7
    add	a7, a6, a3
    add	t0, t0, a3
.LBB2_33:                               # %next.264
                                        #   Parent Loop BB2_29 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    add	a6, a7, a0
    lbu	t1, 1(a6)
    lbu	t2, 2(a6)
    lbu	t3, 3(a6)
    lbu	t4, 0(a6)
    lbu	t5, 4(a6)
    lbu	t6, 5(a6)
    lbu	s0, 6(a6)
    lbu	a6, 7(a6)
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	t1, t1, t4
    or	t2, t3, t2
    add	t3, t0, a0
    or	t1, t2, t1
    slli	t6, t6, 8
    lbu	t2, 1(t3)
    slli	s0, s0, 16
    slli	a6, a6, 24
    or	t4, t6, t5
    or	a6, a6, s0
    lbu	t5, 0(t3)
    lbu	t6, 2(t3)
    lbu	s0, 3(t3)
    slli	t2, t2, 8
    lbu	s1, 4(t3)
    lbu	s2, 5(t3)
    lbu	s3, 6(t3)
    lbu	t3, 7(t3)
    or	a6, a6, t4
    or	t2, t2, t5
    slli	t6, t6, 16
    slli	s0, s0, 24
    or	t4, s0, t6
    slli	s2, s2, 8
    slli	s3, s3, 16
    slli	t3, t3, 24
    or	t5, s2, s1
    or	t3, t3, s3
    or	t3, t3, t5
    slli	a6, a6, 32
    or	t2, t4, t2
    slli	t3, t3, 32
    or	a6, a6, t1
    or	t1, t3, t2
    and	a6, t1, a6
    bnez	a6, .LBB2_36
# %bb.34:                               # %next.275
                                        #   in Loop: Header=BB2_33 Depth=2
    addi	a0, a0, 8
    bltu	a0, a4, .LBB2_33
    j	.LBB2_28
.LBB2_35:
    li	a0, 1
    j	.LBB2_43
.LBB2_36:                               # %bb.find_requirement
    lbu	a2, 33(a1)
    lbu	a3, 32(a1)
    lbu	a4, 37(a1)
    lbu	a5, 38(a1)
    lbu	a7, 39(a1)
    lbu	t0, 36(a1)
    lbu	t1, 34(a1)
    lbu	a1, 35(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a3, a4, t0
    or	a4, a7, a5
    slli	t1, t1, 16
    slli	a1, a1, 24
    or	a1, a1, t1
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    beqz	a1, .LBB2_42
# %bb.37:                               # %next.286.preheader
    li	a2, -57
    srli	a2, a2, 3
    j	.LBB2_39
.LBB2_38:                               # %bb.next_requirement
                                        #   in Loop: Header=BB2_39 Depth=1
    lbu	a3, 1(a1)
    lbu	a4, 0(a1)
    lbu	a5, 5(a1)
    lbu	a7, 6(a1)
    lbu	t0, 7(a1)
    lbu	t1, 4(a1)
    lbu	t2, 2(a1)
    lbu	a1, 3(a1)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, a5, t1
    or	a5, t0, a7
    slli	t2, t2, 16
    slli	a1, a1, 24
    or	a1, a1, t2
    or	a4, a4, a5
    or	a1, a1, a3
    slli	a4, a4, 32
    or	a1, a1, a4
    beqz	a1, .LBB2_42
.LBB2_39:                               # %next.286
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 9(a1)
    lbu	a4, 8(a1)
    lbu	a5, 13(a1)
    lbu	a7, 14(a1)
    lbu	t0, 15(a1)
    lbu	t1, 12(a1)
    lbu	t2, 10(a1)
    lbu	t3, 11(a1)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, a5, t1
    or	a5, t0, a7
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t3, t2
    or	a4, a4, a5
    or	a3, a7, a3
    slli	a4, a4, 32
    or	a3, a3, a4
    srli	a4, a3, 3
    and	a4, a4, a2
    bne	a4, a0, .LBB2_38
# %bb.40:                               # %next.297
                                        #   in Loop: Header=BB2_39 Depth=1
    srl	a3, a6, a3
    andi	a3, a3, 1
    beqz	a3, .LBB2_38
# %bb.41:                               # %bb.register_name
    lbu	a0, 17(a1)
    lbu	a2, 16(a1)
    lbu	a3, 21(a1)
    lbu	a4, 22(a1)
    lbu	a5, 23(a1)
    lbu	a6, 20(a1)
    lbu	a7, 18(a1)
    lbu	a1, 19(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a1, a1, 24
    or	a1, a1, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    j	.LBB2_43
.LBB2_42:
    li	a0, 0
.LBB2_43:                               # %common.ret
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
.Lfunc_end2:
    .size	asmx_graph_validate, .Lfunc_end2-asmx_graph_validate
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
