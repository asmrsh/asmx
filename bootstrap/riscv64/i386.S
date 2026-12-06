    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_i386_argument              # -- Begin function asmx_i386_argument
    .p2align	1
    .type	asmx_i386_argument,@function
asmx_i386_argument:                     # @asmx_i386_argument
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	ra, 40(sp)                      # 8-byte Folded Spill
    sd	s0, 32(sp)                      # 8-byte Folded Spill
    sd	s1, 24(sp)                      # 8-byte Folded Spill
    sd	s2, 16(sp)                      # 8-byte Folded Spill
    sd	s3, 8(sp)                       # 8-byte Folded Spill
    sd	s4, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    mv	s1, a2
    li	a2, 7
    bne	a3, a2, .LBB0_14
# %bb.1:                                # %next.8
    mv	s3, a4
    mv	s2, a0
    mv	s0, a1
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
    or	a0, a0, a2
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(i386_move_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    call	asmx_streq
    beqz	a0, .LBB0_14
# %bb.2:                                # %next.18
    lbu	a0, 25(s1)
    lbu	a1, 24(s1)
    lbu	a2, 29(s1)
    lbu	a3, 30(s1)
    lbu	a4, 31(s1)
    lbu	a5, 28(s1)
    lbu	a6, 26(s1)
    lbu	a7, 27(s1)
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
    auipc	a1, %got_pcrel_hi(i386_stack_name)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    call	asmx_streq
    beqz	a0, .LBB0_14
# %bb.3:                                # %next.28
    lbu	a0, 17(s1)
    lbu	a1, 16(s1)
    lbu	a2, 21(s1)
    lbu	a3, 22(s1)
    lbu	a4, 23(s1)
    lbu	a5, 20(s1)
    lbu	a6, 18(s1)
    lbu	a7, 19(s1)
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
    bne	a0, a1, .LBB0_14
# %bb.4:                                # %next.36
    lbu	a0, 33(s1)
    lbu	a1, 32(s1)
    lbu	a2, 37(s1)
    lbu	a3, 38(s1)
    lbu	a4, 39(s1)
    lbu	a5, 36(s1)
    lbu	a6, 34(s1)
    lbu	a7, 35(s1)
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
    bne	a0, a1, .LBB0_14
# %bb.5:                                # %next.44
    lbu	a0, 41(s1)
    lbu	a1, 40(s1)
    lbu	a2, 45(s1)
    lbu	a3, 46(s1)
    lbu	a4, 47(s1)
    lbu	a5, 44(s1)
    lbu	a6, 42(s1)
    lbu	a7, 43(s1)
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
    bne	a0, a1, .LBB0_14
# %bb.6:                                # %next.52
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
    slli	a2, a2, 32
    or	a0, a0, a2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_14
# %bb.7:                                # %next.61
    lbu	a1, 1(s0)
    lbu	a2, 0(s0)
    lbu	a3, 5(s0)
    lbu	a4, 6(s0)
    lbu	a5, 7(s0)
    lbu	a6, 4(s0)
    lbu	a7, 2(s0)
    lbu	a0, 3(s0)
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
    andi	a1, a0, 3
    bnez	a1, .LBB0_14
# %bb.8:                                # %next.67
    srli	a0, a0, 2
    addi	s4, a0, -1
    bgeu	s4, s3, .LBB0_14
# %bb.9:                                # %next.76
    lbu	a0, 49(s1)
    lbu	a1, 48(s1)
    lbu	a2, 53(s1)
    lbu	a3, 54(s1)
    lbu	a4, 55(s1)
    lbu	a5, 52(s1)
    lbu	a6, 50(s1)
    lbu	a7, 51(s1)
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
    li	a1, 52
    call	asmx_x86_register
    beqz	a0, .LBB0_14
# %bb.10:                               # %next.84
    lbu	a1, 2(a0)
    li	a2, 120
    bne	a1, a2, .LBB0_14
# %bb.11:                               # %next.90
    mv	a2, a0
    lbu	a0, 1(a0)
    addi	a3, a0, -97
    li	a0, 3
    li	a1, 0
    bltu	a0, a3, .LBB0_15
# %bb.12:                               # %next.90
    li	a4, 1
    beq	a3, a4, .LBB0_15
# %bb.13:                               # %next.106
    mv	a0, s2
    srli	a1, a2, 8
    srli	a3, a2, 16
    srli	a4, a2, 24
    srli	a5, a2, 32
    srli	a6, a2, 40
    srli	a7, a2, 48
    srli	t0, a2, 56
    sb	a5, 4(s0)
    sb	a6, 5(s0)
    sb	a7, 6(s0)
    sb	t0, 7(s0)
    sb	a2, 0(s0)
    sb	a1, 1(s0)
    sb	a3, 2(s0)
    sb	a4, 3(s0)
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s4, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(i386_stack_load)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a1, 1
    j	.LBB0_15
.LBB0_14:
    li	a1, 0
.LBB0_15:                               # %common.ret
    mv	a0, a1
    ld	ra, 40(sp)                      # 8-byte Folded Reload
    ld	s0, 32(sp)                      # 8-byte Folded Reload
    ld	s1, 24(sp)                      # 8-byte Folded Reload
    ld	s2, 16(sp)                      # 8-byte Folded Reload
    ld	s3, 8(sp)                       # 8-byte Folded Reload
    ld	s4, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_i386_argument, .Lfunc_end0-asmx_i386_argument
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_i386                 # -- Begin function asmx_lower_i386
    .p2align	1
    .type	asmx_lower_i386,@function
asmx_lower_i386:                        # @asmx_lower_i386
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
    mv	s0, a5
    mv	s1, a3
    mv	s2, a2
    mv	s3, a1
    mv	s4, a0
    call	asmx_i386_argument
    beqz	a0, .LBB1_3
# %bb.1:
    li	a0, 1
.LBB1_2:                                # %common.ret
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
.LBB1_3:                                # %bb.check.preheader
    .cfi_restore_state
    li	a0, 2
    bltu	s1, a0, .LBB1_11
# %bb.4:                                # %next.147.preheader
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(i386_eax)
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(i386_ecx)
    ld	s5, %pcrel_lo(.Lpcrel_hi3)(a0)
    ld	s6, %pcrel_lo(.Lpcrel_hi4)(a1)
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(i386_edx)
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(i386_cl)
    ld	s7, %pcrel_lo(.Lpcrel_hi5)(a0)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a1)
    sd	a0, 0(sp)                       # 8-byte Folded Spill
    addi	s10, s2, 8
    addi	s11, s1, -1
    li	s8, 37
    j	.LBB1_6
