    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_host_graph_block           # -- Begin function asmx_host_graph_block
    .p2align	1
    .type	asmx_host_graph_block,@function
asmx_host_graph_block:                  # @asmx_host_graph_block
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    mv	s0, a0
    li	a0, 1
    li	a1, 56
    call	calloc
    beqz	a0, .LBB0_2
# %bb.1:                                # %next.5
    lbu	a1, 8(s0)
    lbu	a2, 9(s0)
    lbu	a3, 10(s0)
    lbu	a4, 12(s0)
    lbu	a5, 13(s0)
    lbu	a6, 14(s0)
    lbu	a7, 15(s0)
    lbu	t0, 16(s0)
    lbu	t1, 17(s0)
    lbu	t2, 18(s0)
    lbu	t3, 19(s0)
    lbu	t4, 11(s0)
    slli	t5, a2, 8
    or	t5, t5, a1
    slli	t6, a3, 16
    slli	s1, a6, 16
    slli	s2, a7, 24
    slli	s3, a5, 8
    or	s1, s2, s1
    slli	s2, t4, 24
    or	s3, s3, a4
    or	t6, s2, t6
    or	s1, s1, s3
    or	t5, t6, t5
    slli	s1, s1, 32
    or	t5, s1, t5
    lbu	t6, 20(s0)
    lbu	s1, 21(s0)
    lbu	s2, 22(s0)
    lbu	s3, 23(s0)
    sb	t0, 0(a0)
    sb	t1, 1(a0)
    sb	t2, 2(a0)
    sb	t3, 3(a0)
    sb	t6, 4(a0)
    sb	s1, 5(a0)
    sb	s2, 6(a0)
    sb	s3, 7(a0)
    sb	a4, 12(a0)
    sb	a5, 13(a0)
    sb	a6, 14(a0)
    sb	a7, 15(a0)
    sb	a1, 8(a0)
    sb	a2, 9(a0)
    sb	a3, 10(a0)
    sb	t4, 11(a0)
    addi	t5, t5, 1
    srli	a1, t5, 32
    srli	a2, t5, 40
    sb	a1, 12(s0)
    srli	a1, t5, 48
    sb	a2, 13(s0)
    srli	a2, t5, 56
    sb	a1, 14(s0)
    srli	a1, t5, 8
    sb	a2, 15(s0)
    srli	a2, t5, 16
    sb	a1, 9(s0)
    sb	t5, 8(s0)
    srli	a1, t5, 24
    sb	a2, 10(s0)
    srli	a2, a0, 32
    sb	a1, 11(s0)
    srli	a1, a0, 40
    sb	a2, 20(s0)
    srli	a2, a0, 48
    sb	a1, 21(s0)
    srli	a1, a0, 56
    sb	a2, 22(s0)
    srli	a2, a0, 8
    sb	a1, 23(s0)
    srli	a1, a0, 16
    sb	a2, 17(s0)
    srli	a2, a0, 24
    sb	a1, 18(s0)
    sb	a2, 19(s0)
    sb	a0, 16(s0)
.LBB0_2:                                # %bb.done
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_host_graph_block, .Lfunc_end0-asmx_host_graph_block
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_item            # -- Begin function asmx_host_graph_item
    .p2align	1
    .type	asmx_host_graph_item,@function
asmx_host_graph_item:                   # @asmx_host_graph_item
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
    mv	s2, a2
    mv	s1, a1
    mv	s0, a0
    li	a0, 16
    call	malloc
    beqz	a0, .LBB1_2
