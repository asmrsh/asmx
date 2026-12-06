    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_lower_arm_tls_pointer      # -- Begin function asmx_lower_arm_tls_pointer
    .p2align	1
    .type	asmx_lower_arm_tls_pointer,@function
asmx_lower_arm_tls_pointer:             # @asmx_lower_arm_tls_pointer
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -128
    .cfi_def_cfa_offset 128
    sd	ra, 120(sp)                     # 8-byte Folded Spill
    sd	s0, 112(sp)                     # 8-byte Folded Spill
    sd	s1, 104(sp)                     # 8-byte Folded Spill
    sd	s2, 96(sp)                      # 8-byte Folded Spill
    sd	s3, 88(sp)                      # 8-byte Folded Spill
    sd	s4, 80(sp)                      # 8-byte Folded Spill
    sd	s5, 72(sp)                      # 8-byte Folded Spill
    sd	s6, 64(sp)                      # 8-byte Folded Spill
    sd	s7, 56(sp)                      # 8-byte Folded Spill
    sd	s8, 48(sp)                      # 8-byte Folded Spill
    sd	s9, 40(sp)                      # 8-byte Folded Spill
    sd	s10, 32(sp)                     # 8-byte Folded Spill
    sd	s11, 24(sp)                     # 8-byte Folded Spill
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
    mv	s3, a2
    mv	s0, a0
    lbu	a0, 161(a4)
    lbu	a2, 160(a4)
    lbu	a5, 162(a4)
    lbu	a6, 163(a4)
    lbu	a7, 165(a4)
    lbu	t0, 166(a4)
    lbu	t1, 167(a4)
    lbu	t2, 164(a4)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, t2
    or	a7, t1, t0
    or	a5, a6, a5
    or	a2, a7, a2
    or	a0, a0, a5
    slli	a2, a2, 32
    lbu	a5, 0(s3)
    lbu	a6, 1(s3)
    lbu	a7, 4(s3)
    lbu	t0, 5(s3)
    lbu	t1, 6(s3)
    lbu	t2, 7(s3)
    or	s4, a2, a0
    lbu	a0, 2(s3)
    lbu	a2, 3(s3)
    slli	a6, a6, 8
    or	a5, a6, a5
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t0, a7
    or	a7, t2, t1
    slli	a0, a0, 16
    slli	a2, a2, 24
    or	a0, a0, a2
    or	a2, a7, a6
    or	a0, a0, a5
    slli	a2, a2, 32
    or	a2, a2, a0
    beqz	s4, .LBB0_16
# %bb.1:                                # %bb.add_offset
    li	a5, 9
    li	a0, -1
    bne	a3, a5, .LBB0_32
