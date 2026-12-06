    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_configure_vectors          # -- Begin function asmx_configure_vectors
    .p2align	1
    .type	asmx_configure_vectors,@function
asmx_configure_vectors:                 # @asmx_configure_vectors
    .cfi_startproc
# %bb.0:                                # %entry
    lbu	a4, 0(a1)
    beqz	a4, .LBB0_11
# %bb.1:                                # %next.6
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
    mv	a3, a0
    lbu	a0, 9(a0)
    lbu	a4, 8(a3)
    lbu	a5, 13(a3)
    lbu	a6, 14(a3)
    lbu	a7, 15(a3)
    lbu	t0, 12(a3)
    lbu	t1, 10(a3)
    lbu	t2, 11(a3)
    slli	a0, a0, 8
    or	a0, a0, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a0, a6, a0
    slli	a4, a4, 32
    or	s0, a4, a0
    li	a0, 1
    beqz	s0, .LBB0_25
# %bb.2:                                # %next.14
    mv	s2, a2
    lbu	s3, 1(a1)
    lbu	s5, 24(a3)
    lbu	s11, 25(a3)
    lbu	s9, 26(a3)
    lbu	s10, 27(a3)
    lbu	s4, 28(a3)
    lbu	s8, 29(a3)
    lbu	s6, 30(a3)
    mv	s1, a3
    lbu	s7, 31(a3)
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(transfer_linux)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s0
    call	strstr
    beqz	a0, .LBB0_14
# %bb.3:                                # %next.22
    slli	s11, s11, 8
    slli	s9, s9, 16
    slli	s10, s10, 24
    or	a0, s11, s5
    slli	s8, s8, 8
    slli	s6, s6, 16
    slli	s7, s7, 24
    or	a1, s8, s4
    or	a2, s7, s6
    or	a3, s10, s9
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s4, a1, a0
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(transfer_x64)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    li	a2, 7
    mv	a0, s0
    call	strncmp
    beqz	a0, .LBB0_12
# %bb.4:                                # %next.31
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(transfer_arm)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    li	a2, 8
    mv	a0, s0
    call	strncmp
    beqz	a0, .LBB0_16
# %bb.5:                                # %next.40
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(transfer_riscv)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    li	a2, 8
    mv	a0, s0
    call	strncmp
    beqz	a0, .LBB0_15
# %bb.6:                                # %next.49
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(transfer_loong)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    li	a2, 12
    mv	a0, s0
    call	strncmp
    beqz	a0, .LBB0_15
# %bb.7:                                # %next.58
    lbu	a0, 104(s1)
    li	a1, 1
    beq	a0, a1, .LBB0_18
# %bb.8:                                # %next.58
    li	a1, 2
    bne	a0, a1, .LBB0_20
# %bb.9:                                # %bb.n64
    zext.b	a0, s3
    bnez	a0, .LBB0_14
# %bb.10:                               # %next.113
    lbu	a1, 6(s0)
    addi	a1, a1, -45
    seqz	a1, a1
    li	a2, 3
    sb	a2, 0(s2)
    sb	a1, 1(s2)
    j	.LBB0_25
.LBB0_11:
    li	a0, 0
    ret
.LBB0_12:                               # %bb.x64
    .cfi_restore_state
    .cfi_remember_state
    zext.b	a0, s3
    beqz	a0, .LBB0_25
# %bb.13:                               # %next.130
    beqz	s4, .LBB0_17
.LBB0_14:
    li	a0, 1
    j	.LBB0_25
.LBB0_15:                               # %bb.integer
    li	a0, 0
    li	a1, 1
    li	a2, 32
    sb	a1, 0(s2)
    sb	a2, 3(s2)
    j	.LBB0_25
.LBB0_16:                               # %bb.arm
    li	a1, 16
    sb	a1, 3(s2)
    j	.LBB0_25
.LBB0_17:                               # %next.132
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(transfer_avx_cpu)
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    j	.LBB0_22
.LBB0_18:                               # %bb.powerpc
    li	a0, 32
    sb	a0, 3(s2)
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(transfer_power_le)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    li	a2, 12
    mv	a0, s0
    call	strncmp
    snez	a0, a0
    slli	a0, a0, 1
    sb	a0, 0(s2)
    beqz	s4, .LBB0_26
# %bb.19:
    li	a0, 0
    j	.LBB0_25
.LBB0_20:                               # %next.68
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(transfer_s390)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    li	a2, 6
    mv	a0, s0
    call	strncmp
    or	a0, a0, s4
    bnez	a0, .LBB0_14
# %bb.21:                               # %next.79
    li	a0, 2
    li	a1, 8
    sb	a0, 0(s2)
    sb	a1, 3(s2)
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(transfer_s390_cpu)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
.LBB0_22:                               # %bb.architecture
    li	a1, 0
.LBB0_23:                               # %bb.architecture
    call	asmx_host_arch_flag
    mv	a1, a0
    li	a0, 1
    beqz	a1, .LBB0_25
# %bb.24:                               # %next.139
    li	a0, 0
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 92(s1)
    sb	a6, 93(s1)
    sb	a7, 94(s1)
    sb	t0, 95(s1)
    sb	a1, 88(s1)
    sb	a2, 89(s1)
    sb	a3, 90(s1)
    sb	a4, 91(s1)
.LBB0_25:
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
.LBB0_26:                               # %next.106
    .cfi_restore_state
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(transfer_power_cpu)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    li	a1, 1
    j	.LBB0_23
.Lfunc_end0:
    .size	asmx_configure_vectors, .Lfunc_end0-asmx_configure_vectors
    .cfi_endproc
                                        # -- End function
    .globl	vector_transfer_type            # -- Begin function vector_transfer_type
    .p2align	1
    .type	vector_transfer_type,@function
vector_transfer_type:                   # @vector_transfer_type
    .cfi_startproc
