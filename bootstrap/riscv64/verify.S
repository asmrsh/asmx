    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	append_host_pointer             # -- Begin function append_host_pointer
    .p2align	1
    .type	append_host_pointer,@function
append_host_pointer:                    # @append_host_pointer
# %bb.0:                                # %entry
    li	a4, 0
    seqz	a5, a2
    add	a5, a5, a2
    addi	a6, a2, -1
    j	.LBB0_2
.LBB0_1:                                # %bb.next
                                        #   in Loop: Header=BB0_2 Depth=1
    add	a7, a7, a0
    addi	a4, a4, 1
    sb	a1, 0(a7)
    srli	a1, a1, 8
    addi	a6, a6, -1
    beq	a5, a4, .LBB0_4
.LBB0_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    mv	a7, a4
    beqz	a3, .LBB0_1
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB0_2 Depth=1
    mv	a7, a6
    j	.LBB0_1
.LBB0_4:                                # %next.25
    add	a0, a0, a2
    ret
.Lfunc_end0:
    .size	append_host_pointer, .Lfunc_end0-append_host_pointer
                                        # -- End function
    .globl	asmx_verify_native              # -- Begin function asmx_verify_native
    .p2align	1
    .type	asmx_verify_native,@function
asmx_verify_native:                     # @asmx_verify_native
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
    mv	s0, a6
    mv	s7, a5
    mv	s2, a4
    mv	s9, a3
    mv	s1, a2
    mv	s5, a1
    mv	s4, a0
    li	a1, 0
    li	a2, 0
    call	fseek
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB1_70
# %bb.1:                                # %next.44
    call	tmpfile
    beqz	a0, .LBB1_37
# %bb.2:                                # %next.47
    mv	s3, a0
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(verify_null)
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(verify_write)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    call	fopen
    beqz	a0, .LBB1_68
# %bb.3:                                # %next.56
    mv	s6, a0
    li	a0, 1
    li	s11, 1
    call	htonl
    mv	s8, a0
    li	a0, 0
    seqz	s10, s7
    add	s10, s10, s7
    addi	a1, s7, -1
    mv	a2, s5
    j	.LBB1_5
.LBB1_4:                                # %bb.next.i
                                        #   in Loop: Header=BB1_5 Depth=1
    add	a3, a3, s2
    addi	a0, a0, 1
    sb	a2, 0(a3)
    srli	a2, a2, 8
    addi	a1, a1, -1
    beq	s10, a0, .LBB1_7
.LBB1_5:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a3, a1
    beq	s8, s11, .LBB1_4
# %bb.6:                                # %bb.next.i
                                        #   in Loop: Header=BB1_5 Depth=1
    mv	a3, a0
    j	.LBB1_4
.LBB1_7:                                # %append_host_pointer.exit
    li	a1, 0
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(verify_no_config)
    ld	a2, %pcrel_lo(.Lpcrel_hi2)(a0)
    add	a0, s7, s2
    addi	a3, s7, -1
    li	a4, 1
    j	.LBB1_9
.LBB1_8:                                # %bb.next.i72
                                        #   in Loop: Header=BB1_9 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s10, a1, .LBB1_11
.LBB1_9:                                # %bb.next.i72
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s8, a4, .LBB1_8
# %bb.10:                               # %bb.next.i72
                                        #   in Loop: Header=BB1_9 Depth=1
    mv	a5, a1
    j	.LBB1_8
.LBB1_11:                               # %append_host_pointer.exit85
    li	a1, 0
.Lpcrel_hi3:
    auipc	a2, %got_pcrel_hi(verify_target)
    ld	a2, %pcrel_lo(.Lpcrel_hi3)(a2)
    add	a0, a0, s7
    addi	a3, s7, -1
    li	a4, 1
    j	.LBB1_13
.LBB1_12:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_13 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s10, a1, .LBB1_15
.LBB1_13:                               # %bb.next.i88
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s8, a4, .LBB1_12
# %bb.14:                               # %bb.next.i88
                                        #   in Loop: Header=BB1_13 Depth=1
    mv	a5, a1
    j	.LBB1_12
.LBB1_15:                               # %append_host_pointer.exit101
    add	s11, a0, s7
    mv	a0, s1
    call	asmx_native_triple
    li	a1, 0
    addi	a2, s7, -1
    li	a3, 1
    j	.LBB1_17
.LBB1_16:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_17 Depth=1
    add	a4, a4, s11
    addi	a1, a1, 1
    sb	a0, 0(a4)
    srli	a0, a0, 8
    addi	a2, a2, -1
    beq	s10, a1, .LBB1_19
.LBB1_17:                               # %bb.next.i104
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s8, a3, .LBB1_16
# %bb.18:                               # %bb.next.i104
                                        #   in Loop: Header=BB1_17 Depth=1
    mv	a4, a1
    j	.LBB1_16
