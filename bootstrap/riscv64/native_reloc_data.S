    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	native_reloc_target             # -- Begin function native_reloc_target
    .p2align	1
    .type	native_reloc_target,@function
native_reloc_target:                    # @native_reloc_target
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
    mv	s2, a2
    mv	s1, a1
    mv	s0, a0
    lbu	a0, 137(a0)
    lbu	a1, 136(s0)
    lbu	a2, 138(s0)
    lbu	a3, 139(s0)
    lbu	a4, 141(s0)
    lbu	a5, 142(s0)
    lbu	a6, 143(s0)
    lbu	a7, 140(s0)
    slli	a0, a0, 8
    slli	a2, a2, 16
    or	a0, a0, a1
    slli	a3, a3, 24
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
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
    or	s3, a2, a0
    li	a0, 1
    beqz	s3, .LBB0_10
# %bb.1:                                # %next.8
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(reloc_x32)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s3
    call	strstr
    bnez	a0, .LBB0_3
# %bb.2:                                # %next.18
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(reloc_ilp32)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s3
    call	strstr
    beqz	a0, .LBB0_11
.LBB0_3:                                # %bb.incompatible
    beqz	s2, .LBB0_6
# %bb.4:                                # %bb.incompatible
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(reloc_wrong_target32_be)
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    bnez	s2, .LBB0_7
.LBB0_5:
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(reloc_wrong_target)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    li	a2, 8
    bne	s1, a2, .LBB0_8
    j	.LBB0_9
.LBB0_6:
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(reloc_wrong_target32_le)
    ld	a0, %pcrel_lo(.Lpcrel_hi7)(a0)
    beqz	s2, .LBB0_5
.LBB0_7:                                # %bb.incompatible
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(reloc_wrong_target_be)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    li	a2, 8
    beq	s1, a2, .LBB0_9
.LBB0_8:                                # %bb.incompatible
    mv	a1, a0
.LBB0_9:                                # %bb.incompatible
    li	a0, 0
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 156(s0)
    sb	a6, 157(s0)
    sb	a7, 158(s0)
    sb	t0, 159(s0)
    sb	a1, 152(s0)
    sb	a2, 153(s0)
    sb	a3, 154(s0)
    sb	a4, 155(s0)
.LBB0_10:                               # %common.ret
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
.LBB0_11:                               # %next.26
    .cfi_restore_state
    beqz	s2, .LBB0_14
# %bb.12:                               # %next.26
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(reloc_targets32_be)
    ld	a0, %pcrel_lo(.Lpcrel_hi3)(a0)
    bnez	s2, .LBB0_15
.LBB0_13:
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(reloc_targets64_le)
    ld	s4, %pcrel_lo(.Lpcrel_hi4)(a1)
    li	a1, 8
    bne	s1, a1, .LBB0_16
    j	.LBB0_17
.LBB0_14:
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(reloc_targets32_le)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    beqz	s2, .LBB0_13
.LBB0_15:                               # %next.26
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(reloc_targets64_be)
    ld	s4, %pcrel_lo(.Lpcrel_hi5)(a1)
    li	a1, 8
    beq	s1, a1, .LBB0_17
.LBB0_16:                               # %next.26
    mv	s4, a0
.LBB0_17:                               # %next.26
    lbu	a0, 0(s4)
    beqz	a0, .LBB0_23
# %bb.18:                               # %next.46.preheader
    li	s6, 45
    j	.LBB0_20
.LBB0_19:                               # %bb.advance
                                        #   in Loop: Header=BB0_20 Depth=1
    add	s4, s4, s5
    lbu	a0, 1(s4)
    addi	s4, s4, 1
    beqz	a0, .LBB0_23
.LBB0_20:                               # %next.46
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    call	strlen
    mv	s5, a0
    mv	a0, s3
    mv	a1, s4
    mv	a2, s5
    call	strncmp
    bnez	a0, .LBB0_19
# %bb.21:                               # %next.58
                                        #   in Loop: Header=BB0_20 Depth=1
    add	a0, s3, s5
    lbu	a0, 0(a0)
    bne	a0, s6, .LBB0_19
# %bb.22:
    li	a0, 1
    j	.LBB0_10
.LBB0_23:                               # %next.75.preheader
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(reloc_other_targets)
    ld	s4, %pcrel_lo(.Lpcrel_hi6)(a0)
.LBB0_24:                               # %next.75
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s4
    call	strlen
    mv	s5, a0
    mv	a0, s3
    mv	a1, s4
    mv	a2, s5
    call	strncmp
    beqz	a0, .LBB0_3
# %bb.25:                               # %next.87
                                        #   in Loop: Header=BB0_24 Depth=1
    add	s4, s4, s5
    lbu	a0, 1(s4)
    addi	s4, s4, 1
    bnez	a0, .LBB0_24
    j	.LBB0_10
.Lfunc_end0:
    .size	native_reloc_target, .Lfunc_end0-native_reloc_target
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_write              # -- Begin function native_reloc_write
    .p2align	1
    .type	native_reloc_write,@function
native_reloc_write:                     # @native_reloc_write
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    mv	a2, a0
    mv	a0, a1
    mv	a1, a2
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end1:
    .size	native_reloc_write, .Lfunc_end1-native_reloc_write
                                        # -- End function
    .globl	native_reloc_symbol             # -- Begin function native_reloc_symbol
    .p2align	1
    .type	native_reloc_symbol,@function
native_reloc_symbol:                    # @native_reloc_symbol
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
    mv	s2, a4
    li	a4, 8
    beq	a7, a4, .LBB2_2
# %bb.1:                                # %entry
    li	a4, 12
    j	.LBB2_3
.LBB2_2:
    li	a4, 4
.LBB2_3:                                # %entry
    add	a4, a4, a0
    lbu	a4, 0(a4)
    andi	s7, a4, 15
    li	a4, 6
    li	s0, 1
    beq	s7, a4, .LBB2_25
# %bb.4:                                # %next.146
    mv	s4, a1
    mv	s3, a2
    mv	s10, a3
    mv	s9, a5
    mv	s6, a6
    ld	s1, 96(sp)
    li	a1, 8
    mv	s8, a7
    beq	a7, a1, .LBB2_6
# %bb.5:                                # %next.146
    li	a4, 14
.LBB2_6:                                # %next.146
    li	a2, 2
    mv	s5, a0
    mv	a1, a4
    mv	a3, s1
    call	asmx_elf_word
    bgeu	a0, s2, .LBB2_25
# %bb.7:                                # %next.161
    li	a1, 3
    bne	s7, a1, .LBB2_11
# %bb.8:                                # %bb.anonymous
    add	s10, s10, a0
    lbu	a2, 0(s10)
    beqz	a2, .LBB2_25
# %bb.9:                                # %bb.anonymous
    li	a3, 3
    beq	a2, a3, .LBB2_25
