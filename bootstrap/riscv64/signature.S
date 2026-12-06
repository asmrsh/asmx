    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_type                       # -- Begin function asmx_type
    .p2align	1
    .type	asmx_type,@function
asmx_type:                              # @asmx_type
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
    mv	s1, a0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(signature_types)
    ld	s2, %pcrel_lo(.Lpcrel_hi0)(a0)
    li	s0, 1
.LBB0_1:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB0_4
# %bb.2:                                # %next.12
                                        #   in Loop: Header=BB0_1 Depth=1
    lbu	a0, 8(s2)
    addi	s2, s2, 8
    addi	s0, s0, 1
    bnez	a0, .LBB0_1
# %bb.3:
    li	s0, 0
.LBB0_4:                                # %common.ret
    mv	a0, s0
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
.Lfunc_end0:
    .size	asmx_type, .Lfunc_end0-asmx_type
    .cfi_endproc
                                        # -- End function
    .globl	asmx_type_name                  # -- Begin function asmx_type_name
    .p2align	1
    .type	asmx_type_name,@function
asmx_type_name:                         # @asmx_type_name
# %bb.0:                                # %entry
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(signature_types)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    addi	a0, a0, -1
    sltiu	a2, a0, 18
    slli	a0, a0, 3
    add	a0, a0, a1
    neg	a1, a2
    and	a0, a0, a1
    ret
.Lfunc_end1:
    .size	asmx_type_name, .Lfunc_end1-asmx_type_name
                                        # -- End function
    .globl	asmx_is_identifier              # -- Begin function asmx_is_identifier
    .p2align	1
    .type	asmx_is_identifier,@function
asmx_is_identifier:                     # @asmx_is_identifier
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    mv	s0, a0
    lbu	a0, 0(a0)
    call	asmx_character_classes
    andi	a0, a0, 2
    beqz	a0, .LBB2_5
# %bb.1:                                # %bb.scan.preheader
    addi	s0, s0, 1
.LBB2_2:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s0)
    beqz	a0, .LBB2_4
# %bb.3:                                # %next.51
                                        #   in Loop: Header=BB2_2 Depth=1
    call	asmx_character_classes
    andi	a0, a0, 3
    addi	s0, s0, 1
    bnez	a0, .LBB2_2
    j	.LBB2_5
.LBB2_4:
    li	a0, 1
.LBB2_5:                                # %common.ret
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	asmx_is_identifier, .Lfunc_end2-asmx_is_identifier
    .cfi_endproc
                                        # -- End function
    .globl	native_signature_skip           # -- Begin function native_signature_skip
    .p2align	1
    .type	native_signature_skip,@function
native_signature_skip:                  # @native_signature_skip
# %bb.0:                                # %entry
    li	a1, 5
    li	a2, 32
    j	.LBB3_2
.LBB3_1:                                # %next.74
                                        #   in Loop: Header=BB3_2 Depth=1
    addi	a0, a0, 1
.LBB3_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    addi	a4, a3, -9
    bltu	a4, a1, .LBB3_1
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB3_2 Depth=1
    beq	a3, a2, .LBB3_1
# %bb.4:                                # %bb.done
    ret
.Lfunc_end3:
    .size	native_signature_skip, .Lfunc_end3-native_signature_skip
                                        # -- End function
    .globl	native_signature_word           # -- Begin function native_signature_word
    .p2align	1
    .type	native_signature_word,@function
native_signature_word:                  # @native_signature_word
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
    lbu	s2, 0(a0)
    mv	s1, a1
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_16
# %bb.1:                                # %next.90.preheader
    sb	s2, 0(s1)
    lbu	s2, 1(s0)
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_9
# %bb.2:                                # %next.90.1
    sb	s2, 1(s1)
    lbu	s2, 2(s0)
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_10
# %bb.3:                                # %next.90.2
    sb	s2, 2(s1)
    lbu	s2, 3(s0)
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_11
# %bb.4:                                # %next.90.3
    sb	s2, 3(s1)
    lbu	s2, 4(s0)
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_12
# %bb.5:                                # %next.90.4
    sb	s2, 4(s1)
    lbu	s2, 5(s0)
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_13
# %bb.6:                                # %next.90.5
    sb	s2, 5(s1)
    lbu	s2, 6(s0)
    mv	a0, s2
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_14
# %bb.7:                                # %next.90.6
    sb	s2, 6(s1)
    lbu	a0, 7(s0)
    call	asmx_character_classes
    andi	a0, a0, 3
    beqz	a0, .LBB4_15
# %bb.8:
    li	s0, 0
    j	.LBB4_17
.LBB4_9:
    addi	s0, s0, 1
    li	a0, 1
    j	.LBB4_16