# %bb.0:                                # %entry
    addi	a1, a1, -1
    seqz	a1, a1
    sltiu	a2, a0, 13
    and	a1, a1, a2
    bnez	a1, .LBB1_2
# %bb.1:                                # %bb.native
    tail	asmx_llvm_type
.LBB1_2:                                # %common.ret
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(transfer_i128)
    ld	a0, %pcrel_lo(.Lpcrel_hi10)(a0)
    ret
.Lfunc_end1:
    .size	vector_transfer_type, .Lfunc_end1-vector_transfer_type
    .cfi_endproc
                                        # -- End function
    .globl	vector_reverse_indices          # -- Begin function vector_reverse_indices
    .p2align	1
    .type	vector_reverse_indices,@function
vector_reverse_indices:                 # @vector_reverse_indices
# %bb.0:                                # %entry
    li	a1, 11
    addi	a0, a0, -7
    bltu	a1, a0, .LBB2_7
# %bb.1:                                # %entry
.Lpcrel_hi12:
    auipc	a1, %pcrel_hi(.LJTI2_0)
    slli	a0, a0, 2
    addi	a1, a1, %pcrel_lo(.Lpcrel_hi12)
    add	a0, a0, a1
    lw	a2, 0(a0)
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(transfer_reverse2)
    ld	a0, %pcrel_lo(.Lpcrel_hi11)(a0)
    add	a1, a1, a2
    jr	a1
.LBB2_2:                                # %bb.lanes4
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(transfer_reverse4)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    ret
.LBB2_3:                                # %bb.lanes8
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(transfer_reverse8)
    ld	a0, %pcrel_lo(.Lpcrel_hi14)(a0)
    ret
.LBB2_4:                                # %bb.lanes16
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(transfer_reverse16)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    ret
.LBB2_5:                                # %bb.lanes32
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(transfer_reverse32)
    ld	a0, %pcrel_lo(.Lpcrel_hi16)(a0)
.LBB2_6:                                # %common.ret
    ret
.LBB2_7:                                # %bb.invalid
    li	a0, 0
    ret
.Lfunc_end2:
    .size	vector_reverse_indices, .Lfunc_end2-vector_reverse_indices
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .word	.LBB2_4-.LJTI2_0
    .word	.LBB2_3-.LJTI2_0
    .word	.LBB2_2-.LJTI2_0
    .word	.LBB2_6-.LJTI2_0
    .word	.LBB2_2-.LJTI2_0
    .word	.LBB2_6-.LJTI2_0
    .word	.LBB2_5-.LJTI2_0
    .word	.LBB2_4-.LJTI2_0
    .word	.LBB2_3-.LJTI2_0
    .word	.LBB2_2-.LJTI2_0
    .word	.LBB2_3-.LJTI2_0
    .word	.LBB2_2-.LJTI2_0
                                        # -- End function
    .text
    .globl	vector_transfer_width           # -- Begin function vector_transfer_width
    .p2align	1
    .type	vector_transfer_width,@function
vector_transfer_width:                  # @vector_transfer_width
# %bb.0:                                # %entry
    li	a1, 12
    bltu	a1, a0, .LBB3_2
# %bb.1:                                # %entry
    li	a0, 128
    ret
.LBB3_2:
    li	a0, 256
    ret
.Lfunc_end3:
    .size	vector_transfer_width, .Lfunc_end3-vector_transfer_width
                                        # -- End function
    .globl	asmx_receive_vector             # -- Begin function asmx_receive_vector
    .p2align	1
    .type	asmx_receive_vector,@function
asmx_receive_vector:                    # @asmx_receive_vector
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -272
    .cfi_def_cfa_offset 272
    sd	ra, 264(sp)                     # 8-byte Folded Spill
    sd	s0, 256(sp)                     # 8-byte Folded Spill
    sd	s1, 248(sp)                     # 8-byte Folded Spill
    sd	s2, 240(sp)                     # 8-byte Folded Spill
    sd	s3, 232(sp)                     # 8-byte Folded Spill
    sd	s4, 224(sp)                     # 8-byte Folded Spill
    sd	s5, 216(sp)                     # 8-byte Folded Spill
    sd	s6, 208(sp)                     # 8-byte Folded Spill
    sd	s7, 200(sp)                     # 8-byte Folded Spill
    sd	s8, 192(sp)                     # 8-byte Folded Spill
    sd	s9, 184(sp)                     # 8-byte Folded Spill
    sd	s10, 176(sp)                    # 8-byte Folded Spill
    sd	s11, 168(sp)                    # 8-byte Folded Spill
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
    mv	s3, a7
    mv	s4, a5
    mv	s6, a1
    lbu	s5, 0(a6)
    ld	t0, 272(sp)
    li	a1, 3
    mv	s10, a0
    bne	s5, a1, .LBB4_2
# %bb.1:                                # %bb.n64_receive
    mv	a0, s10
    mv	a1, s6
    mv	a5, s4
    mv	a7, s3
    sd	t0, 0(sp)
    call	asmx_receive_n64_vector
    j	.LBB4_31
.LBB4_2:                                # %next.202
    mv	s2, a3
    mv	s0, a6
    mv	s1, a2
    mv	a0, s6
    call	asmx_is_identifier
    li	a1, 1
    beqz	a0, .LBB4_30
# %bb.3:                                # %next.207
    addi	a0, s5, -1
    seqz	a0, a0
    sltiu	a1, s10, 13
    and	a0, a0, a1
    sd	s6, 128(sp)                     # 8-byte Folded Spill
    bnez	a0, .LBB4_5
# %bb.4:                                # %bb.native.i
    mv	a0, s10
    call	asmx_llvm_type
    mv	s8, a0
    j	.LBB4_6
.LBB4_5:
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(transfer_i128)
    ld	s8, %pcrel_lo(.Lpcrel_hi17)(a0)
