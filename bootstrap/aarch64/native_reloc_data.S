    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function native_reloc_target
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
    .globl	native_reloc_target
    .p2align	2
    .type	native_reloc_target,@function
native_reloc_target:                    // @native_reloc_target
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
    ldr	x8, [x0, #136]
    ldr	x22, [x8, #8]
    cbz	x22, .LBB0_12
// %bb.1:                               // %next.8
    mov	x21, x1
    adrp	x1, :got:reloc_x32
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:reloc_x32]
    mov	x0, x22
    mov	x20, x2
    bl	strstr
    cbnz	x0, .LBB0_3
// %bb.2:                               // %next.18
    adrp	x1, :got:reloc_ilp32
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:reloc_ilp32]
    bl	strstr
    cbz	x0, .LBB0_4
.LBB0_3:                                // %bb.incompatible
    adrp	x8, :got:reloc_wrong_target32_be
    adrp	x9, :got:reloc_wrong_target32_le
    adrp	x10, :got:reloc_wrong_target_be
    adrp	x11, :got:reloc_wrong_target
    ldr	x8, [x8, :got_lo12:reloc_wrong_target32_be]
    ldr	x9, [x9, :got_lo12:reloc_wrong_target32_le]
    ldr	x10, [x10, :got_lo12:reloc_wrong_target_be]
    ldr	x11, [x11, :got_lo12:reloc_wrong_target]
    cmp	x20, #0
    csel	x8, x9, x8, eq
    mov	x0, xzr
    csel	x9, x11, x10, eq
    cmp	x21, #8
    adrp	x10, .LCPI0_3
    csel	x8, x9, x8, eq
    adrp	x9, .LCPI0_1
    ldr	q4, [x10, :lo12:.LCPI0_3]
    dup	v0.2d, x8
    adrp	x8, .LCPI0_0
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_2
    ldr	q3, [x8, :lo12:.LCPI0_2]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #152]
    b	.LBB0_13
.LBB0_4:                                // %next.26
    adrp	x8, :got:reloc_targets32_be
    adrp	x9, :got:reloc_targets32_le
    adrp	x10, :got:reloc_targets64_be
    adrp	x11, :got:reloc_targets64_le
    ldr	x8, [x8, :got_lo12:reloc_targets32_be]
    ldr	x9, [x9, :got_lo12:reloc_targets32_le]
    ldr	x10, [x10, :got_lo12:reloc_targets64_be]
    ldr	x11, [x11, :got_lo12:reloc_targets64_le]
    cmp	x20, #0
    csel	x8, x9, x8, eq
    csel	x9, x11, x10, eq
    cmp	x21, #8
    csel	x23, x9, x8, eq
    ldrb	w8, [x23]
    cbnz	w8, .LBB0_10
.LBB0_5:                                // %next.75.preheader
    adrp	x23, :got:reloc_other_targets
    ldr	x23, [x23, :got_lo12:reloc_other_targets]
.LBB0_6:                                // %next.75
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	strlen
    mov	x24, x0
    mov	x0, x22
    mov	x1, x23
    mov	x2, x24
    bl	strncmp
    cbz	w0, .LBB0_3
