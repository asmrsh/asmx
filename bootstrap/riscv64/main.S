    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	host_align                      # -- Begin function host_align
    .p2align	1
    .type	host_align,@function
host_align:                             # @host_align
# %bb.0:                                # %entry
    addi	a0, a0, 15
    andi	a0, a0, -16
    ret
.Lfunc_end0:
    .size	host_align, .Lfunc_end0-host_align
                                        # -- End function
    .globl	main                            # -- Begin function main
    .p2align	1
    .type	main,@function
main:                                   # @main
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
    sd	a1, 128(sp)                     # 8-byte Folded Spill
    sd	a0, 120(sp)                     # 8-byte Folded Spill
    call	asmx_host_assets
    mv	s3, a0
    li	a0, 1
    call	htonl
    addi	a0, a0, -1
    seqz	s1, a0
    li	a2, 8
    mv	a0, s3
    li	a1, 0
    mv	a3, s1
    call	asmx_elf_word
    mv	s6, a0
    srli	a0, a0, 8
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    srli	a0, s6, 16
    sd	a0, 24(sp)                      # 8-byte Folded Spill
    srli	a0, s6, 24
    sd	a0, 16(sp)                      # 8-byte Folded Spill
    srli	s9, s6, 32
    srli	s0, s6, 40
    srli	s10, s6, 48
    srli	s11, s6, 56
    li	a1, 8
    li	a2, 8
    mv	a0, s3
    mv	a3, s1
    call	asmx_elf_word
    mv	s4, a0
    srli	a0, a0, 8
    sd	a0, 112(sp)                     # 8-byte Folded Spill
    srli	a0, s4, 16
    sd	a0, 104(sp)                     # 8-byte Folded Spill
    srli	a0, s4, 24
    sd	a0, 96(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 32
    sd	a0, 40(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 40
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 48
    sd	a0, 56(sp)                      # 8-byte Folded Spill
    srli	a0, s4, 56
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    li	a1, 16
    li	a2, 8
    mv	a0, s3
    mv	a3, s1
    call	asmx_elf_word
    mv	s5, a0
    srli	a0, a0, 8
    sd	a0, 72(sp)                      # 8-byte Folded Spill
    srli	a0, s5, 16
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    srli	a0, s5, 24
    sd	a0, 88(sp)                      # 8-byte Folded Spill
    srli	a0, s5, 32
    sd	a0, 8(sp)                       # 8-byte Folded Spill
    srli	s2, s5, 40
    srli	s7, s5, 48
    srli	s8, s5, 56
    li	a1, 24
    li	a2, 8
    mv	a0, s3
    mv	a3, s1
    call	asmx_elf_word
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(host_os_state)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    sb	s9, 28(a1)
    sb	s0, 29(a1)
    sb	s10, 30(a1)
    sb	s11, 31(a1)
    sb	s6, 24(a1)
    ld	a2, 32(sp)                      # 8-byte Folded Reload
    sb	a2, 25(a1)
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    sb	a2, 26(a1)
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    sb	a2, 27(a1)
.Lpcrel_hi1:
    auipc	a2, %got_pcrel_hi(host_abi_config)
    ld	a3, 40(sp)                      # 8-byte Folded Reload
    sb	a3, 36(a1)
    ld	a2, %pcrel_lo(.Lpcrel_hi1)(a2)
    ld	a3, 64(sp)                      # 8-byte Folded Reload
    sb	a3, 37(a1)
    ld	a3, 56(sp)                      # 8-byte Folded Reload
    sb	a3, 38(a1)
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    sb	a3, 39(a1)
    sb	s4, 32(a1)
    ld	a3, 112(sp)                     # 8-byte Folded Reload
    sb	a3, 33(a1)
    ld	a3, 104(sp)                     # 8-byte Folded Reload
    sb	a3, 34(a1)
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    sb	a3, 35(a1)
    ld	a3, 8(sp)                       # 8-byte Folded Reload
    sb	a3, 4(a2)
    sb	s2, 5(a2)
    sb	s7, 6(a2)
    sb	s8, 7(a2)
    sb	s5, 0(a2)
    ld	a3, 72(sp)                      # 8-byte Folded Reload
    sb	a3, 1(a2)
    srli	a3, a0, 8
    ld	a4, 80(sp)                      # 8-byte Folded Reload
    sb	a4, 2(a2)
    srli	a4, a0, 32
    ld	a5, 88(sp)                      # 8-byte Folded Reload
    sb	a5, 3(a2)
    srli	a5, a0, 40
    sb	a4, 12(a2)
    srli	a4, a0, 48
    sb	a5, 13(a2)
    srli	a5, a0, 56
    sb	a4, 14(a2)
    srli	a4, a0, 16
    sb	a5, 15(a2)
    srli	a5, a0, 24
    sb	s1, 40(a1)
    sb	a0, 8(a2)
    sb	a3, 9(a2)
    sb	a4, 10(a2)
    sb	a5, 11(a2)
    li	a0, 8
    sb	a0, 16(a2)
    sb	s1, 17(a2)
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(host_stat_layout)
    ld	a0, %pcrel_lo(.Lpcrel_hi2)(a0)
    lbu	a2, 32(s3)
    lbu	a3, 33(s3)
    lbu	a4, 34(s3)
    lbu	a5, 35(s3)
.Lpcrel_hi3:
    auipc	a6, %got_pcrel_hi(host_register_state)
    ld	a7, %pcrel_lo(.Lpcrel_hi3)(a6)
.Lpcrel_hi4:
    auipc	a6, %got_pcrel_hi(host_compiler_context)
    sb	a2, 0(a0)
    sb	a3, 1(a0)
    sb	a4, 2(a0)
    sb	a5, 3(a0)
    ld	a6, %pcrel_lo(.Lpcrel_hi4)(a6)
    sb	s1, 4(a0)
    srli	a0, a7, 8
    srli	a2, a7, 16
    srli	a3, a7, 32
    srli	a4, a7, 40
.Lpcrel_hi5:
    auipc	a5, %got_pcrel_hi(host_scanner_state)
    sb	a3, 4(a6)
    ld	a3, %pcrel_lo(.Lpcrel_hi5)(a5)
    srli	a5, a7, 48
    sb	a4, 5(a6)
    srli	a4, a7, 56
    sb	a5, 6(a6)
    srli	a5, a7, 24
    sb	a4, 7(a6)
    addi	a3, a3, 15
    sb	a7, 0(a6)
    sb	a0, 1(a6)
    sb	a2, 2(a6)
    sb	a5, 3(a6)
    andi	a0, a3, 240
    srli	a2, a3, 8
    srli	a4, a3, 32
    srli	a5, a3, 40
    srli	a7, a3, 48
    sb	a4, 12(a6)
    srli	a4, a3, 56
    sb	a5, 13(a6)
.Lpcrel_hi6:
    auipc	a5, %got_pcrel_hi(host_signature_header)
    sb	a7, 14(a6)
    ld	a5, %pcrel_lo(.Lpcrel_hi6)(a5)
    srli	a7, a3, 16
    srli	a3, a3, 24
    sb	a4, 15(a6)
    sb	a0, 8(a6)
    sb	a2, 9(a6)
    sb	a7, 10(a6)
    sb	a3, 11(a6)
    srli	a0, a5, 8
    srli	a2, a5, 16
    srli	a3, a5, 32
    srli	a4, a5, 40
    srli	a7, a5, 48
    sb	a3, 20(a6)
    srli	a3, a5, 56
    sb	a4, 21(a6)
.Lpcrel_hi7:
    auipc	a4, %got_pcrel_hi(host_vector_config)
    sb	a7, 22(a6)
    ld	a4, %pcrel_lo(.Lpcrel_hi7)(a4)
    srli	a7, a5, 24
    sb	a3, 23(a6)
    sb	a5, 16(a6)
    sb	a0, 17(a6)
    sb	a2, 18(a6)
    sb	a7, 19(a6)
    srli	a0, a4, 8
    srli	a2, a4, 16
    srli	a3, a4, 32
    srli	a5, a4, 40
    srli	a7, a4, 48
    sb	a3, 28(a6)
    sb	a5, 29(a6)
.Lpcrel_hi8:
    auipc	a3, %got_pcrel_hi(host_copy_buffer)
    srli	t0, a4, 56
    ld	a5, %pcrel_lo(.Lpcrel_hi8)(a3)
    sb	a7, 30(a6)
    srli	a3, a4, 24
    sb	t0, 31(a6)
    sb	a4, 24(a6)
    sb	a0, 25(a6)
    sb	a2, 26(a6)
    sb	a3, 27(a6)
    srli	a2, a5, 8
    srli	a3, a5, 16
    srli	a0, a5, 32
    srli	a4, a5, 40
.Lpcrel_hi9:
    auipc	a7, %got_pcrel_hi(host_compiler_buffer)
    sb	a0, 36(a6)
    ld	a7, %pcrel_lo(.Lpcrel_hi9)(a7)
    srli	a0, a5, 48
    sb	a4, 37(a6)
    srli	a4, a5, 56
    sb	a0, 38(a6)
    srli	a0, a5, 24
    sb	a4, 39(a6)
    addi	a7, a7, 15
    sb	a2, 33(a6)
    sb	a3, 34(a6)
    andi	a2, a7, 240
    srli	a3, a7, 32
    srli	a4, a7, 40
    sb	a3, 44(a6)
    srli	a3, a7, 48
    sb	a4, 45(a6)
    srli	a4, a7, 56
    sb	a3, 46(a6)
.Lpcrel_hi10:
    auipc	a3, %got_pcrel_hi(host_vector_buffer)
    sb	a4, 47(a6)
    ld	a3, %pcrel_lo(.Lpcrel_hi10)(a3)
    srli	a4, a7, 8
    sb	a2, 40(a6)
    srli	a2, a7, 16
    srli	a7, a7, 24
    sb	a4, 41(a6)
    sb	a2, 42(a6)
    sb	a7, 43(a6)
    srli	a2, a3, 8
    srli	a4, a3, 32
    srli	a7, a3, 40
    sb	a4, 52(a6)
    srli	a4, a3, 48
    sb	a7, 53(a6)
    srli	a7, a3, 56
    sb	a4, 54(a6)
    srli	a4, a3, 16
    sb	a7, 55(a6)
.Lpcrel_hi11:
    auipc	a7, %got_pcrel_hi(host_register_buffer)
    sb	a2, 49(a6)
    ld	a2, %pcrel_lo(.Lpcrel_hi11)(a7)
    sb	a0, 35(a6)
    sb	a5, 32(a6)
    sb	a3, 48(a6)
    srli	a3, a3, 24
    sb	a4, 50(a6)
    sb	a3, 51(a6)
    srli	a0, a2, 32
    srli	a3, a2, 40
    sb	a0, 60(a6)
    srli	a0, a2, 48
    sb	a3, 61(a6)
    srli	a3, a2, 56
    sb	a0, 62(a6)
    srli	a0, a2, 8
    sb	a3, 63(a6)
    srli	a3, a2, 16
    sb	a2, 56(a6)
    sb	a0, 57(a6)
    srli	a0, a1, 8
    srli	a2, a2, 24
    sb	a3, 58(a6)
    srli	a3, a1, 32
    sb	a2, 59(a6)
    srli	a2, a1, 40
    sb	a3, 68(a6)
    srli	a3, a1, 48
    sb	a2, 69(a6)
    srli	a2, a1, 56
    sb	a3, 70(a6)
.Lpcrel_hi12:
    auipc	a3, %got_pcrel_hi(host_float_features)
    sb	a2, 71(a6)
    ld	a2, %pcrel_lo(.Lpcrel_hi12)(a3)
    srli	a3, a1, 16
    sb	a1, 64(a6)
    srli	a1, a1, 24
    sb	a0, 65(a6)
    sb	a3, 66(a6)
    sb	a1, 67(a6)
    srli	a0, a2, 32
    srli	a1, a2, 40
    srli	a3, a2, 48
    sb	a0, 76(a6)
    srli	a0, a2, 56
    sb	a1, 77(a6)
    sb	a3, 78(a6)
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(host_vector_features)
    srli	a3, a2, 8
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
    sb	a0, 79(a6)
    srli	a0, a2, 16
    sb	a2, 72(a6)
    srli	a2, a2, 24
    sb	a3, 73(a6)
    sb	a0, 74(a6)
    sb	a2, 75(a6)
    srli	a0, a1, 32
    srli	a2, a1, 40
    srli	a3, a1, 48
    sb	a0, 92(a6)
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(host_cli_state)
    sb	a2, 93(a6)
    ld	a0, %pcrel_lo(.Lpcrel_hi14)(a0)
    srli	a2, a1, 56
    sb	a3, 94(a6)
    srli	a3, a1, 8
    sb	a2, 95(a6)
    srli	a7, a1, 16
    sb	a1, 88(a6)
    srli	t0, a1, 24
    addi	a0, a0, 15
    sb	a3, 89(a6)
    andi	a4, a0, -16
    li	a2, 8
    ld	a0, 120(sp)                     # 8-byte Folded Reload
    ld	a1, 128(sp)                     # 8-byte Folded Reload
    mv	a3, s1
    sb	a7, 90(a6)
    sb	t0, 91(a6)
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
    tail	asmx_host_main
.Lfunc_end1:
    .size	main, .Lfunc_end1-main
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_signature_cli       # -- Begin function asmx_native_signature_cli
    .p2align	1
    .type	asmx_native_signature_cli,@function
asmx_native_signature_cli:              # @asmx_native_signature_cli
    .cfi_startproc
# %bb.0:                                # %entry
.Lpcrel_hi15:
    auipc	a2, %got_pcrel_hi(host_native_state)
.Lpcrel_hi16:
    auipc	a3, %got_pcrel_hi(host_native_word)
    ld	a2, %pcrel_lo(.Lpcrel_hi15)(a2)
    ld	a3, %pcrel_lo(.Lpcrel_hi16)(a3)
    tail	asmx_register_native_signature
.Lfunc_end2:
    .size	asmx_native_signature_cli, .Lfunc_end2-asmx_native_signature_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_external_data_cli   # -- Begin function asmx_native_external_data_cli
    .p2align	1
    .type	asmx_native_external_data_cli,@function
asmx_native_external_data_cli:          # @asmx_native_external_data_cli
    .cfi_startproc
# %bb.0:                                # %entry
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(host_native_state)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    tail	asmx_register_native_external_data
.Lfunc_end3:
    .size	asmx_native_external_data_cli, .Lfunc_end3-asmx_native_external_data_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_indirect_cli        # -- Begin function asmx_native_indirect_cli
    .p2align	1
    .type	asmx_native_indirect_cli,@function
asmx_native_indirect_cli:               # @asmx_native_indirect_cli
    .cfi_startproc
# %bb.0:                                # %entry
.Lpcrel_hi18:
    auipc	a1, %got_pcrel_hi(host_native_state)
.Lpcrel_hi19:
    auipc	a2, %got_pcrel_hi(host_copy_buffer)
    ld	a1, %pcrel_lo(.Lpcrel_hi18)(a1)
    ld	a2, %pcrel_lo(.Lpcrel_hi19)(a2)
    tail	asmx_register_native_indirect
.Lfunc_end4:
    .size	asmx_native_indirect_cli, .Lfunc_end4-asmx_native_indirect_cli
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_option_flags        # -- Begin function asmx_native_option_flags
    .p2align	1
    .type	asmx_native_option_flags,@function
asmx_native_option_flags:               # @asmx_native_option_flags
# %bb.0:                                # %entry
.Lpcrel_hi20:
    auipc	a0, %got_pcrel_hi(host_native_state)
    ld	a0, %pcrel_lo(.Lpcrel_hi20)(a0)
    lbu	a1, 12(a0)
    lbu	a2, 13(a0)
    lbu	a3, 14(a0)
    lbu	a4, 15(a0)
    lbu	a5, 9(a0)
    lbu	a6, 10(a0)
    lbu	a7, 11(a0)
    lbu	t0, 8(a0)
    lbu	t1, 21(a0)
    slli	a2, a2, 8
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a1, a2
    or	a3, a3, a4
    or	a2, a5, t0
    or	a4, a7, a6
    or	a1, a1, a3
    lbu	a3, 20(a0)
    lbu	a5, 22(a0)
    lbu	a6, 23(a0)
    or	a2, a2, a4
    slli	t1, t1, 8
    lbu	a4, 16(a0)
    lbu	a7, 17(a0)
    lbu	t0, 18(a0)
    lbu	t2, 19(a0)
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a3, t1, a3
    or	a5, a6, a5
    or	a3, a3, a5
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t2, t2, 24
    or	a4, a7, a4
    or	a5, t2, t0
    or	a4, a4, a5
    lbu	a5, 61(a0)
    or	a3, a3, a4
    or	a1, a1, a2
    lbu	a2, 60(a0)
    lbu	a4, 62(a0)
    lbu	a6, 63(a0)
    lbu	a7, 57(a0)
    slli	a5, a5, 8
    lbu	t0, 56(a0)
    lbu	t1, 58(a0)
    lbu	a0, 59(a0)
    or	a2, a2, a5
    slli	a4, a4, 16
    slli	a6, a6, 24
    slli	a7, a7, 8
    or	a4, a6, a4
    or	a5, a7, t0
    slli	t1, t1, 16
    slli	a0, a0, 24
    snez	a3, a3
    or	a0, a0, t1
    or	a2, a2, a4
    or	a0, a0, a5
    snez	a1, a1
    or	a0, a0, a2
    slli	a3, a3, 1
    snez	a0, a0
    or	a1, a1, a3
    slli	a0, a0, 2
    or	a0, a0, a1
    ret
.Lfunc_end5:
    .size	asmx_native_option_flags, .Lfunc_end5-asmx_native_option_flags
                                        # -- End function
    .globl	asmx_set_system_os              # -- Begin function asmx_set_system_os
    .p2align	1
    .type	asmx_set_system_os,@function
asmx_set_system_os:                     # @asmx_set_system_os
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
.Lpcrel_hi22:
    auipc	a0, %got_pcrel_hi(host_abi_config)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a0)
.Lpcrel_hi21:
    auipc	a0, %got_pcrel_hi(host_cli_state)
.Lpcrel_hi23:
    auipc	a2, %got_pcrel_hi(host_os_state)
    lbu	a3, 0(a1)
    lbu	a4, 1(a1)
    lbu	a5, 2(a1)
    lbu	a6, 3(a1)
    lbu	a7, 4(a1)
    lbu	t0, 5(a1)
    lbu	t1, 6(a1)
    lbu	t2, 7(a1)
    ld	a0, %pcrel_lo(.Lpcrel_hi21)(a0)
    ld	s0, %pcrel_lo(.Lpcrel_hi23)(a2)
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    slli	t0, t0, 8
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a3, a3, a4
    or	a2, a6, a5
    lbu	a4, 32(s0)
    lbu	a5, 33(s0)
    or	a6, t0, a7
    or	a7, t2, t1
    or	a2, a2, a3
    or	a6, a7, a6
    lbu	a3, 34(s0)
    lbu	a7, 35(s0)
    slli	a5, a5, 8
    lbu	t0, 37(s0)
    or	a4, a4, a5
    lbu	a5, 36(s0)
    lbu	t1, 38(s0)
    lbu	t2, 39(s0)
    slli	a3, a3, 16
    slli	a7, a7, 24
    or	a7, a7, a3
    slli	t0, t0, 8
    or	a5, t0, a5
    addi	a0, a0, 15
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	t0, t2, t1
    andi	a0, a0, -16
    ld	a0, 8(a0)
    lbu	a3, 17(a1)
    or	a1, t0, a5
    slli	a6, a6, 32
    or	a4, a7, a4
    slli	a5, a1, 32
    or	a1, a6, a2
    or	a2, a5, a4
    call	asmx_choose_os_pack
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	a0, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end6:
    .size	asmx_set_system_os, .Lfunc_end6-asmx_set_system_os
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_path_status           # -- Begin function asmx_host_path_status
    .p2align	1
    .type	asmx_host_path_status,@function
asmx_host_path_status:                  # @asmx_host_path_status
    .cfi_startproc
# %bb.0:                                # %entry
.Lpcrel_hi24:
    auipc	a2, %got_pcrel_hi(host_stat_buffer)
    ld	a2, %pcrel_lo(.Lpcrel_hi24)(a2)
.Lpcrel_hi25:
    auipc	a3, %got_pcrel_hi(host_stat_layout)
    ld	a3, %pcrel_lo(.Lpcrel_hi25)(a3)
    addi	a2, a2, 15
    andi	a2, a2, -16
    tail	asmx_host_stat_paths
.Lfunc_end7:
    .size	asmx_host_path_status, .Lfunc_end7-asmx_host_path_status
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_compile_diagnostic    # -- Begin function asmx_host_compile_diagnostic
    .p2align	1
    .type	asmx_host_compile_diagnostic,@function
asmx_host_compile_diagnostic:           # @asmx_host_compile_diagnostic
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    sd	s0, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
.Lpcrel_hi26:
    auipc	a0, %got_pcrel_hi(host_os_state)
    ld	a0, %pcrel_lo(.Lpcrel_hi26)(a0)
    lbu	a1, 113(a0)
    lbu	a2, 112(a0)
    lbu	a3, 117(a0)
    lbu	a4, 118(a0)
    lbu	a5, 119(a0)
    lbu	a6, 116(a0)
    lbu	a7, 114(a0)
    lbu	t0, 115(a0)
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
    beqz	a1, .LBB8_2
# %bb.1:                                # %next.256
    lbu	a2, 105(a0)
    lbu	a3, 104(a0)
    lbu	a4, 106(a0)
    lbu	a5, 107(a0)
    lbu	a6, 108(a0)
    lbu	a7, 109(a0)
    slli	a2, a2, 8
    lbu	t0, 120(a0)
    lbu	t1, 121(a0)
    lbu	t2, 122(a0)
    lbu	t3, 123(a0)
    or	a2, a2, a3
    slli	a4, a4, 16
    lbu	a3, 110(a0)
    slli	a5, a5, 24
    lbu	t4, 111(a0)
    or	a4, a4, a5
    slli	a7, a7, 8
    or	a2, a2, a4
    or	a4, a7, a6
    slli	a3, a3, 16
.Lpcrel_hi27:
    auipc	a5, %got_pcrel_hi(host_compiler_buffer)
    slli	t4, t4, 24
    ld	a5, %pcrel_lo(.Lpcrel_hi27)(a5)
    or	a3, t4, a3
    lbu	a6, 124(a0)
    lbu	a7, 125(a0)
    lbu	t4, 126(a0)
    lbu	a0, 127(a0)
    or	a3, a3, a4
    slli	a3, a3, 32
    addi	a5, a5, 15
    andi	s0, a5, -16
    lui	a4, 2
    or	a3, a3, a2
    add	a2, s0, a4
    sb	a6, 12(a2)
    sb	a7, 13(a2)
    sb	t4, 14(a2)
    sb	a0, 15(a2)
    sb	t0, 8(a2)
    sb	t1, 9(a2)
    sb	t2, 10(a2)
    sb	t3, 11(a2)
    mv	a0, s0
    call	asmx_render
    j	.LBB8_3
.LBB8_2:                                # %bb.absent
.Lpcrel_hi28:
    auipc	a0, %got_pcrel_hi(host_register_state)
    ld	a0, %pcrel_lo(.Lpcrel_hi28)(a0)
    lbu	a1, 153(a0)
    lbu	a2, 152(a0)
    lbu	a3, 157(a0)
    lbu	a4, 158(a0)
    lbu	a5, 159(a0)
    lbu	a6, 156(a0)
    lbu	a7, 154(a0)
    lbu	a0, 155(a0)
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
.LBB8_3:                                # %common.ret
    mv	a0, s0
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    ld	s0, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end8:
    .size	asmx_host_compile_diagnostic, .Lfunc_end8-asmx_host_compile_diagnostic
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_compile_source        # -- Begin function asmx_host_compile_source
    .p2align	1
    .type	asmx_host_compile_source,@function
asmx_host_compile_source:               # @asmx_host_compile_source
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
    .cfi_remember_state
.Lpcrel_hi30:
    auipc	a1, %got_pcrel_hi(host_abi_config)
    ld	s3, %pcrel_lo(.Lpcrel_hi30)(a1)
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(host_cli_state)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    lbu	s0, 16(s3)
    lbu	s1, 17(s3)
    addi	a1, a1, 15
    andi	s2, a1, -16
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(host_compiler_context)
.Lpcrel_hi32:
    auipc	a3, %got_pcrel_hi(host_native_state)
    ld	a2, %pcrel_lo(.Lpcrel_hi31)(a1)
    ld	a3, %pcrel_lo(.Lpcrel_hi32)(a3)
    mv	a1, s2
    mv	a4, s0
    mv	a5, s1
    call	asmx_compile_source
    beqz	a0, .LBB9_4
# %bb.1:                                # %next.312
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(host_register_state)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
.Lpcrel_hi34:
    auipc	a2, %got_pcrel_hi(host_os_state)
    lbu	a3, 160(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi34)(a2)
    sb	a3, 105(s2)
    lbu	a2, 9(a1)
    lbu	a3, 8(a1)
    lbu	a4, 13(a1)
    lbu	a5, 14(a1)
    lbu	a6, 15(a1)
    lbu	a7, 12(a1)
    lbu	t0, 10(a1)
    lbu	t1, 11(a1)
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
    beqz	a2, .LBB9_4
# %bb.2:                                # %next.323
    lbu	a2, 2(a1)
    lbu	a3, 3(a1)
    lbu	a1, 1(a1)
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a1, a1, 8
    or	a1, a1, a2
    lui	a3, 16382
    and	a3, a3, a1
    beqz	a3, .LBB9_4
# %bb.3:                                # %next.329
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a4, 10(s3)
    lbu	a5, 11(s3)
    slli	a1, a1, 8
    or	a1, a1, a2
    lbu	a2, 12(s3)
    lbu	a6, 13(s3)
    lbu	a7, 14(s3)
    lbu	t0, 15(s3)
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a4, a4, a5
.Lpcrel_hi35:
    auipc	a5, %got_pcrel_hi(host_compiler_buffer)
    ld	a5, %pcrel_lo(.Lpcrel_hi35)(a5)
    slli	a6, a6, 8
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a2, a6, a2
    or	a6, t0, a7
    or	a6, a6, a2
.Lpcrel_hi36:
    auipc	a2, %got_pcrel_hi(host_register_state)
    addi	a5, a5, 15
    ld	a2, %pcrel_lo(.Lpcrel_hi36)(a2)
    or	a1, a1, a4
    slli	a4, a6, 32
    andi	a5, a5, -16
    or	a4, a4, a1
    mv	a1, s2
    mv	a6, s0
    mv	a7, s1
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
    tail	asmx_link_sdk
.LBB9_4:                                # %bb.done
    .cfi_restore_state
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
.Lfunc_end9:
    .size	asmx_host_compile_source, .Lfunc_end9-asmx_host_compile_source
    .cfi_endproc
                                        # -- End function
    .type	host_cli_state,@object          # @host_cli_state
    .bss
    .globl	host_cli_state
host_cli_state:
    .zero	575
    .size	host_cli_state, 575

    .type	host_native_state,@object       # @host_native_state
    .globl	host_native_state
host_native_state:
    .zero	312
    .size	host_native_state, 312

    .type	host_native_word,@object        # @host_native_word
    .globl	host_native_word
host_native_word:
    .zero	8
    .size	host_native_word, 8

    .type	host_compiler_context,@object   # @host_compiler_context
    .globl	host_compiler_context
host_compiler_context:
    .zero	96
    .size	host_compiler_context, 96

    .type	host_os_state,@object           # @host_os_state
    .globl	host_os_state
host_os_state:
    .zero	128
    .size	host_os_state, 128

    .type	host_register_state,@object     # @host_register_state
    .globl	host_register_state
host_register_state:
    .zero	176
    .size	host_register_state, 176

    .type	host_scanner_state,@object      # @host_scanner_state
    .globl	host_scanner_state
host_scanner_state:
    .zero	9207
    .size	host_scanner_state, 9207

    .type	host_signature_header,@object   # @host_signature_header
    .globl	host_signature_header
host_signature_header:
    .zero	800
    .size	host_signature_header, 800

    .type	host_vector_config,@object      # @host_vector_config
    .globl	host_vector_config
host_vector_config:
    .zero	4
    .size	host_vector_config, 4

    .type	host_vector_features,@object    # @host_vector_features
    .globl	host_vector_features
host_vector_features:
    .zero	2
    .size	host_vector_features, 2

    .type	host_float_features,@object     # @host_float_features
    .globl	host_float_features
host_float_features:
    .zero	8
    .size	host_float_features, 8

    .type	host_copy_buffer,@object        # @host_copy_buffer
    .globl	host_copy_buffer
host_copy_buffer:
    .zero	8192
    .size	host_copy_buffer, 8192

    .type	host_compiler_buffer,@object    # @host_compiler_buffer
    .globl	host_compiler_buffer
host_compiler_buffer:
    .zero	20527
    .size	host_compiler_buffer, 20527

    .type	host_vector_buffer,@object      # @host_vector_buffer
    .globl	host_vector_buffer
host_vector_buffer:
    .zero	65536
    .size	host_vector_buffer, 65536

    .type	host_register_buffer,@object    # @host_register_buffer
    .globl	host_register_buffer
host_register_buffer:
    .zero	8224
    .size	host_register_buffer, 8224

    .type	host_stat_buffer,@object        # @host_stat_buffer
    .globl	host_stat_buffer
host_stat_buffer:
    .zero	271
    .size	host_stat_buffer, 271

    .type	host_stat_layout,@object        # @host_stat_layout
    .globl	host_stat_layout
host_stat_layout:
    .zero	5
    .size	host_stat_layout, 5

    .type	host_abi_config,@object         # @host_abi_config
    .globl	host_abi_config
host_abi_config:
    .zero	24
    .size	host_abi_config, 24

    .section	".note.GNU-stack","",@progbits