# %bb.2:                                # %next.78
    mv	s2, a4
    mv	s1, a1
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(arm_tls_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, a2
    call	asmx_streq
    beqz	a0, .LBB0_31
# %bb.3:                                # %next.86
    lbu	a0, 17(s3)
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
    or	a0, a0, a2
    lbu	a2, 0(a0)
    li	a1, 44
    li	a0, -1
    bne	a2, a1, .LBB0_32
# %bb.4:                                # %next.94
    lbu	a2, 33(s3)
    lbu	a3, 32(s3)
    lbu	a4, 37(s3)
    lbu	a5, 38(s3)
    lbu	a6, 39(s3)
    lbu	a7, 36(s3)
    lbu	t0, 34(s3)
    lbu	t1, 35(s3)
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
    lbu	a2, 0(a2)
    bne	a2, a1, .LBB0_32
# %bb.5:                                # %next.102
    lbu	a1, 41(s3)
    lbu	a2, 40(s3)
    lbu	a3, 45(s3)
    lbu	a4, 46(s3)
    lbu	a5, 47(s3)
    lbu	a6, 44(s3)
    lbu	a7, 42(s3)
    lbu	t0, 43(s3)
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
    lbu	a2, 0(a1)
    li	a1, 58
    bne	a2, a1, .LBB0_32
# %bb.6:                                # %next.110
    lbu	a2, 57(s3)
    lbu	a3, 56(s3)
    lbu	a4, 61(s3)
    lbu	a5, 62(s3)
    lbu	a6, 63(s3)
    lbu	a7, 60(s3)
    lbu	t0, 58(s3)
    lbu	t1, 59(s3)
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
    lbu	a2, 0(a2)
    bne	a2, a1, .LBB0_32
# %bb.7:                                # %next.118
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 29(s3)
    lbu	a3, 30(s3)
    lbu	a4, 31(s3)
    lbu	a5, 28(s3)
    lbu	a6, 26(s3)
    lbu	a7, 27(s3)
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
    li	a1, 120
    mv	a2, s1
    call	asmx_arm_register
    bne	a0, s4, .LBB0_31
# %bb.8:                                # %next.131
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
    li	a1, 120
    mv	a2, s1
    li	s5, 120
    call	asmx_arm_register
    beqz	a0, .LBB0_31
# %bb.9:                                # %next.141
    lbu	a1, 0(a0)
    bne	a1, s5, .LBB0_31
# %bb.10:                               # %next.147
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    lbu	a0, 64(s3)
    lbu	a1, 65(s3)
    lbu	a2, 68(s3)
    lbu	a3, 69(s3)
    lbu	a4, 70(s3)
    lbu	a5, 71(s3)
    lbu	a6, 48(s3)
    sd	a6, 16(sp)                      # 8-byte Folded Spill
    lbu	s9, 49(s3)
    lbu	s7, 50(s3)
    lbu	s8, 51(s3)
    lbu	a6, 66(s3)
    lbu	a7, 67(s3)
    slli	a1, a1, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a2, a3
    or	a4, a4, a5
    lbu	s10, 52(s3)
    lbu	s5, 53(s3)
    lbu	s11, 54(s3)
    lbu	s6, 55(s3)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s3, a2, a0
    mv	a0, s3
    call	asmx_is_data_name
    beqz	a0, .LBB0_31
# %bb.11:                               # %next.156
    slli	s9, s9, 8
    slli	s7, s7, 16
    slli	s8, s8, 24
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    or	a0, s9, a0
    slli	s5, s5, 8
    slli	s11, s11, 16
    slli	s6, s6, 24
    or	a1, s5, s10
    or	a2, s6, s11
    or	a3, s8, s7
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s5, a1, a0
    mv	a0, s2
    mv	a1, s4
    call	asmx_address_register
    beqz	a0, .LBB0_29
# %bb.12:                               # %bb.low_half
    mv	s4, a0
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(arm_tls_low)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s5
    call	asmx_streq
    bnez	a0, .LBB0_14
# %bb.13:                               # %next.203
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(arm_tls_low_nc)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB0_31
.LBB0_14:                               # %bb.match_symbol
    lbu	a0, 1(s4)
    lbu	a1, 2(s4)
    lbu	a2, 3(s4)
    lbu	a3, 0(s4)
    lbu	a4, 5(s4)
    lbu	a5, 6(s4)
    lbu	a6, 7(s4)
    lbu	a7, 4(s4)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    or	a1, a1, a2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    or	a0, a0, a3
    lbu	a1, 17(a0)
    lbu	a2, 16(a0)
    lbu	a3, 21(a0)
    lbu	a4, 22(a0)
    lbu	a5, 23(a0)
    lbu	a6, 20(a0)
    lbu	a7, 18(a0)
    lbu	a0, 19(a0)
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
    mv	a0, s3
    call	asmx_streq
    mv	a1, a0
    li	a0, -1
    ld	a2, 8(sp)                       # 8-byte Folded Reload
    beqz	a1, .LBB0_32
# %bb.15:                               # %next.222
    mv	s5, a2
    mv	a0, s4
    call	asmx_discard_address
    sb	zero, 164(s2)
    sb	zero, 165(s2)
    sb	zero, 166(s2)
    sb	zero, 167(s2)
    sb	zero, 160(s2)
    sb	zero, 161(s2)
    sb	zero, 162(s2)
    sb	zero, 163(s2)
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 12(s1)
    sb	a5, 13(s1)
    sb	a6, 14(s1)
    sb	a7, 15(s1)
    sb	s5, 8(s1)
    sb	a0, 9(s1)
    sb	a1, 10(s1)
    sb	a3, 11(s1)
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(arm_tls_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s0
    mv	a2, s1
    mv	a3, s3
    j	.LBB0_27
.LBB0_16:                               # %next.10
    li	a0, 4
    bne	a3, a0, .LBB0_28
# %bb.17:                               # %next.14
    mv	s2, a4
    mv	s1, a1
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(arm_tls_mrs)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, a2
    call	asmx_streq
    beqz	a0, .LBB0_32
# %bb.18:                               # %next.22
    lbu	a0, 17(s3)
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
    or	a0, a0, a2
    lbu	a1, 0(a0)
    li	a2, 44
    li	a0, -1
    bne	a1, a2, .LBB0_32
# %bb.19:                               # %next.30
    lbu	a1, 25(s3)
    lbu	a2, 24(s3)
    lbu	a3, 26(s3)
    lbu	a4, 27(s3)
    slli	a1, a1, 8
    lbu	a5, 29(s3)
    lbu	a6, 30(s3)
    lbu	a7, 31(s3)
    lbu	t0, 28(s3)
    or	a1, a1, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a5, t0
    or	a4, a7, a6
    or	a1, a1, a3
    or	a2, a2, a4
    slli	a2, a2, 32
.Lpcrel_hi1:
    auipc	a3, %got_pcrel_hi(arm_tls_tpidr)
    or	a1, a1, a2
    ld	a3, %pcrel_lo(.Lpcrel_hi1)(a3)
    lbu	a4, 0(a1)
    addi	a2, a1, 1
    addi	a3, a3, 1
    li	a5, 116
    mv	a1, s2
.LBB0_20:                               # %next.39
                                        # =>This Inner Loop Header: Depth=1
    xor	a4, a4, a5
    andi	a4, a4, 223
    bnez	a4, .LBB0_32
# %bb.21:                               # %next.48
                                        #   in Loop: Header=BB0_20 Depth=1
    lbu	a5, 0(a3)
    lbu	a4, 0(a2)
    addi	a3, a3, 1
    addi	a2, a2, 1
    bnez	a5, .LBB0_20
# %bb.22:                               # %bb.started
    zext.b	a2, a4
    bnez	a2, .LBB0_32
# %bb.23:                               # %next.54
    lbu	a2, 65(a1)
    lbu	a3, 64(a1)
    lbu	a4, 69(a1)
    lbu	a5, 70(a1)
    lbu	a6, 71(a1)
    lbu	a7, 68(a1)
    lbu	t0, 66(a1)
    lbu	a1, 67(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	a1, a1, 24
    or	a1, a1, t0
    or	a3, a3, a4
    or	a1, a1, a2
    slli	a3, a3, 32
    or	a1, a1, a3
    bnez	a1, .LBB0_32
# %bb.24:                               # %next.58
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
    li	a1, 120
    mv	a2, s1
    li	s3, 120
    call	asmx_arm_register
    beqz	a0, .LBB0_31
# %bb.25:                               # %next.68
    mv	s4, a0
    lbu	a1, 0(a0)
    li	a0, -1
    bne	a1, s3, .LBB0_32
.LBB0_26:                               # %bb.defer
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 164(s2)
    sb	a4, 165(s2)
    sb	a5, 166(s2)
    sb	a6, 167(s2)
    sb	s4, 160(s2)
    sb	a0, 161(s2)
    sb	a1, 162(s2)
    sb	a2, 163(s2)
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(arm_tls_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s0
    mv	a2, s1
    mv	a3, s4
.LBB0_27:                               # %common.ret
    call	asmx_render
    li	a0, 1
    j	.LBB0_32
.LBB0_28:
    li	a0, 0
    j	.LBB0_32
.LBB0_29:                               # %next.163
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(arm_tls_high)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB0_31
# %bb.30:                               # %next.171
    li	a3, 4
    mv	a0, s2
    ld	s4, 8(sp)                       # 8-byte Folded Reload
    mv	a1, s4
    mv	a2, s3
    call	asmx_remember_address
    mv	a2, a0
    li	a0, -1
    bnez	a2, .LBB0_26
    j	.LBB0_32
.LBB0_31:
    li	a0, -1
.LBB0_32:                               # %common.ret
    ld	ra, 120(sp)                     # 8-byte Folded Reload
    ld	s0, 112(sp)                     # 8-byte Folded Reload
    ld	s1, 104(sp)                     # 8-byte Folded Reload
    ld	s2, 96(sp)                      # 8-byte Folded Reload
    ld	s3, 88(sp)                      # 8-byte Folded Reload
    ld	s4, 80(sp)                      # 8-byte Folded Reload
    ld	s5, 72(sp)                      # 8-byte Folded Reload
    ld	s6, 64(sp)                      # 8-byte Folded Reload
    ld	s7, 56(sp)                      # 8-byte Folded Reload
    ld	s8, 48(sp)                      # 8-byte Folded Reload
    ld	s9, 40(sp)                      # 8-byte Folded Reload
    ld	s10, 32(sp)                     # 8-byte Folded Reload
    ld	s11, 24(sp)                     # 8-byte Folded Reload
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
    addi	sp, sp, 128
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_lower_arm_tls_pointer, .Lfunc_end0-asmx_lower_arm_tls_pointer
    .cfi_endproc
                                        # -- End function
    .type	arm_tls_mrs,@object             # @arm_tls_mrs
    .section	.rodata,"a",@progbits
    .globl	arm_tls_mrs
arm_tls_mrs:
    .asciz	"mrs"
    .size	arm_tls_mrs, 4

    .type	arm_tls_tpidr,@object           # @arm_tls_tpidr
    .globl	arm_tls_tpidr
arm_tls_tpidr:
    .asciz	"tpidr_el0"
    .size	arm_tls_tpidr, 10

    .type	arm_tls_add,@object             # @arm_tls_add
    .globl	arm_tls_add
arm_tls_add:
    .asciz	"add"
    .size	arm_tls_add, 4

    .type	arm_tls_high,@object            # @arm_tls_high
    .globl	arm_tls_high
arm_tls_high:
    .asciz	"tprel_hi12"
    .size	arm_tls_high, 11

    .type	arm_tls_low,@object             # @arm_tls_low
    .globl	arm_tls_low
arm_tls_low:
    .asciz	"tprel_lo12"
    .size	arm_tls_low, 11

    .type	arm_tls_low_nc,@object          # @arm_tls_low_nc
    .globl	arm_tls_low_nc
arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"
    .size	arm_tls_low_nc, 14

    .type	arm_tls_kill,@object            # @arm_tls_kill
    .globl	arm_tls_kill
arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	arm_tls_kill, 19

    .type	arm_tls_address,@object         # @arm_tls_address
    .globl	arm_tls_address
arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	arm_tls_address, 27

    .section	".note.GNU-stack","",@progbits
