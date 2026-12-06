    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_choose_os_pack             # -- Begin function asmx_choose_os_pack
    .p2align	1
    .type	asmx_choose_os_pack,@function
asmx_choose_os_pack:                    # @asmx_choose_os_pack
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
    mv	s1, a3
    mv	s0, a2
    mv	s2, a1
    mv	s3, a0
    li	a2, 4
    mv	a0, a1
    li	a1, 0
    call	asmx_elf_word
    beqz	a0, .LBB0_4
.LBB0_1:                                # %next.12
                                        # =>This Inner Loop Header: Depth=1
    add	a1, a0, s0
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB0_3
# %bb.2:                                # %next.22
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	s2, s2, 8
    li	a2, 4
    mv	a0, s2
    li	a1, 0
    mv	a3, s1
    call	asmx_elf_word
    bnez	a0, .LBB0_1
    j	.LBB0_4
.LBB0_3:                                # %bb.found
    li	a1, 4
    li	a2, 4
    mv	a0, s2
    mv	a3, s1
    call	asmx_elf_word
    add	a0, a0, s0
.LBB0_4:                                # %common.ret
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
    .size	asmx_choose_os_pack, .Lfunc_end0-asmx_choose_os_pack
    .cfi_endproc
                                        # -- End function
    .globl	codegen_os_literal              # -- Begin function codegen_os_literal
    .p2align	1
    .type	codegen_os_literal,@function
codegen_os_literal:                     # @codegen_os_literal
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
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(os_codegen_literals)
    ld	s1, %pcrel_lo(.Lpcrel_hi0)(a0)
    slli	a0, a1, 2
    slli	a1, a1, 5
    add	a0, a0, a1
    add	s1, s1, a0
    addi	a1, s1, -36
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB1_2
# %bb.1:
    li	a0, 0
    j	.LBB1_6
.LBB1_2:                                # %next.54
    addi	a1, s1, -24
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB1_4
# %bb.3:
    li	a0, 2
    j	.LBB1_6
.LBB1_4:                                # %next.54.1
    addi	a1, s1, -12
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB1_7
# %bb.5:
    li	a0, 4
.LBB1_6:                                # %bb.found
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(os_codegen_digits)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    add	a0, a0, a1
.LBB1_7:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	codegen_os_literal, .Lfunc_end1-codegen_os_literal
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_os                    # -- Begin function asmx_emit_os
    .p2align	1
    .type	asmx_emit_os,@function
asmx_emit_os:                           # @asmx_emit_os
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -192
    .cfi_def_cfa_offset 192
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
    .cfi_offset s11, -104
    .cfi_remember_state
    sd	a7, 72(sp)                      # 8-byte Folded Spill
    sd	a6, 48(sp)                      # 8-byte Folded Spill
    sd	a5, 40(sp)                      # 8-byte Folded Spill
    sd	a4, 32(sp)                      # 8-byte Folded Spill
    sd	a3, 24(sp)                      # 8-byte Folded Spill
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    sd	a1, 64(sp)                      # 8-byte Folded Spill
    ld	t1, 192(sp)
    lbu	t0, 24(t1)
    lbu	a1, 25(t1)
    lbu	a2, 26(t1)
    lbu	a3, 27(t1)
    lbu	a4, 28(t1)
    lbu	a5, 29(t1)
    lbu	a6, 30(t1)
    lbu	a7, 31(t1)
    lbu	s11, 40(t1)
    slli	a1, a1, 8
    or	t0, a1, t0
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a1, a7, a6
    lbu	s5, 0(a0)
    lbu	s3, 1(a0)
    lbu	s9, 2(a0)
    lbu	s1, 3(a0)
    lbu	s8, 4(a0)
    lbu	s6, 5(a0)
    lbu	s10, 6(a0)
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    lbu	s0, 7(a0)
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a2, t0
    slli	a1, a1, 32
    or	s7, a1, a0
    li	a2, 4
    mv	a0, s7
    li	a1, 0
    mv	a3, s11
    call	asmx_elf_word
    beqz	a0, .LBB2_8