.LBB4_6:                                # %vector_transfer_type.exit
    mv	a1, s1
    mv	a0, s0
    mv	t2, s2
    lui	s6, 2
    li	a2, 12
    addi	s11, s6, 8
    bltu	a2, s10, .LBB4_8
# %bb.7:                                # %vector_transfer_type.exit
    li	s0, 128
    j	.LBB4_9
.LBB4_8:
    li	s0, 256
.LBB4_9:                                # %vector_transfer_type.exit
    lbu	a2, 9(s4)
    lbu	a3, 10(s4)
    lbu	a4, 8(s4)
    lbu	a5, 11(s4)
    lbu	a6, 12(s4)
    lbu	a7, 13(s4)
    lbu	t0, 14(s4)
    lbu	t1, 15(s4)
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a5, a5, 24
    or	a2, a2, a4
    or	a3, a3, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a4, a7, a6
    or	a5, t1, t0
    or	s1, a3, a2
    or	a4, a4, a5
    slli	s2, a4, 32
    lui	a2, 3
    add	s6, s6, s3
    addi	s9, a2, 32
    add	s7, s3, s11
    add	s9, s9, s3
    srli	a3, t2, 8
    srli	a4, t2, 16
    srli	a5, t2, 24
    srli	a2, t2, 32
    srli	a6, t2, 40
    srli	a7, t2, 48
    srli	t0, t2, 56
    sd	a2, 88(sp)                      # 8-byte Folded Spill
    sb	a2, 4(s6)
    sd	a6, 80(sp)                      # 8-byte Folded Spill
    sb	a6, 5(s6)
    sd	a7, 72(sp)                      # 8-byte Folded Spill
    sb	a7, 6(s6)
    sd	t0, 64(sp)                      # 8-byte Folded Spill
    sb	t0, 7(s6)
    li	a2, 13
    sd	t2, 120(sp)                     # 8-byte Folded Spill
    sb	t2, 0(s6)
    sd	a3, 112(sp)                     # 8-byte Folded Spill
    sb	a3, 1(s6)
    sd	a4, 104(sp)                     # 8-byte Folded Spill
    sb	a4, 2(s6)
    sd	a5, 96(sp)                      # 8-byte Folded Spill
    sb	a5, 3(s6)
    sd	s3, 144(sp)                     # 8-byte Folded Spill
    bltu	s10, a2, .LBB4_12
# %bb.10:                               # %next.231
    lbu	a0, 3(a0)
    beqz	a0, .LBB4_12
# %bb.11:                               # %next.235
    srli	a2, s8, 8
    srli	a3, s8, 16
    srli	a4, s8, 24
    srli	a5, s8, 32
    srli	a6, s8, 40
    srli	a7, s8, 48
    srli	t0, s8, 56
    srli	t1, a1, 8
    srli	t2, a1, 16
    srli	t3, a1, 24
    srli	t4, a1, 32
    srli	t5, a1, 40
    srli	t6, a1, 48
    mv	ra, s0
    srli	s0, a1, 56
    sb	a5, 4(s7)
    sb	a6, 5(s7)
    sb	a7, 6(s7)
    sb	t0, 7(s7)
    sb	s8, 0(s7)
    sb	a2, 1(s7)
    sb	a3, 2(s7)
    sb	a4, 3(s7)
    sb	t4, 12(s7)
    sb	t5, 13(s7)
    sb	t6, 14(s7)
    sb	s0, 15(s7)
    mv	s0, ra
    sb	a1, 8(s7)
    sb	t1, 9(s7)
    sb	t2, 10(s7)
    sb	t3, 11(s7)
    sb	zero, 20(s7)
    sb	zero, 21(s7)
    sb	zero, 22(s7)
    sb	zero, 23(s7)
    sb	a0, 16(s7)
    sb	zero, 17(s7)
    sb	zero, 18(s7)
    sb	zero, 19(s7)
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(transfer_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
    mv	a0, s3
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	s3, a0
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(transfer_loaded)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a0)
    mv	a0, s9
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	a0, s3
    ld	s3, 144(sp)                     # 8-byte Folded Reload
    mv	a1, s9
    j	.LBB4_13
.LBB4_12:
    mv	a0, s3
.LBB4_13:                               # %bb.order
    li	a2, 2
    or	a3, s2, s1
    sd	a3, 152(sp)                     # 8-byte Folded Spill
    sd	s4, 136(sp)                     # 8-byte Folded Spill
    sd	s0, 160(sp)                     # 8-byte Folded Spill
    bne	s5, a2, .LBB4_17
# %bb.14:                               # %next.267
    addi	s10, s10, -7
    li	a2, 11
    bltu	a2, s10, .LBB4_21
# %bb.15:                               # %next.267
.Lpcrel_hi21:
    auipc	a2, %pcrel_hi(.LJTI4_0)
    slli	s10, s10, 2
    addi	a3, a2, %pcrel_lo(.Lpcrel_hi21)
    add	s10, s10, a3
    lw	a4, 0(s10)
.Lpcrel_hi20:
    auipc	a2, %got_pcrel_hi(transfer_reverse2)
    ld	a2, %pcrel_lo(.Lpcrel_hi20)(a2)
    add	a3, a3, a4
    jr	a3
.LBB4_16:                               # %bb.lanes4.i
.Lpcrel_hi22:
    auipc	a2, %got_pcrel_hi(transfer_reverse4)
    ld	a2, %pcrel_lo(.Lpcrel_hi22)(a2)
    j	.LBB4_22
.LBB4_17:                               # %bb.order.bb.unpack_crit_edge
    srli	s0, s8, 8
    srli	a2, s8, 16
    srli	a3, s8, 24
    srli	a4, s8, 32
    srli	s2, s8, 40
    srli	s4, s8, 48
    srli	s1, s8, 56
    addi	s10, s7, 8
    addi	s5, s7, 16
    mv	s11, s7
    mv	s9, a1
    j	.LBB4_23
