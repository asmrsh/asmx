    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_native_byte_swap           # -- Begin function asmx_native_byte_swap
    .p2align	1
    .type	asmx_native_byte_swap,@function
asmx_native_byte_swap:                  # @asmx_native_byte_swap
    .cfi_startproc
# %bb.0:                                # %entry
    mv	a4, a2
    mv	a2, a1
    li	a1, 16
    beq	a3, a1, .LBB0_5
# %bb.1:                                # %entry
    li	a1, 64
    beq	a3, a1, .LBB0_4
# %bb.2:                                # %entry
    li	a1, 32
    bne	a3, a1, .LBB0_7
# %bb.3:                                # %bb.word
.Lpcrel_hi1:
    auipc	a1, %got_pcrel_hi(native_swap32)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    j	.LBB0_6
.LBB0_4:                                # %bb.quad
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(native_swap64)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a1)
    j	.LBB0_6
.LBB0_5:
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(native_swap16)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
.LBB0_6:                                # %bb.emit
    addi	sp, sp, -16
    .cfi_def_cfa_offset 16
    sd	ra, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    mv	a3, a4
    call	asmx_render
    ld	ra, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    addi	sp, sp, 16
    .cfi_def_cfa_offset 0
    ret
.LBB0_7:
    li	a0, 0
    ret
.Lfunc_end0:
    .size	asmx_native_byte_swap, .Lfunc_end0-asmx_native_byte_swap
    .cfi_endproc
                                        # -- End function
    .type	native_swap16,@object           # @native_swap16
    .section	.rodata,"a",@progbits
    .globl	native_swap16
native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"
    .size	native_swap16, 259

    .type	native_swap32,@object           # @native_swap32
    .globl	native_swap32
native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"
    .size	native_swap32, 476

    .type	native_swap64,@object           # @native_swap64
    .globl	native_swap64
native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"
    .size	native_swap64, 759

    .section	".note.GNU-stack","",@progbits
