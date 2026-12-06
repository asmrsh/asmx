    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_compile_ir                 # -- Begin function asmx_compile_ir
    .p2align	1
    .type	asmx_compile_ir,@function
asmx_compile_ir:                        # @asmx_compile_ir
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -288
    .cfi_def_cfa_offset 288
    sd	ra, 280(sp)                     # 8-byte Folded Spill
    sd	s0, 272(sp)                     # 8-byte Folded Spill
    sd	s1, 264(sp)                     # 8-byte Folded Spill
    sd	s2, 256(sp)                     # 8-byte Folded Spill
    sd	s3, 248(sp)                     # 8-byte Folded Spill
    sd	s4, 240(sp)                     # 8-byte Folded Spill
    sd	s5, 232(sp)                     # 8-byte Folded Spill
    sd	s6, 224(sp)                     # 8-byte Folded Spill
    sd	s7, 216(sp)                     # 8-byte Folded Spill
    sd	s8, 208(sp)                     # 8-byte Folded Spill
    sd	s9, 200(sp)                     # 8-byte Folded Spill
    sd	s10, 192(sp)                    # 8-byte Folded Spill
    sd	s11, 184(sp)                    # 8-byte Folded Spill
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
    sd	a4, 176(sp)                     # 8-byte Folded Spill
    sd	a3, 168(sp)                     # 8-byte Folded Spill
    mv	s3, a0
    sd	zero, 104(sp)                   # 8-byte Folded Spill
    li	s2, 0
    lbu	a0, 1(a2)
    lbu	a3, 0(a2)
    lbu	a4, 2(a2)
    lbu	a5, 3(a2)
    slli	a0, a0, 8
    lbu	a6, 5(a2)
    lbu	a7, 6(a2)
    lbu	t0, 7(a2)
    lbu	t1, 4(a2)
    or	a0, a0, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, t1
    or	a5, t0, a7
    or	a0, a0, a4
    or	a3, a3, a5
    slli	a3, a3, 32
    lbu	a4, 9(a2)
    or	s0, a3, a0
    lbu	a0, 8(a2)
    lbu	a3, 10(a2)
    lbu	a5, 11(a2)
    lbu	a6, 13(a2)
    slli	a4, a4, 8
    lbu	a7, 12(a2)
    lbu	t0, 14(a2)
    lbu	t1, 15(a2)
    or	a0, a0, a4
    slli	a3, a3, 16
    slli	a5, a5, 24
    slli	a6, a6, 8
    or	a3, a3, a5
    or	a4, a6, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    lbu	a6, 17(a2)
    or	a0, a0, a3
    or	a4, a4, a5
    slli	a4, a4, 32
    lbu	a3, 16(a2)
    lbu	a5, 18(a2)
    lbu	a7, 19(a2)
    or	s7, a4, a0
    slli	a6, a6, 8
    lbu	a0, 21(a2)
    lbu	a4, 22(a2)
    lbu	t0, 20(a2)
    lbu	t1, 23(a2)
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a3, a6, a3
    or	a5, a7, a5
    slli	a0, a0, 8
    slli	a4, a4, 16
    slli	t1, t1, 24
    lbu	a6, 25(a2)
    or	a0, a0, t0
    or	a4, t1, a4
    or	a3, a3, a5
    or	a0, a0, a4
    lbu	a4, 24(a2)
    lbu	a5, 26(a2)
    lbu	a7, 27(a2)
    slli	a6, a6, 8
    lbu	t0, 28(a2)
    lbu	t1, 29(a2)
    lbu	t2, 30(a2)
    lbu	t3, 31(a2)
    slli	a0, a0, 32
    or	a4, a6, a4
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a5, a7, a5
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a6, t1, t0
    or	a7, t3, t2
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a5, a5, 32
    lbu	a6, 33(a2)
    or	s9, a0, a3
    or	a4, a4, a5
    sd	a4, 128(sp)                     # 8-byte Folded Spill
    lbu	a0, 32(a2)
    lbu	a3, 34(a2)
    lbu	a4, 35(a2)
    lbu	a5, 37(a2)
    slli	a6, a6, 8
    lbu	a7, 36(a2)
    lbu	t0, 38(a2)
    lbu	t1, 39(a2)
    or	a0, a6, a0
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a4, a5, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    lbu	a6, 41(a2)
    or	a0, a0, a3
    or	a4, a4, a5
    slli	a4, a4, 32
    lbu	a3, 40(a2)
    lbu	a5, 42(a2)
    lbu	a7, 43(a2)
    or	a0, a0, a4
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    slli	a6, a6, 8
    lbu	a0, 45(a2)
    lbu	a4, 46(a2)
    lbu	t0, 44(a2)
    lbu	t1, 47(a2)
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a3, a6, a3
    or	a5, a7, a5
    slli	a0, a0, 8
    slli	a4, a4, 16
    slli	t1, t1, 24
    lbu	a6, 49(a2)
    or	a0, a0, t0
    or	a4, t1, a4
    or	a3, a3, a5
    or	a0, a0, a4
    lbu	a4, 48(a2)
    lbu	a5, 50(a2)
    lbu	a7, 51(a2)
    slli	a6, a6, 8
    lbu	t0, 52(a2)
    lbu	t1, 53(a2)
    lbu	t2, 54(a2)
    lbu	t3, 55(a2)
    slli	a0, a0, 32
    or	a4, a6, a4
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a5, a7, a5
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a6, t1, t0
    or	a7, t3, t2
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a5, a5, 32
    lbu	a6, 57(a2)
    or	a0, a0, a3
    sd	a0, 160(sp)                     # 8-byte Folded Spill
    or	a4, a4, a5
    sd	a4, 120(sp)                     # 8-byte Folded Spill
    lbu	a0, 56(a2)
    lbu	a3, 58(a2)
    lbu	a4, 59(a2)
    lbu	a5, 61(a2)
    slli	a6, a6, 8
    lbu	a7, 60(a2)
    lbu	t0, 62(a2)
    lbu	t1, 63(a2)
    or	a0, a6, a0
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    or	a3, a3, a4
    or	a4, a5, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    lbu	a6, 65(a2)
    or	a0, a0, a3
    or	a4, a4, a5
    slli	a4, a4, 32
    lbu	a3, 64(a2)
    lbu	a5, 66(a2)
    lbu	a7, 67(a2)
    or	a0, a0, a4
    sd	a0, 152(sp)                     # 8-byte Folded Spill
    slli	a6, a6, 8
    lbu	a0, 69(a2)
    lbu	a4, 70(a2)
    lbu	t0, 68(a2)
    lbu	t1, 71(a2)
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a3, a6, a3
    or	a5, a7, a5
    slli	a0, a0, 8
    slli	a4, a4, 16
    slli	t1, t1, 24
    lbu	a6, 73(a2)
    or	a0, a0, t0
    or	a4, t1, a4
    or	a3, a3, a5
    or	a0, a0, a4
    lbu	a4, 72(a2)
    lbu	a5, 74(a2)
    lbu	a7, 75(a2)
    slli	a6, a6, 8
    lbu	t0, 76(a2)
    lbu	t1, 77(a2)
    lbu	t2, 78(a2)
    lbu	t3, 79(a2)
    slli	a0, a0, 32
    or	a4, a6, a4
    slli	a5, a5, 16
    slli	a7, a7, 24
    or	a5, a7, a5
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a6, t1, t0
    or	a7, t3, t2
    or	a4, a4, a5
    or	a5, a7, a6
    slli	a5, a5, 32
    lbu	a6, 9(a1)
    or	a0, a0, a3
    sd	a0, 88(sp)                      # 8-byte Folded Spill
    or	a4, a4, a5
    sd	a4, 72(sp)                      # 8-byte Folded Spill
    lbu	a0, 8(a1)
    lbu	a3, 10(a1)
    lbu	a4, 11(a1)
    lbu	a5, 13(a1)
    slli	a6, a6, 8
    lbu	a7, 12(a1)
    lbu	t0, 14(a1)
    lbu	t1, 15(a1)
    addi	s8, a2, 80
    or	a0, a6, a0
    slli	a3, a3, 16
    slli	a5, a5, 8
    slli	a4, a4, 24
    or	a2, a5, a7
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    lbu	a6, 1(s0)
    or	a3, a3, a4
    or	a2, a2, a5
    or	a0, a0, a3
    slli	a2, a2, 32
    lbu	a3, 0(s0)
    lbu	a4, 2(s0)
    lbu	a5, 3(s0)
    slli	a6, a6, 8
    lbu	a7, 4(s0)
    lbu	t0, 5(s0)
    lbu	t1, 6(s0)
    lbu	t2, 7(s0)
    or	a0, a0, a2
    sd	a0, 136(sp)                     # 8-byte Folded Spill
    or	a0, a6, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a2, t0, a7
    or	a3, t2, t1
    or	a0, a0, a4
    or	a2, a2, a3
    slli	a2, a2, 32
