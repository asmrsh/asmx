    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_append_integer             # -- Begin function asmx_append_integer
    .p2align	1
    .type	asmx_append_integer,@function
asmx_append_integer:                    # @asmx_append_integer
# %bb.0:                                # %entry
    li	a3, -10
    mv	a2, a0
.LBB0_1:                                # %bb.digit
                                        # =>This Inner Loop Header: Depth=1
    srli	a4, a1, 1
    srli	a5, a1, 2
    add	a4, a4, a5
    srli	a5, a4, 4
    add	a4, a4, a5
    srli	a5, a4, 8
    add	a4, a4, a5
    srli	a5, a4, 16
    add	a4, a4, a5
    srli	a5, a4, 32
    add	a4, a4, a5
    srli	a4, a4, 3
    mul	a5, a4, a3
    add	a1, a1, a5
    sltiu	a5, a1, 10
    addi	a6, a5, -1
    andi	a6, a6, 246
    xori	a5, a5, 1
    add	a6, a6, a1
    add	a1, a4, a5
    addi	a4, a6, 48
    sb	a4, 0(a2)
    addi	a2, a2, 1
    bnez	a1, .LBB0_1
# %bb.2:                                # %bb.reverse.preheader
    addi	a1, a2, -1
    bgeu	a0, a1, .LBB0_4
.LBB0_3:                                # %next.63
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    lbu	a4, 0(a1)
    sb	a4, 0(a0)
    sb	a3, 0(a1)
    addi	a0, a0, 1
    addi	a1, a1, -1
    bltu	a0, a1, .LBB0_3
.LBB0_4:                                # %bb.done
    mv	a0, a2
    ret
.Lfunc_end0:
    .size	asmx_append_integer, .Lfunc_end0-asmx_append_integer
                                        # -- End function
    .globl	asmx_render                     # -- Begin function asmx_render
    .p2align	1
    .type	asmx_render,@function
asmx_render:                            # @asmx_render
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	s0, 8(sp)                       # 8-byte Folded Spill
    sd	s1, 0(sp)                       # 8-byte Folded Spill
    lbu	t3, 0(a1)
    beqz	t3, .LBB1_18
# %bb.1:                                # %next.88.preheader
    li	a5, 35
    li	a6, 115
    li	a7, 4
    li	t0, 3
    li	t1, -10
    j	.LBB1_4
.LBB1_2:                                # %bb.emit_byte
                                        #   in Loop: Header=BB1_4 Depth=1
    sb	t3, 0(a0)
    addi	a4, a0, 1
.LBB1_3:                                # %bb.next.backedge
                                        #   in Loop: Header=BB1_4 Depth=1
    lbu	t3, 0(t2)
    mv	a0, a4
    mv	a1, t2
    beqz	t3, .LBB1_19
.LBB1_4:                                # %next.88
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_14 Depth 2
                                        #     Child Loop BB1_16 Depth 2
                                        #     Child Loop BB1_10 Depth 2
    zext.b	a4, t3
    addi	t2, a1, 1
    bne	a4, a5, .LBB1_2
# %bb.5:                                # %next.94
                                        #   in Loop: Header=BB1_4 Depth=1
    lbu	a4, 0(t2)
    mv	t4, a3
    beq	a4, a6, .LBB1_8
# %bb.6:                                # %next.100
                                        #   in Loop: Header=BB1_4 Depth=1
    addi	t4, a4, -97
    bgeu	t4, a7, .LBB1_12
# %bb.7:                                # %bb.text_argument
                                        #   in Loop: Header=BB1_4 Depth=1
    slli	t4, t4, 3
    add	t4, t4, a2
    lbu	a4, 1(t4)
    lbu	t2, 0(t4)
    lbu	t3, 5(t4)
    lbu	t5, 6(t4)
    lbu	t6, 7(t4)
    lbu	s0, 4(t4)
    lbu	s1, 2(t4)
    lbu	t4, 3(t4)
    slli	a4, a4, 8
    or	a4, a4, t2
    slli	t3, t3, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t3, s0
    or	t3, t6, t5
    slli	s1, s1, 16
    slli	t4, t4, 24
    or	t4, t4, s1
    or	t2, t3, t2
    or	a4, t4, a4
    slli	t2, t2, 32
    or	t4, t2, a4
.LBB1_8:                                # %bb.text_consumed
                                        #   in Loop: Header=BB1_4 Depth=1
    lbu	a4, 0(t4)
    addi	t2, a1, 2
    beqz	a4, .LBB1_11
# %bb.9:                                # %next.136.preheader
                                        #   in Loop: Header=BB1_4 Depth=1
    addi	a1, t4, 1
.LBB1_10:                               # %next.136
                                        #   Parent Loop BB1_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    sb	a4, 0(a0)
    addi	a0, a0, 1
    lbu	a4, 0(a1)
    addi	a1, a1, 1
    bnez	a4, .LBB1_10
.LBB1_11:                               #   in Loop: Header=BB1_4 Depth=1
    mv	a4, a0
    j	.LBB1_3
.LBB1_12:                               # %next.106
                                        #   in Loop: Header=BB1_4 Depth=1
    addi	a4, a4, -48
    bltu	t0, a4, .LBB1_2
# %bb.13:                               # %next.112
                                        #   in Loop: Header=BB1_4 Depth=1
    slli	a4, a4, 3
    add	a4, a4, a2
    lbu	t2, 1(a4)
    lbu	t3, 0(a4)
    lbu	t4, 5(a4)
    lbu	t5, 6(a4)
    lbu	t6, 7(a4)
    lbu	s0, 4(a4)
    lbu	s1, 2(a4)
    lbu	a4, 3(a4)
    slli	t2, t2, 8
    or	t2, t2, t3
    slli	t4, t4, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t3, t4, s0
    or	t4, t6, t5
    slli	s1, s1, 16
    slli	a4, a4, 24
    or	a4, a4, s1
    or	t3, t4, t3
    or	a4, a4, t2
    slli	t3, t3, 32
    or	t3, t3, a4
    addi	t2, a0, -1
    mv	a4, a0
.LBB1_14:                               # %bb.digit.i
                                        #   Parent Loop BB1_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srli	t4, t3, 1
    srli	t5, t3, 2
    add	t4, t4, t5
    srli	t5, t4, 4
    add	t4, t4, t5
    srli	t5, t4, 8
    add	t4, t4, t5
    srli	t5, t4, 16
    add	t4, t4, t5
    srli	t5, t4, 32
    add	t4, t4, t5
    srli	t5, t4, 3
    mul	t4, t5, t1
    add	t3, t3, t4
    sltiu	t6, t3, 10
    addi	t4, t6, -1
    andi	s0, t4, 246
    mv	t4, t2
    add	t3, t3, s0
    xori	t2, t6, 1
    addi	t6, t3, 48
    add	t3, t5, t2
    sb	t6, 0(a4)
    addi	a4, a4, 1
    addi	t2, t4, 1
    bnez	t3, .LBB1_14
# %bb.15:                               # %bb.reverse.preheader.i
                                        #   in Loop: Header=BB1_4 Depth=1
    addi	t2, a4, -1
    bgeu	a0, t2, .LBB1_17
.LBB1_16:                               # %next.63.i
                                        #   Parent Loop BB1_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	t2, t4
    lbu	t3, 1(t4)
    lbu	t4, 0(a0)
    sb	t3, 0(a0)
    addi	a0, a0, 1
    sb	t4, 1(t2)
    addi	t4, t2, -1
    bltu	a0, t2, .LBB1_16
.LBB1_17:                               # %asmx_append_integer.exit
                                        #   in Loop: Header=BB1_4 Depth=1
    addi	t2, a1, 2
    j	.LBB1_3
.LBB1_18:
    mv	a4, a0
.LBB1_19:                               # %bb.finish
    mv	a0, a4
    sb	zero, 0(a4)
    ld	s0, 8(sp)                       # 8-byte Folded Reload
    ld	s1, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end1:
    .size	asmx_render, .Lfunc_end1-asmx_render
                                        # -- End function
    .globl	asmx_render_cast                # -- Begin function asmx_render_cast
    .p2align	1
    .type	asmx_render_cast,@function
asmx_render_cast:                       # @asmx_render_cast
# %bb.0:                                # %entry
    addi	a2, a2, -1
    beqz	a5, .LBB2_4
# %bb.1:                                # %bb.from_word
    li	a5, 4
    bltu	a5, a2, .LBB2_7
# %bb.2:                                # %bb.from_word
.Lpcrel_hi7:
    auipc	a5, %pcrel_hi(.LJTI2_0)
    slli	a2, a2, 2
    addi	a6, a5, %pcrel_lo(.Lpcrel_hi7)
    add	a2, a2, a6
    lw	a2, 0(a2)
.Lpcrel_hi6:
    auipc	a5, %got_pcrel_hi(cast_out_u64)
    ld	a5, %pcrel_lo(.Lpcrel_hi6)(a5)
    add	a2, a2, a6
    jr	a2
.LBB2_3:                                # %bb.out_u32
.Lpcrel_hi8:
    auipc	a2, %got_pcrel_hi(cast_out_u32)
    ld	a5, %pcrel_lo(.Lpcrel_hi8)(a2)
    j	.LBB2_14
.LBB2_4:                                # %next.160
    li	a5, 4
    bltu	a5, a2, .LBB2_7
# %bb.5:                                # %next.160
.Lpcrel_hi1:
    auipc	a5, %pcrel_hi(.LJTI2_1)
    slli	a2, a2, 2
    addi	a6, a5, %pcrel_lo(.Lpcrel_hi1)
    add	a2, a2, a6
    lw	a2, 0(a2)
.Lpcrel_hi0:
    auipc	a5, %got_pcrel_hi(cast_in_u64)
    ld	a5, %pcrel_lo(.Lpcrel_hi0)(a5)
    add	a2, a2, a6
    jr	a2
.LBB2_6:                                # %bb.in_u32
.Lpcrel_hi2:
    auipc	a2, %got_pcrel_hi(cast_in_u32)
    ld	a5, %pcrel_lo(.Lpcrel_hi2)(a2)
    j	.LBB2_14
.LBB2_7:
    li	a0, 0
    ret
.LBB2_8:                                # %bb.out_f64
.Lpcrel_hi11:
    auipc	a2, %got_pcrel_hi(cast_out_f64)
    ld	a5, %pcrel_lo(.Lpcrel_hi11)(a2)
    j	.LBB2_14
.LBB2_9:                                # %bb.out_ptr
.Lpcrel_hi9:
    auipc	a2, %got_pcrel_hi(cast_out_ptr)
    ld	a5, %pcrel_lo(.Lpcrel_hi9)(a2)
    j	.LBB2_14
.LBB2_10:                               # %bb.out_f32
.Lpcrel_hi10:
    auipc	a2, %got_pcrel_hi(cast_out_f32)
    ld	a5, %pcrel_lo(.Lpcrel_hi10)(a2)
    j	.LBB2_14
.LBB2_11:                               # %bb.in_f64
.Lpcrel_hi5:
    auipc	a2, %got_pcrel_hi(cast_in_f64)
    ld	a5, %pcrel_lo(.Lpcrel_hi5)(a2)
    j	.LBB2_14
.LBB2_12:                               # %bb.in_ptr
.Lpcrel_hi3:
    auipc	a2, %got_pcrel_hi(cast_in_ptr)
    ld	a5, %pcrel_lo(.Lpcrel_hi3)(a2)
    j	.LBB2_14
.LBB2_13:                               # %bb.in_f32
.Lpcrel_hi4:
    auipc	a2, %got_pcrel_hi(cast_in_f32)
    ld	a5, %pcrel_lo(.Lpcrel_hi4)(a2)
