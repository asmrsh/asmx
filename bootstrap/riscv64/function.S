    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	function_write                  # -- Begin function function_write
    .p2align	1
    .type	function_write,@function
function_write:                         # @function_write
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
.Lfunc_end0:
    .size	function_write, .Lfunc_end0-function_write
                                        # -- End function
    .globl	asmx_begin_function             # -- Begin function asmx_begin_function
    .p2align	1
    .type	asmx_begin_function,@function
asmx_begin_function:                    # @asmx_begin_function
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -224
    .cfi_def_cfa_offset 224
    sd	ra, 216(sp)                     # 8-byte Folded Spill
    sd	s0, 208(sp)                     # 8-byte Folded Spill
    sd	s1, 200(sp)                     # 8-byte Folded Spill
    sd	s2, 192(sp)                     # 8-byte Folded Spill
    sd	s3, 184(sp)                     # 8-byte Folded Spill
    sd	s4, 176(sp)                     # 8-byte Folded Spill
    sd	s5, 168(sp)                     # 8-byte Folded Spill
    sd	s6, 160(sp)                     # 8-byte Folded Spill
    sd	s7, 152(sp)                     # 8-byte Folded Spill
    sd	s8, 144(sp)                     # 8-byte Folded Spill
    sd	s9, 136(sp)                     # 8-byte Folded Spill
    sd	s10, 128(sp)                    # 8-byte Folded Spill
    sd	s11, 120(sp)                    # 8-byte Folded Spill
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
    sd	a6, 56(sp)                      # 8-byte Folded Spill
    sd	a5, 112(sp)                     # 8-byte Folded Spill
    sd	a4, 96(sp)                      # 8-byte Folded Spill
    mv	s1, a3
    mv	s4, a2
    sd	a1, 40(sp)                      # 8-byte Folded Spill
    mv	s3, a0
    lbu	a0, 1(a0)
    lbu	a1, 0(s3)
    lbu	a2, 2(s3)
    lbu	a3, 3(s3)
    lbu	a4, 5(s3)
    lbu	a5, 6(s3)
    lbu	a6, 7(s3)
    lbu	a7, 4(s3)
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
    or	t0, a1, a0
    lbu	a0, 17(s3)
    lbu	s0, 8(s3)
    lbu	s6, 9(s3)
    lbu	s2, 10(s3)
    lbu	s5, 11(s3)
    lbu	a1, 16(s3)
    lbu	a2, 18(s3)
    lbu	a3, 19(s3)
    lbu	a4, 21(s3)
    slli	a0, a0, 8
    lbu	a5, 20(s3)
    lbu	a6, 22(s3)
    lbu	a7, 23(s3)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    slli	a4, a4, 8
    or	a2, a2, a3
    or	a4, a4, a5
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    lbu	s7, 12(s3)
    lbu	s10, 13(s3)
    lbu	s8, 14(s3)
    lbu	s9, 15(s3)
    or	a1, a1, a4
    or	a0, a0, a2
    slli	a1, a1, 32
    or	a0, a0, a1
    addi	a3, s4, 104
    addi	a4, s4, 120
    sd	t0, 104(sp)                     # 8-byte Folded Spill
    sext.w	a1, t0
    li	a2, 1
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    call	asmx_reference_function
    beqz	a0, .LBB1_38
# %bb.1:                                # %next.40
    sd	s11, 16(sp)                     # 8-byte Folded Spill
    slli	s6, s6, 8
    slli	s2, s2, 16
    slli	s5, s5, 24
    or	a0, s6, s0
    or	a1, s5, s2
    slli	s10, s10, 8
    slli	s8, s8, 16
    slli	s9, s9, 24
    or	a2, s10, s7
    or	a3, s9, s8
    or	a2, a2, a3
    lbu	a3, 5(s4)
    or	a0, a0, a1
    slli	a2, a2, 32
    or	s2, a2, a0
    lbu	a0, 4(s4)
    lbu	a1, 6(s4)
    lbu	a2, 7(s4)
    slli	a3, a3, 8
    lbu	s0, 0(s4)
    lbu	s5, 1(s4)
    lbu	s7, 2(s4)
    lbu	s8, 3(s4)
    or	s10, a3, a0
    lbu	s9, 0(s1)
    lbu	a0, 3(s1)
    sd	a0, 80(sp)                      # 8-byte Folded Spill
    slli	a1, a1, 16
    slli	a2, a2, 24
    or	s11, a2, a1
    slli	s5, s5, 8
    slli	s7, s7, 16
    slli	s8, s8, 24
    ld	a0, 96(sp)                      # 8-byte Folded Reload
    sd	s1, 88(sp)                      # 8-byte Folded Spill
    beqz	a0, .LBB1_3