.LBB4_18:                               # %bb.lanes8.i
.Lpcrel_hi23:
    auipc	a2, %got_pcrel_hi(transfer_reverse8)
    ld	a2, %pcrel_lo(.Lpcrel_hi23)(a2)
    j	.LBB4_22
.LBB4_19:                               # %bb.lanes16.i
.Lpcrel_hi24:
    auipc	a2, %got_pcrel_hi(transfer_reverse16)
    ld	a2, %pcrel_lo(.Lpcrel_hi24)(a2)
    j	.LBB4_22
.LBB4_20:                               # %bb.lanes32.i
.Lpcrel_hi25:
    auipc	a2, %got_pcrel_hi(transfer_reverse32)
    ld	a2, %pcrel_lo(.Lpcrel_hi25)(a2)
    j	.LBB4_22
.LBB4_21:                               # %bb.invalid.i
    li	a2, 0
.LBB4_22:                               # %vector_reverse_indices.exit
    add	s11, s11, s3
    srli	a3, s8, 8
    sd	a3, 56(sp)                      # 8-byte Folded Spill
    srli	a4, s8, 16
    sd	a4, 48(sp)                      # 8-byte Folded Spill
    srli	s5, s8, 24
    srli	s0, s8, 32
    srli	s2, s8, 40
    srli	s4, s8, 48
    srli	s1, s8, 56
    sb	s0, 4(s11)
    sb	s2, 5(s11)
    sb	s4, 6(s11)
    sb	s1, 7(s11)
    sb	s8, 0(s11)
    sb	a3, 1(s11)
    sb	a4, 2(s11)
    sb	s5, 3(s11)
    srli	a3, a1, 8
    srli	a4, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a6, 12(s11)
    sb	a7, 13(s11)
    sb	t0, 14(s11)
    sb	t1, 15(s11)
    sb	a1, 8(s11)
    sb	a3, 9(s11)
    sb	a4, 10(s11)
    sb	a5, 11(s11)
    srli	a1, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 20(s11)
    sb	a6, 21(s11)
    sb	a7, 22(s11)
    sb	t0, 23(s11)
    sb	a2, 16(s11)
    sb	a1, 17(s11)
    sb	a3, 18(s11)
    sb	a4, 19(s11)
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(transfer_shuffle)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	s10, a0
.Lpcrel_hi27:
    auipc	a0, %got_pcrel_hi(transfer_shuffled)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a0)
    mv	a0, s9
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	a4, s0
    mv	a3, s5
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    ld	s0, 56(sp)                      # 8-byte Folded Reload
    mv	a0, s10
    addi	s10, s11, 8
    addi	s5, s11, 16
.LBB4_23:                               # %bb.unpack
    sb	s8, 0(s11)
    sb	s0, 1(s11)
    sb	a2, 2(s11)
    sb	a3, 3(s11)
    sb	a4, 4(s11)
    sb	s2, 5(s11)
    sb	s4, 6(s11)
    sb	s1, 7(s11)
    srli	a1, s9, 56
    srli	a2, s9, 8
    srli	a3, s9, 16
    srli	a4, s9, 24
    srli	a5, s9, 32
    srli	a6, s9, 40
    srli	a7, s9, 48
    sb	s9, 0(s10)
    sb	a2, 1(s10)
    sb	a3, 2(s10)
    sb	a4, 3(s10)
    sb	a5, 4(s10)
    sb	a6, 5(s10)
    sb	a7, 6(s10)
    sb	a1, 7(s10)
    ld	s0, 160(sp)                     # 8-byte Folded Reload
    srli	a1, s0, 8
    sb	zero, 4(s5)
    sb	zero, 5(s5)
    sb	zero, 6(s5)
    sb	zero, 7(s5)
    sb	s0, 0(s5)
    sd	a1, 56(sp)                      # 8-byte Folded Spill
    sb	a1, 1(s5)
    sb	zero, 2(s5)
    sb	zero, 3(s5)
.Lpcrel_hi28:
    auipc	a1, %got_pcrel_hi(transfer_unpack)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a1)
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	a0, s3
    ld	a1, 152(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB4_29
# %bb.24:                               # %next.325
    sd	s11, 40(sp)                     # 8-byte Folded Spill
    li	s2, 0
    li	s1, 0
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(transfer_slot)
    ld	a0, %pcrel_lo(.Lpcrel_hi29)(a0)
    sd	a0, 48(sp)                      # 8-byte Folded Spill
.Lpcrel_hi30:
    auipc	a0, %got_pcrel_hi(transfer_extract)
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(transfer_save)
    ld	a0, %pcrel_lo(.Lpcrel_hi30)(a0)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi31)(a1)
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    addi	s11, s7, 24
    srli	s0, s0, 6
    sd	s0, 8(sp)                       # 8-byte Folded Spill
    sd	s5, 16(sp)                      # 8-byte Folded Spill
.LBB4_25:                               # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    mv	s5, s10
    srli	s4, s1, 8
    srli	s0, s1, 16
    srli	s9, s1, 24
    srli	s8, s1, 32
    srli	s10, s1, 40
    srli	s7, s1, 48
    srli	s3, s1, 56
    sb	s8, 4(s6)
    sb	s10, 5(s6)
    sb	s7, 6(s6)
    sb	s3, 7(s6)
    sb	s1, 0(s6)
    sb	s4, 1(s6)
    sb	s0, 2(s6)
    sb	s9, 3(s6)
    mv	a0, s11
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    mv	a2, s6
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_render
    mv	a0, s11
    ld	a1, 136(sp)                     # 8-byte Folded Reload
    ld	a2, 272(sp)
    call	asmx_write_register
    beqz	a0, .LBB4_29