.LBB2_14:                               # %bb.emit
    addi	sp, sp, -16
    sd	s0, 8(sp)                       # 8-byte Folded Spill
    sd	s1, 0(sp)                       # 8-byte Folded Spill
    srli	a2, a4, 8
    srli	a6, a4, 16
    srli	a7, a4, 24
    srli	t0, a4, 32
    srli	t1, a4, 40
    srli	t2, a4, 48
    srli	t3, a4, 56
    sb	t0, 4(a1)
    sb	t1, 5(a1)
    sb	t2, 6(a1)
    sb	t3, 7(a1)
    sb	a4, 0(a1)
    sb	a2, 1(a1)
    sb	a6, 2(a1)
    sb	a7, 3(a1)
    lbu	t3, 0(a5)
    beqz	t3, .LBB2_32
# %bb.15:                               # %next.88.i.preheader
    li	a4, 35
    li	a6, 115
    li	a7, 4
    li	t0, 3
    li	t1, -10
    j	.LBB2_18
.LBB2_16:                               # %bb.emit_byte.i
                                        #   in Loop: Header=BB2_18 Depth=1
    sb	t3, 0(a0)
    addi	a2, a0, 1
.LBB2_17:                               # %bb.next.backedge.i
                                        #   in Loop: Header=BB2_18 Depth=1
    lbu	t3, 0(t2)
    mv	a0, a2
    mv	a5, t2
    beqz	t3, .LBB2_33
.LBB2_18:                               # %next.88.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_28 Depth 2
                                        #     Child Loop BB2_30 Depth 2
                                        #     Child Loop BB2_24 Depth 2
    zext.b	a2, t3
    addi	t2, a5, 1
    bne	a2, a4, .LBB2_16
# %bb.19:                               # %next.94.i
                                        #   in Loop: Header=BB2_18 Depth=1
    lbu	a2, 0(t2)
    mv	t4, a3
    beq	a2, a6, .LBB2_22
# %bb.20:                               # %next.100.i
                                        #   in Loop: Header=BB2_18 Depth=1
    addi	t4, a2, -97
    bgeu	t4, a7, .LBB2_26
# %bb.21:                               # %bb.text_argument.i
                                        #   in Loop: Header=BB2_18 Depth=1
    slli	t4, t4, 3
    add	t4, t4, a1
    lbu	a2, 1(t4)
    lbu	t2, 0(t4)
    lbu	t3, 5(t4)
    lbu	t5, 6(t4)
    lbu	t6, 7(t4)
    lbu	s0, 4(t4)
    lbu	s1, 2(t4)
    lbu	t4, 3(t4)
    slli	a2, a2, 8
    or	a2, a2, t2
    slli	t3, t3, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t2, t3, s0
    or	t3, t6, t5
    slli	s1, s1, 16
    slli	t4, t4, 24
    or	t4, t4, s1
    or	t2, t3, t2
    or	a2, t4, a2
    slli	t2, t2, 32
    or	t4, t2, a2
.LBB2_22:                               # %bb.text_consumed.i
                                        #   in Loop: Header=BB2_18 Depth=1
    lbu	a2, 0(t4)
    addi	t2, a5, 2
    beqz	a2, .LBB2_25
# %bb.23:                               # %next.136.i.preheader
                                        #   in Loop: Header=BB2_18 Depth=1
    addi	a5, t4, 1
.LBB2_24:                               # %next.136.i
                                        #   Parent Loop BB2_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    sb	a2, 0(a0)
    addi	a0, a0, 1
    lbu	a2, 0(a5)
    addi	a5, a5, 1
    bnez	a2, .LBB2_24
.LBB2_25:                               #   in Loop: Header=BB2_18 Depth=1
    mv	a2, a0
    j	.LBB2_17
.LBB2_26:                               # %next.106.i
                                        #   in Loop: Header=BB2_18 Depth=1
    addi	a2, a2, -48
    bltu	t0, a2, .LBB2_16
# %bb.27:                               # %next.112.i
                                        #   in Loop: Header=BB2_18 Depth=1
    slli	a2, a2, 3
    add	a2, a2, a1
    lbu	t2, 1(a2)
    lbu	t3, 0(a2)
    lbu	t4, 5(a2)
    lbu	t5, 6(a2)
    lbu	t6, 7(a2)
    lbu	s0, 4(a2)
    lbu	s1, 2(a2)
    lbu	a2, 3(a2)
    slli	t2, t2, 8
    or	t2, t2, t3
    slli	t4, t4, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t3, t4, s0
    or	t4, t6, t5
    slli	s1, s1, 16
    slli	a2, a2, 24
    or	a2, a2, s1
    or	t3, t4, t3
    or	a2, a2, t2
    slli	t3, t3, 32
    or	t3, t3, a2
    addi	t2, a0, -1
    mv	a2, a0
.LBB2_28:                               # %bb.digit.i.i
                                        #   Parent Loop BB2_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srli	t4, t3, 1
    srli	t5, t3, 2
    add	t4, t4, t5
    srli	t5, t4, 4
    add	t4, t4, t5
    srli	t5, t4, 8
    add	t4, t4, t5
    srli	t5, t4, 16
    add	t4, t4, t5
    srli	t5, t4, 32
    add	t4, t4, t5
    srli	t5, t4, 3
    mul	t4, t5, t1
    add	t3, t3, t4
    sltiu	t6, t3, 10
    addi	t4, t6, -1
    andi	s0, t4, 246
    mv	t4, t2
    add	t3, t3, s0
    xori	t2, t6, 1
    addi	t6, t3, 48
    add	t3, t5, t2
    sb	t6, 0(a2)
    addi	a2, a2, 1
    addi	t2, t4, 1
    bnez	t3, .LBB2_28
# %bb.29:                               # %bb.reverse.preheader.i.i
                                        #   in Loop: Header=BB2_18 Depth=1
    addi	t2, a2, -1
    bgeu	a0, t2, .LBB2_31
.LBB2_30:                               # %next.63.i.i
                                        #   Parent Loop BB2_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	t2, t4
    lbu	t3, 1(t4)
    lbu	t4, 0(a0)
    sb	t3, 0(a0)
    addi	a0, a0, 1
    sb	t4, 1(t2)
    addi	t4, t2, -1
    bltu	a0, t2, .LBB2_30
.LBB2_31:                               # %asmx_append_integer.exit.i
                                        #   in Loop: Header=BB2_18 Depth=1
    addi	t2, a5, 2
    j	.LBB2_17
.LBB2_32:
    mv	a2, a0
.LBB2_33:                               # %asmx_render.exit
    sb	zero, 0(a2)
    ld	s0, 8(sp)                       # 8-byte Folded Reload
    ld	s1, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    mv	a0, a2
    ret
.Lfunc_end2:
    .size	asmx_render_cast, .Lfunc_end2-asmx_render_cast
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .word	.LBB2_14-.LJTI2_0
    .word	.LBB2_3-.LJTI2_0
    .word	.LBB2_9-.LJTI2_0
    .word	.LBB2_10-.LJTI2_0
    .word	.LBB2_8-.LJTI2_0
.LJTI2_1:
    .word	.LBB2_14-.LJTI2_1
    .word	.LBB2_6-.LJTI2_1
    .word	.LBB2_12-.LJTI2_1
    .word	.LBB2_13-.LJTI2_1
    .word	.LBB2_11-.LJTI2_1
                                        # -- End function
    .text
    .globl	asmx_render_load                # -- Begin function asmx_render_load
    .p2align	1
    .type	asmx_render_load,@function
asmx_render_load:                       # @asmx_render_load
# %bb.0:                                # %entry
    addi	sp, sp, -160
    sd	ra, 152(sp)                     # 8-byte Folded Spill
    sd	s0, 144(sp)                     # 8-byte Folded Spill
    sd	s1, 136(sp)                     # 8-byte Folded Spill
    sd	s2, 128(sp)                     # 8-byte Folded Spill
    sd	s3, 120(sp)                     # 8-byte Folded Spill
    sd	s4, 112(sp)                     # 8-byte Folded Spill
    sd	s5, 104(sp)                     # 8-byte Folded Spill
    sd	s6, 96(sp)                      # 8-byte Folded Spill
    sd	s7, 88(sp)                      # 8-byte Folded Spill
    sd	s8, 80(sp)                      # 8-byte Folded Spill
    sd	s9, 72(sp)                      # 8-byte Folded Spill
    sd	s10, 64(sp)                     # 8-byte Folded Spill
    sd	s11, 56(sp)                     # 8-byte Folded Spill
    sd	a3, 0(sp)                       # 8-byte Folded Spill
    srli	a5, a4, 8
    srli	a6, a4, 16
    srli	a7, a4, 24
    srli	t0, a4, 32
    srli	t1, a4, 40
    srli	t2, a4, 48
    srli	t3, a4, 56
    sb	t0, 4(a1)
    sb	t1, 5(a1)
    sb	t2, 6(a1)
    sb	t3, 7(a1)
    sb	a4, 0(a1)
    sb	a5, 1(a1)
    sb	a6, 2(a1)
    sb	a7, 3(a1)
    srli	a3, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t2, a2, 56
    sd	a6, 24(sp)                      # 8-byte Folded Spill
    sb	a6, 20(a1)
    sd	a7, 16(sp)                      # 8-byte Folded Spill
    sb	a7, 21(a1)
    sd	t0, 8(sp)                       # 8-byte Folded Spill
    sb	t0, 22(a1)
    sb	t2, 23(a1)
.Lpcrel_hi12:
    auipc	t3, %got_pcrel_hi(load_vector)
    sb	a2, 16(a1)
    sd	a3, 48(sp)                      # 8-byte Folded Spill
    sb	a3, 17(a1)
    sd	a4, 40(sp)                      # 8-byte Folded Spill
    sb	a4, 18(a1)
    sd	a5, 32(sp)                      # 8-byte Folded Spill
    sb	a5, 19(a1)
    ld	s1, %pcrel_lo(.Lpcrel_hi12)(t3)
    li	s2, 32
    li	t3, 35
    li	t4, 115
    li	t5, 4
    li	t6, 3
    li	s0, -10
    j	.LBB3_3
.LBB3_1:                                # %bb.emit_byte.i
                                        #   in Loop: Header=BB3_3 Depth=1
    sb	s2, 0(a0)
    addi	a0, a0, 1
.LBB3_2:                                # %bb.next.backedge.i
                                        #   in Loop: Header=BB3_3 Depth=1
    lbu	s2, 0(s3)
    mv	s1, s3
    beqz	s2, .LBB3_17
.LBB3_3:                                # %next.88.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_13 Depth 2
                                        #     Child Loop BB3_15 Depth 2
                                        #     Child Loop BB3_10 Depth 2
    zext.b	s4, s2
    addi	s3, s1, 1
    bne	s4, t3, .LBB3_1
# %bb.4:                                # %next.94.i
                                        #   in Loop: Header=BB3_3 Depth=1
    lbu	s4, 0(s3)
    bne	s4, t4, .LBB3_6
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
    li	s4, 0
    j	.LBB3_8
.LBB3_6:                                # %next.100.i
                                        #   in Loop: Header=BB3_3 Depth=1
    addi	s5, s4, -97
    bgeu	s5, t5, .LBB3_11
# %bb.7:                                # %bb.text_argument.i
                                        #   in Loop: Header=BB3_3 Depth=1
    slli	s5, s5, 3
    add	s5, s5, a1
    lbu	s2, 1(s5)
    lbu	s3, 0(s5)
    lbu	s4, 5(s5)
    lbu	s6, 6(s5)
    lbu	s7, 7(s5)
    lbu	s8, 4(s5)
    lbu	s9, 2(s5)
    lbu	s5, 3(s5)
    slli	s2, s2, 8
    or	s2, s2, s3
    slli	s4, s4, 8
    slli	s6, s6, 16
    slli	s7, s7, 24
    or	s3, s4, s8
    or	s4, s7, s6
    slli	s9, s9, 16
    slli	s5, s5, 24
    or	s5, s5, s9
    or	s3, s4, s3
    or	s2, s5, s2
    slli	s3, s3, 32
    or	s4, s3, s2