# %bb.1:                                # %next.97.preheader
    li	s2, 0
    li	s4, 0
    slli	s3, s3, 8
    slli	s6, s6, 8
    or	a1, s3, s5
    or	a2, s6, s8
    ld	s5, 200(sp)
    slli	s9, s9, 16
    slli	s10, s10, 16
    slli	s0, s0, 24
    slli	s1, s1, 24
    or	a3, s0, s10
    or	a4, s1, s9
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a2, a2, 32
    or	s10, a2, a1
    mv	s9, s7
.LBB2_2:                                # %next.97
                                        # =>This Inner Loop Header: Depth=1
    add	a1, a0, s7
    mv	a0, s10
    call	asmx_streq
    bnez	a0, .LBB2_4
# %bb.3:                                # %next.107
                                        #   in Loop: Header=BB2_2 Depth=1
    addi	s9, s9, 16
    addi	s4, s4, 1
    li	a2, 4
    mv	a0, s9
    li	a1, 0
    mv	a3, s11
    call	asmx_elf_word
    addi	s2, s2, 12
    bnez	a0, .LBB2_2
    j	.LBB2_8
.LBB2_4:                                # %bb.found
    li	a1, 4
    li	a2, 4
    mv	a0, s9
    mv	a3, s11
    call	asmx_elf_word
    ld	s0, 80(sp)                      # 8-byte Folded Reload
    addi	a1, s0, 112
    add	s7, s7, a0
    mv	a0, s7
    call	asmx_find_contract
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(os_codegen_conflict)
    ld	s1, %pcrel_lo(.Lpcrel_hi2)(a1)
    bnez	a0, .LBB2_6
# %bb.5:                                # %next.130
    addi	a1, s0, 104
    mv	a0, s7
    call	asmx_symbols_find
    beqz	a0, .LBB2_10
.LBB2_6:
    ld	s0, 192(sp)
.LBB2_7:                                # %bb.diagnostic
    srli	a0, s1, 8
    srli	a1, s1, 16
    srli	a2, s1, 24
    srli	a3, s1, 32
    srli	a4, s1, 40
    srli	a5, s1, 48
    srli	a6, s1, 56
    sb	a3, 116(s0)
    sb	a4, 117(s0)
    sb	a5, 118(s0)
    sb	a6, 119(s0)
    sb	s1, 112(s0)
    sb	a0, 113(s0)
    sb	a1, 114(s0)
    sb	a2, 115(s0)
    srli	a0, s10, 8
    srli	a1, s10, 16
    srli	a2, s10, 24
    srli	a3, s10, 32
    srli	a4, s10, 40
    srli	a5, s10, 48
    srli	a6, s10, 56
    sb	a3, 124(s0)
    sb	a4, 125(s0)
    sb	a5, 126(s0)
    sb	a6, 127(s0)
    sb	s10, 120(s0)
    sb	a0, 121(s0)
    sb	a1, 122(s0)
    sb	a2, 123(s0)
    srli	a0, s7, 8
    srli	a1, s7, 16
    srli	a2, s7, 24
    srli	a3, s7, 32
    srli	a4, s7, 40
    srli	a5, s7, 48
    srli	a6, s7, 56
    sb	a3, 108(s0)
    sb	a4, 109(s0)
    sb	a5, 110(s0)
    sb	a6, 111(s0)
    sb	s7, 104(s0)
    sb	a0, 105(s0)
    sb	a1, 106(s0)
    sb	a2, 107(s0)
.LBB2_8:                                # %bb.invalid
    li	a0, 1
.LBB2_9:                                # %common.ret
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
    .cfi_restore s11
    addi	sp, sp, 192
    .cfi_def_cfa_offset 0
    ret
.LBB2_10:                               # %next.139
    .cfi_restore_state
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    seqz	a0, a0
    snez	a1, s5
    or	a0, a0, a1
    ld	s0, 192(sp)
    bnez	a0, .LBB2_13
# %bb.11:                               # %next.143
    lbu	a0, 9(s0)
    lbu	a1, 8(s0)
    lbu	a2, 13(s0)
    lbu	a3, 14(s0)
    lbu	a4, 15(s0)
    lbu	a5, 12(s0)
    lbu	a6, 10(s0)
    lbu	a7, 11(s0)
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
    beqz	a0, .LBB2_24
# %bb.12:                               # %next.147
    li	a2, 4
    mv	a1, s2
    mv	a3, s11
    call	asmx_elf_word
    beqz	a0, .LBB2_26