.LBB4_10:
    addi	s0, s0, 2
    li	a0, 2
    j	.LBB4_16
.LBB4_11:
    addi	s0, s0, 3
    li	a0, 3
    j	.LBB4_16
.LBB4_12:
    addi	s0, s0, 4
    li	a0, 4
    j	.LBB4_16
.LBB4_13:
    addi	s0, s0, 5
    li	a0, 5
    j	.LBB4_16
.LBB4_14:
    addi	s0, s0, 6
    li	a0, 6
    j	.LBB4_16
.LBB4_15:
    addi	s0, s0, 7
    li	a0, 7
.LBB4_16:                               # %bb.done
    add	a0, a0, s1
    sb	zero, 0(a0)
.LBB4_17:                               # %common.ret
    mv	a0, s0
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
    .size	native_signature_word, .Lfunc_end4-native_signature_word
    .cfi_endproc
                                        # -- End function
    .globl	asmx_parse_native_contract      # -- Begin function asmx_parse_native_contract
    .p2align	1
    .type	asmx_parse_native_contract,@function
asmx_parse_native_contract:             # @asmx_parse_native_contract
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
    mv	s1, a2
    mv	s0, a1
    li	a1, 5
    li	a2, 32
    j	.LBB5_2
.LBB5_1:                                # %next.74.i
                                        #   in Loop: Header=BB5_2 Depth=1
    addi	a0, a0, 1
.LBB5_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    addi	a4, a3, -9
    bltu	a4, a1, .LBB5_1
# %bb.3:                                # %bb.next.i
                                        #   in Loop: Header=BB5_2 Depth=1
    beq	a3, a2, .LBB5_1
# %bb.4:                                # %native_signature_skip.exit
    mv	a1, s1
    call	native_signature_word
    beqz	a0, .LBB5_42
# %bb.5:                                # %next.5.i.preheader
    mv	s2, a0
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(signature_types)
    ld	s3, %pcrel_lo(.Lpcrel_hi2)(a0)
    li	s4, 1
.LBB5_6:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s3
    call	asmx_streq
    bnez	a0, .LBB5_8
# %bb.7:                                # %next.12.i
                                        #   in Loop: Header=BB5_6 Depth=1
    lbu	a0, 8(s3)
    addi	s3, s3, 8
    addi	s4, s4, 1
    bnez	a0, .LBB5_6
    j	.LBB5_42
.LBB5_8:                                # %asmx_type.exit
    beqz	s4, .LBB5_42
# %bb.9:                                # %next.127
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 20(s0)
    sb	a4, 21(s0)
    sb	a5, 22(s0)
    sb	a6, 23(s0)
    sb	s4, 16(s0)
    sb	a0, 17(s0)
    sb	a1, 18(s0)
    sb	a2, 19(s0)
    li	a0, 5
    li	a1, 32
    j	.LBB5_11
.LBB5_10:                               # %next.74.i37
                                        #   in Loop: Header=BB5_11 Depth=1
    addi	s2, s2, 1
.LBB5_11:                               # %bb.next.i32
                                        # =>This Inner Loop Header: Depth=1
    lbu	a2, 0(s2)
    addi	a3, a2, -9
    bltu	a3, a0, .LBB5_10
# %bb.12:                               # %bb.next.i32
                                        #   in Loop: Header=BB5_11 Depth=1
    beq	a2, a1, .LBB5_10
# %bb.13:                               # %bb.next.i32
    li	a0, 40
    bne	a2, a0, .LBB5_42
# %bb.14:                               # %bb.next.i40.preheader
    addi	a0, s2, 1
    li	a1, 5
    li	a2, 32
    j	.LBB5_16
.LBB5_15:                               # %bb.next.i40.backedge
                                        #   in Loop: Header=BB5_16 Depth=1
    addi	a0, a0, 1
.LBB5_16:                               # %bb.next.i40
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    addi	a4, a3, -9
    bltu	a4, a1, .LBB5_15
# %bb.17:                               # %bb.next.i40
                                        #   in Loop: Header=BB5_16 Depth=1
    beq	a3, a2, .LBB5_15
# %bb.18:                               # %bb.next.i40
    li	s4, 0
    li	s5, 41
    bne	a3, s5, .LBB5_25
.LBB5_19:                               # %bb.close
    addi	a0, a0, 1
    li	a1, 5
    li	a2, 32
    j	.LBB5_21
.LBB5_20:                               # %bb.next.i78.backedge
                                        #   in Loop: Header=BB5_21 Depth=1
    addi	a0, a0, 1
.LBB5_21:                               # %bb.next.i78
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    addi	a4, a3, -9
    bltu	a4, a1, .LBB5_20