.LBB1_5:                                # %bb.next
                                        #   in Loop: Header=BB1_6 Depth=1
    addi	s11, s11, -1
    addi	s10, s10, 8
    beqz	s11, .LBB1_11
.LBB1_6:                                # %next.147
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s10)
    lbu	a1, 0(s10)
    lbu	a2, 5(s10)
    lbu	a3, 6(s10)
    lbu	a4, 7(s10)
    lbu	a5, 4(s10)
    lbu	a6, 2(s10)
    lbu	a7, 3(s10)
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
    or	s9, a2, a0
    lbu	a0, 0(s9)
    bne	a0, s8, .LBB1_5
# %bb.7:                                # %next.158
                                        #   in Loop: Header=BB1_6 Depth=1
    mv	a0, s5
    mv	a1, s9
    call	asmx_streq
    bnez	a0, .LBB1_5
# %bb.8:                                # %next.166
                                        #   in Loop: Header=BB1_6 Depth=1
    mv	a0, s6
    mv	a1, s9
    call	asmx_streq
    bnez	a0, .LBB1_5
# %bb.9:                                # %next.174
                                        #   in Loop: Header=BB1_6 Depth=1
    mv	a0, s7
    mv	a1, s9
    call	asmx_streq
    bnez	a0, .LBB1_5
# %bb.10:                               # %next.182
                                        #   in Loop: Header=BB1_6 Depth=1
    ld	a0, 0(sp)                       # 8-byte Folded Reload
    mv	a1, s9
    call	asmx_streq
    bnez	a0, .LBB1_5
    j	.LBB1_2
.LBB1_11:                               # %bb.lower
    mv	a0, s4
    mv	a1, s3
    mv	a2, s2
    mv	a3, s1
    mv	a4, s0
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
    tail	asmx_lower_x86_full
.Lfunc_end1:
    .size	asmx_lower_i386, .Lfunc_end1-asmx_lower_i386
    .cfi_endproc
                                        # -- End function
    .type	i386_move_name,@object          # @i386_move_name
    .section	.rodata,"a",@progbits
    .globl	i386_move_name
i386_move_name:
    .asciz	"movl"
    .size	i386_move_name, 5

    .type	i386_stack_name,@object         # @i386_stack_name
    .globl	i386_stack_name
i386_stack_name:
    .asciz	"%esp"
    .size	i386_stack_name, 5

    .type	i386_stack_load,@object         # @i386_stack_load
    .globl	i386_stack_load
i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"
    .size	i386_stack_load, 20

    .type	i386_eax,@object                # @i386_eax
    .globl	i386_eax
i386_eax:
    .asciz	"%eax"
    .size	i386_eax, 5

    .type	i386_ecx,@object                # @i386_ecx
    .globl	i386_ecx
i386_ecx:
    .asciz	"%ecx"
    .size	i386_ecx, 5

    .type	i386_edx,@object                # @i386_edx
    .globl	i386_edx
i386_edx:
    .asciz	"%edx"
    .size	i386_edx, 5

    .type	i386_cl,@object                 # @i386_cl
    .globl	i386_cl
i386_cl:
    .asciz	"%cl"
    .size	i386_cl, 4

    .section	".note.GNU-stack","",@progbits
