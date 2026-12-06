    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_emit_data                  # -- Begin function asmx_emit_data
    .p2align	1
    .type	asmx_emit_data,@function
asmx_emit_data:                         # @asmx_emit_data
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
    mv	s3, a4
    li	a4, 4
    li	s2, 1
    bltu	s3, a4, .LBB0_21
# %bb.1:                                # %next.9
    lbu	a4, 17(a3)
    lbu	a6, 16(a3)
    lbu	a7, 21(a3)
    lbu	t0, 22(a3)
    lbu	t1, 23(a3)
    lbu	t2, 20(a3)
    lbu	t3, 18(a3)
    lbu	t4, 19(a3)
    slli	a4, a4, 8
    or	a4, a4, a6
    slli	a7, a7, 8
    slli	t0, t0, 16
    slli	t1, t1, 24
    or	a6, a7, t2
    or	a7, t1, t0
    slli	t3, t3, 16
    slli	t4, t4, 24
    or	t0, t4, t3
    or	a6, a7, a6
    or	a4, t0, a4
    slli	a6, a6, 32
    or	a4, a6, a4
    lbu	a4, 0(a4)
    li	a6, 44
    bne	a4, a6, .LBB0_21
# %bb.2:                                # %next.17
    lbu	a4, 25(a3)
    lbu	a6, 24(a3)
    lbu	a7, 26(a3)
    lbu	t0, 27(a3)
    slli	a4, a4, 8
    lbu	t1, 29(a3)
    lbu	t2, 30(a3)
    lbu	t3, 31(a3)
    lbu	t4, 28(a3)
    or	a4, a4, a6
    slli	a7, a7, 16
    slli	t0, t0, 24
    or	a6, t0, a7
    slli	t1, t1, 8
    slli	t2, t2, 16
    slli	t3, t3, 24
    or	a7, t1, t4
    or	t0, t3, t2
    lui	s0, 5
    or	a7, t0, a7
    or	a4, a6, a4
    slli	a7, a7, 32
    add	s0, s0, a5
    or	a4, a7, a4
    beqz	a2, .LBB0_6
# %bb.3:                                # %bb.zero_count
    li	a6, 4
    bne	s3, a6, .LBB0_21
# %bb.4:                                # %next.95
    sd	a3, 16(sp)                      # 8-byte Folded Spill
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    mv	s7, a5
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    mv	a0, a4
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.5:                                # %next.102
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
    or	s3, a2, a0
    bgez	s3, .LBB0_16
    j	.LBB0_21
.LBB0_6:                                # %next.23
    lbu	a6, 0(a4)
    li	a7, 34
    bne	a6, a7, .LBB0_9
# %bb.7:                                # %bb.string_value
    li	a6, 4
    bne	s3, a6, .LBB0_21
# %bb.8:                                # %next.82
    sd	a3, 16(sp)                      # 8-byte Folded Spill
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    mv	a0, a4
    mv	s7, a5
    mv	a1, a5
    call	asmx_decode_string
    mv	s3, a0
    li	a0, -1
    bne	s3, a0, .LBB0_16
    j	.LBB0_21
.LBB0_9:                                # %bb.byte_value.preheader
    sd	a1, 8(sp)                       # 8-byte Folded Spill
    sd	a2, 24(sp)                      # 8-byte Folded Spill
    sd	a0, 32(sp)                      # 8-byte Folded Spill
    sd	a3, 16(sp)                      # 8-byte Folded Spill
    addi	s8, a3, 24
    li	a0, 4
    li	s10, 5
    sub	s11, a0, s3
    li	s9, -1
    li	s1, 255
    li	s4, 44
    mv	s7, a5
    mv	s5, a5
    li	s6, 5
.LBB0_10:                               # %bb.byte_value
                                        # =>This Inner Loop Header: Depth=1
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
    mv	a1, s0
    call	asmx_literal
    beqz	a0, .LBB0_21
# %bb.11:                               # %next.41
                                        #   in Loop: Header=BB0_10 Depth=1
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
    bltu	s1, a0, .LBB0_21
# %bb.12:                               # %next.47
                                        #   in Loop: Header=BB0_10 Depth=1
    add	a1, s11, s6
    sb	a0, 0(s5)
    beq	a1, s10, .LBB0_15
# %bb.13:                               # %next.60
                                        #   in Loop: Header=BB0_10 Depth=1
    bgeu	s6, s3, .LBB0_21
# %bb.14:                               # %next.60
                                        #   in Loop: Header=BB0_10 Depth=1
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
    addi	s8, s8, 16
    addi	s6, s6, 2
    zext.b	a0, a0
    addi	s9, s9, -1
    addi	s5, s5, 1
    beq	a0, s4, .LBB0_10
    j	.LBB0_21