# %bb.10:                               # %next.249
    lbu	a2, 25(s6)
    lbu	a3, 24(s6)
    lbu	a4, 29(s6)
    lbu	a5, 30(s6)
    lbu	a6, 31(s6)
    lbu	a7, 28(s6)
    lbu	t0, 26(s6)
    lbu	t1, 27(s6)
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
    addi	s2, s6, 24
    or	s0, a3, a2
    mv	s3, a0
    mv	a0, s5
    mv	a1, s8
    mv	a2, s8
    mv	a3, s1
    call	asmx_elf_word
    srli	a1, s3, 8
    srli	a2, s3, 16
    add	s1, a0, s0
    srli	a0, s3, 24
    srli	a3, s3, 32
    srli	a4, s3, 40
    srli	a5, s3, 48
    srli	a6, s3, 56
    sb	a3, 20(s6)
    sb	a4, 21(s6)
    sb	a5, 22(s6)
    sb	a6, 23(s6)
    sb	s3, 16(s6)
    sb	a1, 17(s6)
    sb	a2, 18(s6)
    sb	a0, 19(s6)
    j	.LBB2_24
.LBB2_11:                               # %next.165
    mv	s2, a0
    li	a2, 4
    mv	a0, s5
    li	a1, 0
    mv	a3, s1
    call	asmx_elf_word
    beqz	a0, .LBB2_25
# %bb.12:                               # %next.174
    mv	a2, a0
    mv	a0, s4
    mv	a1, s3
    call	asmx_elf_string
    beqz	a0, .LBB2_25
# %bb.13:                               # %next.183
    mv	s1, a0
    call	asmx_is_data_name
    beqz	a0, .LBB2_25
# %bb.14:                               # %next.188
    beqz	s2, .LBB2_18
# %bb.15:                               # %next.190
    add	s2, s2, s10
    lbu	a0, 0(s2)
    li	a1, 3
    beq	a0, a1, .LBB2_25
# %bb.16:                               # %next.190
    bnez	a0, .LBB2_22
# %bb.17:                               # %next.195
    lbu	a0, 145(s9)
    lbu	a1, 144(s9)
    lbu	a2, 149(s9)
    lbu	a3, 150(s9)
    lbu	a4, 151(s9)
    lbu	a5, 148(s9)
    lbu	a6, 146(s9)
    lbu	a7, 147(s9)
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
    mv	a0, s1
    j	.LBB2_20
.LBB2_18:                               # %bb.external
    lbu	a0, 145(s9)
    lbu	a1, 144(s9)
    lbu	a2, 149(s9)
    lbu	a3, 150(s9)
    lbu	a4, 151(s9)
    lbu	a5, 148(s9)
    lbu	a6, 146(s9)
    lbu	a7, 147(s9)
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
    mv	a0, s1
    mv	a1, s2
    call	asmx_find_native_external_data
    bnez	a0, .LBB2_23
# %bb.19:                               # %next.217
    mv	a0, s1
    mv	a1, s2
.LBB2_20:                               # %next.195
    call	asmx_get_native_signature
    beqz	a0, .LBB2_25
# %bb.21:                               # %next.204
    lbu	a1, 25(s6)
    lbu	a2, 24(s6)
    lbu	a3, 29(s6)
    lbu	a4, 30(s6)
    lbu	a5, 31(s6)
    lbu	a6, 28(s6)
    lbu	a7, 26(s6)
    lbu	a0, 27(s6)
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
    bnez	a0, .LBB2_25
    j	.LBB2_23
.LBB2_22:                               # %next.232
    li	s0, 1
    bltu	s0, s7, .LBB2_25
.LBB2_23:                               # %bb.named
    addi	s2, s6, 8
.LBB2_24:                               # %common.ret.sink.split
    li	s0, 0
    srli	a0, s1, 8
    srli	a1, s1, 16
    srli	a2, s1, 24
    srli	a3, s1, 32
    srli	a4, s1, 40
    srli	a5, s1, 48
    srli	a6, s1, 56
    sb	a3, 4(s2)
    sb	a4, 5(s2)
    sb	a5, 6(s2)
    sb	a6, 7(s2)
    sb	s1, 0(s2)
    sb	a0, 1(s2)
    sb	a1, 2(s2)
    sb	a2, 3(s2)
.LBB2_25:                               # %common.ret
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
.Lfunc_end2:
    .size	native_reloc_symbol, .Lfunc_end2-native_reloc_symbol
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_unpack             # -- Begin function native_reloc_unpack
    .p2align	1
    .type	native_reloc_unpack,@function
native_reloc_unpack:                    # @native_reloc_unpack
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
    mv	s0, a7
    sd	a6, 160(sp)                     # 8-byte Folded Spill
    mv	s2, a5
    sd	a4, 152(sp)                     # 8-byte Folded Spill
    sd	a3, 144(sp)                     # 8-byte Folded Spill
    sd	a2, 136(sp)                     # 8-byte Folded Spill
    mv	t2, a0
    lbu	a2, 121(a1)
    lbu	a3, 120(a1)
    lbu	a4, 122(a1)
    lbu	a5, 123(a1)
    slli	a2, a2, 8
    lbu	a6, 125(a1)
    lbu	a7, 126(a1)
    lbu	t0, 127(a1)
    lbu	t1, 124(a1)
    or	a2, a2, a3
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a3, a6, t1
    or	a5, t0, a7
    or	a2, a2, a4
    or	a3, a3, a5
    slli	a3, a3, 32
    li	a4, 8
    or	s4, a3, a2
    li	a0, 8
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    beq	s0, a4, .LBB3_2
# %bb.1:                                # %entry
    li	a3, 16
    li	a0, 255
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    bnez	s4, .LBB3_3
    j	.LBB3_19