# %bb.2:                                # %next.48
    call	asmx_target_class
    slli	a0, a0, 32
    srli	a0, a0, 32
    sd	a0, 64(sp)                      # 8-byte Folded Spill
    j	.LBB1_4
.LBB1_3:
    sd	zero, 64(sp)                    # 8-byte Folded Spill
.LBB1_4:                                # %bb.output
    or	s5, s5, s0
    lui	s6, 2
    or	s7, s8, s7
    addi	s0, s6, 8
    sltiu	a0, s2, 13
    lbu	a1, 80(sp)                      # 8-byte Folded Reload
    not	a0, a0
    sd	a1, 72(sp)                      # 8-byte Folded Spill
    snez	a1, a1
    ld	a2, 112(sp)                     # 8-byte Folded Reload
    add	s0, s0, a2
    and	s8, a0, a1
    or	s10, s11, s10
    addi	s1, s0, 24
    beqz	s8, .LBB1_6
# %bb.5:
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(function_void)
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(function_empty)
    ld	a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    j	.LBB1_7
.LBB1_6:                                # %next.66
    mv	a0, s2
    mv	a1, s9
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    mv	a4, s1
    call	asmx_llvm_contract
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
.LBB1_7:                                # %bb.function_header_text
    or	a3, s7, s5
    slli	s10, s10, 32
    ld	a2, 112(sp)                     # 8-byte Folded Reload
    add	s6, s6, a2
    ld	a2, 40(sp)                      # 8-byte Folded Reload
    beqz	a2, .LBB1_9
# %bb.8:                                # %bb.function_header_text
.Lpcrel_hi3:
    auipc	a2, %got_pcrel_hi(function_declare)
    ld	a2, %pcrel_lo(.Lpcrel_hi3)(a2)
    j	.LBB1_10
.LBB1_9:
.Lpcrel_hi2:
    auipc	a2, %got_pcrel_hi(function_define)
    ld	a2, %pcrel_lo(.Lpcrel_hi2)(a2)
.LBB1_10:                               # %bb.function_header_text
    or	s11, s10, a3
    srli	a3, a2, 8
    srli	a4, a2, 16
    srli	a5, a2, 24
    srli	a6, a2, 32
    srli	a7, a2, 40
    srli	t0, a2, 48
    srli	t1, a2, 56
    sb	a6, 4(s0)
    sb	a7, 5(s0)
    sb	t0, 6(s0)
    sb	t1, 7(s0)
    sb	a2, 0(s0)
    sb	a3, 1(s0)
    sb	a4, 2(s0)
    sb	a5, 3(s0)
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
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 20(s0)
    sb	a5, 21(s0)
    sb	a6, 22(s0)
    sb	a7, 23(s0)
    sb	a0, 16(s0)
    sb	a1, 17(s0)
    sb	a2, 18(s0)
    sb	a3, 19(s0)
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(function_header)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    mv	a2, s6
    ld	a3, 48(sp)                      # 8-byte Folded Reload
    call	asmx_render
    beqz	s8, .LBB1_12
# %bb.11:                               # %next.108
    mv	s1, a0
    mv	a0, s2
    call	asmx_llvm_type
    sb	zero, 4(s6)
    srli	a1, a0, 8
    srli	a2, a0, 16
    srli	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	zero, 5(s6)
    sb	zero, 6(s6)
    sb	zero, 7(s6)
    ld	t0, 80(sp)                      # 8-byte Folded Reload
    sb	t0, 0(s6)
    sb	zero, 1(s6)
    sb	zero, 2(s6)
    sb	zero, 3(s6)
    sb	a4, 4(s0)
    sb	a5, 5(s0)
    sb	a6, 6(s0)
    sb	a7, 7(s0)
    sb	a0, 0(s0)
    sb	a1, 1(s0)
    sb	a2, 2(s0)
    sb	a3, 3(s0)
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(function_wide_result)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s1
    mv	a2, s6
    li	a3, 0
    call	asmx_render