.LBB3_8:                                # %bb.text_consumed.i
                                        #   in Loop: Header=BB3_3 Depth=1
    lbu	s2, 0(s4)
    addi	s3, s1, 2
    beqz	s2, .LBB3_2
# %bb.9:                                # %next.136.i.preheader
                                        #   in Loop: Header=BB3_3 Depth=1
    addi	s1, s4, 1
.LBB3_10:                               # %next.136.i
                                        #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    sb	s2, 0(a0)
    addi	a0, a0, 1
    lbu	s2, 0(s1)
    addi	s1, s1, 1
    bnez	s2, .LBB3_10
    j	.LBB3_2
.LBB3_11:                               # %next.106.i
                                        #   in Loop: Header=BB3_3 Depth=1
    addi	s4, s4, -48
    bltu	t6, s4, .LBB3_1
# %bb.12:                               # %next.112.i
                                        #   in Loop: Header=BB3_3 Depth=1
    slli	s4, s4, 3
    add	s4, s4, a1
    lbu	s2, 1(s4)
    lbu	s3, 0(s4)
    lbu	s5, 5(s4)
    lbu	s6, 6(s4)
    lbu	s7, 7(s4)
    lbu	s8, 4(s4)
    lbu	s9, 2(s4)
    lbu	s4, 3(s4)
    slli	s2, s2, 8
    or	s2, s2, s3
    slli	s5, s5, 8
    slli	s6, s6, 16
    slli	s7, s7, 24
    or	s3, s5, s8
    or	s5, s7, s6
    slli	s9, s9, 16
    slli	s4, s4, 24
    or	s4, s4, s9
    or	s3, s5, s3
    or	s2, s4, s2
    slli	s3, s3, 32
    or	s4, s3, s2
    addi	s3, a0, -1
    mv	s2, a0
.LBB3_13:                               # %bb.digit.i.i
                                        #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srli	s5, s4, 1
    srli	s6, s4, 2
    add	s5, s5, s6
    srli	s6, s5, 4
    add	s5, s5, s6
    srli	s6, s5, 8
    add	s5, s5, s6
    srli	s6, s5, 16
    add	s5, s5, s6
    srli	s6, s5, 32
    add	s5, s5, s6
    srli	s6, s5, 3
    mul	s5, s6, s0
    add	s4, s4, s5
    sltiu	s7, s4, 10
    addi	s5, s7, -1
    andi	s8, s5, 246
    mv	s5, s3
    add	s4, s4, s8
    xori	s3, s7, 1
    addi	s7, s4, 48
    add	s4, s6, s3
    sb	s7, 0(s2)
    addi	s2, s2, 1
    addi	s3, s5, 1
    bnez	s4, .LBB3_13
# %bb.14:                               # %bb.reverse.preheader.i.i
                                        #   in Loop: Header=BB3_3 Depth=1
    addi	s3, s2, -1
    bgeu	a0, s3, .LBB3_16
.LBB3_15:                               # %next.63.i.i
                                        #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	s3, s5
    lbu	s4, 1(s5)
    lbu	s5, 0(a0)
    sb	s4, 0(a0)
    addi	a0, a0, 1
    sb	s5, 1(s3)
    addi	s5, s3, -1
    bltu	a0, s3, .LBB3_15
.LBB3_16:                               # %asmx_append_integer.exit.i
                                        #   in Loop: Header=BB3_3 Depth=1
    addi	s3, s1, 2
    mv	a0, s2
    j	.LBB3_2
.LBB3_17:                               # %asmx_render.exit
    li	t3, 0
    sb	zero, 0(a0)
.Lpcrel_hi13:
    auipc	t4, %got_pcrel_hi(load_piece)
    seqz	t5, a2
    ld	t4, %pcrel_lo(.Lpcrel_hi13)(t4)
    add	t5, t5, a2
    li	t6, 35
    li	s0, 115
    li	s1, 4
    li	s2, 3
    li	s3, -10
    j	.LBB3_19
.LBB3_18:                               # %bb.advance
                                        #   in Loop: Header=BB3_19 Depth=1
    addi	t3, t3, 1
    sb	zero, 0(a0)
    beq	t3, t5, .LBB3_73
.LBB3_19:                               # %bb.lanes
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_22 Depth 2
                                        #       Child Loop BB3_32 Depth 3
                                        #       Child Loop BB3_34 Depth 3
                                        #       Child Loop BB3_29 Depth 3
                                        #     Child Loop BB3_40 Depth 2
                                        #       Child Loop BB3_51 Depth 3
                                        #       Child Loop BB3_53 Depth 3
                                        #       Child Loop BB3_47 Depth 3
                                        #     Child Loop BB3_58 Depth 2
                                        #       Child Loop BB3_69 Depth 3
                                        #       Child Loop BB3_71 Depth 3
                                        #       Child Loop BB3_65 Depth 3
    srli	s4, t3, 8
    srli	s5, t3, 16
    srli	s6, t3, 24
    srli	s7, t3, 32
    srli	s8, t3, 40
    srli	s9, t3, 48
    srli	s10, t3, 56
    sb	s7, 12(a1)
    sb	s8, 13(a1)
    sb	s9, 14(a1)
    sb	s10, 15(a1)
    sb	t3, 8(a1)
    sb	s4, 9(a1)
    sb	s5, 10(a1)
    sb	s6, 11(a1)
    sb	a2, 16(a1)
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    sb	a3, 17(a1)
    ld	a3, 40(sp)                      # 8-byte Folded Reload
    sb	a3, 18(a1)
    ld	a3, 32(sp)                      # 8-byte Folded Reload
    sb	a3, 19(a1)
    ld	a3, 24(sp)                      # 8-byte Folded Reload
    sb	a3, 20(a1)
    ld	a3, 16(sp)                      # 8-byte Folded Reload
    sb	a3, 21(a1)
    ld	a3, 8(sp)                       # 8-byte Folded Reload
    sb	a3, 22(a1)
    sb	t2, 23(a1)
    li	s5, 32
    mv	s4, a0
    mv	a0, t4
    j	.LBB3_22
.LBB3_20:                               # %bb.emit_byte.i42
                                        #   in Loop: Header=BB3_22 Depth=2
    sb	s5, 0(s4)
    addi	s4, s4, 1
.LBB3_21:                               # %bb.next.backedge.i45
                                        #   in Loop: Header=BB3_22 Depth=2
    lbu	s5, 0(s6)
    mv	a0, s6
    beqz	s5, .LBB3_36
.LBB3_22:                               # %next.88.i35
                                        #   Parent Loop BB3_19 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB3_32 Depth 3
                                        #       Child Loop BB3_34 Depth 3
                                        #       Child Loop BB3_29 Depth 3
    zext.b	s7, s5
    addi	s6, a0, 1
    bne	s7, t6, .LBB3_20
# %bb.23:                               # %next.94.i53
                                        #   in Loop: Header=BB3_22 Depth=2
    lbu	s7, 0(s6)
    bne	s7, s0, .LBB3_25
# %bb.24:                               #   in Loop: Header=BB3_22 Depth=2
    li	s7, 0
    j	.LBB3_27
.LBB3_25:                               # %next.100.i59
                                        #   in Loop: Header=BB3_22 Depth=2
    addi	s8, s7, -97
    bgeu	s8, s1, .LBB3_30
# %bb.26:                               # %bb.text_argument.i111
                                        #   in Loop: Header=BB3_22 Depth=2
    slli	s8, s8, 3
    add	s8, s8, a1
    lbu	s5, 1(s8)
    lbu	s6, 0(s8)
    lbu	s7, 5(s8)
    lbu	s9, 6(s8)
    lbu	s10, 7(s8)
    lbu	s11, 4(s8)
    lbu	ra, 2(s8)
    lbu	s8, 3(s8)
    slli	s5, s5, 8
    or	s5, s5, s6
    slli	s7, s7, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s7, s11
    or	s7, s10, s9
    slli	ra, ra, 16
    slli	s8, s8, 24
    or	s8, s8, ra
    or	s6, s7, s6
    or	s5, s8, s5
    slli	s6, s6, 32
    or	s7, s6, s5
.LBB3_27:                               # %bb.text_consumed.i116
                                        #   in Loop: Header=BB3_22 Depth=2
    lbu	s5, 0(s7)
    addi	s6, a0, 2
    beqz	s5, .LBB3_21
# %bb.28:                               # %next.136.i123.preheader
                                        #   in Loop: Header=BB3_22 Depth=2
    addi	a0, s7, 1
.LBB3_29:                               # %next.136.i123
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    sb	s5, 0(s4)
    addi	s4, s4, 1
    lbu	s5, 0(a0)
    addi	a0, a0, 1
    bnez	s5, .LBB3_29
    j	.LBB3_21
.LBB3_30:                               # %next.106.i62
                                        #   in Loop: Header=BB3_22 Depth=2
    addi	s7, s7, -48
    bltu	s2, s7, .LBB3_20
# %bb.31:                               # %next.112.i65
                                        #   in Loop: Header=BB3_22 Depth=2
    slli	s7, s7, 3
    add	s7, s7, a1
    lbu	s5, 1(s7)
    lbu	s6, 0(s7)
    lbu	s8, 5(s7)
    lbu	s9, 6(s7)
    lbu	s10, 7(s7)
    lbu	s11, 4(s7)
    lbu	ra, 2(s7)
    lbu	s7, 3(s7)
    slli	s5, s5, 8
    or	s5, s5, s6
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s8, s11
    or	s8, s10, s9
    slli	ra, ra, 16
    slli	s7, s7, 24
    or	s7, s7, ra
    or	s6, s8, s6
    or	s5, s7, s5
    slli	s6, s6, 32
    or	s7, s6, s5
    addi	s6, s4, -1
    mv	s5, s4
.LBB3_32:                               # %bb.digit.i.i70
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    srli	s8, s7, 1
    srli	s9, s7, 2
    add	s8, s8, s9
    srli	s9, s8, 4
    add	s8, s8, s9
    srli	s9, s8, 8
    add	s8, s8, s9
    srli	s9, s8, 16
    add	s8, s8, s9
    srli	s9, s8, 32
    add	s8, s8, s9
    srli	s9, s8, 3
    mul	s8, s9, s3
    add	s7, s7, s8
    sltiu	s10, s7, 10
    addi	s8, s10, -1
    andi	s11, s8, 246
    mv	s8, s6
    add	s7, s7, s11
    xori	s6, s10, 1
    addi	s10, s7, 48
    add	s7, s9, s6
    sb	s10, 0(s5)
    addi	s5, s5, 1
    addi	s6, s8, 1
    bnez	s7, .LBB3_32
# %bb.33:                               # %bb.reverse.preheader.i.i97
                                        #   in Loop: Header=BB3_22 Depth=2
    addi	s6, s5, -1
    bgeu	s4, s6, .LBB3_35
.LBB3_34:                               # %next.63.i.i101
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    mv	s6, s8
    lbu	s7, 1(s8)
    lbu	s8, 0(s4)
    sb	s7, 0(s4)
    addi	s4, s4, 1
    sb	s8, 1(s6)
    addi	s8, s6, -1
    bltu	s4, s6, .LBB3_34
.LBB3_35:                               # %asmx_append_integer.exit.i99
                                        #   in Loop: Header=BB3_22 Depth=2
    addi	s6, a0, 2
    mv	s4, s5
    j	.LBB3_21
