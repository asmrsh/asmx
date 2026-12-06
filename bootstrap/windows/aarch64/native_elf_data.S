    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_native_data_section;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_native_data_section        // -- Begin function asmx_native_data_section
    .p2align	2
asmx_native_data_section:               // @asmx_native_data_section
.seh_proc asmx_native_data_section
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #46
    b.ne	.LBB0_6
// %bb.1:                               // %next.11.preheader
    adrp	x21, native_data_sections
    add	x21, x21, :lo12:native_data_sections
    mov	x19, x0
    add	x23, x21, #9
    mov	w20, #1                         // =0x1
    b	.LBB0_3
.LBB0_2:                                // %bb.advance
                                        //   in Loop: Header=BB0_3 Depth=1
    mov	x21, x23
    ldrb	w8, [x23], #9
    cbz	w8, .LBB0_6
.LBB0_3:                                // %next.11
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	strlen
    mov	x22, x0
    mov	x0, x19
    mov	x1, x21
    mov	x2, x22
    bl	strncmp
    cbnz	w0, .LBB0_2
// %bb.4:                               // %next.23
                                        //   in Loop: Header=BB0_3 Depth=1
    ldrb	w8, [x19, x22]
    cbz	w8, .LBB0_7
// %bb.5:                               // %next.23
                                        //   in Loop: Header=BB0_3 Depth=1
    cmp	w8, #46
    b.ne	.LBB0_2
    b	.LBB0_7
.LBB0_6:
    mov	x20, xzr
.LBB0_7:                                // %common.ret
    mov	x0, x20
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_native_data_line;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_data_line           // -- Begin function asmx_native_data_line
    .p2align	2
