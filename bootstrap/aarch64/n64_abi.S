    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	n64_convert_word,@function
n64_convert_word:                       // @n64_convert_word
    .cfi_startproc
// %bb.0:                               // %entry
    mov	x8, x2
    mov	x2, x1
    adrp	x1, :got:n64_plain_word
    ldr	x1, [x1, :got_lo12:n64_plain_word]
    cbz	x4, .LBB0_10
// %bb.1:                               // %next.6
    cmp	x3, #8
    b.gt	.LBB0_5
// %bb.2:                               // %next.6
    cmp	x3, #7
    b.eq	.LBB0_8
// %bb.3:                               // %next.6
    cmp	x3, #8
    b.ne	.LBB0_10
// %bb.4:                               // %bb.halves
    adrp	x9, :got:n64_reverse_halves
    adrp	x10, :got:n64_half
    ldr	x9, [x9, :got_lo12:n64_reverse_halves]
    ldr	x10, [x10, :got_lo12:n64_half]
    b	.LBB0_9
.LBB0_5:                                // %next.6
    cmp	x3, #9
    b.eq	.LBB0_7
// %bb.6:                               // %next.6
    cmp	x3, #11
    b.ne	.LBB0_10
.LBB0_7:                                // %bb.words
    adrp	x9, :got:n64_reverse_words
    adrp	x10, :got:n64_word
    ldr	x9, [x9, :got_lo12:n64_reverse_words]
    ldr	x10, [x10, :got_lo12:n64_word]
    b	.LBB0_9
.LBB0_8:
    adrp	x9, :got:n64_reverse_bytes
    adrp	x10, :got:n64_byte
    ldr	x9, [x9, :got_lo12:n64_reverse_bytes]
    ldr	x10, [x10, :got_lo12:n64_byte]
.LBB0_9:                                // %bb.reversed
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
    adrp	x1, :got:n64_reverse_word
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ldr	x1, [x1, :got_lo12:n64_reverse_word]
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x2, #16]
.LBB0_10:                               // %common.ret
    mov	x3, x8
    b	asmx_render