.LBB1_19:                               # %append_host_pointer.exit117
    li	a0, 0
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(verify_object)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
    add	s11, s11, s7
    addi	a2, s7, -1
    li	a3, 1
    j	.LBB1_21
.LBB1_20:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_21 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s10, a0, .LBB1_23
.LBB1_21:                               # %bb.next.i120
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s8, a3, .LBB1_20
# %bb.22:                               # %bb.next.i120
                                        #   in Loop: Header=BB1_21 Depth=1
    mv	a4, a0
    j	.LBB1_20
.LBB1_23:                               # %append_host_pointer.exit133
    li	a0, 0
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(verify_language)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    add	s11, s11, s7
    addi	a2, s7, -1
    li	a3, 1
    j	.LBB1_25
.LBB1_24:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_25 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s10, a0, .LBB1_27
.LBB1_25:                               # %bb.next.i136
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s8, a3, .LBB1_24
# %bb.26:                               # %bb.next.i136
                                        #   in Loop: Header=BB1_25 Depth=1
    mv	a4, a0
    j	.LBB1_24
.LBB1_27:                               # %append_host_pointer.exit149
    li	a0, 0
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(verify_assembler)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
    add	s11, s11, s7
    addi	a2, s7, -1
    li	a3, 1
    j	.LBB1_29
.LBB1_28:                               # %bb.next.i152
                                        #   in Loop: Header=BB1_29 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s10, a0, .LBB1_31
.LBB1_29:                               # %bb.next.i152
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s8, a3, .LBB1_28
# %bb.30:                               # %bb.next.i152
                                        #   in Loop: Header=BB1_29 Depth=1
    mv	a4, a0
    j	.LBB1_28
.LBB1_31:                               # %append_host_pointer.exit165
    li	a0, 0
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(verify_warnings)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    add	s11, s11, s7
    addi	a2, s7, -1
    li	a3, 1
    j	.LBB1_33
.LBB1_32:                               # %bb.next.i168
                                        #   in Loop: Header=BB1_33 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s10, a0, .LBB1_35
.LBB1_33:                               # %bb.next.i168
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s8, a3, .LBB1_32
# %bb.34:                               # %bb.next.i168
                                        #   in Loop: Header=BB1_33 Depth=1
    mv	a4, a0
    j	.LBB1_32
.LBB1_35:                               # %append_host_pointer.exit181
    li	a1, 5
    add	a0, s11, s7
    bne	s1, a1, .LBB1_38
# %bb.36:
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(verify_thumb)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
    j	.LBB1_40
.LBB1_37:
    li	a0, 1
    j	.LBB1_70
.LBB1_38:                               # %next.145
    andi	a1, s1, -2
    li	a2, 6
    bne	a1, a2, .LBB1_71
# %bb.39:
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(verify_power)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
.LBB1_40:                               # %bb.next.i184.preheader
    li	a2, 0
    addi	a3, s7, -1
    li	a4, 1
    j	.LBB1_42
.LBB1_41:                               # %bb.next.i184
                                        #   in Loop: Header=BB1_42 Depth=1
    add	a5, a5, a0
    addi	a2, a2, 1
    sb	a1, 0(a5)
    srli	a1, a1, 8
    addi	a3, a3, -1
    beq	s10, a2, .LBB1_44
.LBB1_42:                               # %bb.next.i184
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s8, a4, .LBB1_41
# %bb.43:                               # %bb.next.i184
                                        #   in Loop: Header=BB1_42 Depth=1
    mv	a5, a2
    j	.LBB1_41
.LBB1_44:                               # %append_host_pointer.exit197
    add	a0, a0, s7
.LBB1_45:                               # %bb.cpu
    beqz	s9, .LBB1_51
# %bb.46:                               # %bb.next.i200.preheader
    li	a1, 0
    addi	a2, s7, -1
    li	a3, 1
    j	.LBB1_48
.LBB1_47:                               # %bb.next.i200
                                        #   in Loop: Header=BB1_48 Depth=1
    add	a4, a4, a0
    addi	a1, a1, 1
    sb	s9, 0(a4)
    srli	s9, s9, 8
    addi	a2, a2, -1
    beq	s10, a1, .LBB1_50
.LBB1_48:                               # %bb.next.i200
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s8, a3, .LBB1_47
# %bb.49:                               # %bb.next.i200
                                        #   in Loop: Header=BB1_48 Depth=1
    mv	a4, a1
    j	.LBB1_47
.LBB1_50:                               # %append_host_pointer.exit213
    add	a0, a0, s7
.LBB1_51:                               # %bb.files
    li	a1, 0
.Lpcrel_hi12:
    auipc	a2, %got_pcrel_hi(verify_output)
    ld	a2, %pcrel_lo(.Lpcrel_hi12)(a2)
    addi	a3, s7, -1
    li	a4, 1
    j	.LBB1_53
.LBB1_52:                               # %bb.next.i216
                                        #   in Loop: Header=BB1_53 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s10, a1, .LBB1_55
