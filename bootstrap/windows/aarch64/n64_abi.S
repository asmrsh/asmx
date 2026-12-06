    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	n64_convert_word;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function n64_convert_word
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
    .globl	n64_convert_word
    .p2align	2
n64_convert_word:                       // @n64_convert_word
// %bb.0:                               // %entry
    mov	x8, x2
    mov	x2, x1
    cbz	x4, .LBB0_5
// %bb.1:                               // %next.6
    cmp	x3, #8
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b.gt	.LBB0_6
// %bb.2:                               // %next.6
    cmp	x3, #7
    b.eq	.LBB0_9
// %bb.3:                               // %next.6
    cmp	x3, #8
    b.ne	.LBB0_11
// %bb.4:                               // %bb.halves
    adrp	x9, n64_reverse_halves
    add	x9, x9, :lo12:n64_reverse_halves
    adrp	x10, n64_half
    add	x10, x10, :lo12:n64_half
    b	.LBB0_10
.LBB0_5:
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    mov	x3, x8
    b	asmx_render
.LBB0_6:                                // %next.6
    cmp	x3, #9
    b.eq	.LBB0_8
// %bb.7:                               // %next.6
    cmp	x3, #11
    b.ne	.LBB0_11
.LBB0_8:                                // %bb.words
    adrp	x9, n64_reverse_words
    add	x9, x9, :lo12:n64_reverse_words
    adrp	x10, n64_word
    add	x10, x10, :lo12:n64_word
    b	.LBB0_10
.LBB0_9:
    adrp	x9, n64_reverse_bytes
    add	x9, x9, :lo12:n64_reverse_bytes
    adrp	x10, n64_byte
    add	x10, x10, :lo12:n64_byte
.LBB0_10:                               // %bb.reversed
    adrp	x11, .LCPI0_0
    adrp	x12, .LCPI0_1
    dup	v0.2d, x10
    adrp	x10, .LCPI0_2
    dup	v3.2d, x9
    adrp	x9, .LCPI0_3
    ldr	q1, [x11, :lo12:.LCPI0_0]
    ldr	q2, [x12, :lo12:.LCPI0_1]
    ldr	q4, [x10, :lo12:.LCPI0_2]
    ldr	q5, [x9, :lo12:.LCPI0_3]
    adrp	x1, n64_reverse_word
    add	x1, x1, :lo12:n64_reverse_word
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x2, #16]
.LBB0_11:                               // %common.ret
    mov	x3, x8
    b	asmx_render
                                        // -- End function
    .def	asmx_receive_n64_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_receive_n64_vector
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_receive_n64_vector
    .p2align	2
