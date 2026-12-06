    .file	"<stdin>"
    .text
    .globl	asmx_native_byte_swap           // -- Begin function asmx_native_byte_swap
    .p2align	2
    .type	asmx_native_byte_swap,@function
asmx_native_byte_swap:                  // @asmx_native_byte_swap
    .cfi_startproc
// %bb.0:                               // %entry
    mov	x8, x2
    mov	x2, x1
    cmp	x3, #16
    b.eq	.LBB0_5
// %bb.1:                               // %entry
    cmp	x3, #64
    b.eq	.LBB0_4
// %bb.2:                               // %entry
    cmp	x3, #32
    b.ne	.LBB0_7
// %bb.3:                               // %bb.word
    adrp	x1, :got:native_swap32
    ldr	x1, [x1, :got_lo12:native_swap32]
    b	.LBB0_6
.LBB0_4:                                // %bb.quad
    adrp	x1, :got:native_swap64
    ldr	x1, [x1, :got_lo12:native_swap64]
    b	.LBB0_6
.LBB0_5:
    adrp	x1, :got:native_swap16
    ldr	x1, [x1, :got_lo12:native_swap16]
.LBB0_6:                                // %bb.emit
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov	x3, x8
    bl	asmx_render
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    ret
.LBB0_7:
    mov	x0, xzr
    ret
.Lfunc_end0:
    .size	asmx_native_byte_swap, .Lfunc_end0-asmx_native_byte_swap
    .cfi_endproc
                                        // -- End function
    .type	native_swap16,@object           // @native_swap16
    .section	.rodata,"a",@progbits
    .globl	native_swap16
native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"
    .size	native_swap16, 259

    .type	native_swap32,@object           // @native_swap32
    .globl	native_swap32
native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"
    .size	native_swap32, 476

    .type	native_swap64,@object           // @native_swap64
    .globl	native_swap64
native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"
    .size	native_swap64, 759

    .section	".note.GNU-stack","",@progbits