# %bb.1:                                # %next.32
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    lbu	a5, 32(s2)
    lbu	a6, 33(s2)
    lbu	a7, 34(s2)
    lbu	t0, 35(s2)
    lbu	t1, 36(s2)
    lbu	t2, 37(s2)
    lbu	t3, 38(s2)
    lbu	t4, 39(s2)
    srli	a4, a0, 32
    slli	a6, a6, 8
    or	a5, a6, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    slli	t2, t2, 8
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	a6, t2, t1
    or	t1, t4, t3
    or	a7, t0, a7
    or	a6, t1, a6
    or	a5, a7, a5
    slli	a6, a6, 32
    srli	a7, a0, 40
    or	a5, a6, a5
    srli	a6, a0, 48
    add	s1, s1, a5
    srli	a5, a0, 56
    lbu	t0, 0(s1)
    lbu	t1, 1(s1)
    lbu	t2, 2(s1)
    lbu	t3, 3(s1)
    lbu	t4, 4(s1)
    lbu	t5, 5(s1)
    lbu	t6, 6(s1)
    lbu	s2, 7(s1)
    sb	t0, 0(a0)
    sb	t1, 1(a0)
    sb	t2, 2(a0)
    sb	t3, 3(a0)
    sb	t4, 4(a0)
    sb	t5, 5(a0)
    sb	t6, 6(a0)
    sb	s2, 7(a0)
    srli	t0, s0, 8
    srli	t1, s0, 16
    srli	t2, s0, 24
    srli	t3, s0, 32
    srli	t4, s0, 40
    srli	t5, s0, 48
    srli	t6, s0, 56
    sb	t3, 12(a0)
    sb	t4, 13(a0)
    sb	t5, 14(a0)
    sb	t6, 15(a0)
    sb	s0, 8(a0)
    sb	t0, 9(a0)
    sb	t1, 10(a0)
    sb	t2, 11(a0)
    sb	a4, 4(s1)
    sb	a7, 5(s1)
    sb	a6, 6(s1)
    sb	a5, 7(s1)
    sb	a0, 0(s1)
    sb	a1, 1(s1)
    sb	a2, 2(s1)
    sb	a3, 3(s1)
.LBB1_2:                                # %bb.done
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
    .size	asmx_host_graph_item, .Lfunc_end1-asmx_host_graph_item
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_read            # -- Begin function asmx_host_graph_read
    .p2align	1
    .type	asmx_host_graph_read,@function
asmx_host_graph_read:                   # @asmx_host_graph_read
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -96
    .cfi_def_cfa_offset 96
    sd	ra, 88(sp)                      # 8-byte Folded Spill
    sd	s0, 80(sp)                      # 8-byte Folded Spill
    sd	s1, 72(sp)                      # 8-byte Folded Spill
    sd	s2, 64(sp)                      # 8-byte Folded Spill
    sd	s3, 56(sp)                      # 8-byte Folded Spill
    sd	s4, 48(sp)                      # 8-byte Folded Spill
    sd	s5, 40(sp)                      # 8-byte Folded Spill
    sd	s6, 32(sp)                      # 8-byte Folded Spill
    sd	s7, 24(sp)                      # 8-byte Folded Spill
    sd	s8, 16(sp)                      # 8-byte Folded Spill
    sd	s9, 8(sp)                       # 8-byte Folded Spill
    sd	s10, 0(sp)                      # 8-byte Folded Spill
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
    mv	s2, a2
    mv	s0, a1
    mv	s1, a0
    li	a0, 24
    call	malloc
    beqz	a0, .LBB2_2