# %bb.22:                               # %bb.next.i78
                                        #   in Loop: Header=BB5_21 Depth=1
    beq	a3, a2, .LBB5_20
# %bb.23:                               # %bb.next.i78
    bnez	a3, .LBB5_42
# %bb.24:                               # %next.205
    srli	a0, s4, 8
    srli	a1, s4, 16
    srli	a2, s4, 24
    srli	a3, s4, 32
    srli	a4, s4, 40
    srli	a5, s4, 48
    srli	a6, s4, 56
    sb	a3, 4(s0)
    sb	a4, 5(s0)
    sb	a5, 6(s0)
    sb	a6, 7(s0)
    sb	s4, 0(s0)
    sb	a0, 1(s0)
    sb	a1, 2(s0)
    sb	a2, 3(s0)
    li	a1, 1
    j	.LBB5_43
.LBB5_25:                               # %bb.parameter.preheader
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(signature_types)
    ld	s6, %pcrel_lo(.Lpcrel_hi3)(a1)
    li	s7, 6
    li	s8, 5
    li	s9, 32
    li	s10, 44
.LBB5_26:                               # %next.154
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_28 Depth 2
                                        #     Child Loop BB5_34 Depth 2
                                        #     Child Loop BB5_39 Depth 2
    mv	a1, s1
    call	native_signature_word
    beqz	a0, .LBB5_42
# %bb.27:                               # %next.5.i48.preheader
                                        #   in Loop: Header=BB5_26 Depth=1
    mv	s2, a0
    li	s11, 1
    mv	s3, s6
.LBB5_28:                               # %next.5.i48
                                        #   Parent Loop BB5_26 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	a0, s1
    mv	a1, s3
    call	asmx_streq
    li	a1, 0
    bnez	a0, .LBB5_30
# %bb.29:                               # %next.12.i54
                                        #   in Loop: Header=BB5_28 Depth=2
    lbu	a0, 8(s3)
    addi	s3, s3, 8
    addi	s11, s11, 1
    bnez	a0, .LBB5_28
    j	.LBB5_43
.LBB5_30:                               # %asmx_type.exit61
                                        #   in Loop: Header=BB5_26 Depth=1
    beqz	s11, .LBB5_43
# %bb.31:                               # %asmx_type.exit61
                                        #   in Loop: Header=BB5_26 Depth=1
    beq	s11, s7, .LBB5_43
# %bb.32:                               # %next.170
                                        #   in Loop: Header=BB5_26 Depth=1
    add	a0, s0, s4
    addi	s4, s4, 1
    sb	s11, 24(a0)
    addi	a0, s2, 1
    j	.LBB5_34
.LBB5_33:                               # %next.74.i67
                                        #   in Loop: Header=BB5_34 Depth=2
    addi	s2, s2, 1
    addi	a0, a0, 1
.LBB5_34:                               # %bb.next.i62
                                        #   Parent Loop BB5_26 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a1, 0(s2)
    addi	a2, a1, -9
    bltu	a2, s8, .LBB5_33
# %bb.35:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_34 Depth=2
    beq	a1, s9, .LBB5_33
# %bb.36:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_26 Depth=1
    beq	a1, s5, .LBB5_44
# %bb.37:                               # %bb.next.i62
                                        #   in Loop: Header=BB5_26 Depth=1
    beq	a1, s10, .LBB5_39
    j	.LBB5_42
.LBB5_38:                               # %bb.next.i70.backedge
                                        #   in Loop: Header=BB5_39 Depth=2
    addi	a0, a0, 1
.LBB5_39:                               # %bb.next.i70
                                        #   Parent Loop BB5_26 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a1, 0(a0)
    addi	a2, a1, -9
    bltu	a2, s8, .LBB5_38
# %bb.40:                               # %bb.next.i70
                                        #   in Loop: Header=BB5_39 Depth=2
    beq	a1, s9, .LBB5_38
# %bb.41:                               # %bb.parameter.loopexit
                                        #   in Loop: Header=BB5_26 Depth=1
    li	a1, 0
    li	a2, 8
    bne	s4, a2, .LBB5_26
    j	.LBB5_43
.LBB5_42:                               # %common.ret.loopexit167
    li	a1, 0
.LBB5_43:                               # %common.ret
    mv	a0, a1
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
.LBB5_44:
    .cfi_restore_state
    mv	a0, s2
    j	.LBB5_19
.Lfunc_end5:
    .size	asmx_parse_native_contract, .Lfunc_end5-asmx_parse_native_contract
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_word_contract       # -- Begin function asmx_native_word_contract
    .p2align	1
    .type	asmx_native_word_contract,@function
