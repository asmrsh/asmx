    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	sparc_fp_name                   # -- Begin function sparc_fp_name
    .p2align	1
    .type	sparc_fp_name,@function
sparc_fp_name:                          # @sparc_fp_name
# %bb.0:                                # %entry
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    slli	a0, a0, 2
    add	a0, a0, a1
    ret
.Lfunc_end0:
    .size	sparc_fp_name, .Lfunc_end0-sparc_fp_name
                                        # -- End function
    .globl	asmx_sparc_fp_argument          # -- Begin function asmx_sparc_fp_argument
    .p2align	1
    .type	asmx_sparc_fp_argument,@function
asmx_sparc_fp_argument:                 # @asmx_sparc_fp_argument
# %bb.0:                                # %entry
    li	a2, 4
    beq	a1, a2, .LBB1_2
# %bb.1:                                # %entry
    li	a1, 11
    mul	a0, a0, a1
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(sparc_float_arguments)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    add	a0, a0, a1
    ret
.LBB1_2:
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    slli	a0, a0, 3
    add	a0, a0, a1
    addi	a0, a0, 4
    ret
.Lfunc_end1:
    .size	asmx_sparc_fp_argument, .Lfunc_end1-asmx_sparc_fp_argument
                                        # -- End function
    .globl	asmx_sparc_fp_call_name         # -- Begin function asmx_sparc_fp_call_name
    .p2align	1
    .type	asmx_sparc_fp_call_name,@function
asmx_sparc_fp_call_name:                # @asmx_sparc_fp_call_name
# %bb.0:                                # %entry
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(sparc_float_call_arguments)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a1)
    slli	a2, a0, 2
    slli	a0, a0, 3
    add	a0, a0, a2
    add	a0, a0, a1
    ret
.Lfunc_end2:
    .size	asmx_sparc_fp_call_name, .Lfunc_end2-asmx_sparc_fp_call_name
                                        # -- End function
    .globl	asmx_sparc_fp_call_argument     # -- Begin function asmx_sparc_fp_call_argument
    .p2align	1
    .type	asmx_sparc_fp_call_argument,@function
asmx_sparc_fp_call_argument:            # @asmx_sparc_fp_call_argument
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	s0, 40(sp)                      # 8-byte Folded Spill
    sd	s1, 32(sp)                      # 8-byte Folded Spill
    sd	s2, 24(sp)                      # 8-byte Folded Spill
    sd	s3, 16(sp)                      # 8-byte Folded Spill
    sd	s4, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset s0, -8
    .cfi_offset s1, -16
    .cfi_offset s2, -24
    .cfi_offset s3, -32
    .cfi_offset s4, -40
    mv	a5, a1
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(sparc_float_call_arguments)
    ld	a4, %pcrel_lo(.Lpcrel_hi4)(a1)
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    addi	a6, a3, -4
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    slli	a7, a2, 2
    seqz	a6, a6
    slli	a2, a2, 3
    slli	a6, a6, 2
    add	a7, a7, a2
    or	a2, a6, a2
    add	a4, a4, a7
    add	a1, a1, a2
    srli	a2, a1, 8
    srli	a6, a1, 16
    srli	a7, a1, 24
    srli	t0, a1, 32
    srli	t1, a1, 40
    srli	t2, a1, 48
    srli	t3, a1, 56
    addi	t4, a1, 4
    srli	t5, t4, 8
    srli	t6, t4, 16
    srli	s0, t4, 24
    srli	s1, t4, 32
    srli	s2, t4, 40
    srli	s3, t4, 48
    srli	s4, t4, 56
    sb	t0, 12(a5)
    sb	t1, 13(a5)
    sb	t2, 14(a5)
    sb	t3, 15(a5)
    sb	a1, 8(a5)
    sb	a2, 9(a5)
    sb	a6, 10(a5)
    sb	a7, 11(a5)
    sb	s1, 20(a5)
    sb	s2, 21(a5)
    sb	s3, 22(a5)
    sb	s4, 23(a5)
    li	a1, 4
    sb	t4, 16(a5)
    sb	t5, 17(a5)
    sb	t6, 18(a5)
    sb	s0, 19(a5)
    beq	a3, a1, .LBB3_2