.LBB3_36:                               # %asmx_render.exit134
                                        #   in Loop: Header=BB3_19 Depth=1
    sb	zero, 0(s4)
    beqz	t3, .LBB3_55
# %bb.37:                               # %bb.merge
                                        #   in Loop: Header=BB3_19 Depth=1
    slli	a0, t3, 3
    srli	s5, t3, 5
    srli	s6, t3, 13
    srli	s7, t3, 21
    srli	s8, t3, 29
    srli	s9, t3, 37
    srli	s10, t3, 45
    srli	s11, t3, 53
    addi	ra, t3, -1
    srli	a4, ra, 8
    srli	a3, ra, 16
    srli	a5, ra, 24
    srli	a6, ra, 32
    srli	a7, ra, 40
    srli	t0, ra, 48
    srli	t1, ra, 56
    sb	s8, 20(a1)
    sb	s9, 21(a1)
    sb	s10, 22(a1)
    sb	s11, 23(a1)
    sb	a0, 16(a1)
    sb	s5, 17(a1)
    sb	s6, 18(a1)
    sb	s7, 19(a1)
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(load_combine)
    ld	s5, %pcrel_lo(.Lpcrel_hi15)(a0)
    sb	a6, 28(a1)
    sb	a7, 29(a1)
    sb	t0, 30(a1)
    sb	t1, 31(a1)
    sb	ra, 24(a1)
    sb	a4, 25(a1)
    sb	a3, 26(a1)
    sb	a5, 27(a1)
    li	s7, 32
    j	.LBB3_40
.LBB3_38:                               # %bb.emit_byte.i242
                                        #   in Loop: Header=BB3_40 Depth=2
    sb	s7, 0(s4)
    addi	a0, s4, 1
.LBB3_39:                               # %bb.next.backedge.i245
                                        #   in Loop: Header=BB3_40 Depth=2
    lbu	s7, 0(s6)
    mv	s4, a0
    mv	s5, s6
    beqz	s7, .LBB3_18
.LBB3_40:                               # %next.88.i235
                                        #   Parent Loop BB3_19 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB3_51 Depth 3
                                        #       Child Loop BB3_53 Depth 3
                                        #       Child Loop BB3_47 Depth 3
    zext.b	a0, s7
    addi	s6, s5, 1
    bne	a0, t6, .LBB3_38
# %bb.41:                               # %next.94.i253
                                        #   in Loop: Header=BB3_40 Depth=2
    lbu	a0, 0(s6)
    bne	a0, s0, .LBB3_43
# %bb.42:                               #   in Loop: Header=BB3_40 Depth=2
    li	s7, 0
    j	.LBB3_45
.LBB3_43:                               # %next.100.i259
                                        #   in Loop: Header=BB3_40 Depth=2
    addi	s8, a0, -97
    bgeu	s8, s1, .LBB3_49
# %bb.44:                               # %bb.text_argument.i311
                                        #   in Loop: Header=BB3_40 Depth=2
    slli	s8, s8, 3
    add	s8, s8, a1
    lbu	a0, 1(s8)
    lbu	a3, 0(s8)
    lbu	a4, 5(s8)
    lbu	a5, 6(s8)
    lbu	a6, 7(s8)
    lbu	a7, 4(s8)
    lbu	t0, 2(s8)
    lbu	t1, 3(s8)
    slli	a0, a0, 8
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a0, a0, a5
    slli	a3, a3, 32
    or	s7, a3, a0
.LBB3_45:                               # %bb.text_consumed.i316
                                        #   in Loop: Header=BB3_40 Depth=2
    lbu	a0, 0(s7)
    addi	s6, s5, 2
    beqz	a0, .LBB3_48
# %bb.46:                               # %next.136.i323.preheader
                                        #   in Loop: Header=BB3_40 Depth=2
    addi	s5, s7, 1
.LBB3_47:                               # %next.136.i323
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_40 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    sb	a0, 0(s4)
    addi	s4, s4, 1
    lbu	a0, 0(s5)
    addi	s5, s5, 1
    bnez	a0, .LBB3_47
.LBB3_48:                               #   in Loop: Header=BB3_40 Depth=2
    mv	a0, s4
    j	.LBB3_39
.LBB3_49:                               # %next.106.i262
                                        #   in Loop: Header=BB3_40 Depth=2
    addi	a0, a0, -48
    bltu	s2, a0, .LBB3_38
# %bb.50:                               # %next.112.i265
                                        #   in Loop: Header=BB3_40 Depth=2
    slli	a0, a0, 3
    add	a0, a0, a1
    lbu	a3, 1(a0)
    lbu	a4, 0(a0)
    lbu	a5, 5(a0)
    lbu	a6, 6(a0)
    lbu	a7, 7(a0)
    lbu	t0, 4(a0)
    lbu	t1, 2(a0)
    lbu	a0, 3(a0)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a0, a0, 24
    or	a0, a0, t1
    or	a4, a4, a5
    or	a0, a0, a3
    slli	a4, a4, 32
    or	s7, a4, a0
    addi	s6, s4, -1
    mv	a0, s4
.LBB3_51:                               # %bb.digit.i.i270
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_40 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    srli	a3, s7, 1
    srli	a4, s7, 2
    add	a3, a3, a4
    srli	a4, a3, 4
    add	a3, a3, a4
    srli	a4, a3, 8
    add	a3, a3, a4
    srli	a4, a3, 16
    add	a3, a3, a4
    srli	a4, a3, 32
    add	a3, a3, a4
    srli	a3, a3, 3
    mul	a4, a3, s3
    add	a4, a4, s7
    sltiu	a5, a4, 10
    addi	a6, a5, -1
    andi	a6, a6, 246
    mv	s8, s6
    add	a4, a4, a6
    xori	s7, a5, 1
    addi	a4, a4, 48
    add	s7, s7, a3
    sb	a4, 0(a0)
    addi	a0, a0, 1
    addi	s6, s6, 1
    bnez	s7, .LBB3_51
# %bb.52:                               # %bb.reverse.preheader.i.i297
                                        #   in Loop: Header=BB3_40 Depth=2
    addi	a3, a0, -1
    bgeu	s4, a3, .LBB3_54
.LBB3_53:                               # %next.63.i.i301
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_40 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    mv	a3, s8
    lbu	a4, 1(s8)
    lbu	a5, 0(s4)
    sb	a4, 0(s4)
    addi	s4, s4, 1
    sb	a5, 1(s8)
    addi	s8, s8, -1
    bltu	s4, a3, .LBB3_53
.LBB3_54:                               # %asmx_append_integer.exit.i299
                                        #   in Loop: Header=BB3_40 Depth=2
    addi	s6, s5, 2
    j	.LBB3_39
.LBB3_55:                               # %next.88.i135.preheader
                                        #   in Loop: Header=BB3_19 Depth=1
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(load_low)
    ld	s5, %pcrel_lo(.Lpcrel_hi14)(a0)
    li	s7, 32
    j	.LBB3_58
.LBB3_56:                               # %bb.emit_byte.i142
                                        #   in Loop: Header=BB3_58 Depth=2
    sb	s7, 0(s4)
    addi	a0, s4, 1
.LBB3_57:                               # %bb.next.backedge.i145
                                        #   in Loop: Header=BB3_58 Depth=2
    lbu	s7, 0(s6)
    mv	s4, a0
    mv	s5, s6
    beqz	s7, .LBB3_18
.LBB3_58:                               # %next.88.i135
                                        #   Parent Loop BB3_19 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB3_69 Depth 3
                                        #       Child Loop BB3_71 Depth 3
                                        #       Child Loop BB3_65 Depth 3
    zext.b	a0, s7
    addi	s6, s5, 1
    bne	a0, t6, .LBB3_56
# %bb.59:                               # %next.94.i153
                                        #   in Loop: Header=BB3_58 Depth=2
    lbu	a0, 0(s6)
    bne	a0, s0, .LBB3_61
# %bb.60:                               #   in Loop: Header=BB3_58 Depth=2
    li	s7, 0
    j	.LBB3_63
.LBB3_61:                               # %next.100.i159
                                        #   in Loop: Header=BB3_58 Depth=2
    addi	s8, a0, -97
    bgeu	s8, s1, .LBB3_67
# %bb.62:                               # %bb.text_argument.i211
                                        #   in Loop: Header=BB3_58 Depth=2
    slli	s8, s8, 3
    add	s8, s8, a1
    lbu	a0, 1(s8)
    lbu	s6, 0(s8)
    lbu	s7, 5(s8)
    lbu	s9, 6(s8)
    lbu	s10, 7(s8)
    lbu	s11, 4(s8)
    lbu	ra, 2(s8)
    lbu	s8, 3(s8)
    slli	a0, a0, 8
    or	a0, a0, s6
    slli	s7, s7, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s7, s11
    or	s7, s10, s9
    slli	ra, ra, 16
    slli	s8, s8, 24
    or	s8, s8, ra
    or	s6, s7, s6
    or	a0, s8, a0
    slli	s6, s6, 32
    or	s7, s6, a0
.LBB3_63:                               # %bb.text_consumed.i216
                                        #   in Loop: Header=BB3_58 Depth=2
    lbu	a0, 0(s7)
    addi	s6, s5, 2
    beqz	a0, .LBB3_66
# %bb.64:                               # %next.136.i223.preheader
                                        #   in Loop: Header=BB3_58 Depth=2
    addi	s5, s7, 1
.LBB3_65:                               # %next.136.i223
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_58 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    sb	a0, 0(s4)
    addi	s4, s4, 1
    lbu	a0, 0(s5)
    addi	s5, s5, 1
    bnez	a0, .LBB3_65
.LBB3_66:                               #   in Loop: Header=BB3_58 Depth=2
    mv	a0, s4
    j	.LBB3_57
.LBB3_67:                               # %next.106.i162
                                        #   in Loop: Header=BB3_58 Depth=2
    addi	a0, a0, -48
    bltu	s2, a0, .LBB3_56
# %bb.68:                               # %next.112.i165
                                        #   in Loop: Header=BB3_58 Depth=2
    slli	a0, a0, 3
    add	a0, a0, a1
    lbu	s6, 1(a0)
    lbu	s7, 0(a0)
    lbu	s8, 5(a0)
    lbu	s9, 6(a0)
    lbu	s10, 7(a0)
    lbu	s11, 4(a0)
    lbu	ra, 2(a0)
    lbu	a0, 3(a0)
    slli	s6, s6, 8
    or	s6, s6, s7
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s7, s8, s11
    or	s8, s10, s9
    slli	ra, ra, 16
    slli	a0, a0, 24
    or	a0, a0, ra
    or	s7, s8, s7
    or	a0, a0, s6
    slli	s7, s7, 32
    or	s7, s7, a0
    addi	s6, s4, -1
    mv	a0, s4
.LBB3_69:                               # %bb.digit.i.i170
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_58 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    srli	s8, s7, 1
    srli	s9, s7, 2
    add	s8, s8, s9
    srli	s9, s8, 4
    add	s8, s8, s9
    srli	s9, s8, 8
    add	s8, s8, s9
    srli	s9, s8, 16
    add	s8, s8, s9
    srli	s9, s8, 32
    add	s8, s8, s9
    srli	s9, s8, 3
    mul	s8, s9, s3
    add	s7, s7, s8
    sltiu	s10, s7, 10
    addi	s8, s10, -1
    andi	s11, s8, 246
    mv	s8, s6
    add	s7, s7, s11
    xori	s6, s10, 1
    addi	s10, s7, 48
    add	s7, s9, s6
    sb	s10, 0(a0)
    addi	a0, a0, 1
    addi	s6, s8, 1
    bnez	s7, .LBB3_69