asmx_native_word_contract:              # @asmx_native_word_contract
# %bb.0:                                # %entry
    lbu	a2, 17(a0)
    lbu	a3, 16(a0)
    lbu	a4, 21(a0)
    lbu	a5, 22(a0)
    lbu	a6, 23(a0)
    lbu	a7, 20(a0)
    lbu	t0, 18(a0)
    lbu	t1, 19(a0)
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
    or	a4, a3, a2
    li	a2, 1
    beqz	a4, .LBB6_17
# %bb.1:                                # %next.216
    li	a3, 11
    beq	a1, a3, .LBB6_9
# %bb.2:                                # %next.216
    li	a3, 16
    bne	a1, a3, .LBB6_18
# %bb.3:                                # %bb.sparc_result
    li	a1, 6
    bltu	a1, a4, .LBB6_32
# %bb.4:                                # %next.347
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	t1, 3(a0)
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
    bltu	a1, a2, .LBB6_32
# %bb.5:                                # %bb.sparc_parameter.preheader
    beqz	a2, .LBB6_17
# %bb.6:                                # %next.358.preheader
    addi	a0, a0, 24
    li	a1, 6
.LBB6_7:                                # %next.358
                                        # =>This Inner Loop Header: Depth=1
    lbu	a3, 0(a0)
    bgeu	a3, a1, .LBB6_32
# %bb.8:                                # %bb.sparc_parameter
                                        #   in Loop: Header=BB6_7 Depth=1
    addi	a2, a2, -1
    addi	a0, a0, 1
    bnez	a2, .LBB6_7
    j	.LBB6_17
.LBB6_9:                                # %bb.rv32_result
    li	a1, 6
    li	a2, 0
    bltu	a1, a4, .LBB6_33
# %bb.10:                               # %bb.rv32_result
    li	a1, 70
    srl	a1, a1, a4
    andi	a1, a1, 1
    beqz	a1, .LBB6_33
# %bb.11:                               # %next.276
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
    or	a1, a1, a2
    beqz	a1, .LBB6_17
# %bb.12:                               # %next.283.preheader
    li	a2, 0
    addi	a0, a0, 24
    li	a3, 3
    li	a4, 8
.LBB6_13:                               # %next.283
                                        # =>This Inner Loop Header: Depth=1
    lbu	a5, 0(a0)
    bltu	a3, a5, .LBB6_32
# %bb.14:                               # %next.292
                                        #   in Loop: Header=BB6_13 Depth=1
    addi	a5, a5, -1
    seqz	a5, a5
    add	a2, a2, a5
    addi	a2, a2, 1
    bltu	a4, a2, .LBB6_32
# %bb.15:                               # %bb.rv32_parameter
                                        #   in Loop: Header=BB6_13 Depth=1
    addi	a1, a1, -1
    addi	a0, a0, 1
    bnez	a1, .LBB6_13
# %bb.16:
    li	a0, 1
    ret
.LBB6_17:
    li	a0, 1
    ret
.LBB6_18:                               # %next.224
    andi	a3, a1, -2
    li	a5, 14
    bne	a3, a5, .LBB6_25
# %bb.19:                               # %bb.o32_result
    andi	a4, a4, -5
    li	a1, 2
    bne	a4, a1, .LBB6_32
# %bb.20:                               # %next.314
    lbu	a1, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	t1, 3(a0)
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
    or	a1, a1, a3
    li	a3, 4
    bltu	a3, a1, .LBB6_32
# %bb.21:                               # %bb.o32_parameter.preheader
    beqz	a1, .LBB6_33
# %bb.22:                               # %next.325.preheader
    addi	a0, a0, 24
    li	a3, 2
.LBB6_23:                               # %next.325
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a0)
    andi	a4, a4, 254
    bne	a4, a3, .LBB6_32
# %bb.24:                               # %bb.o32_parameter
                                        #   in Loop: Header=BB6_23 Depth=1
    addi	a1, a1, -1
    addi	a0, a0, 1
    bnez	a1, .LBB6_23
    j	.LBB6_33
.LBB6_25:                               # %next.230
    li	a2, 3
    bltu	a2, a1, .LBB6_32
# %bb.26:                               # %next.234
    li	a2, 2
    beq	a1, a2, .LBB6_28
# %bb.27:                               # %next.234
    li	a3, 6
    j	.LBB6_29
.LBB6_28:
    li	a3, 12
.LBB6_29:                               # %next.234
    li	a2, 1
    bne	a1, a2, .LBB6_31
# %bb.30:                               # %next.234
    li	a3, 18
.LBB6_31:                               # %next.234
    bgeu	a3, a4, .LBB6_34
.LBB6_32:
    li	a2, 0
.LBB6_33:                               # %common.ret
    mv	a0, a2
    ret