.LBB2_13:                               # %bb.contract
    lbu	a0, 1(s0)
    lbu	a1, 2(s0)
    lbu	a2, 0(s0)
    lbu	a3, 3(s0)
    lbu	a4, 4(s0)
    lbu	a5, 5(s0)
    lbu	a6, 6(s0)
    lbu	a7, 7(s0)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a3, a3, 24
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a5, a5, 8
    or	a1, a1, a0
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a7, a6
    li	a0, 1
    or	a2, a2, a4
    sll	a3, a0, s4
    slli	a2, a2, 32
    or	a1, a1, a3
    or	a1, a1, a2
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
    lbu	a3, 11(s9)
    lbu	a2, 8(s9)
    addi	a1, s0, 48
    sb	zero, 52(s0)
    sb	zero, 53(s0)
    sb	zero, 54(s0)
    sb	zero, 55(s0)
    sb	a3, 48(s0)
    sb	zero, 49(s0)
    sb	zero, 50(s0)
    sb	zero, 51(s0)
    sb	zero, 60(s0)
    sb	zero, 61(s0)
    sb	zero, 62(s0)
    sb	zero, 63(s0)
    sb	a2, 56(s0)
    sb	zero, 57(s0)
    sb	zero, 58(s0)
    sb	zero, 59(s0)
    sb	zero, 68(s0)
    sb	zero, 69(s0)
    sb	zero, 70(s0)
    sb	zero, 71(s0)
    sb	a0, 64(s0)
    sb	zero, 65(s0)
    sb	zero, 66(s0)
    sb	zero, 67(s0)
    sb	zero, 76(s0)
    sb	zero, 77(s0)
    sb	zero, 78(s0)
    sb	zero, 79(s0)
    sb	a0, 72(s0)
    sb	zero, 73(s0)
    sb	zero, 74(s0)
    sb	zero, 75(s0)
    sb	zero, 84(s0)
    sb	zero, 85(s0)
    sb	zero, 86(s0)
    sb	zero, 87(s0)
    sb	a0, 80(s0)
    sb	zero, 81(s0)
    sb	zero, 82(s0)
    sb	zero, 83(s0)
    sb	zero, 92(s0)
    sb	zero, 93(s0)
    sb	zero, 94(s0)
    sb	zero, 95(s0)
    li	a4, 6
    sb	a0, 88(s0)
    sb	zero, 89(s0)
    sb	zero, 90(s0)
    sb	zero, 91(s0)
    bne	a3, a4, .LBB2_18
# %bb.14:                               # %bb.exit_call
    li	a0, 2
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    bne	a2, a0, .LBB2_8
# %bb.15:                               # %bb.emit.thread
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(os_codegen_comma)
    ld	a2, %pcrel_lo(.Lpcrel_hi6)(a0)
    ld	t2, 192(sp)
    addi	a0, t2, 96
    srli	a3, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t1, a2, 56
    sb	a6, 100(t2)
    sb	a7, 101(t2)
    sb	t0, 102(t2)
    sb	t1, 103(t2)
    sb	a2, 96(t2)
    sb	a3, 97(t2)
    sb	a4, 98(t2)
    sb	a5, 99(t2)
    ld	t1, 56(sp)                      # 8-byte Folded Reload
    lbu	a2, 12(t1)
    lbu	a3, 13(t1)
    lbu	a4, 14(t1)
    lbu	a5, 15(t1)
    lbu	a6, 8(t1)
    lbu	a7, 9(t1)
    lbu	t0, 10(t1)
    lbu	t1, 11(t1)
    sb	a2, 108(t2)
    sb	a3, 109(t2)
    sb	a4, 110(t2)
    sb	a5, 111(t2)
    sb	a6, 104(t2)
    sb	a7, 105(t2)
    sb	t0, 106(t2)
    sb	t1, 107(t2)
    li	a3, 0
    mv	a2, s7
    ld	a4, 80(sp)                      # 8-byte Folded Reload
    ld	a5, 24(sp)                      # 8-byte Folded Reload
    ld	a6, 32(sp)                      # 8-byte Folded Reload
    ld	a7, 40(sp)                      # 8-byte Folded Reload
    ld	t0, 48(sp)                      # 8-byte Folded Reload
    sd	t0, 0(sp)
    ld	t0, 72(sp)                      # 8-byte Folded Reload
    sd	t0, 8(sp)
    call	asmx_emit_bound_call
    bnez	a0, .LBB2_8
