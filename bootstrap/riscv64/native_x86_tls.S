    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_clear_x86_tls              # -- Begin function asmx_clear_x86_tls
    .p2align	1
    .type	asmx_clear_x86_tls,@function
asmx_clear_x86_tls:                     # @asmx_clear_x86_tls
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    mv	s0, a0
    lbu	a0, 177(a0)
    lbu	a1, 176(s0)
    lbu	a2, 181(s0)
    lbu	a3, 182(s0)
    lbu	a4, 183(s0)
    lbu	a5, 180(s0)
    lbu	a6, 178(s0)
    lbu	a7, 179(s0)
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
    beqz	a0, .LBB0_2
# %bb.1:                                # %next.4
    call	free
.LBB0_2:                                # %bb.cleared
    sb	zero, 180(s0)
    sb	zero, 181(s0)
    sb	zero, 182(s0)
    sb	zero, 183(s0)
    sb	zero, 176(s0)
    sb	zero, 177(s0)
    sb	zero, 178(s0)
    sb	zero, 179(s0)
    sb	zero, 188(s0)
    sb	zero, 189(s0)
    sb	zero, 190(s0)
    sb	zero, 191(s0)
    sb	zero, 184(s0)
    sb	zero, 185(s0)
    sb	zero, 186(s0)
    sb	zero, 187(s0)
    sb	zero, 196(s0)
    sb	zero, 197(s0)
    sb	zero, 198(s0)
    sb	zero, 199(s0)
    sb	zero, 192(s0)
    sb	zero, 193(s0)
    sb	zero, 194(s0)
    sb	zero, 195(s0)
    sb	zero, 204(s0)
    sb	zero, 205(s0)
    sb	zero, 206(s0)
    sb	zero, 207(s0)
    sb	zero, 200(s0)
    sb	zero, 201(s0)
    sb	zero, 202(s0)
    sb	zero, 203(s0)
    sb	zero, 212(s0)
    sb	zero, 213(s0)
    sb	zero, 214(s0)
    sb	zero, 215(s0)
    sb	zero, 208(s0)
    sb	zero, 209(s0)
    sb	zero, 210(s0)
    sb	zero, 211(s0)
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end0:
    .size	asmx_clear_x86_tls, .Lfunc_end0-asmx_clear_x86_tls
                                        # -- End function
    .globl	ie_address                      # -- Begin function ie_address
    .p2align	1
    .type	ie_address,@function
ie_address:                             # @ie_address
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
    mv	s2, a1
    li	a1, 5
    bltu	a2, a1, .LBB1_9
# %bb.1:                                # %next.25
    mv	s3, a4
    mv	s0, a3
    mv	s4, a2
    mv	s1, a0
    add	s5, s2, a0
    lbu	a0, 1(s5)
    lbu	a1, 0(s5)
    lbu	a2, 5(s5)
    lbu	a3, 6(s5)
    lbu	a4, 7(s5)
    lbu	a5, 4(s5)
    lbu	a6, 2(s5)
    lbu	a7, 3(s5)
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
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(ie_fs)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    call	asmx_streq
    beqz	a0, .LBB1_9
# %bb.2:                                # %next.36
    lbu	a0, 9(s5)
    lbu	a1, 8(s5)
    lbu	a2, 13(s5)
    lbu	a3, 14(s5)
    lbu	a4, 15(s5)
    lbu	a5, 12(s5)
    lbu	a6, 10(s5)
    lbu	a7, 11(s5)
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
    bne	a0, a1, .LBB1_9
# %bb.3:                                # %next.47
    addi	s5, s2, 16
    add	a0, s5, s1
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
    lbu	a1, 0(a0)
    li	a2, 40
    bne	a1, a2, .LBB1_6
.LBB1_4:                                # %bb.open_paren
    add	a0, s1, s5
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 13(a0)
    lbu	a4, 14(a0)
    lbu	a5, 15(a0)
    lbu	a6, 12(a0)
    lbu	a7, 10(a0)
    lbu	a0, 11(a0)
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
    li	a1, 56
    call	asmx_x86_register
    bne	a0, s0, .LBB1_9
# %bb.5:                                # %next.94
    addi	a0, s5, 16
    add	s1, s1, a0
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
    or	a1, a1, a2
    lbu	a1, 0(a1)
    li	a2, 41
    bne	a1, a2, .LBB1_9
    j	.LBB1_10
.LBB1_6:                                # %next.58
    li	a1, 5
    beq	s4, a1, .LBB1_9
# %bb.7:                                # %next.62
    mv	a1, s3
    call	asmx_literal
    beqz	a0, .LBB1_9
# %bb.8:                                # %next.69
    addi	s5, s2, 24
    add	a0, s5, s1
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
    lbu	a0, 0(a0)
    li	a1, 40
    beq	a0, a1, .LBB1_4
.LBB1_9:                                # %bb.no
    li	a0, 0
.LBB1_10:                               # %common.ret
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
    .size	ie_address, .Lfunc_end1-ie_address
    .cfi_endproc
                                        # -- End function
    .globl	ie_register                     # -- Begin function ie_register
    .p2align	1
    .type	ie_register,@function
ie_register:                            # @ie_register
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_remember_state
    mv	s0, a0
    li	a1, 56
    call	asmx_x86_register
    bnez	a0, .LBB2_3
# %bb.1:                                # %next.115
    li	a1, 52
    mv	a0, s0
    call	asmx_x86_register
    bnez	a0, .LBB2_3
# %bb.2:                                # %next.121
    li	a1, 50
    mv	a0, s0
    call	asmx_x86_register
    beqz	a0, .LBB2_4
.LBB2_3:                                # %bb.done
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB2_4:                                # %next.127
    .cfi_restore_state
    li	a1, 49
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    tail	asmx_x86_register
.Lfunc_end2:
    .size	ie_register, .Lfunc_end2-ie_register
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_preserves_basis         # -- Begin function x86_tls_preserves_basis
    .p2align	1
    .type	x86_tls_preserves_basis,@function
x86_tls_preserves_basis:                # @x86_tls_preserves_basis
# %bb.0:                                # %entry
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lui	a3, 7
    lui	a4, 6
    lbu	a0, 2(a0)
    addi	a3, a3, -147
    slli	a1, a1, 8
    addi	a5, a4, 1121
    or	a1, a1, a2
    addi	a2, a4, 1388
    slli	a1, a1, 48
    xori	a4, a0, 118
    srli	a1, a1, 48
    xor	a3, a3, a1
    xor	a5, a5, a1
    xor	a1, a1, a2
    xori	a2, a0, 100
    xori	a0, a0, 97
    or	a3, a3, a4
    or	a2, a2, a5
    seqz	a3, a3
    seqz	a2, a2
    or	a0, a0, a1
    seqz	a0, a0
    or	a2, a2, a3
    or	a0, a0, a2
    ret
.Lfunc_end3:
    .size	x86_tls_preserves_basis, .Lfunc_end3-x86_tls_preserves_basis
                                        # -- End function
    .globl	x86_add_thread_pointer          # -- Begin function x86_add_thread_pointer
    .p2align	1
    .type	x86_add_thread_pointer,@function
x86_add_thread_pointer:                 # @x86_add_thread_pointer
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
    li	a2, 6
    bne	a3, a2, .LBB4_8