asmx_receive_n64_vector:                // @asmx_receive_n64_vector
.seh_proc asmx_receive_n64_vector
// %bb.0:                               // %entry
    sub	sp, sp, #176
    .seh_stackalloc	176
    stp	x19, x20, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x19, 80
    stp	x21, x22, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x21, 96
    stp	x23, x24, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x23, 112
    stp	x25, x26, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x25, 128
    stp	x27, x28, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x27, 144
    str	x30, [sp, #160]                 // 8-byte Spill
    .seh_save_reg	x30, 160
    str	d8, [sp, #168]                  // 8-byte Spill
    .seh_save_freg	d8, 168
    .seh_endprologue
    mov	x24, x0
    mov	x0, x1
    mov	x19, x7
    mov	x22, x6
    mov	x20, x5
    mov	x26, x4
    mov	x23, x3
    mov	x25, x2
    mov	x21, x1
    bl	asmx_is_identifier
    cbz	x0, .LBB1_31
// %bb.1:                               // %next.57
    dup	v0.2d, x23
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    adrp	x10, .LCPI1_2
    adrp	x11, .LCPI1_3
    ldr	q1, [x8, :lo12:.LCPI1_0]
    ldr	q2, [x9, :lo12:.LCPI1_1]
    ldr	q3, [x10, :lo12:.LCPI1_2]
    ldr	q4, [x11, :lo12:.LCPI1_3]
    ldr	x23, [sp, #176]
    ldrb	w22, [x22, #1]
    ldr	x8, [x20, #8]
    stp	q4, q3, [sp]                    // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    mov	w28, #8224                      // =0x2020
    stp	q2, q1, [sp, #32]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	w27, #12320                     // =0x3020
    str	x8, [sp, #72]                   // 8-byte Spill
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    movi	v0.2d, #0000000000000000
    str	d8, [x19, #8192]
    str	d0, [x19, #8200]
    cbz	x26, .LBB1_7
// %bb.2:                               // %bb.parameter
    adrp	x1, n64_named_operand
    add	x1, x1, :lo12:n64_named_operand
    add	x0, x19, x27
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x25
    bl	asmx_render
    mov	x0, x19
    cbz	w22, .LBB1_8
.LBB1_3:                                // %next.6.i
    cmp	x24, #8
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b.gt	.LBB1_9
// %bb.4:                               // %next.6.i
    cmp	x24, #7
    b.eq	.LBB1_12
// %bb.5:                               // %next.6.i
    cmp	x24, #8
    b.ne	.LBB1_14
// %bb.6:                               // %bb.halves.i
    adrp	x8, n64_reverse_halves
    add	x8, x8, :lo12:n64_reverse_halves
    adrp	x9, n64_half
    add	x9, x9, :lo12:n64_half
    b	.LBB1_13
.LBB1_7:                                // %next.76
    adrp	x1, n64_extract_word
    add	x1, x1, :lo12:n64_extract_word
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, x25
    bl	asmx_render
    mov	w8, #12320                      // =0x3020
    mov	x27, x0
    adrp	x1, n64_raw_operand
    add	x1, x1, :lo12:n64_raw_operand
    add	x0, x19, x8
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x27
    mov	w27, #12320                     // =0x3020
    cbnz	w22, .LBB1_3
.LBB1_8:
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b	.LBB1_14
.LBB1_9:                                // %next.6.i
    cmp	x24, #9
    b.eq	.LBB1_11
// %bb.10:                              // %next.6.i
    cmp	x24, #11
    b.ne	.LBB1_14
.LBB1_11:                               // %bb.words.i
    adrp	x8, n64_reverse_words
    add	x8, x8, :lo12:n64_reverse_words
    adrp	x9, n64_word
    add	x9, x9, :lo12:n64_word
    b	.LBB1_13
.LBB1_12:
    adrp	x8, n64_reverse_bytes
    add	x8, x8, :lo12:n64_reverse_bytes
    adrp	x9, n64_byte
    add	x9, x9, :lo12:n64_byte
.LBB1_13:                               // %bb.reversed.i
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, n64_reverse_word
    add	x1, x1, :lo12:n64_reverse_word
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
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
    str	d0, [x19, #8208]
    str	d1, [x19, #8216]
.LBB1_14:                               // %n64_convert_word.exit
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x27
    bl	asmx_render
    movi	v0.2d, #0000000000000000
    mov	x27, x0
    add	x8, x19, #2, lsl #12            // =8192
    adrp	x1, n64_symbol_slot
    add	x1, x1, :lo12:n64_symbol_slot
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x21
    str	d0, [x8]
    bl	asmx_render
    add	x0, x19, x28
    mov	x1, x20
    mov	x2, x23
    bl	asmx_write_register
    cbz	x0, .LBB1_31
// %bb.15:                              // %next.138
    adrp	x1, n64_store_word
    add	x1, x1, :lo12:n64_store_word
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x28
    mov	x0, x27
    str	d8, [x19, #8192]
    bl	asmx_render
    ldr	x1, [sp, #72]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB1_31
// %bb.16:                              // %bb.word.1
    mov	w8, #1                          // =0x1
    str	d8, [x19, #8192]
    str	x8, [x19, #8200]
    cbz	x26, .LBB1_22
// %bb.17:                              // %bb.parameter.1
    mov	w26, #12320                     // =0x3020
    adrp	x1, n64_named_operand
    add	x1, x1, :lo12:n64_named_operand
    add	x0, x19, x26
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x25
    bl	asmx_render
    mov	x0, x19
    cbz	w22, .LBB1_23
.LBB1_18:                               // %next.6.i.1
    cmp	x24, #8
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b.gt	.LBB1_24
// %bb.19:                              // %next.6.i.1
    cmp	x24, #7
    b.eq	.LBB1_27
// %bb.20:                              // %next.6.i.1
    cmp	x24, #8
    b.ne	.LBB1_29
// %bb.21:                              // %bb.halves.i.1
    adrp	x8, n64_reverse_halves
    add	x8, x8, :lo12:n64_reverse_halves
    adrp	x9, n64_half
    add	x9, x9, :lo12:n64_half
    b	.LBB1_28
.LBB1_22:                               // %next.76.1
    adrp	x1, n64_extract_word
    add	x1, x1, :lo12:n64_extract_word
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, x25
    bl	asmx_render
    mov	w26, #12320                     // =0x3020
    mov	x25, x0
    adrp	x1, n64_raw_operand
    add	x1, x1, :lo12:n64_raw_operand
    add	x0, x19, x26
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x25
    cbnz	w22, .LBB1_18
.LBB1_23:
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b	.LBB1_29
.LBB1_24:                               // %next.6.i.1
    cmp	x24, #11
    b.eq	.LBB1_26
// %bb.25:                              // %next.6.i.1
    cmp	x24, #9
    b.ne	.LBB1_29
.LBB1_26:                               // %bb.words.i.1
    adrp	x8, n64_reverse_words
    add	x8, x8, :lo12:n64_reverse_words
    adrp	x9, n64_word
    add	x9, x9, :lo12:n64_word
    b	.LBB1_28
.LBB1_27:
    adrp	x8, n64_reverse_bytes
    add	x8, x8, :lo12:n64_reverse_bytes
    adrp	x9, n64_byte
    add	x9, x9, :lo12:n64_byte
.LBB1_28:                               // %bb.reversed.i.1
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, n64_reverse_word
    add	x1, x1, :lo12:n64_reverse_word
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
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
    str	d0, [x19, #8208]
    str	d1, [x19, #8216]
.LBB1_29:                               // %n64_convert_word.exit.1
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x26
    bl	asmx_render
    mov	x24, x0
    mov	w8, #1                          // =0x1
    add	x9, x19, #2, lsl #12            // =8192
    adrp	x1, n64_symbol_slot
    add	x1, x1, :lo12:n64_symbol_slot
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x21
    str	x8, [x9]
    bl	asmx_render
    add	x0, x19, x28
    mov	x1, x20
    mov	x2, x23
    bl	asmx_write_register
    cbz	x0, .LBB1_31
// %bb.30:                              // %next.138.1
    adrp	x1, n64_store_word
    add	x1, x1, :lo12:n64_store_word
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x28
    mov	x0, x24
    str	d8, [x19, #8192]
    bl	asmx_render
    ldr	x1, [sp, #72]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB1_32
.LBB1_31:
    mov	w0, #1                          // =0x1
.LBB1_32:                               // %common.ret
                                        // kill: def $w0 killed $w0 killed $x0
    .seh_startepilogue
    ldr	d8, [sp, #168]                  // 8-byte Reload
    .seh_save_freg	d8, 168
    ldr	x30, [sp, #160]                 // 8-byte Reload
    .seh_save_reg	x30, 160
    ldp	x27, x28, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x27, 144
    ldp	x25, x26, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x25, 128
    ldp	x23, x24, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x23, 112
    ldp	x21, x22, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x21, 96
    ldp	x19, x20, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x19, 80
    add	sp, sp, #176
    .seh_stackalloc	176
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_send_n64_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_send_n64_vector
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
    .globl	asmx_send_n64_vector
    .p2align	2
asmx_send_n64_vector:                   // @asmx_send_n64_vector
.seh_proc asmx_send_n64_vector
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
    str	d8, [sp, #152]                  // 8-byte Spill
    .seh_save_freg	d8, 152
    .seh_endprologue
    mov	x21, x0
    mov	x0, x1
    mov	x22, x6
    mov	x19, x5
    mov	x20, x4
    mov	x23, x3
    mov	x25, x2
    mov	x24, x1
    bl	asmx_is_identifier
    cbz	x0, .LBB2_2
// %bb.1:                               // %next.180
    movi	v0.2d, #0000000000000000
    mov	w28, #8224                      // =0x2020
    ldrb	w27, [x20, #1]
    ldr	x20, [x23, #8]
    adrp	x1, n64_symbol_slot
    add	x1, x1, :lo12:n64_symbol_slot
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x24
    mov	w26, #12320                     // =0x3020
    str	d0, [x19, #8192]
    bl	asmx_render
    add	x0, x19, x28
    add	x1, x19, x26
    mov	x2, x23
    mov	x3, x22
    bl	asmx_read_operand
    cbz	w0, .LBB2_4
.LBB2_2:
    mov	w0, #1                          // =0x1
.LBB2_3:                                // %common.ret
                                        // kill: def $w0 killed $w0 killed $x0
    .seh_startepilogue
    ldr	d8, [sp, #152]                  // 8-byte Reload
    .seh_save_freg	d8, 152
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
.LBB2_4:                                // %next.214
    adrp	x8, .LCPI2_0
    dup	v0.2d, x25
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q16, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q17, [x9, :lo12:.LCPI2_1]
    ldr	q18, [x10, :lo12:.LCPI2_2]
    ldr	q19, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v16.2d
    ushl	v2.2d, v0.2d, v17.2d
    ushl	v3.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v19.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    movi	v0.2d, #0000000000000000
    str	d8, [x19, #8192]
    str	d0, [x19, #8200]
    cbz	w27, .LBB2_9
// %bb.5:                               // %next.6.i
    cmp	x21, #8
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    add	x25, x19, #2, lsl #12           // =8192
    b.gt	.LBB2_10
// %bb.6:                               // %next.6.i
    cmp	x21, #7
    b.eq	.LBB2_13
// %bb.7:                               // %next.6.i
    cmp	x21, #8
    b.ne	.LBB2_15
// %bb.8:                               // %bb.halves.i
    adrp	x8, n64_reverse_halves
    add	x8, x8, :lo12:n64_reverse_halves
    adrp	x9, n64_half
    add	x9, x9, :lo12:n64_half
    b	.LBB2_14
.LBB2_9:
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    add	x25, x19, #2, lsl #12           // =8192
    b	.LBB2_15
.LBB2_10:                               // %next.6.i
    cmp	x21, #9
    b.eq	.LBB2_12
// %bb.11:                              // %next.6.i
    cmp	x21, #11
    b.ne	.LBB2_15
.LBB2_12:                               // %bb.words.i
    adrp	x8, n64_reverse_words
    add	x8, x8, :lo12:n64_reverse_words
    adrp	x9, n64_word
    add	x9, x9, :lo12:n64_word
    b	.LBB2_14
.LBB2_13:
    adrp	x8, n64_reverse_bytes
    add	x8, x8, :lo12:n64_reverse_bytes
    adrp	x9, n64_byte
    add	x9, x9, :lo12:n64_byte
.LBB2_14:                               // %bb.reversed.i
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, n64_reverse_word
    add	x1, x1, :lo12:n64_reverse_word
    ushl	v2.2d, v0.2d, v16.2d
    ushl	v3.2d, v0.2d, v17.2d
    ushl	v4.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v19.2d
    ushl	v5.2d, v1.2d, v16.2d
    ushl	v6.2d, v1.2d, v17.2d
    ushl	v7.2d, v1.2d, v18.2d
    ushl	v1.2d, v1.2d, v19.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8208]
    str	d1, [x19, #8216]
.LBB2_15:                               // %n64_convert_word.exit
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x26
    mov	x0, x19
    stp	q19, q18, [sp]                  // 32-byte Folded Spill
    stp	q17, q16, [sp, #32]             // 32-byte Folded Spill
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_2
// %bb.16:                              // %next.240
    mov	w8, #1                          // =0x1
    adrp	x1, n64_symbol_slot
    add	x1, x1, :lo12:n64_symbol_slot
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x24
    str	x8, [x25]
    bl	asmx_render
    add	x0, x19, x28
    add	x1, x19, x26
    mov	x2, x23
    mov	x3, x22
    bl	asmx_read_operand
    mov	w8, w0
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB2_3
// %bb.17:                              // %next.214.1
    mov	w8, #1                          // =0x1
    str	d8, [x19, #8192]
    str	x8, [x19, #8200]
    cbz	w27, .LBB2_22
// %bb.18:                              // %next.6.i.1
    cmp	x21, #8
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b.gt	.LBB2_23
// %bb.19:                              // %next.6.i.1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    cmp	x21, #7
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    b.eq	.LBB2_26
// %bb.20:                              // %next.6.i.1
    cmp	x21, #8
    b.ne	.LBB2_28
// %bb.21:                              // %bb.halves.i.1
    adrp	x8, n64_reverse_halves
    add	x8, x8, :lo12:n64_reverse_halves
    adrp	x9, n64_half
    add	x9, x9, :lo12:n64_half
    b	.LBB2_27
.LBB2_22:
    adrp	x1, n64_plain_word
    add	x1, x1, :lo12:n64_plain_word
    b	.LBB2_28
.LBB2_23:                               // %next.6.i.1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    cmp	x21, #11
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    b.eq	.LBB2_25
// %bb.24:                              // %next.6.i.1
    cmp	x21, #9
    b.ne	.LBB2_28
.LBB2_25:                               // %bb.words.i.1
    adrp	x8, n64_reverse_words
    add	x8, x8, :lo12:n64_reverse_words
    adrp	x9, n64_word
    add	x9, x9, :lo12:n64_word
    b	.LBB2_27
.LBB2_26:
    adrp	x8, n64_reverse_bytes
    add	x8, x8, :lo12:n64_reverse_bytes
    adrp	x9, n64_byte
    add	x9, x9, :lo12:n64_byte
.LBB2_27:                               // %bb.reversed.i.1
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, n64_reverse_word
    add	x1, x1, :lo12:n64_reverse_word
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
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
    str	d0, [x19, #8208]
    str	d1, [x19, #8216]
.LBB2_28:                               // %n64_convert_word.exit.1
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x26
    mov	x0, x19
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_2
// %bb.29:                              // %next.240.1
    adrp	x1, n64_pack_words
    add	x1, x1, :lo12:n64_pack_words
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB2_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_n64_parameter;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_n64_parameter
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
    .globl	asmx_n64_parameter
    .p2align	2
asmx_n64_parameter:                     // @asmx_n64_parameter
.seh_proc asmx_n64_parameter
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
    mov	x19, x4
    mov	x21, x3
    mov	x23, x2
    mov	x22, x1
    mov	x20, x0
    add	x24, x4, #2, lsl #12            // =8192
    cbz	x2, .LBB3_4
// %bb.1:                               // %next.275
    adrp	x1, n64_comma
    add	x1, x1, :lo12:n64_comma
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, xzr
    bl	asmx_render
    ldrb	w8, [x21, #2]
    tbz	w8, #0, .LBB3_3
.LBB3_2:                                // %next.290
    adrp	x8, .LCPI3_0
    dup	v0.2d, x23
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, n64_parameter_padding
    add	x1, x1, :lo12:n64_parameter_padding
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x24]
    bl	asmx_render
.LBB3_3:                                // %bb.pair
    adrp	x1, n64_parameter_pair
    add	x1, x1, :lo12:n64_parameter_pair
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x22
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    strb	wzr, [x21, #2]
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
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
.LBB3_4:
    mov	x0, x19
    ldrb	w8, [x21, #2]
    tbnz	w8, #0, .LBB3_2
    b	.LBB3_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_n64_argument;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_n64_argument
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
    .globl	asmx_n64_argument
    .p2align	2
asmx_n64_argument:                      // @asmx_n64_argument
.seh_proc asmx_n64_argument
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x19, x4
    mov	x21, x3
    mov	x22, x1
    mov	x20, x0
    cbz	x2, .LBB4_4
// %bb.1:                               // %next.333
    adrp	x1, n64_comma
    add	x1, x1, :lo12:n64_comma
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, xzr
    bl	asmx_render
    ldrb	w8, [x21, #2]
    tbz	w8, #0, .LBB4_3
.LBB4_2:                                // %next.348
    adrp	x1, n64_argument_padding
    add	x1, x1, :lo12:n64_argument_padding
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
.LBB4_3:                                // %bb.pair
    adrp	x8, .LCPI4_0
    dup	v0.2d, x22
    adrp	x9, .LCPI4_1
    adrp	x10, .LCPI4_2
    ldr	q1, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_3
    ldr	q2, [x9, :lo12:.LCPI4_1]
    ldr	q3, [x10, :lo12:.LCPI4_2]
    ldr	q4, [x8, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, n64_argument_pair
    add	x1, x1, :lo12:n64_argument_pair
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8192]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    strb	wzr, [x21, #2]
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB4_4:
    mov	x0, x19
    ldrb	w8, [x21, #2]
    tbnz	w8, #0, .LBB4_2
    b	.LBB4_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	n64_byte                        // @n64_byte
n64_byte:
    .asciz	"<8 x i8>"

    .globl	n64_half                        // @n64_half
n64_half:
    .asciz	"<4 x i16>"

    .globl	n64_word                        // @n64_word
n64_word:
    .asciz	"<2 x i32>"

    .globl	n64_reverse_bytes               // @n64_reverse_bytes
n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	n64_reverse_halves              // @n64_reverse_halves
n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	n64_reverse_words               // @n64_reverse_words
n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	n64_plain_word                  // @n64_plain_word
n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"

    .globl	n64_reverse_word                // @n64_reverse_word
n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"

    .globl	n64_symbol_slot                 // @n64_symbol_slot
n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	n64_extract_word                // @n64_extract_word
n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"

    .globl	n64_raw_operand                 // @n64_raw_operand
n64_raw_operand:
    .asciz	"%mraw.#0.#1"

    .globl	n64_named_operand               // @n64_named_operand
n64_named_operand:
    .asciz	"#s.#1"

    .globl	n64_store_word                  // @n64_store_word
n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"

    .globl	n64_pack_words                  // @n64_pack_words
n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"

    .globl	n64_comma                       // @n64_comma
n64_comma:
    .asciz	", "

    .globl	n64_parameter_padding           // @n64_parameter_padding
n64_parameter_padding:
    .asciz	"i64 %padding.#0, "

    .globl	n64_argument_padding            // @n64_argument_padding
n64_argument_padding:
    .asciz	"i64 undef, "

    .globl	n64_parameter_pair              // @n64_parameter_pair
n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"

    .globl	n64_argument_pair               // @n64_argument_pair
n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"