.LBB1_12:                               # %bb.finish_header
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    mv	a1, s11
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB1_38
# %bb.13:                               # %next.133
    ld	a0, 88(sp)                      # 8-byte Folded Reload
    sb	zero, 2(a0)
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    beqz	a0, .LBB1_27
# %bb.14:                               # %next.142.lr.ph
    li	s1, 0
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(function_parameter)
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(function_wide_parameter)
    ld	a0, %pcrel_lo(.Lpcrel_hi6)(a0)
    sd	a0, 32(sp)                      # 8-byte Folded Spill
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(function_comma)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    sd	a1, 24(sp)                      # 8-byte Folded Spill
    ld	a0, %pcrel_lo(.Lpcrel_hi8)(a0)
    sd	a0, 48(sp)                      # 8-byte Folded Spill
    addi	s5, s3, 24
    j	.LBB1_18
.LBB1_15:                               # %bb.direct
                                        #   in Loop: Header=BB1_18 Depth=1
    mv	a0, s7
    mv	a1, s9
    ld	a2, 64(sp)                      # 8-byte Folded Reload
    ld	a3, 96(sp)                      # 8-byte Folded Reload
    addi	a4, s0, 24
    call	asmx_llvm_contract
    lbu	a1, 32(s0)
    srli	a2, a0, 56
    srli	a3, a0, 8
    srli	a4, a0, 16
    srli	a5, a0, 24
    srli	a6, a0, 32
    srli	a7, a0, 40
    srli	t0, a0, 48
    lbu	t1, 33(s0)
    lbu	t2, 34(s0)
    lbu	t3, 35(s0)
    lbu	t4, 36(s0)
    lbu	t5, 37(s0)
    lbu	t6, 38(s0)
    lbu	s7, 39(s0)
    sb	a0, 0(s0)
    sb	a3, 1(s0)
    sb	a4, 2(s0)
    sb	a5, 3(s0)
    sb	a6, 4(s0)
    sb	a7, 5(s0)
    sb	t0, 6(s0)
    sb	a2, 7(s0)
    sb	t4, 12(s0)
    sb	t5, 13(s0)
    sb	t6, 14(s0)
    sb	s7, 15(s0)
    sb	a1, 8(s0)
    sb	t1, 9(s0)
    sb	t2, 10(s0)
    sb	t3, 11(s0)
    ld	a1, 32(sp)                      # 8-byte Folded Reload
.LBB1_16:                               # %bb.parameter_text
                                        #   in Loop: Header=BB1_18 Depth=1
    mv	a0, s2
    mv	a2, s6
    mv	a3, s10
    call	asmx_render
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    mv	a1, s11
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB1_38
.LBB1_17:                               # %bb.advance
                                        #   in Loop: Header=BB1_18 Depth=1
    addi	s1, s1, 1
    addi	s5, s5, 16
    ld	a0, 104(sp)                     # 8-byte Folded Reload
    beq	a0, s1, .LBB1_27
.LBB1_18:                               # %next.142
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s5)
    lbu	a1, 2(s5)
    lbu	a2, 3(s5)
    lbu	a3, 0(s5)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 4(s5)
    lbu	a5, 5(s5)
    lbu	a6, 6(s5)
    lbu	a7, 7(s5)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 9(s5)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 8(s5)
    lbu	a5, 10(s5)
    lbu	a6, 11(s5)
    slli	a1, a1, 8
    lbu	a7, 12(s5)
    lbu	t0, 13(s5)
    lbu	t1, 14(s5)
    lbu	t2, 15(s5)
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
    or	s10, a2, a0
    or	s7, a4, a1
    li	a0, 3
    bne	s9, a0, .LBB1_22
# %bb.19:                               # %next.155
                                        #   in Loop: Header=BB1_18 Depth=1
    li	a0, 6
    bgeu	a0, s7, .LBB1_21
# %bb.20:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB1_18 Depth=1
    mv	a0, s11
    mv	a1, s10
    mv	a2, s1
    ld	a3, 88(sp)                      # 8-byte Folded Reload
    ld	a4, 56(sp)                      # 8-byte Folded Reload
    call	asmx_n64_parameter
    beqz	a0, .LBB1_17
    j	.LBB1_38