.LBB3_2:
    li	a3, 24
    li	a2, -1
    srli	a2, a2, 32
    sd	a2, 80(sp)                      # 8-byte Folded Spill
    li	a0, 32
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    beqz	s4, .LBB3_19
.LBB3_3:                                # %next.339.lr.ph
    sd	a3, 128(sp)                     # 8-byte Folded Spill
    li	s3, 0
    lbu	s8, 196(a1)
    lbu	a3, 197(a1)
    lbu	t6, 198(a1)
    lbu	s1, 199(a1)
    lbu	t1, 276(a1)
    sd	t2, 88(sp)                      # 8-byte Folded Spill
    lbu	s6, 277(a1)
    lbu	a7, 278(a1)
    lbu	s7, 279(a1)
    lbu	a6, 116(a1)
    lbu	a5, 117(a1)
    lbu	a4, 118(a1)
    lbu	a2, 119(a1)
    lbu	t2, 36(a1)
    lbu	a0, 37(a1)
    lbu	t0, 38(a1)
    sd	t0, 72(sp)                      # 8-byte Folded Spill
    lbu	t0, 39(a1)
    lbu	t3, 192(a1)
    sd	t3, 120(sp)                     # 8-byte Folded Spill
    lbu	t3, 193(a1)
    lbu	t4, 194(a1)
    lbu	t5, 195(a1)
    slli	s9, a3, 8
    slli	s10, t6, 16
    slli	s11, s1, 24
    lbu	a3, 204(a1)
    sd	a3, 112(sp)                     # 8-byte Folded Spill
    lbu	t6, 205(a1)
    lbu	s1, 206(a1)
    lbu	s5, 207(a1)
    slli	s6, s6, 8
    or	s8, s9, s8
    or	s9, s11, s10
    or	t1, s6, t1
    lbu	s6, 272(a1)
    lbu	s10, 273(a1)
    lbu	s11, 274(a1)
    lbu	ra, 275(a1)
    slli	a7, a7, 16
    slli	s7, s7, 24
    slli	a5, a5, 8
    slli	a4, a4, 16
    slli	a2, a2, 24
    slli	a0, a0, 8
    or	s7, s7, a7
    or	a3, a5, a6
    sd	a3, 104(sp)                     # 8-byte Folded Spill
    or	a2, a2, a4
    sd	a2, 64(sp)                      # 8-byte Folded Spill
    or	t2, a0, t2
    lbu	a7, 284(a1)
    lbu	a0, 285(a1)
    lbu	a2, 286(a1)
    lbu	a3, 287(a1)
    ld	a6, 72(sp)                      # 8-byte Folded Reload
    slli	a6, a6, 16
    slli	t0, t0, 24
    slli	t3, t3, 8
    slli	t4, t4, 16
    slli	t5, t5, 24
    or	a4, t0, a6
    sd	a4, 56(sp)                      # 8-byte Folded Spill
    ld	a4, 120(sp)                     # 8-byte Folded Reload
    or	a4, t3, a4
    sd	a4, 72(sp)                      # 8-byte Folded Spill
    or	a6, t5, t4
    or	a4, s9, s8
    sd	a4, 120(sp)                     # 8-byte Folded Spill
    lbu	s8, 156(a1)
    lbu	s9, 157(a1)
    lbu	a4, 158(a1)
    lbu	a5, 159(a1)
    slli	t6, t6, 8
    slli	s1, s1, 16
    slli	s5, s5, 24
    slli	s10, s10, 8
    slli	s11, s11, 16
    slli	ra, ra, 24
    ld	t0, 112(sp)                     # 8-byte Folded Reload
    or	t3, t6, t0
    or	t4, s5, s1
    or	t5, s10, s6
    or	t6, ra, s11
    lbu	s6, 92(a1)
    lbu	s10, 93(a1)
    lbu	s11, 94(a1)
    lbu	ra, 95(a1)
    slli	s1, a0, 8
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	s9, s9, 8
    or	a0, s7, t1
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    or	t1, s1, a7
    or	a2, a2, a3
    sd	a2, 40(sp)                      # 8-byte Folded Spill
    or	a0, s9, s8
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    lbu	a2, 112(a1)
    lbu	a3, 113(a1)
    lbu	a7, 114(a1)
    lbu	s9, 115(a1)
    slli	a4, a4, 16
    slli	a5, a5, 24
    slli	s7, s10, 8
    slli	s11, s11, 16
    slli	ra, ra, 24
    slli	a3, a3, 8
    or	s10, a5, a4
    or	a0, s7, s6
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    or	a0, ra, s11
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    or	a2, a2, a3
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    lbu	a2, 44(a1)
    lbu	a3, 45(a1)
    lbu	a4, 46(a1)
    lbu	s11, 47(a1)
    slli	a7, a7, 16
    slli	s9, s9, 24
    or	a0, s9, a7
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    lbu	ra, 33(a1)
    slli	a3, a3, 8
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    ld	a5, 64(sp)                      # 8-byte Folded Reload
    or	a0, a0, a5
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    or	s8, a3, a2
    lbu	a2, 32(a1)
    lbu	a3, 34(a1)
    slli	a4, a4, 16
    slli	s11, s11, 24
    lbu	a0, 35(a1)
    or	s11, s11, a4
    slli	ra, ra, 8
    or	ra, ra, a2
    lbu	a2, 201(a1)
    slli	a3, a3, 16
    lbu	a4, 200(a1)
    slli	a0, a0, 24
    lbu	a5, 202(a1)
    or	s6, a0, a3
    lbu	a0, 203(a1)
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    or	a3, a3, t2
    sd	a3, 64(sp)                      # 8-byte Folded Spill
    slli	a2, a2, 8
    ld	a3, 72(sp)                      # 8-byte Folded Reload
    or	s5, a6, a3
    or	s1, a2, a4
    lbu	a4, 281(a1)
    slli	a5, a5, 16
    slli	a0, a0, 24
    lbu	a2, 282(a1)
    or	t2, a0, a5
    or	s7, t4, t3
    or	t3, t6, t5
    lbu	t4, 283(a1)
    lbu	t5, 280(a1)
    slli	a4, a4, 8
    slli	a2, a2, 16
    lbu	t6, 153(a1)
    lbu	a5, 154(a1)
    lbu	a3, 155(a1)
    slli	t4, t4, 24
    lbu	a0, 152(a1)
    or	t0, a4, t5
    or	a7, t4, a2
    ld	a2, 40(sp)                      # 8-byte Folded Reload
    or	t4, a2, t1
    slli	t6, t6, 8
    slli	a5, a5, 16
    slli	a3, a3, 24
    or	a6, t6, a0
    or	a5, a5, a3
    ld	a0, 48(sp)                      # 8-byte Folded Reload
    or	t1, s10, a0
    lbu	t5, 89(a1)
    lbu	t6, 90(a1)
    lbu	s10, 91(a1)
    lbu	a0, 88(a1)
    lbu	a4, 40(a1)
    lbu	a2, 41(a1)
    lbu	a3, 42(a1)
    lbu	a1, 43(a1)
    slli	t5, t5, 8
    slli	t6, t6, 16
    slli	s10, s10, 24
    or	a0, t5, a0
    or	t5, s10, t6
    ld	t6, 32(sp)                      # 8-byte Folded Reload
    ld	s10, 16(sp)                     # 8-byte Folded Reload
    or	t6, s10, t6
    slli	a2, a2, 8
    ld	s10, 24(sp)                     # 8-byte Folded Reload
    ld	s9, 8(sp)                       # 8-byte Folded Reload
    or	s10, s9, s10
    or	a2, a2, a4
    slli	a3, a3, 16
    slli	a1, a1, 24
    or	a1, a1, a3
    or	a3, s11, s8
    or	a4, s6, ra
    ld	s6, 120(sp)                     # 8-byte Folded Reload
    slli	s6, s6, 32
    or	s5, s6, s5
    ld	s6, 112(sp)                     # 8-byte Folded Reload
    slli	s6, s6, 32
    or	t2, t2, s1
    or	t3, s6, t3
    or	a7, a7, t0
    or	a5, a5, a6
    or	a0, t5, a0
    ld	a6, 104(sp)                     # 8-byte Folded Reload
    slli	a6, a6, 32
    or	s10, a6, s10
    ld	s9, 64(sp)                      # 8-byte Folded Reload
    slli	s9, s9, 32
    or	a1, a1, a2
    or	s6, s9, a4
    slli	s7, s7, 32
    slli	t4, t4, 32
    slli	t1, t1, 32
    slli	t6, t6, 32
    slli	a3, a3, 32
    or	s1, s7, t2
    or	a2, t4, a7
    sd	a2, 120(sp)                     # 8-byte Folded Spill
    ld	s8, 272(sp)
    ld	a2, 88(sp)                      # 8-byte Folded Reload
    add	s5, s5, a2
    sd	s5, 112(sp)                     # 8-byte Folded Spill
    add	s9, t3, a2
    or	s5, t1, a5
    or	a0, t6, a0
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    add	s10, s10, a2
    or	s7, a3, a1
    add	s6, s6, a2
    slli	a0, s0, 1
    sd	a0, 88(sp)                      # 8-byte Folded Spill