.Lpcrel_hi0:
    auipc	a3, %got_pcrel_hi(compiler_move)
    ld	s1, %pcrel_lo(.Lpcrel_hi0)(a3)
    lbu	a3, 72(a1)
    sd	a3, 96(sp)                      # 8-byte Folded Spill
    lbu	a1, 74(a1)
    sd	a1, 80(sp)                      # 8-byte Folded Spill
    or	a0, a0, a2
    sd	a0, 144(sp)                     # 8-byte Folded Spill
    srli	a0, s1, 8
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 16
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 24
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 32
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 40
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 48
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 56
    sd	a0, 16(sp)                      # 8-byte Folded Spill
.LBB0_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s3
    mv	a1, s7
    li	a2, 0
    ld	a3, 168(sp)                     # 8-byte Folded Reload
    ld	a4, 176(sp)                     # 8-byte Folded Reload
    call	asmx_host_tokenize
    li	a1, -1
    beq	a0, a1, .LBB0_69
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB0_1 Depth=1
    beqz	a0, .LBB0_59
# %bb.3:                                # %next.56
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 793(s7)
    lbu	a1, 794(s7)
    lbu	a2, 795(s7)
    lbu	a3, 792(s7)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 796(s7)
    lbu	a5, 797(s7)
    lbu	a6, 798(s7)
    lbu	a7, 799(s7)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 25(s7)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 24(s7)
    lbu	a5, 26(s7)
    lbu	a6, 27(s7)
    slli	a1, a1, 8
    lbu	a7, 28(s7)
    lbu	t0, 29(s7)
    lbu	t1, 30(s7)
    lbu	t2, 31(s7)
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
    or	a1, a1, a3
    slli	a4, a4, 32
    or	s11, a2, a0
    or	s4, a4, a1
    mv	a0, s4
    call	asmx_directive_kind
    mv	s10, a0
    beqz	s2, .LBB0_10
# %bb.4:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a0, 1
    beq	s10, a0, .LBB0_9
# %bb.5:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    li	s2, 2
    beq	s10, s2, .LBB0_66
# %bb.6:                                # %bb.statement
                                        #   in Loop: Header=BB0_1 Depth=1
    bne	s11, s2, .LBB0_18
# %bb.7:                                # %next.158
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 33(s7)
    lbu	a1, 32(s7)
    lbu	a2, 37(s7)
    lbu	a3, 38(s7)
    lbu	a4, 39(s7)
    lbu	a5, 36(s7)
    lbu	a6, 34(s7)
    lbu	a7, 35(s7)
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
    lbu	a0, 0(a0)
    li	a1, 58
    bne	a0, a1, .LBB0_18
.LBB0_8:                                # %bb.control
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    mv	a5, s8
    call	asmx_emit_control
    j	.LBB0_58
.LBB0_9:                                # %next.73
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a1, 0(s8)
    mv	a0, s0
    ld	a2, 112(sp)                     # 8-byte Folded Reload
    call	asmx_finish_function
    bnez	a0, .LBB0_62
.LBB0_10:                               # %bb.read_directive
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a0, 4
    bltu	s11, a0, .LBB0_69
# %bb.11:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s10, -1
    li	a1, 4
    bltu	a1, a0, .LBB0_69
# %bb.12:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    li	s5, 0
.Lpcrel_hi3:
    auipc	a1, %pcrel_hi(.LJTI0_1)
    slli	a0, a0, 2
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi3)
    add	a0, a0, a1
    lw	a0, 0(a0)