.LBB1_53:                               # %bb.next.i216
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s8, a4, .LBB1_52
# %bb.54:                               # %bb.next.i216
                                        #   in Loop: Header=BB1_53 Depth=1
    mv	a5, a1
    j	.LBB1_52
.LBB1_55:                               # %append_host_pointer.exit229
    li	a1, 0
.Lpcrel_hi13:
    auipc	a2, %got_pcrel_hi(verify_stdio)
    ld	a2, %pcrel_lo(.Lpcrel_hi13)(a2)
    add	a0, a0, s7
    addi	a3, s7, -1
    li	a4, 1
    j	.LBB1_57
.LBB1_56:                               # %bb.next.i232
                                        #   in Loop: Header=BB1_57 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s10, a1, .LBB1_59
.LBB1_57:                               # %bb.next.i232
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s8, a4, .LBB1_56
# %bb.58:                               # %bb.next.i232
                                        #   in Loop: Header=BB1_57 Depth=1
    mv	a5, a1
    j	.LBB1_56
.LBB1_59:                               # %append_host_pointer.exit245
    li	a1, 0
.Lpcrel_hi14:
    auipc	a2, %got_pcrel_hi(verify_stdio)
    ld	a2, %pcrel_lo(.Lpcrel_hi14)(a2)
    add	a0, a0, s7
    addi	a3, s7, -1
    li	a4, 1
    j	.LBB1_61
.LBB1_60:                               # %bb.next.i248
                                        #   in Loop: Header=BB1_61 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s10, a1, .LBB1_63
.LBB1_61:                               # %bb.next.i248
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s8, a4, .LBB1_60
# %bb.62:                               # %bb.next.i248
                                        #   in Loop: Header=BB1_61 Depth=1
    mv	a5, a1
    j	.LBB1_60
.LBB1_63:                               # %append_host_pointer.exit261
    li	a1, 0
    add	a0, a0, s7
    addi	s7, s7, -1
    li	a2, 1
    j	.LBB1_65
.LBB1_64:                               # %bb.next.i264
                                        #   in Loop: Header=BB1_65 Depth=1
    add	a3, a3, a0
    addi	a1, a1, 1
    sb	zero, 0(a3)
    addi	s7, s7, -1
    beq	s10, a1, .LBB1_67
.LBB1_65:                               # %bb.next.i264
                                        # =>This Inner Loop Header: Depth=1
    mv	a3, s7
    beq	s8, a2, .LBB1_64
# %bb.66:                               # %bb.next.i264
                                        #   in Loop: Header=BB1_65 Depth=1
    mv	a3, a1
    j	.LBB1_64
.LBB1_67:                               # %append_host_pointer.exit277
    addi	a5, s2, 128
    mv	a0, s5
    mv	a1, s2
    mv	a2, s4
    mv	a3, s3
    mv	a4, s6
    call	asmx_host_process
    mv	s4, a0
    mv	a0, s6
    call	fclose
    beqz	s4, .LBB1_69
.LBB1_68:                               # %bb.close_failed
    mv	a0, s3
    call	fclose
    li	a0, 1
    j	.LBB1_70
.LBB1_69:                               # %next.242
    addi	a2, s2, 136
    addi	a3, s2, 208
    mv	a0, s3
    mv	a1, s1
    mv	a4, s0
    call	asmx_host_validate_object
    mv	s0, a0
    mv	a0, s3
    call	fclose
    or	a0, a0, s0
.LBB1_70:                               # %common.ret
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
.LBB1_71:                               # %next.151
    .cfi_restore_state
    andi	a1, s1, -4
    li	a2, 12
    bne	a1, a2, .LBB1_45
# %bb.72:                               # %bb.mips_abi
    li	a1, 14
    bltu	s1, a1, .LBB1_74
# %bb.73:                               # %bb.mips_abi
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(verify_mips_o32)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    j	.LBB1_40
.LBB1_74:
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(verify_mips)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    j	.LBB1_40
.Lfunc_end1:
    .size	asmx_verify_native, .Lfunc_end1-asmx_verify_native
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_codegen               # -- Begin function asmx_host_codegen
    .p2align	1
    .type	asmx_host_codegen,@function