# %bb.16:                               # %next.297
    ld	a7, 80(sp)                      # 8-byte Folded Reload
    lbu	a0, 9(a7)
    lbu	a1, 8(a7)
    lbu	a2, 13(a7)
    lbu	a3, 14(a7)
    lbu	a4, 15(a7)
    lbu	a5, 12(a7)
    lbu	a6, 10(a7)
    lbu	a7, 11(a7)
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
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(os_codegen_unreachable)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB2_8
# %bb.17:
    li	a0, 2
    j	.LBB2_9
.LBB2_18:                               # %next.214
    zext.b	a0, a2
    slli	a0, a0, 1
    addi	a0, a0, 2
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    bne	a2, a0, .LBB2_8
# %bb.19:                               # %next.223
    ld	t2, 56(sp)                      # 8-byte Folded Reload
    lbu	s5, 8(t2)
    lbu	s10, 9(t2)
    lbu	s4, 10(t2)
    lbu	s8, 11(t2)
    lbu	a2, 9(s9)
    lbu	s6, 12(t2)
    lbu	s3, 13(t2)
    lbu	s11, 14(t2)
    lbu	s2, 15(t2)
    beqz	a2, .LBB2_23
# %bb.20:                               # %next.231
    lbu	a0, 10(s9)
    slli	a0, a0, 4
    add	s1, t2, a0
    lbu	a0, 25(s1)
    lbu	a3, 24(s1)
    lbu	a4, 29(s1)
    lbu	a5, 30(s1)
    lbu	a6, 31(s1)
    lbu	a7, 28(s1)
    lbu	t0, 26(s1)
    lbu	t1, 27(s1)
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
    or	a0, a0, a3
    lbu	a3, 0(a0)
    li	a4, 64
    bne	a3, a4, .LBB2_23
# %bb.21:                               # %next.246
    mv	s0, a1
    mv	a1, a2
    call	codegen_os_literal
    beqz	a0, .LBB2_8
# %bb.22:                               # %next.253
    mv	a1, s0
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    sb	a5, 28(s1)
    sb	a6, 29(s1)
    sb	a7, 30(s1)
    sb	t0, 31(s1)
    sb	a0, 24(s1)
    sb	a2, 25(s1)
    sb	a3, 26(s1)
    sb	a4, 27(s1)
    ld	t2, 56(sp)                      # 8-byte Folded Reload
.LBB2_23:                               # %bb.emit
    slli	s10, s10, 8
    slli	s4, s4, 16
    slli	s8, s8, 24
    or	a0, s10, s5
    slli	s3, s3, 8
    slli	s11, s11, 16
    slli	s2, s2, 24
    or	a2, s3, s6
    or	a3, s2, s11
    or	a4, s8, s4
    or	a2, a2, a3
    or	a4, a4, a0
    slli	a2, a2, 32
    addi	a0, t2, 16
    or	a3, a2, a4
    mv	a2, s7
    ld	a4, 80(sp)                      # 8-byte Folded Reload
    ld	a5, 24(sp)                      # 8-byte Folded Reload
    ld	a6, 32(sp)                      # 8-byte Folded Reload
    ld	a7, 40(sp)                      # 8-byte Folded Reload
    ld	t0, 48(sp)                      # 8-byte Folded Reload
    sd	t0, 0(sp)
    ld	t0, 72(sp)                      # 8-byte Folded Reload
    sd	t0, 8(sp)
    call	asmx_emit_bound_call
    bnez	a0, .LBB2_8
    j	.LBB2_9
.LBB2_24:
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(os_codegen_missing)
    ld	s1, %pcrel_lo(.Lpcrel_hi3)(a0)
.LBB2_25:                               # %bb.diagnostic
    ld	s7, 72(sp)                      # 8-byte Folded Reload
    j	.LBB2_7
.LBB2_26:                               # %next.159
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(os_codegen_unavailable)
    lui	a1, 16382
    ld	s1, %pcrel_lo(.Lpcrel_hi4)(a0)
    srl	a0, a1, s4
    andi	a0, a0, 1
    beqz	a0, .LBB2_25
# %bb.27:                               # %next.165
    addi	a0, s4, -16
    li	a1, -3
    bltu	a0, a1, .LBB2_13