.LBB6_34:                               # %next.248
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    lbu	a4, 5(a0)
    lbu	a5, 6(a0)
    lbu	a6, 7(a0)
    lbu	a7, 4(a0)
    lbu	t0, 2(a0)
    lbu	t1, 3(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a4, a7
    or	a4, a6, a5
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a5, t1, t0
    or	a2, a2, a4
    or	a1, a1, a5
    slli	a2, a2, 32
    or	a1, a1, a2
    li	a2, 1
    beqz	a1, .LBB6_33
# %bb.35:                               # %next.255.preheader
    addi	a0, a0, 24
.LBB6_36:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(a0)
    bltu	a3, a4, .LBB6_32
# %bb.37:                               # %bb.parameter
                                        #   in Loop: Header=BB6_36 Depth=1
    addi	a1, a1, -1
    addi	a0, a0, 1
    bnez	a1, .LBB6_36
    j	.LBB6_33
.Lfunc_end6:
    .size	asmx_native_word_contract, .Lfunc_end6-asmx_native_word_contract
                                        # -- End function
    .globl	asmx_native_extern_line         # -- Begin function asmx_native_extern_line
    .p2align	1
    .type	asmx_native_extern_line,@function
asmx_native_extern_line:                # @asmx_native_extern_line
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
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    .cfi_offset s7, -72
    .cfi_remember_state
    mv	s1, a2
    mv	s0, a1
    addi	a3, a2, 40
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(native_extern_open)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    mv	a2, s0
    call	asmx_render
    lbu	a1, 1(s1)
    lbu	a2, 0(s1)
    lbu	a3, 2(s1)
    lbu	a4, 3(s1)
    lbu	a5, 5(s1)
    lbu	a6, 6(s1)
    lbu	a7, 7(s1)
    lbu	t0, 4(s1)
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
    lbu	a3, 16(s1)
    lbu	a4, 17(s1)
    lbu	a5, 20(s1)
    lbu	a6, 21(s1)
    lbu	a7, 22(s1)
    lbu	t0, 23(s1)
    or	s5, a2, a1
    lbu	a1, 18(s1)
    lbu	a2, 19(s1)
    slli	a4, a4, 8
    or	a3, a3, a4
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a4, a6, a5
    or	a5, t0, a7
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	a1, a1, a2
    or	a4, a4, a5
    or	a1, a1, a3
    slli	a4, a4, 32
    or	s4, a4, a1
    beqz	s5, .LBB7_5
# %bb.1:                                # %bb.type.peel
    beqz	s4, .LBB7_3
# %bb.2:                                # %next.409.peel
    lbu	a1, 24(s1)
    slli	a1, a1, 3
    addi	a3, a1, -8
    j	.LBB7_4
.LBB7_3:
    li	a3, 0
.LBB7_4:                                # %bb.render.peel
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(signature_types)
    ld	s6, %pcrel_lo(.Lpcrel_hi5)(a1)
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    add	a3, a3, s6
    sb	zero, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(native_extern_parameter)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    mv	a2, s0
    call	asmx_render
    li	s7, 1
    bne	s5, s7, .LBB7_6
.LBB7_5:                                # %bb.finish
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(signature_types)
.Lpcrel_hi10:
    auipc	a2, %got_pcrel_hi(native_extern_end)
    ld	a3, %pcrel_lo(.Lpcrel_hi9)(a1)
    snez	a4, s4
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a2)
    sub	a2, s4, a4
    slli	a2, a2, 3
    add	a3, a3, a2
    mv	a2, s0
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    .cfi_restore s7
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    tail	asmx_render
.LBB7_6:                                # %bb.type.preheader
    .cfi_restore_state
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(native_extern_comma)
.Lpcrel_hi8:
    auipc	a2, %got_pcrel_hi(native_extern_parameter)
    ld	s2, %pcrel_lo(.Lpcrel_hi7)(a1)
    ld	s3, %pcrel_lo(.Lpcrel_hi8)(a2)
    addi	s1, s1, 25
    j	.LBB7_9
.LBB7_7:                                # %next.409
                                        #   in Loop: Header=BB7_9 Depth=1
    lbu	a1, 0(s1)
    slli	a1, a1, 3
    addi	a3, a1, -8
.LBB7_8:                                # %bb.render
                                        #   in Loop: Header=BB7_9 Depth=1
    add	a3, a3, s6
    srli	a1, s7, 8
    srli	a2, s7, 16
    srli	a4, s7, 24
    srli	a5, s7, 32
    srli	a6, s7, 40
    srli	a7, s7, 48
    srli	t0, s7, 56
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	s7, 0(s0)
    sb	a1, 1(s0)
    sb	a2, 2(s0)
    sb	a4, 3(s0)
    mv	a1, s3
    mv	a2, s0
    call	asmx_render
    addi	s7, s7, 1
    addi	s1, s1, 1
    beq	s5, s7, .LBB7_5