.Lpcrel_hi2:
    auipc	a2, %got_pcrel_hi(compiler_constant)
    ld	s4, %pcrel_lo(.Lpcrel_hi2)(a2)
    add	a0, a0, a1
    li	s6, 0
    jr	a0
.LBB0_13:                               # %bb.declaration
                                        #   in Loop: Header=BB0_1 Depth=1
    li	s10, 0
    li	s5, 1
.LBB0_14:                               # %bb.function
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s9
    call	asmx_signature
    beqz	a0, .LBB0_69
# %bb.15:                               # %next.98
                                        #   in Loop: Header=BB0_1 Depth=1
    mv	a0, s9
    mv	a1, s5
    mv	a2, s0
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    ld	a4, 136(sp)                     # 8-byte Folded Reload
    ld	a5, 160(sp)                     # 8-byte Folded Reload
    ld	a6, 120(sp)                     # 8-byte Folded Reload
    ld	a7, 152(sp)                     # 8-byte Folded Reload
    call	asmx_begin_function
    bnez	a0, .LBB0_69
# %bb.16:                               # %next.117
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a1, 9(s9)
    lbu	a2, 8(s9)
    lbu	a3, 13(s9)
    lbu	a4, 14(s9)
    lbu	a5, 15(s9)
    lbu	a6, 12(s9)
    lbu	a7, 10(s9)
    lbu	t0, 11(s9)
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
    sd	a1, 104(sp)                     # 8-byte Folded Spill
.LBB0_17:                               # %bb.next_line.backedge.sink.split
                                        #   in Loop: Header=BB0_1 Depth=1
    sb	a0, 0(s8)
    mv	s2, s10
    j	.LBB0_1
.LBB0_18:                               # %bb.dispatch
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 0(s8)
    bnez	a0, .LBB0_64
# %bb.19:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
    mv	a0, s4
    call	asmx_statement_kind
    addi	a1, a0, -1
    li	a2, 13
    bltu	a2, a1, .LBB0_51
# %bb.20:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
.Lpcrel_hi7:
    auipc	a2, %pcrel_hi(.LJTI0_0)
    slli	a1, a1, 2
    addi	a2, a2, %pcrel_lo(.Lpcrel_hi7)
    add	a1, a1, a2
    lw	a1, 0(a1)
    add	a1, a1, a2
    jr	a1
.LBB0_21:                               # %bb.call
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, a0, -5
    seqz	a2, a0
    addi	a0, s7, 24
    mv	a1, s11
    mv	a3, s0
    ld	a4, 128(sp)                     # 8-byte Folded Reload
    ld	a5, 160(sp)                     # 8-byte Folded Reload
    ld	a6, 120(sp)                     # 8-byte Folded Reload
    ld	a7, 152(sp)                     # 8-byte Folded Reload
    ld	t0, 136(sp)                     # 8-byte Folded Reload
    sd	t0, 0(sp)
    call	asmx_emit_call
    li	s2, 1
    beqz	a0, .LBB0_1
    j	.LBB0_75
.LBB0_22:                               # %bb.reserve
                                        #   in Loop: Header=BB0_1 Depth=1
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(compiler_global)
    ld	s4, %pcrel_lo(.Lpcrel_hi5)(a0)
    li	s6, 1
    j	.LBB0_24
.LBB0_23:                               # %bb.data
                                        #   in Loop: Header=BB0_1 Depth=1
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(compiler_global)
    ld	s4, %pcrel_lo(.Lpcrel_hi4)(a0)
    li	s6, 0
.LBB0_24:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 33(s7)
    lbu	a1, 32(s7)
    lbu	a2, 37(s7)
    lbu	a3, 38(s7)
    lbu	a4, 39(s7)
    lbu	a5, 36(s7)
    lbu	a6, 34(s7)
    lbu	a7, 35(s7)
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
    li	a1, -1
    li	a2, 1
    addi	a3, s0, 104
    addi	a4, s0, 120
    call	asmx_reference_function
    beqz	a0, .LBB0_69
# %bb.25:                               # %next.139
                                        #   in Loop: Header=BB0_1 Depth=1
    ld	a0, 144(sp)                     # 8-byte Folded Reload
    mv	a1, s4
    mv	a2, s6
    addi	a3, s7, 24
    mv	a4, s11
    ld	a5, 160(sp)                     # 8-byte Folded Reload
    call	asmx_emit_data
    beqz	a0, .LBB0_1
    j	.LBB0_69
.LBB0_26:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a1, 96(sp)                      # 8-byte Folded Reload
    bnez	a1, .LBB0_28
# %bb.27:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a1, 12
    beq	a0, a1, .LBB0_69
.LBB0_28:                               # %next.381
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, a0, -12
    seqz	a5, a0
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    call	asmx_emit_address
    j	.LBB0_58
.LBB0_29:                               # %bb.indirect
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a1, 96(sp)                      # 8-byte Folded Reload
    beqz	a1, .LBB0_69
# %bb.30:                               # %next.349
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, a0, -11
    seqz	a2, a0
    addi	a0, s7, 24
    mv	a1, s11
    mv	a3, s0
    ld	a4, 128(sp)                     # 8-byte Folded Reload
    ld	a5, 160(sp)                     # 8-byte Folded Reload
    ld	a6, 120(sp)                     # 8-byte Folded Reload
    ld	a7, 152(sp)                     # 8-byte Folded Reload
    ld	t0, 136(sp)                     # 8-byte Folded Reload
    sd	t0, 0(sp)
    call	asmx_emit_indirect_call
    j	.LBB0_58