# %bb.26:                               # %next.349
                                        #   in Loop: Header=BB4_25 Depth=1
    ld	a0, 120(sp)                     # 8-byte Folded Reload
    sb	a0, 0(s6)
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    sb	a0, 1(s6)
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    sb	a0, 2(s6)
    ld	a0, 96(sp)                      # 8-byte Folded Reload
    sb	a0, 3(s6)
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    sb	a0, 4(s6)
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    sb	a0, 5(s6)
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    sb	a0, 6(s6)
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    sb	a0, 7(s6)
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    sb	s1, 0(a0)
    sb	s4, 1(a0)
    sb	s0, 2(a0)
    sb	s9, 3(a0)
    sb	s8, 4(a0)
    sb	s10, 5(a0)
    sb	s7, 6(a0)
    sb	s3, 7(a0)
    ld	a0, 160(sp)                     # 8-byte Folded Reload
    mv	s10, s5
    sb	a0, 0(s5)
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    sb	a0, 1(s5)
    sb	zero, 2(s5)
    sb	zero, 3(s5)
    sb	zero, 4(s5)
    sb	zero, 5(s5)
    sb	zero, 6(s5)
    sb	zero, 7(s5)
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    ld	s5, 16(sp)                      # 8-byte Folded Reload
    sb	a3, 4(s5)
    sb	a4, 5(s5)
    sb	a5, 6(s5)
    sb	a6, 7(s5)
    sb	s2, 0(s5)
    sb	a0, 1(s5)
    sb	a1, 2(s5)
    sb	a2, 3(s5)
    ld	s0, 144(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    mv	a2, s6
    mv	a3, s11
    call	asmx_render
    mv	a0, s0
    ld	a1, 152(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB4_29
# %bb.27:                               # %next.391
                                        #   in Loop: Header=BB4_25 Depth=1
    addi	s1, s1, 1
    addi	s2, s2, 64
    ld	a0, 8(sp)                       # 8-byte Folded Reload
    bne	a0, s1, .LBB4_25
# %bb.28:
    li	a1, 0
    j	.LBB4_30
.LBB4_29:
    li	a1, 1
.LBB4_30:                               # %common.ret
    mv	a0, a1
.LBB4_31:                               # %common.ret
    ld	ra, 264(sp)                     # 8-byte Folded Reload
    ld	s0, 256(sp)                     # 8-byte Folded Reload
    ld	s1, 248(sp)                     # 8-byte Folded Reload
    ld	s2, 240(sp)                     # 8-byte Folded Reload
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    ld	s4, 224(sp)                     # 8-byte Folded Reload
    ld	s5, 216(sp)                     # 8-byte Folded Reload
    ld	s6, 208(sp)                     # 8-byte Folded Reload
    ld	s7, 200(sp)                     # 8-byte Folded Reload
    ld	s8, 192(sp)                     # 8-byte Folded Reload
    ld	s9, 184(sp)                     # 8-byte Folded Reload
    ld	s10, 176(sp)                    # 8-byte Folded Reload
    ld	s11, 168(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 272
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	asmx_receive_vector, .Lfunc_end4-asmx_receive_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI4_0:
    .word	.LBB4_19-.LJTI4_0
    .word	.LBB4_18-.LJTI4_0
    .word	.LBB4_16-.LJTI4_0
    .word	.LBB4_22-.LJTI4_0
    .word	.LBB4_16-.LJTI4_0
    .word	.LBB4_22-.LJTI4_0
    .word	.LBB4_20-.LJTI4_0
    .word	.LBB4_19-.LJTI4_0
    .word	.LBB4_18-.LJTI4_0
    .word	.LBB4_16-.LJTI4_0
    .word	.LBB4_18-.LJTI4_0
    .word	.LBB4_16-.LJTI4_0
                                        # -- End function
    .text
    .globl	asmx_send_vector                # -- Begin function asmx_send_vector
    .p2align	1
    .type	asmx_send_vector,@function
asmx_send_vector:                       # @asmx_send_vector
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -272
    .cfi_def_cfa_offset 272
    sd	ra, 264(sp)                     # 8-byte Folded Spill
    sd	s0, 256(sp)                     # 8-byte Folded Spill
    sd	s1, 248(sp)                     # 8-byte Folded Spill
    sd	s2, 240(sp)                     # 8-byte Folded Spill
    sd	s3, 232(sp)                     # 8-byte Folded Spill
    sd	s4, 224(sp)                     # 8-byte Folded Spill
    sd	s5, 216(sp)                     # 8-byte Folded Spill
    sd	s6, 208(sp)                     # 8-byte Folded Spill
    sd	s7, 200(sp)                     # 8-byte Folded Spill
    sd	s8, 192(sp)                     # 8-byte Folded Spill
    sd	s9, 184(sp)                     # 8-byte Folded Spill
    sd	s10, 176(sp)                    # 8-byte Folded Spill
    sd	s11, 168(sp)                    # 8-byte Folded Spill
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
    mv	s5, a5
    mv	s3, a3
    mv	s6, a1
    lbu	s1, 0(a4)
    li	a1, 3
    mv	s0, a0
    bne	s1, a1, .LBB5_2
# %bb.1:                                # %bb.n64_send
    mv	a0, s0
    mv	a1, s6
    mv	a3, s3
    mv	a5, s5
    ld	ra, 264(sp)                     # 8-byte Folded Reload
    ld	s0, 256(sp)                     # 8-byte Folded Reload
    ld	s1, 248(sp)                     # 8-byte Folded Reload
    ld	s2, 240(sp)                     # 8-byte Folded Reload
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    ld	s4, 224(sp)                     # 8-byte Folded Reload
    ld	s5, 216(sp)                     # 8-byte Folded Reload
    ld	s6, 208(sp)                     # 8-byte Folded Reload
    ld	s7, 200(sp)                     # 8-byte Folded Reload
    ld	s8, 192(sp)                     # 8-byte Folded Reload
    ld	s9, 184(sp)                     # 8-byte Folded Reload
    ld	s10, 176(sp)                    # 8-byte Folded Reload
    ld	s11, 168(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 272
    .cfi_def_cfa_offset 0
    tail	asmx_send_n64_vector
.LBB5_2:                                # %next.434
    .cfi_restore_state
    mv	s4, a2
    mv	s2, a6
    mv	a0, s6
    call	asmx_is_identifier
    li	a1, 1
    beqz	a0, .LBB5_30
# %bb.3:                                # %next.439
    addi	a0, s1, -1
    seqz	a0, a0
    sltiu	a1, s0, 13
    and	a0, a0, a1
    bnez	a0, .LBB5_5
# %bb.4:                                # %bb.native.i
    mv	a0, s0
    call	asmx_llvm_type
    j	.LBB5_6
.LBB5_5:
.Lpcrel_hi32:
    auipc	a0, %got_pcrel_hi(transfer_i128)
    ld	a0, %pcrel_lo(.Lpcrel_hi32)(a0)
.LBB5_6:                                # %vector_transfer_type.exit
    sd	s4, 152(sp)                     # 8-byte Folded Spill
    li	a1, 12
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 144(sp)                     # 8-byte Folded Spill
    sd	s6, 128(sp)                     # 8-byte Folded Spill
    bltu	a1, s0, .LBB5_8
# %bb.7:                                # %vector_transfer_type.exit
    li	s1, 128
    j	.LBB5_9
.LBB5_8:
    li	s1, 256
.LBB5_9:                                # %vector_transfer_type.exit
    li	s2, 0
    li	s4, 0
    lbu	a0, 9(s3)
    lbu	a1, 8(s3)
    lbu	a2, 10(s3)
    lbu	a3, 11(s3)
    slli	a0, a0, 8
    lbu	a4, 13(s3)
    lbu	a5, 14(s3)
    lbu	a6, 15(s3)
    sd	s3, 136(sp)                     # 8-byte Folded Spill
    lbu	a7, 12(s3)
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
    lui	a2, 2
    or	a0, a0, a1
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    add	s3, s5, a2
    addi	a2, a2, 8
    lui	a0, 3
    add	s0, s5, a2
    addi	s11, a0, 32
    add	s11, s11, s5
    srli	a0, s1, 6
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    ld	a1, 152(sp)                     # 8-byte Folded Reload
    srli	a0, a1, 8
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    srli	a0, a1, 16
    sd	a0, 88(sp)                      # 8-byte Folded Spill
.Lpcrel_hi33:
    auipc	a0, %got_pcrel_hi(transfer_slot)
    srli	a2, a1, 24
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi33)(a0)
    sd	a0, 120(sp)                     # 8-byte Folded Spill
    srli	a0, a1, 32
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    srli	a0, a1, 40
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    srli	a0, a1, 48
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    srli	a1, a1, 56
    sd	a1, 48(sp)                      # 8-byte Folded Spill
    srli	a0, s1, 8
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    sd	s5, 40(sp)                      # 8-byte Folded Spill
    sd	s1, 32(sp)                      # 8-byte Folded Spill
.LBB5_10:                               # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    sd	s2, 160(sp)                     # 8-byte Folded Spill
    srli	s5, s4, 8
    srli	s8, s4, 16
    srli	s10, s4, 24
    srli	s1, s4, 32
    srli	s9, s4, 40
    srli	s7, s4, 48
    srli	s6, s4, 56
    sb	s1, 4(s3)
    sb	s9, 5(s3)
    sb	s7, 6(s3)
    sb	s6, 7(s3)
    sb	s4, 0(s3)
    sb	s5, 1(s3)
    sb	s8, 2(s3)
    sb	s10, 3(s3)
    mv	s2, s11
    addi	s11, s0, 24
    mv	a0, s11
    ld	a1, 120(sp)                     # 8-byte Folded Reload
    mv	a2, s3
    ld	a3, 128(sp)                     # 8-byte Folded Reload
    call	asmx_render
    mv	a0, s11
    mv	s11, s2
    mv	a1, s2
    ld	a2, 136(sp)                     # 8-byte Folded Reload
    ld	a3, 144(sp)                     # 8-byte Folded Reload
    call	asmx_read_operand
    bnez	a0, .LBB5_18
# %bb.11:                               # %next.481
                                        #   in Loop: Header=BB5_10 Depth=1
    ld	a0, 152(sp)                     # 8-byte Folded Reload
    sb	a0, 0(s3)
    ld	a0, 96(sp)                      # 8-byte Folded Reload
    sb	a0, 1(s3)
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    sb	a0, 2(s3)
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    sb	a0, 3(s3)
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    sb	a0, 4(s3)
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    sb	a0, 5(s3)
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    sb	a0, 6(s3)
    ld	a0, 48(sp)                      # 8-byte Folded Reload
    sb	a0, 7(s3)
    sb	s4, 0(s0)
    sb	s5, 1(s0)
    sb	s8, 2(s0)
    sb	s10, 3(s0)
    sb	s1, 4(s0)
    sb	s9, 5(s0)
    sb	s7, 6(s0)
    sb	s6, 7(s0)
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    ld	s1, 32(sp)                      # 8-byte Folded Reload
    sb	s1, 8(s0)
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    sb	a0, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    ld	s2, 160(sp)                     # 8-byte Folded Reload
    srli	a0, s2, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 20(s0)
    sb	a4, 21(s0)
    sb	a5, 22(s0)
    sb	a6, 23(s0)
    sb	s2, 16(s0)
    sb	a0, 17(s0)
    sb	a1, 18(s0)
    sb	a2, 19(s0)
.Lpcrel_hi34:
    auipc	a0, %got_pcrel_hi(transfer_place)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a0)
    ld	s5, 40(sp)                      # 8-byte Folded Reload
    mv	a0, s5
    mv	a2, s3
    mv	a3, s11
    call	asmx_render
    beqz	s4, .LBB5_13
# %bb.12:                               # %next.481
                                        #   in Loop: Header=BB5_10 Depth=1
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(transfer_merge)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a1)
    j	.LBB5_14
.LBB5_13:                               #   in Loop: Header=BB5_10 Depth=1
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(transfer_first)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
.LBB5_14:                               # %next.481
                                        #   in Loop: Header=BB5_10 Depth=1
    addi	a2, s4, -1
    srli	a3, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t1, a2, 56
    sb	a6, 20(s0)
    sb	a7, 21(s0)
    sb	t0, 22(s0)
    sb	t1, 23(s0)
    sb	a2, 16(s0)
    sb	a3, 17(s0)
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    mv	a2, s3
    li	a3, 0
    call	asmx_render
    mv	a0, s5
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB5_18
# %bb.15:                               # %next.533
                                        #   in Loop: Header=BB5_10 Depth=1
    addi	s4, s4, 1
    addi	s2, s2, 64
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    bne	a0, s4, .LBB5_10
# %bb.16:                               # %next.540
    ld	a0, 152(sp)                     # 8-byte Folded Reload
    sb	a0, 0(s3)
    ld	a0, 96(sp)                      # 8-byte Folded Reload
    sb	a0, 1(s3)
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    sb	a0, 2(s3)
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    sb	a0, 3(s3)
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    sb	a0, 4(s3)
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    sb	a0, 5(s3)
    ld	a0, 56(sp)                      # 8-byte Folded Reload
    sb	a0, 6(s3)
    ld	a0, 48(sp)                      # 8-byte Folded Reload
    sb	a0, 7(s3)
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	s1, 0(s0)
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    sb	a0, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    ld	a0, 24(sp)                      # 8-byte Folded Reload
    addi	a0, a0, -1
    sb	zero, 12(s0)
    sb	zero, 13(s0)
    sb	zero, 14(s0)
    sb	zero, 15(s0)
    li	s1, 2
    sb	a0, 8(s0)
    sb	zero, 9(s0)
    sb	zero, 10(s0)
    sb	zero, 11(s0)
    ld	s4, 8(sp)                       # 8-byte Folded Reload
    beq	s4, s1, .LBB5_19
# %bb.17:                               # %next.540
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(transfer_out)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a0)
    j	.LBB5_20