# %bb.70:                               # %bb.reverse.preheader.i.i197
                                        #   in Loop: Header=BB3_58 Depth=2
    addi	s6, a0, -1
    bgeu	s4, s6, .LBB3_72
.LBB3_71:                               # %next.63.i.i201
                                        #   Parent Loop BB3_19 Depth=1
                                        #     Parent Loop BB3_58 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    mv	s6, s8
    lbu	s7, 1(s8)
    lbu	s8, 0(s4)
    sb	s7, 0(s4)
    addi	s4, s4, 1
    sb	s8, 1(s6)
    addi	s8, s6, -1
    bltu	s4, s6, .LBB3_71
.LBB3_72:                               # %asmx_append_integer.exit.i199
                                        #   in Loop: Header=BB3_58 Depth=2
    addi	s6, s5, 2
    j	.LBB3_57
.LBB3_73:                               # %next.259
    ld	a3, 0(sp)                       # 8-byte Folded Reload
    beqz	a3, .LBB3_92
# %bb.74:                               # %bb.sign_extend
    slli	a2, a2, 3
    li	a3, 64
    sub	a3, a3, a2
    srli	a2, a3, 8
    srli	a4, a3, 16
    srli	a5, a3, 24
    srli	a6, a3, 32
    srli	a7, a3, 40
    srli	t0, a3, 48
    srli	t1, a3, 56
    sb	a6, 20(a1)
    sb	a7, 21(a1)
    sb	t0, 22(a1)
    sb	t1, 23(a1)
.Lpcrel_hi17:
    auipc	a6, %got_pcrel_hi(load_signed)
    sb	a3, 16(a1)
    sb	a2, 17(a1)
    sb	a4, 18(a1)
    sb	a5, 19(a1)
    ld	t0, %pcrel_lo(.Lpcrel_hi17)(a6)
    li	t2, 32
    li	a3, 35
    li	a4, 115
    li	a5, 4
    li	a6, 3
    li	a7, -10
    j	.LBB3_77
.LBB3_75:                               # %bb.emit_byte.i442
                                        #   in Loop: Header=BB3_77 Depth=1
    sb	t2, 0(a0)
    addi	a2, a0, 1
.LBB3_76:                               # %bb.next.backedge.i445
                                        #   in Loop: Header=BB3_77 Depth=1
    lbu	t2, 0(t1)
    mv	a0, a2
    mv	t0, t1
    beqz	t2, .LBB3_110
.LBB3_77:                               # %next.88.i435
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_88 Depth 2
                                        #     Child Loop BB3_90 Depth 2
                                        #     Child Loop BB3_84 Depth 2
    zext.b	a2, t2
    addi	t1, t0, 1
    bne	a2, a3, .LBB3_75
# %bb.78:                               # %next.94.i453
                                        #   in Loop: Header=BB3_77 Depth=1
    lbu	a2, 0(t1)
    bne	a2, a4, .LBB3_80
# %bb.79:                               #   in Loop: Header=BB3_77 Depth=1
    li	t2, 0
    j	.LBB3_82
.LBB3_80:                               # %next.100.i459
                                        #   in Loop: Header=BB3_77 Depth=1
    addi	t3, a2, -97
    bgeu	t3, a5, .LBB3_86
# %bb.81:                               # %bb.text_argument.i511
                                        #   in Loop: Header=BB3_77 Depth=1
    slli	t3, t3, 3
    add	t3, t3, a1
    lbu	a2, 1(t3)
    lbu	t1, 0(t3)
    lbu	t2, 5(t3)
    lbu	t4, 6(t3)
    lbu	t5, 7(t3)
    lbu	t6, 4(t3)
    lbu	s0, 2(t3)
    lbu	t3, 3(t3)
    slli	a2, a2, 8
    or	a2, a2, t1
    slli	t2, t2, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t2, t6
    or	t2, t5, t4
    slli	s0, s0, 16
    slli	t3, t3, 24
    or	t3, t3, s0
    or	t1, t2, t1
    or	a2, t3, a2
    slli	t1, t1, 32
    or	t2, t1, a2
.LBB3_82:                               # %bb.text_consumed.i516
                                        #   in Loop: Header=BB3_77 Depth=1
    lbu	a2, 0(t2)
    addi	t1, t0, 2
    beqz	a2, .LBB3_85
# %bb.83:                               # %next.136.i523.preheader
                                        #   in Loop: Header=BB3_77 Depth=1
    addi	t0, t2, 1
.LBB3_84:                               # %next.136.i523
                                        #   Parent Loop BB3_77 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    sb	a2, 0(a0)
    addi	a0, a0, 1
    lbu	a2, 0(t0)
    addi	t0, t0, 1
    bnez	a2, .LBB3_84
.LBB3_85:                               #   in Loop: Header=BB3_77 Depth=1
    mv	a2, a0
    j	.LBB3_76
.LBB3_86:                               # %next.106.i462
                                        #   in Loop: Header=BB3_77 Depth=1
    addi	a2, a2, -48
    bltu	a6, a2, .LBB3_75
# %bb.87:                               # %next.112.i465
                                        #   in Loop: Header=BB3_77 Depth=1
    slli	a2, a2, 3
    add	a2, a2, a1
    lbu	t1, 1(a2)
    lbu	t2, 0(a2)
    lbu	t3, 5(a2)
    lbu	t4, 6(a2)
    lbu	t5, 7(a2)
    lbu	t6, 4(a2)
    lbu	s0, 2(a2)
    lbu	a2, 3(a2)
    slli	t1, t1, 8
    or	t1, t1, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    slli	s0, s0, 16
    slli	a2, a2, 24
    or	a2, a2, s0
    or	t2, t3, t2
    or	a2, a2, t1
    slli	t2, t2, 32
    or	t2, t2, a2
    addi	t1, a0, -1
    mv	a2, a0
.LBB3_88:                               # %bb.digit.i.i470
                                        #   Parent Loop BB3_77 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srli	t3, t2, 1
    srli	t4, t2, 2
    add	t3, t3, t4
    srli	t4, t3, 4
    add	t3, t3, t4
    srli	t4, t3, 8
    add	t3, t3, t4
    srli	t4, t3, 16
    add	t3, t3, t4
    srli	t4, t3, 32
    add	t3, t3, t4
    srli	t4, t3, 3
    mul	t3, t4, a7
    add	t2, t2, t3
    sltiu	t5, t2, 10
    addi	t3, t5, -1
    andi	t6, t3, 246
    mv	t3, t1
    add	t2, t2, t6
    xori	t1, t5, 1
    addi	t5, t2, 48
    add	t2, t4, t1
    sb	t5, 0(a2)
    addi	a2, a2, 1
    addi	t1, t3, 1
    bnez	t2, .LBB3_88
# %bb.89:                               # %bb.reverse.preheader.i.i497
                                        #   in Loop: Header=BB3_77 Depth=1
    addi	t1, a2, -1
    bgeu	a0, t1, .LBB3_91
.LBB3_90:                               # %next.63.i.i501
                                        #   Parent Loop BB3_77 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	t1, t3
    lbu	t2, 1(t3)
    lbu	t3, 0(a0)
    sb	t2, 0(a0)
    addi	a0, a0, 1
    sb	t3, 1(t1)
    addi	t3, t1, -1
    bltu	a0, t1, .LBB3_90
.LBB3_91:                               # %asmx_append_integer.exit.i499
                                        #   in Loop: Header=BB3_77 Depth=1
    addi	t1, t0, 2
    j	.LBB3_76
.LBB3_92:                               # %next.88.i335.preheader
.Lpcrel_hi16:
    auipc	a2, %got_pcrel_hi(load_result)
    ld	t0, %pcrel_lo(.Lpcrel_hi16)(a2)
    li	t2, 32
    li	a3, 35
    li	a4, 115
    li	a5, 4
    li	a6, 3
    li	a7, -10
    j	.LBB3_95
.LBB3_93:                               # %bb.emit_byte.i342
                                        #   in Loop: Header=BB3_95 Depth=1
    sb	t2, 0(a0)
    addi	a2, a0, 1
.LBB3_94:                               # %bb.next.backedge.i345
                                        #   in Loop: Header=BB3_95 Depth=1
    lbu	t2, 0(t1)
    mv	a0, a2
    mv	t0, t1
    beqz	t2, .LBB3_110
.LBB3_95:                               # %next.88.i335
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_106 Depth 2
                                        #     Child Loop BB3_108 Depth 2
                                        #     Child Loop BB3_102 Depth 2
    zext.b	a2, t2
    addi	t1, t0, 1
    bne	a2, a3, .LBB3_93
# %bb.96:                               # %next.94.i353
                                        #   in Loop: Header=BB3_95 Depth=1
    lbu	a2, 0(t1)
    bne	a2, a4, .LBB3_98
# %bb.97:                               #   in Loop: Header=BB3_95 Depth=1
    li	t2, 0
    j	.LBB3_100
.LBB3_98:                               # %next.100.i359
                                        #   in Loop: Header=BB3_95 Depth=1
    addi	t3, a2, -97
    bgeu	t3, a5, .LBB3_104
# %bb.99:                               # %bb.text_argument.i411
                                        #   in Loop: Header=BB3_95 Depth=1
    slli	t3, t3, 3
    add	t3, t3, a1
    lbu	a2, 1(t3)
    lbu	t1, 0(t3)
    lbu	t2, 5(t3)
    lbu	t4, 6(t3)
    lbu	t5, 7(t3)
    lbu	t6, 4(t3)
    lbu	s0, 2(t3)
    lbu	t3, 3(t3)
    slli	a2, a2, 8
    or	a2, a2, t1
    slli	t2, t2, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t2, t6
    or	t2, t5, t4
    slli	s0, s0, 16
    slli	t3, t3, 24
    or	t3, t3, s0
    or	t1, t2, t1
    or	a2, t3, a2
    slli	t1, t1, 32
    or	t2, t1, a2
.LBB3_100:                              # %bb.text_consumed.i416
                                        #   in Loop: Header=BB3_95 Depth=1
    lbu	a2, 0(t2)
    addi	t1, t0, 2
    beqz	a2, .LBB3_103
# %bb.101:                              # %next.136.i423.preheader
                                        #   in Loop: Header=BB3_95 Depth=1
    addi	t0, t2, 1
.LBB3_102:                              # %next.136.i423
                                        #   Parent Loop BB3_95 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    sb	a2, 0(a0)
    addi	a0, a0, 1
    lbu	a2, 0(t0)
    addi	t0, t0, 1
    bnez	a2, .LBB3_102
.LBB3_103:                              #   in Loop: Header=BB3_95 Depth=1
    mv	a2, a0
    j	.LBB3_94
.LBB3_104:                              # %next.106.i362
                                        #   in Loop: Header=BB3_95 Depth=1
    addi	a2, a2, -48
    bltu	a6, a2, .LBB3_93
# %bb.105:                              # %next.112.i365
                                        #   in Loop: Header=BB3_95 Depth=1
    slli	a2, a2, 3
    add	a2, a2, a1
    lbu	t1, 1(a2)
    lbu	t2, 0(a2)
    lbu	t3, 5(a2)
    lbu	t4, 6(a2)
    lbu	t5, 7(a2)
    lbu	t6, 4(a2)
    lbu	s0, 2(a2)
    lbu	a2, 3(a2)
    slli	t1, t1, 8
    or	t1, t1, t2
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t2, t3, t6
    or	t3, t5, t4
    slli	s0, s0, 16
    slli	a2, a2, 24
    or	a2, a2, s0
    or	t2, t3, t2
    or	a2, a2, t1
    slli	t2, t2, 32
    or	t2, t2, a2
    addi	t1, a0, -1
    mv	a2, a0