.Lfunc_end0:
    .size	n64_convert_word, .Lfunc_end0-n64_convert_word
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_receive_n64_vector,@function
asmx_receive_n64_vector:                // @asmx_receive_n64_vector
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #176
    str	d8, [sp, #64]                   // 8-byte Spill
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
    .cfi_offset b8, -112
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
    mov	w29, #12320                     // =0x3020
    str	x8, [sp, #72]                   // 8-byte Spill
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    movi	v0.2d, #0000000000000000
    str	d8, [x19, #8192]
    str	d0, [x19, #8200]
    cbz	x26, .LBB1_3
// %bb.2:                               // %bb.parameter
    adrp	x1, :got:n64_named_operand
    add	x0, x19, x29
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:n64_named_operand]
    mov	x3, x25
    bl	asmx_render
    mov	x0, x19
    b	.LBB1_4
.LBB1_3:                                // %next.76
    adrp	x1, :got:n64_extract_word
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:n64_extract_word]
    mov	x3, x25
    bl	asmx_render
    adrp	x1, :got:n64_raw_operand
    mov	x27, x0
    add	x0, x19, x29
    ldr	x1, [x1, :got_lo12:n64_raw_operand]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x27
.LBB1_4:                                // %bb.convert
    adrp	x1, :got:n64_plain_word
    ldr	x1, [x1, :got_lo12:n64_plain_word]
    cbz	w22, .LBB1_14
// %bb.5:                               // %next.6.i
    cmp	x24, #8
    b.gt	.LBB1_9
// %bb.6:                               // %next.6.i
    cmp	x24, #7
    b.eq	.LBB1_12
// %bb.7:                               // %next.6.i
    cmp	x24, #8
    b.ne	.LBB1_14
// %bb.8:                               // %bb.halves.i
    adrp	x8, :got:n64_reverse_halves
    adrp	x9, :got:n64_half
    ldr	x8, [x8, :got_lo12:n64_reverse_halves]
    ldr	x9, [x9, :got_lo12:n64_half]
    b	.LBB1_13
.LBB1_9:                                // %next.6.i
    cmp	x24, #9
    b.eq	.LBB1_11
// %bb.10:                              // %next.6.i
    cmp	x24, #11
    b.ne	.LBB1_14
.LBB1_11:                               // %bb.words.i
    adrp	x8, :got:n64_reverse_words
    adrp	x9, :got:n64_word
    ldr	x8, [x8, :got_lo12:n64_reverse_words]
    ldr	x9, [x9, :got_lo12:n64_word]
    b	.LBB1_13
.LBB1_12:
    adrp	x8, :got:n64_reverse_bytes
    adrp	x9, :got:n64_byte
    ldr	x8, [x8, :got_lo12:n64_reverse_bytes]
    ldr	x9, [x9, :got_lo12:n64_byte]
.LBB1_13:                               // %bb.reversed.i
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, :got:n64_reverse_word
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    ldr	x1, [x1, :got_lo12:n64_reverse_word]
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
    add	x3, x19, x29
    bl	asmx_render
    movi	v0.2d, #0000000000000000
    add	x8, x19, #2, lsl #12            // =8192
    adrp	x1, :got:n64_symbol_slot
    mov	x27, x0
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x21
    str	d0, [x8]
    ldr	x1, [x1, :got_lo12:n64_symbol_slot]
    bl	asmx_render
    add	x0, x19, x28
    mov	x1, x20
    mov	x2, x23
    bl	asmx_write_register
    cbz	x0, .LBB1_31
// %bb.15:                              // %next.138
    str	d8, [x19, #8192]
    adrp	x1, :got:n64_store_word
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:n64_store_word]
    add	x3, x19, x28
    mov	x0, x27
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
    cbz	x26, .LBB1_18
// %bb.17:                              // %bb.parameter.1
    adrp	x1, :got:n64_named_operand
    add	x0, x19, x29
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:n64_named_operand]
    mov	x3, x25
    bl	asmx_render
    mov	x0, x19
    b	.LBB1_19
.LBB1_18:                               // %next.76.1
    adrp	x1, :got:n64_extract_word
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:n64_extract_word]
    mov	x3, x25
    bl	asmx_render
    adrp	x1, :got:n64_raw_operand
    mov	x25, x0
    add	x0, x19, x29
    ldr	x1, [x1, :got_lo12:n64_raw_operand]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x25
.LBB1_19:                               // %bb.convert.1
    adrp	x1, :got:n64_plain_word
    ldr	x1, [x1, :got_lo12:n64_plain_word]
    cbz	w22, .LBB1_29
// %bb.20:                              // %next.6.i.1
    cmp	x24, #8
    b.gt	.LBB1_24
// %bb.21:                              // %next.6.i.1
    cmp	x24, #7
    b.eq	.LBB1_27
// %bb.22:                              // %next.6.i.1
    cmp	x24, #8
    b.ne	.LBB1_29
// %bb.23:                              // %bb.halves.i.1
    adrp	x8, :got:n64_reverse_halves
    adrp	x9, :got:n64_half
    ldr	x8, [x8, :got_lo12:n64_reverse_halves]
    ldr	x9, [x9, :got_lo12:n64_half]
    b	.LBB1_28
.LBB1_24:                               // %next.6.i.1
    cmp	x24, #11
    b.eq	.LBB1_26
// %bb.25:                              // %next.6.i.1
    cmp	x24, #9
    b.ne	.LBB1_29
.LBB1_26:                               // %bb.words.i.1
    adrp	x8, :got:n64_reverse_words
    adrp	x9, :got:n64_word
    ldr	x8, [x8, :got_lo12:n64_reverse_words]
    ldr	x9, [x9, :got_lo12:n64_word]
    b	.LBB1_28
.LBB1_27:
    adrp	x8, :got:n64_reverse_bytes
    adrp	x9, :got:n64_byte
    ldr	x8, [x8, :got_lo12:n64_reverse_bytes]
    ldr	x9, [x9, :got_lo12:n64_byte]