.LBB1_21:                               # %next.159
                                        #   in Loop: Header=BB1_18 Depth=1
    ld	a1, 88(sp)                      # 8-byte Folded Reload
    lbu	a0, 2(a1)
    addi	a0, a0, 1
    sb	a0, 2(a1)
.LBB1_22:                               # %bb.ordinary
                                        #   in Loop: Header=BB1_18 Depth=1
    or	a0, s1, s8
    beqz	a0, .LBB1_24
# %bb.23:                               # %next.172
                                        #   in Loop: Header=BB1_18 Depth=1
    ld	a0, 112(sp)                     # 8-byte Folded Reload
    ld	a1, 48(sp)                      # 8-byte Folded Reload
    mv	a2, s6
    li	a3, 0
    call	asmx_render
    mv	s2, a0
    li	a0, 13
    bgeu	s7, a0, .LBB1_25
    j	.LBB1_15
.LBB1_24:                               #   in Loop: Header=BB1_18 Depth=1
    ld	s2, 112(sp)                     # 8-byte Folded Reload
    li	a0, 13
    bltu	s7, a0, .LBB1_15
.LBB1_25:                               # %bb.parameter_type
                                        #   in Loop: Header=BB1_18 Depth=1
    ld	a0, 72(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB1_15
# %bb.26:                               # %next.187
                                        #   in Loop: Header=BB1_18 Depth=1
    sb	zero, 4(s6)
    sb	zero, 5(s6)
    sb	zero, 6(s6)
    sb	zero, 7(s6)
    ld	a0, 80(sp)                      # 8-byte Folded Reload
    sb	a0, 0(s6)
    sb	zero, 1(s6)
    sb	zero, 2(s6)
    sb	zero, 3(s6)
    ld	a1, 24(sp)                      # 8-byte Folded Reload
    j	.LBB1_16
.LBB1_27:                               # %bb.finish_parameters
    ld	a0, 40(sp)                      # 8-byte Folded Reload
    beqz	a0, .LBB1_29
# %bb.28:                               # %bb.finish_declaration
.Lpcrel_hi12:
    auipc	a0, %got_pcrel_hi(function_declaration_end)
    ld	a0, %pcrel_lo(.Lpcrel_hi12)(a0)
    mv	a1, s11
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    j	.LBB1_39
.LBB1_29:                               # %next.244
    call	tmpfile
    beqz	a0, .LBB1_38
# %bb.30:                               # %next.247
    mv	s2, a0
    srli	a0, a0, 8
    srli	a1, s2, 16
    srli	a2, s2, 24
    srli	a3, s2, 32
    srli	a4, s2, 40
    srli	a5, s2, 48
    srli	a6, s2, 56
    sb	a3, 12(s4)
    sb	a4, 13(s4)
    sb	a5, 14(s4)
    sb	a6, 15(s4)
    sb	s2, 8(s4)
    sb	a0, 9(s4)
    sb	a1, 10(s4)
    sb	a2, 11(s4)
    addi	a0, s4, 48
    call	asmx_host_graph_block
    beqz	a0, .LBB1_38
# %bb.31:                               # %next.257
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    seqz	s1, a1
    srli	a1, a0, 8
    srliw	a2, a0, 16
    srliw	a3, a0, 24
    srli	a4, a0, 32
    srli	a5, a0, 40
    srli	a6, a0, 48
    srli	a7, a0, 56
    sb	a4, 76(s4)
    sb	a5, 77(s4)
    sb	a6, 78(s4)
    sb	a7, 79(s4)
    sb	a0, 72(s4)
    sb	a1, 73(s4)
    sb	a2, 74(s4)
    sb	a3, 75(s4)
    sb	a4, 84(s4)
    sb	a5, 85(s4)
    sb	a6, 86(s4)
    sb	a7, 87(s4)
    sb	a0, 80(s4)
    sb	a1, 81(s4)
    sb	a2, 82(s4)
    sb	a3, 83(s4)
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(function_entry)
    ld	a0, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a1, s11
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
    or	s1, s1, a0
    bnez	s1, .LBB1_39
# %bb.32:                               # %next.276.lr.ph
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(function_argument)
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(function_argument_store)
    ld	s1, %pcrel_lo(.Lpcrel_hi10)(a0)
    ld	s7, %pcrel_lo(.Lpcrel_hi11)(a1)
    addi	s8, s0, 40
    addi	s3, s3, 24
    li	s0, 6
    j	.LBB1_35
.LBB1_33:                               # %bb.save_vector
                                        #   in Loop: Header=BB1_35 Depth=1
    li	a4, 1
    mv	a0, s9
    mv	a1, s5
    mv	a2, s8
    mv	a3, s10
    mv	a5, s4
    ld	a6, 88(sp)                      # 8-byte Folded Reload
    ld	a7, 56(sp)                      # 8-byte Folded Reload
    ld	t0, 16(sp)                      # 8-byte Folded Reload
    sd	t0, 0(sp)
    call	asmx_receive_vector
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB1_39
.LBB1_34:                               # %bb.advance_save
                                        #   in Loop: Header=BB1_35 Depth=1
    li	a0, 0
    ld	a1, 104(sp)                     # 8-byte Folded Reload
    addi	a1, a1, -1
    addi	s3, s3, 16
    sd	a1, 104(sp)                     # 8-byte Folded Spill
    beqz	a1, .LBB1_39
.LBB1_35:                               # %next.276
                                        # =>This Inner Loop Header: Depth=1
    lbu	a0, 1(s3)
    lbu	a1, 2(s3)
    lbu	a2, 3(s3)
    lbu	a3, 0(s3)
    slli	a0, a0, 8
    slli	a1, a1, 16
    slli	a2, a2, 24
    lbu	a4, 4(s3)
    lbu	a5, 5(s3)
    lbu	a6, 6(s3)
    lbu	a7, 7(s3)
    or	a0, a0, a3
    or	a1, a1, a2
    or	a0, a0, a1
    slli	a5, a5, 8
    lbu	a1, 9(s3)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a4, a5
    or	a2, a7, a6
    lbu	a3, 8(s3)
    lbu	a5, 10(s3)
    lbu	a6, 11(s3)
    slli	a1, a1, 8
    lbu	a7, 12(s3)
    lbu	t0, 13(s3)
    lbu	t1, 14(s3)
    lbu	t2, 15(s3)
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
    or	s5, a2, a0
    or	s9, a4, a1
    mv	a0, s8
    mv	a1, s1
    mv	a2, s6
    mv	a3, s5
    call	asmx_render
    lbu	a0, 17(s4)
    lbu	a1, 18(s4)
    lbu	a2, 19(s4)
    lbu	a3, 16(s4)
    lbu	a4, 21(s4)
    lbu	a5, 22(s4)
    lbu	a6, 23(s4)
    lbu	a7, 20(s4)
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
    or	s10, a3, a0
    addi	a0, s10, 1
    srli	a1, a0, 32
    srli	a2, a0, 8
    srli	a3, a0, 24
    srli	a4, a0, 16
    srli	a5, a0, 40
    srli	a6, a0, 56
    srli	a7, a0, 48
    sb	a1, 20(s4)
    sb	a5, 21(s4)
    sb	a7, 22(s4)
    sb	a6, 23(s4)
    sb	a0, 16(s4)
    sb	a2, 17(s4)
    sb	a4, 18(s4)
    sb	a3, 19(s4)
    bltu	s0, s9, .LBB1_33
# %bb.36:                               # %next.308
                                        #   in Loop: Header=BB1_35 Depth=1
    mv	a0, s5
    mv	a1, s4
    ld	a2, 16(sp)                      # 8-byte Folded Reload
    call	asmx_write_register
    beqz	a0, .LBB1_38
# %bb.37:                               # %next.317
                                        #   in Loop: Header=BB1_35 Depth=1
    ld	s11, 112(sp)                    # 8-byte Folded Reload
    mv	a0, s11
    mv	a1, s6
    mv	a2, s9
    mv	a3, s8
    mv	a4, s10
    li	a5, 0
    call	asmx_render_cast
    mv	a1, s7
    mv	a2, s6
    mv	a3, s5
    call	asmx_render
    mv	a0, s11
    mv	a1, s2
    call	fputs
    li	a1, -1
    bne	a0, a1, .LBB1_34
.LBB1_38:
    li	a0, 1
.LBB1_39:                               # %common.ret
    ld	ra, 216(sp)                     # 8-byte Folded Reload
    ld	s0, 208(sp)                     # 8-byte Folded Reload
    ld	s1, 200(sp)                     # 8-byte Folded Reload
    ld	s2, 192(sp)                     # 8-byte Folded Reload
    ld	s3, 184(sp)                     # 8-byte Folded Reload
    ld	s4, 176(sp)                     # 8-byte Folded Reload
    ld	s5, 168(sp)                     # 8-byte Folded Reload
    ld	s6, 160(sp)                     # 8-byte Folded Reload
    ld	s7, 152(sp)                     # 8-byte Folded Reload
    ld	s8, 144(sp)                     # 8-byte Folded Reload
    ld	s9, 136(sp)                     # 8-byte Folded Reload
    ld	s10, 128(sp)                    # 8-byte Folded Reload
    ld	s11, 120(sp)                    # 8-byte Folded Reload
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
    addi	sp, sp, 224
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	asmx_begin_function, .Lfunc_end1-asmx_begin_function
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_vector_return         # -- Begin function asmx_emit_vector_return
    .p2align	1
    .type	asmx_emit_vector_return,@function
asmx_emit_vector_return:                # @asmx_emit_vector_return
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
    mv	s0, a5
    mv	s2, a4
    mv	s4, a3
    mv	s5, a2
    mv	s1, a1
    mv	a1, a0
    lbu	a0, 17(a2)
    lbu	a2, 16(a2)
    lbu	a3, 18(s5)
    lbu	a4, 19(s5)
    lbu	a5, 21(s5)
    lbu	t0, 22(s5)
    lbu	t1, 23(s5)
    lbu	t2, 20(s5)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 16
    slli	a4, a4, 24
    slli	a5, a5, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a2, a5, t2
    or	a5, t1, t0
    or	a3, a3, a4
    or	a2, a2, a5
    or	a0, a0, a3
    slli	a2, a2, 32
    or	s3, a2, a0
    addi	a0, s3, 1
    srli	a2, a0, 32
    srli	a3, a0, 8
    srli	a4, a0, 24
    srli	a5, a0, 16
    srli	t0, a0, 40
    srli	t1, a0, 56
    srli	t2, a0, 48
    sb	a2, 20(s5)
    sb	t0, 21(s5)
    sb	t2, 22(s5)
    sb	t1, 23(s5)
    sb	a0, 16(s5)
    sb	a3, 17(s5)
    sb	a5, 18(s5)
    sb	a4, 19(s5)
    mv	a0, s1
    mv	a2, s3
    mv	a3, s5
    mv	a4, s4
    mv	a5, a6
    mv	a6, a7
    call	asmx_send_vector
    beqz	a0, .LBB2_2
# %bb.1:
    li	a0, 1
    j	.LBB2_9
.LBB2_2:                                # %next.410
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
    lbu	s6, 0(s4)
    lbu	s7, 3(s4)
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a1, a7, a6
    or	a2, a2, a3
    or	s4, a1, a0
    slli	s5, a2, 32
    beqz	s2, .LBB2_4
# %bb.3:                                # %next.418
    mv	a0, s2
    call	asmx_target_class
    slli	a0, a0, 32
    srli	a2, a0, 32
    j	.LBB2_5
.LBB2_4:
    li	a2, 0
.LBB2_5:                                # %bb.render
    lui	a0, 2
    addi	s8, a0, 8
    or	s4, s5, s4
    add	s8, s8, s0
    add	s5, s0, a0
    addi	a4, s8, 24
    mv	a0, s1
    mv	a1, s6
    mv	a3, s2
    call	asmx_llvm_contract
    srli	a1, s3, 8
    srli	a2, a0, 8
    srli	a3, a0, 16
    srli	a4, a0, 24
    srli	a5, a0, 32
    srli	a6, a0, 40
    srli	a7, a0, 48
    srli	t0, a0, 56
    srli	t1, s3, 16
    srli	t2, s3, 24
    srli	t3, s3, 32
    srli	t4, s3, 40
    srli	t5, s3, 48
    srli	t6, s3, 56
    sb	t3, 4(s5)
    sb	t4, 5(s5)
    sb	t5, 6(s5)
    sb	t6, 7(s5)
    sb	s3, 0(s5)
    sb	a1, 1(s5)
    sb	t1, 2(s5)
    sb	t2, 3(s5)
    sb	a5, 4(s8)
    sb	a6, 5(s8)
    sb	a7, 6(s8)
    sb	t0, 7(s8)
    sb	a0, 0(s8)
    sb	a2, 1(s8)
    sb	a3, 2(s8)
    sb	a4, 3(s8)
    zext.b	a0, s7
    sltiu	a1, s1, 13
    seqz	a0, a0
    sb	zero, 12(s8)
    sb	zero, 13(s8)
    sb	zero, 14(s8)
    sb	zero, 15(s8)
    or	a0, a0, a1
    sb	s7, 8(s8)
    sb	zero, 9(s8)
    sb	zero, 10(s8)
    sb	zero, 11(s8)
    beqz	a0, .LBB2_7
# %bb.6:                                # %bb.render
.Lpcrel_hi14:
    auipc	a0, %got_pcrel_hi(function_vector_return)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a0)
    j	.LBB2_8