.LBB3_4:                                # %next.339
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s10
    li	a1, 0
    mv	a2, s0
    mv	a3, s8
    call	asmx_elf_word
    bltu	a0, s3, .LBB3_20
# %bb.5:                                # %next.339
                                        #   in Loop: Header=BB3_4 Depth=1
    mv	s11, a0
    bltu	s7, a0, .LBB3_20
# %bb.6:                                # %next.339
                                        #   in Loop: Header=BB3_4 Depth=1
    sub	a0, s7, s11
    bltu	a0, s0, .LBB3_20
# %bb.7:                                # %next.365
                                        #   in Loop: Header=BB3_4 Depth=1
    ld	a0, 280(sp)
    beqz	a0, .LBB3_9
# %bb.8:                                # %bb.reversed_info
                                        #   in Loop: Header=BB3_4 Depth=1
    li	a1, 8
    li	a2, 4
    mv	a0, s10
    li	a3, 0
    call	asmx_elf_word
    mv	s3, a0
    li	a1, 12
    li	a2, 4
    li	a3, 1
    mv	a0, s10
    call	asmx_elf_word
    j	.LBB3_10
.LBB3_9:                                # %next.367
                                        #   in Loop: Header=BB3_4 Depth=1
    mv	a0, s10
    mv	a1, s0
    mv	a2, s0
    mv	a3, s8
    call	asmx_elf_word
    mv	a1, a0
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    and	a0, a0, a1
    ld	a2, 96(sp)                      # 8-byte Folded Reload
    srl	s3, a1, a2
.LBB3_10:                               # %bb.validate
                                        #   in Loop: Header=BB3_4 Depth=1
    ld	a1, 160(sp)                     # 8-byte Folded Reload
    ld	a2, 128(sp)                     # 8-byte Folded Reload
    bne	a0, a1, .LBB3_20
# %bb.11:                               # %next.399
                                        #   in Loop: Header=BB3_4 Depth=1
    mul	s3, s3, a2
    bgeu	s3, s1, .LBB3_20
# %bb.12:                               # %next.399
                                        #   in Loop: Header=BB3_4 Depth=1
    sub	a0, s1, s3
    bltu	a0, a2, .LBB3_20
# %bb.13:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    mv	a0, s6
    mv	a1, s11
    ld	a2, 104(sp)                     # 8-byte Folded Reload
    li	a3, 9
    beq	a2, a3, .LBB3_15
# %bb.14:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    mv	a0, s10
    ld	a1, 88(sp)                      # 8-byte Folded Reload
.LBB3_15:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    mv	a2, s0
    mv	a3, s8
    call	asmx_elf_word
    li	a1, 8
    beq	s0, a1, .LBB3_17
# %bb.16:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    sext.w	a0, a0
.LBB3_17:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    add	a1, a1, s3
    srli	a2, s11, 8
    srli	a3, s11, 16
    srli	a4, s11, 24
    srli	a5, s11, 32
    srli	a6, s11, 40
    srli	a7, s11, 48
    srli	t0, s11, 56
    srli	t1, a0, 8
    srli	t2, a0, 16
    srli	t3, a0, 24
    srli	t4, a0, 32
    srli	t5, a0, 40
    srli	t6, a0, 48
    srli	s3, a0, 56
    sb	a5, 4(s2)
    sb	a6, 5(s2)
    sb	a7, 6(s2)
    sb	t0, 7(s2)
    sb	s11, 0(s2)
    sb	a2, 1(s2)
    sb	a3, 2(s2)
    sb	a4, 3(s2)
    sb	t4, 28(s2)
    sb	t5, 29(s2)
    sb	t6, 30(s2)
    sb	s3, 31(s2)
    sb	a0, 24(s2)
    sb	t1, 25(s2)
    sb	t2, 26(s2)
    sb	t3, 27(s2)
    mv	a0, a1
    mv	a1, s9
    ld	a2, 120(sp)                     # 8-byte Folded Reload
    ld	a3, 144(sp)                     # 8-byte Folded Reload
    ld	a4, 136(sp)                     # 8-byte Folded Reload
    ld	a5, 152(sp)                     # 8-byte Folded Reload
    mv	a6, s2
    mv	a7, s0
    sd	s8, 0(sp)
    call	native_reloc_symbol
    bnez	a0, .LBB3_20
# %bb.18:                               # %next.468
                                        #   in Loop: Header=BB3_4 Depth=1
    add	s3, s11, s0
    sub	s4, s4, s5
    add	s10, s10, s5
    addi	s2, s2, 32
    bnez	s4, .LBB3_4
.LBB3_19:
    li	a0, 0
    j	.LBB3_21
.LBB3_20:
    li	a0, 1
.LBB3_21:                               # %common.ret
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
.Lfunc_end3:
    .size	native_reloc_unpack, .Lfunc_end3-native_reloc_unpack
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_list               # -- Begin function native_reloc_list
    .p2align	1
    .type	native_reloc_list,@function
native_reloc_list:                      # @native_reloc_list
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
    mv	s11, a7
    mv	s1, a6
    mv	s2, a5
    mv	s3, a4
    mv	s4, a3
    mv	s5, a2
    sd	a1, 32(sp)                      # 8-byte Folded Spill
    mv	s7, a0
    lui	s9, 2
    beqz	a6, .LBB4_2
# %bb.1:                                # %entry
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(reloc_bytes_value)
    ld	s8, %pcrel_lo(.Lpcrel_hi12)(a0)
    j	.LBB4_3
.LBB4_2:
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(reloc_bytes_type)
    ld	s8, %pcrel_lo(.Lpcrel_hi11)(a0)
.LBB4_3:                                # %entry
    li	s0, 0
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(reloc_pointer_type)
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(reloc_pointer_named)
    ld	a0, %pcrel_lo(.Lpcrel_hi13)(a0)
    sd	a0, 16(sp)                      # 8-byte Folded Spill
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(reloc_pointer_section)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    add	s9, s9, s2
    li	s6, -1
    mv	a0, s5
    beqz	s3, .LBB4_5
