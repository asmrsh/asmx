    .file	"<stdin>"
    .text
    .globl	asmx_vector_table               // -- Begin function asmx_vector_table
    .p2align	2
    .type	asmx_vector_table,@function
asmx_vector_table:                      // @asmx_vector_table
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    cbz	w8, .LBB0_4
// %bb.1:                               // %next.6.preheader
    mov	x20, x2
    mov	x19, x0
    mov	x21, x1
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB0_5
// %bb.3:                               // %next.13
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x20
    ldrb	w8, [x19]
    cbnz	w8, .LBB0_2
.LBB0_4:
    mov	x19, xzr
.LBB0_5:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_vector_table, .Lfunc_end0-asmx_vector_table
    .cfi_endproc
                                        // -- End function
    .globl	asmx_vector_short               // -- Begin function asmx_vector_short
    .p2align	2
    .type	asmx_vector_short,@function
asmx_vector_short:                      // @asmx_vector_short
// %bb.0:                               // %entry
    mov	x8, x0
    mov	w9, #97                         // =0x61
    mov	w0, #1                          // =0x1
.LBB1_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w10, [x8], #1
    cbz	w10, .LBB1_4
// %bb.2:                               // %next.25
                                        //   in Loop: Header=BB1_1 Depth=1
    subs	x9, x9, #1
    b.ne	.LBB1_1
// %bb.3:
    mov	x0, xzr
.LBB1_4:                                // %common.ret
    ret
.Lfunc_end1:
    .size	asmx_vector_short, .Lfunc_end1-asmx_vector_short
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_expand_native_vector
.LCPI2_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI2_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI2_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI2_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_expand_native_vector
    .p2align	2
    .type	asmx_expand_native_vector,@function
