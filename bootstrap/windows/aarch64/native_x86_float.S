    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_x86_sync_low;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_x86_sync_low               // -- Begin function asmx_x86_sync_low
    .p2align	2
asmx_x86_sync_low:                      // @asmx_x86_sync_low
.seh_proc asmx_x86_sync_low
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .seh_save_reg_x	x30, 16
    .seh_endprologue
    mov	x8, x2
    mov	x2, x1
    cmp	x3, #2
    mov	x1, xzr
    b.gt	.LBB0_5
// %bb.1:                               // %entry
    cbz	x3, .LBB0_9
// %bb.2:                               // %entry
    cmp	x3, #1
    b.eq	.LBB0_11
// %bb.3:                               // %entry
    cmp	x3, #2
    b.ne	.LBB0_14
// %bb.4:                               // %bb.pack
    adrp	x1, sse_join_vector
    add	x1, x1, :lo12:sse_join_vector
    b	.LBB0_13
.LBB0_5:                                // %entry
    cmp	x3, #3
    b.eq	.LBB0_10
// %bb.6:                               // %entry
    cmp	x3, #4
    b.eq	.LBB0_12
// %bb.7:                               // %entry
    cmp	x3, #5
    b.ne	.LBB0_14
// %bb.8:                               // %bb.clear_mid
    adrp	x1, sse_clear_mid
    add	x1, x1, :lo12:sse_clear_mid
    b	.LBB0_13
.LBB0_9:
    adrp	x1, sse_join_low
    add	x1, x1, :lo12:sse_join_low
    b	.LBB0_13
.LBB0_10:                               // %bb.unpack
    adrp	x1, sse_split_vector
    add	x1, x1, :lo12:sse_split_vector
    b	.LBB0_13
.LBB0_11:                               // %bb.split
    adrp	x1, sse_split_low
    add	x1, x1, :lo12:sse_split_low
    b	.LBB0_13
.LBB0_12:                               // %bb.clear_high
    adrp	x1, sse_clear_high
    add	x1, x1, :lo12:sse_clear_high
.LBB0_13:                               // %bb.emit
    mov	x3, x8
    bl	asmx_render
    mov	x1, x0
.LBB0_14:                               // %common.ret
    mov	x0, x1
    .seh_startepilogue
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    .seh_save_reg_x	x30, 16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_packed_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_packed_name            // -- Begin function asmx_x86_packed_name
    .p2align	2
asmx_x86_packed_name:                   // @asmx_x86_packed_name
// %bb.0:                               // %entry
    mov	w8, #6                          // =0x6
    adrp	x9, sse_register_roots
    add	x9, x9, :lo12:sse_register_roots
    madd	x8, x0, x8, x9
    cmp	x0, #15
    csel	x0, xzr, x8, hi
    ret
                                        // -- End function
    .def	asmx_x86_fp_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_fp_name                // -- Begin function asmx_x86_fp_name
    .p2align	2
asmx_x86_fp_name:                       // @asmx_x86_fp_name
// %bb.0:                               // %entry
    cmp	x0, #16
    b.lo	.LBB2_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB2_2:                                // %next.42
    add	x8, x1, x0, lsl #1
    mov	w9, #12                         // =0xc
    adrp	x10, sse_register_names
    add	x10, x10, :lo12:sse_register_names
    madd	x8, x8, x9, x10
    sub	x0, x8, #48
    ret
                                        // -- End function
    .def	sse_register_number;
    .scl	2;
    .type	32;
    .endef
    .globl	sse_register_number             // -- Begin function sse_register_number
    .p2align	2
sse_register_number:                    // @sse_register_number
.seh_proc sse_register_number
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0], #4
    mov	w9, #30757                      // =0x7825
    movk	w9, #28013, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB3_3
// %bb.1:                               // %next.66
    mov	x19, x1
    bl	asmx_literal
    cbz	x0, .LBB3_3
// %bb.2:                               // %next.75
    ldr	x0, [x19]
    cmp	x0, #15
    b.ls	.LBB3_4
.LBB3_3:                                // %bb.invalid
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB3_4:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sse_lower_conversion;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function sse_lower_conversion
.LCPI4_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	sse_lower_conversion
    .p2align	2