.LBB5_18:
    li	a1, 1
    j	.LBB5_30
.LBB5_19:
.Lpcrel_hi37:
    auipc	a0, %got_pcrel_hi(transfer_out_raw)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a0)
.LBB5_20:                               # %next.540
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    mv	a0, s5
    mv	a2, s3
    mv	a3, s2
    call	asmx_render
    bne	s4, s1, .LBB5_29
# %bb.21:                               # %next.570
    ld	a1, 0(sp)                       # 8-byte Folded Reload
    addi	a1, a1, -7
    li	a2, 11
    bltu	a2, a1, .LBB5_27
# %bb.22:                               # %next.570
.Lpcrel_hi40:
    auipc	a2, %pcrel_hi(.LJTI5_0)
    slli	a1, a1, 2
    addi	a2, a2, %pcrel_lo(.Lpcrel_hi40)
    add	a1, a1, a2
    lw	a3, 0(a1)
.Lpcrel_hi39:
    auipc	a1, %got_pcrel_hi(transfer_reverse2)
    ld	a1, %pcrel_lo(.Lpcrel_hi39)(a1)
    add	a2, a2, a3
    jr	a2
.LBB5_23:                               # %bb.lanes4.i
.Lpcrel_hi41:
    auipc	a1, %got_pcrel_hi(transfer_reverse4)
    ld	a1, %pcrel_lo(.Lpcrel_hi41)(a1)
    j	.LBB5_28