asmx_expand_native_vector:              // @asmx_expand_native_vector
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #128
    stp	x30, x25, [sp, #64]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 128
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w30, -64
    adrp	x8, .LCPI2_0
    dup	v0.2d, x2
    adrp	x9, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_1
    adrp	x10, .LCPI2_3
    ldr	q2, [x8, :lo12:.LCPI2_1]
    ldr	q3, [x9, :lo12:.LCPI2_2]
    ldr	q4, [x10, :lo12:.LCPI2_3]
    str	q1, [sp, #48]                   // 16-byte Spill
    ushl	v1.2d, v0.2d, v1.2d
    mov	x19, x1
    str	q2, [sp, #32]                   // 16-byte Spill
    ushl	v2.2d, v0.2d, v2.2d
    add	x25, x1, #144
    str	q3, [sp, #16]                   // 16-byte Spill
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    str	q4, [sp]                        // 16-byte Spill
    mov	x20, x0
    add	x0, x19, #144
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x2, x19
    mov	x21, x7
    uzp1	v0.4s, v0.4s, v3.4s
    mov	x22, x6
    mov	x23, x5
    mov	x24, x4
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x1]
    adrp	x1, :got:vector_native_token
    ldr	x1, [x1, :got_lo12:vector_native_token]
    bl	asmx_render
    adrp	x8, :got:vector_native_comma
    dup	v2.2d, x25
    dup	v3.2d, x24
    ldr	x8, [x8, :got_lo12:vector_native_comma]
    ldp	q26, q25, [sp]                  // 32-byte Folded Reload
    ldp	q24, q23, [sp, #32]             // 32-byte Folded Reload
    dup	v4.2d, x23
    dup	v1.2d, x8
    dup	v22.2d, x22
    mov	x2, x19
    ushl	v7.2d, v2.2d, v25.2d
    ushl	v18.2d, v3.2d, v25.2d
    cmp	x21, #0
    ushl	v5.2d, v2.2d, v23.2d
    ushl	v6.2d, v2.2d, v24.2d
    ushl	v2.2d, v2.2d, v26.2d
    ushl	v0.2d, v1.2d, v26.2d
    ushl	v16.2d, v3.2d, v23.2d
    ushl	v17.2d, v3.2d, v24.2d
    ushl	v1.2d, v1.2d, v25.2d
    ushl	v3.2d, v3.2d, v26.2d
    ushl	v19.2d, v4.2d, v23.2d
    ushl	v20.2d, v4.2d, v24.2d
    uzp1	v2.4s, v2.4s, v7.4s
    mov	x0, x20
    xtn	v0.2s, v0.2d
    uzp1	v5.4s, v6.4s, v5.4s
    mov	x1, x19
    xtn	v1.2s, v1.2d
    uzp1	v3.4s, v3.4s, v18.4s
    uzp1	v6.4s, v17.4s, v16.4s
    ushl	v21.2d, v4.2d, v25.2d
    ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
    ushl	v4.2d, v4.2d, v26.2d
    uzp1	v7.4s, v20.4s, v19.4s
    ushl	v16.2d, v22.2d, v23.2d
    mov	w9, v0.s[1]
    ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
    ushl	v17.2d, v22.2d, v24.2d
    ushl	v18.2d, v22.2d, v25.2d
    ushl	v19.2d, v22.2d, v26.2d
    uzp1	v4.4s, v4.4s, v21.4s
    ldp	x30, x25, [sp, #64]             // 16-byte Folded Reload
    uzp1	v2.8h, v5.8h, v2.8h
    uzp1	v3.8h, v6.8h, v3.8h
    mov	v0.b[1], w9
    mov	w9, v1.s[1]
    uzp1	v5.4s, v19.4s, v18.4s
    uzp1	v6.4s, v17.4s, v16.4s
    uzp1	v4.8h, v7.8h, v4.8h
    fmov	d7, x8
    mov	w8, #4                          // =0x4
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v3.8h
    mov	v0.b[2], v1.b[0]
    uzp1	v5.8h, v6.8h, v5.8h
    xtn	v4.8b, v4.8h
    str	d2, [x2, #80]!
    mov	v0.b[3], w9
    mov	w9, #6                          // =0x6
    xtn	v2.8b, v5.8h
    csel	x3, x9, x8, eq
    zip1	v0.2s, v7.2s, v0.2s
    str	d2, [x19, #120]
    stp	d3, d0, [x19, #88]
    stp	d4, d0, [x19, #104]
    ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
    add	sp, sp, #128
    b	asmx_vector_expand
.Lfunc_end2:
    .size	asmx_expand_native_vector, .Lfunc_end2-asmx_expand_native_vector
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_vector_expand
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI3_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_vector_expand
    .p2align	2
    .type	asmx_vector_expand,@function
asmx_vector_expand:                     // @asmx_vector_expand
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #368
    stp	d15, d14, [sp, #208]            // 16-byte Folded Spill
    stp	d13, d12, [sp, #224]            // 16-byte Folded Spill
    stp	d11, d10, [sp, #240]            // 16-byte Folded Spill
    stp	d9, d8, [sp, #256]              // 16-byte Folded Spill
    stp	x29, x30, [sp, #272]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #288]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #304]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #320]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #336]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #352]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 368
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    .cfi_offset b10, -120
    .cfi_offset b11, -128
    .cfi_offset b12, -136
    .cfi_offset b13, -144
    .cfi_offset b14, -152
    .cfi_offset b15, -160
    ldr	x21, [x2]
    ldrb	w8, [x21]
    cmp	w8, #118
    b.ne	.LBB3_2
// %bb.1:                               // %next.102
    cmp	x3, #4
    b.hs	.LBB3_4
.LBB3_2:
    mov	x8, xzr
.LBB3_3:                                // %common.ret
    ldp	x20, x19, [sp, #352]            // 16-byte Folded Reload
    mov	x0, x8
    ldp	x22, x21, [sp, #336]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #320]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #304]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #288]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #272]            // 16-byte Folded Reload
    ldp	d9, d8, [sp, #256]              // 16-byte Folded Reload
    ldp	d11, d10, [sp, #240]            // 16-byte Folded Reload
    ldp	d13, d12, [sp, #224]            // 16-byte Folded Reload
    ldp	d15, d14, [sp, #208]            // 16-byte Folded Reload
    add	sp, sp, #368
    ret
.LBB3_4:                                // %next.117.preheader
    ldr	x20, [x2, #8]
    add	x22, x21, #1
    mov	w28, #2                         // =0x2
    mov	x19, x1
    mov	x23, x0
    mov	x27, x2
    mov	x26, x3
.LBB3_5:                                // %next.117
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w25, [x22]
    cbz	w25, .LBB3_10
// %bb.6:                               // %next.113
                                        //   in Loop: Header=BB3_5 Depth=1
    mov	x8, x22
    cmp	w25, #46
    add	x22, x22, #1
    b.ne	.LBB3_5
// %bb.7:                               // %bb.get_shape
    adrp	x9, :got:vector_shapes
    ldr	x9, [x9, :got_lo12:vector_shapes]
    strb	wzr, [x8]
    add	x24, x9, #8
.LBB3_8:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    sub	x0, x24, #8
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB3_18
// %bb.9:                               // %next.13.i
                                        //   in Loop: Header=BB3_8 Depth=1
    ldrb	w8, [x24, #4]
    add	x24, x24, #12
    cbnz	w8, .LBB3_8
    b	.LBB3_2
.LBB3_10:
    mov	x22, xzr
    mov	x29, xzr
    str	xzr, [sp, #192]                 // 8-byte Spill
    str	xzr, [sp, #176]                 // 8-byte Spill
.LBB3_11:                               // %bb.get_operation
    adrp	x24, :got:vector_operations
    ldr	x24, [x24, :got_lo12:vector_operations]
.LBB3_12:                               // %next.6.i465
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_14
// %bb.13:                              // %next.13.i470
                                        //   in Loop: Header=BB3_12 Depth=1
    ldrb	w8, [x24, #48]!
    cbnz	w8, .LBB3_12
    b	.LBB3_15
.LBB3_14:                               // %asmx_vector_table.exit475
    cbnz	x24, .LBB3_25
.LBB3_15:                               // %next.6.i476.preheader
    adrp	x24, :got:vector_extended
    ldr	x24, [x24, :got_lo12:vector_extended]
.LBB3_16:                               // %next.6.i476
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_20
// %bb.17:                              // %next.13.i481
                                        //   in Loop: Header=BB3_16 Depth=1
    ldrb	w8, [x24, #48]!
    cbnz	w8, .LBB3_16
    b	.LBB3_21
.LBB3_18:                               // %asmx_vector_table.exit
    cmp	x24, #8
    b.eq	.LBB3_2
// %bb.19:                              // %next.132
    ldrb	w8, [x24]
    ldrb	w9, [x24, #1]
    str	x8, [sp, #176]                  // 8-byte Spill
    umull	x8, w9, w8
    str	x9, [sp, #192]                  // 8-byte Spill
    ldrb	w9, [x24, #2]
    lsr	x28, x8, #6
    cmp	w9, #102
    cset	w22, eq
    mov	x29, x28
    b	.LBB3_11
.LBB3_20:                               // %asmx_vector_table.exit486
    cbnz	x24, .LBB3_25
.LBB3_21:                               // %next.6.i487.preheader
    adrp	x24, :got:vector_arithmetic
    ldr	x24, [x24, :got_lo12:vector_arithmetic]
.LBB3_22:                               // %next.6.i487
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_24
// %bb.23:                              // %next.13.i492
                                        //   in Loop: Header=BB3_22 Depth=1
    ldrb	w8, [x24, #48]!
    cbnz	w8, .LBB3_22
    b	.LBB3_2
.LBB3_24:                               // %asmx_vector_table.exit497
    cbz	x24, .LBB3_2
.LBB3_25:                               // %bb.classify
    str	x29, [sp, #160]                 // 8-byte Spill
    ldrb	w29, [x24, #44]
    cmp	w29, #108
    b.eq	.LBB3_27
// %bb.26:                              // %bb.classify
    cmp	w29, #115
    b.ne	.LBB3_34
.LBB3_27:                               // %bb.memory
    cmp	x26, #6
    b.ne	.LBB3_2
// %bb.28:                              // %next.1019
    ldr	x8, [x27, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.29:                              // %next.1027
    ldr	x8, [x27, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.30:                              // %next.1035
    ldr	x9, [x27, #40]
    cmp	w29, #108
    ldr	x8, [x27, #24]
    csel	x21, x20, x9, eq
    csel	x22, x9, x8, eq
    csel	x20, x8, x20, eq
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.31:                              // %bb.next.i554.preheader
    mov	x9, xzr
    mov	x2, x19
.LBB3_32:                               // %bb.next.i554
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x9]
    cbz	w8, .LBB3_43
// %bb.33:                              // %next.25.i560
                                        //   in Loop: Header=BB3_32 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    cmp	x9, #97
    b.ne	.LBB3_32
    b	.LBB3_3
.LBB3_34:                               // %next.182
    cbz	w25, .LBB3_2
// %bb.35:                              // %next.184
    mov	x0, x20
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.36:                              // %bb.next.i.preheader
    mov	x12, xzr
    mov	x9, x19
    mov	x0, x23
    mov	x11, x27
    mov	x10, x26
.LBB3_37:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x20, x12]
    cbz	w8, .LBB3_39
// %bb.38:                              // %next.25.i
                                        //   in Loop: Header=BB3_37 Depth=1
    add	x12, x12, #1
    mov	x8, xzr
    cmp	x12, #97
    b.ne	.LBB3_37
    b	.LBB3_3
.LBB3_39:                               // %next.194
    ldr	x8, [x11, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.40:                              // %next.202
    ldr	x21, [x11, #24]
    mov	x11, xzr
.LBB3_41:                               // %bb.next.i499
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x11]
    cbz	w8, .LBB3_46
// %bb.42:                              // %next.25.i505
                                        //   in Loop: Header=BB3_41 Depth=1
    add	x11, x11, #1
    mov	x8, xzr
    cmp	x11, #97
    b.ne	.LBB3_41
    b	.LBB3_3
.LBB3_43:                               // %bb.next.i565.preheader
    mov	x9, xzr
.LBB3_44:                               // %bb.next.i565
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x20, x9]
    cbz	w8, .LBB3_95
// %bb.45:                              // %next.25.i571
                                        //   in Loop: Header=BB3_44 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    cmp	x9, #97
    b.ne	.LBB3_44
    b	.LBB3_3
.LBB3_46:                               // %next.209
    cmp	w29, #112
    b.ne	.LBB3_98
// %bb.47:                              // %bb.splat
    mov	x11, xzr
    mov	x28, xzr
    mov	x25, xzr
    mov	x24, xzr
    cmp	x10, #4
    mov	x8, xzr
    str	xzr, [sp, #144]                 // 8-byte Spill
    b.ne	.LBB3_3
.LBB3_48:                               // %bb.initialize
    str	x11, [sp, #24]                  // 8-byte Spill
    ldr	x11, [sp, #176]                 // 8-byte Reload
    mov	x8, #-1                         // =0xffffffffffffffff
    str	x25, [sp, #128]                 // 8-byte Spill
    lsl	x10, x8, x11
    cmp	x11, #64
    str	x21, [sp, #112]                 // 8-byte Spill
    csinv	x25, x8, x10, eq
    ldr	x8, [sp, #160]                  // 8-byte Reload
    cbz	x8, .LBB3_51
// %bb.49:                              // %next.566.lr.ph
    adrp	x23, :got:vector_init
    mov	x26, xzr
    ldr	x23, [x23, :got_lo12:vector_init]
    ldr	x21, [sp, #160]                 // 8-byte Reload
.LBB3_50:                               // %next.566
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    lsr	x8, x26, #8
    mov	x1, x23
    mov	x2, x19
    mov	x3, xzr
    mov	v0.b[0], w26
    mov	v0.b[1], w8
    str	d0, [x9]
    bl	asmx_render
    add	x26, x26, #1
    mov	x9, x19
    cmp	x21, x26
    b.ne	.LBB3_50
.LBB3_51:                               // %bb.lane_loop.preheader
    ldr	x11, [sp, #192]                 // 8-byte Reload
    cbz	x11, .LBB3_146
// %bb.52:                              // %next.585.lr.ph
    ldr	x8, [sp, #112]                  // 8-byte Reload
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q25, [x9, :lo12:.LCPI3_1]
    ldr	q26, [x10, :lo12:.LCPI3_2]
    ldr	x21, [sp, #176]                 // 8-byte Reload
    dup	v0.2d, x8
    adrp	x8, .LCPI3_0
    dup	v4.2d, x25
    ldr	q24, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    dup	v6.2d, x24
    ldr	q27, [x8, :lo12:.LCPI3_3]
    mov	w8, #64                         // =0x40
    ldr	x10, [sp, #144]                 // 8-byte Reload
    ushl	v1.2d, v0.2d, v24.2d
    ushl	v2.2d, v0.2d, v25.2d
    ushl	v3.2d, v0.2d, v26.2d
    ushl	v0.2d, v0.2d, v27.2d
    sub	x8, x8, x21
    ushl	v7.2d, v4.2d, v25.2d
    dup	v5.2d, x8
    ushl	v16.2d, v6.2d, v26.2d
    ushl	v20.2d, v6.2d, v24.2d
    sub	w8, w21, #1
    mov	w9, #1                          // =0x1
    adrp	x25, :got:vector_pack
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v3.4s, v2.4s, v1.4s
    ushl	v2.2d, v4.2d, v24.2d
    ushl	v1.2d, v4.2d, v26.2d
    ushl	v4.2d, v4.2d, v27.2d
    ushl	v17.2d, v5.2d, v24.2d
    ushl	v18.2d, v5.2d, v25.2d
    ushl	v19.2d, v5.2d, v26.2d
    ushl	v5.2d, v5.2d, v27.2d
    uzp1	v2.4s, v7.4s, v2.4s
    dup	v7.2d, x28
    lsl	x8, x9, x8
    uzp1	v1.4s, v4.4s, v1.4s
    ushl	v4.2d, v6.2d, v27.2d
    uzp1	v0.8h, v3.8h, v0.8h
    ushl	v6.2d, v6.2d, v25.2d
    uzp1	v3.4s, v5.4s, v19.4s
    uzp1	v5.4s, v18.4s, v17.4s
    dup	v17.2d, x10
    ldr	x10, [sp, #128]                 // 8-byte Reload
    ushl	v18.2d, v7.2d, v27.2d
    uzp1	v4.4s, v4.4s, v16.4s
    ushl	v16.2d, v7.2d, v26.2d
    ushl	v19.2d, v7.2d, v24.2d
    uzp1	v6.4s, v6.4s, v20.4s
    ushl	v20.2d, v7.2d, v25.2d
    dup	v23.2d, x10
    ushl	v21.2d, v17.2d, v26.2d
    ushl	v22.2d, v17.2d, v27.2d
    sub	x9, x8, #1
    uzp1	v7.4s, v18.4s, v16.4s
    ushl	v16.2d, v17.2d, v24.2d
    cmp	w29, #113
    ushl	v17.2d, v17.2d, v25.2d
    uzp1	v18.4s, v20.4s, v19.4s
    ldr	x25, [x25, :got_lo12:vector_pack]
    uzp1	v19.4s, v22.4s, v21.4s
    ushl	v20.2d, v23.2d, v26.2d
    ccmp	x22, #0, #0, eq
    ushl	v21.2d, v23.2d, v27.2d
    ushl	v22.2d, v23.2d, v25.2d
    mov	x23, xzr
    uzp1	v16.4s, v17.4s, v16.4s
    ushl	v17.2d, v23.2d, v24.2d
    add	x22, x27, #56
    uzp1	v4.8h, v6.8h, v4.8h
    uzp1	v6.8h, v18.8h, v7.8h
    mov	x24, x11
    uzp1	v20.4s, v21.4s, v20.4s
    dup	v21.2d, x8
    lsr	w8, w9, #8
    uzp1	v17.4s, v22.4s, v17.4s
    fmov	s18, w9
    stp	q26, q25, [sp, #48]             // 32-byte Folded Spill
    uzp1	v1.8h, v2.8h, v1.8h
    uzp1	v2.8h, v5.8h, v3.8h
    str	q27, [sp, #32]                  // 16-byte Spill
    ushl	v3.2d, v21.2d, v26.2d
    ushl	v5.2d, v21.2d, v27.2d
    str	q24, [sp, #80]                  // 16-byte Spill
    dup	v7.2d, x9
    mov	v18.s[1], w8
    lsl	x8, x11, #1
    uzp1	v16.8h, v16.8h, v19.8h
    uzp1	v17.8h, v17.8h, v20.8h
    str	x11, [sp, #192]                 // 8-byte Spill
    ushl	v19.2d, v21.2d, v24.2d
    ushl	v20.2d, v21.2d, v25.2d
    str	x8, [sp, #104]                  // 8-byte Spill
    uzp1	v3.4s, v5.4s, v3.4s
    ushl	v5.2d, v7.2d, v27.2d
    cset	w8, ne
    ushl	v21.2d, v7.2d, v26.2d
    ushl	v7.2d, v7.2d, v24.2d
    str	w8, [sp, #20]                   // 4-byte Spill
    uzp1	v19.4s, v20.4s, v19.4s
    xtn	v8.8b, v0.8h
    xtn	v9.8b, v1.8h
    xtn	v10.8b, v2.8h
    xtn	v11.8b, v4.8h
    xtn	v12.8b, v6.8h
    uzp1	v5.4s, v5.4s, v21.4s
    xtn2	v18.4s, v7.2d
    xtn	v13.8b, v16.8h
    xtn	v14.8b, v17.8h
    uzp1	v0.8h, v19.8h, v3.8h
    uzp1	v1.8h, v18.8h, v5.8h
    xtn	v0.8b, v0.8h
    xtn	v15.8b, v1.8h
    str	d0, [sp, #8]                    // 8-byte Spill
    b	.LBB3_56
.LBB3_53:                               // %bb.make_splat
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d8, [x19]
    adrp	x1, :got:vector_broadcast
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_broadcast]
.LBB3_54:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x3, xzr
    bl	asmx_render
.LBB3_55:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    mov	x2, x19
    mov	x1, x25
    mov	x3, xzr
    mov	v0.b[0], w27
    mov	v1.b[0], w26
    mov	v0.b[1], w28
    stp	d9, d1, [x19]
    str	d0, [x19, #16]
    bl	asmx_render
    subs	x24, x24, #1
    add	x22, x22, #16
    add	x23, x23, x21
    b.eq	.LBB3_146
.LBB3_56:                               // %next.585
                                        // =>This Inner Loop Header: Depth=1
    lsr	x27, x23, #6
    lsr	x28, x23, #14
    cmp	w29, #112
    and	x26, x23, #0x3f
    b.eq	.LBB3_53
// %bb.57:                              // %next.596
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #104
    mov	x2, x19
    b.ne	.LBB3_62
// %bb.58:                              // %bb.shuffle_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    ldur	x8, [x22, #-8]
    str	x28, [sp, #128]                 // 8-byte Spill
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.59:                              // %next.888
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x28, x25
    mov	x25, x0
    ldr	x0, [x22]
    mov	x1, x2
    mov	x26, x27
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.60:                              // %next.900
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x8, [x19]
    ldr	x9, [sp, #104]                  // 8-byte Reload
    ldr	x10, [sp, #192]                 // 8-byte Reload
    cmp	x8, x9
    b.hs	.LBB3_2
// %bb.61:                              // %next.909
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x9, [sp, #144]                  // 8-byte Reload
    ldr	x11, [sp, #112]                 // 8-byte Reload
    cmp	x8, x10
    ldp	q2, q1, [sp, #64]               // 32-byte Folded Reload
    adrp	x1, :got:vector_left
    csel	x9, x11, x9, lo
    ldp	q4, q3, [sp, #32]               // 32-byte Folded Reload
    dup	v0.2d, x9
    csel	x9, xzr, x10, lo
    mov	x0, x25
    sub	x8, x8, x9
    mov	x2, x19
    mov	x3, xzr
    mul	x8, x8, x21
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v0.4s, v0.4s, v3.4s
    lsr	x9, x8, #6
    mov	v2.b[0], w9
    lsr	x9, x8, #14
    and	w8, w8, #0x3f
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    mov	v2.b[1], w9
    xtn	v0.8b, v0.8h
    mov	v1.b[0], w8
    stp	d0, d2, [x19]
    stp	d1, d9, [x19, #16]
    ldr	x1, [x1, :got_lo12:vector_left]
    bl	asmx_render
    adrp	x1, :got:vector_shuffle_value
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:vector_shuffle_value]
    bl	asmx_render
    mov	x25, x28
    ldr	x28, [sp, #128]                 // 8-byte Reload
    mov	x27, x26
    and	x26, x23, #0x3f
    b	.LBB3_55
.LBB3_62:                               // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    adrp	x1, :got:vector_left
    mov	x3, xzr
    mov	v0.b[0], w27
    mov	v1.b[0], w26
    mov	v0.b[1], w28
    stp	d1, d9, [x2, #16]
    stp	d8, d0, [x2]
    ldr	x1, [x1, :got_lo12:vector_left]
    bl	asmx_render
    cmp	w29, #81
    b.gt	.LBB3_65
// %bb.63:                              // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #65
    b.eq	.LBB3_72
// %bb.64:                              // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #76
    mov	x2, x19
    b.eq	.LBB3_68
    b	.LBB3_70
.LBB3_65:                               // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #82
    mov	x2, x19
    b.eq	.LBB3_68
// %bb.66:                              // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #117
    b.ne	.LBB3_70
// %bb.67:                              // %bb.unary_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d11, [x2]
    adrp	x1, :got:vector_unary
    ldr	x1, [x1, :got_lo12:vector_unary]
    b	.LBB3_54
.LBB3_68:                               // %next.783
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x8, [sp, #24]                   // 8-byte Reload
    cbz	x8, .LBB3_73
// %bb.69:                              // %bb.zero_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, :got:vector_zero_lane
    ldr	x1, [x1, :got_lo12:vector_zero_lane]
    b	.LBB3_54
.LBB3_70:                               // %next.639
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d13, [x2]
    adrp	x1, :got:vector_right
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:vector_right]
    bl	asmx_render
    cmp	w29, #110
    b.ne	.LBB3_74
// %bb.71:                              // %next.697.thread
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, :got:vector_invert_right
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:vector_invert_right]
    bl	asmx_render
    str	d11, [x19]
    adrp	x1, :got:vector_binary
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_binary]
    and	x26, x23, #0x3f
    b	.LBB3_54
.LBB3_72:                               // %bb.arithmetic_shift
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d10, [x19]
    adrp	x1, :got:vector_extend_left
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_extend_left]
    mov	x3, xzr
    bl	asmx_render
    mov	x2, x19
    and	x26, x23, #0x3f
.LBB3_73:                               // %bb.bounded_shift
                                        //   in Loop: Header=BB3_56 Depth=1
    stp	d11, d12, [x2]
    adrp	x1, :got:vector_shift
    ldr	x1, [x1, :got_lo12:vector_shift]
    b	.LBB3_54
.LBB3_74:                               // %next.655
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	w8, [sp, #20]                   // 4-byte Reload
    str	x27, [sp, #128]                 // 8-byte Spill
    tbz	w8, #0, .LBB3_77
// %bb.75:                              // %bb.binary_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #102
    b.ne	.LBB3_79
// %bb.76:                              // %bb.fused_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d14, [x19]
    adrp	x1, :got:vector_third
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_third]
    mov	x3, xzr
    bl	asmx_render
    str	d11, [x19]
    adrp	x1, :got:vector_fma_lane
    ldr	x1, [x1, :got_lo12:vector_fma_lane]
    b	.LBB3_91
.LBB3_77:                               // %next.697.thread690
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d10, [x19]
    adrp	x1, :got:vector_extend_left
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_extend_left]
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, :got:vector_extend_right
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:vector_extend_right]
    bl	asmx_render
    str	d11, [x19]
    adrp	x1, :got:vector_binary
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_binary]
    mov	x3, xzr
    bl	asmx_render
    ldr	x27, [sp, #128]                 // 8-byte Reload
.LBB3_78:                               // %bb.compare_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, :got:vector_mask_lane
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_mask_lane]
    b	.LBB3_54
.LBB3_79:                               // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d11, [x19]
    adrp	x1, :got:vector_binary
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_binary]
    mov	x3, xzr
    bl	asmx_render
    cmp	w29, #88
    b.gt	.LBB3_84
// %bb.80:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #83
    b.eq	.LBB3_87
// %bb.81:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #85
    b.eq	.LBB3_89
// %bb.82:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #88
    b.ne	.LBB3_93
// %bb.83:                              // %bb.saturate_uadd
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d9, [x19]
    adrp	x1, :got:vector_uadd_sat
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:vector_uadd_sat]
    b	.LBB3_92
.LBB3_84:                               // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #89
    b.eq	.LBB3_88
// %bb.85:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w29, #99
    b.eq	.LBB3_94
// %bb.86:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x21, [sp, #176]                 // 8-byte Reload
    ldr	x27, [sp, #128]                 // 8-byte Reload
    cmp	w29, #113
    and	x26, x23, #0x3f
    b.eq	.LBB3_78
    b	.LBB3_55
.LBB3_87:                               // %bb.saturate_ssub
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, :got:vector_ssub_delta
    ldr	x1, [x1, :got_lo12:vector_ssub_delta]
    b	.LBB3_90
.LBB3_88:                               // %bb.saturate_usub
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, :got:vector_usub_sat
    ldr	x1, [x1, :got_lo12:vector_usub_sat]
    b	.LBB3_91
.LBB3_89:                               //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, :got:vector_sadd_delta
    ldr	x1, [x1, :got_lo12:vector_sadd_delta]
.LBB3_90:                               // %bb.saturate_signed
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    ldr	d0, [sp, #8]                    // 8-byte Reload
    adrp	x1, :got:vector_signed_sat
    stp	d0, d15, [x19]
    ldr	x1, [x1, :got_lo12:vector_signed_sat]
.LBB3_91:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x2, x19
.LBB3_92:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x3, xzr
    bl	asmx_render
.LBB3_93:                               //   in Loop: Header=BB3_56 Depth=1
    ldr	x21, [sp, #176]                 // 8-byte Reload
    ldr	x27, [sp, #128]                 // 8-byte Reload
    and	x26, x23, #0x3f
    b	.LBB3_55
.LBB3_94:                               //   in Loop: Header=BB3_56 Depth=1
    ldr	x21, [sp, #176]                 // 8-byte Reload
    ldr	x27, [sp, #128]                 // 8-byte Reload
    and	x26, x23, #0x3f
    b	.LBB3_78
.LBB3_95:                               // %bb.next.i576.preheader
    mov	x9, xzr
.LBB3_96:                               // %bb.next.i576
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x22, x9]
    cbz	w8, .LBB3_102
// %bb.97:                              // %next.25.i582
                                        //   in Loop: Header=BB3_96 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    cmp	x9, #97
    b.ne	.LBB3_96
    b	.LBB3_3
.LBB3_98:                               // %next.213
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.99:                              // %next.218
    cmp	w29, #117
    b.ne	.LBB3_105
// %bb.100:                             // %bb.unary_shape
    mov	x9, x19
    mov	x0, x23
    mov	x11, xzr
    mov	x28, xzr
    mov	x25, xzr
    cmp	x26, #4
    mov	x8, xzr
    str	xzr, [sp, #144]                 // 8-byte Spill
    b.ne	.LBB3_3
.LBB3_101:                              // %bb.find_operation
    ldr	x8, [sp, #176]                  // 8-byte Reload
    mov	w10, #20                        // =0x14
    cmp	x8, #32
    mov	w8, #32                         // =0x20
    csel	x8, x10, x8, eq
    cmp	x22, #0
    mov	w10, #12                        // =0xc
    csel	x8, x10, x8, eq
    add	x24, x24, x8
    ldrb	w8, [x24]
    cbnz	w8, .LBB3_48
    b	.LBB3_2
.LBB3_102:                              // %next.1067
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    dup	v0.2d, x20
    ldr	q5, [x8, :lo12:.LCPI3_0]
    ldr	q6, [x9, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_2
    dup	v1.2d, x22
    adrp	x9, .LCPI3_3
    ldr	q7, [x8, :lo12:.LCPI3_2]
    ldr	q16, [x9, :lo12:.LCPI3_3]
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    stp	q6, q5, [sp, #176]              // 32-byte Folded Spill
    adrp	x1, :got:vector_pointer
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    stp	q16, q7, [sp, #144]             // 32-byte Folded Spill
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    mov	x0, x23
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x2]
    ldr	x1, [x1, :got_lo12:vector_pointer]
    bl	asmx_render
    adrp	x8, :got:vector_store
    adrp	x9, :got:vector_load
    cmp	w29, #108
    ldr	x8, [x8, :got_lo12:vector_store]
    ldr	x9, [x9, :got_lo12:vector_load]
    csel	x20, x9, x8, eq
    cbz	x28, .LBB3_154
// %bb.103:                             // %next.1095.lr.ph
    dup	v0.2d, x21
    ldp	q2, q1, [sp, #176]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #144]              // 32-byte Folded Reload
    mov	x22, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
.LBB3_104:                              // %next.1095
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    lsl	w8, w22, #3
    lsr	x9, x22, #5
    mov	x2, x19
    mov	x1, x20
    mov	x3, xzr
    mov	v0.b[0], w22
    mov	v1.b[0], w8
    lsr	x8, x22, #8
    mov	v0.b[1], w8
    mov	v1.b[1], w9
    stp	d8, d0, [x19]
    str	d1, [x19, #16]
    bl	asmx_render
    add	x22, x22, #1
    cmp	x28, x22
    b.ne	.LBB3_104
    b	.LBB3_150
.LBB3_105:                              // %next.222
    cmp	x26, #6
    b.lo	.LBB3_2
// %bb.106:                             // %next.226
    ldr	x9, [x27, #32]
    mov	x8, x27
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_2
// %bb.107:                             // %next.234
    ldr	x8, [x8, #40]
    cmp	w29, #103
    str	x8, [sp, #144]                  // 8-byte Spill
    b.gt	.LBB3_116
// %bb.108:                             // %next.234
    cmp	w29, #101
    b.eq	.LBB3_129
// %bb.109:                             // %next.234
    cmp	w29, #102
    b.ne	.LBB3_122
// %bb.110:                             // %bb.fma_shape
    cmp	x26, #8
    b.ne	.LBB3_2
// %bb.111:                             // %next.278
    ldr	x8, [x27, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.112:                             // %next.286
    ldr	x0, [x27, #56]
    mov	x25, x0
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.113:                             // %bb.next.i510.preheader
    mov	x9, xzr
    mov	x10, x25
.LBB3_114:                              // %bb.next.i510
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x10, x9]
    cbz	w8, .LBB3_155
// %bb.115:                             // %next.25.i516
                                        //   in Loop: Header=BB3_114 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    mov	x10, x25
    cmp	x9, #97
    b.ne	.LBB3_114
    b	.LBB3_3
.LBB3_116:                              // %next.234
    cmp	w29, #104
    b.eq	.LBB3_134
// %bb.117:                             // %next.234
    cmp	w29, #105
    b.ne	.LBB3_122
// %bb.118:                             // %bb.insert
    cmp	x26, #8
    b.ne	.LBB3_2
// %bb.119:                             // %bb.next.i543.preheader
    mov	x10, xzr
    mov	x9, x27
.LBB3_120:                              // %bb.next.i543
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [sp, #144]                  // 8-byte Reload
    ldrb	w8, [x8, x10]
    cbz	w8, .LBB3_139
// %bb.121:                             // %next.25.i549
                                        //   in Loop: Header=BB3_120 Depth=1
    add	x10, x10, #1
    mov	x8, xzr
    cmp	x10, #97
    b.ne	.LBB3_120
    b	.LBB3_3
.LBB3_122:                              // %next.252
    cmp	x26, #6
    b.ne	.LBB3_2
// %bb.123:                             // %next.256
    sub	w8, w29, #65
    mov	x25, xzr
    cmp	w8, #17
    b.hi	.LBB3_155
// %bb.124:                             // %next.256
    mov	w9, #2049                       // =0x801
    movk	w9, #2, lsl #16
    lsr	w8, w9, w8
    tbz	w8, #0, .LBB3_155
// %bb.125:                             // %bb.shift_shape
    ldr	x0, [sp, #144]                  // 8-byte Reload
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.126:                             // %next.315
    ldr	x8, [x19]
    cbz	x8, .LBB3_128
// %bb.127:                             // %next.315
    ldr	x9, [sp, #144]                  // 8-byte Reload
    ldrb	w9, [x9]
    cmp	w9, #45
    b.eq	.LBB3_2
.LBB3_128:                              // %next.328
    ldr	x10, [sp, #176]                 // 8-byte Reload
    mov	x25, xzr
    sub	x9, x10, #1
    cmp	x8, x10
    cset	w11, hs
    csel	x28, x9, x8, hs
    b	.LBB3_161
.LBB3_129:                              // %bb.extract
    cmp	x26, #6
    b.ne	.LBB3_2
// %bb.130:                             // %next.376
    ldr	x0, [sp, #144]                  // 8-byte Reload
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.131:                             // %next.383
    ldr	x8, [x19]
    ldr	x9, [sp, #192]                  // 8-byte Reload
    cmp	x8, x9
    b.hs	.LBB3_2
// %bb.132:                             // %next.390
    adrp	x9, .LCPI3_0
    adrp	x10, .LCPI3_1
    dup	v0.2d, x20
    ldr	q6, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_2
    ldr	q1, [x10, :lo12:.LCPI3_1]
    adrp	x10, .LCPI3_3
    dup	v2.2d, x21
    ldr	q7, [x9, :lo12:.LCPI3_2]
    ldr	q16, [x10, :lo12:.LCPI3_3]
    ldr	x20, [sp, #176]                 // 8-byte Reload
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v5.2d, v0.2d, v7.2d
    str	q6, [sp, #192]                  // 16-byte Spill
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v2.2d, v6.2d
    ushl	v1.2d, v2.2d, v1.2d
    stp	q16, q7, [sp, #144]             // 32-byte Folded Spill
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v16.2d
    mul	x8, x8, x20
    uzp1	v3.4s, v4.4s, v3.4s
    movi	v4.2d, #0000000000000000
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v1.4s, v1.4s, v6.4s
    adrp	x1, :got:vector_extract
    uzp1	v2.4s, v2.4s, v7.4s
    mov	x2, x19
    mov	x0, x23
    mov	x3, xzr
    lsr	x9, x8, #6
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v1.8h, v1.8h, v2.8h
    movi	v2.2d, #0000000000000000
    mov	v4.b[0], w9
    lsr	x9, x8, #14
    and	w8, w8, #0x3f
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    mov	v2.b[0], w8
    mov	v4.b[1], w9
    stp	d0, d1, [x19]
    stp	d4, d2, [x19, #16]
    ldr	x1, [x1, :got_lo12:vector_extract]
    bl	asmx_render
    cmp	x20, #64
    b.eq	.LBB3_154
// %bb.133:                             // %next.422
    ldr	x9, [sp, #176]                  // 8-byte Reload
    mov	x8, #-1                         // =0xffffffffffffffff
    ldr	q2, [sp, #192]                  // 16-byte Reload
    ldp	q3, q4, [sp, #144]              // 32-byte Folded Reload
    adrp	x1, :got:vector_extract_mask
    lsl	x8, x8, x9
    mvn	x8, x8
    fmov	s1, w8
    dup	v0.2d, x8
    lsr	w9, w8, #8
    mov	v1.s[1], w9
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v3.4s, v0.4s
    xtn2	v1.4s, v2.2d
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    ldr	x1, [x1, :got_lo12:vector_extract_mask]
    b	.LBB3_153
.LBB3_134:                              // %bb.shuffle
    ldr	x8, [sp, #192]                  // 8-byte Reload
    lsl	x8, x8, #1
    add	x8, x8, #6
    cmp	x26, x8
    b.ne	.LBB3_2
// %bb.135:                             // %next.362
    ldr	x0, [sp, #144]                  // 8-byte Reload
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.136:                             // %bb.next.i532.preheader
    mov	x10, xzr
    mov	x9, x19
    mov	x0, x23
.LBB3_137:                              // %bb.next.i532
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [sp, #144]                  // 8-byte Reload
    ldrb	w8, [x8, x10]
    cbz	w8, .LBB3_159
// %bb.138:                             // %next.25.i538
                                        //   in Loop: Header=BB3_137 Depth=1
    add	x10, x10, #1
    mov	x8, xzr
    cmp	x10, #97
    b.ne	.LBB3_137
    b	.LBB3_3
.LBB3_139:                              // %next.447
    ldr	x8, [x9, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.140:                             // %next.455
    ldr	x0, [x27, #56]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.141:                             // %next.464
    ldr	x24, [x19]
    ldr	x8, [sp, #192]                  // 8-byte Reload
    cmp	x24, x8
    b.hs	.LBB3_2
// %bb.142:                             // %bb.insert_copy.preheader
    ldr	x8, [sp, #160]                  // 8-byte Reload
    adrp	x27, .LCPI3_0
    adrp	x25, .LCPI3_2
    adrp	x26, .LCPI3_3
    cbz	x8, .LBB3_145
// %bb.143:                             // %next.476.lr.ph
    dup	v0.2d, x21
    adrp	x8, .LCPI3_1
    ldr	q1, [x27, :lo12:.LCPI3_0]
    ldr	q2, [x8, :lo12:.LCPI3_1]
    ldr	q3, [x25, :lo12:.LCPI3_2]
    ldr	q4, [x26, :lo12:.LCPI3_3]
    adrp	x22, :got:vector_insert_copy
    mov	x28, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x22, [x22, :got_lo12:vector_insert_copy]
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
.LBB3_144:                              // %next.476
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    lsr	x8, x28, #8
    mov	x2, x19
    mov	x0, x23
    mov	x1, x22
    mov	x3, xzr
    mov	v0.b[0], w28
    mov	v0.b[1], w8
    stp	d8, d0, [x19]
    bl	asmx_render
    ldr	x8, [sp, #160]                  // 8-byte Reload
    add	x28, x28, #1
    mov	x23, x0
    cmp	x8, x28
    b.ne	.LBB3_144
.LBB3_145:                              // %bb.insert_lane
    ldr	x11, [sp, #176]                 // 8-byte Reload
    mov	x9, #-1                         // =0xffffffffffffffff
    ldr	q4, [x27, :lo12:.LCPI3_0]
    ldr	q16, [x25, :lo12:.LCPI3_2]
    ldr	q17, [x26, :lo12:.LCPI3_3]
    adrp	x1, :got:vector_insert_clear
    mul	x8, x24, x11
    lsl	x10, x9, x11
    cmp	x11, #64
    str	q4, [sp, #192]                  // 16-byte Spill
    mov	x0, x23
    mov	x2, x19
    csinv	x22, x9, x10, eq
    ldr	x10, [sp, #144]                 // 8-byte Reload
    str	q16, [sp, #176]                 // 16-byte Spill
    str	q17, [sp, #144]                 // 16-byte Spill
    mov	x3, xzr
    dup	v0.2d, x10
    lsl	x9, x22, x8
    and	x24, x8, #0x3f
    mvn	x9, x9
    ushl	v3.2d, v0.2d, v4.2d
    ushl	v7.2d, v0.2d, v16.2d
    fmov	s2, w9
    dup	v1.2d, x9
    lsr	w10, w9, #8
    adrp	x9, .LCPI3_1
    ldr	q6, [x9, :lo12:.LCPI3_1]
    lsr	x9, x8, #6
    mov	v2.s[1], w10
    ushl	v4.2d, v1.2d, v4.2d
    ushl	v5.2d, v1.2d, v17.2d
    ushl	v1.2d, v1.2d, v16.2d
    movi	v16.2d, #0000000000000000
    str	q6, [sp, #128]                  // 16-byte Spill
    ushl	v6.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v17.2d
    uzp1	v1.4s, v5.4s, v1.4s
    xtn2	v2.4s, v4.2d
    mov	v16.b[0], w9
    lsr	x9, x8, #14
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v3.4s, v6.4s, v3.4s
    uzp1	v1.8h, v2.8h, v1.8h
    mov	v16.b[1], w9
    uzp1	v0.8h, v3.8h, v0.8h
    xtn	v1.8b, v1.8h
    str	q16, [sp, #112]                 // 16-byte Spill
    xtn	v8.8b, v0.8h
    stp	d16, d1, [x19]
    ldr	x1, [x1, :got_lo12:vector_insert_clear]
    bl	asmx_render
    dup	v0.2d, x22
    ldp	q3, q1, [sp, #176]              // 32-byte Folded Reload
    ldp	q2, q4, [sp, #128]              // 32-byte Folded Reload
    adrp	x1, :got:vector_insert_value
    mov	x2, x19
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    mov	v1.b[0], w24
    stp	d8, d0, [x19]
    ldr	q0, [sp, #112]                  // 16-byte Reload
    stp	d1, d0, [x19, #16]
    ldr	x1, [x1, :got_lo12:vector_insert_value]
    bl	asmx_render
.LBB3_146:                              // %bb.result_start
    ldr	x8, [sp, #160]                  // 8-byte Reload
    cbz	x8, .LBB3_154
// %bb.147:                             // %next.998.lr.ph
    adrp	x8, .LCPI3_0
    dup	v0.2d, x20
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x23, :got:vector_result
    mov	x22, xzr
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x23, [x23, :got_lo12:vector_result]
    ldr	x28, [sp, #160]                 // 8-byte Reload
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
.LBB3_148:                              // %next.998
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    lsr	x8, x22, #8
    mov	x2, x19
    mov	x1, x23
    mov	x3, xzr
    mov	v0.b[0], w22
    mov	v0.b[1], w8
    stp	d8, d0, [x19]
    bl	asmx_render
    add	x22, x22, #1
    cmp	x28, x22
    b.ne	.LBB3_148
// %bb.149:
    mov	x21, x20
.LBB3_150:                              // %bb.clear_high
    cmp	w29, #115
    mov	w8, #1                          // =0x1
    b.eq	.LBB3_3
// %bb.151:                             // %bb.clear_high
    cmp	x28, #1
    b.ne	.LBB3_3
// %bb.152:                             // %next.1124
    adrp	x8, .LCPI3_0
    dup	v0.2d, x21
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:vector_clear_high
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    ldr	x1, [x1, :got_lo12:vector_clear_high]
.LBB3_153:                              // %common.ret
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
.LBB3_154:                              // %common.ret
    mov	w8, #1                          // =0x1
    b	.LBB3_3
.LBB3_155:                              // %bb.right_register
    ldr	x0, [sp, #144]                  // 8-byte Reload
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.156:                             // %bb.next.i521.preheader
    mov	x9, xzr
.LBB3_157:                              // %bb.next.i521
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [sp, #144]                  // 8-byte Reload
    ldrb	w8, [x8, x9]
    cbz	w8, .LBB3_160
// %bb.158:                             // %next.25.i527
                                        //   in Loop: Header=BB3_157 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    cmp	x9, #97
    b.ne	.LBB3_157
    b	.LBB3_3
.LBB3_159:
    mov	x11, xzr
    mov	x28, xzr
    mov	x25, xzr
    mov	x24, xzr
    b	.LBB3_48
.LBB3_160:
    mov	x11, xzr
    mov	x28, xzr
.LBB3_161:                              // %bb.find_operation
    mov	x9, x19
    mov	x0, x23
    b	.LBB3_101
.Lfunc_end3:
    .size	asmx_vector_expand, .Lfunc_end3-asmx_vector_expand
    .cfi_endproc
                                        // -- End function
    .type	vector_shapes,@object           // @vector_shapes
    .section	.rodata,"a",@progbits
    .globl	vector_shapes
vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_shapes, 228

    .type	vector_operations,@object       // @vector_operations
    .globl	vector_operations
vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_operations, 672

    .type	vector_extended,@object         // @vector_extended
    .globl	vector_extended
vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_extended, 528

    .type	vector_arithmetic,@object       // @vector_arithmetic
    .globl	vector_arithmetic
vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_arithmetic, 432

    .type	vector_pointer,@object          // @vector_pointer
    .globl	vector_pointer
vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"
    .size	vector_pointer, 28

    .type	vector_load,@object             // @vector_load
    .globl	vector_load
vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"
    .size	vector_load, 43

    .type	vector_store,@object            // @vector_store
    .globl	vector_store
vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"
    .size	vector_store, 44

    .type	vector_clear_high,@object       // @vector_clear_high
    .globl	vector_clear_high
vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"
    .size	vector_clear_high, 26

    .type	vector_native_token,@object     // @vector_native_token
    .globl	vector_native_token
vector_native_token:
    .asciz	"#a.#s"
    .size	vector_native_token, 6

    .type	vector_native_comma,@object     // @vector_native_comma
    .globl	vector_native_comma
vector_native_comma:
    .asciz	","
    .size	vector_native_comma, 2

    .type	vector_init,@object             // @vector_init
    .globl	vector_init
vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"
    .size	vector_init, 26

    .type	vector_left,@object             // @vector_left
    .globl	vector_left
vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"
    .size	vector_left, 73

    .type	vector_right,@object            // @vector_right
    .globl	vector_right
vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"
    .size	vector_right, 73

    .type	vector_binary,@object           // @vector_binary
    .globl	vector_binary
vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"
    .size	vector_binary, 42

    .type	vector_broadcast,@object        // @vector_broadcast
    .globl	vector_broadcast
vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"
    .size	vector_broadcast, 25

    .type	vector_pack,@object             // @vector_pack
    .globl	vector_pack
vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"
    .size	vector_pack, 124

    .type	vector_result,@object           // @vector_result
    .globl	vector_result
vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"
    .size	vector_result, 39

    .type	vector_extract,@object          // @vector_extract
    .globl	vector_extract
vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"
    .size	vector_extract, 33

    .type	vector_extract_mask,@object     // @vector_extract_mask
    .globl	vector_extract_mask
vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"
    .size	vector_extract_mask, 20

    .type	vector_insert_copy,@object      // @vector_insert_copy
    .globl	vector_insert_copy
vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"
    .size	vector_insert_copy, 39

    .type	vector_insert_clear,@object     // @vector_insert_clear
    .globl	vector_insert_clear
vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"
    .size	vector_insert_clear, 42

    .type	vector_insert_value,@object     // @vector_insert_value
    .globl	vector_insert_value
vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"
    .size	vector_insert_value, 115

    .type	vector_shuffle_value,@object    // @vector_shuffle_value
    .globl	vector_shuffle_value
vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"
    .size	vector_shuffle_value, 32

    .type	vector_unary,@object            // @vector_unary
    .globl	vector_unary
vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"
    .size	vector_unary, 31

    .type	vector_shift,@object            // @vector_shift
    .globl	vector_shift
vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"
    .size	vector_shift, 35

    .type	vector_zero_lane,@object        // @vector_zero_lane
    .globl	vector_zero_lane
vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"
    .size	vector_zero_lane, 24

    .type	vector_fma_lane,@object         // @vector_fma_lane
    .globl	vector_fma_lane
vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"
    .size	vector_fma_lane, 53

    .type	vector_third,@object            // @vector_third
    .globl	vector_third
vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"
    .size	vector_third, 73

    .type	vector_invert_right,@object     // @vector_invert_right
    .globl	vector_invert_right
vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"
    .size	vector_invert_right, 34

    .type	vector_extend_left,@object      // @vector_extend_left
    .globl	vector_extend_left
vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"
    .size	vector_extend_left, 68

    .type	vector_extend_right,@object     // @vector_extend_right
    .globl	vector_extend_right
vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"
    .size	vector_extend_right, 68

    .type	vector_mask_lane,@object        // @vector_mask_lane
    .globl	vector_mask_lane
vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"
    .size	vector_mask_lane, 37

    .type	vector_uadd_sat,@object         // @vector_uadd_sat
    .globl	vector_uadd_sat
vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"
    .size	vector_uadd_sat, 182

    .type	vector_usub_sat,@object         // @vector_usub_sat
    .globl	vector_usub_sat
vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"
    .size	vector_usub_sat, 95

    .type	vector_sadd_delta,@object       // @vector_sadd_delta
    .globl	vector_sadd_delta
vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"
    .size	vector_sadd_delta, 85

    .type	vector_ssub_delta,@object       // @vector_ssub_delta
    .globl	vector_ssub_delta
vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"
    .size	vector_ssub_delta, 83

    .type	vector_signed_sat,@object       // @vector_signed_sat
    .globl	vector_signed_sat
vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"
    .size	vector_signed_sat, 223

    .section	".note.GNU-stack","",@progbits