sse_lower_conversion:                   // @sse_lower_conversion
.seh_proc sse_lower_conversion
// %bb.0:                               // %entry
    sub	sp, sp, #160
    .seh_stackalloc	160
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x28, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x27, 128
    str	x30, [sp, #144]                 // 8-byte Spill
    .seh_save_reg	x30, 144
    .seh_endprologue
    sub	x23, x3, #3
    add	x24, x2, #8
    ldrb	w26, [x4, #11]
    lsl	x8, x23, #3
    adrp	x10, sse_f64
    add	x10, x10, :lo12:sse_f64
    cmp	x26, #4
    adrp	x11, sse_f32
    add	x11, x11, :lo12:sse_f32
    ldr	x9, [x24, x8]
    cset	w12, eq
    cmp	w26, #4
    csel	x10, x11, x10, eq
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB4_7
// %bb.1:                               // %next.118
    ldrb	w27, [x4, #13]
    add	x8, x8, x2
    ldr	x22, [x2, #8]
    ldr	x20, [x8, #16]
    ldrb	w25, [x4, #12]
    mov	x28, x1
    cmp	w27, #0
    csel	x21, x22, x20, ne
    cmp	x3, #4
    ccmp	w27, #0, #4, ne
    b.eq	.LBB4_9
// %bb.2:                               // %bb.integer_memory
    cbz	w25, .LBB4_7
// %bb.3:                               // %bb.operands.thread
    cmp	w25, #52
    adrp	x21, sse_temp
    add	x21, x21, :lo12:sse_temp
    cset	w25, eq
    str	x10, [sp, #152]                 // 8-byte Spill
.LBB4_4:                                // %bb.float_register
    cmp	w27, #0
    movi	d0, #0x000000ffffffff
    mov	w10, #30757                     // =0x7825
    csel	x8, x20, x22, ne
    movk	w10, #28013, lsl #16
    ldr	s1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB4_7
// %bb.5:                               // %next.66.i
    mov	x19, x0
    add	x0, x8, #4
    mov	x1, x28
    str	x12, [sp, #48]                  // 8-byte Spill
    mov	x20, x3
    bl	asmx_literal
    cbz	x0, .LBB4_8
// %bb.6:                               // %next.75.i
    ldr	x8, [x28]
    cmp	x8, #15
    b.ls	.LBB4_25
.LBB4_7:
    mov	x0, xzr
.LBB4_8:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #144]                 // 8-byte Reload
    .seh_save_reg	x30, 144
    ldp	x27, x28, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #160
    .seh_stackalloc	160
    .seh_endepilogue
    ret
.LBB4_9:                                // %bb.integer_register
    str	x28, [sp, #32]                  // 8-byte Spill
    mov	x28, x3
    mov	x19, x0
    str	x12, [sp, #48]                  // 8-byte Spill
    str	x10, [sp, #152]                 // 8-byte Spill
    cbnz	w25, .LBB4_11
// %bb.10:                              // %next.137
    mov	x0, x21
    mov	w1, #52                         // =0x34
    mov	w25, #52                        // =0x34
    bl	asmx_x86_register
    mov	w8, #56                         // =0x38
    cmp	x0, #0
    csel	x25, x8, x25, eq
.LBB4_11:                               // %bb.explicit
    mov	x0, x21
    mov	x1, x25
    bl	asmx_x86_register
    cbz	x0, .LBB4_8
// %bb.12:                              // %bb.operands
    cmp	x25, #52
    mov	x21, x0
    mov	x3, x28
    cset	w25, eq
    mov	x0, x19
    cmp	x28, #4
    b.eq	.LBB4_24
// %bb.13:                              // %bb.operands
    ldr	x28, [sp, #32]                  // 8-byte Reload
    cbnz	w27, .LBB4_23
// %bb.14:
    mov	x22, xzr
    adrp	x20, sse_temp
    add	x20, x20, :lo12:sse_temp
.LBB4_15:                               // %bb.memory
    mov	x1, x24
    mov	x2, x23
    mov	x3, x28
    bl	asmx_x86_address
    cbz	x0, .LBB4_8
// %bb.16:                              // %next.207
    ldr	x8, [sp, #48]                   // 8-byte Reload
    cmp	w27, #0
    adrp	x9, sse_width32
    add	x9, x9, :lo12:sse_width32
    adrp	x1, sse_load
    add	x1, x1, :lo12:sse_load
    csel	x8, x25, x8, ne
    mov	x2, x28
    cmp	x8, #0
    adrp	x8, sse_width64
    add	x8, x8, :lo12:sse_width64
    csel	x3, x8, x9, eq
.LBB4_17:                               // %bb.convert
    bl	asmx_render
.LBB4_18:                               // %bb.convert
    cbz	w27, .LBB4_28
// %bb.19:                              // %bb.to_float
    adrp	x8, .LCPI4_0
    dup	v0.2d, x21
    adrp	x9, .LCPI4_1
    adrp	x10, .LCPI4_2
    ldr	q4, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_3
    ldr	q5, [x9, :lo12:.LCPI4_1]
    ldr	q6, [x10, :lo12:.LCPI4_2]
    ldr	q7, [x8, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x28, #16]
    cbz	w25, .LBB4_21
// %bb.20:                              // %next.272
    adrp	x1, sse_sign_input
    add	x1, x1, :lo12:sse_sign_input
    mov	x2, x28
    mov	x3, xzr
    stp	q7, q6, [sp]                    // 32-byte Folded Spill
    stp	q5, q4, [sp, #32]               // 32-byte Folded Spill
    bl	asmx_render
    adrp	x8, sse_signed_input
    add	x8, x8, :lo12:sse_signed_input
    ldp	q7, q6, [sp]                    // 32-byte Folded Reload
    dup	v0.2d, x8
    fmov	d2, x8
    ldp	q5, q4, [sp, #32]               // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v6.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w9, v1.s[1]
    mov	v1.b[1], w9
    mov	w9, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w9
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x28, #16]
.LBB4_21:                               // %bb.write_float
    dup	v0.2d, x20
    ldr	x3, [sp, #152]                  // 8-byte Reload
    adrp	x1, sse_integer_to_float
    add	x1, x1, :lo12:sse_integer_to_float
    mov	x2, x28
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x28, #8]
    bl	asmx_render
    cmp	w26, #4
    b.eq	.LBB4_30
// %bb.22:                              // %next.300
    adrp	x1, sse_split_low
    add	x1, x1, :lo12:sse_split_low
    mov	x2, x28
    mov	x3, x22
    b	.LBB4_29
.LBB4_23:
    ldr	x12, [sp, #48]                  // 8-byte Reload
    b	.LBB4_4
.LBB4_24:
    ldr	x28, [sp, #32]                  // 8-byte Reload
    ldr	x12, [sp, #48]                  // 8-byte Reload
    b	.LBB4_4
.LBB4_25:                               // %asmx_x86_fp_name.exit
    add	x9, x26, x8, lsl #1
    mov	w10, #12                        // =0xc
    adrp	x11, sse_register_names
    add	x11, x11, :lo12:sse_register_names
    cmp	x20, #4
    madd	x9, x9, x10, x11
    mov	w10, #6                         // =0x6
    adrp	x11, sse_register_roots
    add	x11, x11, :lo12:sse_register_roots
    madd	x22, x8, x10, x11
    sub	x20, x9, #48
    b.ne	.LBB4_31
// %bb.26:                              // %bb.gather
    ldr	x8, [sp, #48]                   // 8-byte Reload
    mov	x0, x19
    orr	x8, x27, x8
    cbnz	x8, .LBB4_18
// %bb.27:                              // %next.222
    adrp	x1, sse_join_low
    add	x1, x1, :lo12:sse_join_low
    mov	x2, x28
    mov	x3, x22
    b	.LBB4_17
.LBB4_28:                               // %next.232
    adrp	x8, sse_f64_i32_limit
    add	x8, x8, :lo12:sse_f64_i32_limit
    adrp	x9, sse_f32_i32_limit
    add	x9, x9, :lo12:sse_f32_i32_limit
    cmp	w26, #4
    adrp	x10, sse_f64_i64_limit
    add	x10, x10, :lo12:sse_f64_i64_limit
    csel	x8, x9, x8, eq
    adrp	x9, sse_f32_i64_limit
    add	x9, x9, :lo12:sse_f32_i64_limit
    dup	v0.2d, x21
    adrp	x11, .LCPI4_2
    csel	x9, x9, x10, eq
    adrp	x10, .LCPI4_0
    cmp	w25, #0
    ldr	q1, [x10, :lo12:.LCPI4_0]
    adrp	x10, .LCPI4_1
    csel	x8, x8, x9, ne
    ldr	q2, [x10, :lo12:.LCPI4_1]
    adrp	x10, .LCPI4_3
    dup	v4.2d, x20
    dup	v6.2d, x8
    ldr	q3, [x11, :lo12:.LCPI4_2]
    ldr	q5, [x10, :lo12:.LCPI4_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    adrp	x8, sse_truncate_integer
    add	x8, x8, :lo12:sse_truncate_integer
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    adrp	x9, sse_truncate_word
    add	x9, x9, :lo12:sse_truncate_word
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    ldr	x3, [sp, #152]                  // 8-byte Reload
    csel	x1, x9, x8, ne
    mov	x2, x28
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x28, #8]
    str	d1, [x28, #24]
.LBB4_29:                               // %common.ret
    bl	asmx_render
.LBB4_30:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB4_8
.LBB4_31:
    mov	x0, x19
    b	.LBB4_15
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_x86_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_float
.LCPI5_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI5_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI5_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI5_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_x86_float
    .p2align	2
asmx_lower_x86_float:                   // @asmx_lower_x86_float
.seh_proc asmx_lower_x86_float
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
    sub	x8, x3, #6
    mov	x21, x4
    mov	x23, x3
    mov	x22, x2
    mov	x19, x1
    cmp	x8, #6
    mov	x20, x0
    b.hs	.LBB5_24
.LBB5_1:                                // %next.326
    ldr	x24, [x22]
    adrp	x1, sse_operations
    add	x1, x1, :lo12:sse_operations
    mov	w2, #20                         // =0x14
    mov	x0, x24
    bl	asmx_x86_find
    cbnz	x0, .LBB5_3
// %bb.2:                               // %next.337
    adrp	x1, sse_compare_codes
    add	x1, x1, :lo12:sse_compare_codes
    mov	x0, x24
    mov	w2, #20                         // =0x14
    bl	asmx_x86_find
    cbz	x0, .LBB5_25
.LBB5_3:                                // %bb.scalar
    mov	x1, x22
    ldrb	w26, [x0, #17]
    ldrb	w24, [x0, #18]
    ldrb	w25, [x0, #19]
    ldr	x8, [x1, #8]!
    cmp	x23, #4
    b.ne	.LBB5_11
// %bb.4:                               // %bb.register_source
    ldr	x9, [x22, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_32
// %bb.5:                               // %next.434
    movi	d0, #0x000000ffffffff
    ldr	s1, [x8]
    mov	w10, #30757                     // =0x7825
    movk	w10, #28013, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB5_32
// %bb.6:                               // %next.66.i
    mov	x27, x0
    add	x0, x8, #4
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB5_33
// %bb.7:                               // %next.75.i
    ldr	x8, [x19]
    cmp	x8, #15
    b.hi	.LBB5_32
// %bb.8:                               // %asmx_x86_fp_name.exit
    add	x9, x26, x8, lsl #1
    mov	w10, #12                        // =0xc
    adrp	x11, sse_register_names
    add	x11, x11, :lo12:sse_register_names
    cmp	w26, #5
    madd	x9, x9, x10, x11
    sub	x26, x9, #48
    b.ne	.LBB5_10
// %bb.9:                               // %next.452
    mov	w9, #6                          // =0x6
    adrp	x10, sse_register_roots
    add	x10, x10, :lo12:sse_register_roots
    madd	x3, x8, x9, x10
    adrp	x1, sse_join_low
    add	x1, x1, :lo12:sse_join_low
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
.LBB5_10:                               // %bb.register_target
    ldr	x22, [x22, #24]
    mov	w23, #1                         // =0x1
    b	.LBB5_16
.LBB5_11:                               // %next.359
    ldrb	w9, [x8]
    cmp	w9, #37
    b.ne	.LBB5_13
// %bb.12:                              // %next.365
    movi	d0, #0x000000ffffffff
    ldr	s1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    sub	x10, x9, #1846, lsl #12         // =7561216
    cmp	x10, #1573
    b.ne	.LBB5_27
.LBB5_13:                               // %bb.memory_source
    sub	x2, x23, #3
    lsl	x8, x2, #3
    ldr	x9, [x1, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_32
// %bb.14:                              // %next.386
    add	x8, x22, x8
    mov	x27, x0
    mov	x0, x20
    ldr	x22, [x8, #16]
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB5_33
// %bb.15:                              // %next.404
    adrp	x8, sse_width64
    add	x8, x8, :lo12:sse_width64
    cmp	w26, #4
    adrp	x9, sse_width32
    add	x9, x9, :lo12:sse_width32
    adrp	x1, sse_load
    add	x1, x1, :lo12:sse_load
    csel	x3, x9, x8, eq
    mov	x2, x19
    bl	asmx_render
    cmp	w25, #1
    mov	x20, x0
    adrp	x26, sse_temp
    add	x26, x26, :lo12:sse_temp
    cset	w23, ne
.LBB5_16:                               // %bb.operands
    movi	d0, #0x000000ffffffff
    ldr	s1, [x22]
    mov	w9, #30757                      // =0x7825
    movk	w9, #28013, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB5_32
// %bb.17:                              // %next.66.i149
    add	x0, x22, #4
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB5_33
// %bb.18:                              // %next.75.i153
    ldr	x8, [x19]
    cmp	x8, #15
    b.hi	.LBB5_32
// %bb.19:                              // %asmx_x86_fp_name.exit167
    add	x9, x24, x8, lsl #1
    mov	w10, #12                        // =0xc
    adrp	x11, sse_register_names
    add	x11, x11, :lo12:sse_register_names
    cmp	w25, #2
    add	x28, x27, #9
    madd	x9, x9, x10, x11
    mov	w10, #6                         // =0x6
    adrp	x11, sse_register_roots
    add	x11, x11, :lo12:sse_register_roots
    ccmp	w25, #4, #4, ne
    madd	x22, x8, x10, x11
    cset	w8, eq
    cmp	w24, #5
    sub	x27, x9, #48
    b.ne	.LBB5_22
// %bb.20:                              // %asmx_x86_fp_name.exit167
    cbz	w8, .LBB5_22
// %bb.21:                              // %next.496
    adrp	x1, sse_join_low
    add	x1, x1, :lo12:sse_join_low
    mov	x0, x20
    mov	x2, x19
    mov	x3, x22
    bl	asmx_render
    mov	x20, x0
.LBB5_22:                               // %bb.render_scalar
    adrp	x8, .LCPI5_0
    dup	v0.2d, x28
    adrp	x9, .LCPI5_1
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_2
    dup	v4.2d, x27
    ldr	q3, [x8, :lo12:.LCPI5_2]
    adrp	x8, .LCPI5_3
    dup	v6.2d, x26
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q5, [x8, :lo12:.LCPI5_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    cmp	w25, #4
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    str	d1, [x19, #16]
    b.ne	.LBB5_34
// %bb.23:                              // %bb.compare
    adrp	x8, sse_f64
    add	x8, x8, :lo12:sse_f64
    cmp	w24, #4
    adrp	x9, sse_f32
    add	x9, x9, :lo12:sse_f32
    adrp	x1, sse_flag_text
    add	x1, x1, :lo12:sse_flag_text
    csel	x3, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
    mov	w0, #1                          // =0x1
    strb	w0, [x21]
    b	.LBB5_33
.LBB5_24:                               // %entry
    cmp	x23, #4
    b.eq	.LBB5_1
    b	.LBB5_32
.LBB5_25:                               // %bb.conversion
    adrp	x1, sse_conversions
    add	x1, x1, :lo12:sse_conversions
    mov	x0, x24
    mov	w2, #14                         // =0xe
    bl	asmx_x86_find
    cbz	x0, .LBB5_33
// %bb.26:                              // %next.695
    mov	x4, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x22
    mov	x3, x23
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    b	sse_lower_conversion
.LBB5_27:                               // %bb.store
    cmp	w25, #1
    b.ne	.LBB5_32
// %bb.28:                              // %next.614
    mov	w10, #30757                     // =0x7825
    mov	x0, xzr
    movk	w10, #28013, lsl #16
    cmp	x9, x10
    b.ne	.LBB5_33
// %bb.29:                              // %next.614
    ldr	x9, [x22, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_33
// %bb.30:                              // %next.66.i192
    add	x0, x8, #4
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB5_33
// %bb.31:                              // %next.75.i196
    ldr	x21, [x19]
    cmp	x21, #15
    b.ls	.LBB5_36
.LBB5_32:
    mov	x0, xzr
.LBB5_33:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
.LBB5_34:                               // %next.515
    cmp	w25, #1
    b.ne	.LBB5_39
// %bb.35:                              // %bb.move
    adrp	x8, sse_move
    add	x8, x8, :lo12:sse_move
    cmp	w24, #4
    adrp	x9, sse_move_word
    add	x9, x9, :lo12:sse_move_word
    mov	x0, x20
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, xzr
    b	.LBB5_40
.LBB5_36:                               // %asmx_x86_fp_name.exit210
    sub	x2, x23, #3
    add	x1, x22, #24
    mov	x0, x20
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB5_33
// %bb.37:                              // %next.651
    add	x8, x26, x21, lsl #1
    mov	w9, #12                         // =0xc
    adrp	x10, sse_register_names
    add	x10, x10, :lo12:sse_register_names
    cmp	w26, #4
    madd	x8, x8, x9, x10
    sub	x20, x8, #48
    b.ne	.LBB5_47
// %bb.38:
    adrp	x3, sse_width32
    add	x3, x3, :lo12:sse_width32
    b	.LBB5_48
.LBB5_39:                               // %next.519
    adrp	x8, sse_unary
    add	x8, x8, :lo12:sse_unary
    cmp	w25, #2
    adrp	x9, sse_binary
    add	x9, x9, :lo12:sse_binary
    mov	x0, x20
    csel	x1, x9, x8, eq
    adrp	x8, sse_f64
    add	x8, x8, :lo12:sse_f64
    cmp	w24, #4
    adrp	x9, sse_f32
    add	x9, x9, :lo12:sse_f32
    csel	x3, x9, x8, eq
    mov	x2, x19
.LBB5_40:                               // %bb.alias
    bl	asmx_render
    cmp	w24, #5
    b.ne	.LBB5_43
// %bb.41:                              // %bb.clear_upper
    adrp	x1, sse_split_low
    add	x1, x1, :lo12:sse_split_low
    mov	x2, x19
    mov	x3, x22
    bl	asmx_render
    tbnz	w23, #0, .LBB5_44
// %bb.42:                              // %next.591
    adrp	x1, sse_clear_high
    add	x1, x1, :lo12:sse_clear_high
    b	.LBB5_46
.LBB5_43:                               // %bb.clear_upper.thread
    tbz	w23, #0, .LBB5_45
.LBB5_44:
    mov	w0, #1                          // =0x1
    b	.LBB5_33
.LBB5_45:                               // %next.601
    adrp	x1, sse_clear_high
    add	x1, x1, :lo12:sse_clear_high
    mov	x2, x19
    mov	x3, x22
    bl	asmx_render
    adrp	x1, sse_clear_mid
    add	x1, x1, :lo12:sse_clear_mid
.LBB5_46:                               // %common.ret
    mov	x2, x19
    mov	x3, x22
    b	.LBB5_49
.LBB5_47:                               // %next.655
    mov	w8, #6                          // =0x6
    adrp	x9, sse_register_roots
    add	x9, x9, :lo12:sse_register_roots
    madd	x3, x21, x8, x9
    adrp	x1, sse_join_low
    add	x1, x1, :lo12:sse_join_low
    mov	x2, x19
    bl	asmx_render
    adrp	x3, sse_width64
    add	x3, x3, :lo12:sse_width64
.LBB5_48:                               // %bb.store_value
    adrp	x8, .LCPI5_0
    dup	v0.2d, x20
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, sse_store
    add	x1, x1, :lo12:sse_store
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x19
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
.LBB5_49:                               // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB5_33
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_float_condition;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_x86_float_condition
.LCPI6_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI6_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_x86_float_condition
    .p2align	2
asmx_x86_float_condition:               // @asmx_x86_float_condition
.seh_proc asmx_x86_float_condition
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x19, x1
    mov	x20, x0
    adrp	x1, sse_branch_codes
    add	x1, x1, :lo12:sse_branch_codes
    mov	x0, x2
    mov	w2, #6                          // =0x6
    bl	asmx_x86_find
    cbz	x0, .LBB6_2
// %bb.1:                               // %next.721
    ldrb	w8, [x0, #5]
    adrp	x10, sse_branch_inputs
    add	x10, x10, :lo12:sse_branch_inputs
    adrp	x1, sse_condition
    add	x1, x1, :lo12:sse_condition
    mov	x0, x20
    lsl	x9, x8, #3
    and	w8, w8, #0x1
    mov	x2, x19
    mov	x3, xzr
    and	x9, x9, #0x7f0
    add	x9, x9, x10
    adrp	x10, .LCPI6_0
    dup	v0.2d, x9
    ldr	q1, [x10, :lo12:.LCPI6_0]
    adrp	x10, .LCPI6_1
    ldr	q2, [x10, :lo12:.LCPI6_1]
    fmov	d3, x9
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    movi	v2.2d, #0000000000000000
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	v2.b[0], w8
    mov	w10, v1.s[1]
    mov	v1.b[1], w10
    mov	w10, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w10
    zip1	v1.2s, v3.2s, v1.2s
    stp	d2, d1, [x19]
    bl	asmx_render
.LBB6_2:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	sse_register_names              // @sse_register_names
sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"

    .globl	sse_operations                  // @sse_operations
sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"

    .globl	sse_f32                         // @sse_f32
sse_f32:
    .asciz	".f32"

    .globl	sse_f64                         // @sse_f64
sse_f64:
    .asciz	".f64"

    .globl	sse_binary                      // @sse_binary
sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"

    .globl	sse_unary                       // @sse_unary
sse_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	sse_move                        // @sse_move
sse_move:
    .asciz	"    mov #b, #c\n"

    .globl	sse_move_word                   // @sse_move_word
sse_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	sse_join_low                    // @sse_join_low
sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"

    .globl	sse_split_low                   // @sse_split_low
sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"

    .globl	sse_join_vector                 // @sse_join_vector
sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"

    .globl	sse_split_vector                // @sse_split_vector
sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"

    .globl	sse_clear_high                  // @sse_clear_high
sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

    .globl	sse_clear_mid                   // @sse_clear_mid
sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"

    .globl	sse_load                        // @sse_load
sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"

    .globl	sse_store                       // @sse_store
sse_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	sse_temp                        // @sse_temp
sse_temp:
    .asciz	"__asmx_sse_input"

    .globl	sse_width32                     // @sse_width32
sse_width32:
    .asciz	"32"

    .globl	sse_width64                     // @sse_width64
sse_width64:
    .asciz	"64"

    .globl	sse_conversions                 // @sse_conversions
sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"

    .globl	sse_sign_input                  // @sse_sign_input
sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"

    .globl	sse_signed_input                // @sse_signed_input
sse_signed_input:
    .asciz	"__asmx_sse_signed"

    .globl	sse_truncate_integer            // @sse_truncate_integer
sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"

    .globl	sse_truncate_word               // @sse_truncate_word
sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"

    .globl	sse_f32_i32_limit               // @sse_f32_i32_limit
sse_f32_i32_limit:
    .asciz	"0x4f000000"

    .globl	sse_f32_i64_limit               // @sse_f32_i64_limit
sse_f32_i64_limit:
    .asciz	"0x5f000000"

    .globl	sse_f64_i32_limit               // @sse_f64_i32_limit
sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"

    .globl	sse_f64_i64_limit               // @sse_f64_i64_limit
sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"

    .globl	sse_integer_to_float            // @sse_integer_to_float
sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	sse_compare_codes               // @sse_compare_codes
sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"

    .globl	sse_flag_text                   // @sse_flag_text
sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"

    .globl	sse_branch_codes                // @sse_branch_codes
sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"

    .globl	sse_branch_inputs               // @sse_branch_inputs
sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	sse_condition                   // @sse_condition
sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"

    .globl	sse_register_roots              // @sse_register_roots
sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"