.LBB1_28:                               // %bb.reversed.i.1
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, :got:n64_reverse_word
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    ldr	x1, [x1, :got_lo12:n64_reverse_word]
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
    add	x3, x19, x29
    bl	asmx_render
    mov	w8, #1                          // =0x1
    add	x9, x19, #2, lsl #12            // =8192
    adrp	x1, :got:n64_symbol_slot
    str	x8, [x9]
    mov	x24, x0
    add	x0, x19, x28
    ldr	x1, [x1, :got_lo12:n64_symbol_slot]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x21
    bl	asmx_render
    add	x0, x19, x28
    mov	x1, x20
    mov	x2, x23
    bl	asmx_write_register
    cbz	x0, .LBB1_31
// %bb.30:                              // %next.138.1
    str	d8, [x19, #8192]
    adrp	x1, :got:n64_store_word
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:n64_store_word]
    add	x3, x19, x28
    mov	x0, x24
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
    ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
                                        // kill: def $w0 killed $w0 killed $x0
    ldr	d8, [sp, #64]                   // 8-byte Reload
    ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #176
    ret
.Lfunc_end1:
    .size	asmx_receive_n64_vector, .Lfunc_end1-asmx_receive_n64_vector
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_send_n64_vector,@function
asmx_send_n64_vector:                   // @asmx_send_n64_vector
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #176
    str	d8, [sp, #64]                   // 8-byte Spill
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
    .cfi_offset b8, -112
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
    ldrb	w27, [x20, #1]
    ldr	x20, [x23, #8]
    adrp	x1, :got:n64_symbol_slot
    mov	w28, #8224                      // =0x2020
    add	x2, x19, #2, lsl #12            // =8192
    add	x0, x19, x28
    mov	x3, x24
    add	x29, x19, #2, lsl #12           // =8192
    mov	w26, #12320                     // =0x3020
    str	d0, [x19, #8192]
    ldr	x1, [x1, :got_lo12:n64_symbol_slot]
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
    ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
                                        // kill: def $w0 killed $w0 killed $x0
    ldr	d8, [sp, #64]                   // 8-byte Reload
    ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #176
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
    adrp	x1, :got:n64_plain_word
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
    ldr	x1, [x1, :got_lo12:n64_plain_word]
    cbz	w27, .LBB2_14
// %bb.5:                               // %next.6.i
    cmp	x21, #8
    b.gt	.LBB2_9
// %bb.6:                               // %next.6.i
    cmp	x21, #7
    b.eq	.LBB2_12
// %bb.7:                               // %next.6.i
    cmp	x21, #8
    b.ne	.LBB2_14
// %bb.8:                               // %bb.halves.i
    adrp	x8, :got:n64_reverse_halves
    adrp	x9, :got:n64_half
    ldr	x8, [x8, :got_lo12:n64_reverse_halves]
    ldr	x9, [x9, :got_lo12:n64_half]
    b	.LBB2_13
.LBB2_9:                                // %next.6.i
    cmp	x21, #9
    b.eq	.LBB2_11
// %bb.10:                              // %next.6.i
    cmp	x21, #11
    b.ne	.LBB2_14
.LBB2_11:                               // %bb.words.i
    adrp	x8, :got:n64_reverse_words
    adrp	x9, :got:n64_word
    ldr	x8, [x8, :got_lo12:n64_reverse_words]
    ldr	x9, [x9, :got_lo12:n64_word]
    b	.LBB2_13
.LBB2_12:
    adrp	x8, :got:n64_reverse_bytes
    adrp	x9, :got:n64_byte
    ldr	x8, [x8, :got_lo12:n64_reverse_bytes]
    ldr	x9, [x9, :got_lo12:n64_byte]
.LBB2_13:                               // %bb.reversed.i
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, :got:n64_reverse_word
    ldr	x1, [x1, :got_lo12:n64_reverse_word]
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
.LBB2_14:                               // %n64_convert_word.exit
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
// %bb.15:                              // %next.240
    mov	w8, #1                          // =0x1
    adrp	x1, :got:n64_symbol_slot
    add	x0, x19, x28
    str	x8, [x29]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:n64_symbol_slot]
    bl	asmx_render
    add	x0, x19, x28
    add	x1, x19, x26
    mov	x2, x23
    mov	x3, x22
    bl	asmx_read_operand
    mov	w8, w0
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB2_3
// %bb.16:                              // %next.214.1
    mov	w8, #1                          // =0x1
    str	d8, [x19, #8192]
    adrp	x1, :got:n64_plain_word
    str	x8, [x19, #8200]
    ldr	x1, [x1, :got_lo12:n64_plain_word]
    cbz	w27, .LBB2_26
// %bb.17:                              // %next.6.i.1
    cmp	x21, #8
    b.gt	.LBB2_21
// %bb.18:                              // %next.6.i.1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    cmp	x21, #7
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    b.eq	.LBB2_24
// %bb.19:                              // %next.6.i.1
    cmp	x21, #8
    b.ne	.LBB2_26
// %bb.20:                              // %bb.halves.i.1
    adrp	x8, :got:n64_reverse_halves
    adrp	x9, :got:n64_half
    ldr	x8, [x8, :got_lo12:n64_reverse_halves]
    ldr	x9, [x9, :got_lo12:n64_half]
    b	.LBB2_25
.LBB2_21:                               // %next.6.i.1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    cmp	x21, #11
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    b.eq	.LBB2_23
// %bb.22:                              // %next.6.i.1
    cmp	x21, #9
    b.ne	.LBB2_26
.LBB2_23:                               // %bb.words.i.1
    adrp	x8, :got:n64_reverse_words
    adrp	x9, :got:n64_word
    ldr	x8, [x8, :got_lo12:n64_reverse_words]
    ldr	x9, [x9, :got_lo12:n64_word]
    b	.LBB2_25
.LBB2_24:
    adrp	x8, :got:n64_reverse_bytes
    adrp	x9, :got:n64_byte
    ldr	x8, [x8, :got_lo12:n64_reverse_bytes]
    ldr	x9, [x9, :got_lo12:n64_byte]
.LBB2_25:                               // %bb.reversed.i.1
    dup	v0.2d, x9
    dup	v1.2d, x8
    adrp	x1, :got:n64_reverse_word
    ldr	x1, [x1, :got_lo12:n64_reverse_word]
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
.LBB2_26:                               // %n64_convert_word.exit.1
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x26
    mov	x0, x19
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_2
// %bb.27:                              // %next.240.1
    adrp	x1, :got:n64_pack_words
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:n64_pack_words]
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB2_3
.Lfunc_end2:
    .size	asmx_send_n64_vector, .Lfunc_end2-asmx_send_n64_vector
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_n64_parameter,@function
asmx_n64_parameter:                     // @asmx_n64_parameter
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-64]!                // 8-byte Folded Spill
    stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w30, -64
    mov	x19, x4
    mov	x21, x3
    mov	x23, x2
    mov	x22, x1
    mov	x20, x0
    add	x24, x4, #2, lsl #12            // =8192
    cbz	x2, .LBB3_4
// %bb.1:                               // %next.275
    adrp	x1, :got:n64_comma
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:n64_comma]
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
    adrp	x1, :got:n64_parameter_padding
    add	x2, x19, #2, lsl #12            // =8192
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x24]
    ldr	x1, [x1, :got_lo12:n64_parameter_padding]
    bl	asmx_render
.LBB3_3:                                // %bb.pair
    adrp	x1, :got:n64_parameter_pair
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x22
    ldr	x1, [x1, :got_lo12:n64_parameter_pair]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    strb	wzr, [x21, #2]
    bl	fputs
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    cmn	w0, #1
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    cset	w0, eq
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.LBB3_4:
    mov	x0, x19
    ldrb	w8, [x21, #2]
    tbnz	w8, #0, .LBB3_2
    b	.LBB3_3
.Lfunc_end3:
    .size	asmx_n64_parameter, .Lfunc_end3-asmx_n64_parameter
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_n64_argument,@function
asmx_n64_argument:                      // @asmx_n64_argument
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    mov	x19, x4
    mov	x21, x3
    mov	x22, x1
    mov	x20, x0
    cbz	x2, .LBB4_4
// %bb.1:                               // %next.333
    adrp	x1, :got:n64_comma
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:n64_comma]
    mov	x3, xzr
    bl	asmx_render
    ldrb	w8, [x21, #2]
    tbz	w8, #0, .LBB4_3
.LBB4_2:                                // %next.348
    adrp	x1, :got:n64_argument_padding
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:n64_argument_padding]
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
    adrp	x1, :got:n64_argument_pair
    add	x2, x19, #2, lsl #12            // =8192
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8192]
    ldr	x1, [x1, :got_lo12:n64_argument_pair]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    strb	wzr, [x21, #2]
    bl	fputs
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    cmn	w0, #1
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    cset	w0, eq
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.LBB4_4:
    mov	x0, x19
    ldrb	w8, [x21, #2]
    tbnz	w8, #0, .LBB4_2
    b	.LBB4_3
.Lfunc_end4:
    .size	asmx_n64_argument, .Lfunc_end4-asmx_n64_argument
    .cfi_endproc
                                        // -- End function
    .type	n64_byte,@object                // @n64_byte
    .section	.rodata,"a",@progbits
    .globl	n64_byte
n64_byte:
    .asciz	"<8 x i8>"
    .size	n64_byte, 9

    .type	n64_half,@object                // @n64_half
    .globl	n64_half
n64_half:
    .asciz	"<4 x i16>"
    .size	n64_half, 10

    .type	n64_word,@object                // @n64_word
    .globl	n64_word
n64_word:
    .asciz	"<2 x i32>"
    .size	n64_word, 10

    .type	n64_reverse_bytes,@object       // @n64_reverse_bytes
    .globl	n64_reverse_bytes
n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_bytes, 67

    .type	n64_reverse_halves,@object      // @n64_reverse_halves
    .globl	n64_reverse_halves
n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	n64_reverse_halves, 39

    .type	n64_reverse_words,@object       // @n64_reverse_words
    .globl	n64_reverse_words
n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	n64_reverse_words, 25

    .type	n64_plain_word,@object          // @n64_plain_word
    .globl	n64_plain_word
n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"
    .size	n64_plain_word, 32

    .type	n64_reverse_word,@object        // @n64_reverse_word
    .globl	n64_reverse_word
n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"
    .size	n64_reverse_word, 145

    .type	n64_symbol_slot,@object         // @n64_symbol_slot
    .globl	n64_symbol_slot
n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	n64_symbol_slot, 15

    .type	n64_extract_word,@object        // @n64_extract_word
    .globl	n64_extract_word
n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"
    .size	n64_extract_word, 50

    .type	n64_raw_operand,@object         // @n64_raw_operand
    .globl	n64_raw_operand
n64_raw_operand:
    .asciz	"%mraw.#0.#1"
    .size	n64_raw_operand, 12

    .type	n64_named_operand,@object       // @n64_named_operand
    .globl	n64_named_operand
n64_named_operand:
    .asciz	"#s.#1"
    .size	n64_named_operand, 6

    .type	n64_store_word,@object          // @n64_store_word
    .globl	n64_store_word
n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"
    .size	n64_store_word, 37

    .type	n64_pack_words,@object          // @n64_pack_words
    .globl	n64_pack_words
n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"
    .size	n64_pack_words, 142

    .type	n64_comma,@object               // @n64_comma
    .globl	n64_comma
n64_comma:
    .asciz	", "
    .size	n64_comma, 3

    .type	n64_parameter_padding,@object   // @n64_parameter_padding
    .globl	n64_parameter_padding
n64_parameter_padding:
    .asciz	"i64 %padding.#0, "
    .size	n64_parameter_padding, 18

    .type	n64_argument_padding,@object    // @n64_argument_padding
    .globl	n64_argument_padding
n64_argument_padding:
    .asciz	"i64 undef, "
    .size	n64_argument_padding, 12

    .type	n64_parameter_pair,@object      // @n64_parameter_pair
    .globl	n64_parameter_pair
n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"
    .size	n64_parameter_pair, 37

    .type	n64_argument_pair,@object       // @n64_argument_pair
    .globl	n64_argument_pair
n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"
    .size	n64_argument_pair, 45

    .section	".note.GNU-stack","",@progbits
