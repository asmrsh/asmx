    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_vector_table;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_vector_table               // -- Begin function asmx_vector_table
    .p2align	2
asmx_vector_table:                      // @asmx_vector_table
.seh_proc asmx_vector_table
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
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
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_vector_short;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_vector_short               // -- Begin function asmx_vector_short
    .p2align	2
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
                                        // -- End function
    .def	asmx_expand_native_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_expand_native_vector:              // @asmx_expand_native_vector
.seh_proc asmx_expand_native_vector
// %bb.0:                               // %entry
    sub	sp, sp, #128
    .seh_stackalloc	128
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x30, [sp, #112]            // 16-byte Folded Spill
    .seh_save_lrpair	x25, 112
    .seh_endprologue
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
    mov	x20, x0
    str	q3, [sp, #16]                   // 16-byte Spill
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x25, x1, #144
    add	x0, x19, #144
    mov	x2, x19
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x21, x7
    mov	x22, x6
    uzp1	v0.4s, v0.4s, v3.4s
    mov	x23, x5
    mov	x24, x4
    str	q4, [sp]                        // 16-byte Spill
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x1]
    adrp	x1, vector_native_token
    add	x1, x1, :lo12:vector_native_token
    bl	asmx_render
    adrp	x8, vector_native_comma
    add	x8, x8, :lo12:vector_native_comma
    dup	v2.2d, x25
    dup	v1.2d, x8
    ldp	q26, q25, [sp]                  // 32-byte Folded Reload
    dup	v3.2d, x24
    ldp	q24, q23, [sp, #32]             // 32-byte Folded Reload
    dup	v4.2d, x23
    dup	v22.2d, x22
    mov	x2, x19
    ushl	v0.2d, v1.2d, v26.2d
    ushl	v7.2d, v2.2d, v25.2d
    ushl	v1.2d, v1.2d, v25.2d
    ushl	v5.2d, v2.2d, v23.2d
    ushl	v6.2d, v2.2d, v24.2d
    ushl	v2.2d, v2.2d, v26.2d
    ushl	v16.2d, v3.2d, v23.2d
    ushl	v17.2d, v3.2d, v24.2d
    ushl	v18.2d, v3.2d, v25.2d
    xtn	v0.2s, v0.2d
    ushl	v3.2d, v3.2d, v26.2d
    cmp	x21, #0
    ushl	v19.2d, v4.2d, v23.2d
    ushl	v20.2d, v4.2d, v24.2d
    mov	x0, x20
    xtn	v1.2s, v1.2d
    uzp1	v2.4s, v2.4s, v7.4s
    mov	x1, x19
    uzp1	v5.4s, v6.4s, v5.4s
    uzp1	v3.4s, v3.4s, v18.4s
    uzp1	v6.4s, v17.4s, v16.4s
    mov	w9, v0.s[1]
    ushl	v21.2d, v4.2d, v25.2d
    ushl	v4.2d, v4.2d, v26.2d
    uzp1	v7.4s, v20.4s, v19.4s
    ushl	v16.2d, v22.2d, v23.2d
    ushl	v17.2d, v22.2d, v24.2d
    ushl	v18.2d, v22.2d, v25.2d
    ushl	v19.2d, v22.2d, v26.2d
    uzp1	v4.4s, v4.4s, v21.4s
    uzp1	v2.8h, v5.8h, v2.8h
    uzp1	v3.8h, v6.8h, v3.8h
    mov	v0.b[1], w9
    mov	w9, v1.s[1]
    uzp1	v6.4s, v17.4s, v16.4s
    uzp1	v5.4s, v19.4s, v18.4s
    uzp1	v4.8h, v7.8h, v4.8h
    xtn	v2.8b, v2.8h
    fmov	d7, x8
    mov	w8, #4                          // =0x4
    mov	v0.b[2], v1.b[0]
    xtn	v3.8b, v3.8h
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
    .seh_startepilogue
    ldp	x25, x30, [sp, #112]            // 16-byte Folded Reload
    .seh_save_lrpair	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #128
    .seh_stackalloc	128
    .seh_endepilogue
    b	asmx_vector_expand
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_vector_expand;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_vector_expand:                     // @asmx_vector_expand
.seh_proc asmx_vector_expand
// %bb.0:                               // %entry
    sub	sp, sp, #352
    .seh_stackalloc	352
    stp	x19, x20, [sp, #192]            // 16-byte Folded Spill
    .seh_save_regp	x19, 192
    stp	x21, x22, [sp, #208]            // 16-byte Folded Spill
    .seh_save_regp	x21, 208
    stp	x23, x24, [sp, #224]            // 16-byte Folded Spill
    .seh_save_regp	x23, 224
    stp	x25, x26, [sp, #240]            // 16-byte Folded Spill
    .seh_save_regp	x25, 240
    stp	x27, x28, [sp, #256]            // 16-byte Folded Spill
    .seh_save_regp	x27, 256
    str	x30, [sp, #272]                 // 8-byte Spill
    .seh_save_reg	x30, 272
    stp	d8, d9, [sp, #280]              // 16-byte Folded Spill
    .seh_save_fregp	d8, 280
    stp	d10, d11, [sp, #296]            // 16-byte Folded Spill
    .seh_save_fregp	d10, 296
    stp	d12, d13, [sp, #312]            // 16-byte Folded Spill
    .seh_save_fregp	d12, 312
    stp	d14, d15, [sp, #328]            // 16-byte Folded Spill
    .seh_save_fregp	d14, 328
    .seh_endprologue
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
    mov	x0, x8
    .seh_startepilogue
    ldp	d14, d15, [sp, #328]            // 16-byte Folded Reload
    .seh_save_fregp	d14, 328
    ldp	d12, d13, [sp, #312]            // 16-byte Folded Reload
    .seh_save_fregp	d12, 312
    ldp	d10, d11, [sp, #296]            // 16-byte Folded Reload
    .seh_save_fregp	d10, 296
    ldp	d8, d9, [sp, #280]              // 16-byte Folded Reload
    .seh_save_fregp	d8, 280
    ldr	x30, [sp, #272]                 // 8-byte Reload
    .seh_save_reg	x30, 272
    ldp	x27, x28, [sp, #256]            // 16-byte Folded Reload
    .seh_save_regp	x27, 256
    ldp	x25, x26, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x25, 240
    ldp	x23, x24, [sp, #224]            // 16-byte Folded Reload
    .seh_save_regp	x23, 224
    ldp	x21, x22, [sp, #208]            // 16-byte Folded Reload
    .seh_save_regp	x21, 208
    ldp	x19, x20, [sp, #192]            // 16-byte Folded Reload
    .seh_save_regp	x19, 192
    add	sp, sp, #352
    .seh_stackalloc	352
    .seh_endepilogue
    ret
.LBB3_4:                                // %next.117.preheader
    ldr	x20, [x2, #8]
    add	x22, x21, #1
    mov	w25, #2                         // =0x2
    str	x1, [sp, #344]                  // 8-byte Spill
    mov	x23, x0
    mov	x27, x2
    mov	x19, x3
.LBB3_5:                                // %next.117
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w28, [x22]
    cbz	w28, .LBB3_10
// %bb.6:                               // %next.113
                                        //   in Loop: Header=BB3_5 Depth=1
    mov	x8, x22
    cmp	w28, #46
    add	x22, x22, #1
    b.ne	.LBB3_5
// %bb.7:                               // %bb.get_shape
    adrp	x24, vector_shapes+8
    add	x24, x24, :lo12:vector_shapes+8
    strb	wzr, [x8]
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
    mov	x26, xzr
    mov	x22, xzr
    str	xzr, [sp, #160]                 // 8-byte Spill
    str	xzr, [sp, #176]                 // 8-byte Spill
.LBB3_11:                               // %bb.get_operation
    adrp	x24, vector_operations
    add	x24, x24, :lo12:vector_operations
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
    adrp	x24, vector_extended
    add	x24, x24, :lo12:vector_extended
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
    str	x9, [sp, #160]                  // 8-byte Spill
    ldrb	w9, [x24, #2]
    lsr	x25, x8, #6
    cmp	w9, #102
    cset	w26, eq
    mov	x22, x25
    b	.LBB3_11
.LBB3_20:                               // %asmx_vector_table.exit486
    cbnz	x24, .LBB3_25
.LBB3_21:                               // %next.6.i487.preheader
    adrp	x24, vector_arithmetic
    add	x24, x24, :lo12:vector_arithmetic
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
    str	x22, [sp, #144]                 // 8-byte Spill
    ldrb	w22, [x24, #44]
    cmp	w22, #108
    b.eq	.LBB3_27
// %bb.26:                              // %bb.classify
    cmp	w22, #115
    b.ne	.LBB3_34
.LBB3_27:                               // %bb.memory
    cmp	x19, #6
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
    cmp	w22, #108
    ldr	x8, [x27, #24]
    csel	x21, x20, x9, eq
    csel	x19, x9, x8, eq
    csel	x20, x8, x20, eq
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.31:                              // %bb.next.i554.preheader
    ldr	x2, [sp, #344]                  // 8-byte Reload
    mov	x9, xzr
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
    cbz	w28, .LBB3_2
// %bb.35:                              // %next.184
    mov	x0, x20
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.36:                              // %bb.next.i.preheader
    ldr	x9, [sp, #344]                  // 8-byte Reload
    mov	x12, xzr
    mov	x0, x23
    mov	x11, x27
    mov	x10, x19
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
    ldr	x25, [x11, #24]
    mov	x11, xzr
.LBB3_41:                               // %bb.next.i499
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x25, x11]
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
    cbz	w8, .LBB3_97
// %bb.45:                              // %next.25.i571
                                        //   in Loop: Header=BB3_44 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    cmp	x9, #97
    b.ne	.LBB3_44
    b	.LBB3_3
.LBB3_46:                               // %next.209
    cmp	w22, #112
    b.ne	.LBB3_100
// %bb.47:                              // %bb.splat
    mov	x11, xzr
    mov	x13, xzr
    mov	x12, xzr
    mov	x19, xzr
    mov	x21, xzr
    cmp	x10, #4
    mov	x8, xzr
    b.ne	.LBB3_3
.LBB3_48:                               // %bb.initialize
    str	x11, [sp, #24]                  // 8-byte Spill
    ldr	x11, [sp, #176]                 // 8-byte Reload
    mov	x8, #-1                         // =0xffffffffffffffff
    str	x13, [sp, #96]                  // 8-byte Spill
    lsl	x10, x8, x11
    cmp	x11, #64
    str	x12, [sp, #128]                 // 8-byte Spill
    str	x21, [sp, #112]                 // 8-byte Spill
    csinv	x24, x8, x10, eq
    ldr	x8, [sp, #144]                  // 8-byte Reload
    cbz	x8, .LBB3_51
// %bb.49:                              // %next.566.lr.ph
    ldr	x21, [sp, #144]                 // 8-byte Reload
    mov	x28, xzr
    adrp	x23, vector_init
    add	x23, x23, :lo12:vector_init
.LBB3_50:                               // %next.566
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    lsr	x8, x28, #8
    ldr	x2, [sp, #344]                  // 8-byte Reload
    mov	x1, x23
    mov	x3, xzr
    mov	v0.b[0], w28
    mov	v0.b[1], w8
    str	d0, [x9]
    bl	asmx_render
    ldr	x9, [sp, #344]                  // 8-byte Reload
    add	x28, x28, #1
    cmp	x21, x28
    b.ne	.LBB3_50
.LBB3_51:                               // %bb.lane_loop.preheader
    ldr	x11, [sp, #160]                 // 8-byte Reload
    cbz	x11, .LBB3_148
// %bb.52:                              // %next.585.lr.ph
    adrp	x8, .LCPI3_0
    dup	v0.2d, x25
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q27, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q28, [x9, :lo12:.LCPI3_1]
    ldr	q29, [x10, :lo12:.LCPI3_2]
    ldr	q30, [x8, :lo12:.LCPI3_3]
    ldr	x9, [sp, #176]                  // 8-byte Reload
    mov	w8, #64                         // =0x40
    ushl	v1.2d, v0.2d, v27.2d
    ushl	v2.2d, v0.2d, v28.2d
    ushl	v3.2d, v0.2d, v29.2d
    ushl	v0.2d, v0.2d, v30.2d
    dup	v4.2d, x24
    sub	x8, x8, x9
    dup	v6.2d, x19
    dup	v5.2d, x8
    ldr	x8, [sp, #96]                   // 8-byte Reload
    ldr	x10, [sp, #112]                 // 8-byte Reload
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v3.4s, v2.4s, v1.4s
    mov	x19, x9
    ushl	v2.2d, v4.2d, v27.2d
    ushl	v7.2d, v4.2d, v28.2d
    ushl	v1.2d, v4.2d, v29.2d
    ushl	v4.2d, v4.2d, v30.2d
    ushl	v17.2d, v5.2d, v27.2d
    ushl	v18.2d, v5.2d, v28.2d
    ushl	v16.2d, v6.2d, v29.2d
    ushl	v19.2d, v5.2d, v29.2d
    ushl	v5.2d, v5.2d, v30.2d
    uzp1	v2.4s, v7.4s, v2.4s
    ushl	v7.2d, v6.2d, v30.2d
    dup	v20.2d, x8
    uzp1	v1.4s, v4.4s, v1.4s
    uzp1	v4.4s, v18.4s, v17.4s
    dup	v18.2d, x10
    ldr	x10, [sp, #128]                 // 8-byte Reload
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v3.4s, v5.4s, v19.4s
    ushl	v17.2d, v6.2d, v27.2d
    ushl	v6.2d, v6.2d, v28.2d
    uzp1	v5.4s, v7.4s, v16.4s
    dup	v16.2d, x10
    ushl	v7.2d, v20.2d, v27.2d
    sub	w8, w19, #1
    ushl	v19.2d, v20.2d, v28.2d
    ushl	v21.2d, v20.2d, v29.2d
    mov	w9, #1                          // =0x1
    ushl	v20.2d, v20.2d, v30.2d
    uzp1	v6.4s, v6.4s, v17.4s
    lsl	x8, x9, x8
    ushl	v25.2d, v16.2d, v29.2d
    ushl	v26.2d, v16.2d, v30.2d
    cmp	w22, #113
    ushl	v17.2d, v16.2d, v27.2d
    ushl	v16.2d, v16.2d, v28.2d
    sub	x9, x8, #1
    uzp1	v20.4s, v20.4s, v21.4s
    uzp1	v7.4s, v19.4s, v7.4s
    ccmp	x26, #0, #0, eq
    ushl	v22.2d, v18.2d, v27.2d
    ushl	v23.2d, v18.2d, v28.2d
    adrp	x10, vector_pack
    add	x10, x10, :lo12:vector_pack
    ushl	v24.2d, v18.2d, v29.2d
    ushl	v18.2d, v18.2d, v30.2d
    uzp1	v16.4s, v16.4s, v17.4s
    dup	v17.2d, x8
    lsr	w8, w9, #8
    uzp1	v19.4s, v23.4s, v22.4s
    uzp1	v21.4s, v26.4s, v25.4s
    mov	x23, xzr
    uzp1	v18.4s, v18.4s, v24.4s
    uzp1	v5.8h, v6.8h, v5.8h
    add	x26, x27, #56
    uzp1	v6.8h, v7.8h, v20.8h
    fmov	s20, w9
    mov	x27, x10
    uzp1	v1.8h, v2.8h, v1.8h
    uzp1	v2.8h, v4.8h, v3.8h
    mov	x24, x11
    ushl	v3.2d, v17.2d, v29.2d
    ushl	v4.2d, v17.2d, v30.2d
    stp	q29, q28, [sp, #48]             // 32-byte Folded Spill
    dup	v7.2d, x9
    mov	v20.s[1], w8
    cset	w8, ne
    uzp1	v18.8h, v19.8h, v18.8h
    uzp1	v16.8h, v16.8h, v21.8h
    str	w8, [sp, #20]                   // 4-byte Spill
    ushl	v19.2d, v17.2d, v27.2d
    ushl	v17.2d, v17.2d, v28.2d
    lsl	x8, x11, #1
    uzp1	v3.4s, v4.4s, v3.4s
    ushl	v4.2d, v7.2d, v30.2d
    str	q30, [sp, #32]                  // 16-byte Spill
    ushl	v21.2d, v7.2d, v29.2d
    ushl	v7.2d, v7.2d, v27.2d
    str	q27, [sp, #80]                  // 16-byte Spill
    uzp1	v17.4s, v17.4s, v19.4s
    xtn	v8.8b, v0.8h
    str	x8, [sp, #96]                   // 8-byte Spill
    xtn	v9.8b, v1.8h
    xtn	v10.8b, v2.8h
    str	x11, [sp, #160]                 // 8-byte Spill
    uzp1	v4.4s, v4.4s, v21.4s
    xtn2	v20.4s, v7.2d
    xtn	v11.8b, v5.8h
    xtn	v12.8b, v6.8h
    xtn	v13.8b, v18.8h
    xtn	v14.8b, v16.8h
    uzp1	v0.8h, v17.8h, v3.8h
    uzp1	v1.8h, v20.8h, v4.8h
    xtn	v0.8b, v0.8h
    xtn	v15.8b, v1.8h
    str	d0, [sp, #8]                    // 8-byte Spill
    b	.LBB3_56
.LBB3_53:                               // %bb.make_splat
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    and	x21, x23, #0x3f
    mov	x28, x8
    adrp	x1, vector_broadcast
    add	x1, x1, :lo12:vector_broadcast
    str	d8, [x2]
.LBB3_54:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x3, xzr
    bl	asmx_render
.LBB3_55:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    movi	v0.2d, #0000000000000000
    ldr	x8, [sp, #128]                  // 8-byte Reload
    movi	v1.2d, #0000000000000000
    ldr	x2, [sp, #344]                  // 8-byte Reload
    mov	x1, x27
    mov	x3, xzr
    mov	v0.b[0], w8
    mov	v1.b[0], w21
    mov	v0.b[1], w28
    stp	d9, d1, [x2]
    str	d0, [x2, #16]
    bl	asmx_render
    subs	x24, x24, #1
    add	x26, x26, #16
    add	x23, x23, x19
    b.eq	.LBB3_148
.LBB3_56:                               // %next.585
                                        // =>This Inner Loop Header: Depth=1
    lsr	x9, x23, #6
    lsr	x8, x23, #14
    cmp	w22, #112
    and	x10, x23, #0x3f
    str	x9, [sp, #128]                  // 8-byte Spill
    b.eq	.LBB3_53
// %bb.57:                              // %next.596
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    cmp	w22, #104
    b.ne	.LBB3_63
// %bb.58:                              // %bb.shuffle_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x28, x8
    ldur	x8, [x26, #-8]
    and	x21, x23, #0x3f
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.59:                              // %next.888
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x19, x0
    ldr	x0, [x26]
    mov	x1, x2
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.60:                              // %next.900
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #344]                 // 8-byte Reload
    ldr	x9, [sp, #96]                   // 8-byte Reload
    ldr	x10, [sp, #160]                 // 8-byte Reload
    ldr	x8, [x27]
    cmp	x8, x9
    b.hs	.LBB3_2
// %bb.61:                              // %next.909
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x9, [sp, #112]                  // 8-byte Reload
    cmp	x8, x10
    mov	x0, x19
    ldp	q2, q1, [sp, #64]               // 32-byte Folded Reload
    ldr	x19, [sp, #176]                 // 8-byte Reload
    csel	x9, x25, x9, lo
    ldp	q4, q3, [sp, #32]               // 32-byte Folded Reload
    dup	v0.2d, x9
    csel	x9, xzr, x10, lo
    adrp	x1, vector_left
    add	x1, x1, :lo12:vector_left
    sub	x8, x8, x9
    mov	x2, x27
    mul	x8, x8, x19
    mov	x3, xzr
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
    stp	d0, d2, [x27]
    stp	d1, d9, [x27, #16]
    bl	asmx_render
    adrp	x1, vector_shuffle_value
    add	x1, x1, :lo12:vector_shuffle_value
    mov	x2, x27
    mov	x3, xzr
    bl	asmx_render
.LBB3_62:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x27, vector_pack
    add	x27, x27, :lo12:vector_pack
    b	.LBB3_55
.LBB3_63:                               // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    adrp	x1, vector_left
    add	x1, x1, :lo12:vector_left
    mov	x3, xzr
    mov	x28, x8
    and	x21, x23, #0x3f
    mov	v0.b[0], w9
    mov	v1.b[0], w10
    mov	v0.b[1], w8
    stp	d1, d9, [x2, #16]
    stp	d8, d0, [x2]
    bl	asmx_render
    cmp	w22, #81
    b.gt	.LBB3_66
// %bb.64:                              // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #65
    b.eq	.LBB3_73
// %bb.65:                              // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    cmp	w22, #76
    b.eq	.LBB3_69
    b	.LBB3_71
.LBB3_66:                               // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    cmp	w22, #82
    b.eq	.LBB3_69
// %bb.67:                              // %next.600
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #117
    b.ne	.LBB3_71
// %bb.68:                              // %bb.unary_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    str	d11, [x2]
    adrp	x1, vector_unary
    add	x1, x1, :lo12:vector_unary
    b	.LBB3_54
.LBB3_69:                               // %next.783
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x8, [sp, #24]                   // 8-byte Reload
    cbz	x8, .LBB3_74
// %bb.70:                              // %bb.zero_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, vector_zero_lane
    add	x1, x1, :lo12:vector_zero_lane
    b	.LBB3_54
.LBB3_71:                               // %next.639
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, vector_right
    add	x1, x1, :lo12:vector_right
    mov	x3, xzr
    str	d13, [x2]
    bl	asmx_render
    cmp	w22, #110
    b.ne	.LBB3_75
// %bb.72:                              // %next.697.thread
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #344]                 // 8-byte Reload
    adrp	x1, vector_invert_right
    add	x1, x1, :lo12:vector_invert_right
    mov	x3, xzr
    mov	x2, x27
    bl	asmx_render
    str	d11, [x27]
    adrp	x1, vector_binary
    add	x1, x1, :lo12:vector_binary
    mov	x2, x27
    adrp	x27, vector_pack
    add	x27, x27, :lo12:vector_pack
    b	.LBB3_54
.LBB3_73:                               // %bb.arithmetic_shift
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #344]                 // 8-byte Reload
    adrp	x1, vector_extend_left
    add	x1, x1, :lo12:vector_extend_left
    mov	x3, xzr
    mov	x2, x27
    str	d10, [x27]
    bl	asmx_render
    mov	x2, x27
    adrp	x27, vector_pack
    add	x27, x27, :lo12:vector_pack
.LBB3_74:                               // %bb.bounded_shift
                                        //   in Loop: Header=BB3_56 Depth=1
    stp	d11, d12, [x2]
    adrp	x1, vector_shift
    add	x1, x1, :lo12:vector_shift
    b	.LBB3_54
.LBB3_75:                               // %next.655
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	w8, [sp, #20]                   // 4-byte Reload
    tbz	w8, #0, .LBB3_78
// %bb.76:                              // %bb.binary_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #102
    b.ne	.LBB3_81
// %bb.77:                              // %bb.fused_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #344]                 // 8-byte Reload
    adrp	x1, vector_third
    add	x1, x1, :lo12:vector_third
    mov	x3, xzr
    mov	x2, x27
    str	d14, [x27]
    bl	asmx_render
    adrp	x1, vector_fma_lane
    add	x1, x1, :lo12:vector_fma_lane
    str	d11, [x27]
    b	.LBB3_93
.LBB3_78:                               // %next.697.thread690
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #344]                 // 8-byte Reload
    adrp	x1, vector_extend_left
    add	x1, x1, :lo12:vector_extend_left
    mov	x3, xzr
    mov	x2, x27
    str	d10, [x27]
    bl	asmx_render
    adrp	x1, vector_extend_right
    add	x1, x1, :lo12:vector_extend_right
    mov	x2, x27
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, vector_binary
    add	x1, x1, :lo12:vector_binary
    mov	x2, x27
    mov	x3, xzr
    str	d11, [x27]
    bl	asmx_render
.LBB3_79:                               // %bb.compare_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x27, vector_pack
    add	x27, x27, :lo12:vector_pack
.LBB3_80:                               // %bb.compare_lane
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    adrp	x1, vector_mask_lane
    add	x1, x1, :lo12:vector_mask_lane
    b	.LBB3_54
.LBB3_81:                               // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    adrp	x1, vector_binary
    add	x1, x1, :lo12:vector_binary
    mov	x3, xzr
    str	d11, [x2]
    bl	asmx_render
    cmp	w22, #88
    b.gt	.LBB3_86
// %bb.82:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #83
    b.eq	.LBB3_89
// %bb.83:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #85
    b.eq	.LBB3_91
// %bb.84:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #88
    b.ne	.LBB3_95
// %bb.85:                              // %bb.saturate_uadd
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    adrp	x1, vector_uadd_sat
    add	x1, x1, :lo12:vector_uadd_sat
    str	d9, [x2]
    b	.LBB3_94
.LBB3_86:                               // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #89
    b.eq	.LBB3_90
// %bb.87:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #99
    b.eq	.LBB3_96
// %bb.88:                              // %next.697
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x19, [sp, #176]                 // 8-byte Reload
    cmp	w22, #113
    adrp	x27, vector_pack
    add	x27, x27, :lo12:vector_pack
    b.eq	.LBB3_80
    b	.LBB3_55
.LBB3_89:                               // %bb.saturate_ssub
                                        //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, vector_ssub_delta
    add	x1, x1, :lo12:vector_ssub_delta
    b	.LBB3_92
.LBB3_90:                               // %bb.saturate_usub
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #344]                  // 8-byte Reload
    adrp	x1, vector_usub_sat
    add	x1, x1, :lo12:vector_usub_sat
    b	.LBB3_94
.LBB3_91:                               //   in Loop: Header=BB3_56 Depth=1
    adrp	x1, vector_sadd_delta
    add	x1, x1, :lo12:vector_sadd_delta
.LBB3_92:                               // %bb.saturate_signed
                                        //   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #344]                 // 8-byte Reload
    mov	x3, xzr
    mov	x2, x27
    bl	asmx_render
    ldr	d0, [sp, #8]                    // 8-byte Reload
    adrp	x1, vector_signed_sat
    add	x1, x1, :lo12:vector_signed_sat
    stp	d0, d15, [x27]
.LBB3_93:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x2, x27
.LBB3_94:                               // %bb.pack
                                        //   in Loop: Header=BB3_56 Depth=1
    mov	x3, xzr
    bl	asmx_render
.LBB3_95:                               //   in Loop: Header=BB3_56 Depth=1
    ldr	x19, [sp, #176]                 // 8-byte Reload
    b	.LBB3_62
.LBB3_96:                               //   in Loop: Header=BB3_56 Depth=1
    ldr	x19, [sp, #176]                 // 8-byte Reload
    b	.LBB3_79
.LBB3_97:                               // %bb.next.i576.preheader
    mov	x9, xzr
.LBB3_98:                               // %bb.next.i576
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x19, x9]
    cbz	w8, .LBB3_104
// %bb.99:                              // %next.25.i582
                                        //   in Loop: Header=BB3_98 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    cmp	x9, #97
    b.ne	.LBB3_98
    b	.LBB3_3
.LBB3_100:                              // %next.213
    mov	x0, x25
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.101:                             // %next.218
    ldr	x9, [sp, #344]                  // 8-byte Reload
    cmp	w22, #117
    b.ne	.LBB3_107
// %bb.102:                             // %bb.unary_shape
    mov	x0, x23
    mov	x11, xzr
    mov	x13, xzr
    mov	x12, xzr
    mov	x21, xzr
    cmp	x19, #4
    mov	x8, xzr
    b.ne	.LBB3_3
.LBB3_103:                              // %bb.find_operation
    ldr	x8, [sp, #176]                  // 8-byte Reload
    mov	w10, #20                        // =0x14
    cmp	x8, #32
    mov	w8, #32                         // =0x20
    csel	x8, x10, x8, eq
    cmp	x26, #0
    mov	w10, #12                        // =0xc
    csel	x8, x10, x8, eq
    add	x19, x24, x8
    ldrb	w8, [x19]
    cbnz	w8, .LBB3_48
    b	.LBB3_2
.LBB3_104:                              // %next.1067
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    dup	v0.2d, x20
    ldr	q5, [x8, :lo12:.LCPI3_0]
    ldr	q6, [x9, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_2
    dup	v1.2d, x19
    adrp	x9, .LCPI3_3
    ldr	q7, [x8, :lo12:.LCPI3_2]
    ldr	q16, [x9, :lo12:.LCPI3_3]
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    stp	q6, q5, [sp, #160]              // 32-byte Folded Spill
    adrp	x1, vector_pointer
    add	x1, x1, :lo12:vector_pointer
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    stp	q16, q7, [sp, #128]             // 32-byte Folded Spill
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    mov	x0, x23
    uzp1	v0.4s, v0.4s, v4.4s
    mov	x3, xzr
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x2]
    bl	asmx_render
    adrp	x8, vector_store
    add	x8, x8, :lo12:vector_store
    cmp	w22, #108
    adrp	x9, vector_load
    add	x9, x9, :lo12:vector_load
    csel	x20, x9, x8, eq
    cbz	x25, .LBB3_156
// %bb.105:                             // %next.1095.lr.ph
    dup	v0.2d, x21
    ldp	q2, q1, [sp, #160]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #128]              // 32-byte Folded Reload
    mov	x19, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
.LBB3_106:                              // %next.1095
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    lsl	w8, w19, #3
    lsr	x9, x19, #5
    ldr	x2, [sp, #344]                  // 8-byte Reload
    mov	x1, x20
    mov	x3, xzr
    mov	v0.b[0], w19
    mov	v1.b[0], w8
    lsr	x8, x19, #8
    mov	v0.b[1], w8
    mov	v1.b[1], w9
    stp	d8, d0, [x2]
    str	d1, [x2, #16]
    bl	asmx_render
    add	x19, x19, #1
    cmp	x25, x19
    b.ne	.LBB3_106
    b	.LBB3_152
.LBB3_107:                              // %next.222
    cmp	x19, #6
    b.lo	.LBB3_2
// %bb.108:                             // %next.226
    ldr	x9, [x27, #32]
    mov	x8, x27
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_2
// %bb.109:                             // %next.234
    ldr	x21, [x8, #40]
    cmp	w22, #103
    b.gt	.LBB3_118
// %bb.110:                             // %next.234
    cmp	w22, #101
    b.eq	.LBB3_131
// %bb.111:                             // %next.234
    cmp	w22, #102
    b.ne	.LBB3_124
// %bb.112:                             // %bb.fma_shape
    cmp	x19, #8
    b.ne	.LBB3_2
// %bb.113:                             // %next.278
    ldr	x8, [x27, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.114:                             // %next.286
    ldr	x0, [x27, #56]
    mov	x19, x0
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.115:                             // %bb.next.i510.preheader
    mov	x9, xzr
    mov	x10, x19
.LBB3_116:                              // %bb.next.i510
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x10, x9]
    cbz	w8, .LBB3_157
// %bb.117:                             // %next.25.i516
                                        //   in Loop: Header=BB3_116 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    mov	x10, x19
    cmp	x9, #97
    b.ne	.LBB3_116
    b	.LBB3_3
.LBB3_118:                              // %next.234
    cmp	w22, #104
    b.eq	.LBB3_136
// %bb.119:                             // %next.234
    cmp	w22, #105
    b.ne	.LBB3_124
// %bb.120:                             // %bb.insert
    cmp	x19, #8
    b.ne	.LBB3_2
// %bb.121:                             // %bb.next.i543.preheader
    mov	x10, xzr
    mov	x9, x27
    mov	x11, x21
.LBB3_122:                              // %bb.next.i543
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x11, x10]
    cbz	w8, .LBB3_141
// %bb.123:                             // %next.25.i549
                                        //   in Loop: Header=BB3_122 Depth=1
    add	x10, x10, #1
    mov	x8, xzr
    cmp	x10, #97
    b.ne	.LBB3_122
    b	.LBB3_3
.LBB3_124:                              // %next.252
    cmp	x19, #6
    b.ne	.LBB3_2
// %bb.125:                             // %next.256
    sub	w8, w22, #65
    mov	x19, xzr
    cmp	w8, #17
    b.hi	.LBB3_157
// %bb.126:                             // %next.256
    mov	w9, #2049                       // =0x801
    movk	w9, #2, lsl #16
    lsr	w8, w9, w8
    tbz	w8, #0, .LBB3_157
// %bb.127:                             // %bb.shift_shape
    ldr	x1, [sp, #344]                  // 8-byte Reload
    mov	x0, x21
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.128:                             // %next.315
    ldr	x8, [sp, #344]                  // 8-byte Reload
    ldr	x8, [x8]
    cbz	x8, .LBB3_130
// %bb.129:                             // %next.315
    ldrb	w9, [x21]
    cmp	w9, #45
    b.eq	.LBB3_2
.LBB3_130:                              // %next.328
    ldr	x10, [sp, #176]                 // 8-byte Reload
    mov	x12, xzr
    mov	x0, x23
    sub	x9, x10, #1
    cmp	x8, x10
    csel	x13, x9, x8, hs
    ldr	x9, [sp, #344]                  // 8-byte Reload
    cset	w11, hs
    b	.LBB3_103
.LBB3_131:                              // %bb.extract
    cmp	x19, #6
    b.ne	.LBB3_2
// %bb.132:                             // %next.376
    ldr	x1, [sp, #344]                  // 8-byte Reload
    mov	x0, x21
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.133:                             // %next.383
    ldr	x8, [sp, #344]                  // 8-byte Reload
    ldr	x9, [sp, #160]                  // 8-byte Reload
    ldr	x8, [x8]
    cmp	x8, x9
    b.hs	.LBB3_2
// %bb.134:                             // %next.390
    adrp	x9, .LCPI3_0
    adrp	x10, .LCPI3_1
    dup	v0.2d, x20
    ldr	q6, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_2
    ldr	q1, [x10, :lo12:.LCPI3_1]
    adrp	x10, .LCPI3_3
    dup	v2.2d, x25
    ldr	q7, [x9, :lo12:.LCPI3_2]
    ldr	q16, [x10, :lo12:.LCPI3_3]
    ldr	x19, [sp, #176]                 // 8-byte Reload
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v5.2d, v0.2d, v7.2d
    stp	q7, q6, [sp, #144]              // 32-byte Folded Spill
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v2.2d, v6.2d
    ushl	v1.2d, v2.2d, v1.2d
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v16.2d
    mul	x8, x8, x19
    uzp1	v3.4s, v4.4s, v3.4s
    movi	v4.2d, #0000000000000000
    ldr	x2, [sp, #344]                  // 8-byte Reload
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v1.4s, v1.4s, v6.4s
    adrp	x1, vector_extract
    add	x1, x1, :lo12:vector_extract
    uzp1	v2.4s, v2.4s, v7.4s
    mov	x0, x23
    mov	x3, xzr
    str	q16, [sp, #128]                 // 16-byte Spill
    lsr	x9, x8, #6
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v1.8h, v1.8h, v2.8h
    mov	v4.b[0], w9
    movi	v2.2d, #0000000000000000
    lsr	x9, x8, #14
    and	w8, w8, #0x3f
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    mov	v4.b[1], w9
    mov	v2.b[0], w8
    stp	d0, d1, [x2]
    stp	d4, d2, [x2, #16]
    bl	asmx_render
    cmp	x19, #64
    b.eq	.LBB3_156
// %bb.135:                             // %next.422
    ldr	x9, [sp, #176]                  // 8-byte Reload
    mov	x8, #-1                         // =0xffffffffffffffff
    ldr	q3, [sp, #128]                  // 16-byte Reload
    ldp	q4, q2, [sp, #144]              // 32-byte Folded Reload
    adrp	x1, vector_extract_mask
    add	x1, x1, :lo12:vector_extract_mask
    lsl	x8, x8, x9
    ldr	x2, [sp, #344]                  // 8-byte Reload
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
    str	d0, [x2, #8]
    b	.LBB3_155
.LBB3_136:                              // %bb.shuffle
    ldr	x8, [sp, #160]                  // 8-byte Reload
    lsl	x8, x8, #1
    add	x8, x8, #6
    cmp	x19, x8
    b.ne	.LBB3_2
// %bb.137:                             // %next.362
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.138:                             // %bb.next.i532.preheader
    ldr	x9, [sp, #344]                  // 8-byte Reload
    mov	x10, xzr
    mov	x0, x23
.LBB3_139:                              // %bb.next.i532
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x10]
    cbz	w8, .LBB3_161
// %bb.140:                             // %next.25.i538
                                        //   in Loop: Header=BB3_139 Depth=1
    add	x10, x10, #1
    mov	x8, xzr
    cmp	x10, #97
    b.ne	.LBB3_139
    b	.LBB3_3
.LBB3_141:                              // %next.447
    ldr	x8, [x9, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_2
// %bb.142:                             // %next.455
    ldr	x0, [x27, #56]
    ldr	x1, [sp, #344]                  // 8-byte Reload
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.143:                             // %next.464
    ldr	x8, [sp, #344]                  // 8-byte Reload
    ldr	x28, [x8]
    ldr	x8, [sp, #160]                  // 8-byte Reload
    cmp	x28, x8
    b.hs	.LBB3_2
// %bb.144:                             // %bb.insert_copy.preheader
    ldr	x8, [sp, #144]                  // 8-byte Reload
    adrp	x27, .LCPI3_0
    adrp	x26, .LCPI3_3
    cbz	x8, .LBB3_147
// %bb.145:                             // %next.476.lr.ph
    adrp	x8, .LCPI3_1
    dup	v0.2d, x25
    ldr	q1, [x27, :lo12:.LCPI3_0]
    ldr	q2, [x8, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_2
    ldr	q4, [x26, :lo12:.LCPI3_3]
    ldr	q3, [x8, :lo12:.LCPI3_2]
    mov	x24, xzr
    adrp	x19, vector_insert_copy
    add	x19, x19, :lo12:vector_insert_copy
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
.LBB3_146:                              // %next.476
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    lsr	x8, x24, #8
    ldr	x2, [sp, #344]                  // 8-byte Reload
    mov	x0, x23
    mov	x1, x19
    mov	x3, xzr
    mov	v0.b[0], w24
    mov	v0.b[1], w8
    stp	d8, d0, [x2]
    bl	asmx_render
    ldr	x8, [sp, #144]                  // 8-byte Reload
    add	x24, x24, #1
    mov	x23, x0
    cmp	x8, x24
    b.ne	.LBB3_146
.LBB3_147:                              // %bb.insert_lane
    ldr	x11, [sp, #176]                 // 8-byte Reload
    mov	x9, #-1                         // =0xffffffffffffffff
    dup	v0.2d, x21
    ldr	q4, [x27, :lo12:.LCPI3_0]
    ldr	q17, [x26, :lo12:.LCPI3_3]
    ldr	x25, [sp, #344]                 // 8-byte Reload
    mul	x8, x28, x11
    lsl	x10, x9, x11
    cmp	x11, #64
    adrp	x11, .LCPI3_2
    str	q4, [sp, #176]                  // 16-byte Spill
    ushl	v3.2d, v0.2d, v4.2d
    csinv	x19, x9, x10, eq
    ldr	q16, [x11, :lo12:.LCPI3_2]
    adrp	x1, vector_insert_clear
    add	x1, x1, :lo12:vector_insert_clear
    mov	x0, x23
    mov	x2, x25
    str	q16, [sp, #160]                 // 16-byte Spill
    ushl	v7.2d, v0.2d, v16.2d
    mov	x3, xzr
    lsl	x9, x19, x8
    str	q17, [sp, #128]                 // 16-byte Spill
    and	x24, x8, #0x3f
    mvn	x9, x9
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
    str	q6, [sp, #112]                  // 16-byte Spill
    ushl	v6.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v17.2d
    uzp1	v1.4s, v5.4s, v1.4s
    xtn2	v2.4s, v4.2d
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v3.4s, v6.4s, v3.4s
    mov	v16.b[0], w9
    lsr	x9, x8, #14
    uzp1	v1.8h, v2.8h, v1.8h
    uzp1	v0.8h, v3.8h, v0.8h
    mov	v16.b[1], w9
    xtn	v1.8b, v1.8h
    str	q16, [sp, #96]                  // 16-byte Spill
    xtn	v8.8b, v0.8h
    stp	d16, d1, [x25]
    bl	asmx_render
    dup	v0.2d, x19
    ldp	q3, q1, [sp, #160]              // 32-byte Folded Reload
    ldp	q2, q4, [sp, #112]              // 32-byte Folded Reload
    adrp	x1, vector_insert_value
    add	x1, x1, :lo12:vector_insert_value
    mov	x2, x25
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
    stp	d8, d0, [x25]
    ldr	q0, [sp, #96]                   // 16-byte Reload
    stp	d1, d0, [x25, #16]
    bl	asmx_render
.LBB3_148:                              // %bb.result_start
    ldr	x8, [sp, #144]                  // 8-byte Reload
    cbz	x8, .LBB3_156
// %bb.149:                             // %next.998.lr.ph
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
    ldr	x25, [sp, #144]                 // 8-byte Reload
    mov	x19, xzr
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    adrp	x23, vector_result
    add	x23, x23, :lo12:vector_result
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
.LBB3_150:                              // %next.998
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    lsr	x8, x19, #8
    ldr	x2, [sp, #344]                  // 8-byte Reload
    mov	x1, x23
    mov	x3, xzr
    mov	v0.b[0], w19
    mov	v0.b[1], w8
    stp	d8, d0, [x2]
    bl	asmx_render
    add	x19, x19, #1
    cmp	x25, x19
    b.ne	.LBB3_150
// %bb.151:
    mov	x21, x20
.LBB3_152:
    ldr	x2, [sp, #344]                  // 8-byte Reload
    cmp	w22, #115
    mov	w8, #1                          // =0x1
    b.eq	.LBB3_3
// %bb.153:                             // %bb.clear_high
    cmp	x25, #1
    b.ne	.LBB3_3
// %bb.154:                             // %next.1124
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
    adrp	x1, vector_clear_high
    add	x1, x1, :lo12:vector_clear_high
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x2]
.LBB3_155:                              // %common.ret
    mov	x3, xzr
    bl	asmx_render
.LBB3_156:                              // %common.ret
    mov	w8, #1                          // =0x1
    b	.LBB3_3
.LBB3_157:                              // %bb.right_register
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB3_2
// %bb.158:                             // %bb.next.i521.preheader
    mov	x9, xzr
    mov	x10, x21
.LBB3_159:                              // %bb.next.i521
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x10, x9]
    cbz	w8, .LBB3_162
// %bb.160:                             // %next.25.i527
                                        //   in Loop: Header=BB3_159 Depth=1
    add	x9, x9, #1
    mov	x8, xzr
    mov	x10, x21
    cmp	x9, #97
    b.ne	.LBB3_159
    b	.LBB3_3
.LBB3_161:
    mov	x11, xzr
    mov	x13, xzr
    mov	x12, xzr
    mov	x19, xzr
    b	.LBB3_48
.LBB3_162:
    ldr	x9, [sp, #344]                  // 8-byte Reload
    mov	x11, xzr
    mov	x13, xzr
    mov	x0, x23
    mov	x12, x19
    b	.LBB3_103
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	vector_shapes                   // @vector_shapes
vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_operations               // @vector_operations
vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_extended                 // @vector_extended
vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_arithmetic               // @vector_arithmetic
vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_pointer                  // @vector_pointer
vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"

    .globl	vector_load                     // @vector_load
vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"

    .globl	vector_store                    // @vector_store
vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"

    .globl	vector_clear_high               // @vector_clear_high
vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"

    .globl	vector_native_token             // @vector_native_token
vector_native_token:
    .asciz	"#a.#s"

    .globl	vector_native_comma             // @vector_native_comma
vector_native_comma:
    .asciz	","

    .globl	vector_init                     // @vector_init
vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"

    .globl	vector_left                     // @vector_left
vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"

    .globl	vector_right                    // @vector_right
vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"

    .globl	vector_binary                   // @vector_binary
vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"

    .globl	vector_broadcast                // @vector_broadcast
vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"

    .globl	vector_pack                     // @vector_pack
vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"

    .globl	vector_result                   // @vector_result
vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"

    .globl	vector_extract                  // @vector_extract
vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"

    .globl	vector_extract_mask             // @vector_extract_mask
vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"

    .globl	vector_insert_copy              // @vector_insert_copy
vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"

    .globl	vector_insert_clear             // @vector_insert_clear
vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"

    .globl	vector_insert_value             // @vector_insert_value
vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"

    .globl	vector_shuffle_value            // @vector_shuffle_value
vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"

    .globl	vector_unary                    // @vector_unary
vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"

    .globl	vector_shift                    // @vector_shift
vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"

    .globl	vector_zero_lane                // @vector_zero_lane
vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"

    .globl	vector_fma_lane                 // @vector_fma_lane
vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"

    .globl	vector_third                    // @vector_third
vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"

    .globl	vector_invert_right             // @vector_invert_right
vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"

    .globl	vector_extend_left              // @vector_extend_left
vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"

    .globl	vector_extend_right             // @vector_extend_right
vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"

    .globl	vector_mask_lane                // @vector_mask_lane
vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"

    .globl	vector_uadd_sat                 // @vector_uadd_sat
vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"

    .globl	vector_usub_sat                 // @vector_usub_sat
vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"

    .globl	vector_sadd_delta               // @vector_sadd_delta
vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"

    .globl	vector_ssub_delta               // @vector_ssub_delta
vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"

    .globl	vector_signed_sat               // @vector_signed_sat
vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"