asmx_native_data_line:                  // @asmx_native_data_line
.seh_proc asmx_native_data_line
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x30, [sp, #48]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 48
    .seh_endprologue
    ldr	x20, [x0]
    mov	x21, x0
    mov	x22, x1
    adrp	x1, native_data_section_directive
    add	x1, x1, :lo12:native_data_section_directive
    mov	x19, x2
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB1_3
// %bb.1:                               // %next.52
    cmp	x22, #2
    b.hs	.LBB1_9
.LBB1_2:                                // %bb.invalid
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB1_25
.LBB1_3:                                // %bb.direct_section
    ldrb	w8, [x20]
    cmp	w8, #46
    b.ne	.LBB1_15
// %bb.4:                               // %next.11.i32.preheader
    adrp	x23, native_data_sections
    add	x23, x23, :lo12:native_data_sections
    add	x25, x23, #9
    b	.LBB1_6
.LBB1_5:                                // %bb.advance.i38
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	x23, x25
    ldrb	w8, [x25], #9
    cbz	w8, .LBB1_15
.LBB1_6:                                // %next.11.i32
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	strlen
    mov	x24, x0
    mov	x0, x20
    mov	x1, x23
    mov	x2, x24
    bl	strncmp
    cbnz	w0, .LBB1_5
// %bb.7:                               // %next.23.i43
                                        //   in Loop: Header=BB1_6 Depth=1
    ldrb	w8, [x20, x24]
    cbz	w8, .LBB1_19
// %bb.8:                               // %next.23.i43
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w8, #46
    b.ne	.LBB1_5
    b	.LBB1_19
.LBB1_9:                                // %next.56
    ldr	x20, [x21, #8]
    ldrb	w8, [x20]
    cmp	w8, #46
    b.ne	.LBB1_20
// %bb.10:                              // %next.11.i.preheader
    adrp	x21, native_data_sections
    add	x21, x21, :lo12:native_data_sections
    add	x23, x21, #9
    b	.LBB1_12
.LBB1_11:                               // %bb.advance.i
                                        //   in Loop: Header=BB1_12 Depth=1
    mov	x21, x23
    ldrb	w8, [x23], #9
    cbz	w8, .LBB1_20
.LBB1_12:                               // %next.11.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	strlen
    mov	x22, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x22
    bl	strncmp
    cbnz	w0, .LBB1_11
// %bb.13:                              // %next.23.i
                                        //   in Loop: Header=BB1_12 Depth=1
    ldrb	w8, [x20, x22]
    cbz	w8, .LBB1_19
// %bb.14:                              // %next.23.i
                                        //   in Loop: Header=BB1_12 Depth=1
    cmp	w8, #46
    b.ne	.LBB1_11
    b	.LBB1_19
.LBB1_15:                               // %next.86
    cbz	x19, .LBB1_24
// %bb.16:                              // %next.88
    adrp	x1, native_data_text_section
    add	x1, x1, :lo12:native_data_text_section
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_23
// %bb.17:                              // %next.96
    cmp	x22, #2
    b.ne	.LBB1_26
// %bb.18:                              // %next.100
    ldr	x8, [x21, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB1_26
.LBB1_19:                               // %common.ret.loopexit66
    mov	w0, #1                          // =0x1
    b	.LBB1_25
.LBB1_20:                               // %next.63
    cbz	x19, .LBB1_24
// %bb.21:                              // %next.65
    adrp	x1, native_data_stack
    add	x1, x1, :lo12:native_data_stack
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_23
// %bb.22:                              // %next.73
    adrp	x1, native_data_stack_quoted
    add	x1, x1, :lo12:native_data_stack_quoted
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB1_2
.LBB1_23:
    mov	w0, #2                          // =0x2
    b	.LBB1_25
.LBB1_24:
    mov	x0, xzr
.LBB1_25:                               // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
.LBB1_26:                               // %next.113.preheader
    adrp	x19, native_data_directives
    add	x19, x19, :lo12:native_data_directives
.LBB1_27:                               // %next.113
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x19
    bl	asmx_streq
    cbnz	x0, .LBB1_19
// %bb.28:                              // %next.120
                                        //   in Loop: Header=BB1_27 Depth=1
    mov	x0, x19
    bl	strlen
    add	x19, x19, x0
    ldrb	w8, [x19, #1]!
    cbnz	w8, .LBB1_27
    b	.LBB1_2
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_data_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_data_address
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
    .globl	asmx_lower_data_address
    .p2align	2
asmx_lower_data_address:                // @asmx_lower_data_address
.seh_proc asmx_lower_data_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    cmp	x3, #4
    b.ne	.LBB2_9
// %bb.1:                               // %next.141
    mov	x22, x0
    adrp	x8, native_data_rv_adr
    add	x8, x8, :lo12:native_data_rv_adr
    cmp	x4, #2
    ldr	x0, [x2]
    adrp	x9, native_data_a64_adr
    add	x9, x9, :lo12:native_data_a64_adr
    mov	x19, x1
    mov	x21, x2
    csel	x1, x9, x8, eq
    mov	x23, x4
    bl	asmx_streq
    cbz	x0, .LBB2_10
// %bb.2:                               // %next.158
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_9
// %bb.3:                               // %next.166
    ldr	x20, [x21, #24]
    mov	x0, x20
    bl	asmx_is_data_name
    cbz	x0, .LBB2_10
// %bb.4:                               // %next.173
    ldr	x0, [x21, #8]
    cmp	x23, #2
    b.ne	.LBB2_8
// %bb.5:                               // %bb.a64
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    mov	x8, x0
    cbz	x0, .LBB2_9
.LBB2_6:                                // %next.188
    ldrb	w9, [x8]
    mov	x0, x22
    cmp	w9, #48
    b.ne	.LBB2_11
// %bb.7:                               // %bb.skip
    strb	wzr, [x0]
    mov	w0, #1                          // =0x1
    b	.LBB2_10
.LBB2_8:                                // %next.177
    bl	asmx_rv_register
    mov	x8, x0
    cbnz	x0, .LBB2_6
.LBB2_9:
    mov	x0, xzr
.LBB2_10:                               // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB2_11:                               // %next.194
    dup	v0.2d, x8
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, native_data_address
    add	x1, x1, :lo12:native_data_address
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x19
    mov	x3, x20
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB2_10
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_data_character;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_character           // -- Begin function native_data_character
    .p2align	2
native_data_character:                  // @native_data_character
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
                                        // -- End function
    .def	asmx_arm_page_begin;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_page_begin             // -- Begin function asmx_arm_page_begin
    .p2align	2
asmx_arm_page_begin:                    // @asmx_arm_page_begin
.seh_proc asmx_arm_page_begin
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x19, x3
    mov	x21, x1
    cmp	x1, #7
    mov	x22, x0
    b.eq	.LBB4_2
// %bb.1:                               // %entry
    cmp	x21, #4
    b.ne	.LBB4_6
.LBB4_2:                                // %next.236
    ldr	x0, [x22]
    adrp	x1, native_data_adrp
    add	x1, x1, :lo12:native_data_adrp
    mov	x20, x2
    bl	asmx_streq
    cbz	x0, .LBB4_7
// %bb.3:                               // %next.246
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_6
// %bb.4:                               // %next.254
    ldr	x0, [x22, #8]
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB4_7
// %bb.5:                               // %next.264
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB4_8
.LBB4_6:
    mov	x0, xzr
.LBB4_7:                                // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB4_8:                                // %next.270
    cmp	x21, #7
    add	x8, x22, #24
    b.ne	.LBB4_13
// %bb.9:                               // %next.272
    ldr	x8, [x8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB4_6
// %bb.10:                              // %next.280
    mov	x23, x0
    ldr	x0, [x22, #32]
    adrp	x1, native_data_got
    add	x1, x1, :lo12:native_data_got
    bl	asmx_streq
    cbz	x0, .LBB4_7
// %bb.11:                              // %next.290
    ldr	x8, [x22, #40]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB4_6
// %bb.12:                              // %next.298
    add	x8, x22, #48
    b	.LBB4_14
.LBB4_13:
    mov	x23, x0
.LBB4_14:                               // %bb.save_symbol
    ldr	x22, [x8]
    mov	x0, x22
    bl	asmx_is_data_name
    cbz	x0, .LBB4_7
// %bb.15:                              // %next.307
    cmp	x21, #7
    mov	x0, x22
    cset	w21, eq
    bl	strlen
    add	x2, x0, #1
    mov	x0, x20
    mov	x1, x22
    bl	memcpy
    mov	x0, x23
    strb	w21, [x19, #40]
    b	.LBB4_7
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_data_lo_address;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_lo_address          // -- Begin function native_data_lo_address
    .p2align	2
native_data_lo_address:                 // @native_data_lo_address
.seh_proc native_data_lo_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    lsl	x24, x1, #3
    mov	x20, x0
    mov	x22, x2
    mov	w1, #120                        // =0x78
    mov	x2, x4
    mov	x21, x4
    add	x23, x24, x0
    mov	x19, x3
    ldr	x0, [x23]
    bl	asmx_arm_register
    cbz	x0, .LBB5_7
// %bb.1:                               // %next.343
    mov	x1, x0
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB5_7
// %bb.2:                               // %next.350
    add	x8, x20, x24
    ldr	x9, [x8, #8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_7
// %bb.3:                               // %next.361
    ldr	x8, [x8, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB5_7
// %bb.4:                               // %next.372
    ldrb	w8, [x21, #40]
    ldr	x0, [x23, #24]
    adrp	x9, native_data_got_lo12
    add	x9, x9, :lo12:native_data_got_lo12
    cmp	w8, #0
    adrp	x8, native_data_lo12
    add	x8, x8, :lo12:native_data_lo12
    csel	x1, x8, x9, eq
    bl	asmx_streq
    cbz	x0, .LBB5_7
// %bb.5:                               // %next.392
    add	x8, x20, x24
    ldr	x8, [x8, #32]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB5_7
// %bb.6:                               // %next.403
    ldr	x0, [x23, #40]
    mov	x1, x19
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    b	asmx_streq
.LBB5_7:                                // %common.ret
    mov	x0, xzr
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_arm_page_pair;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_arm_page_pair
.LCPI6_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI6_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI6_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI6_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_arm_page_pair
    .p2align	2
asmx_arm_page_pair:                     // @asmx_arm_page_pair
.seh_proc asmx_arm_page_pair
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x30, [sp, #64]             // 16-byte Folded Spill
    .seh_save_lrpair	x27, 64
    .seh_endprologue
    ldrb	w8, [x1, #40]
    ldr	x24, [x2]
    mov	x21, x5
    mov	x19, x4
    mov	x20, x1
    mov	x23, x2
    cbz	w8, .LBB6_9
// %bb.1:                               // %bb.got_load
    cmp	x3, #11
    b.ne	.LBB6_35
// %bb.2:                               // %next.493
    mov	x22, x0
    adrp	x1, native_data_ldr
    add	x1, x1, :lo12:native_data_ldr
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB6_36
// %bb.3:                               // %next.501
    mov	x0, x23
    mov	w1, #4                          // =0x4
    mov	x2, x19
    mov	x3, x21
    mov	x4, x20
    bl	native_data_lo_address
    cbz	x0, .LBB6_36
// %bb.4:                               // %next.513
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_35
// %bb.5:                               // %next.521
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	.LBB6_35
// %bb.6:                               // %next.529
    ldr	x8, [x23, #80]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	.LBB6_35
// %bb.7:                               // %next.537
    ldr	x0, [x23, #8]
    mov	w1, #120                        // =0x78
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB6_36
// %bb.8:                               // %next.547
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB6_35
    b	.LBB6_26
.LBB6_9:                                // %next.428
    mov	x22, x0
    adrp	x1, native_data_a64_add
    add	x1, x1, :lo12:native_data_a64_add
    mov	x0, x24
    mov	x25, x3
    bl	asmx_streq
    cbz	x0, .LBB6_16
// %bb.10:                              // %next.436
    cmp	x25, #9
    b.ne	.LBB6_35
// %bb.11:                              // %next.440
    mov	x0, x23
    mov	w1, #3                          // =0x3
    mov	x2, x19
    mov	x3, x21
    mov	x4, x20
    bl	native_data_lo_address
    cbz	x0, .LBB6_36
// %bb.12:                              // %next.452
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_35
// %bb.13:                              // %next.460
    ldr	x0, [x23, #8]
    mov	w1, #120                        // =0x78
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB6_36
// %bb.14:                              // %next.470
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB6_26
// %bb.15:
    mov	x0, x22
    b	.LBB6_28
.LBB6_16:                               // %bb.transfer
    cmp	x25, #11
    b.ne	.LBB6_35
// %bb.17:                              // %next.575.preheader
    adrp	x25, native_data_a64_memory
    add	x25, x25, :lo12:native_data_a64_memory
.LBB6_18:                               // %next.575
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x25
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB6_20
// %bb.19:                              // %next.582
                                        //   in Loop: Header=BB6_18 Depth=1
    ldrb	w8, [x25, #8]!
    cbnz	w8, .LBB6_18
    b	.LBB6_35
.LBB6_20:                               // %bb.read_transfer
    ldrb	w24, [x25, #6]
    mov	x0, x23
    mov	w1, #4                          // =0x4
    mov	x2, x19
    mov	x3, x21
    mov	x4, x20
    bl	native_data_lo_address
    cbz	x0, .LBB6_36
// %bb.21:                              // %next.602
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_35
// %bb.22:                              // %next.610
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	.LBB6_35
// %bb.23:                              // %next.618
    ldr	x8, [x23, #80]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	.LBB6_35
// %bb.24:                              // %next.626
    ldr	x0, [x23, #8]
    and	x26, x24, #0x7
    ldrb	w1, [x0]
    sub	w8, w1, #119
    cmp	w8, #2
    b.hs	.LBB6_30
// %bb.25:                              // %bb.integer_transfer
    cmp	w1, #119
    mov	x2, x20
    cset	w27, eq
    bl	asmx_arm_register
    b	.LBB6_32
.LBB6_26:                               // %next.476
    adrp	x8, .LCPI6_0
    dup	v0.2d, x0
    adrp	x9, .LCPI6_1
    adrp	x10, .LCPI6_2
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_3
    ldr	q2, [x9, :lo12:.LCPI6_1]
    ldr	q3, [x10, :lo12:.LCPI6_2]
    ldr	q4, [x8, :lo12:.LCPI6_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x23, x0
    adrp	x1, native_data_address
    add	x1, x1, :lo12:native_data_address
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x22
    mov	x2, x20
    mov	x3, x21
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    bl	asmx_render
.LBB6_27:                               // %next.727
    mov	x21, x0
    mov	x0, x19
    mov	x1, x23
    bl	asmx_streq
    mov	x8, x0
    mov	x0, x21
    cbnz	x8, .LBB6_29
.LBB6_28:                               // %bb.kill_page
    adrp	x1, native_data_page_kill
    add	x1, x1, :lo12:native_data_page_kill
    mov	x2, x20
    mov	x3, x19
    bl	asmx_render
.LBB6_29:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB6_36
.LBB6_30:                               // %next.639
    cbnz	x26, .LBB6_35
// %bb.31:                              // %next.641
    cmp	w1, #115
    mov	w8, #4                          // =0x4
    mov	x2, x20
    cinc	x1, x8, ne
    cset	w27, eq
    bl	asmx_arm_float_register
.LBB6_32:                               // %bb.native_width
    mov	x23, x0
    cbz	x0, .LBB6_35
// %bb.33:                              // %next.661
    ldrb	w25, [x23]
    mov	x8, x22
    cmp	w25, #48
    b.ne	.LBB6_37
// %bb.34:                              // %next.661
    tbnz	w24, #3, .LBB6_37
.LBB6_35:
    mov	x0, xzr
.LBB6_36:                               // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #64]             // 16-byte Folded Reload
    .seh_save_lrpair	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #80             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 80
    .seh_endepilogue
    ret
.LBB6_37:                               // %next.672
    adrp	x9, native_data_width64
    add	x9, x9, :lo12:native_data_width64
    adrp	x10, native_data_width32
    add	x10, x10, :lo12:native_data_width32
    cmp	w27, #0
    mov	x0, xzr
    csel	x22, x10, x9, ne
    cmp	x26, #1
    b.gt	.LBB6_41
// %bb.38:                              // %next.672
    cbz	x26, .LBB6_45
// %bb.39:                              // %next.672
    cmp	x26, #1
    b.ne	.LBB6_36
// %bb.40:                              // %bb.byte
    adrp	x22, native_data_width8
    add	x22, x22, :lo12:native_data_width8
    b	.LBB6_45
.LBB6_41:                               // %next.672
    cmp	x26, #2
    b.eq	.LBB6_44
// %bb.42:                              // %next.672
    cmp	x26, #3
    b.ne	.LBB6_36
// %bb.43:                              // %bb.signed
    adrp	x22, native_data_signed32
    add	x22, x22, :lo12:native_data_signed32
    b	.LBB6_45
.LBB6_44:                               // %bb.half
    adrp	x22, native_data_width16
    add	x22, x22, :lo12:native_data_width16
.LBB6_45:                               // %bb.emit
    adrp	x1, native_data_address_temp
    add	x1, x1, :lo12:native_data_address_temp
    mov	x0, x8
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
    adrp	x8, .LCPI6_0
    dup	v0.2d, x23
    adrp	x9, .LCPI6_1
    adrp	x10, .LCPI6_2
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_3
    ldr	q2, [x9, :lo12:.LCPI6_1]
    ldr	q3, [x10, :lo12:.LCPI6_2]
    ldr	q4, [x8, :lo12:.LCPI6_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x8, native_data_page_store
    add	x8, x8, :lo12:native_data_page_store
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ands	x21, x24, #0x8
    adrp	x9, native_data_page_load
    add	x9, x9, :lo12:native_data_page_load
    csel	x1, x9, x8, eq
    mov	x2, x20
    mov	x3, x22
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    bl	asmx_render
    cmp	w25, #118
    b.ne	.LBB6_48
// %bb.46:                              // %bb.emit
    cbnz	x21, .LBB6_48
// %bb.47:                              // %next.717
    mov	x1, x20
    mov	x2, x23
    mov	w3, #2                          // =0x2
    bl	asmx_arm_vector_low
    b	.LBB6_27
.LBB6_48:                               // %bb.join
    tbz	w24, #3, .LBB6_27
    b	.LBB6_28
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_arm_address;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_address          // -- Begin function asmx_lower_arm_address
    .p2align	2
asmx_lower_arm_address:                 // @asmx_lower_arm_address
.seh_proc asmx_lower_arm_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x30, [sp, #64]             // 16-byte Folded Spill
    .seh_save_lrpair	x27, 64
    .seh_endprologue
    mov	x21, x2
    mov	x19, x1
    mov	x23, x3
    mov	x22, x0
    add	x2, x1, #256
    mov	x0, x21
    mov	x1, x3
    mov	x3, x19
    mov	x20, x4
    bl	asmx_arm_page_begin
    cbz	x0, .LBB7_4
// %bb.1:                               // %next.764
    mov	x24, x0
    ldrb	w3, [x19, #40]
    add	x2, x19, #256
    mov	x0, x20
    mov	x1, x24
    bl	asmx_remember_address
    cbz	x0, .LBB7_20
// %bb.2:                               // %next.777
    adrp	x1, native_data_page_kill
    add	x1, x1, :lo12:native_data_page_kill
    mov	x0, x22
    mov	x2, x19
    mov	x3, x24
    bl	asmx_render
.LBB7_3:                                // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB7_21
.LBB7_4:                                // %bb.maybe_low
    ldr	x8, [x20, #64]
    cbz	x8, .LBB7_13
// %bb.5:                               // %next.792
    orr	x8, x23, #0x2
    cmp	x8, #11
    b.ne	.LBB7_14
// %bb.6:                               // %next.801
    cmp	x23, #11
    mov	w8, #24                         // =0x18
    mov	w9, #32                         // =0x20
    csel	x8, x9, x8, eq
    mov	w1, #120                        // =0x78
    mov	x2, x19
    ldr	x0, [x8, x21]
    bl	asmx_arm_register
    cbz	x0, .LBB7_20
// %bb.7:                               // %next.814
    mov	x24, x0
    mov	x0, x20
    mov	x1, x24
    bl	asmx_address_register
    cbz	x0, .LBB7_20
// %bb.8:                               // %next.821
    mov	x25, x0
    ldr	x0, [x21, #8]
    mov	x2, x19
    ldr	x8, [x25]
    ldrb	w9, [x0]
    ldr	x26, [x8, #16]
    ldr	x27, [x8, #32]
    mov	w8, #119                        // =0x77
    cmp	w9, #119
    cinc	x1, x8, ne
    bl	asmx_arm_register
    cbz	x0, .LBB7_11
// %bb.9:                               // %next.844
    mov	x1, x0
    mov	x0, x20
    bl	asmx_address_register
    cbz	x0, .LBB7_11
// %bb.10:                              // %next.844
    cmp	x0, x25
    b.ne	.LBB7_20
.LBB7_11:                               // %bb.apply
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x3, x23
    mov	x4, x24
    mov	x5, x26
    strb	w27, [x19, #40]
    bl	asmx_arm_page_pair
    cbz	x0, .LBB7_20
// %bb.12:                              // %next.877
    mov	x0, x25
    bl	asmx_discard_address
    b	.LBB7_3
.LBB7_13:
    mov	x0, xzr
    b	.LBB7_21
.LBB7_14:                               // %bb.ordinary_alu
    cmp	x23, #4
    b.lo	.LBB7_20
// %bb.15:                              // %next.884
    ldr	x22, [x21]
    adrp	x23, native_data_page_safe
    add	x23, x23, :lo12:native_data_page_safe
.LBB7_16:                               // %next.891
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB7_18
// %bb.17:                              // %bb.look_alu
                                        //   in Loop: Header=BB7_16 Depth=1
    ldrb	w8, [x23, #4]!
    cbnz	w8, .LBB7_16
    b	.LBB7_20
.LBB7_18:                               // %bb.checked_alu
    ldr	x0, [x21, #8]
    mov	x2, x19
    ldrb	w8, [x0]
    cmp	w8, #119
    mov	w8, #119                        // =0x77
    cinc	x1, x8, ne
    bl	asmx_arm_register
    cbz	x0, .LBB7_20
// %bb.19:                              // %next.917
    mov	x1, x0
    mov	x0, x20
    bl	asmx_address_register
    cbz	x0, .LBB7_21
.LBB7_20:                               // %bb.invalid
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB7_21:                               // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #64]             // 16-byte Folded Reload
    .seh_save_lrpair	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #80             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 80
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_data_text;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_text                // -- Begin function native_data_text
    .p2align	2
native_data_text:                       // @native_data_text
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    mov	x8, x0
    mov	x0, x1
    mov	x1, x8
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    ret
                                        // -- End function
    .def	native_external_data;
    .scl	2;
    .type	32;
    .endef
    .globl	native_external_data            // -- Begin function native_external_data
    .p2align	2
native_external_data:                   // @native_external_data
.seh_proc native_external_data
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
    mov	x23, x1
    mov	x20, x2
    mov	x21, x1
    ldr	x24, [x23], #120
    mov	x22, x0
    mov	x19, xzr
    add	x26, x0, #56
    mov	w28, #-2                        // =0xfffffffe
.LBB9_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    ldr	x26, [x26]
    cbz	x26, .LBB9_6
// %bb.2:                               // %next.952
                                        //   in Loop: Header=BB9_1 Depth=1
    ldr	x25, [x26, #8]
    mov	x1, x22
    mov	x0, x25
    bl	asmx_get_native_signature
    cbnz	x0, .LBB9_5
// %bb.3:                               // %next.961
                                        //   in Loop: Header=BB9_1 Depth=1
    ldr	x27, [x26, #16]
    add	x3, x21, #104
    mov	x0, x25
    mov	w2, #1                          // =0x1
    mov	x4, x23
    cmp	x27, #0
    cinc	w1, w28, eq
    bl	asmx_reference_function
    cbz	w0, .LBB9_5
// %bb.4:                               // %next.980
                                        //   in Loop: Header=BB9_1 Depth=1
    cmp	x27, #0
    adrp	x8, native_thread_external
    add	x8, x8, :lo12:native_thread_external
    adrp	x9, native_section_external
    add	x9, x9, :lo12:native_section_external
    add	x2, x20, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x3, x25
    orr	x19, x27, x19
    bl	asmx_render
    mov	x0, x20
    mov	x1, x24
    bl	fputs
    cmn	w0, #1
    b.ne	.LBB9_1
.LBB9_5:
    mov	x19, #-1                        // =0xffffffffffffffff
.LBB9_6:                                // %common.ret
    mov	x0, x19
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
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_data_blob;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function native_data_blob
.LCPI10_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI10_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI10_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI10_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	native_data_blob
    .p2align	2
native_data_blob:                       // @native_data_blob
.seh_proc native_data_blob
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
    ldr	x8, [x2, #16]
    adrp	x9, native_thread_local
    add	x9, x9, :lo12:native_thread_local
    adrp	x10, native_section_public
    add	x10, x10, :lo12:native_section_public
    dup	v0.2d, x3
    tst	x8, #0x400
    ldr	x23, [x2, #40]
    adrp	x11, .LCPI10_0
    csel	x3, x10, x9, eq
    adrp	x10, native_section_global
    add	x10, x10, :lo12:native_section_global
    tst	x8, #0x1
    adrp	x8, native_section_const
    add	x8, x8, :lo12:native_section_const
    adrp	x9, .LCPI10_2
    csel	x8, x8, x10, eq
    adrp	x12, .LCPI10_1
    ldr	q19, [x9, :lo12:.LCPI10_2]
    adrp	x9, .LCPI10_3
    dup	v1.2d, x23
    dup	v2.2d, x8
    ldr	q17, [x11, :lo12:.LCPI10_0]
    ldr	q18, [x12, :lo12:.LCPI10_1]
    ldr	q20, [x9, :lo12:.LCPI10_3]
    ushl	v5.2d, v0.2d, v19.2d
    mov	x21, x1
    ushl	v3.2d, v0.2d, v17.2d
    ushl	v4.2d, v0.2d, v18.2d
    ushl	v6.2d, v1.2d, v17.2d
    ushl	v0.2d, v0.2d, v20.2d
    ushl	v7.2d, v1.2d, v18.2d
    ushl	v16.2d, v1.2d, v19.2d
    ushl	v1.2d, v1.2d, v20.2d
    stp	q20, q19, [sp]                  // 32-byte Folded Spill
    ushl	v19.2d, v2.2d, v19.2d
    stp	q18, q17, [sp, #32]             // 32-byte Folded Spill
    ushl	v17.2d, v2.2d, v17.2d
    ushl	v18.2d, v2.2d, v18.2d
    ushl	v2.2d, v2.2d, v20.2d
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v4.4s, v7.4s, v6.4s
    mov	x20, x0
    uzp1	v5.4s, v18.4s, v17.4s
    ldr	x25, [x2, #8]
    ldr	x22, [x2, #32]
    uzp1	v2.4s, v2.4s, v19.4s
    ldr	x24, [x2, #64]
    adrp	x1, native_section_header
    add	x1, x1, :lo12:native_section_header
    uzp1	v0.8h, v3.8h, v0.8h
    add	x2, x4, #2, lsl #12             // =8192
    uzp1	v1.8h, v4.8h, v1.8h
    mov	x0, x4
    mov	x19, x4
    uzp1	v2.8h, v5.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    str	d0, [x4, #8192]
    str	d1, [x4, #8200]
    str	d2, [x4, #8208]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB10_13
// %bb.1:                               // %next.1066
    cmp	x25, #8
    b.eq	.LBB10_10
// %bb.2:                               // %next.1070
    cbz	x23, .LBB10_10
// %bb.3:                               // %next.1128.i
    adrp	x0, native_section_open
    add	x0, x0, :lo12:native_section_open
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB10_13
// %bb.4:                               // %bb.byte.i.preheader
    add	x25, x22, x21
    mov	w21, #1                         // =0x1
    adrp	x26, native_section_hex
    add	x26, x26, :lo12:native_section_hex
    mov	w27, #92                        // =0x5c
    mov	w28, #240                       // =0xf0
    mov	w22, #1                         // =0x1
    mov	x8, x19
    b	.LBB10_6
.LBB10_5:                               // %bb.byte.i.backedge
                                        //   in Loop: Header=BB10_6 Depth=1
    add	x22, x22, #1
.LBB10_6:                               // %bb.byte.i
                                        // =>This Inner Loop Header: Depth=1
    add	x9, x25, x22
    cmp	x22, x23
    ldurb	w9, [x9, #-1]
    lsr	x10, x9, #4
    and	x9, x9, #0xf
    ldrb	w9, [x9, x26]
    ldrb	w10, [x10, x26]
    strb	w27, [x8]
    strb	w9, [x8, #2]
    strb	w10, [x8, #1]
    add	x8, x8, #3
    sub	x9, x8, x19
    ccmp	x9, x28, #2, lo
    b.lo	.LBB10_5
// %bb.7:                               // %bb.flush.i
                                        //   in Loop: Header=BB10_6 Depth=1
    mov	x0, x19
    mov	x1, x20
    strb	wzr, [x8]
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB10_14
// %bb.8:                               // %next.1184.i
                                        //   in Loop: Header=BB10_6 Depth=1
    cmp	x22, x23
    mov	x8, x19
    b.lo	.LBB10_5
// %bb.9:
    adrp	x0, native_section_close
    add	x0, x0, :lo12:native_section_close
    b	.LBB10_11
.LBB10_10:                              // %bb.zero
    adrp	x0, native_section_zero
    add	x0, x0, :lo12:native_section_zero
.LBB10_11:                              // %bb.zero
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB10_13
// %bb.12:                              // %bb.align
    cmp	x24, #1
    csinc	x8, x24, xzr, hi
    sub	x9, x8, #1
    tst	x8, x9
    b.eq	.LBB10_15
.LBB10_13:
    mov	w21, #1                         // =0x1
.LBB10_14:                              // %common.ret
    mov	x0, x21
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
.LBB10_15:                              // %next.1102
    dup	v0.2d, x8
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x1, native_section_align
    add	x1, x1, :lo12:native_section_align
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    mov	x3, xzr
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8192]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    cset	w21, eq
    b	.LBB10_14
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_native_hex;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_emit_native_hex            // -- Begin function asmx_emit_native_hex
    .p2align	2
asmx_emit_native_hex:                   // @asmx_emit_native_hex
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    mov	x19, x0
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    str	x30, [sp, #80]                  // 8-byte Spill
    cbz	x2, .LBB11_7
// %bb.1:                               // %next.1128
    mov	x22, x1
    adrp	x0, native_section_open
    add	x0, x0, :lo12:native_section_open
    mov	x1, x19
    mov	x20, x3
    mov	x21, x2
    bl	fputs
    mov	w23, #1                         // =0x1
    cmn	w0, #1
    b.eq	.LBB11_9
// %bb.2:                               // %bb.byte.preheader
    adrp	x25, native_section_hex
    add	x25, x25, :lo12:native_section_hex
    mov	w26, #92                        // =0x5c
    adrp	x24, native_section_close
    add	x24, x24, :lo12:native_section_close
    mov	w27, #240                       // =0xf0
    mov	w28, #1                         // =0x1
    mov	x8, x20
    b	.LBB11_4
.LBB11_3:                               // %bb.byte.backedge
                                        //   in Loop: Header=BB11_4 Depth=1
    add	x28, x28, #1
.LBB11_4:                               // %bb.byte
                                        // =>This Inner Loop Header: Depth=1
    add	x9, x22, x28
    cmp	x28, x21
    ldurb	w9, [x9, #-1]
    lsr	x10, x9, #4
    and	x9, x9, #0xf
    ldrb	w9, [x9, x25]
    ldrb	w10, [x10, x25]
    strb	w26, [x8]
    strb	w9, [x8, #2]
    strb	w10, [x8, #1]
    add	x8, x8, #3
    sub	x9, x8, x20
    ccmp	x9, x27, #2, lo
    b.lo	.LBB11_3
// %bb.5:                               // %bb.flush
                                        //   in Loop: Header=BB11_4 Depth=1
    mov	x0, x20
    mov	x1, x19
    strb	wzr, [x8]
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB11_9
// %bb.6:                               // %next.1184
                                        //   in Loop: Header=BB11_4 Depth=1
    cmp	x28, x21
    mov	x8, x20
    b.lo	.LBB11_3
    b	.LBB11_8
.LBB11_7:
    adrp	x24, native_section_zero
    add	x24, x24, :lo12:native_section_zero
.LBB11_8:                               // %bb.finish
    mov	x0, x24
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    cset	w23, eq
.LBB11_9:                               // %bb.done
    mov	x0, x23
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    ldr	x30, [sp, #80]                  // 8-byte Reload
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    ret
                                        // -- End function
    .def	native_data_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_symbol              // -- Begin function native_data_symbol
    .p2align	2
native_data_symbol:                     // @native_data_symbol
.seh_proc native_data_symbol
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
    mov	w9, #8241                       // =0x2031
    mov	w8, #8240                       // =0x2030
    mov	x23, x3
    ldrb	w25, [x6, x9]
    mov	x22, x2
    mov	x24, x1
    ldrb	w27, [x6, x8]
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x3, x25
    mov	x20, x6
    mov	x21, x5
    mov	x19, x4
    mov	x26, x0
    bl	asmx_elf_word
    cbz	x0, .LBB12_8
// %bb.1:                               // %next.1219
    mov	x2, x0
    mov	x0, x24
    mov	x1, x22
    bl	asmx_elf_string
    cbz	x0, .LBB12_16
// %bb.2:                               // %next.1228
    mov	x22, x0
    cbz	w27, .LBB12_4
// %bb.3:                               // %bb.elf64
    ldrb	w28, [x26, #4]
    ldrb	w27, [x26, #5]
    mov	x0, x26
    mov	w1, #8                          // =0x8
    mov	w2, #8                          // =0x8
    mov	x3, x25
    bl	asmx_elf_word
    mov	x24, x0
    mov	x0, x26
    mov	w1, #16                         // =0x10
    mov	w2, #8                          // =0x8
    b	.LBB12_5
.LBB12_4:                               // %next.1230
    ldrb	w28, [x26, #12]
    ldrb	w27, [x26, #13]
    mov	x0, x26
    mov	w1, #4                          // =0x4
    mov	w2, #4                          // =0x4
    mov	x3, x25
    bl	asmx_elf_word
    mov	x24, x0
    mov	x0, x26
    mov	w1, #8                          // =0x8
    mov	w2, #4                          // =0x4
.LBB12_5:                               // %bb.metadata
    mov	x3, x25
    bl	asmx_elf_word
    mov	w9, w28
    ldrb	w10, [x22]
    ands	x8, x9, #0xf
    lsr	x26, x9, #4
    cset	w11, eq
    cmp	x8, #6
    csinc	w9, w11, wzr, ne
    cmp	w10, #36
    b.ne	.LBB12_9
// %bb.6:                               // %bb.metadata
    cbnz	x26, .LBB12_9
// %bb.7:                               // %bb.metadata
    tbz	w9, #0, .LBB12_9
.LBB12_8:
    mov	x25, xzr
    b	.LBB12_17
.LBB12_9:                               // %next.1291
    str	x24, [sp, #104]                 // 8-byte Spill
    ldr	x24, [x23, #16]
    cmp	x8, #2
    cset	w8, lo
    mov	w25, #1                         // =0x1
    tst	x24, #0x400
    csel	w8, w8, w9, eq
    cmp	w28, #47
    b.hi	.LBB12_17
// %bb.10:                              // %next.1291
    cbz	w8, .LBB12_17
// %bb.11:                              // %next.1313
    tbnz	w27, #0, .LBB12_16
// %bb.12:                              // %next.1324
    ldr	x8, [x23, #40]
    ldr	x9, [sp, #104]                  // 8-byte Reload
    subs	x8, x8, x9
    ccmp	x0, x8, #2, hs
    b.hi	.LBB12_16
// %bb.13:                              // %next.1339
    mov	x23, x0
    adrp	x1, native_section_reserved
    add	x1, x1, :lo12:native_section_reserved
    mov	x0, x22
    mov	w2, #10                         // =0xa
    bl	strncmp
    cbz	w0, .LBB12_16
// %bb.14:                              // %next.1348
    tst	x24, #0x400
    mov	w8, #-2                         // =0xfffffffe
    add	x3, x21, #104
    cinc	w1, w8, eq
    add	x4, x21, #120
    mov	x0, x22
    mov	w2, #1                          // =0x1
    mov	w25, #1                         // =0x1
    bl	asmx_reference_function
    cbz	w0, .LBB12_17
// %bb.15:                              // %next.1366
    adrp	x8, native_section_public
    add	x8, x8, :lo12:native_section_public
    adrp	x9, native_section_weak
    add	x9, x9, :lo12:native_section_weak
    cmp	x26, #2
    and	w10, w27, #0x3
    csel	x9, x9, x8, eq
    cmp	x26, #0
    adrp	x11, native_section_local
    add	x11, x11, :lo12:native_section_local
    ldr	x5, [sp, #104]                  // 8-byte Reload
    mov	x0, x21
    csel	x6, x11, x9, eq
    ccmp	w10, #2, #0, ne
    adrp	x9, native_section_hidden
    add	x9, x9, :lo12:native_section_hidden
    mov	x1, x20
    mov	x2, x22
    csel	x7, x8, x9, ne
    tst	x24, #0x400
    adrp	x9, native_thread_alias
    add	x9, x9, :lo12:native_thread_alias
    mov	x3, x23
    mov	x4, x19
    csel	x8, x8, x9, eq
    str	x8, [sp]
    bl	native_data_alias
    b	.LBB12_18
.LBB12_16:
    mov	w25, #1                         // =0x1
.LBB12_17:                              // %common.ret
    mov	x0, x25
.LBB12_18:                              // %common.ret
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
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_data_alias;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function native_data_alias
.LCPI13_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI13_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI13_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI13_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	native_data_alias
    .p2align	2
native_data_alias:                      // @native_data_alias
.seh_proc native_data_alias
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
    adrp	x9, .LCPI13_0
    dup	v0.2d, x3
    adrp	x10, .LCPI13_2
    ldr	q19, [x9, :lo12:.LCPI13_0]
    adrp	x9, .LCPI13_1
    adrp	x11, .LCPI13_3
    ldr	q7, [x9, :lo12:.LCPI13_1]
    ldr	q16, [x10, :lo12:.LCPI13_2]
    ldr	q17, [x11, :lo12:.LCPI13_3]
    ushl	v1.2d, v0.2d, v19.2d
    add	x9, sp, #112
    dup	v4.2d, x6
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v17.2d
    dup	v5.2d, x7
    mov	v20.16b, v7.16b
    mov	v21.16b, v16.16b
    mov	v22.16b, v17.16b
    stp	q7, q19, [sp, #32]              // 32-byte Folded Spill
    ushl	v6.2d, v4.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    ld1r	{ v2.2d }, [x9]
    uzp1	v0.4s, v0.4s, v3.4s
    ushl	v3.2d, v4.2d, v19.2d
    stp	q17, q16, [sp]                  // 32-byte Folded Spill
    ushl	v7.2d, v4.2d, v16.2d
    ushl	v4.2d, v4.2d, v17.2d
    ushl	v16.2d, v5.2d, v19.2d
    ushl	v17.2d, v5.2d, v20.2d
    ushl	v18.2d, v5.2d, v21.2d
    ushl	v5.2d, v5.2d, v22.2d
    ushl	v19.2d, v2.2d, v19.2d
    ushl	v20.2d, v2.2d, v20.2d
    ushl	v21.2d, v2.2d, v21.2d
    ushl	v2.2d, v2.2d, v22.2d
    uzp1	v4.4s, v4.4s, v7.4s
    uzp1	v3.4s, v6.4s, v3.4s
    mov	x19, x1
    uzp1	v5.4s, v5.4s, v18.4s
    uzp1	v6.4s, v17.4s, v16.4s
    mov	x8, x2
    uzp1	v2.4s, v2.4s, v21.4s
    uzp1	v7.4s, v20.4s, v19.4s
    mov	x20, x0
    uzp1	v0.8h, v1.8h, v0.8h
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    uzp1	v1.8h, v3.8h, v4.8h
    mov	x3, x8
    mov	x21, x5
    uzp1	v3.8h, v6.8h, v5.8h
    mov	x22, x4
    uzp1	v2.8h, v7.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v3.8b, v3.8h
    xtn	v2.8b, v2.8h
    str	d0, [x1, #8192]
    str	d1, [x1, #8200]
    str	d3, [x1, #8208]
    str	d2, [x1, #8216]
    adrp	x1, native_alias_head
    add	x1, x1, :lo12:native_alias_head
    bl	asmx_render
    dup	v0.2d, x22
    dup	v1.2d, x21
    adrp	x1, native_alias_tail
    add	x1, x1, :lo12:native_alias_tail
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8200]
    str	d1, [x19, #8216]
    bl	asmx_render
    ldr	x1, [x20]
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_data_symbols;
    .scl	2;
    .type	32;
    .endef
    .globl	native_data_symbols             // -- Begin function native_data_symbols
    .p2align	2
native_data_symbols:                    // @native_data_symbols
.seh_proc native_data_symbols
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
    mov	w8, #8240                       // =0x2030
    mov	w9, #16                         // =0x10
    ldr	x10, [x4, #72]
    ldrb	w20, [x7, x8]
    mov	w8, #24                         // =0x18
    cmp	w20, #0
    csel	x28, x9, x8, eq
    cmp	x10, x28
    b.ne	.LBB14_17
// %bb.1:                               // %next.1495
    mov	x22, x3
    mov	w8, #8241                       // =0x2031
    ldr	x3, [x4, #48]
    ldp	x21, x24, [x4, #32]
    ldrb	w26, [x7, x8]
    mov	x4, x22
    mov	x19, x7
    mov	x23, x2
    mov	x25, x0
    str	x5, [sp, #56]                   // 8-byte Spill
    mov	x27, x6
    str	x1, [sp, #40]                   // 8-byte Spill
    bl	asmx_elf_section
    cbz	x0, .LBB14_17
// %bb.2:                               // %next.1520
    ldr	x8, [x22, #8]
    cmp	x8, #3
    b.ne	.LBB14_17
// %bb.3:                               // %next.1526
    cmp	w20, #0
    mov	w8, #6                          // =0x6
    mov	w9, #14                         // =0xe
    csel	x8, x9, x8, eq
    str	x8, [sp, #152]                  // 8-byte Spill
    cbz	x24, .LBB14_19
// %bb.4:                               // %next.1542.lr.ph
    ldp	x9, x8, [x22, #32]
    cmp	w20, #0
    add	x21, x21, x25
    stp	x27, x8, [sp, #8]               // 16-byte Folded Spill
    ldr	x8, [x23, #56]
    mov	w27, #1                         // =0x1
    str	x9, [sp, #24]                   // 8-byte Spill
    mov	w9, #12                         // =0xc
    str	x8, [sp, #48]                   // 8-byte Spill
    mov	w8, #4                          // =0x4
    csel	x8, x9, x8, eq
    str	x8, [sp, #32]                   // 8-byte Spill
    b	.LBB14_6
.LBB14_5:                               // %bb.advance
                                        //   in Loop: Header=BB14_6 Depth=1
    add	x21, x21, x28
    cbz	x24, .LBB14_19
.LBB14_6:                               // %next.1542
                                        // =>This Inner Loop Header: Depth=1
    subs	x24, x24, x28
    b.lo	.LBB14_18
// %bb.7:                               // %next.1550
                                        //   in Loop: Header=BB14_6 Depth=1
    ldr	x1, [sp, #152]                  // 8-byte Reload
    mov	x0, x21
    mov	w2, #2                          // =0x2
    mov	x3, x26
    bl	asmx_elf_word
    cbz	x0, .LBB14_12
// %bb.8:                               // %next.1560
                                        //   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp, #48]                   // 8-byte Reload
    mov	x20, x0
    cmp	x0, x8
    b.hs	.LBB14_5
// %bb.9:                               // %next.1565
                                        //   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp, #56]                   // 8-byte Reload
    ldrb	w8, [x20, x8]
    cbz	w8, .LBB14_5
// %bb.10:                              // %next.1570
                                        //   in Loop: Header=BB14_6 Depth=1
    ldr	x1, [sp, #40]                   // 8-byte Reload
    mov	x0, x25
    mov	x2, x23
    mov	x3, x20
    mov	x4, x22
    bl	asmx_elf_section
    cbz	x0, .LBB14_18
// %bb.11:                              // %next.1583
                                        //   in Loop: Header=BB14_6 Depth=1
    ldp	x2, x8, [sp, #16]               // 16-byte Folded Reload
    mov	x0, x21
    ldr	x5, [sp, #8]                    // 8-byte Reload
    mov	x3, x22
    mov	x4, x20
    mov	x6, x19
    add	x1, x8, x25
    bl	native_data_symbol
    cbz	x0, .LBB14_5
    b	.LBB14_18
.LBB14_12:                              // %bb.undefined
                                        //   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldrb	w8, [x8, x21]
    and	w8, w8, #0xf
    cmp	w8, #6
    b.ne	.LBB14_5
// %bb.13:                              // %next.1611
                                        //   in Loop: Header=BB14_6 Depth=1
    mov	x0, x21
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x3, x26
    bl	asmx_elf_word
    cbz	x0, .LBB14_18
// %bb.14:                              // %next.1620
                                        //   in Loop: Header=BB14_6 Depth=1
    ldp	x1, x8, [sp, #16]               // 16-byte Folded Reload
    mov	x2, x0
    add	x0, x8, x25
    bl	asmx_elf_string
    cbz	x0, .LBB14_18
// %bb.15:                              // %next.1629
                                        //   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp, #8]                    // 8-byte Reload
    ldr	x1, [x8, #144]
    bl	asmx_find_native_external_data
    cbz	x0, .LBB14_5
// %bb.16:                              // %next.1638
                                        //   in Loop: Header=BB14_6 Depth=1
    str	x27, [x0, #16]
    b	.LBB14_5
.LBB14_17:
    mov	w27, #1                         // =0x1
.LBB14_18:                              // %common.ret
    mov	x0, x27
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
.LBB14_19:
    mov	x27, xzr
    b	.LBB14_18
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_native_elf_data;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_native_elf_data
.LCPI15_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI15_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI15_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI15_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_emit_native_elf_data
    .p2align	2
asmx_emit_native_elf_data:              // @asmx_emit_native_elf_data
.seh_proc asmx_emit_native_elf_data
// %bb.0:                               // %entry
    sub	sp, sp, #208
    .seh_stackalloc	208
    stp	x19, x20, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x19, 112
    stp	x21, x22, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x21, 128
    stp	x23, x24, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x23, 144
    stp	x25, x26, [sp, #160]            // 16-byte Folded Spill
    .seh_save_regp	x25, 160
    stp	x27, x28, [sp, #176]            // 16-byte Folded Spill
    .seh_save_regp	x27, 176
    str	x30, [sp, #192]                 // 8-byte Spill
    .seh_save_reg	x30, 192
    .seh_endprologue
    ldr	x8, [x2]
    mov	x19, x3
    mov	x21, x4
    mov	x23, x2
    mov	x27, x1
    mov	x25, x0
    cmp	x8, #2
    mov	w8, #8240                       // =0x2030
    cset	w9, eq
    strb	w9, [x4, x8]
    ldr	x8, [x2, #8]
    cmp	x8, #2
    mov	w8, #8241                       // =0x2031
    cset	w9, eq
    strb	w9, [x4, x8]
    mov	w8, #8248                       // =0x2038
    ldp	x26, x3, [x2, #56]
    add	x4, x4, x8
    bl	asmx_elf_section
    cbz	x0, .LBB15_18
// %bb.1:                               // %next.1685
    ldr	x8, [x21, #8280]
    mov	x0, x26
    mov	w1, #1                          // =0x1
    mov	w22, #1                         // =0x1
    str	x8, [sp, #200]                  // 8-byte Spill
    ldr	x8, [x21, #8288]
    str	x8, [sp, #96]                   // 8-byte Spill
    bl	calloc
    cbz	x0, .LBB15_31
// %bb.2:                               // %bb.sections.preheader
    mov	x24, x0
    cmp	x26, #2
    b.lo	.LBB15_19
// %bb.3:                               // %next.1703.lr.ph
    mov	w28, #1                         // =0x1
    mov	w22, #8248                      // =0x2038
    stp	x19, xzr, [sp, #48]             // 16-byte Folded Spill
    str	xzr, [sp, #64]                  // 8-byte Spill
    str	x25, [sp, #88]                  // 8-byte Spill
    b	.LBB15_6
.LBB15_4:                               //   in Loop: Header=BB15_6 Depth=1
    mov	x24, x27
    mov	x27, x26
    mov	x26, x25
    ldr	x25, [sp, #88]                  // 8-byte Reload
    mov	w22, #8248                      // =0x2038
.LBB15_5:                               // %bb.next_section
                                        //   in Loop: Header=BB15_6 Depth=1
    add	x28, x28, #1
    cmp	x28, x26
    b.eq	.LBB15_25
.LBB15_6:                               // %next.1703
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB15_13 Depth 2
    add	x4, x21, x22
    mov	x0, x25
    mov	x1, x27
    mov	x2, x23
    mov	x3, x28
    bl	asmx_elf_section
    cbz	x0, .LBB15_28
// %bb.7:                               // %next.1716
                                        //   in Loop: Header=BB15_6 Depth=1
    ldr	x8, [x21, #8256]
    cmp	x8, #8
    b.eq	.LBB15_9
// %bb.8:                               // %next.1716
                                        //   in Loop: Header=BB15_6 Depth=1
    cmp	x8, #1
    b.ne	.LBB15_5
.LBB15_9:                               // %next.1727
                                        //   in Loop: Header=BB15_6 Depth=1
    ldr	x8, [sp, #200]                  // 8-byte Reload
    ldr	x2, [x21, x22]
    ldr	x1, [sp, #96]                   // 8-byte Reload
    add	x0, x8, x25
    bl	asmx_elf_string
    cbz	x0, .LBB15_28
// %bb.10:                              // %next.1738
                                        //   in Loop: Header=BB15_6 Depth=1
    ldrb	w8, [x0]
    mov	x20, x0
    cmp	w8, #46
    b.ne	.LBB15_5
// %bb.11:                              // %next.11.i.preheader
                                        //   in Loop: Header=BB15_6 Depth=1
    adrp	x19, native_data_sections
    add	x19, x19, :lo12:native_data_sections
    mov	x25, x26
    mov	x26, x27
    mov	x27, x24
    add	x24, x19, #9
    b	.LBB15_13
.LBB15_12:                              // %bb.advance.i
                                        //   in Loop: Header=BB15_13 Depth=2
    mov	x19, x24
    ldrb	w8, [x24], #9
    cbz	w8, .LBB15_4
.LBB15_13:                              // %next.11.i
                                        //   Parent Loop BB15_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x19
    bl	strlen
    mov	x22, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x22
    bl	strncmp
    cbnz	w0, .LBB15_12
// %bb.14:                              // %next.23.i
                                        //   in Loop: Header=BB15_13 Depth=2
    ldrb	w8, [x20, x22]
    cbz	w8, .LBB15_16
// %bb.15:                              // %next.23.i
                                        //   in Loop: Header=BB15_13 Depth=2
    cmp	w8, #46
    b.ne	.LBB15_12
.LBB15_16:                              // %next.1743
                                        //   in Loop: Header=BB15_6 Depth=1
    ldr	x19, [x21, #8264]
    mov	w22, #8248                      // =0x2038
    and	x8, x19, #0x6
    cmp	x8, #2
    b.ne	.LBB15_51
// %bb.17:                              // %next.1751
                                        //   in Loop: Header=BB15_6 Depth=1
    mov	x0, x20
    adrp	x1, native_section_relro
    add	x1, x1, :lo12:native_section_relro
    mov	w2, #12                         // =0xc
    bl	strncmp
    ldp	x10, x8, [sp, #56]              // 16-byte Folded Reload
    cmp	w0, #0
    mov	x24, x27
    add	x11, x8, #1
    mov	w8, #1                          // =0x1
    cinc	w8, w8, eq
    ands	x9, x19, #0x400
    orr	x10, x9, x10
    mov	w9, #3                          // =0x3
    csel	w8, w8, w9, eq
    strb	w8, [x28, x27]
    mov	x27, x26
    mov	x26, x25
    ldr	x25, [sp, #88]                  // 8-byte Reload
    stp	x10, x11, [sp, #56]             // 16-byte Folded Spill
    b	.LBB15_5
.LBB15_18:
    mov	w22, #1                         // =0x1
    b	.LBB15_31
.LBB15_19:
    mov	x23, xzr
    mov	x20, xzr
.LBB15_20:                              // %bb.externals
    ldr	x0, [x19, #144]
    mov	x1, x19
    mov	x2, x21
    bl	native_external_data
    tbnz	x0, #63, .LBB15_29
// %bb.21:                              // %next.1984
    orr	x8, x0, x20
    cbz	x8, .LBB15_42
// %bb.22:                              // %next.1989
    ldr	x8, [x19, #136]
    ldr	x0, [x8, #8]
    cbz	x0, .LBB15_24
// %bb.23:                              // %next.1995
    adrp	x1, native_thread_target
    add	x1, x1, :lo12:native_thread_target
    bl	strstr
    cbz	x0, .LBB15_29
.LBB15_24:                              // %bb.tls_declaration
    ldr	x1, [x19]
    adrp	x0, native_thread_intrinsic
    add	x0, x0, :lo12:native_thread_intrinsic
    bl	fputs
    cmn	w0, #1
    cset	w22, eq
    b	.LBB15_30
.LBB15_25:                              // %bb.relocation_check
    ldr	x8, [sp, #64]                   // 8-byte Reload
    cbz	x8, .LBB15_43
// %bb.26:                              // %next.1780
    mov	x0, x26
    mov	w1, #8                          // =0x8
    bl	calloc
    cbz	x0, .LBB15_28
// %bb.27:                              // %next.1791.lr.ph
    adrp	x8, .LCPI15_0
    adrp	x9, .LCPI15_1
    adrp	x10, .LCPI15_2
    ldr	q0, [x8, :lo12:.LCPI15_0]
    adrp	x11, .LCPI15_3
    mov	w28, #1                         // =0x1
    str	x0, [sp, #200]                  // 8-byte Spill
    str	q0, [sp, #96]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI15_1]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI15_2]
    str	q0, [sp, #64]                   // 16-byte Spill
    ldr	q0, [x11, :lo12:.LCPI15_3]
    str	q0, [sp, #32]                   // 16-byte Spill
    b	.LBB15_34
.LBB15_28:
    mov	x23, xzr
.LBB15_29:                              // %common.ret.sink.split
    mov	w22, #1                         // =0x1
.LBB15_30:                              // %common.ret.sink.split
    mov	x0, x23
    bl	free
    mov	x0, x24
    bl	free
.LBB15_31:                              // %common.ret
    mov	x0, x22
    .seh_startepilogue
    ldr	x30, [sp, #192]                 // 8-byte Reload
    .seh_save_reg	x30, 192
    ldp	x27, x28, [sp, #176]            // 16-byte Folded Reload
    .seh_save_regp	x27, 176
    ldp	x25, x26, [sp, #160]            // 16-byte Folded Reload
    .seh_save_regp	x25, 160
    ldp	x23, x24, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x23, 144
    ldp	x21, x22, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x21, 128
    ldp	x19, x20, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x19, 112
    add	sp, sp, #208
    .seh_stackalloc	208
    .seh_endepilogue
    ret
.LBB15_32:                              // %next.1838
                                        //   in Loop: Header=BB15_34 Depth=1
    dup	v0.2d, x28
    ldp	q2, q4, [sp, #16]               // 32-byte Folded Reload
    ldr	q1, [sp, #96]                   // 16-byte Reload
    ldr	q3, [sp, #64]                   // 16-byte Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8, x10]
.LBB15_33:                              // %bb.next_relocation
                                        //   in Loop: Header=BB15_34 Depth=1
    add	x28, x28, #1
    cmp	x26, x28
    b.eq	.LBB15_52
.LBB15_34:                              // %next.1791
                                        // =>This Inner Loop Header: Depth=1
    add	x4, x21, x22
    mov	x0, x25
    mov	x1, x27
    mov	x2, x23
    mov	x3, x28
    bl	asmx_elf_section
    cbz	x0, .LBB15_59
// %bb.35:                              // %next.1804
                                        //   in Loop: Header=BB15_34 Depth=1
    ldr	x8, [x21, #8256]
    cmp	x8, #9
    b.eq	.LBB15_37
// %bb.36:                              // %next.1804
                                        //   in Loop: Header=BB15_34 Depth=1
    cmp	x8, #4
    b.ne	.LBB15_33
.LBB15_37:                              // %next.1815
                                        //   in Loop: Header=BB15_34 Depth=1
    ldr	x8, [x21, #8304]
    cmp	x8, x26
    b.hs	.LBB15_59
// %bb.38:                              // %next.1822
                                        //   in Loop: Header=BB15_34 Depth=1
    ldrb	w9, [x8, x24]
    cbz	w9, .LBB15_33
// %bb.39:                              // %next.1822
                                        //   in Loop: Header=BB15_34 Depth=1
    cmp	w9, #3
    b.eq	.LBB15_59
// %bb.40:                              // %next.1831
                                        //   in Loop: Header=BB15_34 Depth=1
    lsl	x8, x8, #3
    ldr	x10, [sp, #200]                 // 8-byte Reload
    ldr	x9, [x8, x10]
    cbz	x9, .LBB15_32
// %bb.41:
    mov	w22, #1                         // =0x1
    mov	x23, x10
    b	.LBB15_30
.LBB15_42:
    mov	x22, xzr
    b	.LBB15_30
.LBB15_43:
    str	xzr, [sp, #200]                 // 8-byte Spill
.LBB15_44:
    ldr	x19, [sp, #48]                  // 8-byte Reload
    mov	w28, #8328                      // =0x2088
    mov	w22, #1                         // =0x1
    mov	w20, #1                         // =0x1
    b	.LBB15_46
.LBB15_45:                              // %bb.next_table
                                        //   in Loop: Header=BB15_46 Depth=1
    add	x20, x20, #1
    cmp	x26, x20
    b.eq	.LBB15_50
.LBB15_46:                              // %next.1931
                                        // =>This Inner Loop Header: Depth=1
    add	x4, x21, x28
    mov	x0, x25
    mov	x1, x27
    mov	x2, x23
    mov	x3, x20
    bl	asmx_elf_section
    cbz	x0, .LBB15_49
// %bb.47:                              // %next.1944
                                        //   in Loop: Header=BB15_46 Depth=1
    ldr	x8, [x21, #8336]
    cmp	x8, #2
    b.ne	.LBB15_45
// %bb.48:                              // %next.1950
                                        //   in Loop: Header=BB15_46 Depth=1
    mov	w8, #8248                       // =0x2038
    add	x4, x21, x28
    mov	x0, x25
    add	x3, x21, x8
    mov	x1, x27
    mov	x2, x23
    mov	x5, x24
    mov	x6, x19
    mov	x7, x21
    bl	native_data_symbols
    cbz	x0, .LBB15_45
.LBB15_49:
    ldr	x23, [sp, #200]                 // 8-byte Reload
    b	.LBB15_30
.LBB15_50:
    ldr	x20, [sp, #56]                  // 8-byte Reload
    ldr	x23, [sp, #200]                 // 8-byte Reload
    b	.LBB15_20
.LBB15_51:
    mov	x23, xzr
    mov	x24, x27
    b	.LBB15_29
.LBB15_52:                              // %bb.emit
    ldr	x8, [sp, #48]                   // 8-byte Reload
    mov	x20, #-2                        // =0xfffffffffffffffe
    mov	w28, #1                         // =0x1
    ldr	x8, [x8]
    str	x8, [sp, #16]                   // 8-byte Spill
    ldr	x8, [sp, #200]                  // 8-byte Reload
    add	x19, x8, #8
    b	.LBB15_55
.LBB15_53:                              // %next.1888
                                        //   in Loop: Header=BB15_55 Depth=1
    mov	w8, #8248                       // =0x2038
    ldr	x0, [sp, #16]                   // 8-byte Reload
    mov	x1, x25
    add	x2, x21, x8
    mov	x3, x28
    mov	x4, x21
    bl	native_data_blob
    cbnz	x0, .LBB15_59
.LBB15_54:                              // %bb.next_blob
                                        //   in Loop: Header=BB15_55 Depth=1
    add	x28, x28, #1
    add	x19, x19, #8
    cmp	x26, x28
    b.eq	.LBB15_44
.LBB15_55:                              // %next.1851
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w22, [x24, x28]
    cbz	w22, .LBB15_54
// %bb.56:                              // %next.1856
                                        //   in Loop: Header=BB15_55 Depth=1
    mov	w8, #8248                       // =0x2038
    mov	x0, x25
    mov	x1, x27
    add	x4, x21, x8
    mov	x2, x23
    mov	x3, x28
    bl	asmx_elf_section
    cbz	x0, .LBB15_59
// %bb.57:                              // %next.1869
                                        //   in Loop: Header=BB15_55 Depth=1
    ldr	x8, [x21, #8264]
    cmp	w22, #2
    ldr	q3, [sp, #64]                   // 16-byte Reload
    cinc	x9, x20, ne
    ldr	q4, [sp, #32]                   // 16-byte Reload
    dup	v0.2d, x8
    fmov	d1, x9
    and	v1.16b, v0.16b, v1.16b
    ushr	v2.2d, v0.2d, #8
    ushl	v3.2d, v0.2d, v3.2d
    mov	v1.d[1], v2.d[1]
    ldr	q2, [sp, #96]                   // 16-byte Reload
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v1.4s, v2.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #8264]
    ldr	x5, [x19]
    cbz	x5, .LBB15_53
// %bb.58:                              // %bb.emit_relocated
                                        //   in Loop: Header=BB15_55 Depth=1
    and	w8, w8, w9
    ldr	x6, [sp, #48]                   // 8-byte Reload
    mov	x0, x25
    and	x8, x8, #0x1
    mov	x1, x27
    mov	x2, x23
    mov	x3, x24
    mov	x4, x28
    mov	x7, x21
    str	x8, [sp]
    bl	asmx_emit_native_relocated
    cbz	x0, .LBB15_54
.LBB15_59:
    ldr	x23, [sp, #200]                 // 8-byte Reload
    b	.LBB15_29
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	native_data_sections            // @native_data_sections
native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"

    .globl	native_section_header           // @native_section_header
native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "

    .globl	native_section_global           // @native_section_global
native_section_global:
    .asciz	"global"

    .globl	native_section_const            // @native_section_const
native_section_const:
    .asciz	"constant"

    .globl	native_section_open             // @native_section_open
native_section_open:
    .asciz	"c\""

    .globl	native_section_close            // @native_section_close
native_section_close:
    .asciz	"\""

    .globl	native_section_zero             // @native_section_zero
native_section_zero:
    .asciz	"zeroinitializer"

    .globl	native_section_align            // @native_section_align
native_section_align:
    .asciz	", align #0\n"

    .globl	native_section_hex              // @native_section_hex
native_section_hex:
    .ascii	"0123456789ABCDEF"

    .globl	native_section_public           // @native_section_public
native_section_public:
    .zero	1

    .globl	native_section_local            // @native_section_local
native_section_local:
    .asciz	"private"

    .globl	native_section_weak             // @native_section_weak
native_section_weak:
    .asciz	"weak"

    .globl	native_section_hidden           // @native_section_hidden
native_section_hidden:
    .asciz	" hidden"

    .globl	native_section_reserved         // @native_section_reserved
native_section_reserved:
    .asciz	"asmx.data."

    .globl	native_section_relro            // @native_section_relro
native_section_relro:
    .asciz	".data.rel.ro"

    .globl	native_thread_local             // @native_thread_local
native_thread_local:
    .asciz	"thread_local "

    .globl	native_thread_alias             // @native_thread_alias
native_thread_alias:
    .asciz	" thread_local"

    .globl	native_thread_intrinsic         // @native_thread_intrinsic
native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"

    .globl	native_thread_target            // @native_thread_target
native_thread_target:
    .asciz	"-linux-"

    .globl	native_alias_head               // @native_alias_head
native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."

    .globl	native_alias_tail               // @native_alias_tail
native_alias_tail:
    .asciz	"#1, i64 #3)\n"

    .globl	native_section_external         // @native_section_external
native_section_external:
    .asciz	"@#s = external global i8\n"

    .globl	native_thread_external          // @native_thread_external
native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"

    .globl	native_data_text_section        // @native_data_text_section
native_data_text_section:
    .asciz	".text"

    .globl	native_data_section_directive   // @native_data_section_directive
native_data_section_directive:
    .asciz	".section"

    .globl	native_data_stack               // @native_data_stack
native_data_stack:
    .asciz	".note.GNU-stack"

    .globl	native_data_stack_quoted        // @native_data_stack_quoted
native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""

    .globl	native_data_a64_adr             // @native_data_a64_adr
native_data_a64_adr:
    .asciz	"adr"

    .globl	native_data_rv_adr              // @native_data_rv_adr
native_data_rv_adr:
    .asciz	"lla"

    .globl	native_data_address             // @native_data_address
native_data_address:
    .asciz	"    addr #b, #s\n"

    .globl	native_data_adrp                // @native_data_adrp
native_data_adrp:
    .asciz	"adrp"

    .globl	native_data_a64_add             // @native_data_a64_add
native_data_a64_add:
    .asciz	"add"

    .globl	native_data_lo12                // @native_data_lo12
native_data_lo12:
    .asciz	"lo12"

    .globl	native_data_got                 // @native_data_got
native_data_got:
    .asciz	"got"

    .globl	native_data_got_lo12            // @native_data_got_lo12
native_data_got_lo12:
    .asciz	"got_lo12"

    .globl	native_data_ldr                 // @native_data_ldr
native_data_ldr:
    .asciz	"ldr"

    .globl	native_data_page_safe           // @native_data_page_safe
native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"

    .globl	native_data_a64_memory          // @native_data_a64_memory
native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"

    .globl	native_data_address_temp        // @native_data_address_temp
native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"

    .globl	native_data_page_kill           // @native_data_page_kill
native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	native_data_page_load           // @native_data_page_load
native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"

    .globl	native_data_page_store          // @native_data_page_store
native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"

    .globl	native_data_width8              // @native_data_width8
native_data_width8:
    .asciz	"8"

    .globl	native_data_width16             // @native_data_width16
native_data_width16:
    .asciz	"16"

    .globl	native_data_width32             // @native_data_width32
native_data_width32:
    .asciz	"32"

    .globl	native_data_signed32            // @native_data_signed32
native_data_signed32:
    .asciz	"32s"

    .globl	native_data_width64             // @native_data_width64
native_data_width64:
    .asciz	"64"

    .globl	native_data_directives          // @native_data_directives
native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"