asmx_host_codegen:                      # @asmx_host_codegen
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
    mv	s1, a4
    mv	s0, a3
    mv	s4, a2
    mv	s7, a1
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    lbu	a0, 9(a1)
    lbu	a1, 8(a1)
    lbu	a2, 10(s7)
    lbu	a3, 11(s7)
    lbu	a4, 13(s7)
    slli	a0, a0, 8
    lbu	a5, 12(s7)
    lbu	a6, 14(s7)
    lbu	a7, 15(s7)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a4, a4, 8
    slli	a3, a3, 24
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    lbu	a5, 17(s7)
    or	a2, a2, a3
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    lbu	a2, 16(s7)
    lbu	a3, 18(s7)
    lbu	a4, 19(s7)
    slli	a5, a5, 8
    lbu	a6, 20(s7)
    lbu	a7, 21(s7)
    lbu	t0, 22(s7)
    lbu	t1, 23(s7)
    or	s6, a1, a0
    or	a2, a2, a5
    slli	a3, a3, 16
    slli	a4, a4, 24
    or	a3, a3, a4
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    lbu	a0, 48(s7)
    lbu	a1, 49(s7)
    lbu	a4, 50(s7)
    lbu	a5, 51(s7)
    or	a6, a7, a6
    or	a7, t1, t0
    or	a2, a2, a3
    or	a3, a7, a6
    slli	a3, a3, 32
    slli	a1, a1, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    lbu	a6, 52(s7)
    lbu	a7, 53(s7)
    lbu	t0, 54(s7)
    lbu	t1, 55(s7)
    or	a0, a0, a1
    or	a4, a4, a5
    or	s3, a3, a2
    or	a0, a0, a4
    slli	a7, a7, 8
    lbu	a1, 57(s7)
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a7, a6
    or	a3, t1, t0
    lbu	a4, 56(s7)
    lbu	a5, 58(s7)
    lbu	a6, 59(s7)
    slli	a1, a1, 8
    lbu	a7, 60(s7)
    lbu	t0, 61(s7)
    lbu	t1, 62(s7)
    lbu	t2, 63(s7)
    or	a2, a2, a3
    or	a1, a1, a4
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
    or	s10, a2, a0
    or	s8, a4, a1
    li	a0, 1
    li	s2, 1
    call	htonl
    mv	s5, a0
    li	a0, 0
    seqz	s9, s1
    add	s9, s9, s1
    addi	a1, s1, -1
    mv	a2, s3
    j	.LBB2_2
.LBB2_1:                                # %bb.next.i
                                        #   in Loop: Header=BB2_2 Depth=1
    add	a3, a3, s0
    addi	a0, a0, 1
    sb	a2, 0(a3)
    srli	a2, a2, 8
    addi	a1, a1, -1
    beq	s9, a0, .LBB2_4
.LBB2_2:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    mv	a3, a1
    beq	s5, s2, .LBB2_1
# %bb.3:                                # %bb.next.i
                                        #   in Loop: Header=BB2_2 Depth=1
    mv	a3, a0
    j	.LBB2_1
.LBB2_4:                                # %append_host_pointer.exit
    li	a1, 0
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(verify_no_config)
    ld	a2, %pcrel_lo(.Lpcrel_hi15)(a0)
    add	a0, s1, s0
    addi	a3, s1, -1
    li	a4, 1
    j	.LBB2_6
.LBB2_5:                                # %bb.next.i119
                                        #   in Loop: Header=BB2_6 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s9, a1, .LBB2_8
.LBB2_6:                                # %bb.next.i119
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s5, a4, .LBB2_5
# %bb.7:                                # %bb.next.i119
                                        #   in Loop: Header=BB2_6 Depth=1
    mv	a5, a1
    j	.LBB2_5
.LBB2_8:                                # %append_host_pointer.exit132
    li	a1, 0
.Lpcrel_hi16:
    auipc	a2, %got_pcrel_hi(verify_target)
    ld	a2, %pcrel_lo(.Lpcrel_hi16)(a2)
    add	a0, a0, s1
    addi	a3, s1, -1
    li	a4, 1
    j	.LBB2_10
.LBB2_9:                                # %bb.next.i135
                                        #   in Loop: Header=BB2_10 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a2, 0(a5)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s9, a1, .LBB2_12
.LBB2_10:                               # %bb.next.i135
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a3
    beq	s5, a4, .LBB2_9
# %bb.11:                               # %bb.next.i135
                                        #   in Loop: Header=BB2_10 Depth=1
    mv	a5, a1
    j	.LBB2_9
.LBB2_12:                               # %append_host_pointer.exit148
    li	a1, 0
    add	a0, a0, s1
    addi	a2, s1, -1
    li	a3, 1
    mv	a4, s6
    j	.LBB2_14
.LBB2_13:                               # %bb.next.i151
                                        #   in Loop: Header=BB2_14 Depth=1
    add	a5, a5, a0
    addi	a1, a1, 1
    sb	a4, 0(a5)
    srli	a4, a4, 8
    addi	a2, a2, -1
    beq	s9, a1, .LBB2_16
.LBB2_14:                               # %bb.next.i151
                                        # =>This Inner Loop Header: Depth=1
    mv	a5, a2
    beq	s5, a3, .LBB2_13
# %bb.15:                               # %bb.next.i151
                                        #   in Loop: Header=BB2_14 Depth=1
    mv	a5, a1
    j	.LBB2_13