# %bb.1:                                # %next.56
    srli	a1, a0, 16
    srli	a3, a0, 8
    srli	a2, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    srli	t0, s0, 8
    srli	t1, s0, 16
    srli	t2, s0, 24
    srli	t3, s0, 32
    lbu	t4, 32(s2)
    lbu	t6, 33(s2)
    lbu	s3, 34(s2)
    lbu	s4, 35(s2)
    lbu	s5, 36(s2)
    lbu	s6, 37(s2)
    lbu	s7, 38(s2)
    lbu	s2, 39(s2)
    srli	t5, s0, 40
    slli	t6, t6, 8
    or	t4, t6, t4
    slli	s3, s3, 16
    slli	s4, s4, 24
    slli	s6, s6, 8
    slli	s7, s7, 16
    slli	s2, s2, 24
    or	t6, s6, s5
    or	s2, s2, s7
    or	s3, s4, s3
    or	t6, s2, t6
    or	t4, s3, t4
    slli	t6, t6, 32
    srli	s2, s0, 48
    or	t4, t6, t4
    srli	t6, s0, 56
    lbu	s3, 32(t4)
    lbu	s4, 33(t4)
    lbu	s5, 34(t4)
    lbu	s6, 35(t4)
    lbu	s7, 36(t4)
    lbu	s8, 37(t4)
    lbu	s9, 38(t4)
    lbu	s10, 39(t4)
    sb	s3, 0(a0)
    sb	s4, 1(a0)
    sb	s5, 2(a0)
    sb	s6, 3(a0)
    sb	s7, 4(a0)
    sb	s8, 5(a0)
    sb	s9, 6(a0)
    sb	s10, 7(a0)
    srli	s3, s1, 8
    srli	s4, s1, 16
    srli	s5, s1, 24
    srli	s6, s1, 32
    srli	s7, s1, 40
    srli	s8, s1, 48
    srli	s9, s1, 56
    sb	s6, 12(a0)
    sb	s7, 13(a0)
    sb	s8, 14(a0)
    sb	s9, 15(a0)
    sb	s1, 8(a0)
    sb	s3, 9(a0)
    sb	s4, 10(a0)
    sb	s5, 11(a0)
    sb	t3, 20(a0)
    sb	t5, 21(a0)
    sb	s2, 22(a0)
    sb	t6, 23(a0)
    sb	s0, 16(a0)
    sb	t0, 17(a0)
    sb	t1, 18(a0)
    sb	t2, 19(a0)
    sb	a4, 36(t4)
    sb	a5, 37(t4)
    sb	a6, 38(t4)
    sb	a7, 39(t4)
    sb	a0, 32(t4)
    sb	a3, 33(t4)
    sb	a1, 34(t4)
    sb	a2, 35(t4)
.LBB2_2:                                # %bb.done
    ld	ra, 88(sp)                      # 8-byte Folded Reload
    ld	s0, 80(sp)                      # 8-byte Folded Reload
    ld	s1, 72(sp)                      # 8-byte Folded Reload
    ld	s2, 64(sp)                      # 8-byte Folded Reload
    ld	s3, 56(sp)                      # 8-byte Folded Reload
    ld	s4, 48(sp)                      # 8-byte Folded Reload
    ld	s5, 40(sp)                      # 8-byte Folded Reload
    ld	s6, 32(sp)                      # 8-byte Folded Reload
    ld	s7, 24(sp)                      # 8-byte Folded Reload
    ld	s8, 16(sp)                      # 8-byte Folded Reload
    ld	s9, 8(sp)                       # 8-byte Folded Reload
    ld	s10, 0(sp)                      # 8-byte Folded Reload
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	asmx_host_graph_read, .Lfunc_end2-asmx_host_graph_read
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_effect          # -- Begin function asmx_host_graph_effect
    .p2align	1
    .type	asmx_host_graph_effect,@function
asmx_host_graph_effect:                 # @asmx_host_graph_effect
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    mv	s2, a2
    mv	s0, a1
    mv	s1, a0
    li	a0, 24
    call	malloc
    beqz	a0, .LBB3_2