# %bb.28:                               # %next.171
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(os_codegen_wasm)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    li	a2, 4
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    call	strncmp
    bnez	a0, .LBB2_13
    j	.LBB2_25
.Lfunc_end2:
    .size	asmx_emit_os, .Lfunc_end2-asmx_emit_os
    .cfi_endproc
                                        # -- End function
    .globl	emit_os_declaration             # -- Begin function emit_os_declaration
    .p2align	1
    .type	emit_os_declaration,@function
emit_os_declaration:                    # @emit_os_declaration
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
    mv	s1, a4
    mv	s0, a3
    mv	s4, a2
    mv	s3, a1
    mv	s5, a0
    lui	s2, 2
    add	s2, s2, a4
    mv	a0, a1
    call	asmx_llvm_type
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 12(s2)
    sb	a5, 13(s2)
    sb	a6, 14(s2)
    sb	a7, 15(s2)
    sb	a0, 8(s2)
    sb	a1, 9(s2)
    sb	a2, 10(s2)
    sb	a3, 11(s2)
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(os_codegen_declare)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a0, s1
    mv	a2, s2
    mv	a3, s5
    call	asmx_render
    beqz	s4, .LBB3_4
# %bb.1:                                # %bb.parameter_type.peel
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(os_codegen_i64)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    addi	s6, s4, -1
    beqz	s6, .LBB3_4
# %bb.2:                                # %bb.parameter_type.preheader
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(os_codegen_separator)
.Lpcrel_hi11:
    auipc	a2, %got_pcrel_hi(os_codegen_i64)
    ld	s4, %pcrel_lo(.Lpcrel_hi10)(a1)
    ld	s5, %pcrel_lo(.Lpcrel_hi11)(a2)
.LBB3_3:                                # %bb.parameter_type
                                        # =>This Inner Loop Header: Depth=1
    mv	a1, s4
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	a1, s5
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    addi	s6, s6, -1
    bnez	s6, .LBB3_3
.LBB3_4:                                # %bb.close
    li	a1, 6
    beq	s3, a1, .LBB3_6
# %bb.5:                                # %bb.close
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(os_codegen_close)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    j	.LBB3_7
.LBB3_6:
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(os_codegen_exit)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
.LBB3_7:                                # %bb.close
    mv	a2, s2
    li	a3, 0
    call	asmx_render
    mv	a0, s1
    mv	a1, s0
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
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
.Lfunc_end3:
    .size	emit_os_declaration, .Lfunc_end3-emit_os_declaration
    .cfi_endproc
                                        # -- End function
    .globl	asmx_declare_os                 # -- Begin function asmx_declare_os
    .p2align	1
    .type	asmx_declare_os,@function
asmx_declare_os:                        # @asmx_declare_os
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -160
    .cfi_def_cfa_offset 160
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
    .cfi_offset s11, -104
    mv	s11, a2
    mv	s0, a1
    lbu	a1, 1(a1)
    lbu	a2, 0(s0)
    lbu	a3, 5(s0)
    lbu	a4, 6(s0)
    lbu	a5, 7(s0)
    lbu	a6, 4(s0)
    lbu	a7, 2(s0)
    lbu	t0, 3(s0)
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
    or	s1, a2, a1
    beqz	s1, .LBB4_25