.LBB2_16:                               # %append_host_pointer.exit164
    add	s2, a0, s1
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(output_object_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
    mv	a0, s8
    call	asmx_streq
    beqz	a0, .LBB2_21
# %bb.17:                               # %bb.next.i199.preheader
    li	a0, 0
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(verify_object)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    add	s11, s2, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_19
.LBB2_18:                               # %bb.next.i199
                                        #   in Loop: Header=BB2_19 Depth=1
    add	a4, a4, s2
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_31
.LBB2_19:                               # %bb.next.i199
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_18
# %bb.20:                               # %bb.next.i199
                                        #   in Loop: Header=BB2_19 Depth=1
    mv	a4, a0
    j	.LBB2_18
.LBB2_21:                               # %bb.next.i167.preheader
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(output_assembly)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_23
.LBB2_22:                               # %bb.next.i167
                                        #   in Loop: Header=BB2_23 Depth=1
    add	a4, a4, s2
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_25
.LBB2_23:                               # %bb.next.i167
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_22
# %bb.24:                               # %bb.next.i167
                                        #   in Loop: Header=BB2_23 Depth=1
    mv	a4, a0
    j	.LBB2_22
.LBB2_25:                               # %append_host_pointer.exit180
    add	s11, s2, s1
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(output_ir_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi20)(a0)
    mv	a0, s8
    call	asmx_streq
    beqz	a0, .LBB2_31
# %bb.26:                               # %bb.next.i183.preheader
    li	a0, 0
.Lpcrel_hi21:
    auipc	a1, %got_pcrel_hi(output_llvm)
    ld	a1, %pcrel_lo(.Lpcrel_hi21)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_28
.LBB2_27:                               # %bb.next.i183
                                        #   in Loop: Header=BB2_28 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_30
.LBB2_28:                               # %bb.next.i183
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_27
# %bb.29:                               # %bb.next.i183
                                        #   in Loop: Header=BB2_28 Depth=1
    mv	a4, a0
    j	.LBB2_27
.LBB2_30:                               # %append_host_pointer.exit196
    add	s11, s11, s1
.LBB2_31:                               # %bb.flags
    li	a0, 0
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(verify_language)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_33
.LBB2_32:                               # %bb.next.i215
                                        #   in Loop: Header=BB2_33 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_35
.LBB2_33:                               # %bb.next.i215
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_32
# %bb.34:                               # %bb.next.i215
                                        #   in Loop: Header=BB2_33 Depth=1
    mv	a4, a0
    j	.LBB2_32
.LBB2_35:                               # %append_host_pointer.exit228
    li	a0, 0
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(output_ir_mode)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
    add	s11, s11, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_37
.LBB2_36:                               # %bb.next.i231
                                        #   in Loop: Header=BB2_37 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_39
.LBB2_37:                               # %bb.next.i231
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_36
# %bb.38:                               # %bb.next.i231
                                        #   in Loop: Header=BB2_37 Depth=1
    mv	a4, a0
    j	.LBB2_36
.LBB2_39:                               # %append_host_pointer.exit244
    li	a0, 0
.Lpcrel_hi24:
    auipc	a1, %got_pcrel_hi(output_optimization)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a1)
    add	s11, s11, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_41
.LBB2_40:                               # %bb.next.i247
                                        #   in Loop: Header=BB2_41 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_43
.LBB2_41:                               # %bb.next.i247
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_40
# %bb.42:                               # %bb.next.i247
                                        #   in Loop: Header=BB2_41 Depth=1
    mv	a4, a0
    j	.LBB2_40
.LBB2_43:                               # %append_host_pointer.exit260
    li	a0, 0
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(output_warning)
    ld	a1, %pcrel_lo(.Lpcrel_hi25)(a1)
    add	s11, s11, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_45
.LBB2_44:                               # %bb.next.i263
                                        #   in Loop: Header=BB2_45 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_47
.LBB2_45:                               # %bb.next.i263
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_44
# %bb.46:                               # %bb.next.i263
                                        #   in Loop: Header=BB2_45 Depth=1
    mv	a4, a0
    j	.LBB2_44
.LBB2_47:                               # %append_host_pointer.exit276
    li	a0, 0
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(output_significance)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
    add	s11, s11, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_49
.LBB2_48:                               # %bb.next.i279
                                        #   in Loop: Header=BB2_49 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_51
.LBB2_49:                               # %bb.next.i279
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_48
# %bb.50:                               # %bb.next.i279
                                        #   in Loop: Header=BB2_49 Depth=1
    mv	a4, a0
    j	.LBB2_48
.LBB2_51:                               # %append_host_pointer.exit292
    li	a0, 0
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(output_identification)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    add	s11, s11, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_53
.LBB2_52:                               # %bb.next.i295
                                        #   in Loop: Header=BB2_53 Depth=1
    add	a4, a4, s11
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_55
.LBB2_53:                               # %bb.next.i295
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_52
# %bb.54:                               # %bb.next.i295
                                        #   in Loop: Header=BB2_53 Depth=1
    mv	a4, a0
    j	.LBB2_52
.LBB2_55:                               # %append_host_pointer.exit308
    lbu	a0, 105(s7)
    add	s7, s11, s1
    beqz	a0, .LBB2_63