.LBB0_15:                               # %bb.header.loopexit
    neg	s3, s9
.LBB0_16:                               # %bb.header
    ld	a3, 8(sp)                       # 8-byte Folded Reload
    srli	a0, a3, 8
    srli	a1, a3, 16
    srli	a2, a3, 24
    srli	a4, a3, 32
    srli	a5, a3, 40
    srli	a6, a3, 48
    srli	a7, a3, 56
    lui	s2, 1
    add	s2, s2, s7
    ld	t0, 16(sp)                      # 8-byte Folded Reload
    lbu	t1, 8(t0)
    lbu	t2, 9(t0)
    lbu	t3, 10(t0)
    lbu	t4, 11(t0)
    lbu	t5, 12(t0)
    lbu	t6, 13(t0)
    lbu	s4, 14(t0)
    lbu	t0, 15(t0)
    srli	s1, s3, 8
    srli	s5, s3, 16
    srli	s6, s3, 24
    srli	s8, s3, 32
    srli	s9, s3, 40
    srli	s10, s3, 48
    srli	s11, s3, 56
    sb	s8, 4(s0)
    sb	s9, 5(s0)
    sb	s10, 6(s0)
    sb	s11, 7(s0)
    lui	s8, 5
    sb	s3, 0(s0)
    sb	s1, 1(s0)
    sb	s5, 2(s0)
    sb	s6, 3(s0)
    mv	s1, s7
    add	s7, s7, s8
    sb	t5, 12(s7)
    sb	t6, 13(s7)
    sb	s4, 14(s7)
    sb	t0, 15(s7)
    sb	t1, 8(s7)
    sb	t2, 9(s7)
    sb	t3, 10(s7)
    sb	t4, 11(s7)
    sb	a4, 20(s7)
    sb	a5, 21(s7)
    sb	a6, 22(s7)
    sb	a7, 23(s7)
    sb	a3, 16(s7)
    sb	a0, 17(s7)
    sb	a1, 18(s7)
    sb	a2, 19(s7)
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(data_ir_header)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
    mv	a0, s2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(data_ir_zero)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    ld	a2, 24(sp)                      # 8-byte Folded Reload
    bnez	a2, .LBB0_20
# %bb.17:                               # %bb.header
    beqz	s3, .LBB0_20
# %bb.18:                               # %next.134
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(data_ir_open)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(data_ir_hex)
.Lpcrel_hi4:
    auipc	a3, %got_pcrel_hi(data_ir_close)
    ld	a2, %pcrel_lo(.Lpcrel_hi3)(a1)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a3)
    add	s3, s3, s1
    li	a3, 92
.LBB0_19:                               # %bb.hex_byte
                                        # =>This Inner Loop Header: Depth=1
    lbu	a4, 0(s1)
    addi	s1, s1, 1
    srli	a5, a4, 4
    andi	a4, a4, 15
    add	a5, a5, a2
    add	a4, a4, a2
    lbu	a5, 0(a5)
    lbu	a4, 0(a4)
    sb	a3, 0(a0)
    sb	a5, 1(a0)
    sb	a4, 2(a0)
    addi	a0, a0, 3
    bne	s1, s3, .LBB0_19
.LBB0_20:                               # %bb.finish
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a0, s2
    ld	a1, 32(sp)                      # 8-byte Folded Reload
    call	fputs
    addi	a0, a0, 1
    seqz	s2, a0
.LBB0_21:                               # %common.ret
    mv	a0, s2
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
.Lfunc_end0:
    .size	asmx_emit_data, .Lfunc_end0-asmx_emit_data
    .cfi_endproc
                                        # -- End function
    .type	data_ir_header,@object          # @data_ir_header
    .section	.rodata,"a",@progbits
    .globl	data_ir_header
data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "
    .size	data_ir_header, 20

    .type	data_ir_zero,@object            # @data_ir_zero
    .globl	data_ir_zero
data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"
    .size	data_ir_zero, 26

    .type	data_ir_open,@object            # @data_ir_open
    .globl	data_ir_open
data_ir_open:
    .asciz	"c\""
    .size	data_ir_open, 3

    .type	data_ir_close,@object           # @data_ir_close
    .globl	data_ir_close
data_ir_close:
    .asciz	"\", align 1\n"
    .size	data_ir_close, 12

    .type	data_ir_hex,@object             # @data_ir_hex
    .globl	data_ir_hex
data_ir_hex:
    .ascii	"0123456789ABCDEF"
    .size	data_ir_hex, 16

    .section	".note.GNU-stack","",@progbits