.LBB0_31:                               # %bb.fence
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 96(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB0_69
# %bb.32:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    call	asmx_emit_fence
    j	.LBB0_58
.LBB0_33:                               # %bb.trap_if
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 96(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB0_69
# %bb.34:                               # %next.474
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    call	asmx_emit_trap_if
    j	.LBB0_58
.LBB0_35:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    li	s4, 2
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    ld	a4, 160(sp)                     # 8-byte Folded Reload
    ld	a5, 120(sp)                     # 8-byte Folded Reload
    ld	a6, 152(sp)                     # 8-byte Folded Reload
    ld	a7, 136(sp)                     # 8-byte Folded Reload
    ld	t0, 88(sp)                      # 8-byte Folded Reload
    sd	t0, 0(sp)
    ld	t0, 80(sp)                      # 8-byte Folded Reload
    sd	t0, 8(sp)
    call	asmx_emit_os
    li	s2, 1
    beqz	a0, .LBB0_1
# %bb.36:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    bne	a0, s4, .LBB0_69
# %bb.37:                               #   in Loop: Header=BB0_1 Depth=1
    li	a0, 2
    li	s10, 1
    j	.LBB0_17
.LBB0_38:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a1, 2
    lbu	a0, 96(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB0_69
# %bb.39:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    beq	s11, a1, .LBB0_50
    j	.LBB0_69
.LBB0_40:                               # %bb.return
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a0, 1
    sb	a0, 0(s8)
    ld	a2, 104(sp)                     # 8-byte Folded Reload
    li	a0, 6
    bgeu	a0, a2, .LBB0_57
# %bb.41:                               # %bb.vector_return
                                        #   in Loop: Header=BB0_1 Depth=1
    bne	s11, s2, .LBB0_69
# %bb.42:                               # %next.255
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 33(s7)
    lbu	a1, 32(s7)
    lbu	a2, 37(s7)
    lbu	a3, 38(s7)
    lbu	a4, 39(s7)
    lbu	a5, 36(s7)
    lbu	a6, 34(s7)
    lbu	a7, 35(s7)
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
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    mv	a2, s0
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    ld	a4, 136(sp)                     # 8-byte Folded Reload
    ld	a5, 160(sp)                     # 8-byte Folded Reload
    ld	a6, 120(sp)                     # 8-byte Folded Reload
    ld	a7, 152(sp)                     # 8-byte Folded Reload
    call	asmx_emit_vector_return
    j	.LBB0_58
.LBB0_43:                               # %bb.atomic
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 96(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB0_69
# %bb.44:                               # %next.446
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    call	asmx_emit_atomic
    j	.LBB0_58
.LBB0_45:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 96(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB0_69
# %bb.46:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a0, 4
    bne	s11, a0, .LBB0_69
# %bb.47:                               # %next.419
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 41(s7)
    lbu	a1, 40(s7)
    lbu	a2, 45(s7)
    lbu	a3, 46(s7)
    lbu	a4, 47(s7)
    lbu	a5, 44(s7)
    lbu	a6, 42(s7)
    lbu	a7, 43(s7)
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB0_69
# %bb.48:                               # %next.427
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 49(s7)
    lbu	a1, 48(s7)
    lbu	a2, 53(s7)
    lbu	a3, 54(s7)
    lbu	a4, 55(s7)
    lbu	a5, 52(s7)
    lbu	a6, 50(s7)
    lbu	a7, 51(s7)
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
    addi	a1, s0, 32
    call	asmx_symbols_find
    beqz	a0, .LBB0_50
# %bb.49:                               # %next.440
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    sb	s1, 0(a0)
    ld	a1, 64(sp)                      # 8-byte Folded Reload
    sb	a1, 1(a0)
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    sb	a1, 2(a0)
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    sb	a1, 3(a0)
    ld	a1, 40(sp)                      # 8-byte Folded Reload
    sb	a1, 4(a0)
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    sb	a1, 5(a0)
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    sb	a1, 6(a0)
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    sb	a1, 7(a0)
    j	.LBB0_56
.LBB0_50:                               # %bb.kill_register
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 33(s7)
    lbu	a1, 32(s7)
    lbu	a2, 37(s7)
    lbu	a3, 38(s7)
    lbu	a4, 39(s7)
    lbu	a5, 36(s7)
    lbu	a6, 34(s7)
    lbu	a7, 35(s7)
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
    ld	a2, 152(sp)                     # 8-byte Folded Reload
    call	asmx_kill_register
    li	s2, 1
    bnez	a0, .LBB0_1
    j	.LBB0_69
.LBB0_51:                               # %bb.scalar
                                        #   in Loop: Header=BB0_1 Depth=1
    li	s5, 2
    li	a0, 4
    bltu	s11, a0, .LBB0_69
# %bb.52:                               # %next.182
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 41(s7)
    lbu	a1, 40(s7)
    lbu	a2, 45(s7)
    lbu	a3, 46(s7)
    lbu	a4, 47(s7)
    lbu	a5, 44(s7)
    lbu	a6, 42(s7)
    lbu	a7, 43(s7)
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB0_69
# %bb.53:                               # %next.190
                                        #   in Loop: Header=BB0_1 Depth=1
    li	a1, 46
    mv	a0, s4
    call	strchr
    beqz	a0, .LBB0_56
# %bb.54:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    ld	a5, 72(sp)                      # 8-byte Folded Reload
    call	asmx_emit_float
    li	s2, 1
    beqz	a0, .LBB0_1
# %bb.55:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    bne	a0, s5, .LBB0_69
.LBB0_56:                               # %bb.integer
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a2, s0
    ld	a3, 160(sp)                     # 8-byte Folded Reload
    ld	a4, 152(sp)                     # 8-byte Folded Reload
    ld	a5, 136(sp)                     # 8-byte Folded Reload
    call	asmx_emit_scalar
    j	.LBB0_58
.LBB0_57:                               # %next.236
                                        #   in Loop: Header=BB0_1 Depth=1
    addi	a0, s7, 24
    mv	a1, s11
    mv	a3, s0
    ld	a4, 160(sp)                     # 8-byte Folded Reload
    ld	a5, 152(sp)                     # 8-byte Folded Reload
    call	asmx_emit_scalar_return
.LBB0_58:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    li	s2, 1
    beqz	a0, .LBB0_1
    j	.LBB0_69
.LBB0_59:                               # %bb.eof
    beqz	s2, .LBB0_69
# %bb.60:                               # %next.489
    addi	a7, s0, 120
    lbu	a0, 1(a7)
    lbu	a1, 0(a7)
    lbu	a2, 5(a7)
    lbu	a3, 6(a7)
    lbu	a4, 7(a7)
    lbu	a5, 4(a7)
    lbu	a6, 2(a7)
    lbu	a7, 3(a7)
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
    bnez	a0, .LBB0_69
# %bb.61:                               # %next.493
    lbu	a1, 0(s8)
    mv	a0, s0
    ld	a2, 112(sp)                     # 8-byte Folded Reload
    call	asmx_finish_function
    beqz	a0, .LBB0_70
.LBB0_62:                               # %bb.graph_error
    lbu	a0, 129(s0)
    lbu	a1, 128(s0)
    lbu	a2, 133(s0)
    lbu	a3, 134(s0)
    lbu	a4, 135(s0)
    lbu	a5, 132(s0)
    lbu	a6, 130(s0)
    lbu	a7, 131(s0)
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
    beqz	a1, .LBB0_69
# %bb.63:
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(compiler_undefined)
    ld	a0, %pcrel_lo(.Lpcrel_hi10)(a0)
    lbu	a2, 96(sp)                      # 8-byte Folded Reload
    bnez	a2, .LBB0_69
    j	.LBB0_68
.LBB0_64:                               # %bb.dispatch
    li	a1, 2
    bne	a0, a1, .LBB0_69
# %bb.65:
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(compiler_after_exit)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
    j	.LBB0_67
.LBB0_66:
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(compiler_late_declare)
    ld	a0, %pcrel_lo(.Lpcrel_hi1)(a0)
.LBB0_67:
    li	a1, 0
    lbu	a2, 96(sp)                      # 8-byte Folded Reload
    bnez	a2, .LBB0_69
.LBB0_68:                               # %next.561
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    ld	t1, 88(sp)                      # 8-byte Folded Reload
    sb	a5, 108(t1)
    sb	a6, 109(t1)
    sb	a7, 110(t1)
    sb	t0, 111(t1)
    sb	a1, 104(t1)
    sb	a2, 105(t1)
    sb	a3, 106(t1)
    sb	a4, 107(t1)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 116(t1)
    sb	a5, 117(t1)
    sb	a6, 118(t1)
    sb	a7, 119(t1)
    sb	a0, 112(t1)
    sb	a1, 113(t1)
    sb	a2, 114(t1)
    sb	a3, 115(t1)
.LBB0_69:                               # %common.ret
    li	a0, 1
    ld	ra, 280(sp)                     # 8-byte Folded Reload
    ld	s0, 272(sp)                     # 8-byte Folded Reload
    ld	s1, 264(sp)                     # 8-byte Folded Reload
    ld	s2, 256(sp)                     # 8-byte Folded Reload
    ld	s3, 248(sp)                     # 8-byte Folded Reload
    ld	s4, 240(sp)                     # 8-byte Folded Reload
    ld	s5, 232(sp)                     # 8-byte Folded Reload
    ld	s6, 224(sp)                     # 8-byte Folded Reload
    ld	s7, 216(sp)                     # 8-byte Folded Reload
    ld	s8, 208(sp)                     # 8-byte Folded Reload
    ld	s9, 200(sp)                     # 8-byte Folded Reload
    ld	s10, 192(sp)                    # 8-byte Folded Reload
    ld	s11, 184(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 288
    .cfi_def_cfa_offset 0
    ret
.LBB0_70:                               # %next.504
    .cfi_restore_state
    .cfi_remember_state
    ld	a7, 72(sp)                      # 8-byte Folded Reload
    lbu	a0, 1(a7)
    lbu	a1, 0(a7)
    lbu	a2, 5(a7)
    lbu	a3, 6(a7)
    lbu	a4, 7(a7)
    lbu	a5, 4(a7)
    lbu	a6, 2(a7)
    lbu	a7, 3(a7)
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
    ld	a0, 144(sp)                     # 8-byte Folded Reload
    ld	a2, 160(sp)                     # 8-byte Folded Reload
    call	asmx_declare_float
    bnez	a0, .LBB0_69
# %bb.71:                               # %next.515
    lbu	a0, 161(s0)
    lbu	a1, 160(s0)
    lbu	a2, 165(s0)
    lbu	a3, 166(s0)
    lbu	a4, 167(s0)
    lbu	a5, 164(s0)
    lbu	a6, 162(s0)
    lbu	a7, 163(s0)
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
    ld	a0, 144(sp)                     # 8-byte Folded Reload
    ld	a2, 160(sp)                     # 8-byte Folded Reload
    call	asmx_declare_atomics
    bnez	a0, .LBB0_69
# %bb.72:                               # %next.526
    lbu	a0, 169(s0)
    lbu	a1, 168(s0)
    lbu	a2, 173(s0)
    lbu	a3, 174(s0)
    lbu	a4, 175(s0)
    lbu	a5, 172(s0)
    lbu	a6, 170(s0)
    lbu	a7, 171(s0)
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
    beqz	a0, .LBB0_74
# %bb.73:                               # %next.530
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(compiler_trap)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    ld	a1, 144(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB0_69
.LBB0_74:                               # %bb.declare_os
    mv	a0, s0
    ld	a1, 88(sp)                      # 8-byte Folded Reload
    ld	a2, 160(sp)                     # 8-byte Folded Reload
    ld	ra, 280(sp)                     # 8-byte Folded Reload
    ld	s0, 272(sp)                     # 8-byte Folded Reload
    ld	s1, 264(sp)                     # 8-byte Folded Reload
    ld	s2, 256(sp)                     # 8-byte Folded Reload
    ld	s3, 248(sp)                     # 8-byte Folded Reload
    ld	s4, 240(sp)                     # 8-byte Folded Reload
    ld	s5, 232(sp)                     # 8-byte Folded Reload
    ld	s6, 224(sp)                     # 8-byte Folded Reload
    ld	s7, 216(sp)                     # 8-byte Folded Reload
    ld	s8, 208(sp)                     # 8-byte Folded Reload
    ld	s9, 200(sp)                     # 8-byte Folded Reload
    ld	s10, 192(sp)                    # 8-byte Folded Reload
    ld	s11, 184(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 288
    .cfi_def_cfa_offset 0
    tail	asmx_declare_os
.LBB0_75:                               # %bb.call
    .cfi_restore_state
    li	a1, 2
    bne	a0, a1, .LBB0_69
# %bb.76:                               # %bb.call_error
    lbu	a0, 129(s0)
    lbu	a1, 133(s0)
    lbu	a2, 128(s0)
    lbu	a3, 130(s0)
    lbu	a4, 132(s0)
    lbu	a5, 134(s0)
    lbu	a6, 135(s0)
    lbu	a7, 131(s0)
    slli	a0, a0, 8
    or	a2, a2, a0
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a4, a6, a5
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(compiler_bad_call)
    slli	a7, a7, 24
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    or	a3, a7, a3
    or	a1, a1, a4
    or	a2, a2, a3
    slli	a1, a1, 32
    or	a1, a1, a2
    lbu	a2, 96(sp)                      # 8-byte Folded Reload
    bnez	a2, .LBB0_69
    j	.LBB0_68
.Lfunc_end0:
    .size	asmx_compile_ir, .Lfunc_end0-asmx_compile_ir
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .word	.LBB0_40-.LJTI0_0
    .word	.LBB0_8-.LJTI0_0
    .word	.LBB0_35-.LJTI0_0
    .word	.LBB0_21-.LJTI0_0
    .word	.LBB0_21-.LJTI0_0
    .word	.LBB0_26-.LJTI0_0
    .word	.LBB0_38-.LJTI0_0
    .word	.LBB0_43-.LJTI0_0
    .word	.LBB0_31-.LJTI0_0
    .word	.LBB0_29-.LJTI0_0
    .word	.LBB0_29-.LJTI0_0
    .word	.LBB0_26-.LJTI0_0
    .word	.LBB0_33-.LJTI0_0
    .word	.LBB0_45-.LJTI0_0
.LJTI0_1:
    .word	.LBB0_14-.LJTI0_1
    .word	.LBB0_13-.LJTI0_1
    .word	.LBB0_24-.LJTI0_1
    .word	.LBB0_23-.LJTI0_1
    .word	.LBB0_22-.LJTI0_1
                                        # -- End function
    .text
    .globl	asmx_compile_source             # -- Begin function asmx_compile_source
    .p2align	1
    .type	asmx_compile_source,@function
asmx_compile_source:                    # @asmx_compile_source
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -464
    .cfi_def_cfa_offset 464
    sd	ra, 456(sp)                     # 8-byte Folded Spill
    sd	s0, 448(sp)                     # 8-byte Folded Spill
    sd	s1, 440(sp)                     # 8-byte Folded Spill
    sd	s2, 432(sp)                     # 8-byte Folded Spill
    sd	s3, 424(sp)                     # 8-byte Folded Spill
    sd	s4, 416(sp)                     # 8-byte Folded Spill
    sd	s5, 408(sp)                     # 8-byte Folded Spill
    sd	s6, 400(sp)                     # 8-byte Folded Spill
    sd	s7, 392(sp)                     # 8-byte Folded Spill
    sd	s8, 384(sp)                     # 8-byte Folded Spill
    sd	s9, 376(sp)                     # 8-byte Folded Spill
    sd	s10, 368(sp)                    # 8-byte Folded Spill
    sd	s11, 360(sp)                    # 8-byte Folded Spill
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
    sd	a5, 352(sp)                     # 8-byte Folded Spill
    sd	a4, 344(sp)                     # 8-byte Folded Spill
    mv	s5, a3
    mv	s2, a2
    mv	s3, a1
    mv	s7, a0
    lbu	a1, 0(a2)
    lbu	a2, 1(a2)
    lbu	a3, 2(s2)
    lbu	a4, 3(s2)
    lbu	a5, 4(s2)
    lbu	a6, 5(s2)
    lbu	a7, 6(s2)
    lbu	t0, 7(s2)
    srli	a0, s3, 16
    slli	a2, a2, 8
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a6, a5
    or	a5, t0, a7
    or	a3, a3, a4
    or	a2, a2, a5
    or	a1, a1, a3
    slli	a2, a2, 32
    srli	a3, s3, 8
    or	s8, a2, a1
    lbu	s10, 8(s2)
    lbu	s4, 9(s2)
    lbu	s11, 10(s2)
    lbu	s1, 11(s2)
    lbu	a1, 12(s2)
    sd	a1, 336(sp)                     # 8-byte Folded Spill
    lbu	s9, 13(s2)
    lbu	s6, 14(s2)
    lbu	s0, 15(s2)
    lbu	a1, 16(s2)
    sd	a1, 328(sp)                     # 8-byte Folded Spill
    lbu	a1, 17(s2)
    sd	a1, 320(sp)                     # 8-byte Folded Spill
    lbu	a1, 18(s2)
    sd	a1, 312(sp)                     # 8-byte Folded Spill
    lbu	a1, 19(s2)
    sd	a1, 304(sp)                     # 8-byte Folded Spill
    lbu	a1, 20(s2)
    sd	a1, 296(sp)                     # 8-byte Folded Spill
    lbu	a1, 21(s2)
    sd	a1, 288(sp)                     # 8-byte Folded Spill
    lbu	a1, 22(s2)
    sd	a1, 280(sp)                     # 8-byte Folded Spill
    lbu	a1, 23(s2)
    sd	a1, 272(sp)                     # 8-byte Folded Spill
    lbu	a1, 24(s2)
    sd	a1, 64(sp)                      # 8-byte Folded Spill
    lbu	a1, 25(s2)
    sd	a1, 56(sp)                      # 8-byte Folded Spill
    lbu	a1, 26(s2)
    sd	a1, 48(sp)                      # 8-byte Folded Spill
    lbu	a1, 27(s2)
    sd	a1, 40(sp)                      # 8-byte Folded Spill
    lbu	a1, 28(s2)
    sd	a1, 32(sp)                      # 8-byte Folded Spill
    lbu	a1, 29(s2)
    sd	a1, 24(sp)                      # 8-byte Folded Spill
    lbu	a1, 30(s2)
    sd	a1, 16(sp)                      # 8-byte Folded Spill
    lbu	a1, 31(s2)
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    lbu	a1, 40(s2)
    sd	a1, 120(sp)                     # 8-byte Folded Spill
    lbu	a1, 41(s2)
    sd	a1, 72(sp)                      # 8-byte Folded Spill
    lbu	a1, 42(s2)
    sd	a1, 88(sp)                      # 8-byte Folded Spill
    lbu	a1, 43(s2)
    sd	a1, 80(sp)                      # 8-byte Folded Spill
    lbu	a1, 44(s2)
    sd	a1, 128(sp)                     # 8-byte Folded Spill
    lbu	a1, 45(s2)
    sd	a1, 96(sp)                      # 8-byte Folded Spill
    lbu	a1, 46(s2)
    sd	a1, 112(sp)                     # 8-byte Folded Spill
    lbu	a1, 47(s2)
    sd	a1, 104(sp)                     # 8-byte Folded Spill
    lbu	a1, 48(s2)
    sd	a1, 168(sp)                     # 8-byte Folded Spill
    lbu	a1, 49(s2)
    sd	a1, 136(sp)                     # 8-byte Folded Spill
    lbu	a1, 50(s2)
    sd	a1, 152(sp)                     # 8-byte Folded Spill
    lbu	a1, 51(s2)
    sd	a1, 144(sp)                     # 8-byte Folded Spill
    lbu	a1, 52(s2)
    sd	a1, 192(sp)                     # 8-byte Folded Spill
    lbu	a1, 53(s2)
    sd	a1, 160(sp)                     # 8-byte Folded Spill
    lbu	a1, 54(s2)
    sd	a1, 184(sp)                     # 8-byte Folded Spill
    lbu	a1, 55(s2)
    sd	a1, 176(sp)                     # 8-byte Folded Spill
    lbu	a1, 88(s2)
    sd	a1, 264(sp)                     # 8-byte Folded Spill
    lbu	a1, 89(s2)
    sd	a1, 256(sp)                     # 8-byte Folded Spill
    lbu	a1, 90(s2)
    sd	a1, 248(sp)                     # 8-byte Folded Spill
    lbu	a1, 91(s2)
    sd	a1, 240(sp)                     # 8-byte Folded Spill
    lbu	a1, 92(s2)
    sd	a1, 232(sp)                     # 8-byte Folded Spill
    lbu	a1, 93(s2)
    sd	a1, 224(sp)                     # 8-byte Folded Spill
    lbu	a1, 94(s2)
    sd	a1, 216(sp)                     # 8-byte Folded Spill
    lbu	a1, 95(s2)
    sd	a1, 208(sp)                     # 8-byte Folded Spill
    sb	a3, 137(s8)
    srli	a1, s3, 32
    srli	a2, s3, 40
    sb	a1, 140(s8)
    srli	a1, s3, 48
    sb	a2, 141(s8)
    srli	a2, s3, 56
    sb	a1, 142(s8)
    sb	a2, 143(s8)
    srli	a1, s5, 8
    srli	a2, s5, 16
    sb	a1, 145(s8)
    srli	a1, s5, 24
    sb	a2, 146(s8)
    sb	a1, 147(s8)
    srli	a1, s5, 32
    srli	a2, s5, 40
    sb	a1, 148(s8)
    srli	a1, s5, 48
    sb	a2, 149(s8)
    srli	a2, s5, 56
    sb	a1, 150(s8)
    sb	a2, 151(s8)
    srli	a1, s3, 24
    sb	a0, 138(s8)
    sb	a1, 139(s8)
    sb	s3, 136(s8)
    sb	s5, 144(s8)
    call	tmpfile
    beqz	a0, .LBB1_3
# %bb.1:                                # %next.597
    mv	t0, s7
    slli	s4, s4, 8
    slli	s11, s11, 16
    slli	s1, s1, 24
    or	a1, s4, s10
    slli	s9, s9, 8
    slli	s6, s6, 16
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 4(s8)
    sb	a5, 5(s8)
    sb	a6, 6(s8)
    sb	a7, 7(s8)
    srli	a4, a0, 24
    sd	a0, 200(sp)                     # 8-byte Folded Spill
    sb	a0, 0(s8)
    sb	a2, 1(s8)
    sb	a3, 2(s8)
    sb	a4, 3(s8)
    slli	s0, s0, 24
    lbu	a0, 72(s3)
    ld	a2, 336(sp)                     # 8-byte Folded Reload
    or	a2, s9, a2
    or	a3, s0, s6
    or	a4, s1, s11
    or	a2, a2, a3
    or	a1, a1, a4
    slli	a2, a2, 32
    or	s7, a2, a1
    beqz	a0, .LBB1_4
# %bb.2:                                # %bb.lift
    mv	s4, t0
    mv	a0, t0
    mv	a1, s3
    mv	a2, s5
    mv	a3, s2
    ld	s1, 344(sp)                     # 8-byte Folded Reload
    mv	a4, s1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a5, s0
    call	asmx_lift_native
    j	.LBB1_5
.LBB1_3:                                # %bb.close_input
    mv	a0, s7
    j	.LBB1_10
.LBB1_4:                                # %next.604
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 88(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 80(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 120(sp)                     # 8-byte Folded Reload
    or	a0, a0, a3
    or	a1, a1, a2
    ld	a2, 96(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	a3, 112(sp)                     # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 104(sp)                     # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 128(sp)                     # 8-byte Folded Reload
    or	a2, a2, a5
    or	a3, a3, a4
    or	a0, a0, a1
    or	a2, a2, a3
    slli	a2, a2, 32
    ld	a1, 136(sp)                     # 8-byte Folded Reload
    slli	a1, a1, 8
    ld	a3, 168(sp)                     # 8-byte Folded Reload
    or	a1, a1, a3
    ld	a3, 152(sp)                     # 8-byte Folded Reload
    slli	a3, a3, 16
    ld	a4, 144(sp)                     # 8-byte Folded Reload
    slli	a4, a4, 24
    ld	a5, 160(sp)                     # 8-byte Folded Reload
    slli	a5, a5, 8
    ld	a6, 184(sp)                     # 8-byte Folded Reload
    slli	a6, a6, 16
    ld	a7, 176(sp)                     # 8-byte Folded Reload
    slli	a7, a7, 24
    ld	t1, 192(sp)                     # 8-byte Folded Reload
    or	a5, a5, t1
    or	a6, a7, a6
    or	a3, a3, a4
    or	a4, a6, a5
    or	a1, a1, a3
    slli	a4, a4, 32
    or	a3, a2, a0
    or	a2, a4, a1
    mv	s4, t0
    mv	a0, t0
    mv	a1, s7
    ld	s1, 344(sp)                     # 8-byte Folded Reload
    mv	a4, s1
    ld	s0, 352(sp)                     # 8-byte Folded Reload
    mv	a5, s0
    call	asmx_host_vector_source
.LBB1_5:                                # %bb.prepared
    mv	s5, a0
    mv	a0, s4
    call	fclose
    beqz	s5, .LBB1_11
# %bb.6:                                # %next.635
    ld	a0, 288(sp)                     # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 280(sp)                     # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 272(sp)                     # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 224(sp)                     # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 216(sp)                     # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 208(sp)                     # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 320(sp)                     # 8-byte Folded Reload
    slli	a6, a6, 8
    ld	a7, 312(sp)                     # 8-byte Folded Reload
    slli	a7, a7, 16
    ld	t0, 304(sp)                     # 8-byte Folded Reload
    slli	t0, t0, 24
    ld	t1, 296(sp)                     # 8-byte Folded Reload
    or	a0, a0, t1
    or	a1, a1, a2
    ld	a2, 256(sp)                     # 8-byte Folded Reload
    slli	a2, a2, 8
    ld	t1, 248(sp)                     # 8-byte Folded Reload
    slli	t1, t1, 16
    ld	t2, 240(sp)                     # 8-byte Folded Reload
    slli	t2, t2, 24
    ld	t3, 232(sp)                     # 8-byte Folded Reload
    or	a3, a3, t3
    or	a4, a4, a5
    ld	a5, 328(sp)                     # 8-byte Folded Reload
    or	a5, a6, a5
    or	a6, t0, a7
    or	a0, a0, a1
    ld	a1, 264(sp)                     # 8-byte Folded Reload
    or	a1, a1, a2
    or	a2, t2, t1
    or	a3, a3, a4
    or	a4, a6, a5
    slli	a0, a0, 32
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a2, a0, a4
    or	s4, a3, a1
    addi	a3, s8, 112
    mv	a0, s5
    mv	a1, s7
    mv	a4, s4
    mv	a5, s1
    mv	a6, s0
    call	asmx_collect_contracts
    bnez	a0, .LBB1_9
# %bb.7:                                # %next.654
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 8(sp)                       # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	a4, 48(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    ld	a5, 40(sp)                      # 8-byte Folded Reload
    slli	a5, a5, 24
    ld	a6, 32(sp)                      # 8-byte Folded Reload
    or	a0, a0, a6
    or	a1, a1, a2
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    or	a2, a2, a3
    or	a4, a4, a5
    or	a0, a0, a1
    or	a2, a2, a4
    slli	a0, a0, 32
    or	a2, a2, a0
    mv	a0, s3
    mv	a1, s4
    call	asmx_configure_vectors
    bnez	a0, .LBB1_9
# %bb.8:                                # %next.663
    mv	a0, s5
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    mv	a4, s0
    call	asmx_compile_ir
    beqz	a0, .LBB1_13
.LBB1_9:                                # %next.688
    ld	a0, 200(sp)                     # 8-byte Folded Reload
    call	fclose
    sb	zero, 4(s8)
    sb	zero, 5(s8)
    sb	zero, 6(s8)
    sb	zero, 7(s8)
    sb	zero, 0(s8)
    sb	zero, 1(s8)
    sb	zero, 2(s8)
    sb	zero, 3(s8)
    mv	a0, s5
.LBB1_10:                               # %common.ret
    call	fclose
    li	a0, 0
    j	.LBB1_12
.LBB1_11:                               # %bb.invalid.critedge
    ld	a0, 200(sp)                     # 8-byte Folded Reload
    call	fclose
    li	a0, 0
    sb	zero, 4(s8)
    sb	zero, 5(s8)
    sb	zero, 6(s8)
    sb	zero, 7(s8)
    sb	zero, 0(s8)
    sb	zero, 1(s8)
    sb	zero, 2(s8)
    sb	zero, 3(s8)
.LBB1_12:                               # %common.ret
    ld	ra, 456(sp)                     # 8-byte Folded Reload
    ld	s0, 448(sp)                     # 8-byte Folded Reload
    ld	s1, 440(sp)                     # 8-byte Folded Reload
    ld	s2, 432(sp)                     # 8-byte Folded Reload
    ld	s3, 424(sp)                     # 8-byte Folded Reload
    ld	s4, 416(sp)                     # 8-byte Folded Reload
    ld	s5, 408(sp)                     # 8-byte Folded Reload
    ld	s6, 400(sp)                     # 8-byte Folded Reload
    ld	s7, 392(sp)                     # 8-byte Folded Reload
    ld	s8, 384(sp)                     # 8-byte Folded Reload
    ld	s9, 376(sp)                     # 8-byte Folded Reload
    ld	s10, 368(sp)                    # 8-byte Folded Reload
    ld	s11, 360(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 464
    .cfi_def_cfa_offset 0
    ret
.LBB1_13:                               # %next.676
    .cfi_restore_state
    mv	a0, s5
    call	fclose
    ld	a0, 200(sp)                     # 8-byte Folded Reload
    j	.LBB1_12
.Lfunc_end1:
    .size	asmx_compile_source, .Lfunc_end1-asmx_compile_source
    .cfi_endproc
                                        # -- End function
    .type	compiler_constant,@object       # @compiler_constant
    .section	.rodata,"a",@progbits
    .globl	compiler_constant
compiler_constant:
    .asciz	"constant"
    .size	compiler_constant, 9

    .type	compiler_global,@object         # @compiler_global
    .globl	compiler_global
compiler_global:
    .asciz	"global"
    .size	compiler_global, 7

    .type	compiler_after_exit,@object     # @compiler_after_exit
    .globl	compiler_after_exit
compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"
    .size	compiler_after_exit, 33

    .type	compiler_late_declare,@object   # @compiler_late_declare
    .globl	compiler_late_declare
compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"
    .size	compiler_late_declare, 38

    .type	compiler_bad_call,@object       # @compiler_bad_call
    .globl	compiler_bad_call
compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"
    .size	compiler_bad_call, 26

    .type	compiler_undefined,@object      # @compiler_undefined
    .globl	compiler_undefined
compiler_undefined:
    .asciz	"asmx: undefined register #s\n"
    .size	compiler_undefined, 29

    .type	compiler_trap,@object           # @compiler_trap
    .globl	compiler_trap
compiler_trap:
    .asciz	"declare void @llvm.trap()\n"
    .size	compiler_trap, 27

    .type	compiler_move,@object           # @compiler_move
    .globl	compiler_move
compiler_move:
    .asciz	"mov"
    .size	compiler_move, 4

    .section	".note.GNU-stack","",@progbits
