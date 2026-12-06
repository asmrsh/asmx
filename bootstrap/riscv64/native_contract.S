    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_native_indirect_name       # -- Begin function asmx_native_indirect_name
    .p2align	1
    .type	asmx_native_indirect_name,@function
asmx_native_indirect_name:              # @asmx_native_indirect_name
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a4, a1
    li	a3, 0
    srli	a5, a2, 8
    srli	a6, a2, 16
    srli	a7, a2, 24
    srli	t0, a2, 32
    srli	t1, a2, 40
    srli	t2, a2, 48
    srli	t3, a2, 56
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(native_indirect_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    sb	t0, 4(a4)
    sb	t1, 5(a4)
    sb	t2, 6(a4)
    sb	t3, 7(a4)
    sb	a2, 0(a4)
    sb	a5, 1(a4)
    mv	a2, a4
    sb	a6, 2(a4)
    sb	a7, 3(a4)
    tail	asmx_render
.Lfunc_end0:
    .size	asmx_native_indirect_name, .Lfunc_end0-asmx_native_indirect_name
    .cfi_endproc
                                        # -- End function
    .globl	asmx_register_native_indirect   # -- Begin function asmx_register_native_indirect
    .p2align	1
    .type	asmx_register_native_indirect,@function
asmx_register_native_indirect:          # @asmx_register_native_indirect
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
    li	a3, 61
    mv	s2, a0
    lbu	a4, 0(a0)
    beqz	a4, .LBB1_3
.LBB1_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	a4, a3, .LBB1_4
# %bb.2:                                # %next.28
                                        #   in Loop: Header=BB1_1 Depth=1
    addi	s2, s2, 1
    lbu	a4, 0(s2)
    bnez	a4, .LBB1_1
.LBB1_3:                                # %common.ret.loopexit
    li	a0, 1
    j	.LBB1_9
.LBB1_4:                                # %bb.parse
    mv	s0, a1
    lui	s1, 1
    mv	s4, a2
    add	s1, s1, a2
    sb	zero, 0(s2)
    mv	a1, s1
    call	asmx_literal
    mv	a1, a0
    li	a0, 61
    sb	a0, 0(s2)
    li	a0, 1
    beqz	a1, .LBB1_9
# %bb.5:                                # %next.43
    lbu	a1, 1(s1)
    lbu	a2, 0(s1)
    lbu	a3, 5(s1)
    lbu	a4, 6(s1)
    lbu	a5, 7(s1)
    lbu	a6, 4(s1)
    lbu	a7, 2(s1)
    lbu	t0, 3(s1)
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
    or	s5, a2, a1
    blez	s5, .LBB1_9
# %bb.6:                                # %next.49
    addi	s2, s2, 1
    mv	a0, s2
    call	strlen
    mv	a1, a0
    li	a0, 1
    li	a2, 124
    srli	a3, a1, 5
    bltu	a2, a3, .LBB1_9
# %bb.7:                                # %next.58
    addi	s3, a1, 1
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a6, s5, 56
    sb	a3, 4(s1)
    sb	a4, 5(s1)
    sb	a5, 6(s1)
    sb	a6, 7(s1)
    sb	s5, 0(s1)
    sb	a0, 1(s1)
    sb	a1, 2(s1)
    sb	a2, 3(s1)
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(native_indirect_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s4
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a1, 61
    sb	a1, 0(a0)
    addi	a0, a0, 1
    mv	a1, s2
    mv	a2, s3
    call	memcpy
    li	a1, 1
    mv	a0, s4
    mv	a2, s0
    mv	a3, s1
    call	asmx_register_native_signature
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB1_9
# %bb.8:                                # %next.88
    li	a0, 0
    lbu	a1, 17(s0)
    lbu	a2, 16(s0)
    lbu	a3, 21(s0)
    lbu	a4, 22(s0)
    lbu	a5, 23(s0)
    lbu	a6, 20(s0)
    lbu	a7, 18(s0)
    lbu	t0, 19(s0)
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
    sb	zero, 12(a1)
    sb	zero, 13(a1)
    sb	zero, 14(a1)
    sb	zero, 15(a1)
    li	a2, 3
    sb	a2, 8(a1)
    sb	zero, 9(a1)
    sb	zero, 10(a1)
    sb	zero, 11(a1)
.LBB1_9:                                # %common.ret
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
.Lfunc_end1:
    .size	asmx_register_native_indirect, .Lfunc_end1-asmx_register_native_indirect
    .cfi_endproc
                                        # -- End function
    .globl	asmx_find_native_external_data  # -- Begin function asmx_find_native_external_data
    .p2align	1
    .type	asmx_find_native_external_data,@function
asmx_find_native_external_data:         # @asmx_find_native_external_data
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
    addi	s1, a1, 56
.LBB2_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 5(s1)
    lbu	a3, 6(s1)
    lbu	a4, 7(s1)
    lbu	a5, 4(s1)
    lbu	a6, 2(s1)
    lbu	a7, 3(s1)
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
    or	s1, a2, a0
    beqz	s1, .LBB2_3
# %bb.2:                                # %next.100
                                        #   in Loop: Header=BB2_1 Depth=1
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
    mv	a1, s0
    call	asmx_streq
    beqz	a0, .LBB2_1
.LBB2_3:                                # %common.ret
    mv	a0, s1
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
    .size	asmx_find_native_external_data, .Lfunc_end2-asmx_find_native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	asmx_register_native_external_data # -- Begin function asmx_register_native_external_data
    .p2align	1
    .type	asmx_register_native_external_data,@function
asmx_register_native_external_data:     # @asmx_register_native_external_data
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
    mv	s2, a1
    mv	s1, a0
    call	asmx_is_identifier
    li	s0, 1
    beqz	a0, .LBB3_6
# %bb.1:                                # %next.121
    addi	s2, s2, 56
    mv	s3, s2
.LBB3_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s3)
    lbu	a1, 0(s3)
    lbu	a2, 5(s3)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
    or	s3, a2, a0
    beqz	s3, .LBB3_4
# %bb.3:                                # %next.100.i
                                        #   in Loop: Header=BB3_2 Depth=1
    lbu	a0, 9(s3)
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
    mv	a1, s1
    call	asmx_streq
    beqz	a0, .LBB3_2
    j	.LBB3_6
.LBB3_4:                                # %next.128
    li	a0, 24
    call	malloc
    beqz	a0, .LBB3_6
# %bb.5:                                # %next.132
    li	s0, 0
    srli	t0, s1, 8
    srli	t1, s1, 16
    srli	t2, s1, 24
    srli	t3, s1, 32
    srli	t4, s1, 40
    srli	t5, s1, 48
    srli	t6, s1, 56
    srli	a4, a0, 40
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a7, a0, 32
    srli	a5, a0, 48
    srli	a6, a0, 56
    lbu	s3, 4(s2)
    lbu	s4, 5(s2)
    lbu	s5, 6(s2)
    lbu	s6, 7(s2)
    lbu	s7, 0(s2)
    lbu	s8, 1(s2)
    lbu	s9, 2(s2)
    lbu	s10, 3(s2)
    sb	s3, 4(a0)
    sb	s4, 5(a0)
    sb	s5, 6(a0)
    sb	s6, 7(a0)
    sb	s7, 0(a0)
    sb	s8, 1(a0)
    sb	s9, 2(a0)
    sb	s10, 3(a0)
    sb	t3, 12(a0)
    sb	t4, 13(a0)
    sb	t5, 14(a0)
    sb	t6, 15(a0)
    sb	s1, 8(a0)
    sb	t0, 9(a0)
    sb	t1, 10(a0)
    sb	t2, 11(a0)
    sb	zero, 20(a0)
    sb	zero, 21(a0)
    sb	zero, 22(a0)
    sb	zero, 23(a0)
    sb	zero, 16(a0)
    sb	zero, 17(a0)
    sb	zero, 18(a0)
    sb	zero, 19(a0)
    sb	a7, 4(s2)
    sb	a4, 5(s2)
    sb	a5, 6(s2)
    sb	a6, 7(s2)
    sb	a0, 0(s2)
    sb	a1, 1(s2)
    sb	a2, 2(s2)
    sb	a3, 3(s2)
.LBB3_6:                                # %common.ret
    mv	a0, s0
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
.Lfunc_end3:
    .size	asmx_register_native_external_data, .Lfunc_end3-asmx_register_native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	asmx_get_native_signature       # -- Begin function asmx_get_native_signature
    .p2align	1
    .type	asmx_get_native_signature,@function
asmx_get_native_signature:              # @asmx_get_native_signature
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    call	asmx_symbols_find
    beqz	a0, .LBB4_2
# %bb.1:                                # %next.156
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
    addi	a0, a0, -40
.LBB4_2:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	asmx_get_native_signature, .Lfunc_end4-asmx_get_native_signature
    .cfi_endproc
                                        # -- End function
    .globl	asmx_register_native_signature  # -- Begin function asmx_register_native_signature
    .p2align	1
    .type	asmx_register_native_signature,@function
asmx_register_native_signature:         # @asmx_register_native_signature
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
    sd	s6, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_remember_state
    mv	s2, a0
    li	s6, 0
    li	a4, 61
    lui	a5, 1048575
    addi	a5, a5, 295
    mv	a6, a0
    li	a0, 1
.LBB5_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    lbu	a7, 0(a6)
    beqz	a7, .LBB5_16
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB5_1 Depth=1
    beq	a7, a4, .LBB5_4
# %bb.3:                                # %next.176
                                        #   in Loop: Header=BB5_1 Depth=1
    addi	s6, s6, -1
    addi	a6, a6, 1
    bne	s6, a5, .LBB5_1
    j	.LBB5_16
.LBB5_4:                                # %bb.allocate
    mv	s3, a3
    mv	s5, a1
    mv	s1, a2
    li	a0, 41
    sub	a1, a0, s6
    li	a0, 1
    call	calloc
    beqz	a0, .LBB5_15
# %bb.5:                                # %next.190
    mv	s0, a0
    sub	s4, s2, s6
    addi	s4, s4, 1
    mv	a0, s4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB5_7
# %bb.6:                                # %next.202
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    li	a1, 8
    bgeu	a1, a0, .LBB5_8
    j	.LBB5_14
.LBB5_7:                                # %bb.typed
    mv	a0, s4
    mv	a1, s0
    mv	a2, s3
    call	asmx_parse_native_contract
    beqz	a0, .LBB5_14
.LBB5_8:                                # %bb.name
    neg	a2, s6
    addi	s3, s0, 40
    mv	a0, s3
    mv	a1, s2
    call	memcpy
    mv	a0, s3
    call	asmx_is_identifier
    beqz	a0, .LBB5_14
# %bb.9:                                # %next.231
    mv	a0, s3
    mv	a1, s1
    call	asmx_symbols_find
    beqz	a0, .LBB5_11
# %bb.10:                               # %asmx_get_native_signature.exit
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
    li	a1, 40
    bne	a0, a1, .LBB5_14
.LBB5_11:                               # %next.238
    mv	a0, s3
    mv	a1, s1
    call	asmx_symbols_insert
    beqz	a0, .LBB5_14
# %bb.12:                               # %next.245
    li	a0, 0
    beqz	s5, .LBB5_17
# %bb.13:                               # %bb.declaration
    srli	a1, s0, 8
    srli	a2, s0, 16
    srli	a3, s0, 24
    srli	a4, s0, 32
    srli	a5, s0, 40
    srli	a6, s0, 48
    srli	a7, s0, 56
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    li	t0, 2
    sb	t0, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    lbu	t0, 16(s1)
    lbu	t1, 17(s1)
    lbu	t2, 18(s1)
    lbu	t3, 19(s1)
    lbu	t4, 20(s1)
    lbu	t5, 21(s1)
    lbu	t6, 22(s1)
    lbu	s2, 23(s1)
    sb	t0, 32(s0)
    sb	t1, 33(s0)
    sb	t2, 34(s0)
    sb	t3, 35(s0)
    sb	t4, 36(s0)
    sb	t5, 37(s0)
    sb	t6, 38(s0)
    sb	s2, 39(s0)
    sb	a4, 20(s1)
    sb	a5, 21(s1)
    sb	a6, 22(s1)
    sb	a7, 23(s1)
    sb	s0, 16(s1)
    sb	a1, 17(s1)
    sb	a2, 18(s1)
    sb	a3, 19(s1)
    j	.LBB5_16
.LBB5_14:                               # %bb.release
    mv	a0, s0
    call	free
.LBB5_15:                               # %common.ret
    li	a0, 1
.LBB5_16:                               # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.LBB5_17:                               # %next.247
    .cfi_restore_state
    lbu	a1, 9(s1)
    lbu	a2, 8(s1)
    lbu	a3, 10(s1)
    lbu	a4, 11(s1)
    lbu	a5, 13(s1)
    lbu	a6, 14(s1)
    lbu	a7, 15(s1)
    lbu	t0, 12(s1)
    slli	a1, a1, 8
    slli	a3, a3, 16
    or	a1, a1, a2
    slli	a4, a4, 24
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a5, t0
    or	a5, a7, a6
    or	a3, a3, a4
    or	a2, a2, a5
    or	a1, a1, a3
    slli	a2, a2, 32
    or	a1, a1, a2
    addi	a1, a1, 1
    srli	a2, a1, 32
    srli	a3, a1, 8
    srli	a4, a1, 24
    srli	a5, a1, 16
    srli	a6, a1, 40
    srli	a7, a1, 56
    srli	t0, a1, 48
    sb	a2, 12(s1)
    sb	a6, 13(s1)
    sb	t0, 14(s1)
    sb	a7, 15(s1)
    sb	a1, 8(s1)
    sb	a3, 9(s1)
    sb	a5, 10(s1)
    sb	a4, 11(s1)
    j	.LBB5_16
.Lfunc_end5:
    .size	asmx_register_native_signature, .Lfunc_end5-asmx_register_native_signature
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_call_symbol         # -- Begin function asmx_native_call_symbol
    .p2align	1
    .type	asmx_native_call_symbol,@function
asmx_native_call_symbol:                # @asmx_native_call_symbol
# %bb.0:                                # %entry
    li	a2, 64
    mv	a1, a0
    lbu	a3, 0(a0)
    beqz	a3, .LBB6_3
.LBB6_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	a3, a2, .LBB6_4
# %bb.2:                                # %next.279
                                        #   in Loop: Header=BB6_1 Depth=1
    addi	a1, a1, 1
    lbu	a3, 0(a1)
    bnez	a3, .LBB6_1
.LBB6_3:                                # %common.ret
    ret
.LBB6_4:                                # %bb.check_p
    lbu	a2, 1(a1)
    andi	a2, a2, 223
    li	a3, 80
    bne	a2, a3, .LBB6_8
# %bb.5:                                # %next.289
    lbu	a2, 2(a1)
    andi	a2, a2, 223
    li	a3, 76
    bne	a2, a3, .LBB6_8
# %bb.6:                                # %next.297
    lbu	a2, 3(a1)
    andi	a2, a2, 223
    li	a3, 84
    bne	a2, a3, .LBB6_8
# %bb.7:                                # %next.305
    lbu	a2, 4(a1)
    beqz	a2, .LBB6_9
.LBB6_8:
    li	a0, 0
    ret
.LBB6_9:                                # %next.309
    sb	zero, 0(a1)
    ret
.Lfunc_end6:
    .size	asmx_native_call_symbol, .Lfunc_end6-asmx_native_call_symbol
                                        # -- End function
    .globl	asmx_get_native_call_signature  # -- Begin function asmx_get_native_call_signature
    .p2align	1
    .type	asmx_get_native_call_signature,@function
asmx_get_native_call_signature:         # @asmx_get_native_call_signature
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_remember_state
    li	a3, 64
    mv	a2, a0
    lbu	a4, 0(a0)
    beqz	a4, .LBB7_3
.LBB7_1:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    beq	a4, a3, .LBB7_6
# %bb.2:                                # %next.279.i
                                        #   in Loop: Header=BB7_1 Depth=1
    addi	a2, a2, 1
    lbu	a4, 0(a2)
    bnez	a4, .LBB7_1
.LBB7_3:                                # %asmx_native_call_symbol.exit
    beqz	a0, .LBB7_11
.LBB7_4:                                # %next.321
    call	asmx_symbols_find
    beqz	a0, .LBB7_11
# %bb.5:                                # %next.156.i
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
    addi	a0, a0, -40
    j	.LBB7_11
.LBB7_6:                                # %bb.check_p.i
    lbu	a3, 1(a2)
    andi	a3, a3, 223
    li	a4, 80
    bne	a3, a4, .LBB7_10
# %bb.7:                                # %next.289.i
    lbu	a3, 2(a2)
    andi	a3, a3, 223
    li	a4, 76
    bne	a3, a4, .LBB7_10
# %bb.8:                                # %next.297.i
    lbu	a3, 3(a2)
    andi	a3, a3, 223
    li	a4, 84
    bne	a3, a4, .LBB7_10
# %bb.9:                                # %next.305.i
    lbu	a3, 4(a2)
    beqz	a3, .LBB7_12
.LBB7_10:
    li	a0, 0
.LBB7_11:                               # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB7_12:                               # %next.309.i
    .cfi_restore_state
    sb	zero, 0(a2)
    bnez	a0, .LBB7_4
    j	.LBB7_11
.Lfunc_end7:
    .size	asmx_get_native_call_signature, .Lfunc_end7-asmx_get_native_call_signature
    .cfi_endproc
                                        # -- End function
    .type	native_indirect_name,@object    # @native_indirect_name
    .section	.rodata,"a",@progbits
    .globl	native_indirect_name
native_indirect_name:
    .asciz	"__asmx_indirect_#0"
    .size	native_indirect_name, 19

    .section	".note.GNU-stack","",@progbits