# %bb.56:                               # %next.434
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(output_aarch64)
    ld	a1, %pcrel_lo(.Lpcrel_hi28)(a0)
    li	a2, 7
    mv	a0, s6
    call	strncmp
    beqz	a0, .LBB2_58
# %bb.57:                               # %next.443
.Lpcrel_hi29:
    auipc	a0, %got_pcrel_hi(output_arm64)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a0)
    li	a2, 5
    mv	a0, s6
    call	strncmp
    bnez	a0, .LBB2_63
.LBB2_58:                               # %bb.next.i311.preheader
    li	a0, 0
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(output_atomic_inline)
    ld	a1, %pcrel_lo(.Lpcrel_hi30)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_60
.LBB2_59:                               # %bb.next.i311
                                        #   in Loop: Header=BB2_60 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_62
.LBB2_60:                               # %bb.next.i311
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_59
# %bb.61:                               # %bb.next.i311
                                        #   in Loop: Header=BB2_60 Depth=1
    mv	a4, a0
    j	.LBB2_59
.LBB2_62:                               # %append_host_pointer.exit324
    add	s7, s7, s1
.LBB2_63:                               # %bb.target_class
    mv	a0, s6
    call	asmx_target_class
    li	a1, 1
    beq	a0, a1, .LBB2_86
# %bb.64:                               # %bb.target_class
    li	a1, 2
    beq	a0, a1, .LBB2_70
# %bb.65:                               # %bb.target_class
    li	a1, 3
    bne	a0, a1, .LBB2_91
# %bb.66:                               # %bb.next.i407.preheader
    li	a0, 0
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(verify_thumb)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_68
.LBB2_67:                               # %bb.next.i407
                                        #   in Loop: Header=BB2_68 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_90
.LBB2_68:                               # %bb.next.i407
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_67
# %bb.69:                               # %bb.next.i407
                                        #   in Loop: Header=BB2_68 Depth=1
    mv	a4, a0
    j	.LBB2_67
.LBB2_70:                               # %bb.next.i343.preheader
    li	a0, 0
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(verify_mips)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_72
.LBB2_71:                               # %bb.next.i343
                                        #   in Loop: Header=BB2_72 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_74
.LBB2_72:                               # %bb.next.i343
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_71
# %bb.73:                               # %bb.next.i343
                                        #   in Loop: Header=BB2_72 Depth=1
    mv	a4, a0
    j	.LBB2_71
.LBB2_74:                               # %append_host_pointer.exit356
    li	a0, 0
.Lpcrel_hi34:
    auipc	a1, %got_pcrel_hi(output_mips_calls)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a1)
    add	s7, s7, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_76
.LBB2_75:                               # %bb.next.i359
                                        #   in Loop: Header=BB2_76 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_78
.LBB2_76:                               # %bb.next.i359
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_75
# %bb.77:                               # %bb.next.i359
                                        #   in Loop: Header=BB2_76 Depth=1
    mv	a4, a0
    j	.LBB2_75
.LBB2_78:                               # %append_host_pointer.exit372
    li	a0, 0
.Lpcrel_hi35:
    auipc	a1, %got_pcrel_hi(output_mips_pic)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a1)
    add	s7, s7, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_80
.LBB2_79:                               # %bb.next.i375
                                        #   in Loop: Header=BB2_80 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_82
.LBB2_80:                               # %bb.next.i375
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_79
# %bb.81:                               # %bb.next.i375
                                        #   in Loop: Header=BB2_80 Depth=1
    mv	a4, a0
    j	.LBB2_79
.LBB2_82:                               # %append_host_pointer.exit388
    li	a0, 0
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(output_mips_data)
    ld	a1, %pcrel_lo(.Lpcrel_hi36)(a1)
    add	s7, s7, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_84
.LBB2_83:                               # %bb.next.i391
                                        #   in Loop: Header=BB2_84 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_90
.LBB2_84:                               # %bb.next.i391
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_83
# %bb.85:                               # %bb.next.i391
                                        #   in Loop: Header=BB2_84 Depth=1
    mv	a4, a0
    j	.LBB2_83
.LBB2_86:                               # %bb.next.i327.preheader
    li	a0, 0
.Lpcrel_hi33:
    auipc	a2, %got_pcrel_hi(verify_power)
    ld	a2, %pcrel_lo(.Lpcrel_hi33)(a2)
    addi	a3, s1, -1
    j	.LBB2_88
.LBB2_87:                               # %bb.next.i327
                                        #   in Loop: Header=BB2_88 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a2, 0(a4)
    srli	a2, a2, 8
    addi	a3, a3, -1
    beq	s9, a0, .LBB2_90
.LBB2_88:                               # %bb.next.i327
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a3
    beq	s5, a1, .LBB2_87
# %bb.89:                               # %bb.next.i327
                                        #   in Loop: Header=BB2_88 Depth=1
    mv	a4, a0
    j	.LBB2_87