.LBB2_7:
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(function_vector_indirect)
    ld	a1, %pcrel_lo(.Lpcrel_hi13)(a0)
.LBB2_8:                                # %bb.render
    mv	a0, s0
    mv	a2, s5
    li	a3, 0
    call	asmx_render
    mv	a0, s0
    mv	a1, s4
    call	fputs
    addi	a0, a0, 1
    seqz	a0, a0
.LBB2_9:                                # %common.ret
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
.Lfunc_end2:
    .size	asmx_emit_vector_return, .Lfunc_end2-asmx_emit_vector_return
    .cfi_endproc
                                        # -- End function
    .globl	asmx_finish_function            # -- Begin function asmx_finish_function
    .p2align	1
    .type	asmx_finish_function,@function
asmx_finish_function:                   # @asmx_finish_function
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a3, a0
    li	a0, 1
    beqz	a1, .LBB3_9
# %bb.1:                                # %next.479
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
    lbu	a1, 97(a3)
    lbu	a4, 96(a3)
    lbu	a5, 101(a3)
    lbu	a6, 102(a3)
    lbu	a7, 103(a3)
    lbu	t0, 100(a3)
    lbu	t1, 98(a3)
    lbu	t2, 99(a3)
    slli	a1, a1, 8
    or	a1, a1, a4
    slli	a5, a5, 8
    slli	a6, a6, 16
    slli	a7, a7, 24
    or	a4, a5, t0
    or	a5, a7, a6
    slli	t1, t1, 16
    slli	t2, t2, 24
    or	a6, t2, t1
    or	a4, a4, a5
    or	a1, a6, a1
    slli	a4, a4, 32
    or	a1, a1, a4
    bnez	a1, .LBB3_8