# %bb.1:                                # %next.176
    mv	s1, a0
    mv	s0, a1
    mv	s3, a4
    lbu	a0, 1(s2)
    lbu	a1, 0(s2)
    lbu	a2, 5(s2)
    lbu	a3, 6(s2)
    lbu	a4, 7(s2)
    lbu	a5, 4(s2)
    lbu	a6, 2(s2)
    lbu	a7, 3(s2)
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
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(ie_add)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_9
# %bb.2:                                # %next.186
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(ie_fs)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_9
# %bb.3:                                # %next.196
    lbu	a0, 17(s2)
    lbu	a1, 16(s2)
    lbu	a2, 21(s2)
    lbu	a3, 22(s2)
    lbu	a4, 23(s2)
    lbu	a5, 20(s2)
    lbu	a6, 18(s2)
    lbu	a7, 19(s2)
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
    bne	a0, a1, .LBB4_8
# %bb.4:                                # %next.204
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(ie_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    call	asmx_streq
    beqz	a0, .LBB4_9
# %bb.5:                                # %next.214
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    bne	a0, a1, .LBB4_8
# %bb.6:                                # %next.222
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    li	a1, 56
    call	asmx_x86_register
    bne	a0, s3, .LBB4_8
# %bb.7:                                # %next.233
    mv	a3, s3
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(ie_materialize)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s1
    mv	a2, s0
    call	asmx_render
    li	a0, 1
    j	.LBB4_9
.LBB4_8:
    li	a0, 0
.LBB4_9:                                # %common.ret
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
.Lfunc_end4:
    .size	x86_add_thread_pointer, .Lfunc_end4-x86_add_thread_pointer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_initial      # -- Begin function asmx_lower_x86_tls_initial
    .p2align	1
    .type	asmx_lower_x86_tls_initial,@function
asmx_lower_x86_tls_initial:             # @asmx_lower_x86_tls_initial
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -144
    .cfi_def_cfa_offset 144
    sd	ra, 136(sp)                     # 8-byte Folded Spill
    sd	s0, 128(sp)                     # 8-byte Folded Spill
    sd	s1, 120(sp)                     # 8-byte Folded Spill
    sd	s2, 112(sp)                     # 8-byte Folded Spill
    sd	s3, 104(sp)                     # 8-byte Folded Spill
    sd	s4, 96(sp)                      # 8-byte Folded Spill
    sd	s5, 88(sp)                      # 8-byte Folded Spill
    sd	s6, 80(sp)                      # 8-byte Folded Spill
    sd	s7, 72(sp)                      # 8-byte Folded Spill
    sd	s8, 64(sp)                      # 8-byte Folded Spill
    sd	s9, 56(sp)                      # 8-byte Folded Spill
    sd	s10, 48(sp)                     # 8-byte Folded Spill
    sd	s11, 40(sp)                     # 8-byte Folded Spill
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
    mv	s0, a4
    mv	s2, a2
    sd	a1, 24(sp)                      # 8-byte Folded Spill
    mv	s6, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	t0, 3(s2)
    slli	a0, a0, 8
    lbu	a4, 5(s2)
    lbu	a5, 6(s2)
    lbu	a6, 7(s2)
    lbu	a7, 4(s2)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	t0, t0, 24
    or	a2, t0, a2
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a4, a6, a5
    lbu	s8, 192(s0)
    lbu	s4, 193(s0)
    lbu	s1, 194(s0)
    lbu	s5, 195(s0)
    lbu	s7, 196(s0)
    lbu	s11, 197(s0)
    lbu	s9, 198(s0)
    lbu	s10, 199(s0)
    or	a0, a0, a2
    or	a1, a1, a4
    slli	a1, a1, 32
    li	a2, 7
    or	a0, a0, a1
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    mv	s3, a3
    bne	a3, a2, .LBB5_10
# %bb.1:                                # %next.258
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(ie_mov)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB5_10
# %bb.2:                                # %next.266
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    call	asmx_x86_initial_symbol
    beqz	a0, .LBB5_10
# %bb.3:                                # %next.273
    lbu	a0, 17(s2)
    lbu	a1, 16(s2)
    lbu	a2, 21(s2)
    lbu	a3, 22(s2)
    lbu	a4, 23(s2)
    lbu	a5, 20(s2)
    lbu	a6, 18(s2)
    lbu	a7, 19(s2)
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
    li	a2, 40
    li	a0, -1
    bne	a1, a2, .LBB5_20
# %bb.4:                                # %next.281
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(gd_rip)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    call	asmx_streq
    beqz	a0, .LBB5_9
# %bb.5:                                # %next.291
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    li	a2, 41
    li	a0, -1
    bne	a1, a2, .LBB5_20
# %bb.6:                                # %next.299
    lbu	a1, 41(s2)
    lbu	a2, 40(s2)
    lbu	a3, 45(s2)
    lbu	a4, 46(s2)
    lbu	a5, 47(s2)
    lbu	a6, 44(s2)
    lbu	a7, 42(s2)
    lbu	t0, 43(s2)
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
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB5_20
# %bb.7:                                # %next.307
    lbu	a0, 49(s2)
    lbu	a1, 48(s2)
    lbu	a2, 53(s2)
    lbu	a3, 54(s2)
    lbu	a4, 55(s2)
    lbu	a5, 52(s2)
    lbu	a6, 50(s2)
    lbu	a7, 51(s2)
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
    li	a1, 56
    call	asmx_x86_register
    beqz	a0, .LBB5_9
# %bb.8:                                # %next.315
    mv	s2, a0
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(ie_rsp)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s2
    call	asmx_streq
    beqz	a0, .LBB5_50
.LBB5_9:
    li	a0, -1
    j	.LBB5_20
.LBB5_10:                               # %bb.boundary
    slli	s4, s4, 8
    slli	s1, s1, 16
    slli	s5, s5, 24
    or	a0, s4, s8
    slli	s11, s11, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	a1, s11, s7
    or	a2, s10, s9
    or	a3, s5, s1
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s5, a1, a0
    beqz	s5, .LBB5_14
# %bb.11:                               # %next.351
    mv	a0, s6
    ld	s4, 24(sp)                      # 8-byte Folded Reload
    mv	a1, s4
    mv	a2, s2
    mv	a3, s3
    mv	a4, s5
    call	x86_add_thread_pointer
    beqz	a0, .LBB5_15
# %bb.12:                               # %bb.release
    sb	zero, 196(s0)
    sb	zero, 197(s0)
    sb	zero, 198(s0)
    sb	zero, 199(s0)
    sb	zero, 192(s0)
    sb	zero, 193(s0)
    sb	zero, 194(s0)
    sb	zero, 195(s0)
    sb	zero, 44(s0)
    sb	zero, 45(s0)
    sb	zero, 46(s0)
    sb	zero, 47(s0)
    sb	zero, 40(s0)
    sb	zero, 41(s0)
    sb	zero, 42(s0)
    sb	zero, 43(s0)
.LBB5_13:                               # %common.ret
    li	a0, 1
    j	.LBB5_20
.LBB5_14:
    li	a0, 0
    j	.LBB5_20
.LBB5_15:                               # %next.364
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    lbu	a0, 0(a0)
    li	a1, 46
    beq	a0, a1, .LBB5_19
# %bb.16:                               # %next.364
    li	a1, 106
    beq	a0, a1, .LBB5_19
# %bb.17:                               # %next.375
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(gd_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a0)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    bnez	a0, .LBB5_19
# %bb.18:                               # %next.383
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(gd_callq)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a0)
    ld	a0, 32(sp)                      # 8-byte Folded Reload
    call	asmx_streq
    beqz	a0, .LBB5_21
