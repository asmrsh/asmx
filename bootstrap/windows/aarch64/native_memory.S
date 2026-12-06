    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_native_byte_swap;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_native_byte_swap           // -- Begin function asmx_native_byte_swap
    .p2align	2
asmx_native_byte_swap:                  // @asmx_native_byte_swap
.seh_proc asmx_native_byte_swap
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .seh_save_reg_x	x30, 16
    .seh_endprologue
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
    adrp	x1, native_swap32
    add	x1, x1, :lo12:native_swap32
    b	.LBB0_6
.LBB0_4:                                // %bb.quad
    adrp	x1, native_swap64
    add	x1, x1, :lo12:native_swap64
    b	.LBB0_6
.LBB0_5:
    adrp	x1, native_swap16
    add	x1, x1, :lo12:native_swap16
.LBB0_6:                                // %bb.emit
    mov	x3, x8
    bl	asmx_render
    b	.LBB0_8
.LBB0_7:
    mov	x0, xzr
.LBB0_8:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    .seh_save_reg_x	x30, 16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	native_swap16                   // @native_swap16
native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	native_swap32                   // @native_swap32
native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	native_swap64                   // @native_swap64
native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"