.LBB3_106:                              # %bb.digit.i.i370
                                        #   Parent Loop BB3_95 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srli	t3, t2, 1
    srli	t4, t2, 2
    add	t3, t3, t4
    srli	t4, t3, 4
    add	t3, t3, t4
    srli	t4, t3, 8
    add	t3, t3, t4
    srli	t4, t3, 16
    add	t3, t3, t4
    srli	t4, t3, 32
    add	t3, t3, t4
    srli	t4, t3, 3
    mul	t3, t4, a7
    add	t2, t2, t3
    sltiu	t5, t2, 10
    addi	t3, t5, -1
    andi	t6, t3, 246
    mv	t3, t1
    add	t2, t2, t6
    xori	t1, t5, 1
    addi	t5, t2, 48
    add	t2, t4, t1
    sb	t5, 0(a2)
    addi	a2, a2, 1
    addi	t1, t3, 1
    bnez	t2, .LBB3_106
# %bb.107:                              # %bb.reverse.preheader.i.i397
                                        #   in Loop: Header=BB3_95 Depth=1
    addi	t1, a2, -1
    bgeu	a0, t1, .LBB3_109
.LBB3_108:                              # %next.63.i.i401
                                        #   Parent Loop BB3_95 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	t1, t3
    lbu	t2, 1(t3)
    lbu	t3, 0(a0)
    sb	t2, 0(a0)
    addi	a0, a0, 1
    sb	t3, 1(t1)
    addi	t3, t1, -1
    bltu	a0, t1, .LBB3_108
.LBB3_109:                              # %asmx_append_integer.exit.i399
                                        #   in Loop: Header=BB3_95 Depth=1
    addi	t1, t0, 2
    j	.LBB3_94
.LBB3_110:                              # %common.ret
    mv	a0, a2
    sb	zero, 0(a2)
    ld	ra, 152(sp)                     # 8-byte Folded Reload
    ld	s0, 144(sp)                     # 8-byte Folded Reload
    ld	s1, 136(sp)                     # 8-byte Folded Reload
    ld	s2, 128(sp)                     # 8-byte Folded Reload
    ld	s3, 120(sp)                     # 8-byte Folded Reload
    ld	s4, 112(sp)                     # 8-byte Folded Reload
    ld	s5, 104(sp)                     # 8-byte Folded Reload
    ld	s6, 96(sp)                      # 8-byte Folded Reload
    ld	s7, 88(sp)                      # 8-byte Folded Reload
    ld	s8, 80(sp)                      # 8-byte Folded Reload
    ld	s9, 72(sp)                      # 8-byte Folded Reload
    ld	s10, 64(sp)                     # 8-byte Folded Reload
    ld	s11, 56(sp)                     # 8-byte Folded Reload
    addi	sp, sp, 160
    ret
.Lfunc_end3:
    .size	asmx_render_load, .Lfunc_end3-asmx_render_load
                                        # -- End function
    .globl	asmx_render_store               # -- Begin function asmx_render_store
    .p2align	1
    .type	asmx_render_store,@function
asmx_render_store:                      # @asmx_render_store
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
    li	a5, 0
    srli	a6, a3, 8
    srli	a7, a3, 16
    srli	t0, a3, 24
    srli	t1, a3, 32
    srli	t2, a3, 40
    srli	t3, a3, 48
    srli	t4, a3, 56
    sb	t1, 4(a1)
    sb	t2, 5(a1)
    sb	t3, 6(a1)
    sb	t4, 7(a1)
    sb	a3, 0(a1)
    sb	a6, 1(a1)
    sb	a7, 2(a1)
    sb	t0, 3(a1)
    srli	a3, a2, 8
    srli	a6, a2, 16
    srli	a7, a2, 24
    srli	t0, a2, 32
    srli	t1, a2, 40
    srli	t2, a2, 48
    srli	t3, a2, 56
.Lpcrel_hi18:
    auipc	t4, %got_pcrel_hi(store_piece)
    seqz	t5, a2
    ld	t4, %pcrel_lo(.Lpcrel_hi18)(t4)
    add	t5, t5, a2
    li	t6, 35
    li	s0, 115
    li	s1, 4
    li	s2, 3
    li	s3, -10
    j	.LBB4_2
.LBB4_1:                                # %bb.advance
                                        #   in Loop: Header=BB4_2 Depth=1
    addi	a5, a5, 1
    sb	zero, 0(a0)
    beq	a5, t5, .LBB4_55
.LBB4_2:                                # %bb.lanes
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_5 Depth 2
                                        #       Child Loop BB4_14 Depth 3
                                        #       Child Loop BB4_16 Depth 3
                                        #       Child Loop BB4_11 Depth 3
                                        #     Child Loop BB4_22 Depth 2
                                        #       Child Loop BB4_33 Depth 3
                                        #       Child Loop BB4_35 Depth 3
                                        #       Child Loop BB4_29 Depth 3
                                        #     Child Loop BB4_40 Depth 2
                                        #       Child Loop BB4_51 Depth 3
                                        #       Child Loop BB4_53 Depth 3
                                        #       Child Loop BB4_47 Depth 3
    srli	s4, a5, 8
    srli	s5, a5, 16
    srli	s6, a5, 24
    srli	s7, a5, 32
    srli	s8, a5, 40
    srli	s9, a5, 48
    srli	s10, a5, 56
    sb	s7, 12(a1)
    sb	s8, 13(a1)
    sb	s9, 14(a1)
    sb	s10, 15(a1)
    sb	a5, 8(a1)
    sb	s4, 9(a1)
    sb	s5, 10(a1)
    sb	s6, 11(a1)
    slli	s4, a5, 3
    srli	s5, a5, 5
    srli	s6, a5, 13
    srli	s7, a5, 21
    srli	s8, a5, 29
    srli	s9, a5, 37
    srli	s10, a5, 45
    srli	s11, a5, 53
    sb	s8, 20(a1)
    sb	s9, 21(a1)
    sb	s10, 22(a1)
    sb	s11, 23(a1)
    sb	s4, 16(a1)
    sb	s5, 17(a1)
    sb	s6, 18(a1)
    sb	s7, 19(a1)
    li	s5, 32
    mv	s4, a0
    mv	a0, t4
    j	.LBB4_5
.LBB4_3:                                # %bb.emit_byte.i
                                        #   in Loop: Header=BB4_5 Depth=2
    sb	s5, 0(s4)
    addi	s4, s4, 1
.LBB4_4:                                # %bb.next.backedge.i
                                        #   in Loop: Header=BB4_5 Depth=2
    lbu	s5, 0(s6)
    mv	a0, s6
    beqz	s5, .LBB4_18
.LBB4_5:                                # %next.88.i
                                        #   Parent Loop BB4_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_14 Depth 3
                                        #       Child Loop BB4_16 Depth 3
                                        #       Child Loop BB4_11 Depth 3
    zext.b	s7, s5
    addi	s6, a0, 1
    bne	s7, t6, .LBB4_3
# %bb.6:                                # %next.94.i
                                        #   in Loop: Header=BB4_5 Depth=2
    lbu	s8, 0(s6)
    mv	s7, a4
    beq	s8, s0, .LBB4_9
# %bb.7:                                # %next.100.i
                                        #   in Loop: Header=BB4_5 Depth=2
    addi	s7, s8, -97
    bgeu	s7, s1, .LBB4_12
# %bb.8:                                # %bb.text_argument.i
                                        #   in Loop: Header=BB4_5 Depth=2
    slli	s7, s7, 3
    add	s7, s7, a1
    lbu	s5, 1(s7)
    lbu	s6, 0(s7)
    lbu	s8, 5(s7)
    lbu	s9, 6(s7)
    lbu	s10, 7(s7)
    lbu	s11, 4(s7)
    lbu	ra, 2(s7)
    lbu	s7, 3(s7)
    slli	s5, s5, 8
    or	s5, s5, s6
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s8, s11
    or	s8, s10, s9
    slli	ra, ra, 16
    slli	s7, s7, 24
    or	s7, s7, ra
    or	s6, s8, s6
    or	s5, s7, s5
    slli	s6, s6, 32
    or	s7, s6, s5
.LBB4_9:                                # %bb.text_consumed.i
                                        #   in Loop: Header=BB4_5 Depth=2
    lbu	s5, 0(s7)
    addi	s6, a0, 2
    beqz	s5, .LBB4_4
# %bb.10:                               # %next.136.i.preheader
                                        #   in Loop: Header=BB4_5 Depth=2
    addi	a0, s7, 1
.LBB4_11:                               # %next.136.i
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    sb	s5, 0(s4)
    addi	s4, s4, 1
    lbu	s5, 0(a0)
    addi	a0, a0, 1
    bnez	s5, .LBB4_11
    j	.LBB4_4
.LBB4_12:                               # %next.106.i
                                        #   in Loop: Header=BB4_5 Depth=2
    addi	s7, s8, -48
    bltu	s2, s7, .LBB4_3
# %bb.13:                               # %next.112.i
                                        #   in Loop: Header=BB4_5 Depth=2
    slli	s7, s7, 3
    add	s7, s7, a1
    lbu	s5, 1(s7)
    lbu	s6, 0(s7)
    lbu	s8, 5(s7)
    lbu	s9, 6(s7)
    lbu	s10, 7(s7)
    lbu	s11, 4(s7)
    lbu	ra, 2(s7)
    lbu	s7, 3(s7)
    slli	s5, s5, 8
    or	s5, s5, s6
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s8, s11
    or	s8, s10, s9
    slli	ra, ra, 16
    slli	s7, s7, 24
    or	s7, s7, ra
    or	s6, s8, s6
    or	s5, s7, s5
    slli	s6, s6, 32
    or	s7, s6, s5
    addi	s6, s4, -1
    mv	s5, s4
.LBB4_14:                               # %bb.digit.i.i
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    srli	s8, s7, 1
    srli	s9, s7, 2
    add	s8, s8, s9
    srli	s9, s8, 4
    add	s8, s8, s9
    srli	s9, s8, 8
    add	s8, s8, s9
    srli	s9, s8, 16
    add	s8, s8, s9
    srli	s9, s8, 32
    add	s8, s8, s9
    srli	s9, s8, 3
    mul	s8, s9, s3
    add	s7, s7, s8
    sltiu	s10, s7, 10
    addi	s8, s10, -1
    andi	s11, s8, 246
    mv	s8, s6
    add	s7, s7, s11
    xori	s6, s10, 1
    addi	s10, s7, 48
    add	s7, s9, s6
    sb	s10, 0(s5)
    addi	s5, s5, 1
    addi	s6, s8, 1
    bnez	s7, .LBB4_14
# %bb.15:                               # %bb.reverse.preheader.i.i
                                        #   in Loop: Header=BB4_5 Depth=2
    addi	s6, s5, -1
    bgeu	s4, s6, .LBB4_17
.LBB4_16:                               # %next.63.i.i
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    mv	s6, s8
    lbu	s7, 1(s8)
    lbu	s8, 0(s4)
    sb	s7, 0(s4)
    addi	s4, s4, 1
    sb	s8, 1(s6)
    addi	s8, s6, -1
    bltu	s4, s6, .LBB4_16
.LBB4_17:                               # %asmx_append_integer.exit.i
                                        #   in Loop: Header=BB4_5 Depth=2
    addi	s6, a0, 2
    mv	s4, s5
    j	.LBB4_4
.LBB4_18:                               # %asmx_render.exit
                                        #   in Loop: Header=BB4_2 Depth=1
    sb	zero, 0(s4)
    sb	a2, 16(a1)
    sb	a3, 17(a1)
    sb	a6, 18(a1)
    sb	a7, 19(a1)
    sb	t0, 20(a1)
    sb	t1, 21(a1)
    sb	t2, 22(a1)
    sb	t3, 23(a1)
    beqz	a5, .LBB4_37