.LBB5_19:                               # %bb.clear
    li	a0, 0
    sb	zero, 196(s0)
    sb	zero, 197(s0)
    sb	zero, 198(s0)
    sb	zero, 199(s0)
    sb	zero, 192(s0)
    sb	zero, 193(s0)
    sb	zero, 194(s0)
    sb	zero, 195(s0)
.LBB5_20:                               # %common.ret
    ld	ra, 136(sp)                     # 8-byte Folded Reload
    ld	s0, 128(sp)                     # 8-byte Folded Reload
    ld	s1, 120(sp)                     # 8-byte Folded Reload
    ld	s2, 112(sp)                     # 8-byte Folded Reload
    ld	s3, 104(sp)                     # 8-byte Folded Reload
    ld	s4, 96(sp)                      # 8-byte Folded Reload
    ld	s5, 88(sp)                      # 8-byte Folded Reload
    ld	s6, 80(sp)                      # 8-byte Folded Reload
    ld	s7, 72(sp)                      # 8-byte Folded Reload
    ld	s8, 64(sp)                      # 8-byte Folded Reload
    ld	s9, 56(sp)                      # 8-byte Folded Reload
    ld	s10, 48(sp)                     # 8-byte Folded Reload
    ld	s11, 40(sp)                     # 8-byte Folded Reload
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
    addi	sp, sp, 144
    .cfi_def_cfa_offset 0
    ret
.LBB5_21:                               # %next.391
    .cfi_restore_state
    li	a0, 2
    bne	s3, a0, .LBB5_23
# %bb.22:                               # %next.395
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    beq	a0, a1, .LBB5_19
    j	.LBB5_24
.LBB5_23:                               # %bb.scan
    bltu	s3, a0, .LBB5_19
.LBB5_24:                               # %next.408.lr.ph
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(ie_fs)
    li	s9, 5
    ld	s6, %pcrel_lo(.Lpcrel_hi12)(a0)
    sub	a0, s9, s3
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    li	a0, 1
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    li	s7, 1
.LBB5_25:                               # %next.408.outer
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_27 Depth 2
    slli	s10, s7, 3
    sub	s11, s3, s7
    j	.LBB5_27
.LBB5_26:                               # %bb.advance
                                        #   in Loop: Header=BB5_27 Depth=2
    addi	s7, s7, 1
    addi	s10, s10, 8
    addi	s11, s11, -1
    bgeu	s7, s3, .LBB5_46
.LBB5_27:                               # %next.408
                                        #   Parent Loop BB5_25 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    add	s8, s2, s10
    bltu	s11, s9, .LBB5_39
# %bb.28:                               # %next.25.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lbu	a0, 1(s8)
    lbu	a1, 0(s8)
    lbu	a2, 5(s8)
    lbu	a3, 6(s8)
    lbu	a4, 7(s8)
    lbu	a5, 4(s8)
    lbu	a6, 2(s8)
    lbu	a7, 3(s8)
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
    mv	a1, s6
    call	asmx_streq
    beqz	a0, .LBB5_39
# %bb.29:                               # %next.36.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lbu	a0, 9(s8)
    lbu	a1, 8(s8)
    lbu	a2, 13(s8)
    lbu	a3, 14(s8)
    lbu	a4, 15(s8)
    lbu	a5, 12(s8)
    lbu	a6, 10(s8)
    lbu	a7, 11(s8)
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
    bne	a0, a1, .LBB5_39
# %bb.30:                               # %next.47.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lbu	a0, 17(s8)
    lbu	a1, 16(s8)
    lbu	a2, 21(s8)
    lbu	a3, 22(s8)
    lbu	a4, 23(s8)
    lbu	a5, 20(s8)
    lbu	a6, 18(s8)
    lbu	a7, 19(s8)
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
    li	a2, 40
    bne	a1, a2, .LBB5_35
# %bb.31:                               #   in Loop: Header=BB5_27 Depth=2
    slli	s1, s7, 3
    addi	s1, s1, 16
.LBB5_32:                               # %bb.open_paren.i
                                        #   in Loop: Header=BB5_27 Depth=2
    add	a0, s1, s2
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 13(a0)
    lbu	a4, 14(a0)
    lbu	a5, 15(a0)
    lbu	a6, 12(a0)
    lbu	a7, 10(a0)
    lbu	a0, 11(a0)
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
    li	a1, 56
    call	asmx_x86_register
    bne	a0, s5, .LBB5_39
# %bb.33:                               # %next.94.i
                                        #   in Loop: Header=BB5_27 Depth=2
    addi	s1, s1, 16
    beqz	s1, .LBB5_39
# %bb.34:                               # %next.94.i
                                        #   in Loop: Header=BB5_27 Depth=2
    add	a0, s1, s2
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
    lbu	a0, 0(a0)
    zext.b	a0, a0
    li	a1, 41
    bne	a0, a1, .LBB5_39
    j	.LBB5_45
.LBB5_35:                               # %next.58.i
                                        #   in Loop: Header=BB5_27 Depth=2
    ld	a1, 16(sp)                      # 8-byte Folded Reload
    add	a1, a1, s7
    beqz	a1, .LBB5_39
# %bb.36:                               # %next.62.i
                                        #   in Loop: Header=BB5_27 Depth=2
    mv	a1, s4
    call	asmx_literal
    beqz	a0, .LBB5_39
# %bb.37:                               # %next.69.i
                                        #   in Loop: Header=BB5_27 Depth=2
    lbu	a0, 25(s8)
    lbu	a1, 24(s8)
    lbu	a2, 29(s8)
    lbu	a3, 30(s8)
    lbu	a4, 31(s8)
    lbu	a5, 28(s8)
    lbu	a6, 26(s8)
    lbu	a7, 27(s8)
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
    li	a1, 40
    bne	a0, a1, .LBB5_39
# %bb.38:                               #   in Loop: Header=BB5_27 Depth=2
    addi	s1, s10, 24
    j	.LBB5_32
.LBB5_39:                               # %bb.other
                                        #   in Loop: Header=BB5_27 Depth=2
    lbu	a0, 1(s8)
    lbu	a1, 0(s8)
    lbu	a2, 5(s8)
    lbu	a3, 6(s8)
    lbu	a4, 7(s8)
    lbu	a5, 4(s8)
    lbu	a6, 2(s8)
    lbu	a7, 3(s8)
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
    or	s8, a2, a0
    li	a1, 56
    mv	a0, s8
    call	asmx_x86_register
    bnez	a0, .LBB5_43
# %bb.40:                               # %next.115.i
                                        #   in Loop: Header=BB5_27 Depth=2
    li	a1, 52
    mv	a0, s8
    call	asmx_x86_register
    bnez	a0, .LBB5_43
# %bb.41:                               # %next.121.i
                                        #   in Loop: Header=BB5_27 Depth=2
    li	a1, 50
    mv	a0, s8
    call	asmx_x86_register
    bnez	a0, .LBB5_43
# %bb.42:                               # %next.127.i
                                        #   in Loop: Header=BB5_27 Depth=2
    li	a1, 49
    mv	a0, s8
    call	asmx_x86_register
.LBB5_43:                               # %ie_register.exit
                                        #   in Loop: Header=BB5_27 Depth=2
    bne	a0, s5, .LBB5_26
# %bb.44:                               # %next.443
                                        #   in Loop: Header=BB5_27 Depth=2
    sb	zero, 196(s0)
    sb	zero, 197(s0)
    sb	zero, 198(s0)
    sb	zero, 199(s0)
    sb	zero, 192(s0)
    sb	zero, 193(s0)
    sb	zero, 194(s0)
    sb	zero, 195(s0)
    j	.LBB5_26