.LBB2_90:                               # %append_host_pointer.exit420
    add	s7, s7, s1
.LBB2_91:                               # %bb.cpu
    beqz	s4, .LBB2_97
# %bb.92:                               # %bb.next.i423.preheader
    li	a0, 0
    addi	a1, s1, -1
    li	a2, 1
    j	.LBB2_94
.LBB2_93:                               # %bb.next.i423
                                        #   in Loop: Header=BB2_94 Depth=1
    add	a3, a3, s7
    addi	a0, a0, 1
    sb	s4, 0(a3)
    srli	s4, s4, 8
    addi	a1, a1, -1
    beq	s9, a0, .LBB2_96
.LBB2_94:                               # %bb.next.i423
                                        # =>This Inner Loop Header: Depth=1
    mv	a3, a1
    beq	s5, a2, .LBB2_93
# %bb.95:                               # %bb.next.i423
                                        #   in Loop: Header=BB2_94 Depth=1
    mv	a3, a0
    j	.LBB2_93
.LBB2_96:                               # %append_host_pointer.exit436
    add	s7, s7, s1
.LBB2_97:                               # %bb.paths
    li	a0, 0
.Lpcrel_hi37:
    auipc	a1, %got_pcrel_hi(verify_stdio)
    ld	a1, %pcrel_lo(.Lpcrel_hi37)(a1)
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_99
.LBB2_98:                               # %bb.next.i439
                                        #   in Loop: Header=BB2_99 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_101
.LBB2_99:                               # %bb.next.i439
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_98
# %bb.100:                              # %bb.next.i439
                                        #   in Loop: Header=BB2_99 Depth=1
    mv	a4, a0
    j	.LBB2_98
.LBB2_101:                              # %append_host_pointer.exit452
    li	a0, 0
.Lpcrel_hi38:
    auipc	a1, %got_pcrel_hi(verify_output)
    ld	a1, %pcrel_lo(.Lpcrel_hi38)(a1)
    add	s7, s7, s1
    addi	a2, s1, -1
    li	a3, 1
    j	.LBB2_103
.LBB2_102:                              # %bb.next.i455
                                        #   in Loop: Header=BB2_103 Depth=1
    add	a4, a4, s7
    addi	a0, a0, 1
    sb	a1, 0(a4)
    srli	a1, a1, 8
    addi	a2, a2, -1
    beq	s9, a0, .LBB2_105
.LBB2_103:                              # %bb.next.i455
                                        # =>This Inner Loop Header: Depth=1
    mv	a4, a2
    beq	s5, a3, .LBB2_102
# %bb.104:                              # %bb.next.i455
                                        #   in Loop: Header=BB2_103 Depth=1
    mv	a4, a0
    j	.LBB2_102
.LBB2_105:                              # %append_host_pointer.exit468
    bnez	s10, .LBB2_107
# %bb.106:
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(verify_stdio)
    ld	s10, %pcrel_lo(.Lpcrel_hi39)(a0)
.LBB2_107:                              # %append_host_pointer.exit468
    li	a0, 0
    add	s7, s7, s1
    addi	a1, s1, -1
    li	a2, 1
    j	.LBB2_109
.LBB2_108:                              # %bb.next.i471
                                        #   in Loop: Header=BB2_109 Depth=1
    add	a3, a3, s7
    addi	a0, a0, 1
    sb	s10, 0(a3)
    srli	s10, s10, 8
    addi	a1, a1, -1
    beq	s9, a0, .LBB2_111
.LBB2_109:                              # %bb.next.i471
                                        # =>This Inner Loop Header: Depth=1
    mv	a3, a1
    beq	s5, a2, .LBB2_108
# %bb.110:                              # %bb.next.i471
                                        #   in Loop: Header=BB2_109 Depth=1
    mv	a3, a0
    j	.LBB2_108
.LBB2_111:                              # %append_host_pointer.exit484
    li	a0, 0
    add	s7, s7, s1
    addi	s1, s1, -1
    li	a1, 1
    j	.LBB2_113
.LBB2_112:                              # %bb.next.i487
                                        #   in Loop: Header=BB2_113 Depth=1
    add	a2, a2, s7
    addi	a0, a0, 1
    sb	zero, 0(a2)
    addi	s1, s1, -1
    beq	s9, a0, .LBB2_115
.LBB2_113:                              # %bb.next.i487
                                        # =>This Inner Loop Header: Depth=1
    mv	a2, s1
    beq	s5, a1, .LBB2_112
# %bb.114:                              # %bb.next.i487
                                        #   in Loop: Header=BB2_113 Depth=1
    mv	a2, a0
    j	.LBB2_112
.LBB2_115:                              # %append_host_pointer.exit500
    addi	a3, s0, 256
    mv	a0, s3
    mv	a1, s0
    ld	a2, 0(sp)                       # 8-byte Folded Reload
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
    tail	asmx_host_replace