# %bb.19:                               # %bb.append
                                        #   in Loop: Header=BB4_2 Depth=1
    addi	a0, a5, -1
    srli	s6, a0, 8
    srli	s7, a0, 16
    srli	s8, a0, 24
    srli	s9, a0, 32
    srli	s10, a0, 40
    srli	s11, a0, 48
    srli	ra, a0, 56
.Lpcrel_hi20:
    auipc	s5, %got_pcrel_hi(store_insert)
    ld	s5, %pcrel_lo(.Lpcrel_hi20)(s5)
    sb	s9, 28(a1)
    sb	s10, 29(a1)
    sb	s11, 30(a1)
    sb	ra, 31(a1)
    sb	a0, 24(a1)
    sb	s6, 25(a1)
    sb	s7, 26(a1)
    sb	s8, 27(a1)
    li	s7, 32
    j	.LBB4_22
.LBB4_20:                               # %bb.emit_byte.i129
                                        #   in Loop: Header=BB4_22 Depth=2
    sb	s7, 0(s4)
    addi	a0, s4, 1
.LBB4_21:                               # %bb.next.backedge.i132
                                        #   in Loop: Header=BB4_22 Depth=2
    lbu	s7, 0(s6)
    mv	s4, a0
    mv	s5, s6
    beqz	s7, .LBB4_1
.LBB4_22:                               # %next.88.i122
                                        #   Parent Loop BB4_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_33 Depth 3
                                        #       Child Loop BB4_35 Depth 3
                                        #       Child Loop BB4_29 Depth 3
    zext.b	a0, s7
    addi	s6, s5, 1
    bne	a0, t6, .LBB4_20
# %bb.23:                               # %next.94.i140
                                        #   in Loop: Header=BB4_22 Depth=2
    lbu	a0, 0(s6)
    bne	a0, s0, .LBB4_25
# %bb.24:                               #   in Loop: Header=BB4_22 Depth=2
    li	s7, 0
    j	.LBB4_27
.LBB4_25:                               # %next.100.i146
                                        #   in Loop: Header=BB4_22 Depth=2
    addi	s8, a0, -97
    bgeu	s8, s1, .LBB4_31
# %bb.26:                               # %bb.text_argument.i198
                                        #   in Loop: Header=BB4_22 Depth=2
    slli	s8, s8, 3
    add	s8, s8, a1
    lbu	a0, 1(s8)
    lbu	s6, 0(s8)
    lbu	s7, 5(s8)
    lbu	s9, 6(s8)
    lbu	s10, 7(s8)
    lbu	s11, 4(s8)
    lbu	ra, 2(s8)
    lbu	s8, 3(s8)
    slli	a0, a0, 8
    or	a0, a0, s6
    slli	s7, s7, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s7, s11
    or	s7, s10, s9
    slli	ra, ra, 16
    slli	s8, s8, 24
    or	s8, s8, ra
    or	s6, s7, s6
    or	a0, s8, a0
    slli	s6, s6, 32
    or	s7, s6, a0
.LBB4_27:                               # %bb.text_consumed.i203
                                        #   in Loop: Header=BB4_22 Depth=2
    lbu	a0, 0(s7)
    addi	s6, s5, 2
    beqz	a0, .LBB4_30
# %bb.28:                               # %next.136.i210.preheader
                                        #   in Loop: Header=BB4_22 Depth=2
    addi	s5, s7, 1
.LBB4_29:                               # %next.136.i210
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    sb	a0, 0(s4)
    addi	s4, s4, 1
    lbu	a0, 0(s5)
    addi	s5, s5, 1
    bnez	a0, .LBB4_29
.LBB4_30:                               #   in Loop: Header=BB4_22 Depth=2
    mv	a0, s4
    j	.LBB4_21
.LBB4_31:                               # %next.106.i149
                                        #   in Loop: Header=BB4_22 Depth=2
    addi	a0, a0, -48
    bltu	s2, a0, .LBB4_20
# %bb.32:                               # %next.112.i152
                                        #   in Loop: Header=BB4_22 Depth=2
    slli	a0, a0, 3
    add	a0, a0, a1
    lbu	s6, 1(a0)
    lbu	s7, 0(a0)
    lbu	s8, 5(a0)
    lbu	s9, 6(a0)
    lbu	s10, 7(a0)
    lbu	s11, 4(a0)
    lbu	ra, 2(a0)
    lbu	a0, 3(a0)
    slli	s6, s6, 8
    or	s6, s6, s7
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s7, s8, s11
    or	s8, s10, s9
    slli	ra, ra, 16
    slli	a0, a0, 24
    or	a0, a0, ra
    or	s7, s8, s7
    or	a0, a0, s6
    slli	s7, s7, 32
    or	s7, s7, a0
    addi	s6, s4, -1
    mv	a0, s4
.LBB4_33:                               # %bb.digit.i.i157
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    srli	s8, s7, 1
    srli	s9, s7, 2
    add	s8, s8, s9
    srli	s9, s8, 4
    add	s8, s8, s9
    srli	s9, s8, 8
    add	s8, s8, s9
    srli	s9, s8, 16
    add	s8, s8, s9
    srli	s9, s8, 32
    add	s8, s8, s9
    srli	s9, s8, 3
    mul	s8, s9, s3
    add	s7, s7, s8
    sltiu	s10, s7, 10
    addi	s8, s10, -1
    andi	s11, s8, 246
    mv	s8, s6
    add	s7, s7, s11
    xori	s6, s10, 1
    addi	s10, s7, 48
    add	s7, s9, s6
    sb	s10, 0(a0)
    addi	a0, a0, 1
    addi	s6, s8, 1
    bnez	s7, .LBB4_33
# %bb.34:                               # %bb.reverse.preheader.i.i184
                                        #   in Loop: Header=BB4_22 Depth=2
    addi	s6, a0, -1
    bgeu	s4, s6, .LBB4_36
.LBB4_35:                               # %next.63.i.i188
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_22 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    mv	s6, s8
    lbu	s7, 1(s8)
    lbu	s8, 0(s4)
    sb	s7, 0(s4)
    addi	s4, s4, 1
    sb	s8, 1(s6)
    addi	s8, s6, -1
    bltu	s4, s6, .LBB4_35
.LBB4_36:                               # %asmx_append_integer.exit.i186
                                        #   in Loop: Header=BB4_22 Depth=2
    addi	s6, s5, 2
    j	.LBB4_21
.LBB4_37:                               # %next.88.i22.preheader
                                        #   in Loop: Header=BB4_2 Depth=1
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(store_low)
    ld	s5, %pcrel_lo(.Lpcrel_hi19)(a0)
    li	s7, 32
    j	.LBB4_40
.LBB4_38:                               # %bb.emit_byte.i29
                                        #   in Loop: Header=BB4_40 Depth=2
    sb	s7, 0(s4)
    addi	a0, s4, 1
.LBB4_39:                               # %bb.next.backedge.i32
                                        #   in Loop: Header=BB4_40 Depth=2
    lbu	s7, 0(s6)
    mv	s4, a0
    mv	s5, s6
    beqz	s7, .LBB4_1
.LBB4_40:                               # %next.88.i22
                                        #   Parent Loop BB4_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_51 Depth 3
                                        #       Child Loop BB4_53 Depth 3
                                        #       Child Loop BB4_47 Depth 3
    zext.b	a0, s7
    addi	s6, s5, 1
    bne	a0, t6, .LBB4_38
# %bb.41:                               # %next.94.i40
                                        #   in Loop: Header=BB4_40 Depth=2
    lbu	a0, 0(s6)
    bne	a0, s0, .LBB4_43
# %bb.42:                               #   in Loop: Header=BB4_40 Depth=2
    li	s7, 0
    j	.LBB4_45
.LBB4_43:                               # %next.100.i46
                                        #   in Loop: Header=BB4_40 Depth=2
    addi	s8, a0, -97
    bgeu	s8, s1, .LBB4_49
# %bb.44:                               # %bb.text_argument.i98
                                        #   in Loop: Header=BB4_40 Depth=2
    slli	s8, s8, 3
    add	s8, s8, a1
    lbu	a0, 1(s8)
    lbu	s6, 0(s8)
    lbu	s7, 5(s8)
    lbu	s9, 6(s8)
    lbu	s10, 7(s8)
    lbu	s11, 4(s8)
    lbu	ra, 2(s8)
    lbu	s8, 3(s8)
    slli	a0, a0, 8
    or	a0, a0, s6
    slli	s7, s7, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s6, s7, s11
    or	s7, s10, s9
    slli	ra, ra, 16
    slli	s8, s8, 24
    or	s8, s8, ra
    or	s6, s7, s6
    or	a0, s8, a0
    slli	s6, s6, 32
    or	s7, s6, a0
.LBB4_45:                               # %bb.text_consumed.i103
                                        #   in Loop: Header=BB4_40 Depth=2
    lbu	a0, 0(s7)
    addi	s6, s5, 2
    beqz	a0, .LBB4_48
# %bb.46:                               # %next.136.i110.preheader
                                        #   in Loop: Header=BB4_40 Depth=2
    addi	s5, s7, 1
.LBB4_47:                               # %next.136.i110
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_40 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    sb	a0, 0(s4)
    addi	s4, s4, 1
    lbu	a0, 0(s5)
    addi	s5, s5, 1
    bnez	a0, .LBB4_47
.LBB4_48:                               #   in Loop: Header=BB4_40 Depth=2
    mv	a0, s4
    j	.LBB4_39
.LBB4_49:                               # %next.106.i49
                                        #   in Loop: Header=BB4_40 Depth=2
    addi	a0, a0, -48
    bltu	s2, a0, .LBB4_38
# %bb.50:                               # %next.112.i52
                                        #   in Loop: Header=BB4_40 Depth=2
    slli	a0, a0, 3
    add	a0, a0, a1
    lbu	s6, 1(a0)
    lbu	s7, 0(a0)
    lbu	s8, 5(a0)
    lbu	s9, 6(a0)
    lbu	s10, 7(a0)
    lbu	s11, 4(a0)
    lbu	ra, 2(a0)
    lbu	a0, 3(a0)
    slli	s6, s6, 8
    or	s6, s6, s7
    slli	s8, s8, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	s7, s8, s11
    or	s8, s10, s9
    slli	ra, ra, 16
    slli	a0, a0, 24
    or	a0, a0, ra
    or	s7, s8, s7
    or	a0, a0, s6
    slli	s7, s7, 32
    or	s7, s7, a0
    addi	s6, s4, -1
    mv	a0, s4
.LBB4_51:                               # %bb.digit.i.i57
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_40 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    srli	s8, s7, 1
    srli	s9, s7, 2
    add	s8, s8, s9
    srli	s9, s8, 4
    add	s8, s8, s9
    srli	s9, s8, 8
    add	s8, s8, s9
    srli	s9, s8, 16
    add	s8, s8, s9
    srli	s9, s8, 32
    add	s8, s8, s9
    srli	s9, s8, 3
    mul	s8, s9, s3
    add	s7, s7, s8
    sltiu	s10, s7, 10
    addi	s8, s10, -1
    andi	s11, s8, 246
    mv	s8, s6
    add	s7, s7, s11
    xori	s6, s10, 1
    addi	s10, s7, 48
    add	s7, s9, s6
    sb	s10, 0(a0)
    addi	a0, a0, 1
    addi	s6, s8, 1
    bnez	s7, .LBB4_51
# %bb.52:                               # %bb.reverse.preheader.i.i84
                                        #   in Loop: Header=BB4_40 Depth=2
    addi	s6, a0, -1
    bgeu	s4, s6, .LBB4_54