.LBB4_4:                                # %next.493
    lbu	a0, 1(s4)
    lbu	a1, 0(s4)
    lbu	a2, 5(s4)
    lbu	a3, 6(s4)
    lbu	a4, 7(s4)
    lbu	a5, 4(s4)
    lbu	a6, 2(s4)
    lbu	a7, 3(s4)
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
.LBB4_5:                                # %bb.chunk
                                        # =>This Inner Loop Header: Depth=1
    sub	s10, a0, s0
    srli	a0, s10, 8
    srli	a1, s10, 16
    srli	a2, s10, 24
    srli	a3, s10, 32
    srli	a4, s10, 40
    srli	a5, s10, 48
    srli	a6, s10, 56
    sb	a3, 4(s9)
    sb	a4, 5(s9)
    sb	a5, 6(s9)
    sb	a6, 7(s9)
    sb	s10, 0(s9)
    sb	a0, 1(s9)
    sb	a1, 2(s9)
    sb	a2, 3(s9)
    mv	a0, s2
    mv	a1, s8
    mv	a2, s9
    li	a3, 0
    call	asmx_render
    mv	a0, s2
    mv	a1, s7
    call	fputs
    mv	a1, a0
    li	a0, 1
    beq	a1, s6, .LBB4_16
# %bb.6:                                # %next.525
                                        #   in Loop: Header=BB4_5 Depth=1
    beqz	s1, .LBB4_12
# %bb.7:                                # %next.527
                                        #   in Loop: Header=BB4_5 Depth=1
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    add	a1, a1, s0
    mv	a0, s7
    mv	a2, s10
    mv	a3, s2
    call	asmx_emit_native_hex
    beqz	s3, .LBB4_16
# %bb.8:                                # %next.527
                                        #   in Loop: Header=BB4_5 Depth=1
    bnez	a0, .LBB4_16
# %bb.9:                                # %bb.pointer_value
                                        #   in Loop: Header=BB4_5 Depth=1
    lbu	a0, 24(s4)
    lbu	a1, 25(s4)
    lbu	a2, 26(s4)
    lbu	a3, 27(s4)
    lbu	a4, 28(s4)
    lbu	a5, 29(s4)
    lbu	a6, 30(s4)
    lbu	a7, 31(s4)
    sb	a0, 0(s9)
    sb	a1, 1(s9)
    sb	a2, 2(s9)
    sb	a3, 3(s9)
    sb	a4, 4(s9)
    sb	a5, 5(s9)
    sb	a6, 6(s9)
    sb	a7, 7(s9)
    lbu	a0, 20(s4)
    lbu	a1, 21(s4)
    lbu	a2, 22(s4)
    lbu	a3, 23(s4)
    lbu	a4, 16(s4)
    lbu	a5, 17(s4)
    lbu	a6, 18(s4)
    lbu	a7, 19(s4)
    sb	a0, 12(s9)
    sb	a1, 13(s9)
    sb	a2, 14(s9)
    sb	a3, 15(s9)
    sb	a4, 8(s9)
    sb	a5, 9(s9)
    sb	a6, 10(s9)
    sb	a7, 11(s9)
    lbu	a0, 9(s4)
    lbu	a1, 8(s4)
    lbu	a2, 10(s4)
    lbu	a3, 11(s4)
    lbu	a4, 13(s4)
    lbu	a5, 14(s4)
    lbu	a6, 15(s4)
    lbu	a7, 12(s4)
    slli	a0, a0, 8
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a4, a6, a5
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a3, a1, a0
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    beqz	a3, .LBB4_11
# %bb.10:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_5 Depth=1
    ld	a1, 8(sp)                       # 8-byte Folded Reload
.LBB4_11:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_5 Depth=1
    mv	a0, s2
    mv	a2, s9
    call	asmx_render
    mv	a0, s2
    j	.LBB4_13
.LBB4_12:                               # %bb.pointer
                                        #   in Loop: Header=BB4_5 Depth=1
    ld	a0, 16(sp)                      # 8-byte Folded Reload
    beqz	s3, .LBB4_15
.LBB4_13:                               # %bb.advance
                                        #   in Loop: Header=BB4_5 Depth=1
    mv	a1, s7
    call	fputs
    mv	a1, a0
    li	a0, 1
    beq	a1, s6, .LBB4_16
# %bb.14:                               # %next.585
                                        #   in Loop: Header=BB4_5 Depth=1
    lbu	a0, 1(s4)
    lbu	a1, 0(s4)
    lbu	a2, 5(s4)
    lbu	a3, 6(s4)
    lbu	a4, 7(s4)
    lbu	a5, 4(s4)
    lbu	a6, 2(s4)
    lbu	a7, 3(s4)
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
    add	s0, a0, s11
    addi	s4, s4, 32
    addi	s3, s3, -1
    mv	a0, s5
    bnez	s3, .LBB4_4
    j	.LBB4_5
.LBB4_15:
    li	a0, 0
.LBB4_16:                               # %bb.done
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
.Lfunc_end4:
    .size	native_reloc_list, .Lfunc_end4-native_reloc_list
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_relocated      # -- Begin function asmx_emit_native_relocated
    .p2align	1
    .type	asmx_emit_native_relocated,@function
asmx_emit_native_relocated:             # @asmx_emit_native_relocated
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -240
    .cfi_def_cfa_offset 240
    sd	ra, 232(sp)                     # 8-byte Folded Spill
    sd	s0, 224(sp)                     # 8-byte Folded Spill
    sd	s1, 216(sp)                     # 8-byte Folded Spill
    sd	s2, 208(sp)                     # 8-byte Folded Spill
    sd	s3, 200(sp)                     # 8-byte Folded Spill
    sd	s4, 192(sp)                     # 8-byte Folded Spill
    sd	s5, 184(sp)                     # 8-byte Folded Spill
    sd	s6, 176(sp)                     # 8-byte Folded Spill
    sd	s7, 168(sp)                     # 8-byte Folded Spill
    sd	s8, 160(sp)                     # 8-byte Folded Spill
    sd	s9, 152(sp)                     # 8-byte Folded Spill
    sd	s10, 144(sp)                    # 8-byte Folded Spill
    sd	s11, 136(sp)                    # 8-byte Folded Spill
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
    sd	a7, 128(sp)                     # 8-byte Folded Spill
    mv	s4, a6
    mv	s6, a5
    sd	a4, 120(sp)                     # 8-byte Folded Spill
    sd	a3, 112(sp)                     # 8-byte Folded Spill
    mv	s7, a2
    mv	s9, a1
    mv	s1, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a3, 3(s7)
    lbu	a4, 5(s7)
    slli	a0, a0, 8
    lbu	a5, 4(s7)
    lbu	a6, 6(s7)
    lbu	a7, 7(s7)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a4, a4, 8
    slli	a3, a3, 24
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    lbu	a5, 9(s7)
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    lbu	a2, 8(s7)
    lbu	a3, 10(s7)
    lbu	a4, 11(s7)
    slli	a5, a5, 8
    lbu	a6, 12(s7)
    lbu	a7, 13(s7)
    lbu	t0, 14(s7)
    lbu	t1, 15(s7)
    or	s3, a1, a0
    or	a2, a2, a5
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a0, a7, a6
    or	a1, t1, t0
    or	a3, a3, a2
    or	a0, a0, a1
    slli	a0, a0, 32
    li	a2, 2
    or	a0, a0, a3
    beq	s3, a2, .LBB5_2
# %bb.1:                                # %entry
    li	s2, 4
    j	.LBB5_3
.LBB5_2:
    li	s2, 8