# %bb.1:                                # %next.422.lr.ph
    li	s3, 0
    lbu	a1, 9(s0)
    lbu	a2, 8(s0)
    lbu	a3, 10(s0)
    lbu	a4, 11(s0)
    lbu	a5, 13(s0)
    lbu	a6, 12(s0)
    lbu	a7, 14(s0)
    lbu	t0, 15(s0)
    slli	a1, a1, 8
    slli	a3, a3, 16
    or	a1, a1, a2
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a2, a5, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, t0, a7
    lbu	a5, 25(s0)
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a2, a2, 32
    lbu	a3, 24(s0)
    lbu	a4, 26(s0)
    lbu	a6, 27(s0)
    or	s5, a2, a1
    slli	a5, a5, 8
    lbu	a1, 29(s0)
    lbu	a2, 30(s0)
    lbu	a7, 28(s0)
    lbu	t0, 31(s0)
    slli	a4, a4, 16
    slli	a6, a6, 24
    or	a3, a3, a5
    or	a4, a6, a4
    slli	a1, a1, 8
    slli	a2, a2, 16
    slli	t0, t0, 24
    lbu	a5, 33(s0)
    or	a1, a1, a7
    or	a2, t0, a2
    or	a3, a3, a4
    or	a1, a1, a2
    lbu	a2, 32(s0)
    lbu	a4, 34(s0)
    lbu	a6, 35(s0)
    slli	a5, a5, 8
    lbu	a7, 36(s0)
    lbu	t0, 37(s0)
    lbu	t1, 38(s0)
    lbu	t2, 39(s0)
    slli	a1, a1, 32
    or	a2, a2, a5
    slli	a4, a4, 16
    slli	a6, a6, 24
    or	a4, a6, a4
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a5, t0, a7
    or	a6, t2, t1
    or	a2, a2, a4
    or	a4, a6, a5
    slli	a4, a4, 32
    lbu	a5, 1(a0)
    or	s8, a1, a3
    or	s4, a4, a2
    lbu	s2, 40(s0)
    lbu	a1, 0(a0)
    lbu	a2, 2(a0)
    lbu	a3, 3(a0)
    slli	a5, a5, 8
    lbu	a4, 4(a0)
    lbu	a6, 5(a0)
    lbu	a7, 6(a0)
    lbu	t0, 7(a0)
    addi	a0, a0, 104
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    or	a1, a1, a5
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a0, a6, a4
    or	a3, t0, a7
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a0, a0, 32
.Lpcrel_hi14:
    auipc	a2, %got_pcrel_hi(os_codegen_declare)
    lui	s7, 2
    ld	a2, %pcrel_lo(.Lpcrel_hi14)(a2)
    sd	a2, 24(sp)                      # 8-byte Folded Spill
.Lpcrel_hi15:
    auipc	a2, %got_pcrel_hi(os_codegen_close)
.Lpcrel_hi16:
    auipc	a3, %got_pcrel_hi(os_codegen_exit)
    ld	a2, %pcrel_lo(.Lpcrel_hi15)(a2)
    sd	a2, 8(sp)                       # 8-byte Folded Spill
    ld	a2, %pcrel_lo(.Lpcrel_hi16)(a3)
    sd	a2, 16(sp)                      # 8-byte Folded Spill
    or	s6, a0, a1
    add	s7, s7, s11
    sd	s8, 32(sp)                      # 8-byte Folded Spill
    sd	s5, 40(sp)                      # 8-byte Folded Spill
    sd	s11, 0(sp)                      # 8-byte Folded Spill
    j	.LBB4_4
.LBB4_2:                                # %emit_os_declaration.exit
                                        #   in Loop: Header=BB4_4 Depth=1
    mv	a2, s7
    li	a3, 0
    call	asmx_render
    mv	a0, s11
    mv	a1, s6
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB4_27
.LBB4_3:                                # %bb.advance
                                        #   in Loop: Header=BB4_4 Depth=1
    srli	s1, s1, 1
    addi	s8, s8, 16
    addi	s3, s3, 1
    beqz	s1, .LBB4_25
.LBB4_4:                                # %next.422
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_10 Depth 2
                                        #     Child Loop BB4_22 Depth 2
    andi	a0, s1, 1
    beqz	a0, .LBB4_3
# %bb.5:                                # %next.426
                                        #   in Loop: Header=BB4_4 Depth=1
    beqz	s5, .LBB4_15
# %bb.6:                                # %next.428
                                        #   in Loop: Header=BB4_4 Depth=1
    slli	a0, s3, 2
    slli	a1, s3, 3
    add	a0, a0, a1
    add	s10, a0, s5
    li	a2, 4
    mv	a0, s10
    li	a1, 0
    mv	a3, s2
    call	asmx_elf_word
    beqz	a0, .LBB4_15
# %bb.7:                                # %next.442
                                        #   in Loop: Header=BB4_4 Depth=1
    mv	s9, a0
    li	a1, 8
    li	a2, 4
    mv	a0, s10
    mv	a3, s2
    call	asmx_elf_word
    beqz	a0, .LBB4_18
# %bb.8:                                # %next.451
                                        #   in Loop: Header=BB4_4 Depth=1
    add	s11, a0, s4
    j	.LBB4_10
