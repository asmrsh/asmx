    .file	"<stdin>"
    .text
    .globl	asmx_x86_sync_low               // -- Begin function asmx_x86_sync_low
    .p2align	2
    .type	asmx_x86_sync_low,@function
asmx_x86_sync_low:                      // @asmx_x86_sync_low
    .cfi_startproc
// %bb.0:                               // %entry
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
    adrp	x1, :got:sse_join_vector
    ldr	x1, [x1, :got_lo12:sse_join_vector]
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
    adrp	x1, :got:sse_clear_mid
    ldr	x1, [x1, :got_lo12:sse_clear_mid]
    b	.LBB0_13
.LBB0_9:
    adrp	x1, :got:sse_join_low
    ldr	x1, [x1, :got_lo12:sse_join_low]
    b	.LBB0_13
.LBB0_10:                               // %bb.unpack
    adrp	x1, :got:sse_split_vector
    ldr	x1, [x1, :got_lo12:sse_split_vector]
    b	.LBB0_13
.LBB0_11:                               // %bb.split
    adrp	x1, :got:sse_split_low
    ldr	x1, [x1, :got_lo12:sse_split_low]
    b	.LBB0_13
.LBB0_12:                               // %bb.clear_high
    adrp	x1, :got:sse_clear_high
    ldr	x1, [x1, :got_lo12:sse_clear_high]
.LBB0_13:                               // %bb.emit
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov	x3, x8
    bl	asmx_render
    mov	x1, x0
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
.LBB0_14:                               // %common.ret
    mov	x0, x1
    ret
.Lfunc_end0:
    .size	asmx_x86_sync_low, .Lfunc_end0-asmx_x86_sync_low
    .cfi_endproc
                                        // -- End function
    .globl	asmx_x86_packed_name            // -- Begin function asmx_x86_packed_name
    .p2align	2
    .type	asmx_x86_packed_name,@function
asmx_x86_packed_name:                   // @asmx_x86_packed_name
// %bb.0:                               // %entry
    mov	w8, #6                          // =0x6
    adrp	x9, :got:sse_register_roots
    cmp	x0, #15
    ldr	x9, [x9, :got_lo12:sse_register_roots]
    madd	x8, x0, x8, x9
    csel	x0, xzr, x8, hi
    ret
.Lfunc_end1:
    .size	asmx_x86_packed_name, .Lfunc_end1-asmx_x86_packed_name
                                        // -- End function
    .globl	asmx_x86_fp_name                // -- Begin function asmx_x86_fp_name
    .p2align	2
    .type	asmx_x86_fp_name,@function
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
    adrp	x10, :got:sse_register_names
    ldr	x10, [x10, :got_lo12:sse_register_names]
    madd	x8, x8, x9, x10
    sub	x0, x8, #48
    ret
.Lfunc_end2:
    .size	asmx_x86_fp_name, .Lfunc_end2-asmx_x86_fp_name
                                        // -- End function
    .globl	sse_register_number             // -- Begin function sse_register_number
    .p2align	2
    .type	sse_register_number,@function
