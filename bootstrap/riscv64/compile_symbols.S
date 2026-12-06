    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_find_contract              # -- Begin function asmx_find_contract
    .p2align	1
    .type	asmx_find_contract,@function
asmx_find_contract:                     # @asmx_find_contract
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    call	asmx_symbols_find
    beqz	a0, .LBB0_2
# %bb.1:                                # %next.8
    lbu	a1, 1(a0)
    lbu	a2, 2(a0)
    lbu	a3, 3(a0)
    lbu	a4, 0(a0)
    lbu	a5, 5(a0)
    lbu	a6, 6(a0)
    lbu	a7, 7(a0)
    lbu	a0, 4(a0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a0, a0, a5
    or	a4, a7, a6
    or	a2, a2, a3
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a0, a0, a1
    lbu	a1, -7(a0)
    lbu	a2, -8(a0)
    lbu	a3, -3(a0)
    lbu	a4, -2(a0)
    lbu	a5, -1(a0)
    lbu	a6, -4(a0)
    lbu	a7, -6(a0)
    lbu	a0, -5(a0)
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
.LBB0_2:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_find_contract, .Lfunc_end0-asmx_find_contract
    .cfi_endproc
                                        # -- End function
    .globl	compiler_note_type              # -- Begin function compiler_note_type
    .p2align	1
    .type	compiler_note_type,@function
compiler_note_type:                     # @compiler_note_type
# %bb.0:                                # %entry
    li	a2, 7
    bltu	a0, a2, .LBB1_3
# %bb.1:                                # %next.23
    li	a2, 1
    li	a3, 13
    sb	a2, 0(a1)
    bltu	a0, a3, .LBB1_3
# %bb.2:                                # %next.29
    sb	a2, 1(a1)
.LBB1_3:                                # %bb.done
    ret
.Lfunc_end1:
    .size	compiler_note_type, .Lfunc_end1-compiler_note_type
                                        # -- End function
    .globl	compiler_remember_contract      # -- Begin function compiler_remember_contract
    .p2align	1
    .type	compiler_remember_contract,@function
compiler_remember_contract:             # @compiler_remember_contract
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -80
    .cfi_def_cfa_offset 80
    sd	ra, 72(sp)                      # 8-byte Folded Spill
    sd	s0, 64(sp)                      # 8-byte Folded Spill
    sd	s1, 56(sp)                      # 8-byte Folded Spill
    sd	s2, 48(sp)                      # 8-byte Folded Spill
    sd	s3, 40(sp)                      # 8-byte Folded Spill
    sd	s4, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 24(sp)                      # 8-byte Folded Spill
    sd	s6, 16(sp)                      # 8-byte Folded Spill
    sd	s7, 8(sp)                       # 8-byte Folded Spill
    sd	s8, 0(sp)                       # 8-byte Folded Spill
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
    mv	s1, a2
    mv	s0, a1
    mv	s3, a0
    lbu	a0, 17(a0)
    lbu	a1, 16(s3)
    lbu	a2, 21(s3)
    lbu	a3, 22(s3)
    lbu	a4, 23(s3)
    lbu	a5, 20(s3)
    lbu	a6, 18(s3)
    lbu	a7, 19(s3)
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
    or	s2, a2, a0
    mv	a0, s2
    mv	a1, s0
    call	asmx_symbols_find
    beqz	a0, .LBB2_2
# %bb.1:                                # %asmx_find_contract.exit
    lbu	a1, 1(a0)
    lbu	a2, 2(a0)
    lbu	a3, 3(a0)
    lbu	a4, 0(a0)
    lbu	a5, 5(a0)
    lbu	a6, 6(a0)
    lbu	a7, 7(a0)
    lbu	a0, 4(a0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a0, a0, a5
    or	a4, a7, a6
    or	a2, a2, a3
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a0, a0, a1
    lbu	a1, -7(a0)
    lbu	a2, -8(a0)
    lbu	a3, -3(a0)
    lbu	a4, -2(a0)
    lbu	a5, -1(a0)
    lbu	a6, -4(a0)
    lbu	a7, -6(a0)
    lbu	a0, -5(a0)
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
    bnez	a0, .LBB2_15
.LBB2_2:                                # %next.43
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
    or	s6, a2, a0
    slli	s5, s6, 3
    mv	a0, s2
    call	strlen
    addi	s5, s5, 24
    addi	s4, a0, 1
    add	a0, s4, s5
    call	malloc
    li	a1, 1
    beqz	a0, .LBB2_16
# %bb.3:                                # %next.62
    lbu	a2, 10(s3)
    lbu	a3, 11(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 8(s3)
    lbu	a7, 9(s3)
    lbu	t0, 13(s3)
    lbu	t1, 12(s3)
    slli	a1, a2, 16
    slli	t2, a3, 24
    slli	t3, a4, 16
    or	a1, t2, a1
    slli	t2, a5, 24
    slli	t4, t0, 8
    or	t2, t2, t3
    slli	t3, a7, 8
    or	t4, t4, t1
    or	t3, t3, a6
    or	t2, t2, t4
    or	a1, a1, t3
    slli	t2, t2, 32
    or	a1, t2, a1
    sb	t1, 4(a0)
    sb	t0, 5(a0)
    sb	a4, 6(a0)
    sb	a5, 7(a0)
    sb	a6, 0(a0)
    sb	a7, 1(a0)
    sb	a2, 2(a0)
    sb	a3, 3(a0)
    srli	a2, s6, 8
    srli	a3, s6, 16
    srli	a4, s6, 24
    srli	a5, s6, 32
    srli	a6, s6, 40
    srli	a7, s6, 48
    srli	t0, s6, 56
    sb	a5, 12(a0)
    sb	a6, 13(a0)
    sb	a7, 14(a0)
    sb	t0, 15(a0)
    li	a5, 7
    sb	s6, 8(a0)
    sb	a2, 9(a0)
    sb	a3, 10(a0)
    sb	a4, 11(a0)
    bltu	a1, a5, .LBB2_6
# %bb.4:                                # %next.23.i
    li	a2, 1
    li	a3, 13
    sb	a2, 0(s1)
    bltu	a1, a3, .LBB2_6
# %bb.5:                                # %next.29.i
    sb	a2, 1(s1)
.LBB2_6:                                # %compiler_note_type.exit
    beqz	s6, .LBB2_12
# %bb.7:                                # %next.79.lr.ph
    addi	a1, s3, 32
    addi	a2, a0, 16
    li	a3, 7
    li	a4, 1
    li	a5, 13
    j	.LBB2_9
.LBB2_8:                                # %compiler_note_type.exit44
                                        #   in Loop: Header=BB2_9 Depth=1
    addi	s6, s6, -1
    addi	a2, a2, 8
    addi	a1, a1, 16
    beqz	s6, .LBB2_12
.LBB2_9:                                # %next.79
                                        # =>This Inner Loop Header: Depth=1
    lbu	a7, 2(a1)
    lbu	t0, 3(a1)
    lbu	t1, 6(a1)
    lbu	t2, 7(a1)
    lbu	t3, 0(a1)
    lbu	t4, 1(a1)
    lbu	t5, 5(a1)
    lbu	t6, 4(a1)
    slli	a6, a7, 16
    slli	s3, t0, 24
    slli	s7, t1, 16
    or	a6, s3, a6
    slli	s3, t2, 24
    slli	s8, t5, 8
    or	s3, s3, s7
    slli	s7, t4, 8
    or	s8, s8, t6
    or	s7, s7, t3
    or	s3, s3, s8
    or	a6, a6, s7
    slli	s3, s3, 32
    or	a6, s3, a6
    sb	t6, 4(a2)
    sb	t5, 5(a2)
    sb	t1, 6(a2)
    sb	t2, 7(a2)
    sb	t3, 0(a2)
    sb	t4, 1(a2)
    sb	a7, 2(a2)
    sb	t0, 3(a2)
    bltu	a6, a3, .LBB2_8
# %bb.10:                               # %next.23.i38
                                        #   in Loop: Header=BB2_9 Depth=1
    sb	a4, 0(s1)
    bltu	a6, a5, .LBB2_8
# %bb.11:                               # %next.29.i41
                                        #   in Loop: Header=BB2_9 Depth=1
    sb	a4, 1(s1)
    j	.LBB2_8
.LBB2_12:                               # %bb.insert
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    add	s3, s5, a0
    sb	a4, -4(s3)
    sb	a5, -3(s3)
    sb	a6, -2(s3)
    sb	a7, -1(s3)
    mv	s1, a0
    sb	a0, -8(s3)
    sb	a1, -7(s3)
    sb	a2, -6(s3)
    sb	a3, -5(s3)
    mv	a0, s3
    mv	a1, s2
    mv	a2, s4
    call	memcpy
    mv	a0, s3
    mv	a1, s0
    call	asmx_symbols_insert
    beqz	a0, .LBB2_14
# %bb.13:
    li	a1, 0
    j	.LBB2_16
.LBB2_14:                               # %next.122
    mv	a0, s1
    call	free
.LBB2_15:                               # %common.ret
    li	a1, 1
.LBB2_16:                               # %common.ret
    mv	a0, a1
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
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
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	compiler_remember_contract, .Lfunc_end2-compiler_remember_contract
    .cfi_endproc
                                        # -- End function
    .globl	asmx_collect_contracts          # -- Begin function asmx_collect_contracts
    .p2align	1
    .type	asmx_collect_contracts,@function
asmx_collect_contracts:                 # @asmx_collect_contracts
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
    .cfi_remember_state
    mv	s0, a6
    mv	s1, a5
    mv	s2, a4
    mv	s3, a3
    mv	s5, a2
    mv	s6, a1
    mv	s4, a0
    addi	s7, a1, 24
    li	s8, -1
    li	s9, -2
.LBB3_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    mv	a1, s6
    li	a2, 0
    mv	a3, s1
    mv	a4, s0
    call	asmx_host_tokenize
    beq	a0, s8, .LBB3_6
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB3_1 Depth=1
    beqz	a0, .LBB3_7
# %bb.3:                                # %next.151
                                        #   in Loop: Header=BB3_1 Depth=1
    lbu	a0, 1(s7)
    lbu	a1, 0(s7)
    lbu	a2, 5(s7)
    lbu	a3, 6(s7)
    lbu	a4, 7(s7)
    lbu	a5, 4(s7)
    lbu	a6, 2(s7)
    lbu	a7, 3(s7)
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
    call	asmx_directive_kind
    addi	a0, a0, -3
    bltu	a0, s9, .LBB3_1
# %bb.4:                                # %bb.parse
                                        #   in Loop: Header=BB3_1 Depth=1
    lbu	a0, 793(s6)
    lbu	a1, 792(s6)
    lbu	a2, 797(s6)
    lbu	a3, 798(s6)
    lbu	a4, 799(s6)
    lbu	a5, 796(s6)
    lbu	a6, 794(s6)
    lbu	a7, 795(s6)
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
    mv	a0, s7
    mv	a2, s5
    call	asmx_signature
    beqz	a0, .LBB3_6
# %bb.5:                                # %next.173
                                        #   in Loop: Header=BB3_1 Depth=1
    mv	a0, s5
    mv	a1, s3
    mv	a2, s2
    call	compiler_remember_contract
    beqz	a0, .LBB3_1
.LBB3_6:                                # %common.ret
    li	a0, 1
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB3_7:                                # %bb.rewind
    .cfi_restore_state
    mv	a0, s4
    li	a1, 0
    li	a2, 0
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    tail	fseek
.Lfunc_end3:
    .size	asmx_collect_contracts, .Lfunc_end3-asmx_collect_contracts
    .cfi_endproc
                                        # -- End function
    .globl	asmx_reference_label            # -- Begin function asmx_reference_label
    .p2align	1
    .type	asmx_reference_label,@function
asmx_reference_label:                   # @asmx_reference_label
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
    mv	s4, a4
    mv	s0, a3
    mv	s2, a2
    mv	s1, a1
    mv	s3, a0
    call	asmx_is_identifier
    beqz	a0, .LBB4_12
# %bb.1:                                # %next.200
    mv	a0, s3
    mv	a1, s2
    call	asmx_symbols_find
    beqz	a0, .LBB4_5
# %bb.2:                                # %bb.found
    lbu	a1, 1(a0)
    lbu	a2, 2(a0)
    lbu	a3, 3(a0)
    lbu	a4, 0(a0)
    lbu	a5, 5(a0)
    lbu	a6, 6(a0)
    lbu	a7, 7(a0)
    lbu	a0, 4(a0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a0, a0, a5
    or	a4, a7, a6
    or	a2, a2, a3
    or	a0, a0, a4
    or	a1, a1, a2
    slli	a0, a0, 32
    or	a1, a1, a0
    lbu	a0, -7(a1)
    lbu	a2, -8(a1)
    lbu	a3, -3(a1)
    lbu	a4, -2(a1)
    lbu	a5, -1(a1)
    lbu	a6, -4(a1)
    lbu	a7, -6(a1)
    lbu	t0, -5(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, t0, a7
    or	a2, a2, a4
    or	a0, a0, a3
    slli	a2, a2, 32
    or	a0, a0, a2
    beqz	s1, .LBB4_12
# %bb.3:                                # %next.263
    lbu	a2, -15(a1)
    lbu	a3, -16(a1)
    lbu	a4, -11(a1)
    lbu	a5, -10(a1)
    lbu	a6, -9(a1)
    lbu	a7, -12(a1)
    lbu	t0, -14(a1)
    lbu	t1, -13(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    slli	a3, a3, 32
    or	a2, a2, a3
    beqz	a2, .LBB4_10
.LBB4_4:
    li	a0, 0
    j	.LBB4_12
.LBB4_5:                                # %next.207
    mv	a0, s4
    call	asmx_host_graph_block
    beqz	a0, .LBB4_12
# %bb.6:                                # %next.212
    mv	s6, a0
    mv	a0, s3
    call	strlen
    mv	s4, a0
    addi	a0, a0, 17
    call	malloc
    beqz	a0, .LBB4_12
# %bb.7:                                # %next.224
    srli	a3, s6, 8
    srli	a4, s6, 16
    srli	a5, s6, 24
    srli	a6, s6, 32
    srli	a7, s6, 40
    srli	t0, s6, 48
    srli	t1, s6, 56
    addi	a2, s4, 1
    srli	t2, s1, 8
    srli	t3, s1, 16
    srli	t4, s1, 24
    sb	zero, 4(a0)
    sb	zero, 5(a0)
    sb	zero, 6(a0)
    sb	zero, 7(a0)
    sb	s1, 0(a0)
    sb	t2, 1(a0)
    sb	t3, 2(a0)
    sb	t4, 3(a0)
    sb	a6, 12(a0)
    sb	a7, 13(a0)
    sb	t0, 14(a0)
    sb	t1, 15(a0)
    sb	s6, 8(a0)
    sb	a3, 9(a0)
    sb	a4, 10(a0)
    sb	a5, 11(a0)
    mv	s4, a0
    addi	s5, a0, 16
    mv	a0, s5
    mv	a1, s3
    call	memcpy
    mv	a0, s5
    mv	a1, s2
    call	asmx_symbols_insert
    beqz	a0, .LBB4_13
# %bb.8:                                # %next.246
    beqz	s1, .LBB4_14
# %bb.9:
    mv	a0, s6
    j	.LBB4_12
.LBB4_10:                               # %next.267
    li	a2, 1
    sb	zero, -12(a1)
    sb	zero, -11(a1)
    sb	zero, -10(a1)
    sb	zero, -9(a1)
    sb	a2, -16(a1)
    sb	zero, -15(a1)
    sb	zero, -14(a1)
    sb	zero, -13(a1)
    li	a1, -1
.LBB4_11:                               # %bb.success.sink.split
    lbu	a2, 1(s0)
    lbu	a3, 0(s0)
    lbu	a4, 2(s0)
    lbu	a5, 3(s0)
    lbu	a6, 5(s0)
    lbu	a7, 6(s0)
    lbu	t0, 7(s0)
    lbu	t1, 4(s0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, t1
    or	a6, t0, a7
    or	a4, a4, a5
    or	a3, a6, a3
    or	a2, a2, a4
    slli	a3, a3, 32
    or	a2, a2, a3
    add	a1, a1, a2
    srli	a2, a1, 32
    srli	a3, a1, 8
    srli	a4, a1, 24
    srli	a5, a1, 16
    srli	a6, a1, 40
    srli	a7, a1, 56
    srli	t0, a1, 48
    sb	a2, 4(s0)
    sb	a6, 5(s0)
    sb	t0, 6(s0)
    sb	a7, 7(s0)
    sb	a1, 0(s0)
    sb	a3, 1(s0)
    sb	a5, 2(s0)
    sb	a4, 3(s0)
.LBB4_12:                               # %common.ret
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
.LBB4_13:                               # %bb.release
    .cfi_restore_state
    mv	a0, s4
    call	free
    j	.LBB4_4
.LBB4_14:
    li	a1, 1
    mv	a0, s6
    j	.LBB4_11
.Lfunc_end4:
    .size	asmx_reference_label, .Lfunc_end4-asmx_reference_label
    .cfi_endproc
                                        # -- End function
    .globl	asmx_reference_function         # -- Begin function asmx_reference_function
    .p2align	1
    .type	asmx_reference_function,@function
asmx_reference_function:                # @asmx_reference_function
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
    mv	s3, a3
    mv	s2, a1
    mv	s1, a2
    li	a1, -3
    mv	s4, a0
    bgeu	a1, s2, .LBB5_2
# %bb.1:                                # %bb.data_symbol
    call	asmx_is_data_name
    bnez	a0, .LBB5_3
    j	.LBB5_16
.LBB5_2:                                # %next.290
    call	asmx_is_identifier
    beqz	a0, .LBB5_16
.LBB5_3:                                # %next.298
    mv	a0, s4
    mv	a1, s3
    call	asmx_symbols_find
    beqz	a0, .LBB5_8
# %bb.4:                                # %bb.found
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
    slli	a1, a2, 32
    or	a1, a1, a0
    lbu	a0, -7(a1)
    lbu	a2, -8(a1)
    lbu	a3, -6(a1)
    lbu	a4, -5(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a0, a0, 48
    or	a3, a3, a4
    srli	a0, a0, 48
    or	a0, a0, a3
    slli	s2, s2, 32
    slli	a0, a0, 32
    srli	a2, s2, 32
    srli	a0, a0, 32
    bne	a2, a0, .LBB5_7
# %bb.5:                                # %next.359
    beqz	s1, .LBB5_12
# %bb.6:                                # %next.361
    lbu	a0, -3(a1)
    lbu	a2, -4(a1)
    lbu	a3, -2(a1)
    lbu	a4, -1(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slliw	a2, a3, 16
    slliw	a3, a4, 24
    slli	a0, a0, 48
    or	a2, a2, a3
    srli	a0, a0, 48
    or	a0, a0, a2
    beqz	a0, .LBB5_14
.LBB5_7:
    li	a0, 0
    j	.LBB5_16
.LBB5_8:                                # %next.305
    mv	a0, s4
    call	strlen
    mv	s5, a0
    addi	a0, a0, 9
    call	malloc
    beqz	a0, .LBB5_16
# %bb.9:                                # %next.317
    addi	a2, s5, 1
    srli	a1, s2, 8
    srli	a3, s2, 16
    srli	a4, s2, 24
    sb	s2, 0(a0)
    sb	a1, 1(a0)
    sb	a3, 2(a0)
    sb	a4, 3(a0)
    srli	a1, s1, 8
    srli	a3, s1, 16
    srli	a4, s1, 24
    sb	s1, 4(a0)
    sb	a1, 5(a0)
    sb	a3, 6(a0)
    sb	a4, 7(a0)
    mv	s2, a0
    addi	s5, a0, 8
    mv	a0, s5
    mv	a1, s4
    call	memcpy
    mv	a0, s5
    mv	a1, s3
    call	asmx_symbols_insert
    beqz	a0, .LBB5_13
# %bb.10:                               # %next.339
    li	a0, 1
    bnez	s1, .LBB5_16
# %bb.11:                               # %next.341
    lbu	a1, 1(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    lbu	a4, 0(s0)
    lbu	a5, 5(s0)
    lbu	a6, 6(s0)
    lbu	a7, 7(s0)
    lbu	t0, 4(s0)
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    or	a2, a2, a3
    or	a4, a4, a5
    or	a1, a1, a2
    slli	a4, a4, 32
    or	a1, a1, a4
    addi	a1, a1, 1
    j	.LBB5_15
.LBB5_12:
    li	a0, 1
    j	.LBB5_16
.LBB5_13:                               # %bb.release
    mv	a0, s2
    call	free
    li	a0, 0
    j	.LBB5_16
.LBB5_14:                               # %next.365
    li	a0, 1
    sb	a0, -4(a1)
    sb	zero, -3(a1)
    sb	zero, -2(a1)
    sb	zero, -1(a1)
    lbu	a1, 1(s0)
    lbu	a2, 0(s0)
    lbu	a3, 2(s0)
    lbu	a4, 3(s0)
    lbu	a5, 5(s0)
    lbu	a6, 6(s0)
    lbu	a7, 7(s0)
    lbu	t0, 4(s0)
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
    addi	a1, a1, -1
.LBB5_15:                               # %common.ret
    srli	a2, a1, 32
    srli	a3, a1, 8
    srli	a4, a1, 24
    srli	a5, a1, 16
    srli	a6, a1, 40
    srli	a7, a1, 56
    srli	t0, a1, 48
    sb	a2, 4(s0)
    sb	a6, 5(s0)
    sb	t0, 6(s0)
    sb	a7, 7(s0)
    sb	a1, 0(s0)
    sb	a3, 1(s0)
    sb	a5, 2(s0)
    sb	a4, 3(s0)
.LBB5_16:                               # %common.ret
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
.Lfunc_end5:
    .size	asmx_reference_function, .Lfunc_end5-asmx_reference_function
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