// %bb.7:                               // %next.87
                                        //   in Loop: Header=BB0_6 Depth=1
    add	x23, x23, x24
    ldrb	w8, [x23, #1]!
    cbnz	w8, .LBB0_6
// %bb.8:
    mov	x0, xzr
    b	.LBB0_13
.LBB0_9:                                // %bb.advance
                                        //   in Loop: Header=BB0_10 Depth=1
    add	x23, x23, x24
    ldrb	w8, [x23, #1]!
    cbz	w8, .LBB0_5
.LBB0_10:                               // %next.46
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	strlen
    mov	x24, x0
    mov	x0, x22
    mov	x1, x23
    mov	x2, x24
    bl	strncmp
    cbnz	w0, .LBB0_9
// %bb.11:                              // %next.58
                                        //   in Loop: Header=BB0_10 Depth=1
    ldrb	w8, [x22, x24]
    cmp	w8, #45
    b.ne	.LBB0_9
.LBB0_12:
    mov	w0, #1                          // =0x1
.LBB0_13:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	native_reloc_target, .Lfunc_end0-native_reloc_target
    .cfi_endproc
                                        // -- End function
    .globl	native_reloc_write              // -- Begin function native_reloc_write
    .p2align	2
    .type	native_reloc_write,@function
native_reloc_write:                     // @native_reloc_write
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
.Lfunc_end1:
    .size	native_reloc_write, .Lfunc_end1-native_reloc_write
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function native_reloc_symbol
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
    .globl	native_reloc_symbol
    .p2align	2
    .type	native_reloc_symbol,@function
native_reloc_symbol:                    // @native_reloc_symbol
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
    cmp	x7, #8
    mov	w8, #12                         // =0xc
    mov	w9, #4                          // =0x4
    csel	x8, x9, x8, eq
    ldrb	w8, [x8, x0]
    and	w25, w8, #0xf
    cmp	w25, #6
    b.eq	.LBB2_16
// %bb.1:                               // %next.146
    ldr	x19, [sp, #96]
    cmp	x7, #8
    mov	w8, #14                         // =0xe
    mov	w9, #6                          // =0x6
    mov	x21, x1
    mov	x20, x2
    mov	x27, x3
    csel	x1, x9, x8, eq
    mov	w2, #2                          // =0x2
    mov	x3, x19
    mov	x23, x4
    mov	x26, x5
    mov	x24, x6
    mov	x28, x7
    mov	x22, x0
    bl	asmx_elf_word
    cmp	x0, x23
    b.hs	.LBB2_16
// %bb.2:                               // %next.161
    cmp	w25, #3
    b.ne	.LBB2_6
// %bb.3:                               // %bb.anonymous
    ldrb	w8, [x0, x27]
    mov	x20, x0
    mov	w0, #1                          // =0x1
    cbz	w8, .LBB2_17
// %bb.4:                               // %bb.anonymous
    cmp	w8, #3
    b.eq	.LBB2_17
// %bb.5:                               // %next.249
    ldr	x21, [x24, #24]!
    mov	x0, x22
    mov	x1, x28
    mov	x2, x28
    mov	x3, x19
    bl	asmx_elf_word
    adrp	x9, .LCPI2_0
    dup	v0.2d, x20
    adrp	x10, .LCPI2_1
    adrp	x11, .LCPI2_2
    ldr	q1, [x9, :lo12:.LCPI2_0]
    adrp	x9, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    ldr	q3, [x11, :lo12:.LCPI2_2]
    ldr	q4, [x9, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x8, x24
    add	x19, x0, x21
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    stur	d0, [x24, #-8]
    b	.LBB2_20
.LBB2_6:                                // %next.165
    mov	x23, x0
    mov	x0, x22
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x3, x19
    bl	asmx_elf_word
    cbz	x0, .LBB2_16
// %bb.7:                               // %next.174
    mov	x2, x0
    mov	x0, x21
    mov	x1, x20
    bl	asmx_elf_string
    cbz	x0, .LBB2_16
// %bb.8:                               // %next.183
    mov	x19, x0
    bl	asmx_is_data_name
    cbz	x0, .LBB2_16
// %bb.9:                               // %next.188
    cbz	x23, .LBB2_13
// %bb.10:                              // %next.190
    ldrb	w8, [x23, x27]
    cmp	w8, #3
    b.eq	.LBB2_16
// %bb.11:                              // %next.190
    cbnz	w8, .LBB2_18
// %bb.12:                              // %next.195
    ldr	x1, [x26, #144]
    mov	x0, x19
    bl	asmx_get_native_signature
    cbnz	x0, .LBB2_15
    b	.LBB2_16
.LBB2_13:                               // %bb.external
    ldr	x20, [x26, #144]
    mov	x0, x19
    mov	x1, x20
    bl	asmx_find_native_external_data
    mov	x8, x24
    cbnz	x0, .LBB2_19
// %bb.14:                              // %next.217
    mov	x0, x19
    mov	x1, x20
    bl	asmx_get_native_signature
    cbz	x0, .LBB2_16
.LBB2_15:                               // %next.204
    ldr	x9, [x24, #24]
    mov	x8, x24
    cbz	x9, .LBB2_19
.LBB2_16:
    mov	w0, #1                          // =0x1
.LBB2_17:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB2_18:                               // %next.232
    cmp	w25, #1
    mov	x8, x24
    b.hi	.LBB2_16
.LBB2_19:                               // %bb.named
    add	x8, x8, #8
.LBB2_20:                               // %common.ret.sink.split
    adrp	x9, .LCPI2_0
    dup	v0.2d, x19
    adrp	x10, .LCPI2_1
    adrp	x11, .LCPI2_2
    ldr	q1, [x9, :lo12:.LCPI2_0]
    adrp	x9, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    ldr	q3, [x11, :lo12:.LCPI2_2]
    ldr	q4, [x9, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, xzr
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8]
    b	.LBB2_17
.Lfunc_end2:
    .size	native_reloc_symbol, .Lfunc_end2-native_reloc_symbol
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function native_reloc_unpack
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
    .globl	native_reloc_unpack
    .p2align	2
    .type	native_reloc_unpack,@function
native_reloc_unpack:                    // @native_reloc_unpack
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #304
    stp	x29, x30, [sp, #208]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #224]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #240]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #256]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #272]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #288]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 304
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
    cmp	x7, #8
    ldr	x23, [x1, #120]
    mov	w8, #16                         // =0x10
    mov	w9, #24                         // =0x18
    mov	w10, #255                       // =0xff
    mov	w11, #-1                        // =0xffffffff
    mov	w12, #8                         // =0x8
    mov	w13, #32                        // =0x20
    csel	x24, x9, x8, eq
    csel	x9, x11, x10, eq
    csel	x8, x13, x12, eq
    stp	x4, x6, [sp, #192]              // 16-byte Folded Spill
    stp	x2, x3, [sp, #176]              // 16-byte Folded Spill
    stp	x8, x9, [sp, #24]               // 16-byte Folded Spill
    cbz	x23, .LBB3_13
// %bb.1:                               // %next.339.lr.ph
    ldp	x26, x10, [sp, #304]
    mov	x19, x7
    ldp	x8, x9, [x1, #192]
    mov	x21, x5
    ldr	x27, [x1, #152]
    mov	x25, x0
    mov	x22, xzr
    stp	x9, x10, [sp, #160]             // 16-byte Folded Spill
    ldp	x11, x9, [x1, #272]
    lsl	x10, x7, #1
    add	x8, x8, x0
    str	x9, [sp, #136]                  // 8-byte Spill
    adrp	x9, .LCPI3_0
    ldr	q0, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_1
    stp	x11, x10, [sp, #144]            // 16-byte Folded Spill
    ldp	x11, x20, [x1, #32]
    ldr	x10, [x1, #112]
    str	q0, [sp, #112]                  // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI3_1]
    adrp	x9, .LCPI3_2
    add	x28, x10, x0
    str	q0, [sp, #96]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI3_2]
    adrp	x9, .LCPI3_3
    str	q0, [sp, #80]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI3_3]
    ldr	x9, [x1, #88]
    stp	x8, x9, [sp, #48]               // 16-byte Folded Spill
    add	x8, x11, x0
    str	q0, [sp, #64]                   // 16-byte Spill
    str	x8, [sp, #40]                   // 8-byte Spill
.LBB3_2:                                // %next.339
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x28
    mov	x1, xzr
    mov	x2, x19
    mov	x3, x26
    bl	asmx_elf_word
    cmp	x0, x22
    b.lo	.LBB3_14
// %bb.3:                               // %next.339
                                        //   in Loop: Header=BB3_2 Depth=1
    mov	x29, x0
    cmp	x20, x0
    b.lo	.LBB3_14
// %bb.4:                               // %next.339
                                        //   in Loop: Header=BB3_2 Depth=1
    sub	x8, x20, x29
    mov	w0, #1                          // =0x1
    cmp	x8, x19
    b.lo	.LBB3_15
// %bb.5:                               // %next.365
                                        //   in Loop: Header=BB3_2 Depth=1
    ldr	x8, [sp, #168]                  // 8-byte Reload
    cbz	x8, .LBB3_7
// %bb.6:                               // %bb.reversed_info
                                        //   in Loop: Header=BB3_2 Depth=1
    mov	x0, x28
    mov	w1, #8                          // =0x8
    mov	w2, #4                          // =0x4
    mov	x3, xzr
    bl	asmx_elf_word
    mov	x22, x0
    mov	x0, x28
    mov	w1, #12                         // =0xc
    mov	w2, #4                          // =0x4
    mov	w3, #1                          // =0x1
    bl	asmx_elf_word
    b	.LBB3_8
.LBB3_7:                                // %next.367
                                        //   in Loop: Header=BB3_2 Depth=1
    mov	x0, x28
    mov	x1, x19
    mov	x2, x19
    mov	x3, x26
    bl	asmx_elf_word
    ldp	x9, x8, [sp, #24]               // 16-byte Folded Reload
    lsr	x22, x0, x9
    and	x0, x0, x8
.LBB3_8:                                // %bb.validate
                                        //   in Loop: Header=BB3_2 Depth=1
    ldr	x8, [sp, #200]                  // 8-byte Reload
    cmp	x0, x8
    b.ne	.LBB3_14
// %bb.9:                               // %next.399
                                        //   in Loop: Header=BB3_2 Depth=1
    mul	x22, x22, x24
    ldr	x8, [sp, #160]                  // 8-byte Reload
    subs	x8, x8, x22
    b.ls	.LBB3_14
// %bb.10:                              // %next.399
                                        //   in Loop: Header=BB3_2 Depth=1
    cmp	x8, x24
    mov	w0, #1                          // =0x1
    b.lo	.LBB3_15
// %bb.11:                              // %next.415
                                        //   in Loop: Header=BB3_2 Depth=1
    ldr	x8, [sp, #56]                   // 8-byte Reload
    mov	x2, x19
    mov	x3, x26
    cmp	x8, #9
    ldr	x8, [sp, #40]                   // 8-byte Reload
    csel	x0, x8, x28, eq
    ldr	x8, [sp, #152]                  // 8-byte Reload
    csel	x1, x29, x8, eq
    bl	asmx_elf_word
    sxtw	x8, w0
    cmp	x19, #8
    dup	v0.2d, x29
    ldp	q6, q5, [sp, #96]               // 32-byte Folded Reload
    ldr	x5, [sp, #192]                  // 8-byte Reload
    csel	x8, x0, x8, eq
    ldp	q16, q7, [sp, #64]              // 32-byte Folded Reload
    dup	v1.2d, x8
    ldr	x8, [sp, #48]                   // 8-byte Reload
    mov	x6, x21
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    mov	x7, x19
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    add	x0, x8, x22
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    ldp	x2, x8, [sp, #136]              // 16-byte Folded Reload
    uzp1	v3.4s, v6.4s, v5.4s
    ldp	x4, x3, [sp, #176]              // 16-byte Folded Reload
    uzp1	v1.4s, v1.4s, v7.4s
    add	x1, x8, x25
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x21]
    str	d1, [x21, #24]
    str	x26, [sp]
    bl	native_reloc_symbol
    cbnz	x0, .LBB3_14
// %bb.12:                              // %next.468
                                        //   in Loop: Header=BB3_2 Depth=1
    subs	x23, x23, x27
    add	x22, x29, x19
    add	x28, x28, x27
    add	x21, x21, #32
    b.ne	.LBB3_2
.LBB3_13:
    mov	x0, xzr
    b	.LBB3_15
.LBB3_14:
    mov	w0, #1                          // =0x1
.LBB3_15:                               // %common.ret
    ldp	x20, x19, [sp, #288]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #272]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #256]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #240]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #224]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #208]            // 16-byte Folded Reload
    add	sp, sp, #304
    ret
.Lfunc_end3:
    .size	native_reloc_unpack, .Lfunc_end3-native_reloc_unpack
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function native_reloc_list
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
    .globl	native_reloc_list
    .p2align	2
    .type	native_reloc_list,@function
native_reloc_list:                      // @native_reloc_list
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #160
    stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 160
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
    adrp	x10, .LCPI4_0
    adrp	x8, :got:reloc_bytes_value
    adrp	x9, :got:reloc_bytes_type
    ldr	q0, [x10, :lo12:.LCPI4_0]
    adrp	x11, .LCPI4_1
    ldr	x8, [x8, :got_lo12:reloc_bytes_value]
    ldr	x9, [x9, :got_lo12:reloc_bytes_type]
    adrp	x10, .LCPI4_2
    cmp	x6, #0
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x11, :lo12:.LCPI4_1]
    mov	x19, x7
    mov	x20, x6
    mov	x21, x5
    mov	x22, x4
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI4_2]
    adrp	x10, .LCPI4_3
    mov	x23, x3
    mov	x24, x2
    mov	x25, x1
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI4_3]
    mov	x26, x0
    mov	x29, xzr
    csel	x27, x9, x8, eq
    str	q0, [sp]                        // 16-byte Spill
    mov	x8, x24
    cbz	x22, .LBB4_2
.LBB4_1:                                // %next.493
    ldr	x8, [x23]
.LBB4_2:                                // %bb.chunk
                                        // =>This Inner Loop Header: Depth=1
    sub	x28, x8, x29
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    dup	v0.2d, x28
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    add	x2, x21, #2, lsl #12            // =8192
    mov	x0, x21
    mov	x1, x27
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #8192]
    bl	asmx_render
    mov	x0, x21
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_10
// %bb.3:                               // %next.525
                                        //   in Loop: Header=BB4_2 Depth=1
    cbz	x20, .LBB4_7
// %bb.4:                               // %next.527
                                        //   in Loop: Header=BB4_2 Depth=1
    add	x1, x29, x25
    mov	x0, x26
    mov	x2, x28
    mov	x3, x21
    bl	asmx_emit_native_hex
    cbz	x22, .LBB4_11
// %bb.5:                               // %next.527
                                        //   in Loop: Header=BB4_2 Depth=1
    cbnz	x0, .LBB4_11
// %bb.6:                               // %bb.pointer_value
                                        //   in Loop: Header=BB4_2 Depth=1
    add	x8, x23, #24
    ldp	q5, q4, [sp, #32]               // 32-byte Folded Reload
    ld1r	{ v0.2d }, [x8]
    ldp	q7, q6, [sp]                    // 32-byte Folded Reload
    add	x8, x23, #16
    adrp	x9, :got:reloc_pointer_section
    add	x2, x21, #2, lsl #12            // =8192
    mov	x0, x21
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #8192]
    ld1r	{ v0.2d }, [x8]
    adrp	x8, :got:reloc_pointer_named
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #8200]
    ldr	x3, [x23, #8]
    ldr	x8, [x8, :got_lo12:reloc_pointer_named]
    ldr	x9, [x9, :got_lo12:reloc_pointer_section]
    cmp	x3, #0
    csel	x1, x9, x8, eq
    bl	asmx_render
    mov	x0, x21
    b	.LBB4_8
.LBB4_7:                                // %bb.pointer
                                        //   in Loop: Header=BB4_2 Depth=1
    adrp	x0, :got:reloc_pointer_type
    ldr	x0, [x0, :got_lo12:reloc_pointer_type]
    cbz	x22, .LBB4_12
.LBB4_8:                                // %bb.advance
                                        //   in Loop: Header=BB4_2 Depth=1
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_10
// %bb.9:                               // %next.585
                                        //   in Loop: Header=BB4_2 Depth=1
    ldr	x8, [x23], #32
    sub	x22, x22, #1
    add	x29, x8, x19
    mov	x8, x24
    cbnz	x22, .LBB4_1
    b	.LBB4_2
.LBB4_10:
    mov	w0, #1                          // =0x1
.LBB4_11:                               // %bb.done
    ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
    add	sp, sp, #160
    ret
.LBB4_12:
    mov	x0, xzr
    b	.LBB4_11
.Lfunc_end4:
    .size	native_reloc_list, .Lfunc_end4-native_reloc_list
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_native_relocated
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
    .globl	asmx_emit_native_relocated
    .p2align	2
    .type	asmx_emit_native_relocated,@function
asmx_emit_native_relocated:             // @asmx_emit_native_relocated
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #192
    stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #112]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #128]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #144]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #160]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #176]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 192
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
    ldp	x25, x9, [x2]
    mov	w10, #4                         // =0x4
    mov	w11, #8                         // =0x8
    ldr	x8, [x2, #24]
    mov	x19, x7
    mov	x22, x6
    mov	x29, x5
    mov	x27, x2
    cmp	x9, #2
    mov	x24, x4
    mov	x28, x1
    cset	w26, eq
    cmp	x25, #2
    str	x0, [sp, #88]                   // 8-byte Spill
    csel	x21, x11, x10, eq
    b.ne	.LBB5_6
// %bb.1:                               // %bb.wide_machine
    cmp	x8, #61
    mov	w23, #1                         // =0x1
    b.gt	.LBB5_9
// %bb.2:                               // %bb.wide_machine
    cmp	x8, #21
    b.gt	.LBB5_16
// %bb.3:                               // %bb.wide_machine
    cmp	x8, #8
    b.eq	.LBB5_34
// %bb.4:                               // %bb.wide_machine
    cmp	x8, #21
    b.ne	.LBB5_33
// %bb.5:                               // %bb.powerpc
    str	x3, [sp, #64]                   // 8-byte Spill
    mov	x20, xzr
    mov	w23, #38                        // =0x26
    b	.LBB5_22
.LBB5_6:                                // %next.619
    mov	x20, xzr
    cmp	x8, #39
    mov	w23, #1                         // =0x1
    b.gt	.LBB5_13
// %bb.7:                               // %next.619
    cmp	x8, #3
    b.eq	.LBB5_15
// %bb.8:                               // %next.619
    cmp	x8, #8
    b.eq	.LBB5_21
    b	.LBB5_33
.LBB5_9:                                // %bb.wide_machine
    cmp	x8, #242
    b.gt	.LBB5_19
// %bb.10:                              // %bb.wide_machine
    cmp	x8, #62
    b.eq	.LBB5_35
// %bb.11:                              // %bb.wide_machine
    cmp	x8, #183
    b.ne	.LBB5_33
// %bb.12:                              // %bb.arm64
    str	x3, [sp, #64]                   // 8-byte Spill
    mov	x20, xzr
    mov	w23, #257                       // =0x101
    b	.LBB5_22
.LBB5_13:                               // %next.619
    cmp	x8, #243
    b.eq	.LBB5_15
// %bb.14:                              // %next.619
    cmp	x8, #40
    b.eq	.LBB5_21
    b	.LBB5_33
.LBB5_15:
    str	x3, [sp, #64]                   // 8-byte Spill
    b	.LBB5_22
.LBB5_16:                               // %bb.wide_machine
    cmp	x8, #22
    b.eq	.LBB5_36
// %bb.17:                              // %bb.wide_machine
    cmp	x8, #43
    b.ne	.LBB5_33
// %bb.18:                              // %bb.sparc
    str	x3, [sp, #64]                   // 8-byte Spill
    mov	x20, xzr
    mov	w23, #32                        // =0x20
    b	.LBB5_22
.LBB5_19:                               // %bb.wide_machine
    cmp	x8, #243
    b.eq	.LBB5_21
// %bb.20:                              // %bb.wide_machine
    cmp	x8, #258
    b.ne	.LBB5_33
.LBB5_21:                               // %bb.arm_or_mips
    str	x3, [sp, #64]                   // 8-byte Spill
    mov	x20, xzr
    mov	w23, #2                         // =0x2
.LBB5_22:                               // %bb.check_target
    mov	x0, x22
    mov	x1, x21
    mov	x2, x26
    bl	native_reloc_target
    cbz	x0, .LBB5_32
// %bb.23:                              // %next.632
    mov	w8, #8408                       // =0x20d8
    ldr	x0, [sp, #88]                   // 8-byte Reload
    mov	x1, x28
    add	x4, x19, x8
    mov	x2, x27
    mov	x3, x24
    bl	asmx_elf_section
    cbz	x0, .LBB5_32
// %bb.24:                              // %next.653
    ldr	x8, [x19, #8416]
    cmp	x8, #1
    b.ne	.LBB5_32
// %bb.25:                              // %next.659
    mov	w8, #8488                       // =0x2128
    ldr	x0, [sp, #88]                   // 8-byte Reload
    mov	x1, x28
    add	x4, x19, x8
    mov	x2, x27
    mov	x3, x29
    bl	asmx_elf_section
    cbz	x0, .LBB5_32
// %bb.26:                              // %next.672
    ldr	x8, [x19, #8496]
    cmp	x8, #9
    b.eq	.LBB5_28
// %bb.27:                              // %next.672
    cmp	x8, #4
    b.ne	.LBB5_32
.LBB5_28:                               // %next.683
    cmp	x25, #2
    b.ne	.LBB5_30
// %bb.29:                              // %next.683
    cmp	x8, #9
    b.eq	.LBB5_32
.LBB5_30:                               // %next.688
    cmp	x8, #4
    ldr	x9, [x19, #8560]
    csel	x8, x21, xzr, eq
    add	x8, x8, x21, lsl #1
    cmp	x9, x8
    b.ne	.LBB5_32
// %bb.31:                              // %next.703
    ldr	x9, [x19, #8528]
    udiv	x29, x9, x8
    msub	x8, x29, x8, x9
    cbz	x8, .LBB5_37
.LBB5_32:
    mov	w23, #1                         // =0x1
.LBB5_33:                               // %common.ret
    mov	x0, x23
    ldp	x20, x19, [sp, #176]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #160]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #144]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #128]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #112]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
    add	sp, sp, #192
    ret
.LBB5_34:                               // %bb.mips64
    cmp	x9, #2
    mov	w23, #18                        // =0x12
    str	x3, [sp, #64]                   // 8-byte Spill
    cset	w20, ne
    b	.LBB5_22
.LBB5_35:
    str	x3, [sp, #64]                   // 8-byte Spill
    mov	x20, xzr
    b	.LBB5_22
.LBB5_36:                               // %bb.s390x
    str	x3, [sp, #64]                   // 8-byte Spill
    mov	x20, xzr
    mov	w23, #22                        // =0x16
    b	.LBB5_22
.LBB5_37:                               // %next.710
    ldr	x3, [x19, #8536]
    mov	w8, #8568                       // =0x2178
    ldr	x0, [sp, #88]                   // 8-byte Reload
    add	x4, x19, x8
    mov	x1, x28
    mov	x2, x27
    bl	asmx_elf_section
    cbz	x0, .LBB5_32
// %bb.38:                              // %next.728
    ldr	x8, [x19, #8576]
    cmp	x8, #2
    b.ne	.LBB5_32
// %bb.39:                              // %next.734
    ldr	x8, [x19, #8640]
    cmp	x25, #2
    mov	w9, #16                         // =0x10
    mov	w10, #24                        // =0x18
    csel	x9, x10, x9, eq
    cmp	x8, x9
    b.ne	.LBB5_32
// %bb.40:                              // %next.743
    ldr	x3, [x19, #8616]
    mov	w8, #8648                       // =0x21c8
    ldr	x0, [sp, #88]                   // 8-byte Reload
    add	x4, x19, x8
    mov	x1, x28
    mov	x2, x27
    bl	asmx_elf_section
    cbz	x0, .LBB5_32
// %bb.41:                              // %next.758
    ldr	x8, [x19, #8656]
    cmp	x8, #3
    b.ne	.LBB5_32
// %bb.42:                              // %next.764
    mov	x0, x29
    mov	w1, #32                         // =0x20
    bl	calloc
    cbz	x0, .LBB5_32
// %bb.43:                              // %next.770
    mov	x28, x0
    ldr	x2, [x27, #56]
    mov	w8, #8408                       // =0x20d8
    ldr	x0, [sp, #88]                   // 8-byte Reload
    ldr	x3, [sp, #64]                   // 8-byte Reload
    add	x1, x19, x8
    mov	x4, x22
    mov	x5, x28
    mov	x6, x23
    mov	x7, x21
    stp	x26, x20, [sp]
    bl	native_reloc_unpack
    cbz	x0, .LBB5_46
.LBB5_44:
    mov	w23, #1                         // =0x1
.LBB5_45:                               // %bb.release
    mov	x0, x28
    bl	free
    b	.LBB5_33
.LBB5_46:                               // %next.795
    dup	v0.2d, x24
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    adrp	x11, .LCPI5_3
    ldr	q1, [x8, :lo12:.LCPI5_0]
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x11, :lo12:.LCPI5_3]
    ldr	x8, [sp, #192]
    adrp	x9, :got:reloc_global
    adrp	x10, :got:reloc_constant
    stp	q4, q3, [sp, #16]               // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    adrp	x1, :got:reloc_section_header
    stp	q2, q1, [sp, #48]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x9, [x9, :got_lo12:reloc_global]
    ldr	x22, [x22]
    ldr	x10, [x10, :got_lo12:reloc_constant]
    ldr	x20, [x19, #8440]
    ldr	x24, [x19, #8448]
    uzp1	v1.4s, v2.4s, v1.4s
    cmp	x8, #0
    add	x2, x19, #2, lsl #12            // =8192
    uzp1	v0.4s, v0.4s, v3.4s
    csel	x3, x10, x9, eq
    mov	x0, x19
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8192]
    ldr	x1, [x1, :got_lo12:reloc_section_header]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x22
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_44
// %bb.47:                              // %next.832
    ldr	x8, [sp, #88]                   // 8-byte Reload
    mov	x0, x22
    mov	x2, x24
    mov	x3, x28
    mov	x4, x29
    mov	x5, x19
    add	x1, x20, x8
    mov	x6, xzr
    mov	x7, x21
    bl	native_reloc_list
    cbz	x0, .LBB5_49
.LBB5_48:
    mov	x23, x0
    b	.LBB5_45
.LBB5_49:                               // %next.850
    adrp	x0, :got:reloc_list_bridge
    mov	x1, x22
    ldr	x0, [x0, :got_lo12:reloc_list_bridge]
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_44
// %bb.50:                              // %next.858
    ldr	x8, [sp, #88]                   // 8-byte Reload
    mov	x0, x22
    mov	x2, x24
    mov	x3, x28
    mov	x4, x29
    mov	x5, x19
    add	x1, x20, x8
    mov	w6, #1                          // =0x1
    mov	x7, x21
    bl	native_reloc_list
    cbnz	x0, .LBB5_48
// %bb.51:                              // %next.876
    ldr	x8, [x19, #8472]
    cmp	x8, #1
    csinc	x8, x8, xzr, hi
    sub	x9, x8, #1
    tst	x8, x9
    b.ne	.LBB5_44
// %bb.52:                              // %next.888
    dup	v0.2d, x8
    ldp	q2, q1, [sp, #48]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #16]               // 32-byte Folded Reload
    adrp	x1, :got:reloc_list_finish
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8192]
    ldr	x1, [x1, :got_lo12:reloc_list_finish]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x22
    bl	fputs
    cmn	w0, #1
    cset	w23, eq
    b	.LBB5_45
.Lfunc_end5:
    .size	asmx_emit_native_relocated, .Lfunc_end5-asmx_emit_native_relocated
    .cfi_endproc
                                        // -- End function
    .type	reloc_targets64_le,@object      // @reloc_targets64_le
    .section	.rodata,"a",@progbits
    .globl	reloc_targets64_le
reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"
    .size	reloc_targets64_le, 63

    .type	reloc_targets64_be,@object      // @reloc_targets64_be
    .globl	reloc_targets64_be
reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"
    .size	reloc_targets64_be, 51

    .type	reloc_targets32_le,@object      // @reloc_targets32_le
    .globl	reloc_targets32_le
reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"
    .size	reloc_targets32_le, 67

    .type	reloc_targets32_be,@object      // @reloc_targets32_be
    .globl	reloc_targets32_be
reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"
    .size	reloc_targets32_be, 42

    .type	reloc_other_targets,@object     // @reloc_other_targets
    .globl	reloc_other_targets
reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"
    .size	reloc_other_targets, 173

    .type	reloc_wrong_target,@object      // @reloc_wrong_target
    .globl	reloc_wrong_target
reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"
    .size	reloc_wrong_target, 77

    .type	reloc_wrong_target_be,@object   // @reloc_wrong_target_be
    .globl	reloc_wrong_target_be
reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"
    .size	reloc_wrong_target_be, 74

    .type	reloc_wrong_target32_le,@object // @reloc_wrong_target32_le
    .globl	reloc_wrong_target32_le
reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"
    .size	reloc_wrong_target32_le, 77

    .type	reloc_wrong_target32_be,@object // @reloc_wrong_target32_be
    .globl	reloc_wrong_target32_be
reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"
    .size	reloc_wrong_target32_be, 74

    .type	reloc_x32,@object               // @reloc_x32
    .globl	reloc_x32
reloc_x32:
    .asciz	"x32"
    .size	reloc_x32, 4

    .type	reloc_ilp32,@object             // @reloc_ilp32
    .globl	reloc_ilp32
reloc_ilp32:
    .asciz	"ilp32"
    .size	reloc_ilp32, 6

    .type	reloc_section_header,@object    // @reloc_section_header
    .globl	reloc_section_header
reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "
    .size	reloc_section_header, 31

    .type	reloc_global,@object            // @reloc_global
    .globl	reloc_global
reloc_global:
    .asciz	"global"
    .size	reloc_global, 7

    .type	reloc_constant,@object          // @reloc_constant
    .globl	reloc_constant
reloc_constant:
    .asciz	"constant"
    .size	reloc_constant, 9

    .type	reloc_bytes_type,@object        // @reloc_bytes_type
    .globl	reloc_bytes_type
reloc_bytes_type:
    .asciz	"[#0 x i8]"
    .size	reloc_bytes_type, 10

    .type	reloc_bytes_value,@object       // @reloc_bytes_value
    .globl	reloc_bytes_value
reloc_bytes_value:
    .asciz	"[#0 x i8] "
    .size	reloc_bytes_value, 11

    .type	reloc_pointer_type,@object      // @reloc_pointer_type
    .globl	reloc_pointer_type
reloc_pointer_type:
    .asciz	", ptr, "
    .size	reloc_pointer_type, 8

    .type	reloc_pointer_named,@object     // @reloc_pointer_named
    .globl	reloc_pointer_named
reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "
    .size	reloc_pointer_named, 44

    .type	reloc_pointer_section,@object   // @reloc_pointer_section
    .globl	reloc_pointer_section
reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "
    .size	reloc_pointer_section, 54

    .type	reloc_list_bridge,@object       // @reloc_list_bridge
    .globl	reloc_list_bridge
reloc_list_bridge:
    .asciz	" }> <{ "
    .size	reloc_list_bridge, 8

    .type	reloc_list_finish,@object       // @reloc_list_finish
    .globl	reloc_list_finish
reloc_list_finish:
    .asciz	" }>, align #0\n"
    .size	reloc_list_finish, 15

    .section	".note.GNU-stack","",@progbits