sse_register_number:                    // @sse_register_number
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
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
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end3:
    .size	sse_register_number, .Lfunc_end3-sse_register_number
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	sse_lower_conversion,@function
sse_lower_conversion:                   // @sse_lower_conversion
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #176
    stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #96]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 176
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    sub	x23, x3, #3
    add	x24, x2, #8
    ldrb	w26, [x4, #11]
    lsl	x8, x23, #3
    adrp	x10, :got:sse_f64
    adrp	x11, :got:sse_f32
    cmp	x26, #4
    ldr	x9, [x24, x8]
    ldr	x10, [x10, :got_lo12:sse_f64]
    ldr	x11, [x11, :got_lo12:sse_f32]
    cset	w29, eq
    cmp	w26, #4
    ldrb	w9, [x9]
    csel	x10, x11, x10, eq
    cmp	w9, #44
    b.ne	.LBB4_7
// %bb.1:                               // %next.118
    ldrb	w27, [x4, #13]
    add	x8, x8, x2
    ldr	x20, [x2, #8]
    ldr	x28, [x8, #16]
    ldrb	w25, [x4, #12]
    cmp	w27, #0
    csel	x21, x20, x28, ne
    cmp	x3, #4
    ccmp	w27, #0, #4, ne
    b.eq	.LBB4_9
// %bb.2:                               // %bb.integer_memory
    cbz	w25, .LBB4_7
// %bb.3:                               // %bb.operands.thread
    stp	x10, x1, [sp, #56]              // 16-byte Folded Spill
    adrp	x21, :got:sse_temp
    cmp	w25, #52
    ldr	x21, [x21, :got_lo12:sse_temp]
    cset	w25, eq
.LBB4_4:                                // %bb.float_register
    cmp	w27, #0
    movi	d0, #0x000000ffffffff
    mov	w10, #30757                     // =0x7825
    csel	x8, x28, x20, ne
    movk	w10, #28013, lsl #16
    ldr	s1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB4_7
// %bb.5:                               // %next.66.i
    ldr	x20, [sp, #64]                  // 8-byte Reload
    mov	x19, x0
    add	x0, x8, #4
    mov	x22, x3
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB4_8
// %bb.6:                               // %next.75.i
    ldr	x8, [x20]
    cmp	x8, #15
    b.ls	.LBB4_23
.LBB4_7:
    mov	x0, xzr
.LBB4_8:                                // %common.ret
    ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #176
    ret
.LBB4_9:                                // %bb.integer_register
    mov	x19, x3
    mov	x22, x0
    stp	x10, x1, [sp, #56]              // 16-byte Folded Spill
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
    mov	x3, x19
    cset	w25, eq
    mov	x0, x22
    cmp	x19, #4
    b.eq	.LBB4_4
// %bb.13:                              // %bb.operands
    cbnz	w27, .LBB4_4
// %bb.14:
    adrp	x28, :got:sse_temp
    mov	x20, xzr
    ldr	x28, [x28, :got_lo12:sse_temp]
    ldr	x19, [sp, #64]                  // 8-byte Reload
.LBB4_15:                               // %bb.memory
    mov	x1, x24
    mov	x2, x23
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB4_8
// %bb.16:                              // %next.207
    cmp	w27, #0
    adrp	x8, :got:sse_width32
    adrp	x10, :got:sse_width64
    ldr	x8, [x8, :got_lo12:sse_width32]
    csel	x9, x25, x29, ne
    ldr	x10, [x10, :got_lo12:sse_width64]
    adrp	x1, :got:sse_load
    cmp	x9, #0
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:sse_load]
    csel	x3, x10, x8, eq
.LBB4_17:                               // %bb.convert
    bl	asmx_render
.LBB4_18:                               // %bb.convert
    cbz	w27, .LBB4_26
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
    str	d0, [x19, #16]
    cbz	w25, .LBB4_21
// %bb.20:                              // %next.272
    adrp	x1, :got:sse_sign_input
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:sse_sign_input]
    str	q4, [sp, #64]                   // 16-byte Spill
    stp	q6, q5, [sp, #16]               // 32-byte Folded Spill
    str	q7, [sp]                        // 16-byte Spill
    bl	asmx_render
    adrp	x8, :got:sse_signed_input
    ldp	q7, q6, [sp]                    // 32-byte Folded Reload
    ldr	q5, [sp, #32]                   // 16-byte Reload
    ldr	q4, [sp, #64]                   // 16-byte Reload
    ldr	x8, [x8, :got_lo12:sse_signed_input]
    dup	v0.2d, x8
    fmov	d2, x8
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
    str	d1, [x19, #16]
.LBB4_21:                               // %bb.write_float
    dup	v0.2d, x28
    adrp	x1, :got:sse_integer_to_float
    ldr	x3, [sp, #56]                   // 8-byte Reload
    mov	x2, x19
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    ldr	x1, [x1, :got_lo12:sse_integer_to_float]
    bl	asmx_render
    cmp	w26, #4
    b.eq	.LBB4_28
// %bb.22:                              // %next.300
    adrp	x1, :got:sse_split_low
    mov	x2, x19
    mov	x3, x20
    ldr	x1, [x1, :got_lo12:sse_split_low]
    b	.LBB4_27
.LBB4_23:                               // %asmx_x86_fp_name.exit
    add	x9, x26, x8, lsl #1
    adrp	x11, :got:sse_register_names
    mov	w10, #12                        // =0xc
    ldr	x11, [x11, :got_lo12:sse_register_names]
    mov	x12, x20
    cmp	x22, #4
    madd	x9, x9, x10, x11
    mov	w10, #6                         // =0x6
    adrp	x11, :got:sse_register_roots
    ldr	x11, [x11, :got_lo12:sse_register_roots]
    madd	x20, x8, x10, x11
    sub	x28, x9, #48
    b.ne	.LBB4_29
// %bb.24:                              // %bb.gather
    orr	x8, x27, x29
    mov	x0, x19
    mov	x19, x12
    cbnz	x8, .LBB4_18
// %bb.25:                              // %next.222
    adrp	x1, :got:sse_join_low
    mov	x2, x19
    mov	x3, x20
    ldr	x1, [x1, :got_lo12:sse_join_low]
    b	.LBB4_17
.LBB4_26:                               // %next.232
    adrp	x8, :got:sse_f64_i32_limit
    adrp	x9, :got:sse_f32_i32_limit
    adrp	x10, :got:sse_f64_i64_limit
    adrp	x11, :got:sse_f32_i64_limit
    ldr	x8, [x8, :got_lo12:sse_f64_i32_limit]
    ldr	x9, [x9, :got_lo12:sse_f32_i32_limit]
    ldr	x10, [x10, :got_lo12:sse_f64_i64_limit]
    ldr	x11, [x11, :got_lo12:sse_f32_i64_limit]
    cmp	w26, #4
    csel	x8, x9, x8, eq
    dup	v0.2d, x21
    dup	v4.2d, x28
    csel	x9, x11, x10, eq
    adrp	x10, .LCPI4_0
    cmp	w25, #0
    ldr	q1, [x10, :lo12:.LCPI4_0]
    adrp	x10, .LCPI4_1
    csel	x8, x8, x9, ne
    adrp	x11, .LCPI4_2
    ldr	q2, [x10, :lo12:.LCPI4_1]
    adrp	x10, .LCPI4_3
    dup	v6.2d, x8
    ldr	q3, [x11, :lo12:.LCPI4_2]
    ldr	q5, [x10, :lo12:.LCPI4_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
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
    uzp1	v4.4s, v4.4s, v20.4s
    adrp	x8, :got:sse_truncate_integer
    adrp	x9, :got:sse_truncate_word
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    ldr	x8, [x8, :got_lo12:sse_truncate_integer]
    ldr	x9, [x9, :got_lo12:sse_truncate_word]
    ldr	x3, [sp, #56]                   // 8-byte Reload
    mov	x2, x19
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    csel	x1, x9, x8, ne
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19, #8]
    str	d1, [x19, #24]
.LBB4_27:                               // %common.ret
    bl	asmx_render
.LBB4_28:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB4_8
.LBB4_29:
    mov	x0, x19
    mov	x19, x12
    b	.LBB4_15
.Lfunc_end4:
    .size	sse_lower_conversion, .Lfunc_end4-sse_lower_conversion
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_x86_float,@function
asmx_lower_x86_float:                   // @asmx_lower_x86_float
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-96]!                // 8-byte Folded Spill
    stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 96
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -96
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
    adrp	x1, :got:sse_operations
    mov	w2, #20                         // =0x14
    ldr	x1, [x1, :got_lo12:sse_operations]
    mov	x0, x24
    bl	asmx_x86_find
    cbnz	x0, .LBB5_3
// %bb.2:                               // %next.337
    adrp	x1, :got:sse_compare_codes
    mov	x0, x24
    mov	w2, #20                         // =0x14
    ldr	x1, [x1, :got_lo12:sse_compare_codes]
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
    adrp	x11, :got:sse_register_names
    ldr	x11, [x11, :got_lo12:sse_register_names]
    cmp	w26, #5
    madd	x9, x9, x10, x11
    sub	x26, x9, #48
    b.ne	.LBB5_10
// %bb.9:                               // %next.452
    mov	w9, #6                          // =0x6
    adrp	x10, :got:sse_register_roots
    adrp	x1, :got:sse_join_low
    ldr	x10, [x10, :got_lo12:sse_register_roots]
    madd	x3, x8, x9, x10
    ldr	x1, [x1, :got_lo12:sse_join_low]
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
    adrp	x8, :got:sse_width64
    adrp	x9, :got:sse_width32
    adrp	x1, :got:sse_load
    ldr	x8, [x8, :got_lo12:sse_width64]
    ldr	x9, [x9, :got_lo12:sse_width32]
    cmp	w26, #4
    ldr	x1, [x1, :got_lo12:sse_load]
    mov	x2, x19
    csel	x3, x9, x8, eq
    bl	asmx_render
    adrp	x26, :got:sse_temp
    cmp	w25, #1
    mov	x20, x0
    ldr	x26, [x26, :got_lo12:sse_temp]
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
    adrp	x11, :got:sse_register_names
    mov	w10, #12                        // =0xc
    ldr	x11, [x11, :got_lo12:sse_register_names]
    cmp	w25, #2
    add	x28, x27, #9
    madd	x9, x9, x10, x11
    mov	w10, #6                         // =0x6
    adrp	x11, :got:sse_register_roots
    ldr	x11, [x11, :got_lo12:sse_register_roots]
    ccmp	w25, #4, #4, ne
    madd	x22, x8, x10, x11
    cset	w8, eq
    cmp	w24, #5
    sub	x27, x9, #48
    b.ne	.LBB5_22
// %bb.20:                              // %asmx_x86_fp_name.exit167
    cbz	w8, .LBB5_22
// %bb.21:                              // %next.496
    adrp	x1, :got:sse_join_low
    mov	x0, x20
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:sse_join_low]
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
    adrp	x8, :got:sse_f64
    adrp	x9, :got:sse_f32
    adrp	x1, :got:sse_flag_text
    ldr	x8, [x8, :got_lo12:sse_f64]
    ldr	x9, [x9, :got_lo12:sse_f32]
    cmp	w24, #4
    ldr	x1, [x1, :got_lo12:sse_flag_text]
    mov	x0, x20
    mov	x2, x19
    csel	x3, x9, x8, eq
    bl	asmx_render
    mov	w0, #1                          // =0x1
    strb	w0, [x21]
    b	.LBB5_33
.LBB5_24:                               // %entry
    cmp	x23, #4
    b.eq	.LBB5_1
    b	.LBB5_32
.LBB5_25:                               // %bb.conversion
    adrp	x1, :got:sse_conversions
    mov	x0, x24
    mov	w2, #14                         // =0xe
    ldr	x1, [x1, :got_lo12:sse_conversions]
    bl	asmx_x86_find
    cbz	x0, .LBB5_33
// %bb.26:                              // %next.695
    mov	x4, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x22
    mov	x3, x23
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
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
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB5_34:                               // %next.515
    cmp	w25, #1
    b.ne	.LBB5_39
// %bb.35:                              // %bb.move
    adrp	x8, :got:sse_move
    adrp	x9, :got:sse_move_word
    cmp	w24, #4
    ldr	x8, [x8, :got_lo12:sse_move]
    ldr	x9, [x9, :got_lo12:sse_move_word]
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    csel	x1, x9, x8, eq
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
    adrp	x10, :got:sse_register_names
    ldr	x10, [x10, :got_lo12:sse_register_names]
    cmp	w26, #4
    madd	x8, x8, x9, x10
    sub	x20, x8, #48
    b.ne	.LBB5_47
// %bb.38:
    adrp	x3, :got:sse_width32
    ldr	x3, [x3, :got_lo12:sse_width32]
    b	.LBB5_48
.LBB5_39:                               // %next.519
    adrp	x8, :got:sse_unary
    adrp	x9, :got:sse_binary
    adrp	x10, :got:sse_f64
    ldr	x8, [x8, :got_lo12:sse_unary]
    ldr	x9, [x9, :got_lo12:sse_binary]
    adrp	x11, :got:sse_f32
    ldr	x10, [x10, :got_lo12:sse_f64]
    cmp	w25, #2
    ldr	x11, [x11, :got_lo12:sse_f32]
    csel	x1, x9, x8, eq
    cmp	w24, #4
    mov	x0, x20
    csel	x3, x11, x10, eq
    mov	x2, x19
.LBB5_40:                               // %bb.alias
    bl	asmx_render
    cmp	w24, #5
    b.ne	.LBB5_43
// %bb.41:                              // %bb.clear_upper
    adrp	x1, :got:sse_split_low
    mov	x2, x19
    mov	x3, x22
    ldr	x1, [x1, :got_lo12:sse_split_low]
    bl	asmx_render
    tbnz	w23, #0, .LBB5_44
// %bb.42:                              // %next.591
    adrp	x1, :got:sse_clear_high
    ldr	x1, [x1, :got_lo12:sse_clear_high]
    b	.LBB5_46
.LBB5_43:                               // %bb.clear_upper.thread
    tbz	w23, #0, .LBB5_45
.LBB5_44:
    mov	w0, #1                          // =0x1
    b	.LBB5_33
.LBB5_45:                               // %next.601
    adrp	x1, :got:sse_clear_high
    mov	x2, x19
    mov	x3, x22
    ldr	x1, [x1, :got_lo12:sse_clear_high]
    bl	asmx_render
    adrp	x1, :got:sse_clear_mid
    ldr	x1, [x1, :got_lo12:sse_clear_mid]
.LBB5_46:                               // %common.ret
    mov	x2, x19
    mov	x3, x22
    b	.LBB5_49
.LBB5_47:                               // %next.655
    mov	w8, #6                          // =0x6
    adrp	x9, :got:sse_register_roots
    adrp	x1, :got:sse_join_low
    ldr	x9, [x9, :got_lo12:sse_register_roots]
    madd	x3, x21, x8, x9
    ldr	x1, [x1, :got_lo12:sse_join_low]
    mov	x2, x19
    bl	asmx_render
    adrp	x3, :got:sse_width64
    ldr	x3, [x3, :got_lo12:sse_width64]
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
    adrp	x1, :got:sse_store
    mov	x2, x19
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    ldr	x1, [x1, :got_lo12:sse_store]
.LBB5_49:                               // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB5_33
.Lfunc_end5:
    .size	asmx_lower_x86_float, .Lfunc_end5-asmx_lower_x86_float
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_x86_float_condition,@function
asmx_x86_float_condition:               // @asmx_x86_float_condition
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x19, x1
    adrp	x1, :got:sse_branch_codes
    mov	x20, x0
    ldr	x1, [x1, :got_lo12:sse_branch_codes]
    mov	x0, x2
    mov	w2, #6                          // =0x6
    bl	asmx_x86_find
    cbz	x0, .LBB6_2
// %bb.1:                               // %next.721
    ldrb	w8, [x0, #5]
    adrp	x10, :got:sse_branch_inputs
    adrp	x1, :got:sse_condition
    ldr	x10, [x10, :got_lo12:sse_branch_inputs]
    mov	x0, x20
    mov	x2, x19
    lsl	x9, x8, #3
    and	w8, w8, #0x1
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
    ldr	x1, [x1, :got_lo12:sse_condition]
    bl	asmx_render
.LBB6_2:                                // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end6:
    .size	asmx_x86_float_condition, .Lfunc_end6-asmx_x86_float_condition
    .cfi_endproc
                                        // -- End function
    .type	sse_register_names,@object      // @sse_register_names
    .section	.rodata,"a",@progbits
    .globl	sse_register_names
sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"
    .size	sse_register_names, 384

    .type	sse_operations,@object          // @sse_operations
    .globl	sse_operations
sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"
    .size	sse_operations, 281

    .type	sse_f32,@object                 // @sse_f32
    .globl	sse_f32
sse_f32:
    .asciz	".f32"
    .size	sse_f32, 5

    .type	sse_f64,@object                 // @sse_f64
    .globl	sse_f64
sse_f64:
    .asciz	".f64"
    .size	sse_f64, 5

    .type	sse_binary,@object              // @sse_binary
    .globl	sse_binary
sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"
    .size	sse_binary, 21

    .type	sse_unary,@object               // @sse_unary
    .globl	sse_unary
sse_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	sse_unary, 17

    .type	sse_move,@object                // @sse_move
    .globl	sse_move
sse_move:
    .asciz	"    mov #b, #c\n"
    .size	sse_move, 16

    .type	sse_move_word,@object           // @sse_move_word
    .globl	sse_move_word
sse_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	sse_move_word, 18

    .type	sse_join_low,@object            // @sse_join_low
    .globl	sse_join_low
sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"
    .size	sse_join_low, 55

    .type	sse_split_low,@object           // @sse_split_low
    .globl	sse_split_low
sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"
    .size	sse_split_low, 52

    .type	sse_join_vector,@object         // @sse_join_vector
    .globl	sse_join_vector
sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"
    .size	sse_join_vector, 79

    .type	sse_split_vector,@object        // @sse_split_vector
    .globl	sse_split_vector
sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"
    .size	sse_split_vector, 68

    .type	sse_clear_high,@object          // @sse_clear_high
    .globl	sse_clear_high
sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	sse_clear_high, 26

    .type	sse_clear_mid,@object           // @sse_clear_mid
    .globl	sse_clear_mid
sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"
    .size	sse_clear_mid, 19

    .type	sse_load,@object                // @sse_load
    .globl	sse_load
sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"
    .size	sse_load, 37

    .type	sse_store,@object               // @sse_store
    .globl	sse_store
sse_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	sse_store, 24

    .type	sse_temp,@object                // @sse_temp
    .globl	sse_temp
sse_temp:
    .asciz	"__asmx_sse_input"
    .size	sse_temp, 17

    .type	sse_width32,@object             // @sse_width32
    .globl	sse_width32
sse_width32:
    .asciz	"32"
    .size	sse_width32, 3

    .type	sse_width64,@object             // @sse_width64
    .globl	sse_width64
sse_width64:
    .asciz	"64"
    .size	sse_width64, 3

    .type	sse_conversions,@object         // @sse_conversions
    .globl	sse_conversions
sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"
    .size	sse_conversions, 169

    .type	sse_sign_input,@object          // @sse_sign_input
    .globl	sse_sign_input
sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"
    .size	sse_sign_input, 34

    .type	sse_signed_input,@object        // @sse_signed_input
    .globl	sse_signed_input
sse_signed_input:
    .asciz	"__asmx_sse_signed"
    .size	sse_signed_input, 18

    .type	sse_truncate_integer,@object    // @sse_truncate_integer
    .globl	sse_truncate_integer
sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"
    .size	sse_truncate_integer, 153

    .type	sse_truncate_word,@object       // @sse_truncate_word
    .globl	sse_truncate_word
sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"
    .size	sse_truncate_word, 147

    .type	sse_f32_i32_limit,@object       // @sse_f32_i32_limit
    .globl	sse_f32_i32_limit
sse_f32_i32_limit:
    .asciz	"0x4f000000"
    .size	sse_f32_i32_limit, 11

    .type	sse_f32_i64_limit,@object       // @sse_f32_i64_limit
    .globl	sse_f32_i64_limit
sse_f32_i64_limit:
    .asciz	"0x5f000000"
    .size	sse_f32_i64_limit, 11

    .type	sse_f64_i32_limit,@object       // @sse_f64_i32_limit
    .globl	sse_f64_i32_limit
sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"
    .size	sse_f64_i32_limit, 19

    .type	sse_f64_i64_limit,@object       // @sse_f64_i64_limit
    .globl	sse_f64_i64_limit
sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"
    .size	sse_f64_i64_limit, 19

    .type	sse_integer_to_float,@object    // @sse_integer_to_float
    .globl	sse_integer_to_float
sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"
    .size	sse_integer_to_float, 21

    .type	sse_compare_codes,@object       // @sse_compare_codes
    .globl	sse_compare_codes
sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"
    .size	sse_compare_codes, 81

    .type	sse_flag_text,@object           // @sse_flag_text
    .globl	sse_flag_text
sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"
    .size	sse_flag_text, 248

    .type	sse_branch_codes,@object        // @sse_branch_codes
    .globl	sse_branch_codes
sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"
    .size	sse_branch_codes, 181

    .type	sse_branch_inputs,@object       // @sse_branch_inputs
    .globl	sse_branch_inputs
sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	sse_branch_inputs, 80

    .type	sse_condition,@object           // @sse_condition
    .globl	sse_condition
sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"
    .size	sse_condition, 28

    .type	sse_register_roots,@object      // @sse_register_roots
    .globl	sse_register_roots
sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"
    .size	sse_register_roots, 96

    .section	".note.GNU-stack","",@progbits