# %bb.2:                                # %next.483
    mv	s1, a2
    mv	s3, a3
    addi	s0, a3, 48
    mv	a0, s0
    call	asmx_host_graph_validate
    mv	a1, a0
    li	a0, 1
    bne	a1, a0, .LBB3_7
# %bb.3:                                # %next.492
    lbu	a1, 9(s3)
    lbu	a2, 8(s3)
    lbu	a3, 13(s3)
    lbu	a4, 14(s3)
    lbu	a5, 15(s3)
    lbu	a6, 12(s3)
    lbu	a7, 10(s3)
    lbu	a0, 11(s3)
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
    or	s2, a2, a0
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(function_end)
    ld	a0, %pcrel_lo(.Lpcrel_hi15)(a0)
    mv	a1, s2
    call	fputs
    li	a1, -1
    beq	a0, a1, .LBB3_6
# %bb.4:                                # %next.502
    mv	a0, s2
    li	a1, 0
    li	a2, 0
    call	fseek
    bnez	a0, .LBB3_6
# %bb.5:                                # %next.509
    lbu	a1, 1(s3)
    lbu	a2, 0(s3)
    lbu	a3, 5(s3)
    lbu	a4, 6(s3)
    lbu	a5, 7(s3)
    lbu	a6, 4(s3)
    lbu	a7, 2(s3)
    lbu	a0, 3(s3)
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
    lui	a3, 2
    mv	a0, s2
    mv	a2, s1
    call	asmx_host_copy_stream
    beqz	a0, .LBB3_10