.LBB4_53:                               # %next.63.i.i88
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_40 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    mv	s6, s8
    lbu	s7, 1(s8)
    lbu	s8, 0(s4)
    sb	s7, 0(s4)
    addi	s4, s4, 1
    sb	s8, 1(s6)
    addi	s8, s6, -1
    bltu	s4, s6, .LBB4_53
.LBB4_54:                               # %asmx_append_integer.exit.i86
                                        #   in Loop: Header=BB4_40 Depth=2
    addi	s6, s5, 2
    j	.LBB4_39
.LBB4_55:                               # %next.88.i222.preheader
.Lpcrel_hi21:
    auipc	a2, %got_pcrel_hi(store_vector)
    ld	a7, %pcrel_lo(.Lpcrel_hi21)(a2)
    li	t0, 32
    li	a2, 35
    li	a3, 115
    li	a4, 4
    li	a5, 3
    li	a6, -10
    j	.LBB4_58
.LBB4_56:                               # %bb.emit_byte.i229
                                        #   in Loop: Header=BB4_58 Depth=1
    sb	t0, 0(a0)
    addi	a0, a0, 1
.LBB4_57:                               # %bb.next.backedge.i232
                                        #   in Loop: Header=BB4_58 Depth=1
    lbu	t0, 0(t1)
    mv	a7, t1
    beqz	t0, .LBB4_72
.LBB4_58:                               # %next.88.i222
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_68 Depth 2
                                        #     Child Loop BB4_70 Depth 2
                                        #     Child Loop BB4_65 Depth 2
    zext.b	t2, t0
    addi	t1, a7, 1
    bne	t2, a2, .LBB4_56
# %bb.59:                               # %next.94.i240
                                        #   in Loop: Header=BB4_58 Depth=1
    lbu	t2, 0(t1)
    bne	t2, a3, .LBB4_61
# %bb.60:                               #   in Loop: Header=BB4_58 Depth=1
    li	t2, 0
    j	.LBB4_63
.LBB4_61:                               # %next.100.i246
                                        #   in Loop: Header=BB4_58 Depth=1
    addi	t3, t2, -97
    bgeu	t3, a4, .LBB4_66
# %bb.62:                               # %bb.text_argument.i298
                                        #   in Loop: Header=BB4_58 Depth=1
    slli	t3, t3, 3
    add	t3, t3, a1
    lbu	t0, 1(t3)
    lbu	t1, 0(t3)
    lbu	t2, 5(t3)
    lbu	t4, 6(t3)
    lbu	t5, 7(t3)
    lbu	t6, 4(t3)
    lbu	s0, 2(t3)
    lbu	t3, 3(t3)
    slli	t0, t0, 8
    or	t0, t0, t1
    slli	t2, t2, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t2, t6
    or	t2, t5, t4
    slli	s0, s0, 16
    slli	t3, t3, 24
    or	t3, t3, s0
    or	t1, t2, t1
    or	t0, t3, t0
    slli	t1, t1, 32
    or	t2, t1, t0
.LBB4_63:                               # %bb.text_consumed.i303
                                        #   in Loop: Header=BB4_58 Depth=1
    lbu	t0, 0(t2)
    addi	t1, a7, 2
    beqz	t0, .LBB4_57
# %bb.64:                               # %next.136.i310.preheader
                                        #   in Loop: Header=BB4_58 Depth=1
    addi	a7, t2, 1
.LBB4_65:                               # %next.136.i310
                                        #   Parent Loop BB4_58 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    sb	t0, 0(a0)
    addi	a0, a0, 1
    lbu	t0, 0(a7)
    addi	a7, a7, 1
    bnez	t0, .LBB4_65
    j	.LBB4_57
.LBB4_66:                               # %next.106.i249
                                        #   in Loop: Header=BB4_58 Depth=1
    addi	t2, t2, -48
    bltu	a5, t2, .LBB4_56
# %bb.67:                               # %next.112.i252
                                        #   in Loop: Header=BB4_58 Depth=1
    slli	t2, t2, 3
    add	t2, t2, a1
    lbu	t0, 1(t2)
    lbu	t1, 0(t2)
    lbu	t3, 5(t2)
    lbu	t4, 6(t2)
    lbu	t5, 7(t2)
    lbu	t6, 4(t2)
    lbu	s0, 2(t2)
    lbu	t2, 3(t2)
    slli	t0, t0, 8
    or	t0, t0, t1
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	t1, t3, t6
    or	t3, t5, t4
    slli	s0, s0, 16
    slli	t2, t2, 24
    or	t2, t2, s0
    or	t1, t3, t1
    or	t0, t2, t0
    slli	t1, t1, 32
    or	t2, t1, t0
    addi	t1, a0, -1
    mv	t0, a0
.LBB4_68:                               # %bb.digit.i.i257
                                        #   Parent Loop BB4_58 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    srli	t3, t2, 1
    srli	t4, t2, 2
    add	t3, t3, t4
    srli	t4, t3, 4
    add	t3, t3, t4
    srli	t4, t3, 8
    add	t3, t3, t4
    srli	t4, t3, 16
    add	t3, t3, t4
    srli	t4, t3, 32
    add	t3, t3, t4
    srli	t4, t3, 3
    mul	t3, t4, a6
    add	t2, t2, t3
    sltiu	t5, t2, 10
    addi	t3, t5, -1
    andi	t6, t3, 246
    mv	t3, t1
    add	t2, t2, t6
    xori	t1, t5, 1
    addi	t5, t2, 48
    add	t2, t4, t1
    sb	t5, 0(t0)
    addi	t0, t0, 1
    addi	t1, t3, 1
    bnez	t2, .LBB4_68
# %bb.69:                               # %bb.reverse.preheader.i.i284
                                        #   in Loop: Header=BB4_58 Depth=1
    addi	t1, t0, -1
    bgeu	a0, t1, .LBB4_71
.LBB4_70:                               # %next.63.i.i288
                                        #   Parent Loop BB4_58 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	t1, t3
    lbu	t2, 1(t3)
    lbu	t3, 0(a0)
    sb	t2, 0(a0)
    addi	a0, a0, 1
    sb	t3, 1(t1)
    addi	t3, t1, -1
    bltu	a0, t1, .LBB4_70
.LBB4_71:                               # %asmx_append_integer.exit.i286
                                        #   in Loop: Header=BB4_58 Depth=1
    addi	t1, a7, 2
    mv	a0, t0
    j	.LBB4_57
.LBB4_72:                               # %asmx_render.exit321
    sb	zero, 0(a0)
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
.Lfunc_end4:
    .size	asmx_render_store, .Lfunc_end4-asmx_render_store
                                        # -- End function
    .type	load_vector,@object             # @load_vector
    .section	.rodata,"a",@progbits
    .globl	load_vector
load_vector:
    .asciz	"  %bytes.#0 = load <#2 x i8>, ptr %ptr.#0, align 1\n"
    .size	load_vector, 52

    .type	load_piece,@object              # @load_piece
    .globl	load_piece
load_piece:
    .asciz	"  %piece.#0.#1 = extractelement <#2 x i8> %bytes.#0, i32 #1\n"
    .size	load_piece, 61

    .type	load_low,@object                # @load_low
    .globl	load_low
load_low:
    .asciz	"  %acc.#0.0 = zext i8 %piece.#0.0 to i64\n"
    .size	load_low, 42

    .type	load_combine,@object            # @load_combine
    .globl	load_combine
load_combine:
    .asciz	"  %part.#0.#1 = zext i8 %piece.#0.#1 to i64\n  %shift.#0.#1 = shl i64 %part.#0.#1, #2\n  %acc.#0.#1 = or i64 %acc.#0.#3, %shift.#0.#1\n"
    .size	load_combine, 133

    .type	load_result,@object             # @load_result
    .globl	load_result
load_result:
    .asciz	"  %r.#0 = add i64 %acc.#0.#1, 0\n"
    .size	load_result, 33

    .type	load_signed,@object             # @load_signed
    .globl	load_signed
load_signed:
    .asciz	"  %sign.#0 = shl i64 %acc.#0.#1, #2\n  %r.#0 = ashr i64 %sign.#0, #2\n"
    .size	load_signed, 69

    .type	store_piece,@object             # @store_piece
    .globl	store_piece
store_piece:
    .asciz	"  %shift.#0.#1 = lshr i64 #s, #2\n  %piece.#0.#1 = trunc i64 %shift.#0.#1 to i8\n"
    .size	store_piece, 80

    .type	store_low,@object               # @store_low
    .globl	store_low
store_low:
    .asciz	"  %vec.#0.0 = insertelement <#2 x i8> poison, i8 %piece.#0.0, i32 0\n"
    .size	store_low, 69

    .type	store_insert,@object            # @store_insert
    .globl	store_insert
store_insert:
    .asciz	"  %vec.#0.#1 = insertelement <#2 x i8> %vec.#0.#3, i8 %piece.#0.#1, i32 #1\n"
    .size	store_insert, 76

    .type	store_vector,@object            # @store_vector
    .globl	store_vector
store_vector:
    .asciz	"  store <#2 x i8> %vec.#0.#1, ptr %ptr.#0, align 1\n"
    .size	store_vector, 52

    .type	cast_in_u64,@object             # @cast_in_u64
    .globl	cast_in_u64
cast_in_u64:
    .asciz	"  %r.#0 = add i64 #s, 0\n"
    .size	cast_in_u64, 25

    .type	cast_in_u32,@object             # @cast_in_u32
    .globl	cast_in_u32
cast_in_u32:
    .asciz	"  %r.#0 = zext i32 #s to i64\n"
    .size	cast_in_u32, 30

    .type	cast_in_ptr,@object             # @cast_in_ptr
    .globl	cast_in_ptr
cast_in_ptr:
    .asciz	"  %r.#0 = ptrtoint ptr #s to i64\n"
    .size	cast_in_ptr, 34

    .type	cast_in_f32,@object             # @cast_in_f32
    .globl	cast_in_f32
cast_in_f32:
    .asciz	"  %bits.#0 = bitcast float #s to i32\n  %r.#0 = zext i32 %bits.#0 to i64\n"
    .size	cast_in_f32, 73

    .type	cast_in_f64,@object             # @cast_in_f64
    .globl	cast_in_f64
cast_in_f64:
    .asciz	"  %r.#0 = bitcast double #s to i64\n"
    .size	cast_in_f64, 36

    .type	cast_out_u64,@object            # @cast_out_u64
    .globl	cast_out_u64
cast_out_u64:
    .asciz	"  %out.#0 = add i64 #s, 0\n"
    .size	cast_out_u64, 27

    .type	cast_out_u32,@object            # @cast_out_u32
    .globl	cast_out_u32
cast_out_u32:
    .asciz	"  %out.#0 = trunc i64 #s to i32\n"
    .size	cast_out_u32, 33

    .type	cast_out_ptr,@object            # @cast_out_ptr
    .globl	cast_out_ptr
cast_out_ptr:
    .asciz	"  %out.#0 = inttoptr i64 #s to ptr\n"
    .size	cast_out_ptr, 36

    .type	cast_out_f32,@object            # @cast_out_f32
    .globl	cast_out_f32
cast_out_f32:
    .asciz	"  %outbits.#0 = trunc i64 #s to i32\n  %out.#0 = bitcast i32 %outbits.#0 to float\n"
    .size	cast_out_f32, 82

    .type	cast_out_f64,@object            # @cast_out_f64
    .globl	cast_out_f64
cast_out_f64:
    .asciz	"  %out.#0 = bitcast i64 #s to double\n"
    .size	cast_out_f64, 38

    .section	".note.GNU-stack","",@progbits