.LBB5_24:                               # %bb.lanes8.i
.Lpcrel_hi42:
    auipc	a1, %got_pcrel_hi(transfer_reverse8)
    ld	a1, %pcrel_lo(.Lpcrel_hi42)(a1)
    j	.LBB5_28
.LBB5_25:                               # %bb.lanes16.i
.Lpcrel_hi43:
    auipc	a1, %got_pcrel_hi(transfer_reverse16)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a1)
    j	.LBB5_28
.LBB5_26:                               # %bb.lanes32.i
.Lpcrel_hi44:
    auipc	a1, %got_pcrel_hi(transfer_reverse32)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a1)
    j	.LBB5_28
.LBB5_27:                               # %bb.invalid.i
    li	a1, 0
.LBB5_28:                               # %vector_reverse_indices.exit
    srli	a2, s2, 8
    srli	a3, s2, 16
    srli	a4, s2, 24
    srli	a5, s2, 32
    srli	a6, s2, 40
    srli	a7, s2, 48
    srli	t0, s2, 56
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	s2, 0(s0)
    sb	a2, 1(s0)
    sb	a3, 2(s0)
    sb	a4, 3(s0)
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	a1, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
.Lpcrel_hi45:
    auipc	a1, %got_pcrel_hi(transfer_out_shuffle)
    ld	a1, %pcrel_lo(.Lpcrel_hi45)(a1)
    mv	a2, s3
    li	a3, 0
    call	asmx_render