.LBB3_6:
    li	a0, 1
    j	.LBB3_8
.LBB3_7:                                # %bb.graph_error
    srli	a2, a1, 8
    srli	a3, a1, 16
    srli	a4, a1, 24
    srli	a5, a1, 32
    srli	a6, a1, 40
    srli	a7, a1, 48
    srli	t0, a1, 56
    sb	a5, 132(s3)
    sb	a6, 133(s3)
    sb	a7, 134(s3)
    sb	t0, 135(s3)
    sb	a1, 128(s3)
    sb	a2, 129(s3)
    sb	a3, 130(s3)
    sb	a4, 131(s3)
.LBB3_8:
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
.LBB3_9:                                # %common.ret
    ret
.LBB3_10:                               # %next.521
    .cfi_restore_state
    mv	a0, s2
    call	fclose
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB3_8
# %bb.11:                               # %next.526
    sb	zero, 12(s3)
    sb	zero, 13(s3)
    sb	zero, 14(s3)
    sb	zero, 15(s3)
    sb	zero, 8(s3)
    sb	zero, 9(s3)
    sb	zero, 10(s3)
    sb	zero, 11(s3)
    mv	a0, s3
    call	asmx_clear_defined
    addi	a0, s3, 24
    li	a1, 8
    call	asmx_symbols_discard
    addi	a0, s3, 88
    li	a1, 16
    call	asmx_symbols_discard
    mv	a0, s0
    call	asmx_host_graph_discard
    li	a0, 0
    j	.LBB3_8