.LBB5_45:                               # %bb.advance.thread
                                        #   in Loop: Header=BB5_25 Depth=1
    mv	a0, s2
    mv	a1, s10
    call	asmx_x86_mark_initial_tls
    srli	s1, s1, 3
    addi	s7, s1, 1
    sd	zero, 8(sp)                     # 8-byte Folded Spill
    bltu	s7, s3, .LBB5_25
    j	.LBB5_47
.LBB5_46:                               # %bb.continuation
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    andi	a0, a0, 1
    bnez	a0, .LBB5_19
.LBB5_47:                               # %next.449
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    lbu	a0, 1(a1)
    lbu	a2, 0(a1)
    lbu	a1, 2(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a0, a0, 48
    lui	a3, 6
    srli	a2, a0, 48
    addi	a0, a3, 1388
    xor	a0, a0, a2
    xori	a4, a1, 97
    or	a4, a4, a0
    li	a0, 0
    beqz	a4, .LBB5_20
# %bb.48:                               # %next.449
    lui	a4, 7
    addi	a4, a4, -147
    xor	a4, a4, a2
    xori	a5, a1, 118
    or	a4, a4, a5
    snez	a4, a4
    beqz	a4, .LBB5_20
# %bb.49:                               # %next.449
    addi	a3, a3, 1121
    xor	a2, a2, a3
    xori	a1, a1, 100
    or	a1, a1, a2
    snez	a1, a1
    bnez	a1, .LBB5_19
    j	.LBB5_20
.LBB5_50:                               # %next.323
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(ie_initial)
    ld	a3, %pcrel_lo(.Lpcrel_hi8)(a0)
    mv	a0, s6
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    mv	a1, s3
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    call	asmx_x86_initial_tls
    mv	a2, a0
    li	a0, -1
    beqz	a2, .LBB5_20
# %bb.51:                               # %next.335
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(ie_kill)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, a2
    mv	a2, s3
    mv	a3, s2
    call	asmx_render
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 196(s0)
    sb	a4, 197(s0)
    sb	a5, 198(s0)
    sb	a6, 199(s0)
    sb	s2, 192(s0)
    sb	a0, 193(s0)
    sb	a1, 194(s0)
    sb	a2, 195(s0)
    j	.LBB5_13
.Lfunc_end5:
    .size	asmx_lower_x86_tls_initial, .Lfunc_end5-asmx_lower_x86_tls_initial
    .cfi_endproc
                                        # -- End function
    .globl	x86_tls_local_name              # -- Begin function x86_tls_local_name
    .p2align	1
    .type	x86_tls_local_name,@function
x86_tls_local_name:                     # @x86_tls_local_name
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
    mv	s1, a1
    mv	s0, a0
    call	asmx_is_data_name
    beqz	a0, .LBB6_6
# %bb.1:                                # %next.470
    addi	s1, s1, 56
.LBB6_2:                                # %bb.externs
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
    beqz	s1, .LBB6_5
# %bb.3:                                # %next.474
                                        #   in Loop: Header=BB6_2 Depth=1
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB6_2
# %bb.4:
    li	a0, 0
    j	.LBB6_6
.LBB6_5:
    li	a0, 1
.LBB6_6:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end6:
    .size	x86_tls_local_name, .Lfunc_end6-x86_tls_local_name
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_module       # -- Begin function asmx_lower_x86_tls_module
    .p2align	1
    .type	asmx_lower_x86_tls_module,@function
asmx_lower_x86_tls_module:              # @asmx_lower_x86_tls_module
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -112
    .cfi_def_cfa_offset 112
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
    mv	s0, a4
    mv	s2, a3
    mv	s1, a2
    lbu	a0, 201(a4)
    lbu	a2, 200(a4)
    lbu	a3, 205(a4)
    lbu	a4, 206(a4)
    lbu	a5, 207(s0)
    lbu	a6, 204(s0)
    lbu	a7, 202(s0)
    lbu	t0, 203(s0)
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
    beqz	a0, .LBB7_26
# %bb.1:                                # %next.496
    mv	s3, a1
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(ld_rax)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    li	a1, 56
    call	asmx_x86_register
    li	a1, 2
    bltu	s2, a1, .LBB7_25
# %bb.2:                                # %next.506.lr.ph.lr.ph
    mv	s4, a0
    li	s9, 0
    li	a7, 1
    li	a0, -24
    li	s10, 1
.LBB7_3:                                # %next.506.lr.ph
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_5 Depth 2
                                        #     Child Loop BB7_18 Depth 2
    sd	a7, 0(sp)                       # 8-byte Folded Spill
    slli	s11, s10, 3
    sub	s6, a0, s11
    li	a0, -16
    sub	s7, a0, s11
    xori	s8, s11, -8
    j	.LBB7_5
.LBB7_4:                                # %bb.advance
                                        #   in Loop: Header=BB7_5 Depth=2
    addi	s10, s10, 1
    addi	s6, s6, -8
    addi	s7, s7, -8
    addi	s8, s8, -8
    addi	s11, s11, 8
    bgeu	s10, s2, .LBB7_21
.LBB7_5:                                # %next.506
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    add	a0, s1, s11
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
    or	s5, a2, a0
    mv	a0, s5
    call	asmx_x86_module_symbol
    bnez	a0, .LBB7_12
# %bb.6:                                # %bb.other
                                        #   in Loop: Header=BB7_5 Depth=2
    li	a1, 56
    mv	a0, s5
    call	asmx_x86_register
    bnez	a0, .LBB7_9
# %bb.7:                                # %next.115.i
                                        #   in Loop: Header=BB7_5 Depth=2
    li	a1, 52
    mv	a0, s5
    call	asmx_x86_register
    bnez	a0, .LBB7_9
# %bb.8:                                # %next.121.i
                                        #   in Loop: Header=BB7_5 Depth=2
    li	a1, 50
    mv	a0, s5
    call	asmx_x86_register
    beqz	a0, .LBB7_11
.LBB7_9:                                # %ie_register.exit
                                        #   in Loop: Header=BB7_5 Depth=2
    bne	a0, s4, .LBB7_4
.LBB7_10:                               # %next.585
                                        #   in Loop: Header=BB7_5 Depth=2
    sb	zero, 204(s0)
    sb	zero, 205(s0)
    sb	zero, 206(s0)
    sb	zero, 207(s0)
    sb	zero, 200(s0)
    sb	zero, 201(s0)
    sb	zero, 202(s0)
    sb	zero, 203(s0)
    j	.LBB7_4
.LBB7_11:                               # %next.127.i
                                        #   in Loop: Header=BB7_5 Depth=2
    li	a1, 49
    mv	a0, s5
    call	asmx_x86_register
    beq	a0, s4, .LBB7_10
    j	.LBB7_4
.LBB7_12:                               # %next.516
                                        #   in Loop: Header=BB7_3 Depth=1
    mv	a1, a0
    sub	a0, s2, s10
    sltiu	a0, a0, 4
    or	a0, s9, a0
    andi	a2, a0, 1
    li	a0, -1
    bnez	a2, .LBB7_26
# %bb.13:                               # %next.525
                                        #   in Loop: Header=BB7_3 Depth=1
    sub	a2, s1, s8
    lbu	a3, 1(a2)
    lbu	a4, 0(a2)
    lbu	a5, 5(a2)
    lbu	a6, 6(a2)
    lbu	a7, 7(a2)
    lbu	t0, 4(a2)
    lbu	t1, 2(a2)
    lbu	a2, 3(a2)
    slli	a3, a3, 8
    or	a3, a3, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	a2, a2, 24
    or	a2, a2, t1
    or	a4, a4, a5
    or	a2, a2, a3
    slli	a4, a4, 32
    or	a2, a2, a4
    lbu	a2, 0(a2)
    li	a3, 40
    bne	a2, a3, .LBB7_26
# %bb.14:                               # %next.536
                                        #   in Loop: Header=BB7_3 Depth=1
    mv	s9, a1
    sub	a0, s1, s7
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
    li	a1, 56
    call	asmx_x86_register
    bne	a0, s4, .LBB7_28
# %bb.15:                               # %next.550
                                        #   in Loop: Header=BB7_3 Depth=1
    sub	a0, s1, s6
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
    lbu	a0, 0(a0)
    li	a1, 41
    bne	a0, a1, .LBB7_28
# %bb.16:                               # %next.561
                                        #   in Loop: Header=BB7_3 Depth=1
    sb	zero, 0(s9)
    mv	a0, s5
    call	asmx_is_data_name
    beqz	a0, .LBB7_27
# %bb.17:                               # %bb.externs.i.preheader
                                        #   in Loop: Header=BB7_3 Depth=1
    addi	s6, s0, 56
.LBB7_18:                               # %bb.externs.i
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a0, 1(s6)
    lbu	a1, 0(s6)
    lbu	a2, 5(s6)
    lbu	a3, 6(s6)
    lbu	a4, 7(s6)
    lbu	a5, 4(s6)
    lbu	a6, 2(s6)
    lbu	a7, 3(s6)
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
    beqz	s6, .LBB7_20
# %bb.19:                               # %next.474.i
                                        #   in Loop: Header=BB7_18 Depth=2
    lbu	a0, 9(s6)
    lbu	a1, 8(s6)
    lbu	a2, 13(s6)
    lbu	a3, 14(s6)
    lbu	a4, 15(s6)
    lbu	a5, 12(s6)
    lbu	a6, 10(s6)
    lbu	a7, 11(s6)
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
    mv	a0, s5
    call	asmx_streq
    beqz	a0, .LBB7_18
    j	.LBB7_27
.LBB7_20:                               # %next.572
                                        #   in Loop: Header=BB7_3 Depth=1
    li	a7, 0
    li	a0, 64
    sb	a0, 0(s9)
    srli	a0, s5, 8
    srli	a1, s5, 16
    srli	a2, s5, 24
    srli	a3, s5, 32
    srli	a4, s5, 40
    srli	a5, s5, 48
    srli	a6, s5, 56
    sb	a3, 36(s3)
    sb	a4, 37(s3)
    sb	a5, 38(s3)
    sb	a6, 39(s3)
    addi	s10, s10, 4
    sb	s5, 32(s3)
    sb	a0, 33(s3)
    sb	a1, 34(s3)
    sb	a2, 35(s3)
    li	s9, 1
    li	a0, -24
    bltu	s10, s2, .LBB7_3
    j	.LBB7_22
.LBB7_21:                               # %bb.completed
    ld	a0, 0(sp)                       # 8-byte Folded Reload
    andi	a0, a0, 1
    bnez	a0, .LBB7_25
.LBB7_22:                               # %next.591
    lbu	a0, 1(s1)
    lbu	a1, 5(s1)
    lbu	a2, 0(s1)
    lbu	a3, 2(s1)
    lbu	a4, 4(s1)
    lbu	a5, 6(s1)
    lbu	a6, 7(s1)
    lbu	a7, 3(s1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	a7, a7, 24
    or	a2, a6, a5
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	a0, a0, a1
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    lbu	a1, 2(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a0, a3, 1388
    xor	a0, a0, a2
    xori	a4, a1, 97
    or	a4, a4, a0
    li	a0, 0
    beqz	a4, .LBB7_26
# %bb.23:                               # %next.591
    lui	a4, 7
    addi	a4, a4, -147
    xor	a4, a4, a2
    xori	a5, a1, 118
    or	a4, a4, a5
    snez	a4, a4
    beqz	a4, .LBB7_26
# %bb.24:                               # %next.591
    addi	a3, a3, 1121
    xor	a2, a2, a3
    xori	a1, a1, 100
    or	a1, a1, a2
    snez	a1, a1
    beqz	a1, .LBB7_26
.LBB7_25:                               # %bb.clear
    li	a0, 0
    sb	zero, 204(s0)
    sb	zero, 205(s0)
    sb	zero, 206(s0)
    sb	zero, 207(s0)
    sb	zero, 200(s0)
    sb	zero, 201(s0)
    sb	zero, 202(s0)
    sb	zero, 203(s0)
.LBB7_26:                               # %common.ret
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
    addi	sp, sp, 112
    .cfi_def_cfa_offset 0
    ret
.LBB7_27:                               # %x86_tls_local_name.exit.thread
    .cfi_restore_state
    li	a0, 64
    sb	a0, 0(s9)
.LBB7_28:
    li	a0, -1
    j	.LBB7_26
.Lfunc_end7:
    .size	asmx_lower_x86_tls_module, .Lfunc_end7-asmx_lower_x86_tls_module
    .cfi_endproc
                                        # -- End function
    .globl	x86_resolve_tls_descriptor      # -- Begin function x86_resolve_tls_descriptor
    .p2align	1
    .type	x86_resolve_tls_descriptor,@function
x86_resolve_tls_descriptor:             # @x86_resolve_tls_descriptor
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
    mv	s2, a0
    li	a6, 5
    li	a0, -1
    bne	a3, a6, .LBB8_13
# %bb.1:                                # %next.612
    lbu	a3, 17(a2)
    lbu	a6, 16(a2)
    lbu	a7, 21(a2)
    lbu	t0, 22(a2)
    lbu	t1, 23(a2)
    lbu	t2, 20(a2)
    lbu	t3, 18(a2)
    lbu	t4, 19(a2)
    slli	a3, a3, 8
    or	a3, a3, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a3, t0, a3
    slli	a6, a6, 32
    or	a3, a6, a3
    lbu	a3, 0(a3)
    li	a6, 40
    bne	a3, a6, .LBB8_13
# %bb.2:                                # %next.620
    mv	s1, a1
    mv	s0, a5
    mv	s5, a4
    lbu	a0, 25(a2)
    lbu	a1, 24(a2)
    lbu	a3, 29(a2)
    lbu	a4, 30(a2)
    lbu	a5, 31(a2)
    lbu	a6, 28(a2)
    lbu	a7, 26(a2)
    mv	s3, a2
    lbu	a2, 27(a2)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a1, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a2, a2, 24
    or	a2, a2, a7
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(ld_rax)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    call	asmx_streq
    beqz	a0, .LBB8_12
# %bb.3:                                # %next.630
    lbu	a0, 33(s3)
    lbu	a2, 32(s3)
    lbu	a3, 37(s3)
    lbu	a4, 38(s3)
    lbu	a5, 39(s3)
    lbu	a6, 36(s3)
    lbu	a7, 34(s3)
    lbu	t0, 35(s3)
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
    lbu	a2, 0(a0)
    li	a3, 41
    li	a0, -1
    bne	a2, a3, .LBB8_13
# %bb.4:                                # %next.638
    lbu	a2, 9(s3)
    lbu	a3, 8(s3)
    lbu	a4, 13(s3)
    lbu	a5, 14(s3)
    lbu	a6, 15(s3)
    lbu	a7, 12(s3)
    lbu	t0, 10(s3)
    lbu	a1, 11(s3)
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
    or	s4, a3, a1
    lbu	a1, 0(s4)
    li	a2, 42
    bne	a1, a2, .LBB8_13
# %bb.5:                                # %next.646
    addi	s4, s4, 1
    li	a1, 64
    mv	s3, s4
    lbu	a2, 0(s4)
    beqz	a2, .LBB8_13
.LBB8_6:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    beq	a2, a1, .LBB8_8
# %bb.7:                                # %next.657
                                        #   in Loop: Header=BB8_6 Depth=1
    addi	s3, s3, 1
    lbu	a2, 0(s3)
    bnez	a2, .LBB8_6
    j	.LBB8_13
.LBB8_8:                                # %bb.relocation
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(descriptor_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB8_10
# %bb.9:                                # %next.667
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(descriptor_lower_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB8_12
.LBB8_10:                               # %bb.descriptor
    sb	zero, 0(s3)
    mv	a0, s4
    mv	a1, s0
    call	asmx_streq
    mv	a1, a0
    li	a0, 64
    sb	a0, 0(s3)
    li	a0, -1
    beqz	a1, .LBB8_13
# %bb.11:                               # %next.686
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(descriptor_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
    mv	a0, s2
    mv	a2, s1
    mv	a3, s0
    call	asmx_render
    mv	a0, s5
    call	asmx_clear_x86_tls
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(ld_rax)
    ld	a0, %pcrel_lo(.Lpcrel_hi18)(a0)
    li	a1, 56
    call	asmx_x86_register
    sb	zero, 44(s5)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 196(s5)
    sb	a5, 197(s5)
    sb	a6, 198(s5)
    sb	a7, 199(s5)
    sb	a0, 192(s5)
    sb	a1, 193(s5)
    sb	a2, 194(s5)
    sb	a3, 195(s5)
    sb	zero, 45(s5)
    sb	zero, 46(s5)
    sb	zero, 47(s5)
    sb	zero, 40(s5)
    sb	zero, 41(s5)
    sb	zero, 42(s5)
    sb	zero, 43(s5)
    li	a0, 1
    j	.LBB8_13
.LBB8_12:
    li	a0, -1
.LBB8_13:                               # %common.ret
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
.Lfunc_end8:
    .size	x86_resolve_tls_descriptor, .Lfunc_end8-x86_resolve_tls_descriptor
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_tls_dynamic      # -- Begin function asmx_lower_x86_tls_dynamic
    .p2align	1
    .type	asmx_lower_x86_tls_dynamic,@function
asmx_lower_x86_tls_dynamic:             # @asmx_lower_x86_tls_dynamic
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -112
    .cfi_def_cfa_offset 112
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
    mv	s0, a4
    mv	s5, a3
    mv	s2, a2
    mv	s3, a1
    mv	s1, a0
    lbu	a0, 177(a4)
    lbu	a1, 176(a4)
    lbu	a2, 178(a4)
    lbu	a3, 179(a4)
    slli	a0, a0, 8
    lbu	a4, 181(a4)
    lbu	a5, 182(s0)
    lbu	a6, 183(s0)
    lbu	a7, 180(s0)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    lbu	a1, 184(s0)
    lbu	a3, 185(s0)
    lbu	t0, 186(s0)
    lbu	t1, 187(s0)
    or	a4, a4, a7
    or	a5, a6, a5
    or	a0, a0, a2
    or	a4, a4, a5
    slli	a4, a4, 32
    slli	a3, a3, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	a2, 188(s0)
    lbu	a5, 189(s0)
    lbu	a6, 190(s0)
    lbu	a7, 191(s0)
    or	a1, a1, a3
    or	a3, t1, t0
    or	s4, a4, a0
    or	a1, a1, a3
    slli	a5, a5, 8
    lbu	a0, 1(s2)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a2, a2, a5
    or	a3, a7, a6
    lbu	a4, 0(s2)
    lbu	a5, 2(s2)
    lbu	a6, 3(s2)
    slli	a0, a0, 8
    lbu	a7, 4(s2)
    lbu	t0, 5(s2)
    lbu	t1, 6(s2)
    lbu	t2, 7(s2)
    or	a2, a2, a3
    or	a0, a0, a4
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
    or	a0, a0, a3
    slli	a4, a4, 32
    or	s7, a2, a1
    or	s6, a4, a0
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(gd_data16)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB9_2
# %bb.1:                                # %bb.data_prefix
    snez	a0, s4
    addi	a0, a0, 1
    addi	s5, s5, -1
    sltu	a0, s7, a0
    j	.LBB9_4
.LBB9_2:                                # %next.729
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(gd_rex64)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB9_11
# %bb.3:                                # %bb.rex_prefix
    snez	a0, s4
    sltiu	a1, s7, 3
    addi	s5, s5, -1
    and	a0, a0, a1
.LBB9_4:                                # %bb.rex_prefix
    seqz	a1, s5
    and	a0, a0, a1
    beqz	a0, .LBB9_6
# %bb.5:                                # %next.916
    lbu	a0, 209(s0)
    lbu	a1, 208(s0)
    lbu	a2, 213(s0)
    lbu	a3, 214(s0)
    lbu	a4, 215(s0)
    lbu	a5, 212(s0)
    lbu	a6, 210(s0)
    lbu	a7, 211(s0)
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
    li	a1, 2
    bne	a0, a1, .LBB9_7
.LBB9_6:                                # %bb.invalid
    li	a0, -1
    j	.LBB9_10
.LBB9_7:                                # %next.922
    addi	s7, s7, 1
    srli	a0, s7, 8
    srli	a1, s7, 16
    srli	a2, s7, 24
    srli	a3, s7, 32
    srli	a4, s7, 40
    srli	a5, s7, 48
    srli	a6, s7, 56
    sb	a3, 188(s0)
    sb	a4, 189(s0)
    sb	a5, 190(s0)
    sb	a6, 191(s0)
    sb	s7, 184(s0)
    sb	a0, 185(s0)
    sb	a1, 186(s0)
    sb	a2, 187(s0)
.LBB9_8:                                # %common.ret
    sb	zero, 0(s1)
.LBB9_9:                                # %common.ret
    li	a0, 1
.LBB9_10:                               # %common.ret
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
    addi	sp, sp, 112
    .cfi_def_cfa_offset 0
    ret
.LBB9_11:                               # %next.737
    .cfi_restore_state
    .cfi_remember_state
    beqz	s4, .LBB9_18
# %bb.12:                               # %bb.resolver
.Lpcrel_hi31:
    auipc	a0, %got_pcrel_hi(gd_callq)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a0)
    mv	a0, s6
    call	asmx_streq
    bnez	a0, .LBB9_14
# %bb.13:                               # %next.938
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(gd_call)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a0)
    mv	a0, s6
    call	asmx_streq
    beqz	a0, .LBB9_6
.LBB9_14:                               # %bb.resolver_target
    lbu	a0, 24(s0)
    andi	a0, a0, 15
    li	a1, 8
    bne	a0, a1, .LBB9_6
# %bb.15:                               # %next.954
    lbu	a0, 49(s0)
    bnez	a0, .LBB9_6
# %bb.16:                               # %next.958
    lbu	a0, 209(s0)
    lbu	a1, 208(s0)
    lbu	a2, 213(s0)
    lbu	a3, 214(s0)
    lbu	a4, 215(s0)
    lbu	a5, 212(s0)
    lbu	a6, 210(s0)
    lbu	a7, 211(s0)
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
    li	a1, 2
    bne	a0, a1, .LBB9_33
# %bb.17:                               # %bb.descriptor_resolver
    mv	a0, s1
    mv	a1, s3
    mv	a2, s2
    mv	a3, s5
    mv	a4, s0
    mv	a5, s4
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
    addi	sp, sp, 112
    .cfi_def_cfa_offset 0
    tail	x86_resolve_tls_descriptor
.LBB9_18:                               # %next.739
    .cfi_restore_state
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(gd_lea)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a0)
    mv	a0, s6
    call	asmx_streq
    addi	s5, s5, -7
    snez	a0, a0
    seqz	a1, s5
    and	a0, a0, a1
    beqz	a0, .LBB9_22
# %bb.19:                               # %next.751
    lbu	a0, 9(s2)
    lbu	a1, 8(s2)
    lbu	a2, 13(s2)
    lbu	a3, 14(s2)
    lbu	a4, 15(s2)
    lbu	a5, 12(s2)
    lbu	a6, 10(s2)
    lbu	a7, 11(s2)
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
    or	s4, a2, a0
    li	a0, 64
    mv	s3, s4
    lbu	a1, 0(s4)
    beqz	a1, .LBB9_22
.LBB9_20:                               # %bb.relocation
                                        # =>This Inner Loop Header: Depth=1
    beq	a1, a0, .LBB9_24
# %bb.21:                               # %next.762
                                        #   in Loop: Header=BB9_20 Depth=1
    addi	s3, s3, 1
    lbu	a1, 0(s3)
    bnez	a1, .LBB9_20
.LBB9_22:                               # %bb.outside
    bnez	s7, .LBB9_6
# %bb.23:
    li	a0, 0
    j	.LBB9_10
.LBB9_24:                               # %bb.model
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(gd_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB9_26
# %bb.25:                               # %next.772
.Lpcrel_hi23:
    auipc	a0, %got_pcrel_hi(gd_lower_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB9_43
.LBB9_26:
    li	s5, 0
.LBB9_27:                               # %bb.validate
    lbu	a0, 17(s2)
    lbu	a1, 16(s2)
    lbu	a2, 21(s2)
    lbu	a3, 22(s2)
    lbu	a4, 23(s2)
    lbu	a5, 20(s2)
    lbu	a6, 18(s2)
    lbu	a7, 19(s2)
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
    li	a1, 40
    bne	a0, a1, .LBB9_6
# %bb.28:                               # %next.822
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(gd_rip)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    call	asmx_streq
    beqz	a0, .LBB9_6
# %bb.29:                               # %next.832
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    li	a1, 41
    bne	a0, a1, .LBB9_6
# %bb.30:                               # %next.840
    lbu	a0, 41(s2)
    lbu	a1, 40(s2)
    lbu	a2, 45(s2)
    lbu	a3, 46(s2)
    lbu	a4, 47(s2)
    lbu	a5, 44(s2)
    lbu	a6, 42(s2)
    lbu	a7, 43(s2)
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
    bne	a0, a1, .LBB9_6
# %bb.31:                               # %next.848
    lbu	a0, 49(s2)
    lbu	a1, 48(s2)
    lbu	a2, 50(s2)
    lbu	a3, 51(s2)
    slli	a0, a0, 8
    lbu	a4, 53(s2)
    lbu	a5, 54(s2)
    lbu	a6, 55(s2)
    lbu	a7, 52(s2)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    li	a2, 2
    or	a0, a0, a1
    beq	s5, a2, .LBB9_50
# %bb.32:                               # %next.848
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(gd_rdi)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a1)
    j	.LBB9_51
.LBB9_33:                               # %next.964
    lbu	a0, 9(s2)
    lbu	a2, 8(s2)
    lbu	a3, 13(s2)
    lbu	a4, 14(s2)
    lbu	a5, 15(s2)
    lbu	a6, 12(s2)
    lbu	a7, 10(s2)
    lbu	t0, 11(s2)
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
    beq	s5, a1, .LBB9_39
# %bb.34:                               # %next.964
    li	a1, 5
    bne	s5, a1, .LBB9_6
# %bb.35:                               # %next.974
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(gd_got)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    call	asmx_streq
    beqz	a0, .LBB9_6
# %bb.36:                               # %next.982
    lbu	a0, 17(s2)
    lbu	a1, 16(s2)
    lbu	a2, 21(s2)
    lbu	a3, 22(s2)
    lbu	a4, 23(s2)
    lbu	a5, 20(s2)
    lbu	a6, 18(s2)
    lbu	a7, 19(s2)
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
    li	a1, 40
    bne	a0, a1, .LBB9_6
# %bb.37:                               # %next.990
    lbu	a0, 25(s2)
    lbu	a1, 24(s2)
    lbu	a2, 29(s2)
    lbu	a3, 30(s2)
    lbu	a4, 31(s2)
    lbu	a5, 28(s2)
    lbu	a6, 26(s2)
    lbu	a7, 27(s2)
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
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(gd_rip)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a1)
    call	asmx_streq
    beqz	a0, .LBB9_6
# %bb.38:                               # %next.1000
    lbu	a0, 33(s2)
    lbu	a1, 32(s2)
    lbu	a2, 37(s2)
    lbu	a3, 38(s2)
    lbu	a4, 39(s2)
    lbu	a5, 36(s2)
    lbu	a6, 34(s2)
    lbu	a7, 35(s2)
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
    li	a1, 41
    bne	a0, a1, .LBB9_6
    j	.LBB9_41
.LBB9_39:                               # %bb.classic
    call	asmx_native_call_symbol
    beqz	a0, .LBB9_6
# %bb.40:                               # %next.1013
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(gd_resolver)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
    call	asmx_streq
    beqz	a0, .LBB9_6
.LBB9_41:                               # %bb.lower
    lbu	s2, 210(s0)
    lbu	s5, 211(s0)
    lbu	s8, 214(s0)
    lbu	s10, 212(s0)
    lbu	s9, 215(s0)
    lbu	s11, 213(s0)
    lbu	s6, 208(s0)
    lbu	s7, 209(s0)
    slli	a0, s2, 16
    slli	a1, s5, 24
    slli	a2, s8, 16
    or	a0, a0, a1
    slli	a1, s9, 24
    slli	a3, s11, 8
    or	a1, a1, a2
    slli	a2, s7, 8
    or	a3, a3, s10
    or	a2, a2, s6
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    beqz	a0, .LBB9_48
# %bb.42:                               # %bb.lower
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(ld_module)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a0)
    j	.LBB9_49
.LBB9_43:                               # %next.780
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(ld_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    mv	a0, s3
    call	asmx_streq
    li	s5, 1
    bnez	a0, .LBB9_47
# %bb.44:                               # %next.788
.Lpcrel_hi25:
    auipc	a0, %got_pcrel_hi(ld_lower_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a0)
    mv	a0, s3
    call	asmx_streq
    bnez	a0, .LBB9_47
# %bb.45:                               # %next.796
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(descriptor_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a0)
    mv	a0, s3
    call	asmx_streq
    li	s5, 2
    bnez	a0, .LBB9_47
# %bb.46:                               # %next.804
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(descriptor_lower_relocation)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
    mv	a0, s3
    call	asmx_streq
    beqz	a0, .LBB9_22
.LBB9_47:                               # %bb.unprefixed
    bnez	s7, .LBB9_6
    j	.LBB9_27
.LBB9_48:
.Lpcrel_hi36:
    auipc	a0, %got_pcrel_hi(gd_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a0)
.LBB9_49:                               # %bb.lower
    mv	a0, s1
    mv	a2, s3
    mv	a3, s4
    call	asmx_render
    mv	a1, s3
    call	asmx_emit_x86_call_clobbers
    mv	a0, s0
    call	asmx_clear_x86_tls
    sb	s10, 204(s0)
    sb	s11, 205(s0)
    sb	s8, 206(s0)
    sb	s9, 207(s0)
    sb	s6, 200(s0)
    sb	s7, 201(s0)
    sb	s2, 202(s0)
    sb	s5, 203(s0)
    sb	zero, 44(s0)
    sb	zero, 45(s0)
    sb	zero, 46(s0)
    sb	zero, 47(s0)
    sb	zero, 40(s0)
    sb	zero, 41(s0)
    sb	zero, 42(s0)
    sb	zero, 43(s0)
    j	.LBB9_9
.LBB9_50:
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(ld_rax)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
.LBB9_51:                               # %next.848
    call	asmx_streq
    beqz	a0, .LBB9_6
# %bb.52:                               # %next.865
    li	a0, 1
    sb	zero, 0(s3)
    bne	s5, a0, .LBB9_54
# %bb.53:                               # %bb.local_symbol
    mv	a0, s4
    mv	a1, s0
    call	x86_tls_local_name
    j	.LBB9_55
.LBB9_54:                               # %next.871
    mv	a0, s4
    call	asmx_is_data_name
.LBB9_55:                               # %bb.descriptor
    beqz	a0, .LBB9_6
# %bb.56:                               # %next.881
    mv	a0, s4
    call	strdup
    li	a1, 64
    sb	a1, 0(s3)
    beqz	a0, .LBB9_6
# %bb.57:                               # %next.888
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 180(s0)
    sb	a5, 181(s0)
    sb	a6, 182(s0)
    sb	a7, 183(s0)
    sb	a0, 176(s0)
    sb	a1, 177(s0)
    sb	a2, 178(s0)
    sb	a3, 179(s0)
    sb	zero, 188(s0)
    sb	zero, 189(s0)
    sb	zero, 190(s0)
    sb	zero, 191(s0)
    sb	zero, 184(s0)
    sb	zero, 185(s0)
    sb	zero, 186(s0)
    sb	zero, 187(s0)
    sb	zero, 212(s0)
    sb	zero, 213(s0)
    sb	zero, 214(s0)
    sb	zero, 215(s0)
    sb	s5, 208(s0)
    sb	zero, 209(s0)
    sb	zero, 210(s0)
    sb	zero, 211(s0)
    j	.LBB9_8
.Lfunc_end9:
    .size	asmx_lower_x86_tls_dynamic, .Lfunc_end9-asmx_lower_x86_tls_dynamic
    .cfi_endproc
                                        # -- End function
    .type	gd_lea,@object                  # @gd_lea
    .section	.rodata,"a",@progbits
    .globl	gd_lea
gd_lea:
    .asciz	"leaq"
    .size	gd_lea, 5

    .type	gd_data16,@object               # @gd_data16
    .globl	gd_data16
gd_data16:
    .asciz	"data16"
    .size	gd_data16, 7

    .type	gd_rex64,@object                # @gd_rex64
    .globl	gd_rex64
gd_rex64:
    .asciz	"rex64"
    .size	gd_rex64, 6

    .type	gd_relocation,@object           # @gd_relocation
    .globl	gd_relocation
gd_relocation:
    .asciz	"@TLSGD"
    .size	gd_relocation, 7

    .type	gd_lower_relocation,@object     # @gd_lower_relocation
    .globl	gd_lower_relocation
gd_lower_relocation:
    .asciz	"@tlsgd"
    .size	gd_lower_relocation, 7

    .type	ld_relocation,@object           # @ld_relocation
    .globl	ld_relocation
ld_relocation:
    .asciz	"@TLSLD"
    .size	ld_relocation, 7

    .type	ld_lower_relocation,@object     # @ld_lower_relocation
    .globl	ld_lower_relocation
ld_lower_relocation:
    .asciz	"@tlsld"
    .size	ld_lower_relocation, 7

    .type	ld_rax,@object                  # @ld_rax
    .globl	ld_rax
ld_rax:
    .asciz	"%rax"
    .size	ld_rax, 5

    .type	ld_module,@object               # @ld_module
    .globl	ld_module
ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"
    .size	ld_module, 65

    .type	gd_rip,@object                  # @gd_rip
    .globl	gd_rip
gd_rip:
    .asciz	"%rip"
    .size	gd_rip, 5

    .type	gd_rdi,@object                  # @gd_rdi
    .globl	gd_rdi
gd_rdi:
    .asciz	"%rdi"
    .size	gd_rdi, 5

    .type	gd_call,@object                 # @gd_call
    .globl	gd_call
gd_call:
    .asciz	"call"
    .size	gd_call, 5

    .type	gd_callq,@object                # @gd_callq
    .globl	gd_callq
gd_callq:
    .asciz	"callq"
    .size	gd_callq, 6

    .type	gd_resolver,@object             # @gd_resolver
    .globl	gd_resolver
gd_resolver:
    .asciz	"__tls_get_addr"
    .size	gd_resolver, 15

    .type	gd_got,@object                  # @gd_got
    .globl	gd_got
gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"
    .size	gd_got, 25

    .type	gd_load,@object                 # @gd_load
    .globl	gd_load
gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"
    .size	gd_load, 28

    .type	descriptor_relocation,@object   # @descriptor_relocation
    .globl	descriptor_relocation
descriptor_relocation:
    .asciz	"@TLSDESC"
    .size	descriptor_relocation, 9

    .type	descriptor_lower_relocation,@object # @descriptor_lower_relocation
    .globl	descriptor_lower_relocation
descriptor_lower_relocation:
    .asciz	"@tlsdesc"
    .size	descriptor_lower_relocation, 9

    .type	descriptor_call,@object         # @descriptor_call
    .globl	descriptor_call
descriptor_call:
    .asciz	"@TLSCALL"
    .size	descriptor_call, 9

    .type	descriptor_lower_call,@object   # @descriptor_lower_call
    .globl	descriptor_lower_call
descriptor_lower_call:
    .asciz	"@tlscall"
    .size	descriptor_lower_call, 9

    .type	descriptor_load,@object         # @descriptor_load
    .globl	descriptor_load
descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"
    .size	descriptor_load, 66

    .type	ie_mov,@object                  # @ie_mov
    .globl	ie_mov
ie_mov:
    .asciz	"movq"
    .size	ie_mov, 5

    .type	ie_add,@object                  # @ie_add
    .globl	ie_add
ie_add:
    .asciz	"addq"
    .size	ie_add, 5

    .type	ie_zero,@object                 # @ie_zero
    .globl	ie_zero
ie_zero:
    .asciz	"0"
    .size	ie_zero, 2

    .type	ie_fs,@object                   # @ie_fs
    .globl	ie_fs
ie_fs:
    .asciz	"%fs"
    .size	ie_fs, 4

    .type	ie_rsp,@object                  # @ie_rsp
    .globl	ie_rsp
ie_rsp:
    .asciz	"rsp"
    .size	ie_rsp, 4

    .type	ie_initial,@object              # @ie_initial
    .globl	ie_initial
ie_initial:
    .asciz	"__asmx_x86_initial_tls"
    .size	ie_initial, 23

    .type	ie_kill,@object                 # @ie_kill
    .globl	ie_kill
ie_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	ie_kill, 19

    .type	ie_materialize,@object          # @ie_materialize
    .globl	ie_materialize
ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"
    .size	ie_materialize, 36

    .section	".note.GNU-stack","",@progbits