.LBB5_29:                               # %bb.complete
    mv	a0, s5
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	a1, a0
.LBB5_30:                               # %common.ret
    mv	a0, a1
    ld	ra, 264(sp)                     # 8-byte Folded Reload
    ld	s0, 256(sp)                     # 8-byte Folded Reload
    ld	s1, 248(sp)                     # 8-byte Folded Reload
    ld	s2, 240(sp)                     # 8-byte Folded Reload
    ld	s3, 232(sp)                     # 8-byte Folded Reload
    ld	s4, 224(sp)                     # 8-byte Folded Reload
    ld	s5, 216(sp)                     # 8-byte Folded Reload
    ld	s6, 208(sp)                     # 8-byte Folded Reload
    ld	s7, 200(sp)                     # 8-byte Folded Reload
    ld	s8, 192(sp)                     # 8-byte Folded Reload
    ld	s9, 184(sp)                     # 8-byte Folded Reload
    ld	s10, 176(sp)                    # 8-byte Folded Reload
    ld	s11, 168(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 272
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end5:
    .size	asmx_send_vector, .Lfunc_end5-asmx_send_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI5_0:
    .word	.LBB5_25-.LJTI5_0
    .word	.LBB5_24-.LJTI5_0
    .word	.LBB5_23-.LJTI5_0
    .word	.LBB5_28-.LJTI5_0
    .word	.LBB5_23-.LJTI5_0
    .word	.LBB5_28-.LJTI5_0
    .word	.LBB5_26-.LJTI5_0
    .word	.LBB5_25-.LJTI5_0
    .word	.LBB5_24-.LJTI5_0
    .word	.LBB5_23-.LJTI5_0
    .word	.LBB5_24-.LJTI5_0
    .word	.LBB5_23-.LJTI5_0
                                        # -- End function
    .type	transfer_i128,@object           # @transfer_i128
    .globl	transfer_i128
transfer_i128:
    .asciz	"i128"
    .size	transfer_i128, 5

    .type	transfer_linux,@object          # @transfer_linux
    .globl	transfer_linux
transfer_linux:
    .asciz	"linux-"
    .size	transfer_linux, 7

    .type	transfer_x64,@object            # @transfer_x64
    .globl	transfer_x64
transfer_x64:
    .asciz	"x86_64-"
    .size	transfer_x64, 8

    .type	transfer_arm,@object            # @transfer_arm
    .globl	transfer_arm
transfer_arm:
    .asciz	"aarch64-"
    .size	transfer_arm, 9

    .type	transfer_riscv,@object          # @transfer_riscv
    .globl	transfer_riscv
transfer_riscv:
    .asciz	"riscv64-"
    .size	transfer_riscv, 9

    .type	transfer_loong,@object          # @transfer_loong
    .globl	transfer_loong
transfer_loong:
    .asciz	"loongarch64-"
    .size	transfer_loong, 13

    .type	transfer_s390,@object           # @transfer_s390
    .globl	transfer_s390
transfer_s390:
    .asciz	"s390x-"
    .size	transfer_s390, 7

    .type	transfer_power_le,@object       # @transfer_power_le
    .globl	transfer_power_le
transfer_power_le:
    .asciz	"powerpc64le-"
    .size	transfer_power_le, 13

    .type	transfer_avx_cpu,@object        # @transfer_avx_cpu
    .globl	transfer_avx_cpu
transfer_avx_cpu:
    .asciz	"haswell"
    .size	transfer_avx_cpu, 8

    .type	transfer_s390_cpu,@object       # @transfer_s390_cpu
    .globl	transfer_s390_cpu
transfer_s390_cpu:
    .asciz	"z13"
    .size	transfer_s390_cpu, 4

    .type	transfer_power_cpu,@object      # @transfer_power_cpu
    .globl	transfer_power_cpu
transfer_power_cpu:
    .asciz	"pwr8"
    .size	transfer_power_cpu, 5

    .type	transfer_reverse2,@object       # @transfer_reverse2
    .globl	transfer_reverse2
transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	transfer_reverse2, 25

    .type	transfer_reverse4,@object       # @transfer_reverse4
    .globl	transfer_reverse4
transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse4, 39

    .type	transfer_reverse8,@object       # @transfer_reverse8
    .globl	transfer_reverse8
transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse8, 67

    .type	transfer_reverse16,@object      # @transfer_reverse16
    .globl	transfer_reverse16
transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse16, 130

    .type	transfer_reverse32,@object      # @transfer_reverse32
    .globl	transfer_reverse32
transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse32, 258

    .type	transfer_slot,@object           # @transfer_slot
    .globl	transfer_slot
transfer_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	transfer_slot, 15

    .type	transfer_load,@object           # @transfer_load
    .globl	transfer_load
transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"
    .size	transfer_load, 43

    .type	transfer_loaded,@object         # @transfer_loaded
    .globl	transfer_loaded
transfer_loaded:
    .asciz	"%vecload.#0"
    .size	transfer_loaded, 12

    .type	transfer_shuffle,@object        # @transfer_shuffle
    .globl	transfer_shuffle
transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"
    .size	transfer_shuffle, 51

    .type	transfer_shuffled,@object       # @transfer_shuffled
    .globl	transfer_shuffled
transfer_shuffled:
    .asciz	"%vecrev.#0"
    .size	transfer_shuffled, 11

    .type	transfer_unpack,@object         # @transfer_unpack
    .globl	transfer_unpack
transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"
    .size	transfer_unpack, 36

    .type	transfer_extract,@object        # @transfer_extract
    .globl	transfer_extract
transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"
    .size	transfer_extract, 96

    .type	transfer_save,@object           # @transfer_save
    .globl	transfer_save
transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"
    .size	transfer_save, 39

    .type	transfer_place,@object          # @transfer_place
    .globl	transfer_place
transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"
    .size	transfer_place, 86

    .type	transfer_first,@object          # @transfer_first
    .globl	transfer_first
transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"
    .size	transfer_first, 44

    .type	transfer_merge,@object          # @transfer_merge
    .globl	transfer_merge
transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"
    .size	transfer_merge, 57

    .type	transfer_out,@object            # @transfer_out
    .globl	transfer_out
transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out, 45

    .type	transfer_out_raw,@object        # @transfer_out_raw
    .globl	transfer_out_raw
transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out_raw, 45

    .type	transfer_out_shuffle,@object    # @transfer_out_shuffle
    .globl	transfer_out_shuffle
transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"
    .size	transfer_out_shuffle, 53

    .section	".note.GNU-stack","",@progbits