.Lfunc_end3:
    .size	asmx_finish_function, .Lfunc_end3-asmx_finish_function
    .cfi_endproc
                                        # -- End function
    .type	function_define,@object         # @function_define
    .section	.rodata,"a",@progbits
    .globl	function_define
function_define:
    .asciz	"define"
    .size	function_define, 7

    .type	function_declare,@object        # @function_declare
    .globl	function_declare
function_declare:
    .asciz	"declare"
    .size	function_declare, 8

    .type	function_void,@object           # @function_void
    .globl	function_void
function_void:
    .asciz	"void"
    .size	function_void, 5

    .type	function_empty,@object          # @function_empty
    .globl	function_empty
function_empty:
    .zero	1
    .size	function_empty, 1

    .type	function_header,@object         # @function_header
    .globl	function_header
function_header:
    .asciz	"#b #c#d @#s("
    .size	function_header, 13

    .type	function_parameter,@object      # @function_parameter
    .globl	function_parameter
function_parameter:
    .asciz	"#b#c %a.#s"
    .size	function_parameter, 11

    .type	function_wide_parameter,@object # @function_wide_parameter
    .globl	function_wide_parameter
function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"
    .size	function_wide_parameter, 19

    .type	function_wide_result,@object    # @function_wide_result
    .globl	function_wide_result
function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"
    .size	function_wide_result, 35

    .type	function_comma,@object          # @function_comma
    .globl	function_comma
function_comma:
    .asciz	", "
    .size	function_comma, 3

    .type	function_declaration_end,@object # @function_declaration_end
    .globl	function_declaration_end
function_declaration_end:
    .asciz	")\n"
    .size	function_declaration_end, 3

    .type	function_entry,@object          # @function_entry
    .globl	function_entry
function_entry:
    .asciz	") {\nentry:\n"
    .size	function_entry, 12

    .type	function_end,@object            # @function_end
    .globl	function_end
function_end:
    .asciz	"}\n"
    .size	function_end, 3

    .type	function_argument,@object       # @function_argument
    .globl	function_argument
function_argument:
    .asciz	"%a.#s"
    .size	function_argument, 6

    .type	function_argument_store,@object # @function_argument_store
    .globl	function_argument_store
function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	function_argument_store, 30

    .type	function_vector_return,@object  # @function_vector_return
    .globl	function_vector_return
function_vector_return:
    .asciz	"  ret #b %out.#0\n"
    .size	function_vector_return, 18

    .type	function_vector_indirect,@object # @function_vector_indirect
    .globl	function_vector_indirect
function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"
    .size	function_vector_indirect, 59

    .section	".note.GNU-stack","",@progbits