.LBB5_3:                                # %entry
    lbu	a1, 25(s7)
    lbu	a3, 24(s7)
    lbu	a4, 29(s7)
    lbu	a5, 30(s7)
    lbu	a6, 31(s7)
    lbu	a7, 28(s7)
    lbu	t0, 26(s7)
    lbu	t1, 27(s7)
    slli	a1, a1, 8
    or	a1, a1, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a3, a3, a4
    or	a1, a1, a5
    slli	a3, a3, 32
    addi	a0, a0, -2
    or	a1, a1, a3
    bne	s3, a2, .LBB5_9
# %bb.4:                                # %bb.wide_machine
    li	a2, 61
    li	s5, 1
    blt	a2, a1, .LBB5_12
# %bb.5:                                # %bb.wide_machine
    li	a2, 21
    blt	a2, a1, .LBB5_19
# %bb.6:                                # %bb.wide_machine
    li	a2, 8
    beq	a1, a2, .LBB5_36
# %bb.7:                                # %bb.wide_machine
    li	a2, 21
    bne	a1, a2, .LBB5_35
# %bb.8:                                # %bb.powerpc
    li	s0, 0
    li	s10, 38
    j	.LBB5_25
.LBB5_9:                                # %next.619
    li	s0, 0
    li	a2, 39
    li	s5, 1
    blt	a2, a1, .LBB5_16
# %bb.10:                               # %next.619
    li	a2, 3
    beq	a1, a2, .LBB5_18
# %bb.11:                               # %next.619
    li	a2, 8
    beq	a1, a2, .LBB5_24
    j	.LBB5_35
.LBB5_12:                               # %bb.wide_machine
    li	a2, 242
    blt	a2, a1, .LBB5_22
# %bb.13:                               # %bb.wide_machine
    li	a2, 62
    beq	a1, a2, .LBB5_37
# %bb.14:                               # %bb.wide_machine
    li	a2, 183
    bne	a1, a2, .LBB5_35
# %bb.15:                               # %bb.arm64
    li	s0, 0
    li	s10, 257
    j	.LBB5_25
.LBB5_16:                               # %next.619
    li	a2, 243
    beq	a1, a2, .LBB5_18
# %bb.17:                               # %next.619
    li	a2, 40
    beq	a1, a2, .LBB5_24
    j	.LBB5_35
.LBB5_18:
    li	s10, 1
    j	.LBB5_25
.LBB5_19:                               # %bb.wide_machine
    li	s10, 22
    beq	a1, s10, .LBB5_38
# %bb.20:                               # %bb.wide_machine
    li	a2, 43
    bne	a1, a2, .LBB5_35
# %bb.21:                               # %bb.sparc
    li	s0, 0
    li	s10, 32
    j	.LBB5_25
.LBB5_22:                               # %bb.wide_machine
    li	a2, 243
    beq	a1, a2, .LBB5_24
# %bb.23:                               # %bb.wide_machine
    li	a2, 258
    bne	a1, a2, .LBB5_35
.LBB5_24:                               # %bb.arm_or_mips
    li	s0, 0
    li	s10, 2
.LBB5_25:                               # %bb.check_target
    seqz	s11, a0
    mv	a0, s4
    mv	a1, s2
    mv	a2, s11
    call	native_reloc_target
    li	s5, 1
    beqz	a0, .LBB5_35
# %bb.26:                               # %next.632
    lui	a0, 2
    addi	a0, a0, 216
    ld	s8, 128(sp)                     # 8-byte Folded Reload
    add	s8, s8, a0
    mv	a0, s1
    mv	a1, s9
    mv	a2, s7
    ld	a3, 120(sp)                     # 8-byte Folded Reload
    mv	a4, s8
    call	asmx_elf_section
    beqz	a0, .LBB5_35
# %bb.27:                               # %next.653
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
    li	s5, 1
    bne	a0, s5, .LBB5_35
# %bb.28:                               # %next.659
    addi	a4, s8, 80
    mv	a0, s1
    mv	a1, s9
    mv	a2, s7
    mv	a3, s6
    call	asmx_elf_section
    beqz	a0, .LBB5_35
# %bb.29:                               # %next.672
    lbu	a0, 89(s8)
    lbu	a1, 88(s8)
    lbu	a2, 93(s8)
    lbu	a3, 94(s8)
    lbu	a4, 95(s8)
    lbu	a5, 92(s8)
    lbu	a6, 90(s8)
    lbu	a7, 91(s8)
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
    li	a1, 9
    beq	a0, a1, .LBB5_31
# %bb.30:                               # %next.672
    li	a1, 4
    bne	a0, a1, .LBB5_35
.LBB5_31:                               # %next.683
    li	a1, 2
    bne	s3, a1, .LBB5_33
# %bb.32:                               # %next.683
    li	a1, 9
    beq	a0, a1, .LBB5_35
.LBB5_33:                               # %next.688
    lbu	a1, 153(s8)
    lbu	a2, 152(s8)
    lbu	a3, 154(s8)
    lbu	a4, 155(s8)
    lbu	a5, 157(s8)
    slli	a1, a1, 8
    or	a1, a1, a2
    lbu	a2, 156(s8)
    lbu	a6, 158(s8)
    lbu	a7, 159(s8)
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a5, a5, 8
    or	a2, a2, a5
    addi	a0, a0, -4
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a7, a6
    snez	a0, a0
    addi	a0, a0, -1
    or	a2, a2, a4
    slli	a4, s2, 1
    and	a0, a0, s2
    or	a1, a1, a3
    slli	a2, a2, 32
    add	a0, a0, a4
    or	a1, a1, a2
    bne	a1, a0, .LBB5_35
# %bb.34:                               # %next.703
    lbu	a1, 121(s8)
    lbu	a2, 120(s8)
    lbu	a3, 125(s8)
    lbu	a4, 126(s8)
    lbu	a5, 127(s8)
    lbu	a6, 124(s8)
    lbu	a7, 122(s8)
    lbu	t0, 123(s8)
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
    divu	s6, a1, a0
    mul	a0, s6, a0
    sub	a1, a1, a0
    beqz	a1, .LBB5_39