# %bb.1:                                # %entry
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(sparc_read_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    j	.LBB3_3
.LBB3_2:
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(sparc_read_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
.LBB3_3:                                # %entry
    mv	a2, a5
    mv	a3, a4
    ld	s0, 40(sp)                      # 8-byte Folded Reload
    ld	s1, 32(sp)                      # 8-byte Folded Reload
    ld	s2, 24(sp)                      # 8-byte Folded Reload
    ld	s3, 16(sp)                      # 8-byte Folded Reload
    ld	s4, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end3:
    .size	asmx_sparc_fp_call_argument, .Lfunc_end3-asmx_sparc_fp_call_argument
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_fp_register          # -- Begin function asmx_sparc_fp_register
    .p2align	1
    .type	asmx_sparc_fp_register,@function
asmx_sparc_fp_register:                 # @asmx_sparc_fp_register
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
    mv	s1, a2
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1573
    bne	a2, a3, .LBB4_5
# %bb.1:                                # %next.78
    mv	s0, a1
    addi	a0, a0, 2
    mv	a1, s1
    call	asmx_literal
    beqz	a0, .LBB4_5
# %bb.2:                                # %next.87
    lbu	a0, 1(s1)
    lbu	a1, 0(s1)
    lbu	a2, 2(s1)
    lbu	a3, 3(s1)
    slli	a0, a0, 8
    lbu	a4, 5(s1)
    lbu	a5, 6(s1)
    lbu	a6, 7(s1)
    lbu	a7, 4(s1)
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
    slli	a2, a1, 32
    li	a1, 32
    or	a0, a0, a2
    bne	s0, a1, .LBB4_4
# %bb.3:                                # %bb.single
    bgeu	a0, a1, .LBB4_5
    j	.LBB4_6
.LBB4_4:                                # %next.93
    sltiu	a1, a0, 64
    xori	a1, a1, 1
    andi	a2, a0, 1
    or	a1, a1, a2
    beqz	a1, .LBB4_6
.LBB4_5:                                # %bb.invalid
    li	a0, -1
.LBB4_6:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end4:
    .size	asmx_sparc_fp_register, .Lfunc_end4-asmx_sparc_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fp_pair                   # -- Begin function sparc_fp_pair
    .p2align	1
    .type	sparc_fp_pair,@function
sparc_fp_pair:                          # @sparc_fp_pair
# %bb.0:                                # %entry
    addi	sp, sp, -16
    sd	s0, 8(sp)                       # 8-byte Folded Spill
    sd	s1, 0(sp)                       # 8-byte Folded Spill
.Lpcrel_hi8:
    auipc	a2, %got_pcrel_hi(sparc_float_registers)
    ld	a2, %pcrel_lo(.Lpcrel_hi8)(a2)
    slli	a1, a1, 2
    add	a1, a1, a2
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    addi	t0, a1, 4
    srli	t1, a1, 56
    srli	t2, t0, 8
    srli	t3, t0, 16
    srli	t4, t0, 24
    srli	t5, t0, 32
    srli	t6, t0, 40
    srli	s0, t0, 48
    srli	s1, t0, 56
    sb	a5, 12(a0)
    sb	a6, 13(a0)
    sb	a7, 14(a0)
    sb	t1, 15(a0)
    sb	a1, 8(a0)
    sb	a2, 9(a0)
    sb	a3, 10(a0)
    sb	a4, 11(a0)
    sb	t5, 20(a0)
    sb	t6, 21(a0)
    sb	s0, 22(a0)
    sb	s1, 23(a0)
    sb	t0, 16(a0)
    sb	t2, 17(a0)
    sb	t3, 18(a0)
    sb	t4, 19(a0)
    ld	s0, 8(sp)                       # 8-byte Folded Reload
    ld	s1, 0(sp)                       # 8-byte Folded Reload
    addi	sp, sp, 16
    ret
.Lfunc_end5:
    .size	sparc_fp_pair, .Lfunc_end5-sparc_fp_pair
                                        # -- End function
    .globl	asmx_sparc_float_read           # -- Begin function asmx_sparc_float_read
    .p2align	1
    .type	asmx_sparc_float_read,@function
asmx_sparc_float_read:                  # @asmx_sparc_float_read
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	s0, 40(sp)                      # 8-byte Folded Spill
    sd	s1, 32(sp)                      # 8-byte Folded Spill
    sd	s2, 24(sp)                      # 8-byte Folded Spill
    sd	s3, 16(sp)                      # 8-byte Folded Spill
    sd	s4, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset s0, -8
    .cfi_offset s1, -16
    .cfi_offset s2, -24
    .cfi_offset s3, -32
    .cfi_offset s4, -40
    mv	a5, a1
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    slli	a2, a2, 2
    add	a1, a1, a2
    srli	a2, a1, 8
    srli	a6, a1, 16
    srli	a7, a1, 24
    srli	t0, a1, 32
    srli	t1, a1, 40
    srli	t2, a1, 48
    srli	t3, a1, 56
    addi	t4, a1, 4
    srli	t5, t4, 8
    srli	t6, t4, 16
    srli	s0, t4, 24
    srli	s1, t4, 32
    srli	s2, t4, 40
    srli	s3, t4, 48
    srli	s4, t4, 56
    sb	t0, 12(a5)
    sb	t1, 13(a5)
    sb	t2, 14(a5)
    sb	t3, 15(a5)
    sb	a1, 8(a5)
    sb	a2, 9(a5)
    sb	a6, 10(a5)
    sb	a7, 11(a5)
    sb	s1, 20(a5)
    sb	s2, 21(a5)
    sb	s3, 22(a5)
    sb	s4, 23(a5)
    li	a1, 32
    sb	t4, 16(a5)
    sb	t5, 17(a5)
    sb	t6, 18(a5)
    sb	s0, 19(a5)
    beq	a3, a1, .LBB6_2
# %bb.1:                                # %entry
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(sparc_read_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    j	.LBB6_3
.LBB6_2:
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(sparc_read_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
.LBB6_3:                                # %entry
    mv	a2, a5
    mv	a3, a4
    ld	s0, 40(sp)                      # 8-byte Folded Reload
    ld	s1, 32(sp)                      # 8-byte Folded Reload
    ld	s2, 24(sp)                      # 8-byte Folded Reload
    ld	s3, 16(sp)                      # 8-byte Folded Reload
    ld	s4, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end6:
    .size	asmx_sparc_float_read, .Lfunc_end6-asmx_sparc_float_read
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_write          # -- Begin function asmx_sparc_float_write
    .p2align	1
    .type	asmx_sparc_float_write,@function
asmx_sparc_float_write:                 # @asmx_sparc_float_write
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -48
    .cfi_def_cfa_offset 48
    sd	s0, 40(sp)                      # 8-byte Folded Spill
    sd	s1, 32(sp)                      # 8-byte Folded Spill
    sd	s2, 24(sp)                      # 8-byte Folded Spill
    sd	s3, 16(sp)                      # 8-byte Folded Spill
    sd	s4, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset s0, -8
    .cfi_offset s1, -16
    .cfi_offset s2, -24
    .cfi_offset s3, -32
    .cfi_offset s4, -40
    mv	a5, a1
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    slli	a2, a2, 2
    add	a1, a1, a2
    srli	a2, a1, 8
    srli	a6, a1, 16
    srli	a7, a1, 24
    srli	t0, a1, 32
    srli	t1, a1, 40
    srli	t2, a1, 48
    srli	t3, a1, 56
    addi	t4, a1, 4
    srli	t5, t4, 8
    srli	t6, t4, 16
    srli	s0, t4, 24
    srli	s1, t4, 32
    srli	s2, t4, 40
    srli	s3, t4, 48
    srli	s4, t4, 56
    sb	t0, 12(a5)
    sb	t1, 13(a5)
    sb	t2, 14(a5)
    sb	t3, 15(a5)
    sb	a1, 8(a5)
    sb	a2, 9(a5)
    sb	a6, 10(a5)
    sb	a7, 11(a5)
    sb	s1, 20(a5)
    sb	s2, 21(a5)
    sb	s3, 22(a5)
    sb	s4, 23(a5)
    li	a1, 32
    sb	t4, 16(a5)
    sb	t5, 17(a5)
    sb	t6, 18(a5)
    sb	s0, 19(a5)
    beq	a3, a1, .LBB7_2
# %bb.1:                                # %entry
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(sparc_write_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    j	.LBB7_3
.LBB7_2:
.Lpcrel_hi13:
    auipc	a1, %got_pcrel_hi(sparc_write_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
.LBB7_3:                                # %entry
    mv	a2, a5
    mv	a3, a4
    ld	s0, 40(sp)                      # 8-byte Folded Reload
    ld	s1, 32(sp)                      # 8-byte Folded Reload
    ld	s2, 24(sp)                      # 8-byte Folded Reload
    ld	s3, 16(sp)                      # 8-byte Folded Reload
    ld	s4, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    addi	sp, sp, 48
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end7:
    .size	asmx_sparc_float_write, .Lfunc_end7-asmx_sparc_float_write
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_return         # -- Begin function asmx_sparc_float_return
    .p2align	1
    .type	asmx_sparc_float_return,@function
asmx_sparc_float_return:                # @asmx_sparc_float_return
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
    mv	s0, a1
.Lpcrel_hi15:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a1)
    srli	a3, a1, 8
    srli	a4, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a6, 12(s0)
    sb	a7, 13(s0)
    sb	t0, 14(s0)
    sb	t1, 15(s0)
    sb	a1, 8(s0)
    sb	a3, 9(s0)
    sb	a4, 10(s0)
    sb	a5, 11(s0)
    addi	a1, a1, 4
    srli	a3, a1, 8
    srli	a4, a1, 16
    srli	a5, a1, 24
    srli	a6, a1, 32
    srli	a7, a1, 40
    srli	t0, a1, 48
    srli	t1, a1, 56
    sb	a6, 20(s0)
    sb	a7, 21(s0)
    sb	t0, 22(s0)
    sb	t1, 23(s0)
    li	a6, 4
    sb	a1, 16(s0)
    sb	a3, 17(s0)
    sb	a4, 18(s0)
    sb	a5, 19(s0)
    beq	a2, a6, .LBB8_2
# %bb.1:                                # %entry
.Lpcrel_hi17:
    auipc	a1, %got_pcrel_hi(sparc_read_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a1)
    j	.LBB8_3
.LBB8_2:
.Lpcrel_hi16:
    auipc	a1, %got_pcrel_hi(sparc_read_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a1)
.LBB8_3:                                # %entry
.Lpcrel_hi18:
    auipc	a2, %got_pcrel_hi(sparc_fp_result)
    ld	s1, %pcrel_lo(.Lpcrel_hi18)(a2)
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
.Lpcrel_hi19:
    auipc	a1, %got_pcrel_hi(sparc_fp_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi19)(a1)
    mv	a2, s0
    mv	a3, s1
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    tail	asmx_render
.Lfunc_end8:
    .size	asmx_sparc_float_return, .Lfunc_end8-asmx_sparc_float_return
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_clobbers       # -- Begin function asmx_sparc_float_clobbers
    .p2align	1
    .type	asmx_sparc_float_clobbers,@function
asmx_sparc_float_clobbers:              # @asmx_sparc_float_clobbers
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
    mv	s0, a1
.Lpcrel_hi20:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
.Lpcrel_hi21:
    auipc	a2, %got_pcrel_hi(sparc_fp_kill)
    ld	s1, %pcrel_lo(.Lpcrel_hi20)(a1)
    ld	s2, %pcrel_lo(.Lpcrel_hi21)(a2)
    li	s3, 64
.LBB9_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    mv	a1, s2
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    addi	s3, s3, -1
    addi	s1, s1, 4
    bnez	s3, .LBB9_1
# %bb.2:                                # %next.234
.Lpcrel_hi22:
    auipc	a1, %got_pcrel_hi(sparc_fcc_clobbers)
    ld	a1, %pcrel_lo(.Lpcrel_hi22)(a1)
    mv	a2, s0
    li	a3, 0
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
    tail	asmx_render
.Lfunc_end9:
    .size	asmx_sparc_float_clobbers, .Lfunc_end9-asmx_sparc_float_clobbers
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fcc                       # -- Begin function sparc_fcc
    .p2align	1
    .type	sparc_fcc,@function
sparc_fcc:                              # @sparc_fcc
# %bb.0:                                # %entry
    lui	a1, 407094
    lbu	a2, 1(a0)
    lbu	a3, 0(a0)
    lbu	a4, 2(a0)
    lbu	a5, 3(a0)
    slli	a2, a2, 8
    or	a2, a2, a3
    slliw	a3, a4, 16
    slliw	a4, a5, 24
    slli	a2, a2, 48
    or	a3, a3, a4
    srli	a2, a2, 48
    or	a2, a2, a3
    addi	a1, a1, 1573
    bne	a2, a1, .LBB10_2
# %bb.1:                                # %next.252
    lbu	a1, 5(a0)
    lbu	a0, 4(a0)
    slli	a1, a1, 8
    or	a0, a0, a1
    slli	a0, a0, 48
    srli	a0, a0, 48
    addi	a0, a0, -48
    li	a1, 4
    bltu	a0, a1, .LBB10_3
.LBB10_2:
    li	a0, 0
    ret
.LBB10_3:                               # %next.260
.Lpcrel_hi23:
    auipc	a1, %got_pcrel_hi(sparc_fcc_names)
    ld	a1, %pcrel_lo(.Lpcrel_hi23)(a1)
    slli	a2, a0, 2
    add	a0, a0, a2
    add	a0, a0, a1
    ret
.Lfunc_end10:
    .size	sparc_fcc, .Lfunc_end10-sparc_fcc
                                        # -- End function
    .globl	sparc_fp_convert                # -- Begin function sparc_fp_convert
    .p2align	1
    .type	sparc_fp_convert,@function
sparc_fp_convert:                       # @sparc_fp_convert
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
    .cfi_remember_state
    mv	s0, a1
    li	a1, 4
    bne	a3, a1, .LBB11_12
# %bb.1:                                # %next.278
    mv	s1, a2
    mv	s5, a0
.Lpcrel_hi24:
    auipc	a0, %got_pcrel_hi(sparc_fp_conversions)
    ld	a1, %pcrel_lo(.Lpcrel_hi24)(a0)
    li	a2, 21
    mv	s2, a4
    mv	a0, a4
    call	asmx_x86_find
    beqz	a0, .LBB11_13
# %bb.2:                                # %next.287
    lbu	a1, 17(s1)
    lbu	a2, 16(s1)
    lbu	a3, 21(s1)
    lbu	a4, 22(s1)
    lbu	a5, 23(s1)
    lbu	a6, 20(s1)
    lbu	a7, 18(s1)
    lbu	t0, 19(s1)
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
    bne	a1, a2, .LBB11_12
# %bb.3:                                # %next.301
    lbu	a1, 9(s1)
    lbu	a2, 8(s1)
    lbu	a3, 13(s1)
    lbu	a4, 14(s1)
    lbu	a5, 15(s1)
    lbu	a6, 12(s1)
    lbu	a7, 10(s1)
    lbu	t0, 11(s1)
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
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1573
    bne	a2, a3, .LBB11_12
# %bb.4:                                # %next.78.i
    lbu	s7, 18(a0)
    lbu	s6, 19(a0)
    mv	s4, a0
    lbu	s3, 20(a0)
    addi	a0, a1, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB11_13
# %bb.5:                                # %next.87.i
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    zext.b	s8, s7
    li	a1, 32
    or	s9, a2, a0
    bne	s8, a1, .LBB11_7
# %bb.6:                                # %bb.single.i
    li	a0, 31
    bgeu	a0, s9, .LBB11_8
    j	.LBB11_12
.LBB11_7:                               # %next.93.i
    sltiu	a0, s9, 64
    xori	a0, a0, 1
    andi	a1, s9, 1
    addi	a2, s9, 1
    or	a0, a0, a1
    seqz	a1, a2
    or	a0, a0, a1
    bnez	a0, .LBB11_12
.LBB11_8:                               # %next.314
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
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    lui	a2, 6
    srli	a1, a1, 48
    addi	a2, a2, 1573
    bne	a1, a2, .LBB11_12
# %bb.9:                                # %next.78.i43
    addi	a0, a0, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB11_13
# %bb.10:                               # %next.87.i47
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    zext.b	s6, s6
    li	a1, 32
    or	s7, a2, a0
    bne	s6, a1, .LBB11_14
# %bb.11:                               # %bb.single.i57
    li	a1, 31
    mv	a0, s5
    bgeu	a1, s7, .LBB11_15
.LBB11_12:
    li	a0, 0
.LBB11_13:                              # %common.ret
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB11_14:                              # %next.93.i51
    .cfi_restore_state
    sltiu	a0, s7, 64
    xori	a0, a0, 1
    andi	a1, s7, 1
    addi	a2, s7, 1
    or	a0, a0, a1
    seqz	a1, a2
    or	a1, a1, a0
    mv	a0, s5
    bnez	a1, .LBB11_12
.LBB11_15:                              # %next.327
.Lpcrel_hi25:
    auipc	a1, %got_pcrel_hi(sparc_float_registers)
    ld	s5, %pcrel_lo(.Lpcrel_hi25)(a1)
    slli	s9, s9, 2
    add	s9, s9, s5
    srli	a1, s9, 8
    srli	a2, s9, 16
    srli	a3, s9, 24
    srli	a4, s9, 32
    srli	a5, s9, 40
    srli	a6, s9, 48
    srli	a7, s9, 56
    addi	t0, s9, 4
    srli	t1, t0, 8
    srli	t2, t0, 16
    srli	t3, t0, 24
    srli	t4, t0, 32
    srli	t5, t0, 40
    srli	t6, t0, 48
    srli	s1, t0, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s9, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    sb	t4, 20(s0)
    sb	t5, 21(s0)
    sb	t6, 22(s0)
    sb	s1, 23(s0)
    li	a1, 32
    sb	t0, 16(s0)
    sb	t1, 17(s0)
    sb	t2, 18(s0)
    sb	t3, 19(s0)
    beq	s8, a1, .LBB11_17
# %bb.16:                               # %next.327
.Lpcrel_hi27:
    auipc	a1, %got_pcrel_hi(sparc_read_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi27)(a1)
    j	.LBB11_18
.LBB11_17:
.Lpcrel_hi26:
    auipc	a1, %got_pcrel_hi(sparc_read_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi26)(a1)
.LBB11_18:                              # %next.327
.Lpcrel_hi28:
    auipc	a2, %got_pcrel_hi(sparc_fp_left)
    ld	s1, %pcrel_lo(.Lpcrel_hi28)(a2)
    mv	a2, s0
    mv	a3, s1
    call	asmx_render
    lbu	a1, 1(s2)
    lbu	a2, 0(s2)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    lui	a2, 7
    srli	a1, a1, 48
    addi	a2, a2, -1690
    bne	a1, a2, .LBB11_20
# %bb.19:                               # %next.345
.Lpcrel_hi29:
    auipc	a1, %got_pcrel_hi(sparc_fp_signed_word)
.Lpcrel_hi30:
    auipc	a2, %got_pcrel_hi(sparc_fp_left)
    ld	a1, %pcrel_lo(.Lpcrel_hi29)(a1)
    ld	a3, %pcrel_lo(.Lpcrel_hi30)(a2)
    mv	a2, s0
    call	asmx_render
.LBB11_20:                              # %bb.conversion
    addi	s4, s4, 8
    srli	a1, s4, 8
    srli	a2, s4, 16
    srli	a3, s4, 24
    srli	a4, s4, 32
    srli	a5, s4, 40
    srli	a6, s4, 48
    srli	a7, s4, 56
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	s3, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s4, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    srli	a1, s1, 8
    srli	a2, s1, 16
    srli	a3, s1, 24
    srli	a4, s1, 32
    srli	a5, s1, 40
    srli	a6, s1, 48
    srli	a7, s1, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	s1, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
.Lpcrel_hi31:
    auipc	a1, %got_pcrel_hi(sparc_fp_unary)
    ld	a1, %pcrel_lo(.Lpcrel_hi31)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    slli	s7, s7, 2
    add	s5, s5, s7
    srli	a1, s5, 8
    srli	a2, s5, 16
    srli	a3, s5, 24
    srli	a4, s5, 32
    srli	a5, s5, 40
    srli	a6, s5, 48
    srli	a7, s5, 56
    addi	t0, s5, 4
    srli	t1, t0, 8
    srli	t2, t0, 16
    srli	t3, t0, 24
    srli	t4, t0, 32
    srli	t5, t0, 40
    srli	t6, t0, 48
    srli	s1, t0, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s5, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    sb	t4, 20(s0)
    sb	t5, 21(s0)
    sb	t6, 22(s0)
    sb	s1, 23(s0)
    li	a1, 32
    sb	t0, 16(s0)
    sb	t1, 17(s0)
    sb	t2, 18(s0)
    sb	t3, 19(s0)
    beq	s6, a1, .LBB11_22
# %bb.21:                               # %bb.conversion
.Lpcrel_hi33:
    auipc	a1, %got_pcrel_hi(sparc_write_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi33)(a1)
    j	.LBB11_23
.LBB11_22:
.Lpcrel_hi32:
    auipc	a1, %got_pcrel_hi(sparc_write_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi32)(a1)
.LBB11_23:                              # %bb.conversion
.Lpcrel_hi34:
    auipc	a2, %got_pcrel_hi(sparc_fp_result)
    ld	a3, %pcrel_lo(.Lpcrel_hi34)(a2)
    mv	a2, s0
    call	asmx_render
    li	a0, 1
    j	.LBB11_13
.Lfunc_end11:
    .size	sparc_fp_convert, .Lfunc_end11-sparc_fp_convert
    .cfi_endproc
                                        # -- End function
    .globl	sparc_fp_compare                # -- Begin function sparc_fp_compare
    .p2align	1
    .type	sparc_fp_compare,@function
sparc_fp_compare:                       # @sparc_fp_compare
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
    sd	s8, 0(sp)                       # 8-byte Folded Spill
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
    .cfi_remember_state
    mv	s2, a3
    mv	s3, a2
    mv	s0, a1
    mv	s1, a0
.Lpcrel_hi35:
    auipc	a0, %got_pcrel_hi(sparc_fp_compares)
    ld	a1, %pcrel_lo(.Lpcrel_hi35)(a0)
    li	a2, 9
    mv	a0, a4
    call	asmx_x86_find
    beqz	a0, .LBB12_22
# %bb.1:                                # %next.403
    li	a1, 4
    beq	s2, a1, .LBB12_8
# %bb.2:                                # %next.403
    li	a1, 6
    bne	s2, a1, .LBB12_21
# %bb.3:                                # %next.412
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 13(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 12(s3)
    lbu	a7, 10(s3)
    lbu	t0, 11(s3)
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
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slliw	a3, a4, 16
    slliw	a4, a5, 24
    or	a3, a3, a4
    slli	a2, a2, 48
    srli	a2, a2, 48
    lui	a4, 407094
    or	a2, a2, a3
    addi	a3, a4, 1573
    bne	a2, a3, .LBB12_21
# %bb.4:                                # %next.252.i
    lbu	a2, 5(a1)
    lbu	a1, 4(a1)
    slli	a2, a2, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    srli	a1, a1, 48
    addi	a1, a1, -48
    li	a2, 3
    bltu	a2, a1, .LBB12_21
# %bb.5:                                # %sparc_fcc.exit
.Lpcrel_hi37:
    auipc	a2, %got_pcrel_hi(sparc_fcc_names)
    ld	s2, %pcrel_lo(.Lpcrel_hi37)(a2)
    slli	a2, a1, 2
    add	a1, a1, a2
    add	s2, s2, a1
    beqz	s2, .LBB12_21
# %bb.6:                                # %next.419
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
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
    bne	a1, a2, .LBB12_21
# %bb.7:
    addi	s3, s3, 16
    j	.LBB12_9
.LBB12_8:
.Lpcrel_hi36:
    auipc	a1, %got_pcrel_hi(sparc_fcc_names)
    ld	s2, %pcrel_lo(.Lpcrel_hi36)(a1)
.LBB12_9:                               # %bb.operands
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 13(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 12(s3)
    lbu	a7, 10(s3)
    lbu	t0, 11(s3)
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
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1573
    bne	a2, a3, .LBB12_21
# %bb.10:                               # %next.78.i
    lbu	s4, 8(a0)
    addi	a0, a1, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB12_22
# %bb.11:                               # %next.87.i
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 2(s0)
    lbu	a3, 3(s0)
    slli	a0, a0, 8
    lbu	a4, 5(s0)
    lbu	a5, 6(s0)
    lbu	a6, 7(s0)
    lbu	a7, 4(s0)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    zext.b	s5, s4
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	s4, a1, a0
    beqz	s5, .LBB12_13
# %bb.12:                               # %bb.single.i
    li	a0, 31
    bgeu	a0, s4, .LBB12_14
    j	.LBB12_21
.LBB12_13:                              # %next.93.i
    sltiu	a0, s4, 64
    xori	a0, a0, 1
    andi	a1, s4, 1
    addi	a2, s4, 1
    or	a0, a0, a1
    seqz	a1, a2
    or	a0, a0, a1
    bnez	a0, .LBB12_21
.LBB12_14:                              # %next.446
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
    lbu	a0, 0(a0)
    li	a1, 44
    bne	a0, a1, .LBB12_21
# %bb.15:                               # %next.454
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
    lbu	a1, 1(a0)
    lbu	a2, 0(a0)
    slli	a1, a1, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    lui	a2, 6
    srli	a1, a1, 48
    addi	a2, a2, 1573
    bne	a1, a2, .LBB12_21
# %bb.16:                               # %next.78.i49
    addi	a0, a0, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB12_22
# %bb.17:                               # %next.87.i53
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	s5, .LBB12_20
# %bb.18:                               # %bb.single.i63
    li	s5, 32
    bgeu	s6, s5, .LBB12_21
# %bb.19:
.Lpcrel_hi39:
    auipc	a0, %got_pcrel_hi(sparc_read_single)
    ld	s3, %pcrel_lo(.Lpcrel_hi39)(a0)
    j	.LBB12_24
.LBB12_20:                              # %next.93.i57
    sltiu	a0, s6, 64
    xori	a0, a0, 1
    andi	a1, s6, 1
    addi	a2, s6, 1
    or	a0, a0, a1
    seqz	a1, a2
    or	a0, a0, a1
    beqz	a0, .LBB12_23
.LBB12_21:
    li	a0, 0
.LBB12_22:                              # %common.ret
    ld	ra, 72(sp)                      # 8-byte Folded Reload
    ld	s0, 64(sp)                      # 8-byte Folded Reload
    ld	s1, 56(sp)                      # 8-byte Folded Reload
    ld	s2, 48(sp)                      # 8-byte Folded Reload
    ld	s3, 40(sp)                      # 8-byte Folded Reload
    ld	s4, 32(sp)                      # 8-byte Folded Reload
    ld	s5, 24(sp)                      # 8-byte Folded Reload
    ld	s6, 16(sp)                      # 8-byte Folded Reload
    ld	s7, 8(sp)                       # 8-byte Folded Reload
    ld	s8, 0(sp)                       # 8-byte Folded Reload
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
    addi	sp, sp, 80
    .cfi_def_cfa_offset 0
    ret
.LBB12_23:
    .cfi_restore_state
.Lpcrel_hi38:
    auipc	a0, %got_pcrel_hi(sparc_read_double)
    ld	s3, %pcrel_lo(.Lpcrel_hi38)(a0)
    li	s5, 64
.LBB12_24:                              # %next.467
.Lpcrel_hi40:
    auipc	a0, %got_pcrel_hi(sparc_float_registers)
    ld	s7, %pcrel_lo(.Lpcrel_hi40)(a0)
    slli	a0, s4, 2
    add	a1, a0, s7
    addi	s4, s7, 4
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    add	a0, a0, s4
    srli	t0, a1, 56
    srli	t1, a0, 8
    srli	t2, a0, 16
    srli	t3, a0, 24
    srli	t4, a0, 32
    srli	t5, a0, 40
    srli	t6, a0, 48
    srli	s8, a0, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	a1, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    sb	t4, 20(s0)
    sb	t5, 21(s0)
    sb	t6, 22(s0)
    sb	s8, 23(s0)
    sb	a0, 16(s0)
    sb	t1, 17(s0)
    sb	t2, 18(s0)
    sb	t3, 19(s0)
.Lpcrel_hi41:
    auipc	a0, %got_pcrel_hi(sparc_fp_left)
    ld	a3, %pcrel_lo(.Lpcrel_hi41)(a0)
    mv	a0, s1
    mv	a1, s3
    mv	a2, s0
    call	asmx_render
    slli	s6, s6, 2
    add	s7, s7, s6
    srli	a1, s7, 8
    srli	a2, s7, 16
    srli	a3, s7, 24
    srli	a4, s7, 32
    srli	a5, s7, 40
    srli	a6, s7, 48
    add	s4, s4, s6
    srli	a7, s7, 56
    srli	t0, s4, 8
    srli	t1, s4, 16
    srli	t2, s4, 24
    srli	t3, s4, 32
    srli	t4, s4, 40
    srli	t5, s4, 48
    srli	t6, s4, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	a7, 15(s0)
    sb	s7, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    sb	t3, 20(s0)
    sb	t4, 21(s0)
    sb	t5, 22(s0)
    sb	t6, 23(s0)
    sb	s4, 16(s0)
    sb	t0, 17(s0)
    sb	t1, 18(s0)
    sb	t2, 19(s0)
.Lpcrel_hi42:
    auipc	a1, %got_pcrel_hi(sparc_fp_right)
    ld	a3, %pcrel_lo(.Lpcrel_hi42)(a1)
    mv	a1, s3
    mv	a2, s0
    call	asmx_render
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
    sb	s5, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
.Lpcrel_hi43:
    auipc	a1, %got_pcrel_hi(sparc_fp_predicates)
    ld	a1, %pcrel_lo(.Lpcrel_hi43)(a1)
    mv	a2, s0
    mv	a3, s2
    call	asmx_render
    li	a0, 1
    j	.LBB12_22
.Lfunc_end12:
    .size	sparc_fp_compare, .Lfunc_end12-sparc_fp_compare
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_float_branch         # -- Begin function asmx_sparc_float_branch
    .p2align	1
    .type	asmx_sparc_float_branch,@function
asmx_sparc_float_branch:                # @asmx_sparc_float_branch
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
    .cfi_remember_state
    mv	s0, a4
    mv	s4, a3
    mv	s3, a2
    mv	s1, a1
    mv	s2, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
    lbu	a3, 6(s3)
    lbu	a4, 7(s3)
    lbu	a5, 4(s3)
    lbu	a6, 2(s3)
    lbu	a7, 3(s3)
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
.Lpcrel_hi44:
    auipc	a1, %got_pcrel_hi(sparc_fp_branches)
    ld	a1, %pcrel_lo(.Lpcrel_hi44)(a1)
    li	a2, 9
    call	asmx_x86_find
    beqz	a0, .LBB13_14
# %bb.1:                                # %next.522
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 10(s3)
    lbu	a4, 11(s3)
    slli	a1, a1, 8
    lbu	a5, 13(s3)
    lbu	a6, 14(s3)
    lbu	a7, 15(s3)
    lbu	t0, 12(s3)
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
    li	a3, 2
    or	a1, a1, a2
    beq	s4, a3, .LBB13_15
# %bb.2:                                # %next.522
    li	a2, 4
    beq	s4, a2, .LBB13_8
# %bb.3:                                # %next.522
    li	a2, 6
    bne	s4, a2, .LBB13_13
# %bb.4:                                # %next.526
    lbu	a1, 0(a1)
    li	a2, 44
    bne	a1, a2, .LBB13_13
# %bb.5:                                # %next.534
    mv	s5, a0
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
    or	s4, a2, a0
.Lpcrel_hi46:
    auipc	a0, %got_pcrel_hi(sparc_fp_taken)
    ld	a1, %pcrel_lo(.Lpcrel_hi46)(a0)
    mv	a0, s4
    call	asmx_streq
    bnez	a0, .LBB13_7
# %bb.6:                                # %next.544
.Lpcrel_hi47:
    auipc	a0, %got_pcrel_hi(sparc_fp_not_taken)
    ld	a1, %pcrel_lo(.Lpcrel_hi47)(a0)
    mv	a0, s4
    call	asmx_streq
    beqz	a0, .LBB13_14
.LBB13_7:                               # %bb.plain.thread
    lbu	a0, 25(s3)
    lbu	a1, 24(s3)
    lbu	a2, 26(s3)
    lbu	a3, 27(s3)
    slli	a0, a0, 8
    lbu	a4, 29(s3)
    lbu	a5, 30(s3)
    lbu	a6, 31(s3)
    lbu	a7, 28(s3)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    addi	s3, s3, 16
    or	a1, a1, a3
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a1, a1, a0
    mv	a0, s5
.LBB13_8:                               # %next.567
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    lbu	a4, 2(a1)
    lbu	a5, 3(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slliw	a3, a4, 16
    slliw	a4, a5, 24
    or	a3, a3, a4
    slli	a2, a2, 48
    srli	a2, a2, 48
    lui	a4, 407094
    or	a2, a2, a3
    addi	a3, a4, 1573
    bne	a2, a3, .LBB13_13
# %bb.9:                                # %next.252.i
    lbu	a2, 5(a1)
    lbu	a1, 4(a1)
    slli	a2, a2, 8
    or	a1, a1, a2
    slli	a1, a1, 48
    srli	a1, a1, 48
    addi	a1, a1, -48
    li	a2, 3
    bltu	a2, a1, .LBB13_13
# %bb.10:                               # %sparc_fcc.exit
.Lpcrel_hi48:
    auipc	a2, %got_pcrel_hi(sparc_fcc_names)
    ld	s4, %pcrel_lo(.Lpcrel_hi48)(a2)
    slli	a2, a1, 2
    add	a1, a1, a2
    add	s4, s4, a1
    beqz	s4, .LBB13_13
# %bb.11:                               # %next.572
    lbu	a1, 17(s3)
    lbu	a2, 16(s3)
    lbu	a3, 21(s3)
    lbu	a4, 22(s3)
    lbu	a5, 23(s3)
    lbu	a6, 20(s3)
    lbu	a7, 18(s3)
    lbu	t0, 19(s3)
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
    bne	a1, a2, .LBB13_13
# %bb.12:                               # %next.580
    mv	s5, a0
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
    slli	a1, a2, 32
    or	a1, a1, a0
    j	.LBB13_16
.LBB13_13:
    li	a0, 0
.LBB13_14:                              # %common.ret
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
.LBB13_15:
    .cfi_restore_state
    mv	s5, a0
.Lpcrel_hi45:
    auipc	a0, %got_pcrel_hi(sparc_fcc_names)
    ld	s4, %pcrel_lo(.Lpcrel_hi45)(a0)
.LBB13_16:                              # %bb.condition
    mv	a0, a1
    call	asmx_native_label
    beqz	a0, .LBB13_14
# %bb.17:                               # %next.587
    mv	s3, a0
    lbu	a1, 8(s5)
    sb	zero, 0(s2)
    sb	zero, 0(s0)
    li	a0, 5
    beqz	a1, .LBB13_14
# %bb.18:                               # %next.587
    li	a0, 15
    bne	a1, a0, .LBB13_20
# %bb.19:
.Lpcrel_hi49:
    auipc	a0, %got_pcrel_hi(sparc_fp_jump)
    ld	a1, %pcrel_lo(.Lpcrel_hi49)(a0)
    j	.LBB13_21
.LBB13_20:                              # %next.599
    sb	zero, 4(s1)
    sb	zero, 5(s1)
    sb	zero, 6(s1)
    sb	zero, 7(s1)
    sb	a1, 0(s1)
    sb	zero, 1(s1)
    sb	zero, 2(s1)
    sb	zero, 3(s1)
.Lpcrel_hi50:
    auipc	a0, %got_pcrel_hi(sparc_fp_mask)
    ld	a1, %pcrel_lo(.Lpcrel_hi50)(a0)
    mv	a0, s2
    mv	a2, s1
    mv	a3, s4
    call	asmx_render
.Lpcrel_hi51:
    auipc	a0, %got_pcrel_hi(sparc_fp_branch)
    ld	a1, %pcrel_lo(.Lpcrel_hi51)(a0)
.LBB13_21:                              # %bb.transfer
    mv	a0, s0
    mv	a2, s1
    mv	a3, s3
    call	asmx_render
    li	a0, 5
    j	.LBB13_14
.Lfunc_end13:
    .size	asmx_sparc_float_branch, .Lfunc_end13-asmx_sparc_float_branch
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_sparc_float          # -- Begin function asmx_lower_sparc_float
    .p2align	1
    .type	asmx_lower_sparc_float,@function
asmx_lower_sparc_float:                 # @asmx_lower_sparc_float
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
    .cfi_remember_state
    mv	s3, a3
    mv	s2, a2
    mv	s0, a1
    mv	s4, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 5(a2)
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
    or	s1, a2, a0
.Lpcrel_hi52:
    auipc	a0, %got_pcrel_hi(sparc_float_operations)
    ld	a1, %pcrel_lo(.Lpcrel_hi52)(a0)
    li	a2, 17
    mv	a0, s1
    call	asmx_x86_find
    beqz	a0, .LBB14_4
# %bb.1:                                # %next.640
    lbu	s6, 16(a0)
    andi	s5, s6, 1
    bnez	s5, .LBB14_6
# %bb.2:                                # %next.640
    li	s1, 64
    li	a1, 1
    bgeu	a1, s6, .LBB14_7
.LBB14_3:
    li	a1, 4
    beq	s3, a1, .LBB14_8
    j	.LBB14_33
.LBB14_4:                               # %bb.compare
    mv	a0, s4
    mv	a1, s0
    mv	a2, s2
    mv	a3, s3
    mv	a4, s1
    call	sparc_fp_compare
    beqz	a0, .LBB14_14
.LBB14_5:                               # %common.ret
    li	a0, 1
    j	.LBB14_34
.LBB14_6:
    li	s1, 32
    li	a1, 1
    bltu	a1, s6, .LBB14_3
.LBB14_7:                               # %next.640
    li	a1, 6
    bne	s3, a1, .LBB14_33
.LBB14_8:                               # %next.655
    lbu	a1, 17(s2)
    lbu	a2, 16(s2)
    lbu	a3, 21(s2)
    lbu	a4, 22(s2)
    lbu	a5, 23(s2)
    lbu	a6, 20(s2)
    lbu	a7, 18(s2)
    lbu	t0, 19(s2)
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
    bne	a1, a2, .LBB14_33
# %bb.9:                                # %next.663
    lbu	a1, 9(s2)
    lbu	a2, 8(s2)
    lbu	a3, 13(s2)
    lbu	a4, 14(s2)
    lbu	a5, 15(s2)
    lbu	a6, 12(s2)
    lbu	a7, 10(s2)
    lbu	t0, 11(s2)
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
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1573
    bne	a2, a3, .LBB14_33
# %bb.10:                               # %next.78.i
    mv	s8, a0
    addi	a0, a1, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB14_34
# %bb.11:                               # %next.87.i
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	s5, .LBB14_15
# %bb.12:                               # %bb.single.i
    li	a1, 31
    bltu	a1, a0, .LBB14_33
# %bb.13:
.Lpcrel_hi54:
    auipc	a1, %got_pcrel_hi(sparc_read_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi54)(a1)
    j	.LBB14_17
.LBB14_14:                              # %next.796
    mv	a0, s4
    mv	a1, s0
    mv	a2, s2
    mv	a3, s3
    mv	a4, s1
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    tail	sparc_fp_convert
.LBB14_15:                              # %next.93.i
    .cfi_restore_state
    .cfi_remember_state
    sltiu	a1, a0, 64
    xori	a1, a1, 1
    andi	a2, a0, 1
    addi	a3, a0, 1
    or	a1, a1, a2
    seqz	a2, a3
    or	a1, a1, a2
    bnez	a1, .LBB14_33
# %bb.16:
.Lpcrel_hi53:
    auipc	a1, %got_pcrel_hi(sparc_read_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi53)(a1)
.LBB14_17:                              # %next.676
.Lpcrel_hi55:
    auipc	a2, %got_pcrel_hi(sparc_float_registers)
    ld	s7, %pcrel_lo(.Lpcrel_hi55)(a2)
    slli	a0, a0, 2
    add	a0, a0, s7
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    addi	t0, a0, 4
    srli	t1, a0, 56
    srli	t2, t0, 8
    srli	t3, t0, 16
    srli	t4, t0, 24
    srli	t5, t0, 32
    srli	t6, t0, 40
    srli	s3, t0, 48
    srli	s9, t0, 56
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t1, 15(s0)
    sb	a0, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    sb	t5, 20(s0)
    sb	t6, 21(s0)
    sb	s3, 22(s0)
    sb	s9, 23(s0)
    sb	t0, 16(s0)
    sb	t2, 17(s0)
    sb	t3, 18(s0)
    sb	t4, 19(s0)
.Lpcrel_hi56:
    auipc	a0, %got_pcrel_hi(sparc_fp_left)
    ld	s3, %pcrel_lo(.Lpcrel_hi56)(a0)
    mv	a0, s4
    mv	a2, s0
    mv	a3, s3
    call	asmx_render
    lbu	a1, 25(s2)
    lbu	a2, 24(s2)
    lbu	a3, 26(s2)
    lbu	a4, 27(s2)
    slli	a1, a1, 8
    lbu	a5, 29(s2)
    lbu	a6, 30(s2)
    lbu	a7, 31(s2)
    lbu	t0, 28(s2)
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
    li	a3, 1
    or	a1, a1, a2
    bgeu	a3, s6, .LBB14_22
.LBB14_18:                              # %bb.result
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1573
    bne	a2, a3, .LBB14_33
# %bb.19:                               # %next.78.i100
    mv	s4, a0
    addi	a0, a1, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB14_34
# %bb.20:                               # %next.87.i104
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	s5, .LBB14_26
# %bb.21:                               # %bb.single.i114
    li	a1, 31
    mv	a0, s4
    bgeu	a1, s2, .LBB14_27
    j	.LBB14_33
.LBB14_22:                              # %next.692
    lbu	a2, 1(a1)
    lbu	a3, 0(a1)
    slli	a2, a2, 8
    or	a2, a2, a3
    slli	a2, a2, 48
    lui	a3, 6
    srli	a2, a2, 48
    addi	a3, a3, 1573
    bne	a2, a3, .LBB14_33
# %bb.23:                               # %next.78.i76
    mv	s4, a0
    addi	a0, a1, 2
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB14_34
# %bb.24:                               # %next.87.i80
    lbu	a0, 1(s0)
    lbu	a1, 0(s0)
    lbu	a2, 5(s0)
    lbu	a3, 6(s0)
    lbu	a4, 7(s0)
    lbu	a5, 4(s0)
    lbu	a6, 2(s0)
    lbu	a7, 3(s0)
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
    beqz	s5, .LBB14_30
# %bb.25:                               # %bb.single.i90
    li	a1, 31
    mv	a0, s4
    bgeu	a1, a2, .LBB14_31
    j	.LBB14_33
.LBB14_26:                              # %next.93.i108
    sltiu	a0, s2, 64
    xori	a0, a0, 1
    andi	a1, s2, 1
    addi	a2, s2, 1
    or	a0, a0, a1
    seqz	a1, a2
    or	a1, a1, a0
    mv	a0, s4
    bnez	a1, .LBB14_33
.LBB14_27:                              # %next.736
    li	a1, 3
    bltu	a1, s6, .LBB14_37
# %bb.28:                               # %next.741
    li	a1, 1
    bltu	a1, s6, .LBB14_35
# %bb.29:                               # %next.741
.Lpcrel_hi59:
    auipc	a1, %got_pcrel_hi(sparc_fp_binary)
    ld	a1, %pcrel_lo(.Lpcrel_hi59)(a1)
    j	.LBB14_36
.LBB14_30:                              # %next.93.i84
    sltiu	a0, a2, 64
    xori	a0, a0, 1
    andi	a1, a2, 1
    addi	a3, a2, 1
    or	a0, a0, a1
    seqz	a1, a3
    or	a1, a1, a0
    mv	a0, s4
    bnez	a1, .LBB14_33
.LBB14_31:                              # %next.703
    lbu	a1, 33(s2)
    lbu	a3, 32(s2)
    lbu	a4, 37(s2)
    lbu	a5, 38(s2)
    lbu	a6, 39(s2)
    lbu	a7, 36(s2)
    lbu	t0, 34(s2)
    lbu	t1, 35(s2)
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
    lbu	a1, 0(a1)
    li	a3, 44
    bne	a1, a3, .LBB14_33
# %bb.32:                               # %next.711
.Lpcrel_hi57:
    auipc	a1, %got_pcrel_hi(sparc_fp_right)
    ld	a4, %pcrel_lo(.Lpcrel_hi57)(a1)
    mv	a1, s0
    mv	a3, s1
    call	asmx_sparc_float_read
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
    j	.LBB14_18
.LBB14_33:
    li	a0, 0
.LBB14_34:                              # %common.ret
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
    addi	sp, sp, 96
    .cfi_def_cfa_offset 0
    ret
.LBB14_35:
    .cfi_restore_state
.Lpcrel_hi58:
    auipc	a1, %got_pcrel_hi(sparc_fp_unary)
    ld	a1, %pcrel_lo(.Lpcrel_hi58)(a1)
.LBB14_36:                              # %next.741
    addi	s8, s8, 8
    srli	a2, s8, 8
    srli	a3, s8, 16
    srli	a4, s8, 24
    srli	a5, s8, 32
    srli	a6, s8, 40
    srli	a7, s8, 48
    srli	t0, s8, 56
    sb	zero, 4(s0)
    sb	zero, 5(s0)
    sb	zero, 6(s0)
    sb	zero, 7(s0)
.Lpcrel_hi60:
    auipc	t1, %got_pcrel_hi(sparc_fp_left)
    sb	s1, 0(s0)
    sb	zero, 1(s0)
    sb	zero, 2(s0)
    sb	zero, 3(s0)
    ld	t1, %pcrel_lo(.Lpcrel_hi60)(t1)
    sb	a5, 12(s0)
    sb	a6, 13(s0)
    sb	a7, 14(s0)
    sb	t0, 15(s0)
    sb	s8, 8(s0)
    sb	a2, 9(s0)
    sb	a3, 10(s0)
    sb	a4, 11(s0)
    srli	a2, t1, 8
    srli	a3, t1, 16
    srli	a4, t1, 24
    srli	a5, t1, 32
    srli	a6, t1, 40
    srli	a7, t1, 48
    srli	t0, t1, 56
.Lpcrel_hi61:
    auipc	t2, %got_pcrel_hi(sparc_fp_right)
    ld	t2, %pcrel_lo(.Lpcrel_hi61)(t2)
    sb	a5, 20(s0)
    sb	a6, 21(s0)
    sb	a7, 22(s0)
    sb	t0, 23(s0)
    sb	t1, 16(s0)
    sb	a2, 17(s0)
    sb	a3, 18(s0)
    sb	a4, 19(s0)
    srli	a2, t2, 8
    srli	a3, t2, 16
    srli	a4, t2, 24
    srli	a5, t2, 32
    srli	a6, t2, 40
    srli	a7, t2, 48
    srli	t0, t2, 56
    sb	a5, 28(s0)
    sb	a6, 29(s0)
    sb	a7, 30(s0)
    sb	t0, 31(s0)
    sb	t2, 24(s0)
    sb	a2, 25(s0)
    sb	a3, 26(s0)
    sb	a4, 27(s0)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi62:
    auipc	a1, %got_pcrel_hi(sparc_fp_result)
    ld	s3, %pcrel_lo(.Lpcrel_hi62)(a1)
.LBB14_37:                              # %bb.store
    slli	s2, s2, 2
    add	s2, s2, s7
    srli	a1, s2, 8
    srli	a2, s2, 16
    srli	a3, s2, 24
    srli	a4, s2, 32
    srli	a5, s2, 40
    srli	a6, s2, 48
    addi	a7, s2, 4
    srli	t0, s2, 56
    srli	t1, a7, 8
    srli	t2, a7, 16
    srli	t3, a7, 24
    srli	t4, a7, 32
    srli	t5, a7, 40
    srli	t6, a7, 48
    srli	s1, a7, 56
    sb	a4, 12(s0)
    sb	a5, 13(s0)
    sb	a6, 14(s0)
    sb	t0, 15(s0)
    sb	s2, 8(s0)
    sb	a1, 9(s0)
    sb	a2, 10(s0)
    sb	a3, 11(s0)
    sb	t4, 20(s0)
    sb	t5, 21(s0)
    sb	t6, 22(s0)
    sb	s1, 23(s0)
    sb	a7, 16(s0)
    sb	t1, 17(s0)
    sb	t2, 18(s0)
    sb	t3, 19(s0)
    bnez	s5, .LBB14_39
# %bb.38:                               # %bb.store
.Lpcrel_hi64:
    auipc	a1, %got_pcrel_hi(sparc_write_double)
    ld	a1, %pcrel_lo(.Lpcrel_hi64)(a1)
    j	.LBB14_40
.LBB14_39:
.Lpcrel_hi63:
    auipc	a1, %got_pcrel_hi(sparc_write_single)
    ld	a1, %pcrel_lo(.Lpcrel_hi63)(a1)
.LBB14_40:                              # %bb.store
    mv	a2, s0
    mv	a3, s3
    call	asmx_render
    j	.LBB14_5
.Lfunc_end14:
    .size	asmx_lower_sparc_float, .Lfunc_end14-asmx_lower_sparc_float
    .cfi_endproc
                                        # -- End function
    .type	sparc_float_registers,@object   # @sparc_float_registers
    .section	.rodata,"a",@progbits
    .globl	sparc_float_registers
sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"
    .size	sparc_float_registers, 256

    .type	sparc_float_arguments,@object   # @sparc_float_arguments
    .globl	sparc_float_arguments
sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"
    .size	sparc_float_arguments, 66

    .type	sparc_float_call_arguments,@object # @sparc_float_call_arguments
    .globl	sparc_float_call_arguments
sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"
    .size	sparc_float_call_arguments, 72

    .type	sparc_float_operations,@object  # @sparc_float_operations
    .globl	sparc_float_operations
sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"
    .size	sparc_float_operations, 273

    .type	sparc_fp_left,@object           # @sparc_fp_left
    .globl	sparc_fp_left
sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"
    .size	sparc_fp_left, 21

    .type	sparc_fp_right,@object          # @sparc_fp_right
    .globl	sparc_fp_right
sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"
    .size	sparc_fp_right, 22

    .type	sparc_fp_result,@object         # @sparc_fp_result
    .globl	sparc_fp_result
sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"
    .size	sparc_fp_result, 23

    .type	sparc_read_single,@object       # @sparc_read_single
    .globl	sparc_read_single
sparc_read_single:
    .asciz	"    mov32 #s, #b\n"
    .size	sparc_read_single, 18

    .type	sparc_read_double,@object       # @sparc_read_double
    .globl	sparc_read_double
sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"
    .size	sparc_read_double, 38

    .type	sparc_write_single,@object      # @sparc_write_single
    .globl	sparc_write_single
sparc_write_single:
    .asciz	"    mov32 #b, #s\n"
    .size	sparc_write_single, 18

    .type	sparc_write_double,@object      # @sparc_write_double
    .globl	sparc_write_double
sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"
    .size	sparc_write_double, 38

    .type	sparc_fp_binary,@object         # @sparc_fp_binary
    .globl	sparc_fp_binary
sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"
    .size	sparc_fp_binary, 43

    .type	sparc_fp_unary,@object          # @sparc_fp_unary
    .globl	sparc_fp_unary
sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"
    .size	sparc_fp_unary, 39

    .type	sparc_fp_return,@object         # @sparc_fp_return
    .globl	sparc_fp_return
sparc_fp_return:
    .asciz	"    ret #s\n"
    .size	sparc_fp_return, 12

    .type	sparc_fp_conversions,@object    # @sparc_fp_conversions
    .globl	sparc_fp_conversions
sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "
    .size	sparc_fp_conversions, 211

    .type	sparc_fp_signed_word,@object    # @sparc_fp_signed_word
    .globl	sparc_fp_signed_word
sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"
    .size	sparc_fp_signed_word, 19

    .type	sparc_fp_kill,@object           # @sparc_fp_kill
    .globl	sparc_fp_kill
sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	sparc_fp_kill, 19

    .type	sparc_fcc_names,@object         # @sparc_fcc_names
    .globl	sparc_fcc_names
sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"
    .size	sparc_fcc_names, 20

    .type	sparc_fcc_clobbers,@object      # @sparc_fcc_clobbers
    .globl	sparc_fcc_clobbers
sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"
    .size	sparc_fcc_clobbers, 81

    .type	sparc_fp_compares,@object       # @sparc_fp_compares
    .globl	sparc_fp_compares
sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"
    .size	sparc_fp_compares, 37

    .type	sparc_fp_branches,@object       # @sparc_fp_branches
    .globl	sparc_fp_branches
sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"
    .size	sparc_fp_branches, 145

    .type	sparc_fp_predicates,@object     # @sparc_fp_predicates
    .globl	sparc_fp_predicates
sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"
    .size	sparc_fp_predicates, 374

    .type	sparc_fp_mask,@object           # @sparc_fp_mask
    .globl	sparc_fp_mask
sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"
    .size	sparc_fp_mask, 145

    .type	sparc_fp_branch,@object         # @sparc_fp_branch
    .globl	sparc_fp_branch
sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"
    .size	sparc_fp_branch, 41

    .type	sparc_fp_jump,@object           # @sparc_fp_jump
    .globl	sparc_fp_jump
sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_fp_jump, 20

    .type	sparc_fp_taken,@object          # @sparc_fp_taken
    .globl	sparc_fp_taken
sparc_fp_taken:
    .asciz	"pt"
    .size	sparc_fp_taken, 3

    .type	sparc_fp_not_taken,@object      # @sparc_fp_not_taken
    .globl	sparc_fp_not_taken
sparc_fp_not_taken:
    .asciz	"pn"
    .size	sparc_fp_not_taken, 3

    .section	".note.GNU-stack","",@progbits
