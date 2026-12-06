    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_emit_data;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_data
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_emit_data
    .p2align	2
asmx_emit_data:                         // @asmx_emit_data
.seh_proc asmx_emit_data
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x28, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x27, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
    cmp	x4, #4
    b.lo	.LBB0_9
// %bb.1:                               // %next.9
    ldr	x8, [x3, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_9
// %bb.2:                               // %next.17
    ldr	x8, [x3, #24]
    mov	x22, x5
    mov	x21, x4
    add	x25, x5, #5, lsl #12            // =20480
    cbz	x2, .LBB0_6
// %bb.3:                               // %bb.zero_count
    cmp	x21, #4
    b.ne	.LBB0_9
// %bb.4:                               // %next.95
    mov	x23, x1
    str	x0, [sp, #104]                  // 8-byte Spill
    add	x1, x22, #5, lsl #12            // =20480
    mov	x0, x8
    mov	x24, x3
    str	x2, [sp, #8]                    // 8-byte Spill
    bl	asmx_literal
    cbz	x0, .LBB0_9
// %bb.5:                               // %next.102
    ldr	x21, [x25]
    tbz	x21, #63, .LBB0_18
    b	.LBB0_9
.LBB0_6:                                // %next.23
    ldrb	w9, [x8]
    cmp	w9, #34
    b.ne	.LBB0_11
// %bb.7:                               // %bb.string_value
    cmp	x21, #4
    b.ne	.LBB0_9
// %bb.8:                               // %next.82
    mov	x23, x1
    str	x0, [sp, #104]                  // 8-byte Spill
    mov	x0, x8
    mov	x1, x22
    mov	x24, x3
    str	x2, [sp, #8]                    // 8-byte Spill
    bl	asmx_decode_string
    mov	x21, x0
    cmn	x0, #1
    b.ne	.LBB0_18
.LBB0_9:
    mov	w0, #1                          // =0x1
.LBB0_10:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB0_11:                               // %bb.byte_value.preheader
    mov	w8, #4                          // =0x4
    mov	x23, x1
    mov	x24, x3
    add	x26, x3, #24
    sub	x28, x8, x21
    mov	x27, #-1                        // =0xffffffffffffffff
    mov	w20, #5                         // =0x5
    mov	x19, x22
    str	x2, [sp, #8]                    // 8-byte Spill
    str	x0, [sp, #104]                  // 8-byte Spill
.LBB0_12:                               // %bb.byte_value
                                        // =>This Inner Loop Header: Depth=1
    ldr	x0, [x26]
    add	x1, x22, #5, lsl #12            // =20480
    bl	asmx_literal
    cbz	x0, .LBB0_9
// %bb.13:                              // %next.41
                                        //   in Loop: Header=BB0_12 Depth=1
    ldr	x8, [x25]
    cmp	x8, #255
    b.hi	.LBB0_9
// %bb.14:                              // %next.47
                                        //   in Loop: Header=BB0_12 Depth=1
    add	x9, x28, x20
    strb	w8, [x19], #1
    cmp	x9, #5
    b.eq	.LBB0_17
// %bb.15:                              // %next.60
                                        //   in Loop: Header=BB0_12 Depth=1
    cmp	x20, x21
    mov	w0, #1                          // =0x1
    b.hs	.LBB0_10
// %bb.16:                              // %next.60
                                        //   in Loop: Header=BB0_12 Depth=1
    ldr	x8, [x26, #8]
    add	x26, x26, #16
    add	x20, x20, #2
    sub	x27, x27, #1
    ldrb	w8, [x8]
    cmp	w8, #44
    b.eq	.LBB0_12
    b	.LBB0_10
.LBB0_17:                               // %bb.header.loopexit
    neg	x21, x27
.LBB0_18:                               // %bb.header
    adrp	x8, .LCPI0_0
    add	x9, x24, #8
    dup	v1.2d, x21
    ldr	q0, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_1
    ld1r	{ v4.2d }, [x9]
    ldr	q2, [x8, :lo12:.LCPI0_1]
    adrp	x8, .LCPI0_2
    dup	v6.2d, x23
    ldr	q3, [x8, :lo12:.LCPI0_2]
    adrp	x8, .LCPI0_3
    ushl	v7.2d, v1.2d, v0.2d
    ldr	q5, [x8, :lo12:.LCPI0_3]
    ushl	v16.2d, v1.2d, v2.2d
    ushl	v18.2d, v4.2d, v0.2d
    ushl	v17.2d, v1.2d, v3.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v0.2d, v6.2d, v0.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    adrp	x1, data_ir_header
    add	x1, x1, :lo12:data_ir_header
    uzp1	v1.4s, v1.4s, v17.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.4s, v2.4s, v0.4s
    add	x0, x22, #1, lsl #12            // =4096
    add	x2, x22, #5, lsl #12            // =20480
    mov	x3, xzr
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v0.8h, v0.8h, v3.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v0.8b, v0.8h
    str	d1, [x22, #20480]
    str	d2, [x22, #20488]
    str	d0, [x22, #20496]
    bl	asmx_render
    ldr	x8, [sp, #8]                    // 8-byte Reload
    adrp	x1, data_ir_zero
    add	x1, x1, :lo12:data_ir_zero
    cbnz	x8, .LBB0_22
// %bb.19:                              // %bb.header
    cbz	x21, .LBB0_22
// %bb.20:                              // %next.134
    adrp	x1, data_ir_open
    add	x1, x1, :lo12:data_ir_open
    add	x2, x22, #5, lsl #12            // =20480
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, data_ir_hex
    add	x8, x8, :lo12:data_ir_hex
    mov	w9, #92                         // =0x5c
    adrp	x1, data_ir_close
    add	x1, x1, :lo12:data_ir_close
    mov	x10, x22
.LBB0_21:                               // %bb.hex_byte
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    subs	x21, x21, #1
    lsr	x12, x11, #4
    and	x11, x11, #0xf
    ldrb	w11, [x11, x8]
    ldrb	w12, [x12, x8]
    strb	w9, [x0]
    strb	w11, [x0, #2]
    strb	w12, [x0, #1]
    add	x0, x0, #3
    b.ne	.LBB0_21
.LBB0_22:                               // %bb.finish
    add	x2, x22, #5, lsl #12            // =20480
    mov	x3, xzr
    bl	asmx_render
    ldr	x1, [sp, #104]                  // 8-byte Reload
    add	x0, x22, #1, lsl #12            // =4096
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB0_10
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	data_ir_header                  // @data_ir_header
data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "

    .globl	data_ir_zero                    // @data_ir_zero
data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"

    .globl	data_ir_open                    // @data_ir_open
data_ir_open:
    .asciz	"c\""

    .globl	data_ir_close                   // @data_ir_close
data_ir_close:
    .asciz	"\", align 1\n"

    .globl	data_ir_hex                     // @data_ir_hex
data_ir_hex:
    .ascii	"0123456789ABCDEF"