.LBB5_35:                               # %common.ret
    mv	a0, s5
    ld	ra, 232(sp)                     # 8-byte Folded Reload
    ld	s0, 224(sp)                     # 8-byte Folded Reload
    ld	s1, 216(sp)                     # 8-byte Folded Reload
    ld	s2, 208(sp)                     # 8-byte Folded Reload
    ld	s3, 200(sp)                     # 8-byte Folded Reload
    ld	s4, 192(sp)                     # 8-byte Folded Reload
    ld	s5, 184(sp)                     # 8-byte Folded Reload
    ld	s6, 176(sp)                     # 8-byte Folded Reload
    ld	s7, 168(sp)                     # 8-byte Folded Reload
    ld	s8, 160(sp)                     # 8-byte Folded Reload
    ld	s9, 152(sp)                     # 8-byte Folded Reload
    ld	s10, 144(sp)                    # 8-byte Folded Reload
    ld	s11, 136(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 240
    .cfi_def_cfa_offset 0
    ret
.LBB5_36:                               # %bb.mips64
    .cfi_restore_state
    snez	s0, a0
    li	s10, 18
    j	.LBB5_25
.LBB5_37:
    li	s0, 0
    li	s10, 1
    j	.LBB5_25
.LBB5_38:                               # %bb.s390x
    li	s0, 0
    j	.LBB5_25
.LBB5_39:                               # %next.710
    lbu	a0, 129(s8)
    lbu	a1, 128(s8)
    lbu	a2, 133(s8)
    lbu	a3, 134(s8)
    lbu	a4, 135(s8)
    lbu	a5, 132(s8)
    lbu	a6, 130(s8)
    lbu	a7, 131(s8)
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
    addi	a4, s8, 160
    or	a3, a2, a0
    mv	a0, s1
    mv	a1, s9
    mv	a2, s7
    call	asmx_elf_section
    beqz	a0, .LBB5_35
# %bb.40:                               # %next.728
    lbu	a0, 169(s8)
    lbu	a1, 168(s8)
    lbu	a2, 173(s8)
    lbu	a3, 174(s8)
    lbu	a4, 175(s8)
    lbu	a5, 172(s8)
    lbu	a6, 170(s8)
    lbu	a7, 171(s8)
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
    or	a2, a2, a0
    li	a0, 2
    bne	a2, a0, .LBB5_35
# %bb.41:                               # %next.734
    lbu	a1, 233(s8)
    lbu	a2, 232(s8)
    lbu	a3, 237(s8)
    lbu	a4, 238(s8)
    lbu	a5, 239(s8)
    lbu	a6, 236(s8)
    lbu	a7, 234(s8)
    lbu	t0, 235(s8)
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
    beq	s3, a0, .LBB5_43
# %bb.42:                               # %next.734
    li	a0, 16
    j	.LBB5_44
.LBB5_43:
    li	a0, 24
.LBB5_44:                               # %next.734
    bne	a1, a0, .LBB5_35
# %bb.45:                               # %next.743
    lbu	a0, 209(s8)
    lbu	a1, 208(s8)
    lbu	a2, 213(s8)
    lbu	a3, 214(s8)
    lbu	a4, 215(s8)
    lbu	a5, 212(s8)
    lbu	a6, 210(s8)
    lbu	a7, 211(s8)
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
    addi	a4, s8, 240
    or	a3, a2, a0
    mv	a0, s1
    mv	a1, s9
    mv	a2, s7
    call	asmx_elf_section
    beqz	a0, .LBB5_35
# %bb.46:                               # %next.758
    lbu	a0, 249(s8)
    lbu	a1, 248(s8)
    lbu	a2, 253(s8)
    lbu	a3, 254(s8)
    lbu	a4, 255(s8)
    lbu	a5, 252(s8)
    lbu	a6, 250(s8)
    lbu	a7, 251(s8)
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
    li	a1, 3
    bne	a0, a1, .LBB5_35
# %bb.47:                               # %next.764
    li	a1, 32
    mv	a0, s6
    call	calloc
    beqz	a0, .LBB5_35
# %bb.48:                               # %next.770
    mv	s9, a0
    lbu	a0, 57(s7)
    lbu	a1, 56(s7)
    lbu	a2, 61(s7)
    lbu	a3, 62(s7)
    lbu	a4, 63(s7)
    lbu	a5, 60(s7)
    lbu	a6, 58(s7)
    lbu	a7, 59(s7)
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
    or	a2, a2, a0
    mv	a0, s1
    mv	a1, s8
    ld	a3, 112(sp)                     # 8-byte Folded Reload
    mv	a4, s4
    mv	a5, s9
    mv	a6, s10
    mv	a7, s2
    sd	s11, 0(sp)
    sd	s0, 8(sp)
    call	native_reloc_unpack
    li	s5, 1
    bnez	a0, .LBB5_55
# %bb.49:                               # %next.795
    sd	s6, 104(sp)                     # 8-byte Folded Spill
    lbu	a0, 1(s4)
    lbu	a1, 2(s4)
    lbu	a2, 3(s4)
    lbu	a3, 0(s4)
    lbu	a4, 4(s4)
    lbu	a5, 5(s4)
    lbu	a6, 6(s4)
    lbu	a7, 7(s4)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a0, a0, a3
    or	a1, a1, a2
    ld	a2, 240(sp)
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a3, a7, a6
    lui	s6, 2
    or	a3, a3, a4
    or	a0, a0, a1
    slli	a3, a3, 32
    ld	a1, 128(sp)                     # 8-byte Folded Reload
    add	s6, s6, a1
    or	a0, a0, a3
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    beqz	a2, .LBB5_51
# %bb.50:                               # %next.795
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(reloc_global)
    ld	a3, %pcrel_lo(.Lpcrel_hi17)(a0)
    j	.LBB5_52
.LBB5_51:
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(reloc_constant)
    ld	a3, %pcrel_lo(.Lpcrel_hi16)(a0)
.LBB5_52:                               # %next.795
    lbu	a0, 36(s8)
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    lbu	a0, 37(s8)
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    lbu	a0, 38(s8)
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    lbu	a0, 39(s8)
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    lbu	a0, 32(s8)
    sd	a0, 88(sp)                      # 8-byte Folded Spill
    lbu	a0, 33(s8)
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    lbu	a0, 34(s8)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    lbu	s10, 35(s8)
    lbu	a0, 44(s8)
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    lbu	s0, 45(s8)
    lbu	s3, 46(s8)
    lbu	s4, 47(s8)
    lbu	a0, 40(s8)
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    lbu	a0, 41(s8)
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    lbu	a0, 42(s8)
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    lbu	s11, 43(s8)
    ld	t0, 120(sp)                     # 8-byte Folded Reload
    srli	a0, t0, 56
    srli	a1, t0, 48
    srli	a2, t0, 40
    srli	a4, t0, 32
    srli	a5, t0, 24
    srli	a6, t0, 16
    srli	a7, t0, 8
    sb	t0, 0(s6)
    sb	a7, 1(s6)
    sb	a6, 2(s6)
    sb	a5, 3(s6)
    sb	a4, 4(s6)
    sb	a2, 5(s6)
    sb	a1, 6(s6)
    sb	a0, 7(s6)
.Lpcrel_hi18:
    auipc	a0, %got_pcrel_hi(reloc_section_header)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a0)
    ld	s7, 128(sp)                     # 8-byte Folded Reload
    mv	a0, s7
    mv	a2, s6
    call	asmx_render
    mv	a0, s7
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB5_55
# %bb.53:                               # %next.832
    ld	a0, 64(sp)                      # 8-byte Folded Reload
    slli	a0, a0, 8
    ld	a1, 56(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 16
    ld	a2, 48(sp)                      # 8-byte Folded Reload
    slli	a2, a2, 24
    ld	a3, 40(sp)                      # 8-byte Folded Reload
    slli	a3, a3, 8
    ld	s7, 32(sp)                      # 8-byte Folded Reload
    slli	s7, s7, 16
    slli	s10, s10, 24
    ld	a4, 96(sp)                      # 8-byte Folded Reload
    or	a0, a0, a4
    or	a1, a1, a2
    slli	s0, s0, 8
    slli	s3, s3, 16
    slli	s4, s4, 24
    ld	a2, 88(sp)                      # 8-byte Folded Reload
    or	a2, a2, a3
    or	a3, s10, s7
    or	a0, a0, a1
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    slli	a1, a1, 8
    ld	a4, 16(sp)                      # 8-byte Folded Reload
    slli	a4, a4, 16
    slli	s11, s11, 24
    ld	a5, 72(sp)                      # 8-byte Folded Reload
    or	a5, a5, s0
    or	a6, s4, s3
    or	a2, a2, a3
    slli	a0, a0, 32
    ld	a3, 80(sp)                      # 8-byte Folded Reload
    or	a1, a1, a3
    or	a3, s11, a4
    or	a4, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a4, a4, 32
    or	s3, a4, a1
    add	s1, s1, a0
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    mv	a1, s1
    mv	a2, s3
    mv	a3, s9
    ld	a4, 104(sp)                     # 8-byte Folded Reload
    ld	a5, 128(sp)                     # 8-byte Folded Reload
    li	a6, 0
    mv	a7, s2
    call	native_reloc_list
    beqz	a0, .LBB5_56
.LBB5_54:
    mv	s5, a0
.LBB5_55:                               # %bb.release
    mv	a0, s9
    call	free
    j	.LBB5_35
.LBB5_56:                               # %next.850
.Lpcrel_hi19:
    auipc	a0, %got_pcrel_hi(reloc_list_bridge)
    ld	a0, %pcrel_lo(.Lpcrel_hi19)(a0)
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB5_55
# %bb.57:                               # %next.858
    li	a6, 1
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    mv	a1, s1
    mv	a2, s3
    mv	a3, s9
    ld	a4, 104(sp)                     # 8-byte Folded Reload
    ld	a5, 128(sp)                     # 8-byte Folded Reload
    mv	a7, s2
    li	s5, 1
    call	native_reloc_list
    bnez	a0, .LBB5_54
# %bb.58:                               # %next.876
    lbu	a0, 65(s8)
    lbu	a1, 64(s8)
    lbu	a2, 69(s8)
    lbu	a3, 70(s8)
    lbu	a4, 71(s8)
    lbu	a5, 68(s8)
    lbu	a6, 66(s8)
    lbu	a7, 67(s8)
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
    seqz	a1, a0
    add	a0, a0, a1
    addi	a1, a0, -1
    and	a1, a1, a0
    bnez	a1, .LBB5_55
# %bb.59:                               # %next.888
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 4(s6)
    sb	a5, 5(s6)
    sb	a6, 6(s6)
    sb	a7, 7(s6)
    sb	a0, 0(s6)
    sb	a1, 1(s6)
    sb	a2, 2(s6)
    sb	a3, 3(s6)
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(reloc_list_finish)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    ld	s0, 128(sp)                     # 8-byte Folded Reload
    mv	a0, s0
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	a0, s0
    ld	a1, 112(sp)                     # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	s5, a0
    j	.LBB5_55
.Lfunc_end5:
    .size	asmx_emit_native_relocated, .Lfunc_end5-asmx_emit_native_relocated
    .cfi_endproc
                                        # -- End function
    .type	reloc_targets64_le,@object      # @reloc_targets64_le
    .section	.rodata,"a",@progbits
    .globl	reloc_targets64_le
reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"
    .size	reloc_targets64_le, 63

    .type	reloc_targets64_be,@object      # @reloc_targets64_be
    .globl	reloc_targets64_be
reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"
    .size	reloc_targets64_be, 51

    .type	reloc_targets32_le,@object      # @reloc_targets32_le
    .globl	reloc_targets32_le
reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"
    .size	reloc_targets32_le, 67

    .type	reloc_targets32_be,@object      # @reloc_targets32_be
    .globl	reloc_targets32_be
reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"
    .size	reloc_targets32_be, 42

    .type	reloc_other_targets,@object     # @reloc_other_targets
    .globl	reloc_other_targets
reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"
    .size	reloc_other_targets, 173

    .type	reloc_wrong_target,@object      # @reloc_wrong_target
    .globl	reloc_wrong_target
reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"
    .size	reloc_wrong_target, 77

    .type	reloc_wrong_target_be,@object   # @reloc_wrong_target_be
    .globl	reloc_wrong_target_be
reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"
    .size	reloc_wrong_target_be, 74

    .type	reloc_wrong_target32_le,@object # @reloc_wrong_target32_le
    .globl	reloc_wrong_target32_le
reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"
    .size	reloc_wrong_target32_le, 77

    .type	reloc_wrong_target32_be,@object # @reloc_wrong_target32_be
    .globl	reloc_wrong_target32_be
reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"
    .size	reloc_wrong_target32_be, 74

    .type	reloc_x32,@object               # @reloc_x32
    .globl	reloc_x32
reloc_x32:
    .asciz	"x32"
    .size	reloc_x32, 4

    .type	reloc_ilp32,@object             # @reloc_ilp32
    .globl	reloc_ilp32
reloc_ilp32:
    .asciz	"ilp32"
    .size	reloc_ilp32, 6

    .type	reloc_section_header,@object    # @reloc_section_header
    .globl	reloc_section_header
reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "
    .size	reloc_section_header, 31

    .type	reloc_global,@object            # @reloc_global
    .globl	reloc_global
reloc_global:
    .asciz	"global"
    .size	reloc_global, 7

    .type	reloc_constant,@object          # @reloc_constant
    .globl	reloc_constant
reloc_constant:
    .asciz	"constant"
    .size	reloc_constant, 9

    .type	reloc_bytes_type,@object        # @reloc_bytes_type
    .globl	reloc_bytes_type
reloc_bytes_type:
    .asciz	"[#0 x i8]"
    .size	reloc_bytes_type, 10

    .type	reloc_bytes_value,@object       # @reloc_bytes_value
    .globl	reloc_bytes_value
reloc_bytes_value:
    .asciz	"[#0 x i8] "
    .size	reloc_bytes_value, 11

    .type	reloc_pointer_type,@object      # @reloc_pointer_type
    .globl	reloc_pointer_type
reloc_pointer_type:
    .asciz	", ptr, "
    .size	reloc_pointer_type, 8

    .type	reloc_pointer_named,@object     # @reloc_pointer_named
    .globl	reloc_pointer_named
reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "
    .size	reloc_pointer_named, 44

    .type	reloc_pointer_section,@object   # @reloc_pointer_section
    .globl	reloc_pointer_section
reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "
    .size	reloc_pointer_section, 54

    .type	reloc_list_bridge,@object       # @reloc_list_bridge
    .globl	reloc_list_bridge
reloc_list_bridge:
    .asciz	" }> <{ "
    .size	reloc_list_bridge, 8

    .type	reloc_list_finish,@object       # @reloc_list_finish
    .globl	reloc_list_finish
reloc_list_finish:
    .asciz	" }>, align #0\n"
    .size	reloc_list_finish, 15

    .section	".note.GNU-stack","",@progbits