.LBB4_9:                                # %bb.next_dependency
                                        #   in Loop: Header=BB4_10 Depth=2
    addi	s11, s11, 8
.LBB4_10:                               # %next.451
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    li	a2, 4
    mv	a0, s11
    li	a1, 0
    mv	a3, s2
    call	asmx_elf_word
    beqz	a0, .LBB4_18
# %bb.11:                               # %next.463
                                        #   in Loop: Header=BB4_10 Depth=2
    add	s5, a0, s4
    mv	a0, s5
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    call	asmx_symbols_find
    bnez	a0, .LBB4_26
# %bb.12:                               # %next.473
                                        #   in Loop: Header=BB4_10 Depth=2
    mv	a0, s5
    addi	a1, s0, 16
    call	asmx_symbols_find
    bnez	a0, .LBB4_9
# %bb.13:                               # %next.480
                                        #   in Loop: Header=BB4_10 Depth=2
    mv	a0, s5
    addi	a1, s0, 16
    call	asmx_symbols_insert
    li	s5, 1
    beqz	a0, .LBB4_28
# %bb.14:                               # %next.487
                                        #   in Loop: Header=BB4_10 Depth=2
    li	a1, 4
    li	a2, 4
    mv	a0, s11
    mv	a3, s2
    call	asmx_elf_word
    add	a0, a0, s4
    mv	a1, s6
    call	fputs
    li	a1, -1
    bne	a0, a1, .LBB4_9
    j	.LBB4_28
.LBB4_15:                               # %bb.declaration
                                        #   in Loop: Header=BB4_4 Depth=1
    li	a1, 4
    li	a2, 4
    mv	a0, s8
    mv	a3, s2
    call	asmx_elf_word
    lbu	s10, 8(s8)
    lbu	s9, 11(s8)
    ld	s5, 32(sp)                      # 8-byte Folded Reload
    add	s5, s5, a0
    mv	a0, s9
    call	asmx_llvm_type
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 12(s7)
    sb	a5, 13(s7)
    sb	a6, 14(s7)
    sb	a7, 15(s7)
    sb	a0, 8(s7)
    sb	a1, 9(s7)
    sb	a2, 10(s7)
    sb	a3, 11(s7)
    mv	a0, s11
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    mv	a2, s7
    mv	a3, s5
    call	asmx_render
    beqz	s10, .LBB4_17
# %bb.16:                               # %bb.parameter_type.peel.i
                                        #   in Loop: Header=BB4_4 Depth=1
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(os_codegen_i64)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    mv	a2, s7
    li	a3, 0
    call	asmx_render
    li	a1, 1
    bne	s10, a1, .LBB4_21
.LBB4_17:                               #   in Loop: Header=BB4_4 Depth=1
    ld	s5, 40(sp)                      # 8-byte Folded Reload
    j	.LBB4_23
.LBB4_18:                               # %bb.globals
                                        #   in Loop: Header=BB4_4 Depth=1
    li	a1, 4
    li	a2, 4
    mv	a0, s10
    mv	a3, s2
    call	asmx_elf_word
    li	s10, -1
    beqz	a0, .LBB4_20
# %bb.19:                               # %next.517
                                        #   in Loop: Header=BB4_4 Depth=1
    add	a0, a0, s4
    mv	a1, s6
    call	fputs
    beq	a0, s10, .LBB4_27
.LBB4_20:                               # %bb.definition
                                        #   in Loop: Header=BB4_4 Depth=1
    add	a0, s9, s4
    mv	a1, s6
    call	fputs
    ld	s11, 0(sp)                      # 8-byte Folded Reload
    ld	s5, 40(sp)                      # 8-byte Folded Reload
    bne	a0, s10, .LBB4_3
    j	.LBB4_27
.LBB4_21:                               # %bb.parameter_type.i.preheader
                                        #   in Loop: Header=BB4_4 Depth=1
    addi	s10, s10, -1
    ld	s5, 40(sp)                      # 8-byte Folded Reload
.LBB4_22:                               # %bb.parameter_type.i
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(os_codegen_separator)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    mv	a2, s7
    li	a3, 0
    call	asmx_render
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(os_codegen_i64)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    mv	a2, s7
    li	a3, 0
    call	asmx_render
    addi	s10, s10, -1
    bnez	s10, .LBB4_22