.LBB7_9:                                # %bb.type
                                        # =>This Inner Loop Header: Depth=1
    mv	a1, s2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    bnez	s4, .LBB7_7
# %bb.10:                               #   in Loop: Header=BB7_9 Depth=1
    li	a3, 0
    j	.LBB7_8
.Lfunc_end7:
    .size	asmx_native_extern_line, .Lfunc_end7-asmx_native_extern_line
    .cfi_endproc
                                        # -- End function
    .globl	asmx_signature                  # -- Begin function asmx_signature
    .p2align	1
    .type	asmx_signature,@function
asmx_signature:                         # @asmx_signature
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
    mv	s0, a1
    li	a1, 4
    bgeu	s0, a1, .LBB8_2
.LBB8_1:
    li	a0, 0
    j	.LBB8_6
.LBB8_2:                                # %next.467
    mv	s3, a2
    lbu	a1, 9(a0)
    lbu	a2, 8(a0)
    lbu	a3, 13(a0)
    lbu	a4, 14(a0)
    lbu	a5, 15(a0)
    lbu	a6, 12(a0)
    lbu	a7, 10(a0)
    mv	s4, a0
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
    or	s1, a2, a0
    lbu	a0, 0(s1)
    call	asmx_character_classes
    andi	a0, a0, 2
    beqz	a0, .LBB8_6
# %bb.3:                                # %bb.scan.i.preheader
    slli	s6, s0, 3
    addi	s0, s1, 1
.LBB8_4:                                # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 0(s0)
    beqz	a0, .LBB8_7
# %bb.5:                                # %next.51.i
                                        #   in Loop: Header=BB8_4 Depth=1
    call	asmx_character_classes
    andi	a0, a0, 3
    addi	s0, s0, 1
    bnez	a0, .LBB8_4
.LBB8_6:                                # %common.ret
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
.LBB8_7:                                # %next.476
    .cfi_restore_state
    srli	a0, s1, 8
    srli	a2, s1, 16
    srli	a3, s1, 24
    srli	a4, s1, 32
    srli	a5, s1, 40
    srli	a6, s1, 48
    srli	a7, s1, 56
    sb	a4, 20(s3)
    sb	a5, 21(s3)
    sb	a6, 22(s3)
    sb	a7, 23(s3)
    sb	s1, 16(s3)
    sb	a0, 17(s3)
    sb	a2, 18(s3)
    sb	a3, 19(s3)
    lbu	a2, 17(s4)
    lbu	a3, 16(s4)
    lbu	a4, 18(s4)
    lbu	a5, 19(s4)
    lbu	a6, 21(s4)
    lbu	a7, 22(s4)
    lbu	t0, 23(s4)
    lbu	t1, 20(s4)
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
    lbu	a2, 0(a2)
    li	a3, 40
    bne	a2, a3, .LBB8_1
# %bb.8:                                # %next.487
    mv	a1, s3
    mv	a0, s4
    lbu	a2, 25(s4)
    lbu	a3, 24(s4)
    lbu	a4, 29(s4)
    lbu	a5, 30(s4)
    lbu	a6, 31(s4)
    lbu	a7, 28(s4)
    lbu	t0, 26(s4)
    lbu	t1, 27(s4)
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
    li	a3, 41
    bne	a2, a3, .LBB8_12
# %bb.9:
    li	s5, 0
    li	s1, 24
.LBB8_10:                               # %bb.result_type
    addi	a2, s1, 8
    li	s2, 1
    bne	a2, s6, .LBB8_34
.LBB8_11:                               # %bb.valid
    srli	a0, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    sb	a4, 4(a1)
    sb	a5, 5(a1)
    sb	a6, 6(a1)
    sb	a7, 7(a1)
    sb	s5, 0(a1)
    sb	a0, 1(a1)
    sb	a2, 2(a1)
    sb	a3, 3(a1)
    srli	a0, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    srli	a7, s2, 56
    sb	a4, 12(a1)
    sb	a5, 13(a1)
    sb	a6, 14(a1)
    sb	a7, 15(a1)
    sb	s2, 8(a1)
    sb	a0, 9(a1)
    sb	a2, 10(a1)
    sb	a3, 11(a1)
    li	a0, 1
    j	.LBB8_6
.LBB8_12:                               # %bb.parameter.preheader
    li	a0, 25
    bltu	s6, a0, .LBB8_1