# %bb.1:                                # %next.81
    srli	a1, a0, 16
    srli	a3, a0, 8
    srli	a2, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    lbu	a7, 32(s2)
    lbu	t0, 33(s2)
    lbu	t1, 34(s2)
    lbu	t2, 35(s2)
    lbu	t3, 36(s2)
    lbu	t4, 37(s2)
    lbu	t5, 38(s2)
    lbu	t6, 39(s2)
    srli	a6, a0, 48
    slli	t0, t0, 8
    or	a7, t0, a7
    slli	t1, t1, 16
    slli	t2, t2, 24
    slli	t4, t4, 8
    slli	t5, t5, 16
    slli	t6, t6, 24
    or	t0, t4, t3
    or	t3, t6, t5
    or	t1, t2, t1
    or	t0, t3, t0
    or	a7, t1, a7
    slli	t1, t0, 32
    srli	t0, a0, 56
    or	a7, t1, a7
    lbu	t1, 24(a7)
    lbu	t2, 25(a7)
    lbu	t3, 26(a7)
    lbu	t4, 27(a7)
    lbu	t5, 28(a7)
    lbu	t6, 29(a7)
    lbu	s2, 30(a7)
    lbu	s3, 31(a7)
    sb	t1, 0(a0)
    sb	t2, 1(a0)
    sb	t3, 2(a0)
    sb	t4, 3(a0)
    sb	t5, 4(a0)
    sb	t6, 5(a0)
    sb	s2, 6(a0)
    sb	s3, 7(a0)
    srli	t1, s1, 8
    srli	t2, s1, 16
    srli	t3, s1, 24
    srli	t4, s1, 32
    srli	t5, s1, 40
    srli	t6, s1, 48
    srli	s2, s1, 56
    sb	t4, 12(a0)
    sb	t5, 13(a0)
    sb	t6, 14(a0)
    sb	s2, 15(a0)
    sb	s1, 8(a0)
    sb	t1, 9(a0)
    sb	t2, 10(a0)
    sb	t3, 11(a0)
    srli	t1, s0, 8
    srli	t2, s0, 16
    srli	t3, s0, 24
    srli	t4, s0, 32
    srli	t5, s0, 40
    srli	t6, s0, 48
    srli	s1, s0, 56
    sb	t4, 20(a0)
    sb	t5, 21(a0)
    sb	t6, 22(a0)
    sb	s1, 23(a0)
    sb	s0, 16(a0)
    sb	t1, 17(a0)
    sb	t2, 18(a0)
    sb	t3, 19(a0)
    sb	a4, 28(a7)
    sb	a5, 29(a7)
    sb	a6, 30(a7)
    sb	t0, 31(a7)
    sb	a0, 24(a7)
    sb	a3, 25(a7)
    sb	a1, 26(a7)
    sb	a2, 27(a7)
.LBB3_2:                                # %bb.done
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end3:
    .size	asmx_host_graph_effect, .Lfunc_end3-asmx_host_graph_effect
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_validate        # -- Begin function asmx_host_graph_validate
    .p2align	1
    .type	asmx_host_graph_validate,@function