.LBB4_23:                               # %emit_os_declaration.exit
                                        #   in Loop: Header=BB4_4 Depth=1
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    li	a2, 6
    beq	s9, a2, .LBB4_2
# %bb.24:                               # %emit_os_declaration.exit
                                        #   in Loop: Header=BB4_4 Depth=1
    ld	a1, 8(sp)                       # 8-byte Folded Reload
    j	.LBB4_2
.LBB4_25:
    li	s5, 0
    j	.LBB4_28
.LBB4_26:                               # %bb.diagnostic
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(os_codegen_import_conflict)
    ld	a0, %pcrel_lo(.Lpcrel_hi20)(a0)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 116(s0)
    sb	a5, 117(s0)
    sb	a6, 118(s0)
    sb	a7, 119(s0)
    sb	a0, 112(s0)
    sb	a1, 113(s0)
    sb	a2, 114(s0)
    sb	a3, 115(s0)
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a6, s5, 56
    sb	a3, 108(s0)
    sb	a4, 109(s0)
    sb	a5, 110(s0)
    sb	a6, 111(s0)
    sb	s5, 104(s0)
    sb	a0, 105(s0)
    sb	a1, 106(s0)
    sb	a2, 107(s0)
.LBB4_27:
    li	s5, 1
.LBB4_28:                               # %common.ret
    mv	a0, s5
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
    .cfi_restore s11
    addi	sp, sp, 160
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	asmx_declare_os, .Lfunc_end4-asmx_declare_os
    .cfi_endproc
                                        # -- End function
    .type	os_codegen_literals,@object     # @os_codegen_literals
    .section	.rodata,"a",@progbits
    .globl	os_codegen_literals
os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"
    .size	os_codegen_literals, 108

    .type	os_codegen_digits,@object       # @os_codegen_digits
    .globl	os_codegen_digits
os_codegen_digits:
    .asciz	"0\0001\0002"
    .size	os_codegen_digits, 6

    .type	os_codegen_comma,@object        # @os_codegen_comma
    .globl	os_codegen_comma
os_codegen_comma:
    .asciz	","
    .size	os_codegen_comma, 2

    .type	os_codegen_separator,@object    # @os_codegen_separator
    .globl	os_codegen_separator
os_codegen_separator:
    .asciz	", "
    .size	os_codegen_separator, 3

    .type	os_codegen_wasm,@object         # @os_codegen_wasm
    .globl	os_codegen_wasm
os_codegen_wasm:
    .asciz	"wasm"
    .size	os_codegen_wasm, 5

    .type	os_codegen_unreachable,@object  # @os_codegen_unreachable
    .globl	os_codegen_unreachable
os_codegen_unreachable:
    .asciz	"  unreachable\n"
    .size	os_codegen_unreachable, 15

    .type	os_codegen_declare,@object      # @os_codegen_declare
    .globl	os_codegen_declare
os_codegen_declare:
    .asciz	"declare #b @#s("
    .size	os_codegen_declare, 16

    .type	os_codegen_i64,@object          # @os_codegen_i64
    .globl	os_codegen_i64
os_codegen_i64:
    .asciz	"i64"
    .size	os_codegen_i64, 4

    .type	os_codegen_close,@object        # @os_codegen_close
    .globl	os_codegen_close
os_codegen_close:
    .asciz	")\n"
    .size	os_codegen_close, 3

    .type	os_codegen_exit,@object         # @os_codegen_exit
    .globl	os_codegen_exit
os_codegen_exit:
    .asciz	") noreturn\n"
    .size	os_codegen_exit, 12

    .type	os_codegen_missing,@object      # @os_codegen_missing
    .globl	os_codegen_missing
os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"
    .size	os_codegen_missing, 35

    .type	os_codegen_unavailable,@object  # @os_codegen_unavailable
    .globl	os_codegen_unavailable
os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"
    .size	os_codegen_unavailable, 31

    .type	os_codegen_conflict,@object     # @os_codegen_conflict
    .globl	os_codegen_conflict
os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"
    .size	os_codegen_conflict, 45

    .type	os_codegen_import_conflict,@object # @os_codegen_import_conflict
    .globl	os_codegen_import_conflict
os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"
    .size	os_codegen_import_conflict, 35

    .section	".note.GNU-stack","",@progbits
