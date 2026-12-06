    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          # -- Begin function asmx_literal
.LCPI0_0:
    .quad	1844674407370955161             # 0x1999999999999999
.LCPI0_1:
    .quad	922337203685477580              # 0xccccccccccccccc
    .text
    .globl	asmx_literal
    .p2align	1
    .type	asmx_literal,@function
asmx_literal:                           # @asmx_literal
# %bb.0:                                # %entry
    lbu	a2, 0(a0)
    li	a4, 45
    beq	a2, a4, .LBB0_3
# %bb.1:                                # %entry
    li	a3, 5
    bne	a2, a4, .LBB0_4
.LBB0_2:
.Lpcrel_hi0:
    auipc	a4, %pcrel_hi(.LCPI0_1)
    ld	a4, %pcrel_lo(.Lpcrel_hi0)(a4)
    j	.LBB0_5
.LBB0_3:
    li	a3, 8
    beq	a2, a4, .LBB0_2
.LBB0_4:                                # %entry
.Lpcrel_hi1:
    auipc	a4, %pcrel_hi(.LCPI0_0)
    ld	a4, %pcrel_lo(.Lpcrel_hi1)(a4)
.LBB0_5:                                # %entry
    addi	a5, a2, -43
    andi	a5, a5, -3
    seqz	t0, a5
    add	a7, a0, t0
    lbu	t1, 0(a7)
    li	t2, 48
    li	a6, 10
    li	a5, 1
    bne	t1, t2, .LBB0_11
# %bb.6:                                # %next.19
    add	t1, a0, t0
    lbu	t1, 1(t1)
    andi	t1, t1, 223
    li	t2, 88
    bne	t1, t2, .LBB0_11
# %bb.7:                                # %next.30
    addi	a3, a2, -45
    seqz	a3, a3
    li	a4, 45
    addiw	t0, t0, 2
    addi	a3, a3, -1
    beq	a2, a4, .LBB0_9
# %bb.8:                                # %next.30
    li	a4, -1
    srli	a4, a4, 4
    j	.LBB0_10
.LBB0_9:
    li	a4, 1
    slli	a4, a4, 59
.LBB0_10:                               # %next.30
    li	a5, 0
    andi	a3, a3, 15
    add	a7, t0, a0
    li	a6, 16
.LBB0_11:                               # %bb.scan.preheader
    lbu	t3, 0(a7)
    beqz	t3, .LBB0_25
# %bb.12:                               # %next.39.preheader
    li	t1, 0
    li	a7, 0
    add	a0, a0, t0
    addi	a0, a0, 1
    li	t0, 10
    li	t2, -6
    j	.LBB0_14
.LBB0_13:                               # %next.75
                                        #   in Loop: Header=BB0_14 Depth=1
    mul	a7, a7, a6
    lbu	t3, 0(a0)
    add	a7, a7, t4
    addi	a0, a0, 1
    addi	t1, t1, -1
    beqz	t3, .LBB0_21
.LBB0_14:                               # %next.39
                                        # =>This Inner Loop Header: Depth=1
    zext.b	t3, t3
    addi	t4, t3, -48
    bltu	t4, t0, .LBB0_18
# %bb.15:                               # %next.45
                                        #   in Loop: Header=BB0_14 Depth=1
    bnez	a5, .LBB0_25
# %bb.16:                               # %next.49
                                        #   in Loop: Header=BB0_14 Depth=1
    ori	t3, t3, 32
    addi	t4, t3, -103
    bltu	t4, t2, .LBB0_25
# %bb.17:                               # %next.57
                                        #   in Loop: Header=BB0_14 Depth=1
    addi	t4, t3, -87
.LBB0_18:                               # %bb.accumulate
                                        #   in Loop: Header=BB0_14 Depth=1
    bltu	a4, a7, .LBB0_25
# %bb.19:                               # %next.64
                                        #   in Loop: Header=BB0_14 Depth=1
    bne	a7, a4, .LBB0_13
# %bb.20:                               # %next.64
                                        #   in Loop: Header=BB0_14 Depth=1
    bgeu	a3, t4, .LBB0_13
    j	.LBB0_25
.LBB0_21:                               # %bb.finish
    beqz	t1, .LBB0_25
# %bb.22:                               # %next.87
    li	a0, 45
    bne	a2, a0, .LBB0_24
# %bb.23:
    neg	a7, a7
.LBB0_24:                               # %next.87
    srli	a0, a7, 8
    srli	a2, a7, 16
    srli	a3, a7, 24
    sb	a7, 0(a1)
    sb	a0, 1(a1)
    sb	a2, 2(a1)
    sb	a3, 3(a1)
    srli	a0, a7, 32
    srli	a2, a7, 40
    srli	a3, a7, 48
    srli	a4, a7, 56
    sb	a0, 4(a1)
    sb	a2, 5(a1)
    sb	a3, 6(a1)
    sb	a4, 7(a1)
    li	a0, 1
    ret
.LBB0_25:
    li	a0, 0
    ret
.Lfunc_end0:
    .size	asmx_literal, .Lfunc_end0-asmx_literal
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