asmx_host_graph_validate:               # @asmx_host_graph_validate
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
    lbu	a0, 1(a0)
    lbu	a1, 2(s0)
    lbu	a2, 3(s0)
    lbu	a3, 0(s0)
    lbu	a4, 5(s0)
    lbu	a5, 6(s0)
    lbu	a6, 7(s0)
    lbu	a7, 4(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    slli	a4, a4, 8
    or	a0, a0, a3
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
    addi	a0, a0, 63
    srli	a0, a0, 6
    seqz	s1, a0
    lbu	a1, 8(s0)
    lbu	a2, 9(s0)
    lbu	a3, 12(s0)
    lbu	a4, 13(s0)
    lbu	a5, 14(s0)
    lbu	a6, 15(s0)
    add	s1, s1, a0
    lbu	a0, 10(s0)
    lbu	a7, 11(s0)
    slli	a2, a2, 8
    or	a1, a1, a2
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a3, a4
    or	a2, a6, a5
    slli	a0, a0, 16
    slli	a7, a7, 24
    or	a0, a7, a0
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    slli	a1, s1, 5
    or	a0, a0, a2
    call	calloc
    beqz	a0, .LBB4_2
# %bb.1:                                # %next.122
    mv	s2, a0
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
    or	a3, a3, a1
    slli	a4, a4, 32
    or	a1, a2, a0
    or	a0, a4, a3
    mv	a2, s1
    mv	a3, s2
    call	asmx_graph_validate
    mv	s0, a0
    mv	a0, s2
    call	free
    mv	a0, s0
.LBB4_2:                                # %common.ret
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
.Lfunc_end4:
    .size	asmx_host_graph_validate, .Lfunc_end4-asmx_host_graph_validate
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_free_list       # -- Begin function asmx_host_graph_free_list
    .p2align	1
    .type	asmx_host_graph_free_list,@function
asmx_host_graph_free_list:              # @asmx_host_graph_free_list
# %bb.0:                                # %entry
    beqz	a0, .LBB5_4
# %bb.1:                                # %next.143.preheader
    addi	sp, sp, -16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
.LBB5_2:                                # %next.143
                                        # =>This Inner Loop Header: Depth=1
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	t0, 3(a0)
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
    or	s0, a2, a1
    call	free
    mv	a0, s0
    bnez	s0, .LBB5_2
# %bb.3:
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
.LBB5_4:                                # %bb.done
    ret
.Lfunc_end5:
    .size	asmx_host_graph_free_list, .Lfunc_end5-asmx_host_graph_free_list
                                        # -- End function
    .globl	asmx_host_graph_discard         # -- Begin function asmx_host_graph_discard
    .p2align	1
    .type	asmx_host_graph_discard,@function
asmx_host_graph_discard:                # @asmx_host_graph_discard
# %bb.0:                                # %entry
    addi	sp, sp, -224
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
    lbu	t0, 17(a0)
    lbu	a1, 16(a0)
    lbu	a2, 21(a0)
    lbu	a3, 22(a0)
    lbu	a4, 23(a0)
    lbu	a5, 20(a0)
    lbu	a6, 18(a0)
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    lbu	a7, 19(a0)
    slli	a0, t0, 8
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
    or	s1, a2, a0
    bnez	s1, .LBB6_3
.LBB6_1:                                # %bb.done
    ld	a0, 0(sp)                       # 8-byte Folded Reload
    sb	zero, 4(a0)
    sb	zero, 5(a0)
    sb	zero, 6(a0)
    sb	zero, 7(a0)
    sb	zero, 0(a0)
    sb	zero, 1(a0)
    sb	zero, 2(a0)
    sb	zero, 3(a0)
    sb	zero, 12(a0)
    sb	zero, 13(a0)
    sb	zero, 14(a0)
    sb	zero, 15(a0)
    sb	zero, 8(a0)
    sb	zero, 9(a0)
    sb	zero, 10(a0)
    sb	zero, 11(a0)
    sb	zero, 20(a0)
    sb	zero, 21(a0)
    sb	zero, 22(a0)
    sb	zero, 23(a0)
    sb	zero, 16(a0)
    sb	zero, 17(a0)
    sb	zero, 18(a0)
    sb	zero, 19(a0)
    sb	zero, 28(a0)
    sb	zero, 29(a0)
    sb	zero, 30(a0)
    sb	zero, 31(a0)
    sb	zero, 24(a0)
    sb	zero, 25(a0)
    sb	zero, 26(a0)
    sb	zero, 27(a0)
    sb	zero, 36(a0)
    sb	zero, 37(a0)
    sb	zero, 38(a0)
    sb	zero, 39(a0)
    sb	zero, 32(a0)
    sb	zero, 33(a0)
    sb	zero, 34(a0)
    sb	zero, 35(a0)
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
    addi	sp, sp, 224
    ret
.LBB6_2:                                # %asmx_host_graph_free_list.exit36
                                        #   in Loop: Header=BB6_3 Depth=1
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 96(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 112(sp)                     # 8-byte Folded Reload
    or	a0, a0, a3
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 72(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 64(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 80(sp)                      # 8-byte Folded Reload
    or	a3, a3, a6
    or	a4, a4, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	s0, a3, a0
    mv	a0, s1
    call	free
    mv	s1, s0
    beqz	s0, .LBB6_1
.LBB6_3:                                # %next.153
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_4 Depth 2
                                        #     Child Loop BB6_6 Depth 2
                                        #     Child Loop BB6_8 Depth 2
    lbu	a0, 0(s1)
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    lbu	a0, 1(s1)
    sd	a0, 88(sp)                      # 8-byte Folded Spill
    lbu	a0, 2(s1)
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    lbu	a0, 3(s1)
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    lbu	a0, 16(s1)
    lbu	a1, 17(s1)
    lbu	a2, 18(s1)
    lbu	a3, 19(s1)
    lbu	a4, 20(s1)
    lbu	a5, 21(s1)
    lbu	a6, 22(s1)
    lbu	a7, 23(s1)
    lbu	t0, 4(s1)
    sd	t0, 80(sp)                      # 8-byte Folded Spill
    lbu	t0, 5(s1)
    sd	t0, 56(sp)                      # 8-byte Folded Spill
    lbu	t0, 6(s1)
    sd	t0, 72(sp)                      # 8-byte Folded Spill
    lbu	t0, 7(s1)
    sd	t0, 64(sp)                      # 8-byte Folded Spill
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
    lbu	s8, 24(s1)
    lbu	s3, 25(s1)
    lbu	s0, 26(s1)
    lbu	s2, 27(s1)
    lbu	s7, 28(s1)
    lbu	s11, 29(s1)
    lbu	s9, 30(s1)
    lbu	s10, 31(s1)
    lbu	a3, 32(s1)
    sd	a3, 40(sp)                      # 8-byte Folded Spill
    lbu	s6, 33(s1)
    lbu	a3, 34(s1)
    sd	a3, 8(sp)                       # 8-byte Folded Spill
    lbu	s5, 35(s1)
    lbu	a3, 36(s1)
    sd	a3, 48(sp)                      # 8-byte Folded Spill
    lbu	a3, 37(s1)
    sd	a3, 16(sp)                      # 8-byte Folded Spill
    lbu	a3, 38(s1)
    sd	a3, 32(sp)                      # 8-byte Folded Spill
    lbu	a3, 39(s1)
    sd	a3, 24(sp)                      # 8-byte Folded Spill
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    beqz	a0, .LBB6_5
.LBB6_4:                                # %next.143.i
                                        #   Parent Loop BB6_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	t0, 3(a0)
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
    or	s4, a2, a1
    call	free
    mv	a0, s4
    bnez	s4, .LBB6_4
.LBB6_5:                                # %asmx_host_graph_free_list.exit
                                        #   in Loop: Header=BB6_3 Depth=1
    slli	s3, s3, 8
    slli	s0, s0, 16
    slli	s2, s2, 24
    or	a0, s3, s8
    slli	s11, s11, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	a1, s11, s7
    or	a2, s10, s9
    or	a3, s2, s0
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    beqz	a0, .LBB6_7
.LBB6_6:                                # %next.143.i23
                                        #   Parent Loop BB6_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	t0, 3(a0)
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
    or	s0, a2, a1
    call	free
    mv	a0, s0
    bnez	s0, .LBB6_6
.LBB6_7:                                # %asmx_host_graph_free_list.exit28
                                        #   in Loop: Header=BB6_3 Depth=1
    slli	s6, s6, 8
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    slli	a0, a0, 16
    slli	s5, s5, 24
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    or	a1, s6, a1
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	a3, 32(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 24(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 48(sp)                      # 8-byte Folded Reload
    or	a2, a2, a5
    or	a3, a3, a4
    or	a0, s5, a0
    or	a2, a2, a3
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    beqz	a0, .LBB6_2
.LBB6_8:                                # %next.143.i31
                                        #   Parent Loop BB6_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a3, 5(a0)
    lbu	a4, 6(a0)
    lbu	a5, 7(a0)
    lbu	a6, 4(a0)
    lbu	a7, 2(a0)
    lbu	t0, 3(a0)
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
    or	s0, a2, a1
    call	free
    mv	a0, s0
    bnez	s0, .LBB6_8
    j	.LBB6_2
.Lfunc_end6:
    .size	asmx_host_graph_discard, .Lfunc_end6-asmx_host_graph_discard
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