# %bb.13:                               # %next.501.lr.ph
    li	s5, 0
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(signature_types)
    ld	s7, %pcrel_lo(.Lpcrel_hi11)(a0)
    addi	s8, a1, 24
    li	s10, 24
    li	s9, 58
.LBB8_14:                               # %next.501
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_16 Depth 2
                                        #     Child Loop BB8_19 Depth 2
                                        #     Child Loop BB8_25 Depth 2
    add	a0, s10, s4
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
    or	s0, a2, a0
    lbu	a0, 0(s0)
    call	asmx_character_classes
    andi	a0, a0, 2
    beqz	a0, .LBB8_6
# %bb.15:                               # %bb.scan.i98.preheader
                                        #   in Loop: Header=BB8_14 Depth=1
    addi	s1, s0, 1
.LBB8_16:                               # %bb.scan.i98
                                        #   Parent Loop BB8_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lbu	a0, 0(s1)
    beqz	a0, .LBB8_18
# %bb.17:                               # %next.51.i105
                                        #   in Loop: Header=BB8_16 Depth=2
    call	asmx_character_classes
    mv	a1, a0
    li	a0, 0
    andi	a1, a1, 3
    addi	s1, s1, 1
    bnez	a1, .LBB8_16
    j	.LBB8_6
.LBB8_18:                               # %bb.duplicate.preheader
                                        #   in Loop: Header=BB8_14 Depth=1
    mv	s1, s5
    mv	s2, s8
    beqz	s5, .LBB8_21
.LBB8_19:                               # %next.514
                                        #   Parent Loop BB8_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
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
    slli	a1, a2, 32
    or	a1, a1, a0
    mv	a0, s0
    call	asmx_streq
    bnez	a0, .LBB8_1
# %bb.20:                               # %bb.duplicate
                                        #   in Loop: Header=BB8_19 Depth=2
    addi	s1, s1, -1
    addi	s2, s2, 16
    bnez	s1, .LBB8_19
.LBB8_21:                               # %bb.parameter_type
                                        #   in Loop: Header=BB8_14 Depth=1
    addi	s1, s10, 8
    bgeu	s1, s6, .LBB8_1
# %bb.22:                               # %next.537
                                        #   in Loop: Header=BB8_14 Depth=1
    mv	a0, s4
    add	a1, s1, s4
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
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
    lbu	a2, 0(a1)
    bne	a2, s9, .LBB8_27
# %bb.23:                               # %next.546
                                        #   in Loop: Header=BB8_14 Depth=1
    addi	a1, s10, 16
    bgeu	a1, s6, .LBB8_1
# %bb.24:                               # %next.553
                                        #   in Loop: Header=BB8_14 Depth=1
    add	a0, a0, a1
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
    or	s1, a2, a0
    li	s11, 1
    mv	s2, s7
.LBB8_25:                               # %next.5.i
                                        #   Parent Loop BB8_14 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mv	a0, s1
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB8_28
# %bb.26:                               # %next.12.i
                                        #   in Loop: Header=BB8_25 Depth=2
    lbu	a1, 8(s2)
    addi	s2, s2, 8
    addi	s11, s11, 1
    bnez	a1, .LBB8_25
    j	.LBB8_6
.LBB8_27:                               #   in Loop: Header=BB8_14 Depth=1
    li	s11, 1
    j	.LBB8_32
.LBB8_28:                               # %asmx_type.exit
                                        #   in Loop: Header=BB8_14 Depth=1
    li	a0, 0
    beqz	s11, .LBB8_6
# %bb.29:                               # %asmx_type.exit
                                        #   in Loop: Header=BB8_14 Depth=1
    li	a1, 6
    beq	s11, a1, .LBB8_6
# %bb.30:                               # %next.565
                                        #   in Loop: Header=BB8_14 Depth=1
    addi	s1, s10, 24
    bgeu	s1, s6, .LBB8_1
# %bb.31:                               # %next.572
                                        #   in Loop: Header=BB8_14 Depth=1
    mv	a0, s4
    add	a1, s1, s4
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 5(a1)
    lbu	a5, 6(a1)
    lbu	a6, 7(a1)
    lbu	a7, 4(a1)
    lbu	t0, 2(a1)
    lbu	a1, 3(a1)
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
    lbu	a2, 0(a1)