.Lfunc_end2:
    .size	asmx_host_codegen, .Lfunc_end2-asmx_host_codegen
    .cfi_endproc
                                        # -- End function
    .type	verify_no_config,@object        # @verify_no_config
    .section	.rodata,"a",@progbits
    .globl	verify_no_config
verify_no_config:
    .asciz	"--no-default-config"
    .size	verify_no_config, 20

    .type	verify_target,@object           # @verify_target
    .globl	verify_target
verify_target:
    .asciz	"-target"
    .size	verify_target, 8

    .type	verify_object,@object           # @verify_object
    .globl	verify_object
verify_object:
    .asciz	"-c"
    .size	verify_object, 3

    .type	verify_language,@object         # @verify_language
    .globl	verify_language
verify_language:
    .asciz	"-x"
    .size	verify_language, 3

    .type	verify_assembler,@object        # @verify_assembler
    .globl	verify_assembler
verify_assembler:
    .asciz	"assembler"
    .size	verify_assembler, 10

    .type	verify_warnings,@object         # @verify_warnings
    .globl	verify_warnings
verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"
    .size	verify_warnings, 24

    .type	verify_thumb,@object            # @verify_thumb
    .globl	verify_thumb
verify_thumb:
    .asciz	"-mthumb"
    .size	verify_thumb, 8

    .type	verify_power,@object            # @verify_power
    .globl	verify_power
verify_power:
    .asciz	"-mabi=elfv2"
    .size	verify_power, 12

    .type	verify_mips,@object             # @verify_mips
    .globl	verify_mips
verify_mips:
    .asciz	"-mabi=64"
    .size	verify_mips, 9

    .type	verify_mips_o32,@object         # @verify_mips_o32
    .globl	verify_mips_o32
verify_mips_o32:
    .asciz	"-mabi=32"
    .size	verify_mips_o32, 9

    .type	verify_output,@object           # @verify_output
    .globl	verify_output
verify_output:
    .asciz	"-o"
    .size	verify_output, 3

    .type	verify_stdio,@object            # @verify_stdio
    .globl	verify_stdio
verify_stdio:
    .asciz	"-"
    .size	verify_stdio, 2

    .type	verify_null,@object             # @verify_null
    .globl	verify_null
verify_null:
    .asciz	"/dev/null"
    .size	verify_null, 10

    .type	verify_write,@object            # @verify_write
    .globl	verify_write
verify_write:
    .asciz	"wb"
    .size	verify_write, 3

    .type	output_assembly,@object         # @output_assembly
    .globl	output_assembly
output_assembly:
    .asciz	"-S"
    .size	output_assembly, 3

    .type	output_llvm,@object             # @output_llvm
    .globl	output_llvm
output_llvm:
    .asciz	"-emit-llvm"
    .size	output_llvm, 11

    .type	output_object_mode,@object      # @output_object_mode
    .globl	output_object_mode
output_object_mode:
    .asciz	"obj"
    .size	output_object_mode, 4

    .type	output_ir_mode,@object          # @output_ir_mode
    .globl	output_ir_mode
output_ir_mode:
    .asciz	"ir"
    .size	output_ir_mode, 3

    .type	output_optimization,@object     # @output_optimization
    .globl	output_optimization
output_optimization:
    .asciz	"-O2"
    .size	output_optimization, 4

    .type	output_warning,@object          # @output_warning
    .globl	output_warning
output_warning:
    .asciz	"-Wno-override-module"
    .size	output_warning, 21

    .type	output_significance,@object     # @output_significance
    .globl	output_significance
output_significance:
    .asciz	"-fno-addrsig"
    .size	output_significance, 13

    .type	output_identification,@object   # @output_identification
    .globl	output_identification
output_identification:
    .asciz	"-fno-ident"
    .size	output_identification, 11

    .type	output_mips_calls,@object       # @output_mips_calls
    .globl	output_mips_calls
output_mips_calls:
    .asciz	"-mno-abicalls"
    .size	output_mips_calls, 14

    .type	output_mips_pic,@object         # @output_mips_pic
    .globl	output_mips_pic
output_mips_pic:
    .asciz	"-fno-pic"
    .size	output_mips_pic, 9

    .type	output_mips_data,@object        # @output_mips_data
    .globl	output_mips_data
output_mips_data:
    .asciz	"-G0"
    .size	output_mips_data, 4

    .type	output_atomic_inline,@object    # @output_atomic_inline
    .globl	output_atomic_inline
output_atomic_inline:
    .asciz	"-mno-outline-atomics"
    .size	output_atomic_inline, 21

    .type	output_aarch64,@object          # @output_aarch64
    .globl	output_aarch64
output_aarch64:
    .asciz	"aarch64"
    .size	output_aarch64, 8

    .type	output_arm64,@object            # @output_arm64
    .globl	output_arm64
output_arm64:
    .asciz	"arm64"
    .size	output_arm64, 6

    .section	".note.GNU-stack","",@progbits
