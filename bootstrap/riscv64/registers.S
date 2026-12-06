    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	compiler_register               # -- Begin function compiler_register
    .p2align	1
    .type	compiler_register,@function
compiler_register:                      # @compiler_register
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
    mv	s0, a2
    mv	s1, a1
    mv	s3, a0
    call	asmx_is_identifier
    beqz	a0, .LBB0_7
# %bb.1:                                # %next.7
    addi	s4, s1, 24
    mv	a0, s3
    mv	a1, s4
    call	asmx_symbols_find
    beqz	a0, .LBB0_3
# %bb.2:                                # %bb.found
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
    j	.LBB0_8
.LBB0_3:                                # %next.16
    mv	a0, s3
    call	strlen
    mv	s5, a0
    addi	a0, a0, 9
    call	malloc
    beqz	a0, .LBB0_7
# %bb.4:                                # %next.28
    mv	s2, a0
    addi	a2, s5, 1
    addi	s5, a0, 8
    mv	a0, s5
    mv	a1, s3
    call	memcpy
    mv	s3, s5
    mv	a0, s5
    mv	a1, s4
    call	asmx_symbols_insert
    beqz	a0, .LBB0_6
# %bb.5:                                # %next.44
    lbu	a0, 50(s1)
    lbu	a1, 51(s1)
    lbu	a2, 54(s1)
    lbu	a3, 55(s1)
    lbu	a4, 48(s1)
    lbu	a5, 49(s1)
    lbu	a6, 53(s1)
    lbu	a7, 52(s1)
    slli	t0, a0, 16
    slli	t1, a1, 24
    slli	t2, a2, 16
    or	t0, t1, t0
    slli	t1, a3, 24
    slli	t3, a6, 8
    or	t1, t1, t2
    slli	t2, a5, 8
    or	t3, t3, a7
    or	t2, t2, a4
    or	t1, t1, t3
    or	t0, t0, t2
    slli	t1, t1, 32
    or	t0, t1, t0
    sb	a7, 4(s2)
    sb	a6, 5(s2)
    sb	a2, 6(s2)
    sb	a3, 7(s2)
    addi	t0, t0, 1
    sb	a4, 0(s2)
    sb	a5, 1(s2)
    sb	a0, 2(s2)
    sb	a1, 3(s2)
    srli	a0, t0, 8
    srli	a1, t0, 16
    srli	a2, t0, 24
    srli	a3, t0, 32
    srli	a4, t0, 40
    srli	a5, t0, 48
    srli	a6, t0, 56
    sb	a3, 52(s1)
    sb	a4, 53(s1)
    sb	a5, 54(s1)
    sb	a6, 55(s1)
    lui	a3, 2
    sb	t0, 48(s1)
    sb	a0, 49(s1)
    sb	a1, 50(s1)
    sb	a2, 51(s1)
    add	a2, s0, a3
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(new_register_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s0
    mv	a3, s3
    call	asmx_render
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	fputs
    mv	a1, a0
    mv	a0, s3
    li	a2, -1
    bne	a1, a2, .LBB0_8
    j	.LBB0_7
.LBB0_6:                                # %bb.free_key
    mv	a0, s2
    call	free
.LBB0_7:                                # %bb.invalid
    li	a0, 0
.LBB0_8:                                # %common.ret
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
.Lfunc_end0:
    .size	compiler_register, .Lfunc_end0-compiler_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_write_register             # -- Begin function asmx_write_register
    .p2align	1
    .type	asmx_write_register,@function
asmx_write_register:                    # @asmx_write_register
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
    .cfi_remember_state
    mv	s0, a1
    call	compiler_register
    beqz	a0, .LBB1_2
# %bb.1:                                # %next.98
    mv	s1, a0
    addi	s2, s0, 32
    mv	a1, s2
    call	asmx_symbols_find
    beqz	a0, .LBB1_3
.LBB1_2:                                # %common.ret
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
.LBB1_3:                                # %next.107
    .cfi_restore_state
    mv	a0, s1
    mv	a1, s2
    call	asmx_symbols_insert
    beqz	a0, .LBB1_2
# %bb.4:                                # %next.114
    addi	a1, s0, 40
    mv	a0, s1
    call	asmx_symbols_remove
    lbu	a0, -7(s1)
    lbu	a1, -8(s1)
    lbu	a2, -3(s1)
    lbu	a3, -2(s1)
    lbu	a4, -1(s1)
    lbu	a5, -4(s1)
    lbu	a6, -6(s1)
    lbu	a7, -5(s1)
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
    addi	a2, s0, 48
    li	a1, 0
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
    tail	asmx_host_graph_effect
.Lfunc_end1:
    .size	asmx_write_register, .Lfunc_end1-asmx_write_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_kill_register              # -- Begin function asmx_kill_register
    .p2align	1
    .type	asmx_kill_register,@function
asmx_kill_register:                     # @asmx_kill_register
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
    .cfi_remember_state
    mv	s0, a1
    call	compiler_register
    beqz	a0, .LBB2_3
# %bb.1:                                # %next.149
    mv	s1, a0
    addi	a1, s0, 32
    addi	s2, s0, 40
    call	asmx_symbols_remove
    mv	a0, s1
    mv	a1, s2
    call	asmx_symbols_insert
    beqz	a0, .LBB2_3
# %bb.2:                                # %next.164
    lbu	a0, -7(s1)
    lbu	a1, -8(s1)
    lbu	a2, -3(s1)
    lbu	a3, -2(s1)
    lbu	a4, -1(s1)
    lbu	a5, -4(s1)
    lbu	a6, -6(s1)
    lbu	a7, -5(s1)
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
    addi	a2, s0, 48
    li	a1, 1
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
    tail	asmx_host_graph_effect
.LBB2_3:                                # %common.ret
    .cfi_restore_state
    li	a0, 0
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
.Lfunc_end2:
    .size	asmx_kill_register, .Lfunc_end2-asmx_kill_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_read_operand               # -- Begin function asmx_read_operand
    .p2align	1
    .type	asmx_read_operand,@function
asmx_read_operand:                      # @asmx_read_operand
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
    .cfi_remember_state
    mv	s2, a3
    mv	s3, a2
    mv	s0, a1
    mv	s4, a0
    lui	s1, 2
    add	s1, s1, a3
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB3_3
# %bb.1:                                # %bb.literal_value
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	asmx_append_integer
    mv	a1, a0
    li	a0, 0
    sb	zero, 0(a1)
.LBB3_2:                                # %common.ret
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
.LBB3_3:                                # %next.192
    .cfi_restore_state
    mv	a0, s4
    mv	a1, s3
    mv	a2, s2
    call	compiler_register
    mv	s5, a0
    li	a0, 1
    beqz	s5, .LBB3_2
# %bb.4:                                # %next.201
    addi	a1, s3, 32
    mv	a0, s4
    call	asmx_symbols_find
    bnez	a0, .LBB3_8
# %bb.5:                                # %next.210
    addi	a1, s3, 40
    mv	a0, s4
    call	asmx_symbols_find
    beqz	a0, .LBB3_7
# %bb.6:                                # %next.219
    lbu	a0, 81(s3)
    srli	a1, s5, 8
    srli	a2, s5, 16
    lbu	a3, 80(s3)
    lbu	a4, 82(s3)
    lbu	a5, 83(s3)
    lbu	a6, 85(s3)
    slli	a0, a0, 8
    lbu	a7, 84(s3)
    lbu	t0, 86(s3)
    lbu	t1, 87(s3)
    srli	t2, s5, 24
    or	a0, a0, a3
    srli	a3, s5, 32
    slli	a6, a6, 8
    or	a6, a6, a7
    srli	a7, s5, 40
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	t0, t1, t0
    srli	t1, s5, 48
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    or	a5, t0, a6
    or	a0, a0, a4
    slli	a5, a5, 32
    srli	a4, s5, 56
    or	a0, a0, a5
    sb	a3, 52(a0)
    sb	a7, 53(a0)
    sb	t1, 54(a0)
    sb	a4, 55(a0)
    sb	s5, 48(a0)
    sb	a1, 49(a0)
    sb	a2, 50(a0)
    sb	t2, 51(a0)
    j	.LBB3_8
.LBB3_7:                                # %bb.require_register
    lbu	a0, -7(s5)
    lbu	a1, -8(s5)
    lbu	a2, -3(s5)
    lbu	a3, -2(s5)
    lbu	a4, -1(s5)
    lbu	a5, -4(s5)
    lbu	a6, -6(s5)
    lbu	a7, -5(s5)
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
    addi	a2, s3, 48
    mv	a1, s5
    call	asmx_host_graph_read
    beqz	a0, .LBB3_10
.LBB3_8:                                # %bb.emit_read
    lbu	a0, 17(s3)
    lbu	a1, 18(s3)
    lbu	a2, 19(s3)
    lbu	a3, 16(s3)
    lbu	a4, 21(s3)
    lbu	a5, 22(s3)
    lbu	a6, 23(s3)
    lbu	a7, 20(s3)
    slli	t0, a0, 8
    slli	t1, a1, 16
    slli	t2, a2, 24
    or	t0, t0, a3
    slli	t3, a4, 8
    slli	t4, a5, 16
    slli	t5, a6, 24
    or	t3, t3, a7
    or	t4, t5, t4
    or	t1, t2, t1
    or	t2, t4, t3
    or	t0, t1, t0
    slli	t2, t2, 32
    or	t0, t2, t0
    addi	t0, t0, 1
    srli	t1, t0, 32
    srli	t2, t0, 8
    srli	t3, t0, 24
    srli	t4, t0, 16
    srli	t5, t0, 40
    srli	t6, t0, 56
    srli	s5, t0, 48
    sb	t1, 20(s3)
    sb	t5, 21(s3)
    sb	s5, 22(s3)
    sb	t6, 23(s3)
    sb	t0, 16(s3)
    sb	t2, 17(s3)
    sb	t4, 18(s3)
    sb	t3, 19(s3)
    sb	a7, 4(s1)
    sb	a4, 5(s1)
    sb	a5, 6(s1)
    sb	a6, 7(s1)
    sb	a3, 0(s1)
    sb	a0, 1(s1)
    sb	a1, 2(s1)
    sb	a2, 3(s1)
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(read_register_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s2
    mv	a2, s1
    mv	a3, s4
    call	asmx_render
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s2
    call	fputs
    mv	a1, a0
    li	a2, -1
    li	a0, 1
    beq	a1, a2, .LBB3_2
# %bb.9:                                # %next.270
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(temporary_ir)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s0
    mv	a2, s1
    li	a3, 0
    call	asmx_render
    li	a0, 0
    j	.LBB3_2
.LBB3_10:
    li	a0, 1
    j	.LBB3_2
.Lfunc_end3:
    .size	asmx_read_operand, .Lfunc_end3-asmx_read_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_clear_defined              # -- Begin function asmx_clear_defined
    .p2align	1
    .type	asmx_clear_defined,@function
asmx_clear_defined:                     # @asmx_clear_defined
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    addi	a2, a0, 32
    addi	s0, a0, 40
    li	a1, -1
    mv	a0, a2
    call	asmx_symbols_discard
    li	a1, -1
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    tail	asmx_symbols_discard
.Lfunc_end4:
    .size	asmx_clear_defined, .Lfunc_end4-asmx_clear_defined
    .cfi_endproc
                                        # -- End function
    .type	new_register_ir,@object         # @new_register_ir
    .section	.rodata,"a",@progbits
    .globl	new_register_ir
new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"
    .size	new_register_ir, 22

    .type	read_register_ir,@object        # @read_register_ir
    .globl	read_register_ir
read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"
    .size	read_register_ir, 31

    .type	temporary_ir,@object            # @temporary_ir
    .globl	temporary_ir
temporary_ir:
    .asciz	"%t.#0"
    .size	temporary_ir, 6

    .section	".note.GNU-stack","",@progbits