.LBB8_32:                               # %bb.append
                                        #   in Loop: Header=BB8_14 Depth=1
    mv	a1, s3
    slli	a3, s5, 4
    srli	a4, s0, 8
    srli	a5, s0, 16
    add	a6, s8, a3
    srli	a7, s0, 24
    srli	t0, s0, 32
    srli	t1, s0, 40
    srli	t2, s0, 48
    srli	t3, s0, 56
    sb	t0, 4(a6)
    sb	t1, 5(a6)
    sb	t2, 6(a6)
    sb	t3, 7(a6)
    sb	s0, 0(a6)
    sb	a4, 1(a6)
    sb	a5, 2(a6)
    sb	a7, 3(a6)
    add	a3, a3, s3
    srli	a4, s11, 8
    srli	a5, s11, 16
    srli	a6, s11, 24
    srli	a7, s11, 32
    srli	t0, s11, 40
    srli	t1, s11, 48
    srli	t2, s11, 56
    sb	a7, 36(a3)
    sb	t0, 37(a3)
    sb	t1, 38(a3)
    sb	t2, 39(a3)
    zext.b	a2, a2
    sb	s11, 32(a3)
    sb	a4, 33(a3)
    sb	a5, 34(a3)
    sb	a6, 35(a3)
    addi	s5, s5, 1
    li	a3, 44
    bne	a2, a3, .LBB8_40
# %bb.33:                               # %next.601
                                        #   in Loop: Header=BB8_14 Depth=1
    addi	s10, s1, 8
    li	a0, 0
    bltu	s10, s6, .LBB8_14
    j	.LBB8_6
.LBB8_34:                               # %next.610
    addi	a1, s1, 24
    bne	a1, s6, .LBB8_1
# %bb.35:                               # %next.617
    add	a0, a0, a2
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
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(signature_arrow)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    call	asmx_streq
    beqz	a0, .LBB8_6
# %bb.36:                               # %next.628
    add	s1, s1, s4
    lbu	a0, 17(s1)
    lbu	a1, 21(s1)
    lbu	a2, 16(s1)
    lbu	a3, 18(s1)
    lbu	a4, 20(s1)
    lbu	a5, 22(s1)
    lbu	a6, 23(s1)
    lbu	a7, 19(s1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a3, a3, 16
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a2, a6, a5
.Lpcrel_hi13:
    auipc	a4, %got_pcrel_hi(signature_types)
    slli	a7, a7, 24
    ld	s0, %pcrel_lo(.Lpcrel_hi13)(a4)
    or	a3, a7, a3
    or	a1, a1, a2
    or	a0, a0, a3
    slli	a1, a1, 32
    or	s1, a1, a0
    li	s2, 1
.LBB8_37:                               # %next.5.i113
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s0
    call	asmx_streq
    bnez	a0, .LBB8_39
# %bb.38:                               # %next.12.i119
                                        #   in Loop: Header=BB8_37 Depth=1
    lbu	a1, 8(s0)
    addi	s0, s0, 8
    addi	s2, s2, 1
    bnez	a1, .LBB8_37
    j	.LBB8_6
.LBB8_39:                               # %asmx_type.exit126
    mv	a1, s3
    bnez	s2, .LBB8_11
    j	.LBB8_1
.LBB8_40:                               # %bb.append
    li	a3, 41
    bne	a2, a3, .LBB8_1
    j	.LBB8_10
.Lfunc_end8:
    .size	asmx_signature, .Lfunc_end8-asmx_signature
    .cfi_endproc
                                        # -- End function
    .type	signature_types,@object         # @signature_types
    .section	.rodata,"a",@progbits
    .globl	signature_types
signature_types:
    .asciz	"u64\000\000\000\000\000u32\000\000\000\000\000ptr\000\000\000\000\000f32\000\000\000\000\000f64\000\000\000\000\000void\000\000\000\000i8x16\000\000\000i16x8\000\000\000i32x4\000\000\000i64x2\000\000\000f32x4\000\000\000f64x2\000\000\000i8x32\000\000\000i16x16\000\000i32x8\000\000\000i64x4\000\000\000f32x8\000\000\000f64x4\000\000\000\000\000\000\000\000\000\000"
    .size	signature_types, 152

    .type	signature_arrow,@object         # @signature_arrow
    .globl	signature_arrow
signature_arrow:
    .asciz	"->"
    .size	signature_arrow, 3

    .type	native_extern_open,@object      # @native_extern_open
    .globl	native_extern_open
native_extern_open:
    .asciz	".extern #s("
    .size	native_extern_open, 12

    .type	native_extern_comma,@object     # @native_extern_comma
    .globl	native_extern_comma
native_extern_comma:
    .asciz	", "
    .size	native_extern_comma, 3

    .type	native_extern_parameter,@object # @native_extern_parameter
    .globl	native_extern_parameter
native_extern_parameter:
    .asciz	"arg#0:#s"
    .size	native_extern_parameter, 9

    .type	native_extern_end,@object       # @native_extern_end
    .globl	native_extern_end
native_extern_end:
    .asciz	") -> #s\n"
    .size	native_extern_end, 9

    .section	".note.GNU-stack","",@progbits
