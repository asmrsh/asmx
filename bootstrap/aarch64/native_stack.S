    .file	"<stdin>"
    .text
    .globl	asmx_reset_native_stack         // -- Begin function asmx_reset_native_stack
    .p2align	2
    .type	asmx_reset_native_stack,@function
asmx_reset_native_stack:                // @asmx_reset_native_stack
// %bb.0:                               // %entry
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    mov	w8, #1                          // =0x1
    strb	w8, [x0, #50]
    add	x8, x0, #264
    strh	wzr, [x0, #48]
    stur	q0, [x0, #24]
    str	d1, [x0, #40]
    stur	q0, [x0, #216]
    stur	q0, [x0, #232]
    stur	q0, [x0, #248]
    str	q0, [x8]
    add	x8, x0, #280
    str	q0, [x8]
    add	x8, x0, #296
    str	q0, [x8]
    ret
.Lfunc_end0:
    .size	asmx_reset_native_stack, .Lfunc_end0-asmx_reset_native_stack
                                        // -- End function
    .globl	frame_preserved_slot            // -- Begin function frame_preserved_slot
    .p2align	2
    .type	frame_preserved_slot,@function
frame_preserved_slot:                   // @frame_preserved_slot
// %bb.0:                               // %entry
    cbz	x1, .LBB1_8
// %bb.1:                               // %bb.next.preheader
    mov	x8, x0
    ldr	x9, [x0, #216]!
    cmp	x9, x1
    b.eq	.LBB1_9
// %bb.2:                               // %next.33
    mov	x0, x8
    ldr	x9, [x0, #224]!
    cmp	x9, x1
    b.eq	.LBB1_9
// %bb.3:                               // %next.33.1
    mov	x0, x8
    ldr	x9, [x0, #232]!
    cmp	x9, x1
    b.eq	.LBB1_9
// %bb.4:                               // %next.33.2
    mov	x0, x8
    ldr	x9, [x0, #240]!
    cmp	x9, x1
    b.eq	.LBB1_9
// %bb.5:                               // %next.33.3
    mov	x0, x8
    ldr	x9, [x0, #248]!
    cmp	x9, x1
    b.eq	.LBB1_9
// %bb.6:                               // %next.33.4
    ldr	x9, [x8, #256]
    cmp	x9, x1
    b.ne	.LBB1_10
// %bb.7:
    add	x0, x8, #256
    ret
.LBB1_8:
    mov	x0, xzr
.LBB1_9:                                // %common.ret
    ret
.LBB1_10:                               // %next.33.5
    ldr	x9, [x8, #264]
    cmp	x9, x1
    b.ne	.LBB1_12
// %bb.11:
    add	x0, x8, #264
    ret
.LBB1_12:                               // %next.33.6
    ldr	x9, [x8, #272]
    cmp	x9, x1
    b.ne	.LBB1_14
// %bb.13:
    add	x0, x8, #272
    ret
.LBB1_14:                               // %next.33.7
    ldr	x9, [x8, #280]
    cmp	x9, x1
    b.ne	.LBB1_16
// %bb.15:
    add	x0, x8, #280
    ret
.LBB1_16:                               // %next.33.8
    ldr	x9, [x8, #288]
    cmp	x9, x1
    b.ne	.LBB1_18
// %bb.17:
    add	x0, x8, #288
    ret
.LBB1_18:                               // %next.33.9
    ldr	x9, [x8, #296]
    cmp	x9, x1
    b.ne	.LBB1_20
// %bb.19:
    add	x0, x8, #296
    ret
.LBB1_20:                               // %next.33.10
    ldr	x9, [x8, #304]
    add	x8, x8, #304
    cmp	x9, x1
    csel	x0, x8, xzr, eq
    ret
.Lfunc_end1:
    .size	frame_preserved_slot, .Lfunc_end1-frame_preserved_slot
                                        // -- End function
    .globl	asmx_x86_frame_registers        // -- Begin function asmx_x86_frame_registers
    .p2align	2
    .type	asmx_x86_frame_registers,@function
asmx_x86_frame_registers:               // @asmx_x86_frame_registers
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x23, [sp, #-48]!           // 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    ldr	x19, [x0]
    ldrb	w8, [x19]
    cmp	w8, #46
    b.eq	.LBB2_13
// %bb.1:                               // %next.56
    mov	x21, x1
    adrp	x1, :got:frame_push
    mov	x20, x0
    ldr	x1, [x1, :got_lo12:frame_push]
    mov	x0, x19
    mov	x22, x2
    bl	asmx_streq
    cbnz	x0, .LBB2_13
// %bb.2:                               // %next.64
    adrp	x1, :got:frame_pop
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:frame_pop]
    bl	asmx_streq
    subs	x21, x21, #1
    ccmp	x0, #0, #0, hi
    b.ne	.LBB2_13
// %bb.3:                               // %next.77.lr.ph
    add	x22, x22, #216
    add	x23, x20, #8
    mov	w19, #1                         // =0x1
    b	.LBB2_5
.LBB2_4:                                // %bb.advance
                                        //   in Loop: Header=BB2_5 Depth=1
    subs	x21, x21, #1
    add	x23, x23, #8
    b.eq	.LBB2_14
.LBB2_5:                                // %next.77
                                        // =>This Inner Loop Header: Depth=1
    ldr	x20, [x23]
    ldrb	w8, [x20]
    cmp	w8, #37
    b.ne	.LBB2_4
// %bb.6:                               // %next.88
                                        //   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbnz	x0, .LBB2_10
// %bb.7:                               // %next.94
                                        //   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #52                         // =0x34
    bl	asmx_x86_register
    cbnz	x0, .LBB2_10
// %bb.8:                               // %next.100
                                        //   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #50                         // =0x32
    bl	asmx_x86_register
    cbnz	x0, .LBB2_10
// %bb.9:                               // %next.106
                                        //   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #49                         // =0x31
    bl	asmx_x86_register
.LBB2_10:                               // %bb.selected
                                        //   in Loop: Header=BB2_5 Depth=1
    bl	asmx_x86_preserved_index
    cmn	x0, #1
    b.eq	.LBB2_4
// %bb.11:                              // %next.117
                                        //   in Loop: Header=BB2_5 Depth=1
    ldr	x8, [x22, x0, lsl #3]
    cbnz	x8, .LBB2_4
// %bb.12:
    mov	x19, xzr
    b	.LBB2_14
.LBB2_13:
    mov	w19, #1                         // =0x1
.LBB2_14:                               // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_x86_frame_registers, .Lfunc_end2-asmx_x86_frame_registers
    .cfi_endproc
                                        // -- End function
    .globl	frame_character                 // -- Begin function frame_character
    .p2align	2
    .type	frame_character,@function
frame_character:                        // @frame_character
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
.Lfunc_end3:
    .size	frame_character, .Lfunc_end3-frame_character
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function frame_write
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
    .globl	frame_write
    .p2align	2
    .type	frame_write,@function
frame_write:                            // @frame_write
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    adrp	x9, .LCPI4_0
    dup	v0.2d, x3
    adrp	x10, .LCPI4_1
    ldr	q1, [x9, :lo12:.LCPI4_0]
    adrp	x9, .LCPI4_2
    adrp	x11, .LCPI4_3
    ldr	q2, [x10, :lo12:.LCPI4_1]
    ldr	q3, [x9, :lo12:.LCPI4_2]
    ldr	q4, [x11, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x8, x2
    mov	x19, x1
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x20, x0
    add	x2, x1, #2, lsl #12             // =8192
    mov	x0, x1
    mov	x3, x4
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x1, #8192]
    mov	x1, x8
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    mov	x8, #-1                         // =0xffffffffffffffff
    cmn	w0, #1
    cneg	x0, x8, ne
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end4:
    .size	frame_write, .Lfunc_end4-frame_write
    .cfi_endproc
                                        // -- End function
    .globl	asmx_arm_frame_registers        // -- Begin function asmx_arm_frame_registers
    .p2align	2
    .type	asmx_arm_frame_registers,@function
asmx_arm_frame_registers:               // @asmx_arm_frame_registers
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x23, [sp, #-48]!           // 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    ldr	x23, [x0]
    ldrb	w8, [x23]
    cmp	w8, #46
    b.eq	.LBB5_16
// %bb.1:                               // %next.183
    mov	x22, x1
    adrp	x1, :got:frame_stp
    mov	x20, x0
    ldr	x1, [x1, :got_lo12:frame_stp]
    mov	x0, x23
    mov	x19, x3
    mov	x21, x2
    bl	asmx_streq
    cbnz	x0, .LBB5_3
// %bb.2:                               // %next.191
    adrp	x1, :got:frame_ldp
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:frame_ldp]
    bl	asmx_streq
    cbz	x0, .LBB5_12
.LBB5_3:
    mov	w8, #48                         // =0x30
    mov	w9, #8                          // =0x8
    cmp	x22, x9
    b.hs	.LBB5_15
.LBB5_4:                                // %bb.ordinary
    cmp	x22, #2
    b.lo	.LBB5_16
.LBB5_5:                                // %next.236.lr.ph
    add	x21, x21, #216
    add	x23, x20, #8
    sub	x22, x22, #1
    mov	w20, #1                         // =0x1
    b	.LBB5_7
.LBB5_6:                                // %bb.advance
                                        //   in Loop: Header=BB5_7 Depth=1
    subs	x22, x22, #1
    add	x23, x23, #8
    b.eq	.LBB5_17
.LBB5_7:                                // %next.236
                                        // =>This Inner Loop Header: Depth=1
    ldr	x0, [x23]
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	.LBB5_6
// %bb.8:                               // %next.252
                                        //   in Loop: Header=BB5_7 Depth=1
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB5_6
// %bb.9:                               // %next.261
                                        //   in Loop: Header=BB5_7 Depth=1
    bl	asmx_arm_preserved_index
    cmn	x0, #1
    b.eq	.LBB5_6
// %bb.10:                              // %next.268
                                        //   in Loop: Header=BB5_7 Depth=1
    ldr	x8, [x21, x0, lsl #3]
    cbnz	x8, .LBB5_6
// %bb.11:
    mov	x20, xzr
    b	.LBB5_17
.LBB5_12:                               // %next.199
    adrp	x1, :got:frame_str
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:frame_str]
    bl	asmx_streq
    cbnz	x0, .LBB5_14
// %bb.13:                              // %next.207
    adrp	x1, :got:frame_ldr
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:frame_ldr]
    bl	asmx_streq
    cbz	x0, .LBB5_4
.LBB5_14:
    mov	w8, #32                         // =0x20
    mov	w9, #6                          // =0x6
    cmp	x22, x9
    b.lo	.LBB5_4
.LBB5_15:                               // %next.220
    adrp	x1, :got:frame_sp
    ldr	x0, [x8, x20]
    ldr	x1, [x1, :got_lo12:frame_sp]
    bl	asmx_streq
    cbz	x0, .LBB5_5
.LBB5_16:
    mov	w20, #1                         // =0x1
.LBB5_17:                               // %common.ret
    mov	x0, x20
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end5:
    .size	asmx_arm_frame_registers, .Lfunc_end5-asmx_arm_frame_registers
    .cfi_endproc
                                        // -- End function
    .globl	asmx_rv_frame_registers         // -- Begin function asmx_rv_frame_registers
    .p2align	2
    .type	asmx_rv_frame_registers,@function
asmx_rv_frame_registers:                // @asmx_rv_frame_registers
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
    ldr	x20, [x0]
    ldrb	w8, [x20]
    cmp	w8, #46
    b.eq	.LBB6_7
// %bb.1:                               // %next.293
    tst	x3, #0x1
    mov	x19, x0
    mov	x21, x2
    ccmp	x1, #7, #0, ne
    b.eq	.LBB6_3
// %bb.2:                               // %bb.ordinary
    mov	x22, x1
    cmp	x1, #2
    b.lo	.LBB6_7
    b	.LBB6_9
.LBB6_3:                                // %next.300
    mov	x22, x1
    adrp	x1, :got:frame_sd
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:frame_sd]
    bl	asmx_streq
    cbnz	x0, .LBB6_5
// %bb.4:                               // %next.308
    adrp	x1, :got:frame_ld
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:frame_ld]
    bl	asmx_streq
    cbz	x0, .LBB6_9
.LBB6_5:                                // %bb.stack_base
    ldr	x20, [x19, #40]
    adrp	x1, :got:frame_sp
    ldr	x1, [x1, :got_lo12:frame_sp]
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB6_7
// %bb.6:                               // %risc_frame_register.exit
    adrp	x1, :got:frame_x2
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:frame_x2]
    bl	asmx_streq
    cbz	x0, .LBB6_9
.LBB6_7:
    mov	w0, #1                          // =0x1
.LBB6_8:                                // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.LBB6_9:                                // %next.330.lr.ph
    add	x20, x21, #216
    add	x19, x19, #8
    sub	x21, x22, #1
    b	.LBB6_11
.LBB6_10:                               // %bb.advance
                                        //   in Loop: Header=BB6_11 Depth=1
    subs	x21, x21, #1
    add	x19, x19, #8
    b.eq	.LBB6_7
.LBB6_11:                               // %next.330
                                        // =>This Inner Loop Header: Depth=1
    ldr	x0, [x19]
    ldrb	w8, [x0]
    cmp	w8, #120
    b.eq	.LBB6_13
// %bb.12:                              // %next.330
                                        //   in Loop: Header=BB6_11 Depth=1
    cmp	w8, #115
    b.ne	.LBB6_10
.LBB6_13:                               // %next.346
                                        //   in Loop: Header=BB6_11 Depth=1
    bl	asmx_rv_register
    cbz	x0, .LBB6_10
// %bb.14:                              // %next.351
                                        //   in Loop: Header=BB6_11 Depth=1
    bl	asmx_rv_preserved_index
    cmn	x0, #1
    b.eq	.LBB6_10
// %bb.15:                              // %next.358
                                        //   in Loop: Header=BB6_11 Depth=1
    ldr	x8, [x20, x0, lsl #3]
    cbnz	x8, .LBB6_10
// %bb.16:
    mov	x0, xzr
    b	.LBB6_8
.Lfunc_end6:
    .size	asmx_rv_frame_registers, .Lfunc_end6-asmx_rv_frame_registers
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function frame_release
.LCPI7_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI7_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI7_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI7_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI7_4:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .text
    .globl	frame_release
    .p2align	2
    .type	frame_release,@function
frame_release:                          // @frame_release
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #144
    str	x30, [sp, #80]                  // 8-byte Spill
    stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 144
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w30, -64
    ldr	x8, [x1, #216]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.1:                               // %next.384
    ldr	x8, [x1, #224]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.2:                               // %next.384.1
    ldr	x8, [x1, #232]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.3:                               // %next.384.2
    ldr	x8, [x1, #240]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.4:                               // %next.384.3
    ldr	x8, [x1, #248]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.5:                               // %next.384.4
    ldr	x8, [x1, #256]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.6:                               // %next.384.5
    ldr	x8, [x1, #264]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.7:                               // %next.384.6
    ldr	x8, [x1, #272]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.8:                               // %next.384.7
    ldr	x8, [x1, #280]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.9:                               // %next.384.8
    ldr	x8, [x1, #288]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.10:                              // %next.384.9
    ldr	x8, [x1, #296]
    cmp	x8, x4
    b.hi	.LBB7_12
// %bb.11:                              // %next.384.10
    ldr	x8, [x1, #304]
    cmp	x8, x4
    b.ls	.LBB7_14
.LBB7_12:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB7_13:                               // %common.ret
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldr	x30, [sp, #80]                  // 8-byte Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    add	sp, sp, #144
    ret
.LBB7_14:                               // %next.384.11
    adrp	x8, .LCPI7_0
    dup	v0.2d, x4
    adrp	x9, .LCPI7_1
    adrp	x10, .LCPI7_2
    ldr	q1, [x8, :lo12:.LCPI7_0]
    adrp	x8, .LCPI7_3
    ldr	q2, [x9, :lo12:.LCPI7_1]
    ldr	q3, [x10, :lo12:.LCPI7_2]
    ldr	q4, [x8, :lo12:.LCPI7_3]
    ldr	x8, [x1, #32]
    stp	q4, q3, [sp, #16]               // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    stp	q2, q1, [sp, #48]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    cmp	x4, x8
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x1, #24]
    b.hs	.LBB7_16
// %bb.15:                              // %next.400
    movi	v0.2d, #0000000000000000
    str	d0, [x1, #32]
.LBB7_16:                               // %bb.word.preheader
    cmp	x3, x4
    b.ls	.LBB7_20
// %bb.17:
    adrp	x8, .LCPI7_4
    adrp	x20, :got:frame_ir_kill
    mov	x19, x0
    ldr	q0, [x8, :lo12:.LCPI7_4]
    mov	x22, x4
    str	q0, [sp]                        // 16-byte Spill
    ldr	x20, [x20, :got_lo12:frame_ir_kill]
.LBB7_18:                               // %next.407
                                        // =>This Inner Loop Header: Depth=1
    dup	v0.2d, x3
    ldp	q5, q1, [sp, #16]               // 32-byte Folded Reload
    mov	x21, x2
    mov	x23, x3
    mov	x1, x20
    mov	x0, x21
    mov	x3, xzr
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #48]               // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp]                        // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	d0, [x2, #8192]
    add	x2, x2, #2, lsl #12             // =8192
    bl	asmx_render
    mov	x0, x21
    mov	x1, x19
    mov	x24, x21
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB7_12
// %bb.19:                              // %bb.word
                                        //   in Loop: Header=BB7_18 Depth=1
    sub	x3, x23, #8
    mov	x2, x24
    mov	w0, #1                          // =0x1
    cmp	x3, x22
    b.hi	.LBB7_18
    b	.LBB7_13
.LBB7_20:
    mov	w0, #1                          // =0x1
    b	.LBB7_13
.Lfunc_end7:
    .size	frame_release, .Lfunc_end7-frame_release
    .cfi_endproc
                                        // -- End function
    .globl	asmx_emit_x86_call_clobbers     // -- Begin function asmx_emit_x86_call_clobbers
    .p2align	2
    .type	asmx_emit_x86_call_clobbers,@function
asmx_emit_x86_call_clobbers:            // @asmx_emit_x86_call_clobbers
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    mov	x19, x1
    adrp	x1, :got:frame_x86_clobbers
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:frame_x86_clobbers]
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	x0, xzr
    bl	asmx_x86_packed_name
    adrp	x20, :got:frame_x86_fp_clobbers
    mov	x3, x0
    mov	x0, x21
    ldr	x20, [x20, :got_lo12:frame_x86_fp_clobbers]
    mov	x2, x19
    mov	x1, x20
    bl	asmx_render
    mov	x21, x0
    mov	w0, #1                          // =0x1
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #2                          // =0x2
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #3                          // =0x3
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #4                          // =0x4
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #5                          // =0x5
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #6                          // =0x6
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #7                          // =0x7
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #8                          // =0x8
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #9                          // =0x9
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #10                         // =0xa
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #11                         // =0xb
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #12                         // =0xc
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #13                         // =0xd
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #14                         // =0xe
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    mov	x21, x0
    mov	w0, #15                         // =0xf
    bl	asmx_x86_packed_name
    mov	x1, x20
    mov	x2, x19
    mov	x3, x0
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    mov	x0, x21
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    b	asmx_render
.Lfunc_end8:
    .size	asmx_emit_x86_call_clobbers, .Lfunc_end8-asmx_emit_x86_call_clobbers
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function frame_direct_call
.LCPI9_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI9_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI9_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI9_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	frame_direct_call
    .p2align	2
    .type	frame_direct_call,@function
frame_direct_call:                      // @frame_direct_call
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #224
    stp	x29, x30, [sp, #128]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #144]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #160]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #176]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #192]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #208]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 224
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
    mov	x19, x5
    mov	x23, x4
    mov	x21, x3
    cmp	x2, #2
    b.eq	.LBB9_2
// %bb.1:                               // %next.470
    tst	x6, #0x1
    ccmp	x21, #3, #0, ne
    b.ne	.LBB9_11
.LBB9_2:                                // %bb.alignment
    ldr	x8, [x23, #24]
    cbz	x7, .LBB9_10
// %bb.3:                               // %bb.tail_alignment
    cbnz	x8, .LBB9_11
// %bb.4:                               // %next.508
    ldrb	w8, [x23, #50]
    cbz	w8, .LBB9_11
// %bb.5:                               // %next.512
    cmp	x21, #1
    b.eq	.LBB9_15
.LBB9_6:                                // %next.523
    str	x0, [sp, #56]                   // 8-byte Spill
    mov	x0, x21
    mov	x20, x1
    mov	x1, xzr
    mov	x24, x2
    mov	x26, x7
    mov	x22, x6
    bl	asmx_native_parameter
    ldr	x25, [x20, #8]
    mov	x8, x20
    mov	x20, x0
    cbz	x22, .LBB9_20
// %bb.7:                               // %next.525
    cmp	x21, #2
    b.ne	.LBB9_23
// %bb.8:                               // %bb.arm_pointer
    mov	x0, x25
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB9_11
// %bb.9:                               // %next.546
    ldrb	w8, [x0]
    mov	x22, x0
    cmp	w8, #48
    b.eq	.LBB9_11
    b	.LBB9_24
.LBB9_10:                               // %next.483
    ldrb	w9, [x23, #49]
    cbz	w9, .LBB9_13
.LBB9_11:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB9_12:                               // %common.ret
    ldp	x20, x19, [sp, #208]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #192]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #176]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #160]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #144]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #128]            // 16-byte Folded Reload
    add	sp, sp, #224
    ret
.LBB9_13:                               // %next.487
    cmp	x21, #1
    and	x8, x8, #0xf
    b.ne	.LBB9_17
// %bb.14:                              // %bb.x86_alignment
    cmp	x8, #8
    b.ne	.LBB9_11
.LBB9_15:                               // %bb.x86_pointer
    ldr	x25, [x1, #8]
    mov	x26, x7
    str	x0, [sp, #56]                   // 8-byte Spill
    ldrb	w8, [x25]
    cmp	w8, #42
    b.ne	.LBB9_19
// %bb.16:                              // %next.558
    add	x0, x25, #1
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    adrp	x20, :got:frame_rax
    ldr	x20, [x20, :got_lo12:frame_rax]
    mov	x22, x0
    cbnz	x0, .LBB9_24
    b	.LBB9_11
.LBB9_17:                               // %next.491
    cbnz	x8, .LBB9_11
// %bb.18:                              // %next.493
    ldr	x8, [x23, #32]
    cbnz	x8, .LBB9_6
    b	.LBB9_11
.LBB9_19:
    adrp	x20, :got:frame_rax
    ldr	x20, [x20, :got_lo12:frame_rax]
.LBB9_20:                               // %bb.direct_contract
    mov	x0, x25
    mov	x1, x23
    bl	asmx_get_native_call_signature
    cbz	x0, .LBB9_11
// %bb.21:                              // %next.599
    ldr	x8, [x0, #8]
    cmp	x8, #2
    b.hi	.LBB9_11
// %bb.22:
    mov	x22, xzr
    b	.LBB9_27
.LBB9_23:                               // %next.529
    mov	x0, x8
    mov	x1, x24
    mov	x2, x19
    mov	x3, x26
    bl	frame_rv_indirect_pointer
    mov	x22, x0
    cbz	x0, .LBB9_11
.LBB9_24:                               // %next.566
    mov	w8, #8000                       // =0x1f40
    ldr	x2, [x23, #144]
    mov	x1, x19
    add	x25, x19, x8
    mov	x0, x25
    bl	asmx_native_indirect_name
    mov	x0, x25
    mov	x1, x23
    bl	asmx_get_native_signature
    cbz	x0, .LBB9_11
// %bb.25:                              // %next.584
    ldr	x8, [x0, #8]
    cmp	x8, #3
    b.ne	.LBB9_11
// %bb.26:                              // %next.590
    mov	w8, #4                          // =0x4
    str	x8, [x0, #8]
.LBB9_27:                               // %bb.register_contract
    mov	x1, x21
    mov	x24, x0
    bl	asmx_native_word_contract
    cbz	x0, .LBB9_11
// %bb.28:                              // %next.612
    ldr	x29, [x24]
    ldr	x11, [x24, #16]
    mov	x12, x24
    str	x20, [sp, #40]                  // 8-byte Spill
    cbz	x26, .LBB9_30
// %bb.29:                              // %next.618
    ldr	x9, [x23, #152]
    cmp	x11, #1
    csinc	x10, x11, xzr, hi
    cmp	x9, #1
    csinc	x9, x9, xzr, hi
    cmp	x9, x10
    b.ne	.LBB9_11
.LBB9_30:                               // %bb.register_result
    and	x9, x11, #0xfffffffffffffffe
    mov	x27, x19
    str	x22, [sp, #16]                  // 8-byte Spill
    str	x11, [sp, #48]                  // 8-byte Spill
    stp	x9, x12, [sp, #24]              // 16-byte Folded Spill
    cbz	x29, .LBB9_44
// %bb.31:                              // %next.651.lr.ph
    ldr	x9, [sp, #32]                   // 8-byte Reload
    mov	x28, xzr
    mov	x24, x29
    mov	x27, x19
    add	x22, x9, #24
    adrp	x9, .LCPI9_0
    ldr	q0, [x9, :lo12:.LCPI9_0]
    adrp	x9, .LCPI9_1
    str	q0, [sp, #112]                  // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI9_1]
    adrp	x9, .LCPI9_2
    str	q0, [sp, #96]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI9_2]
    adrp	x9, .LCPI9_3
    str	q0, [sp, #80]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI9_3]
    str	q0, [sp, #64]                   // 16-byte Spill
    b	.LBB9_35
.LBB9_32:                               // %bb.next_float
                                        //   in Loop: Header=BB9_35 Depth=1
    mov	x27, x0
.LBB9_33:                               // %bb.next_float
                                        //   in Loop: Header=BB9_35 Depth=1
    add	x28, x28, #1
.LBB9_34:                               // %bb.next_prepared
                                        //   in Loop: Header=BB9_35 Depth=1
    subs	x24, x24, #1
    add	x22, x22, #1
    b.eq	.LBB9_44
.LBB9_35:                               // %next.651
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w9, [x22]
    cmp	w9, #4
    b.lo	.LBB9_34
// %bb.36:                              // %next.660
                                        //   in Loop: Header=BB9_35 Depth=1
    cmp	x21, #1
    b.ne	.LBB9_39
// %bb.37:                              // %bb.prepare_sse
                                        //   in Loop: Header=BB9_35 Depth=1
    cmp	w9, #4
    b.eq	.LBB9_33
// %bb.38:                              // %next.694
                                        //   in Loop: Header=BB9_35 Depth=1
    cmp	w9, #6
    mov	w9, #2                          // =0x2
    mov	x0, x28
    csel	x20, x9, xzr, hi
    bl	asmx_x86_packed_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            // =8192
    mov	x0, x27
    mov	x3, x20
    bl	asmx_x86_sync_low
    b	.LBB9_32
.LBB9_39:                               // %next.662
                                        //   in Loop: Header=BB9_35 Depth=1
    cmp	x21, #2
    b.ne	.LBB9_42
// %bb.40:                              // %bb.prepare_neon
                                        //   in Loop: Header=BB9_35 Depth=1
    cmp	w9, #7
    b.lo	.LBB9_33
// %bb.41:                              // %next.714
                                        //   in Loop: Header=BB9_35 Depth=1
    mov	x0, x28
    bl	asmx_arm_fp_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            // =8192
    mov	x0, x27
    mov	x3, xzr
    bl	asmx_arm_vector_low
    b	.LBB9_32
.LBB9_42:                               // %next.664
                                        //   in Loop: Header=BB9_35 Depth=1
    cmp	w9, #4
    b.ne	.LBB9_33
// %bb.43:                              // %next.668
                                        //   in Loop: Header=BB9_35 Depth=1
    mov	x0, x21
    mov	x1, x28
    mov	w2, #4                          // =0x4
    bl	asmx_native_fp_register
    dup	v0.2d, x28
    dup	v1.2d, x0
    adrp	x1, :got:frame_ir_rv_unbox
    ldp	q6, q5, [sp, #96]               // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    ldp	q16, q7, [sp, #64]              // 32-byte Folded Reload
    mov	x0, x27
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
    str	d0, [x19, #8192]
    str	d1, [x19, #8200]
    ldr	x1, [x1, :got_lo12:frame_ir_rv_unbox]
    bl	asmx_render
    b	.LBB9_32
.LBB9_44:                               // %bb.write_call
    adrp	x9, :got:frame_ir_fp_temp
    ldr	x9, [x9, :got_lo12:frame_ir_fp_temp]
    ldr	x10, [sp, #24]                  // 8-byte Reload
    cmp	x10, #4
    adrp	x10, :got:frame_ir_vector_temp
    ldr	x10, [x10, :got_lo12:frame_ir_vector_temp]
    ldp	x8, x11, [sp, #40]              // 16-byte Folded Reload
    csel	x9, x9, x8, eq
    cmp	x11, #6
    csel	x9, x10, x9, hi
    str	x9, [sp, #8]                    // 8-byte Spill
    dup	v0.2d, x9
    adrp	x9, .LCPI9_0
    ldr	q4, [x9, :lo12:.LCPI9_0]
    adrp	x9, .LCPI9_1
    ldr	q5, [x9, :lo12:.LCPI9_1]
    adrp	x9, .LCPI9_2
    ldr	q6, [x9, :lo12:.LCPI9_2]
    adrp	x9, .LCPI9_3
    ushl	v1.2d, v0.2d, v4.2d
    ldr	q7, [x9, :lo12:.LCPI9_3]
    ushl	v2.2d, v0.2d, v5.2d
    ldr	x9, [sp, #16]                   // 8-byte Reload
    ushl	v3.2d, v0.2d, v6.2d
    stp	q5, q4, [sp, #96]               // 32-byte Folded Spill
    ushl	v0.2d, v0.2d, v7.2d
    stp	q7, q6, [sp, #64]               // 32-byte Folded Spill
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8200]
    cbz	x9, .LBB9_46
// %bb.45:                              // %next.746
    dup	v0.2d, x9
    adrp	x8, :got:frame_ir_icall_void
    adrp	x9, :got:frame_ir_icall
    ldr	x8, [x8, :got_lo12:frame_ir_icall_void]
    ldr	x9, [x9, :got_lo12:frame_ir_icall]
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8208]
    b	.LBB9_47
.LBB9_46:
    adrp	x8, :got:frame_ir_call_void
    adrp	x9, :got:frame_ir_call
    ldr	x8, [x8, :got_lo12:frame_ir_call_void]
    ldr	x9, [x9, :got_lo12:frame_ir_call]
.LBB9_47:                               // %bb.call_format
    cmp	x11, #6
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x27
    csel	x1, x8, x9, eq
    mov	x3, x25
    bl	asmx_render
    cbz	x29, .LBB9_59
// %bb.48:                              // %next.769.lr.ph
    adrp	x20, :got:frame_ir_rv_argument
    adrp	x28, :got:frame_ir_parameter
    mov	x25, xzr
    ldr	x20, [x20, :got_lo12:frame_ir_rv_argument]
    ldr	x28, [x28, :got_lo12:frame_ir_parameter]
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldp	q2, q1, [sp, #96]               // 32-byte Folded Reload
    mov	x27, xzr
    ldp	q4, q3, [sp, #64]               // 32-byte Folded Reload
    add	x22, x8, #24
    mov	x24, x26
    b	.LBB9_53
.LBB9_49:                               // %next.778
                                        //   in Loop: Header=BB9_53 Depth=1
    mov	x26, x0
    mov	x0, x21
    mov	x1, x25
    bl	asmx_native_parameter
    cbz	x0, .LBB9_11
// %bb.50:                              // %next.785
                                        //   in Loop: Header=BB9_53 Depth=1
    mov	x3, x0
    add	x25, x25, #1
.LBB9_51:                               // %bb.regular_argument
                                        //   in Loop: Header=BB9_53 Depth=1
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x26
    mov	x1, x28
.LBB9_52:                               // %bb.next_argument
                                        //   in Loop: Header=BB9_53 Depth=1
    bl	asmx_render
    ldp	q2, q1, [sp, #96]               // 32-byte Folded Reload
    subs	x29, x29, #1
    ldp	q4, q3, [sp, #64]               // 32-byte Folded Reload
    add	x22, x22, #1
    b.eq	.LBB9_60
.LBB9_53:                               // %next.769
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w2, [x22]
    cmp	w2, #3
    b.ls	.LBB9_49
// %bb.54:                              // %bb.floating_argument
                                        //   in Loop: Header=BB9_53 Depth=1
    cmp	x21, #3
    b.ne	.LBB9_57
// %bb.55:                              // %bb.floating_argument
                                        //   in Loop: Header=BB9_53 Depth=1
    cmp	w2, #4
    b.ne	.LBB9_57
// %bb.56:                              // %bb.unboxed_argument
                                        //   in Loop: Header=BB9_53 Depth=1
    dup	v0.2d, x27
    add	x8, x19, #2, lsl #12            // =8192
    add	x27, x27, #1
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x20
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8]
    b	.LBB9_52
.LBB9_57:                               // %next.794
                                        //   in Loop: Header=BB9_53 Depth=1
    mov	x26, x0
    mov	x0, x21
    mov	x1, x27
    bl	asmx_native_fp_register
    cbz	x0, .LBB9_11
// %bb.58:                              // %next.803
                                        //   in Loop: Header=BB9_53 Depth=1
    mov	x3, x0
    add	x27, x27, #1
    b	.LBB9_51
.LBB9_59:
    mov	x24, x26
.LBB9_60:                               // %bb.call_end
    cbz	x24, .LBB9_63
// %bb.61:                              // %next.833
    adrp	x8, :got:frame_ir_tail_return
    adrp	x9, :got:frame_ir_tail_void
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x8, [x8, :got_lo12:frame_ir_tail_return]
    ldr	x9, [x9, :got_lo12:frame_ir_tail_void]
    ldr	x10, [sp, #48]                  // 8-byte Reload
    ldr	x3, [sp, #8]                    // 8-byte Reload
    cmp	x10, #6
    csel	x1, x9, x8, eq
    bl	asmx_render
    mov	w20, #2                         // =0x2
.LBB9_62:                               // %common.ret.sink.split
    ldr	x1, [sp, #56]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    csinv	x0, x20, xzr, ne
    b	.LBB9_12
.LBB9_63:                               // %bb.clobbers
    cmp	x21, #1
    b.ne	.LBB9_65
// %bb.64:                              // %bb.x86_clobbers
    add	x1, x19, #2, lsl #12            // =8192
    strb	wzr, [x23, #40]
    bl	asmx_emit_x86_call_clobbers
    ldr	x22, [sp, #40]                  // 8-byte Reload
    mov	x23, x0
    b	.LBB9_68
.LBB9_65:                               // %next.872
    adrp	x8, :got:frame_rv_clobbers
    adrp	x9, :got:frame_arm_clobbers
    adrp	x10, :got:frame_rv_fp_clobbers
    ldr	x8, [x8, :got_lo12:frame_rv_clobbers]
    ldr	x9, [x9, :got_lo12:frame_arm_clobbers]
    adrp	x11, :got:frame_arm_fp_clobbers
    ldr	x10, [x10, :got_lo12:frame_rv_fp_clobbers]
    ldr	x11, [x11, :got_lo12:frame_arm_fp_clobbers]
    cmp	x21, #2
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    strb	wzr, [x23, #50]
    csel	x20, x11, x10, eq
    bl	asmx_render
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x20
    mov	x3, xzr
    bl	asmx_render
    ldr	x22, [sp, #40]                  // 8-byte Reload
    cmp	x21, #2
    mov	x23, x0
    b.ne	.LBB9_68
// %bb.66:                              // %next.917.preheader
    adrp	x25, :got:frame_arm_fp_upper
    mov	x26, xzr
    ldr	x25, [x25, :got_lo12:frame_arm_fp_upper]
.LBB9_67:                               // %next.917
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x26
    bl	asmx_arm_fp_name
    mov	x3, x0
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x1, x25
    bl	asmx_render
    add	x26, x26, #1
    mov	x23, x0
    cmp	x26, #32
    b.ne	.LBB9_67
.LBB9_68:                               // %bb.assign_result
    ldr	x20, [sp, #48]                  // 8-byte Reload
    cmp	x20, #3
    b.ls	.LBB9_74
// %bb.69:                              // %bb.result_code
    adrp	x1, :got:frame_ir_kill_result
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:frame_ir_kill_result]
    mov	x3, x22
    bl	asmx_render
    cmp	x20, #6
    mov	x2, x20
    b.ls	.LBB9_77
// %bb.70:                              // %bb.vector_copy
    cmp	x2, #12
    mov	w8, #2                          // =0x2
    mov	w9, #4                          // =0x4
    mov	x23, x0
    mov	x0, x21
    mov	x1, xzr
    csel	x20, x9, x8, hi
    bl	asmx_native_fp_register
    mov	x22, x0
    mov	x0, x23
    adrp	x23, :got:frame_ir_vector_copy
    ldr	x23, [x23, :got_lo12:frame_ir_vector_copy]
    mov	x24, xzr
    add	x25, x19, #2, lsl #12           // =8192
.LBB9_71:                               // %next.1017
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x23
    mov	x3, x22
    mov	v0.b[0], w24
    str	d0, [x25]
    bl	asmx_render
    add	x24, x24, #1
    cmp	x20, x24
    b.ne	.LBB9_71
// %bb.72:                              // %bb.finish_vector
    add	x1, x19, #2, lsl #12            // =8192
    mov	x2, x22
    cmp	x21, #1
    b.ne	.LBB9_81
// %bb.73:                              // %next.1034
    mov	w3, #3                          // =0x3
    bl	asmx_x86_sync_low
    mov	w20, #1                         // =0x1
    b	.LBB9_62
.LBB9_74:                               // %next.940
    cmp	x21, #3
    mov	w20, #1                         // =0x1
    b.ne	.LBB9_62
// %bb.75:                              // %next.940
    ldr	x8, [sp, #48]                   // 8-byte Reload
    cmp	x8, #2
    b.ne	.LBB9_62
// %bb.76:                              // %next.960.thread
    adrp	x1, :got:frame_ir_signed
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:frame_ir_signed]
    mov	x3, x22
    bl	asmx_render
    mov	w20, #1                         // =0x1
    b	.LBB9_62
.LBB9_77:                               // %next.960
    ldr	x8, [sp, #24]                   // 8-byte Reload
    cmp	x8, #4
    b.ne	.LBB9_82
// %bb.78:                              // %next.962
    mov	x20, x0
    mov	x0, x21
    mov	x1, xzr
    mov	x22, x2
    bl	asmx_native_fp_register
    adrp	x1, :got:frame_ir_fp_copy
    mov	x23, x22
    mov	x22, x0
    ldr	x1, [x1, :got_lo12:frame_ir_fp_copy]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x20
    mov	x3, x22
    bl	asmx_render
    cmp	x21, #3
    b.ne	.LBB9_83
// %bb.79:                              // %next.962
    cmp	x23, #4
    b.ne	.LBB9_83
// %bb.80:                              // %bb.box_result
    add	x1, x19, #2, lsl #12            // =8192
    mov	x2, x22
    bl	asmx_rv_box_float
    mov	w20, #1                         // =0x1
    b	.LBB9_62
.LBB9_81:                               // %bb.unpack_neon
    mov	w3, #1                          // =0x1
    mov	w20, #1                         // =0x1
    bl	asmx_arm_vector_low
    b	.LBB9_62
.LBB9_82:
    mov	w20, #1                         // =0x1
    b	.LBB9_62
.LBB9_83:                               // %next.985
    cmp	x21, #1
    mov	w20, #1                         // =0x1
    b.ne	.LBB9_62
// %bb.84:                              // %next.985
    ldr	x8, [sp, #48]                   // 8-byte Reload
    cmp	x8, #5
    b.ne	.LBB9_62
// %bb.85:                              // %next.992
    mov	x21, x0
    mov	x0, xzr
    bl	asmx_x86_packed_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            // =8192
    mov	x0, x21
    mov	w3, #1                          // =0x1
    mov	w20, #1                         // =0x1
    bl	asmx_x86_sync_low
    b	.LBB9_62
.Lfunc_end9:
    .size	frame_direct_call, .Lfunc_end9-frame_direct_call
    .cfi_endproc
                                        // -- End function
    .globl	x86_frame_instruction           // -- Begin function x86_frame_instruction
    .p2align	2
    .type	x86_frame_instruction,@function
x86_frame_instruction:                  // @x86_frame_instruction
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-80]!                // 8-byte Folded Spill
    stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 80
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w30, -80
    mov	x22, x1
    ldr	x24, [x1]
    adrp	x1, :got:frame_call
    ldr	x1, [x1, :got_lo12:frame_call]
    mov	x20, x0
    mov	x19, x4
    mov	x0, x24
    mov	x21, x3
    mov	x23, x2
    bl	asmx_streq
    cbnz	x0, .LBB10_2
// %bb.1:                               // %next.1084
    adrp	x1, :got:frame_callq
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_callq]
    bl	asmx_streq
    cbz	x0, .LBB10_3
.LBB10_2:                               // %bb.call_form
    mov	x0, x20
    mov	x1, x22
    mov	x2, x23
    mov	x4, x21
    mov	x5, x19
    mov	w3, #1                          // =0x1
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	x6, xzr
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    mov	x7, xzr
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_direct_call
.LBB10_3:                               // %next.1092
    adrp	x1, :got:frame_push
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_push]
    bl	asmx_streq
    mov	x25, x0
    cbnz	x0, .LBB10_5
// %bb.4:                               // %next.1100
    adrp	x1, :got:frame_pop
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_pop]
    bl	asmx_streq
    cbz	x0, .LBB10_15
.LBB10_5:                               // %bb.push_pop
    cmp	x23, #2
    b.ne	.LBB10_7
// %bb.6:                               // %next.1152
    ldrb	w8, [x21, #49]
    cbz	w8, .LBB10_9
.LBB10_7:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB10_8:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB10_9:                               // %next.1156
    ldr	x0, [x22, #8]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbz	x0, .LBB10_7
// %bb.10:                              // %next.1164
    mov	x22, x0
    bl	asmx_x86_preserved_index
    lsl	x8, x0, #3
    ldr	x23, [x21, #24]
    add	x26, x8, #216
    cbz	x25, .LBB10_27
// %bb.11:                              // %next.1177
    add	x3, x23, #8
    cmp	x3, #1, lsl #12                 // =4096
    b.hi	.LBB10_7
// %bb.12:                              // %next.1183
    cmn	x0, #1
    b.eq	.LBB10_34
// %bb.13:                              // %next.1185
    ldr	x8, [x26, x21]
    cbnz	x8, .LBB10_7
// %bb.14:                              // %next.1190
    movi	v0.2d, #0000000000000000
    lsr	x8, x3, #8
    mov	v0.b[0], w3
    mov	v0.b[1], w8
    str	d0, [x26, x21]
    b	.LBB10_35
.LBB10_15:                              // %next.1108
    adrp	x1, :got:frame_subq
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_subq]
    bl	asmx_streq
    mov	x25, x0
    cbnz	x0, .LBB10_17
// %bb.16:                              // %next.1116
    adrp	x1, :got:frame_addq
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_addq]
    bl	asmx_streq
    cbz	x0, .LBB10_31
.LBB10_17:                              // %bb.adjust
    cmp	x23, #4
    b.ne	.LBB10_33
// %bb.18:                              // %next.1269
    adrp	x1, :got:frame_rsp
    ldr	x0, [x22, #24]
    ldr	x1, [x1, :got_lo12:frame_rsp]
    bl	asmx_streq
    cbz	x0, .LBB10_8
// %bb.19:                              // %next.1279
    ldrb	w8, [x21, #49]
    cbnz	w8, .LBB10_7
// %bb.20:                              // %next.1283
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB10_7
// %bb.21:                              // %next.1291
    ldr	x8, [x22, #8]
    ldrb	w9, [x8]
    cmp	w9, #36
    b.ne	.LBB10_7
// %bb.22:                              // %next.1299
    add	x0, x8, #1
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB10_7
// %bb.23:                              // %next.1308
    ldr	x8, [x19]
    mov	w9, #4096                       // =0x1000
    tst	x8, #0x7
    ccmp	x8, x9, #2, eq
    b.hi	.LBB10_7
// %bb.24:                              // %next.1318
    ldr	x3, [x21, #24]
    cbz	x25, .LBB10_55
// %bb.25:                              // %bb.expand
    add	x8, x3, x8
    cmp	x8, #1, lsl #12                 // =4096
    b.hi	.LBB10_7
// %bb.26:                              // %next.1350
    movi	v0.2d, #0000000000000000
    mov	w0, #1                          // =0x1
    mov	v0.b[0], w8
    lsr	x8, x8, #8
    mov	v0.b[1], w8
    str	d0, [x21, #24]
    b	.LBB10_8
.LBB10_27:                              // %bb.pop_word
    subs	x24, x23, #8
    b.lo	.LBB10_7
// %bb.28:                              // %next.1215
    mov	x25, x0
    mov	x0, x21
    mov	x1, x23
    bl	frame_preserved_slot
    cmn	x25, #1
    b.eq	.LBB10_37
// %bb.29:                              // %next.1222
    add	x8, x26, x21
    cmp	x0, x8
    b.ne	.LBB10_7
// %bb.30:                              // %next.1230
    movi	v0.2d, #0000000000000000
    str	d0, [x8]
    b	.LBB10_38
.LBB10_31:                              // %next.1124
    adrp	x1, :got:frame_movq
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_movq]
    bl	asmx_streq
    cbz	x0, .LBB10_8
// %bb.32:                              // %bb.move
    sub	x23, x23, #6
    cmp	x23, #1
    b.ls	.LBB10_41
.LBB10_33:
    mov	x0, xzr
    b	.LBB10_8
.LBB10_34:                              // %next.1183.bb.push_value_crit_edge
    movi	v0.2d, #0000000000000000
    lsr	x8, x3, #8
    mov	v0.b[0], w3
    mov	v0.b[1], w8
.LBB10_35:                              // %bb.push_value
    adrp	x2, :got:frame_ir_push
    mov	x0, x20
    mov	x1, x19
    ldr	x2, [x2, :got_lo12:frame_ir_push]
    mov	x4, x22
    str	d0, [x21, #24]
.LBB10_36:                              // %bb.push_value
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_write
.LBB10_37:                              // %bb.pop_ordinary
    cbnz	x0, .LBB10_7
.LBB10_38:                              // %bb.pop_value
    adrp	x2, :got:frame_ir_pop
    mov	x0, x20
    mov	x1, x19
    ldr	x2, [x2, :got_lo12:frame_ir_pop]
    mov	x3, x23
    mov	x4, x22
    bl	frame_write
    cmn	x0, #1
    b.eq	.LBB10_8
// %bb.39:                              // %next.1250
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    mov	x3, x23
    mov	x4, x24
.LBB10_40:                              // %next.1327
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_release
.LBB10_41:                              // %next.1360
    mov	x8, x22
    adrp	x1, :got:frame_rsp
    ldr	x9, [x8, #8]!
    ldrb	w24, [x9]
    mov	w9, #3                          // =0x3
    cmp	w24, #37
    csinc	x26, x9, xzr, eq
    add	x9, x26, x23
    lsl	x25, x9, #3
    ldr	x0, [x8, x25]
    ldr	x1, [x1, :got_lo12:frame_rsp]
    bl	asmx_streq
    cbz	x0, .LBB10_8
// %bb.42:                              // %next.1386
    ldrb	w8, [x21, #49]
    cbnz	w8, .LBB10_7
// %bb.43:                              // %next.1390
    cbz	x23, .LBB10_46
// %bb.44:                              // %next.1392
    ldr	x0, [x22, x26, lsl #3]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB10_7
// %bb.45:                              // %bb.address
    ldr	x8, [x19]
    tst	x8, #0x7
    b.ne	.LBB10_7
    b	.LBB10_47
.LBB10_46:
    mov	x8, xzr
.LBB10_47:                              // %next.1410
    ldr	x9, [x21, #24]
    subs	x23, x9, x8
    b.ls	.LBB10_7
// %bb.48:                              // %next.1417
    cmp	w24, #37
    b.ne	.LBB10_50
// %bb.49:                              // %next.1422
    mov	x0, x21
    mov	x1, x23
    bl	frame_preserved_slot
    cbnz	x0, .LBB10_7
.LBB10_50:                              // %bb.brackets
    ldr	x8, [x25, x22]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB10_7
// %bb.51:                              // %next.1438
    add	x8, x22, x25
    ldr	x8, [x8, #16]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB10_7
// %bb.52:                              // %next.1449
    add	x8, x25, #24
    cmp	w24, #37
    mov	w9, #16                         // =0x10
    csel	x8, x9, x8, eq
    ldr	x8, [x8, x22]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB10_7
// %bb.53:                              // %next.1463
    add	x8, x25, #32
    cmp	w24, #37
    mov	w9, #8                          // =0x8
    csel	x8, x9, x8, eq
    mov	w1, #56                         // =0x38
    ldr	x0, [x8, x22]
    bl	asmx_x86_register
    cbz	x0, .LBB10_7
// %bb.54:                              // %next.1479
    adrp	x8, :got:frame_ir_load
    adrp	x9, :got:frame_ir_store
    cmp	w24, #37
    ldr	x8, [x8, :got_lo12:frame_ir_load]
    ldr	x9, [x9, :got_lo12:frame_ir_store]
    mov	x4, x0
    mov	x0, x20
    mov	x1, x19
    mov	x3, x23
    csel	x2, x9, x8, eq
    b	.LBB10_36
.LBB10_55:                              // %next.1322
    subs	x4, x3, x8
    b.lo	.LBB10_7
// %bb.56:                              // %next.1327
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    b	.LBB10_40
.Lfunc_end10:
    .size	x86_frame_instruction, .Lfunc_end10-x86_frame_instruction
    .cfi_endproc
                                        // -- End function
    .globl	risc_frame_register             // -- Begin function risc_frame_register
    .p2align	2
    .type	risc_frame_register,@function
risc_frame_register:                    // @risc_frame_register
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    adrp	x8, :got:frame_ra
    adrp	x9, :got:frame_x30
    adrp	x10, :got:frame_sp
    ldr	x8, [x8, :got_lo12:frame_ra]
    ldr	x9, [x9, :got_lo12:frame_x30]
    cmp	x1, #2
    ldr	x10, [x10, :got_lo12:frame_sp]
    mov	x21, x1
    mov	x20, x2
    csel	x8, x9, x8, eq
    cmp	x2, #0
    mov	x19, x0
    csel	x1, x8, x10, eq
    bl	asmx_streq
    cmp	x21, #2
    ccmp	x0, #0, #0, ne
    b.eq	.LBB11_2
// %bb.1:                               // %bb.done
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.LBB11_2:                               // %next.1525
    adrp	x8, :got:frame_x2
    adrp	x9, :got:frame_x1
    cmp	x20, #0
    ldr	x8, [x8, :got_lo12:frame_x2]
    ldr	x9, [x9, :got_lo12:frame_x1]
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    csel	x1, x9, x8, eq
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    b	asmx_streq
.Lfunc_end11:
    .size	risc_frame_register, .Lfunc_end11-risc_frame_register
    .cfi_endproc
                                        // -- End function
    .globl	frame_rv_indirect_pointer       // -- Begin function frame_rv_indirect_pointer
    .p2align	2
    .type	frame_rv_indirect_pointer,@function
frame_rv_indirect_pointer:              // @frame_rv_indirect_pointer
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
    mov	x20, x0
    ldr	x0, [x0, #8]
    cmp	x1, #2
    b.ne	.LBB12_3
.LBB12_1:                               // %bb.register
    bl	asmx_rv_register
    cbz	x0, .LBB12_19
// %bb.2:                               // %next.1634
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB12_19
    b	.LBB12_20
.LBB12_3:                               // %next.1540
    mov	x22, x1
    mov	x19, x2
    cbz	x3, .LBB12_6
// %bb.4:                               // %bb.verifies_tail
    bl	asmx_rv_register
    cbz	x0, .LBB12_19
// %bb.5:                               // %next.1556
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB12_8
    b	.LBB12_19
.LBB12_6:                               // %next.1544
    adrp	x1, :got:frame_ra
    mov	x21, x0
    ldr	x1, [x1, :got_lo12:frame_ra]
    bl	asmx_streq
    cbnz	x0, .LBB12_8
// %bb.7:                               // %risc_frame_register.exit
    adrp	x1, :got:frame_x1
    mov	x0, x21
    ldr	x1, [x1, :got_lo12:frame_x1]
    bl	asmx_streq
    cbz	x0, .LBB12_19
.LBB12_8:                               // %bb.link_verified
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB12_19
// %bb.9:                               // %next.1570
    cmp	x22, #4
    b.eq	.LBB12_21
// %bb.10:                              // %next.1570
    cmp	x22, #6
    b.eq	.LBB12_15
// %bb.11:                              // %next.1570
    cmp	x22, #7
    b.ne	.LBB12_19
// %bb.12:                              // %next.1582
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB12_19
// %bb.13:                              // %next.1590
    ldr	x8, [x20, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB12_19
// %bb.14:
    mov	w8, #40                         // =0x28
    mov	w9, #24                         // =0x18
    b	.LBB12_17
.LBB12_15:                              // %bb.displacement
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB12_19
// %bb.16:
    mov	w8, #24                         // =0x18
    mov	w9, #40                         // =0x28
.LBB12_17:                              // %bb.zero
    ldr	x0, [x20, x9]
    ldr	x21, [x20, x8]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB12_19
// %bb.18:                              // %next.1621
    ldr	x8, [x19]
    cbz	x8, .LBB12_22
.LBB12_19:                              // %bb.invalid
    mov	x0, xzr
.LBB12_20:                              // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.LBB12_21:                              // %bb.register_form
    ldr	x0, [x20, #24]
    b	.LBB12_1
.LBB12_22:
    mov	x0, x21
    b	.LBB12_1
.Lfunc_end12:
    .size	frame_rv_indirect_pointer, .Lfunc_end12-frame_rv_indirect_pointer
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lift_tail                  // -- Begin function asmx_lift_tail
    .p2align	2
    .type	asmx_lift_tail,@function
asmx_lift_tail:                         // @asmx_lift_tail
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-80]!                // 8-byte Folded Spill
    stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 80
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w30, -80
    cmp	x2, #2
    b.hs	.LBB13_2
.LBB13_1:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	x0, xzr
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB13_2:                               // %next.1653
    ldp	x26, x25, [x1]
    mov	x19, x5
    mov	x20, x4
    mov	x21, x3
    mov	x22, x2
    mov	x23, x1
    mov	x24, x0
    cmp	x3, #3
    b.eq	.LBB13_10
// %bb.3:                               // %next.1653
    cmp	x21, #2
    b.eq	.LBB13_8
// %bb.4:                               // %next.1653
    cmp	x21, #1
    b.ne	.LBB13_1
// %bb.5:                               // %bb.x86
    adrp	x1, :got:frame_jmp
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_jmp]
    bl	asmx_streq
    cbnz	x0, .LBB13_7
// %bb.6:                               // %next.1666
    adrp	x1, :got:frame_jmpq
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_jmpq]
    bl	asmx_streq
    cbz	x0, .LBB13_1
.LBB13_7:                               // %bb.x86_operand
    ldrb	w8, [x25]
    cmp	w8, #42
    b.ne	.LBB13_18
    b	.LBB13_9
.LBB13_8:                               // %bb.arm
    adrp	x1, :got:frame_br
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_br]
    bl	asmx_streq
    cbz	x0, .LBB13_17
.LBB13_9:
    mov	w6, #1                          // =0x1
    b	.LBB13_20
.LBB13_10:                              // %bb.rv
    adrp	x1, :got:frame_tail
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_tail]
    bl	asmx_streq
    cbnz	x0, .LBB13_19
// %bb.11:                              // %next.1704
    adrp	x1, :got:frame_j
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_j]
    bl	asmx_streq
    cbnz	x0, .LBB13_18
// %bb.12:                              // %next.1712
    adrp	x1, :got:frame_jr
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_jr]
    bl	asmx_streq
    cbnz	x0, .LBB13_9
// %bb.13:                              // %next.1720
    adrp	x1, :got:frame_jalr
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_jalr]
    bl	asmx_streq
    cmp	x22, #2
    b.eq	.LBB13_1
// %bb.14:                              // %next.1720
    cbz	x0, .LBB13_1
// %bb.15:                              // %next.1732
    mov	x0, x25
    bl	asmx_rv_register
    cbz	x0, .LBB13_1
// %bb.16:                              // %next.1737
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB13_9
    b	.LBB13_1
.LBB13_17:                              // %next.1688
    adrp	x1, :got:frame_b
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_b]
    bl	asmx_streq
    cbz	x0, .LBB13_1
.LBB13_18:                              // %bb.named_branch
    mov	x0, x25
    mov	x1, x20
    bl	asmx_get_native_call_signature
    cbz	x0, .LBB13_1
.LBB13_19:
    mov	x6, xzr
.LBB13_20:                              // %common.ret.sink.split
    mov	x0, x24
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    mov	x4, x20
    mov	x5, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	w7, #1                          // =0x1
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_direct_call
.Lfunc_end13:
    .size	asmx_lift_tail, .Lfunc_end13-asmx_lift_tail
    .cfi_endproc
                                        // -- End function
    .globl	risc_frame_instruction          // -- Begin function risc_frame_instruction
    .p2align	2
    .type	risc_frame_instruction,@function
risc_frame_instruction:                 // @risc_frame_instruction
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-80]!                // 8-byte Folded Spill
    stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 80
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w30, -80
    adrp	x8, :got:frame_call
    adrp	x9, :got:frame_bl
    cmp	x3, #2
    ldr	x8, [x8, :got_lo12:frame_call]
    ldr	x9, [x9, :got_lo12:frame_bl]
    ldr	x26, [x1]
    mov	x23, x1
    mov	x21, x0
    mov	x19, x5
    csel	x1, x9, x8, eq
    mov	x0, x26
    mov	x20, x4
    mov	x22, x3
    mov	x24, x2
    bl	asmx_streq
    cbz	x0, .LBB14_2
// %bb.1:                               // %bb.call_form
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    mov	x4, x20
    mov	x5, x19
    mov	x6, xzr
    b	.LBB14_4
.LBB14_2:                               // %next.1808
    adrp	x8, :got:frame_jalr
    adrp	x9, :got:frame_blr
    cmp	x22, #2
    ldr	x8, [x8, :got_lo12:frame_jalr]
    ldr	x9, [x9, :got_lo12:frame_blr]
    mov	x0, x26
    csel	x1, x9, x8, eq
    bl	asmx_streq
    cbz	x0, .LBB14_5
// %bb.3:                               // %bb.indirect_call
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    mov	x4, x20
    mov	x5, x19
    mov	w6, #1                          // =0x1
.LBB14_4:                               // %bb.call_form
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	x7, xzr
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_direct_call
.LBB14_5:                               // %next.1821
    adrp	x8, :got:frame_addi
    adrp	x9, :got:frame_add
    cmp	x22, #2
    ldr	x8, [x8, :got_lo12:frame_addi]
    ldr	x9, [x9, :got_lo12:frame_add]
    mov	x0, x26
    csel	x1, x9, x8, eq
    bl	asmx_streq
    cbz	x0, .LBB14_12
.LBB14_6:                               // %bb.adjust
    cmp	x24, #6
    b.ne	.LBB14_39
// %bb.7:                               // %next.1897
    ldr	x24, [x23, #8]
    adrp	x1, :got:frame_sp
    mov	x25, x0
    ldr	x1, [x1, :got_lo12:frame_sp]
    mov	x0, x24
    bl	asmx_streq
    cmp	x22, #2
    ccmp	x0, #0, #0, ne
    b.ne	.LBB14_9
// %bb.8:                               // %next.1525.i
    adrp	x1, :got:frame_x2
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_x2]
    bl	asmx_streq
.LBB14_9:                               // %risc_frame_register.exit
    cbz	x0, .LBB14_40
// %bb.10:                              // %next.1907
    ldrb	w8, [x20, #49]
    cbz	w8, .LBB14_41
.LBB14_11:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB14_40
.LBB14_12:                              // %next.1834
    cmp	x22, #2
    b.ne	.LBB14_16
// %bb.13:                              // %next.1836
    adrp	x1, :got:frame_sub
    mov	x25, x0
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:frame_sub]
    bl	asmx_streq
    mov	x8, x0
    mov	x0, x25
    cbnz	x8, .LBB14_6
// %bb.14:                              // %next.1844
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x20
    mov	x4, x19
    bl	arm_frame_special
    cbnz	x0, .LBB14_40
// %bb.15:
    adrp	x1, :got:frame_str
    ldr	x1, [x1, :got_lo12:frame_str]
    b	.LBB14_17
.LBB14_16:
    adrp	x1, :got:frame_sd
    ldr	x1, [x1, :got_lo12:frame_sd]
.LBB14_17:                              // %bb.memory
    mov	x0, x26
    bl	asmx_streq
    mov	x25, x0
    cbnz	x0, .LBB14_19
// %bb.18:                              // %next.2006
    adrp	x8, :got:frame_ld
    adrp	x9, :got:frame_ldr
    cmp	x22, #2
    ldr	x8, [x8, :got_lo12:frame_ld]
    ldr	x9, [x9, :got_lo12:frame_ldr]
    mov	x0, x26
    csel	x1, x9, x8, eq
    bl	asmx_streq
    cbz	x0, .LBB14_40
.LBB14_19:                              // %bb.memory_form
    cmp	x22, #2
    b.ne	.LBB14_28
// %bb.20:                              // %next.2021
    cmp	x24, #8
    b.eq	.LBB14_22
// %bb.21:                              // %next.2021
    cmp	x24, #6
    b.ne	.LBB14_39
.LBB14_22:                              // %next.2030
    ldr	x0, [x23, #32]
    mov	w1, #2                          // =0x2
    mov	w2, #1                          // =0x1
    bl	risc_frame_register
    cbz	x0, .LBB14_40
// %bb.23:                              // %next.2040
    ldrb	w8, [x20, #24]
    tst	w8, #0xf
    b.ne	.LBB14_11
// %bb.24:                              // %next.2046
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	.LBB14_11
// %bb.25:                              // %next.2054
    cmp	x24, #8
    mov	w8, #40                         // =0x28
    mov	w9, #56                         // =0x38
    csel	x8, x9, x8, eq
    ldr	x8, [x8, x23]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	.LBB14_11
// %bb.26:                              // %next.2065
    cmp	x24, #6
    b.ne	.LBB14_51
// %bb.27:
    mov	x8, xzr
    b	.LBB14_35
.LBB14_28:                              // %bb.rv_memory
    cmp	x24, #7
    b.ne	.LBB14_39
// %bb.29:                              // %next.2088
    ldr	x0, [x23, #40]
    mov	x1, x22
    mov	w2, #1                          // =0x1
    bl	risc_frame_register
    cbz	x0, .LBB14_40
// %bb.30:                              // %next.2098
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB14_11
// %bb.31:                              // %next.2106
    ldr	x8, [x23, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB14_11
// %bb.32:                              // %next.2114
    ldr	x0, [x23, #24]
.LBB14_33:                              // %bb.displacement_value
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB14_11
// %bb.34:                              // %next.2123
    ldr	x8, [x19]
.LBB14_35:                              // %bb.memory_address
    ldrb	w9, [x20, #49]
    cbnz	w9, .LBB14_11
// %bb.36:                              // %next.2129
    ldr	x9, [x23, #16]
    tst	x8, #0x7
    mov	w10, #44                        // =0x2c
    ldrb	w9, [x9]
    ccmp	w9, w10, #0, eq
    b.ne	.LBB14_11
// %bb.37:                              // %next.2141
    ldr	x9, [x20, #24]
    subs	x2, x9, x8
    b.ls	.LBB14_11
// %bb.38:                              // %next.2148
    ldr	x1, [x23, #8]
    mov	x0, x21
    mov	x3, x22
    mov	x4, x20
    mov	x5, x19
    mov	x6, x25
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	risc_frame_slot
.LBB14_39:
    mov	x0, xzr
.LBB14_40:                              // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB14_41:                              // %next.1911
    ldr	x0, [x23, #24]
    mov	x1, x22
    mov	w2, #1                          // =0x1
    bl	risc_frame_register
    cbz	x0, .LBB14_11
// %bb.42:                              // %next.1921
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB14_11
// %bb.43:                              // %next.1929
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB14_11
// %bb.44:                              // %next.1937
    ldr	x8, [x23, #40]
    mov	x1, x19
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    bl	asmx_literal
    cbz	x0, .LBB14_11
// %bb.45:                              // %next.1953
    ldr	x8, [x19]
    cmp	x22, #2
    b.ne	.LBB14_48
// %bb.46:                              // %next.1957
    tbnz	x8, #63, .LBB14_11
// %bb.47:                              // %next.1961
    cmp	x25, #0
    cneg	x8, x8, eq
.LBB14_48:                              // %bb.width
    tst	x8, #0x7
    b.ne	.LBB14_11
// %bb.49:                              // %next.1971
    ldr	x3, [x20, #24]
    sub	x4, x3, x8
    cmp	x4, #1, lsl #12                 // =4096
    b.hi	.LBB14_11
// %bb.50:                              // %next.1980
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_release
.LBB14_51:                              // %next.2067
    ldr	x8, [x23, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB14_11
// %bb.52:                              // %next.2075
    ldr	x8, [x23, #48]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    b	.LBB14_33
.Lfunc_end14:
    .size	risc_frame_instruction, .Lfunc_end14-risc_frame_instruction
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function risc_frame_slot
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
    .globl	risc_frame_slot
    .p2align	2
    .type	risc_frame_slot,@function
risc_frame_slot:                        // @risc_frame_slot
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x25, [sp, #-64]!           // 16-byte Folded Spill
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
    .cfi_offset w25, -56
    .cfi_offset w30, -64
    mov	x23, x6
    mov	x19, x5
    mov	x22, x4
    mov	x21, x2
    mov	x25, x3
    mov	x24, x1
    mov	x20, x0
    cbz	x2, .LBB15_21
// %bb.1:                               // %bb.next.preheader.i
    mov	x8, x22
    ldr	x9, [x8, #216]!
    cmp	x9, x21
    b.eq	.LBB15_19
// %bb.2:                               // %next.33.i
    mov	x8, x22
    ldr	x9, [x8, #224]!
    cmp	x9, x21
    b.eq	.LBB15_19
// %bb.3:                               // %next.33.1.i
    mov	x8, x22
    ldr	x9, [x8, #232]!
    cmp	x9, x21
    b.eq	.LBB15_19
// %bb.4:                               // %next.33.2.i
    mov	x8, x22
    ldr	x9, [x8, #240]!
    cmp	x9, x21
    b.eq	.LBB15_19
// %bb.5:                               // %next.33.3.i
    mov	x8, x22
    ldr	x9, [x8, #248]!
    cmp	x9, x21
    b.eq	.LBB15_19
// %bb.6:                               // %next.33.4.i
    ldr	x8, [x22, #256]
    cmp	x8, x21
    b.ne	.LBB15_8
// %bb.7:
    add	x8, x22, #256
    b	.LBB15_19
.LBB15_8:                               // %next.33.5.i
    ldr	x8, [x22, #264]
    cmp	x8, x21
    b.ne	.LBB15_10
// %bb.9:
    add	x8, x22, #264
    b	.LBB15_19
.LBB15_10:                              // %next.33.6.i
    ldr	x8, [x22, #272]
    cmp	x8, x21
    b.ne	.LBB15_12
// %bb.11:
    add	x8, x22, #272
    b	.LBB15_19
.LBB15_12:                              // %next.33.7.i
    ldr	x8, [x22, #280]
    cmp	x8, x21
    b.ne	.LBB15_14
// %bb.13:
    add	x8, x22, #280
    b	.LBB15_19
.LBB15_14:                              // %next.33.8.i
    ldr	x8, [x22, #288]
    cmp	x8, x21
    b.ne	.LBB15_16
// %bb.15:
    add	x8, x22, #288
    b	.LBB15_19
.LBB15_16:                              // %next.33.9.i
    ldr	x8, [x22, #296]
    cmp	x8, x21
    b.ne	.LBB15_18
// %bb.17:
    add	x8, x22, #296
    b	.LBB15_19
.LBB15_18:                              // %next.33.10.i
    ldr	x8, [x22, #304]
    add	x9, x22, #304
    cmp	x8, x21
    csel	x8, x9, xzr, eq
.LBB15_19:                              // %frame_preserved_slot.exit
    cbz	x8, .LBB15_21
// %bb.20:                              // %frame_preserved_slot.exit
    tbnz	w23, #0, .LBB15_48
.LBB15_21:                              // %next.2191
    adrp	x8, :got:frame_ra
    adrp	x9, :got:frame_x30
    cmp	x25, #2
    ldr	x8, [x8, :got_lo12:frame_ra]
    ldr	x9, [x9, :got_lo12:frame_x30]
    mov	x0, x24
    csel	x1, x9, x8, eq
    bl	asmx_streq
    cmp	x25, #2
    ccmp	x0, #0, #0, ne
    b.ne	.LBB15_23
// %bb.22:                              // %next.1525.i
    adrp	x1, :got:frame_x1
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_x1]
    bl	asmx_streq
.LBB15_23:                              // %risc_frame_register.exit
    cbz	x0, .LBB15_27
// %bb.24:                              // %next.2201
    cbz	x23, .LBB15_34
// %bb.25:                              // %bb.save_link
    ldrb	w8, [x22, #50]
    mov	x0, #-1                         // =0xffffffffffffffff
    cbz	w8, .LBB15_49
// %bb.26:                              // %next.2217
    adrp	x8, .LCPI15_0
    dup	v0.2d, x21
    adrp	x9, .LCPI15_1
    adrp	x10, .LCPI15_2
    ldr	q1, [x8, :lo12:.LCPI15_0]
    adrp	x8, .LCPI15_3
    ldr	q2, [x9, :lo12:.LCPI15_1]
    ldr	q3, [x10, :lo12:.LCPI15_2]
    ldr	q4, [x8, :lo12:.LCPI15_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:frame_ir_kill
    add	x2, x19, #2, lsl #12            // =8192
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x19
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #32]
    str	d0, [x19, #8192]
    ldr	x1, [x1, :got_lo12:frame_ir_kill]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    mov	w8, w0
    mov	x0, #-1                         // =0xffffffffffffffff
    cmn	w8, #1
    cneg	x0, x0, ne
    b	.LBB15_49
.LBB15_27:                              // %bb.value_register
    mov	x0, x24
    cmp	x25, #2
    b.ne	.LBB15_36
// %bb.28:                              // %bb.arm_name
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB15_48
// %bb.29:                              // %next.2251
    mov	x24, x0
    bl	asmx_arm_preserved_index
    cmn	x0, #1
    b.eq	.LBB15_38
.LBB15_30:                              // %next.2258
    lsl	x8, x0, #3
    add	x9, x22, #216
    ldr	x10, [x9, x8]
    cbz	x23, .LBB15_41
// %bb.31:                              // %bb.save_preserved
    cbz	x10, .LBB15_43
// %bb.32:                              // %next.2287.thread92
    ldr	x8, [x22, #32]!
    cmp	x8, x21
    b.ne	.LBB15_40
.LBB15_33:                              // %next.2305
    movi	v0.2d, #0000000000000000
    adrp	x1, :got:frame_ir_store
    ldr	x1, [x1, :got_lo12:frame_ir_store]
    str	d0, [x22]
    b	.LBB15_51
.LBB15_34:                              // %next.2203
    ldr	x8, [x22, #32]
    cmp	x8, x21
    b.ne	.LBB15_48
// %bb.35:                              // %next.2210
    mov	w0, #1                          // =0x1
    strb	w0, [x22, #50]
    b	.LBB15_49
.LBB15_36:                              // %next.2235
    bl	asmx_rv_register
    cbz	x0, .LBB15_48
// %bb.37:                              // %next.2240
    mov	x24, x0
    bl	asmx_rv_preserved_index
    cmn	x0, #1
    b.ne	.LBB15_30
.LBB15_38:                              // %next.2287
    ldr	x8, [x22, #32]!
    cmp	x8, x21
    cbz	x23, .LBB15_44
// %bb.39:                              // %bb.store
    b.eq	.LBB15_33
.LBB15_40:
    adrp	x1, :got:frame_ir_store
    ldr	x1, [x1, :got_lo12:frame_ir_store]
    b	.LBB15_51
.LBB15_41:                              // %next.2267
    cmp	x21, x10
    b.ne	.LBB15_45
// %bb.42:                              // %bb.restore_preserved
    movi	v0.2d, #0000000000000000
    adrp	x1, :got:frame_ir_pop
    ldr	x1, [x1, :got_lo12:frame_ir_pop]
    str	d0, [x9, x8]
    b	.LBB15_51
.LBB15_43:                              // %next.2276
    adrp	x10, .LCPI15_0
    dup	v0.2d, x21
    adrp	x11, .LCPI15_1
    adrp	x12, .LCPI15_2
    ldr	q1, [x10, :lo12:.LCPI15_0]
    adrp	x10, .LCPI15_3
    ldr	q2, [x11, :lo12:.LCPI15_1]
    ldr	q3, [x12, :lo12:.LCPI15_2]
    ldr	q4, [x10, :lo12:.LCPI15_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:frame_ir_push
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x1, [x1, :got_lo12:frame_ir_push]
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8, x9]
    b	.LBB15_51
.LBB15_44:                              // %next.2294
    b.ne	.LBB15_47
    b	.LBB15_48
.LBB15_45:                              // %next.2272
    cbz	x10, .LBB15_48
// %bb.46:                              // %next.2287.thread
    ldr	x8, [x22, #32]
    cmp	x8, x21
    b.eq	.LBB15_48
.LBB15_47:                              // %next.2296
    ldrb	w8, [x24]
    cmp	w8, #48
    b.ne	.LBB15_50
.LBB15_48:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB15_49:                              // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.LBB15_50:
    adrp	x1, :got:frame_ir_load
    ldr	x1, [x1, :got_lo12:frame_ir_load]
.LBB15_51:                              // %bb.output
    adrp	x8, .LCPI15_0
    dup	v0.2d, x21
    adrp	x9, .LCPI15_1
    adrp	x10, .LCPI15_2
    ldr	q1, [x8, :lo12:.LCPI15_0]
    adrp	x8, .LCPI15_3
    ldr	q2, [x9, :lo12:.LCPI15_1]
    ldr	q3, [x10, :lo12:.LCPI15_2]
    ldr	q4, [x8, :lo12:.LCPI15_3]
    ushl	v1.2d, v0.2d, v1.2d
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, x24
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8192]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    mov	x8, #-1                         // =0xffffffffffffffff
    cmn	w0, #1
    cneg	x0, x8, ne
    b	.LBB15_49
.Lfunc_end15:
    .size	risc_frame_slot, .Lfunc_end15-risc_frame_slot
    .cfi_endproc
                                        // -- End function
    .globl	arm_frame_special               // -- Begin function arm_frame_special
    .p2align	2
    .type	arm_frame_special,@function
arm_frame_special:                      // @arm_frame_special
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-80]!                // 8-byte Folded Spill
    stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 80
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w30, -80
    mov	x22, x1
    ldr	x24, [x1]
    adrp	x1, :got:frame_stp
    ldr	x1, [x1, :got_lo12:frame_stp]
    mov	x20, x0
    mov	x19, x4
    mov	x0, x24
    mov	x21, x3
    mov	x25, x2
    bl	asmx_streq
    mov	x23, x0
    cbnz	x0, .LBB16_2
// %bb.1:                               // %next.2337
    adrp	x1, :got:frame_ldp
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_ldp]
    bl	asmx_streq
    cbz	x0, .LBB16_19
.LBB16_2:                               // %bb.pair
    cmp	x25, #8
    b.hs	.LBB16_4
.LBB16_3:
    mov	x0, xzr
    b	.LBB16_42
.LBB16_4:                               // %next.2407
    adrp	x1, :got:frame_sp
    ldr	x0, [x22, #48]
    ldr	x1, [x1, :got_lo12:frame_sp]
    bl	asmx_streq
    cbz	x0, .LBB16_42
// %bb.5:                               // %next.2417
    ldrb	w8, [x21, #49]
    cbnz	w8, .LBB16_41
// %bb.6:                               // %next.2421
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB16_41
// %bb.7:                               // %next.2429
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB16_41
// %bb.8:                               // %next.2437
    ldr	x8, [x22, #40]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	.LBB16_41
// %bb.9:                               // %next.2445
    ldr	x8, [x22, #56]
    ldr	x24, [x21, #24]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.eq	.LBB16_25
// %bb.10:                              // %next.2445
    cmp	w8, #44
    b.ne	.LBB16_41
// %bb.11:                              // %next.2460
    and	x8, x25, #0xfffffffffffffffe
    cmp	x8, #10
    b.ne	.LBB16_41
// %bb.12:                              // %next.2469
    ldr	x8, [x22, #72]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	.LBB16_41
// %bb.13:                              // %next.2477
    ldr	x8, [x22, #64]
    mov	x1, x19
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    bl	asmx_literal
    cbz	x0, .LBB16_41
// %bb.14:                              // %next.2486
    ldr	x8, [x19]
    cmp	x25, #11
    b.ne	.LBB16_32
// %bb.15:                              // %next.2490
    ldr	x9, [x22, #80]
    mov	x0, #-1                         // =0xffffffffffffffff
    ldrb	w9, [x9]
    cmp	w9, #33
    b.ne	.LBB16_42
// %bb.16:                              // %next.2490
    tbz	x8, #63, .LBB16_42
// %bb.17:                              // %next.2502
    sub	x25, x24, x8
    cmp	x25, #1, lsl #12                // =4096
    b.hi	.LBB16_42
// %bb.18:                              // %next.2509
    movi	v0.2d, #0000000000000000
    lsr	x9, x25, #8
    mov	x8, xzr
    mov	x24, x25
    mov	v0.b[0], w25
    mov	v0.b[1], w9
    str	d0, [x21, #24]
    b	.LBB16_33
.LBB16_19:                              // %next.2345
    adrp	x1, :got:frame_mov
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:frame_mov]
    bl	asmx_streq
    cmp	x25, #4
    ccmp	x0, #0, #4, eq
    b.eq	.LBB16_3
// %bb.20:                              // %next.2357
    adrp	x1, :got:frame_x29
    ldr	x0, [x22, #8]
    ldr	x1, [x1, :got_lo12:frame_x29]
    bl	asmx_streq
    cbz	x0, .LBB16_42
// %bb.21:                              // %next.2367
    adrp	x1, :got:frame_sp
    ldr	x0, [x22, #24]
    ldr	x1, [x1, :got_lo12:frame_sp]
    bl	asmx_streq
    cbz	x0, .LBB16_42
// %bb.22:                              // %next.2377
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB16_41
// %bb.23:                              // %next.2385
    ldr	x8, [x21, #296]
    cbz	x8, .LBB16_41
// %bb.24:                              // %next.2389
    adrp	x2, :got:frame_ir_kill_result
    adrp	x4, :got:frame_x29
    mov	x0, x20
    ldr	x2, [x2, :got_lo12:frame_ir_kill_result]
    ldr	x4, [x4, :got_lo12:frame_x29]
    mov	x1, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	x3, xzr
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_write
.LBB16_25:                              // %bb.after_bracket
    cmp	x25, #8
    b.eq	.LBB16_31
// %bb.26:                              // %bb.after_bracket
    cmp	x25, #10
    b.ne	.LBB16_41
// %bb.27:                              // %next.2521
    ldr	x8, [x22, #64]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB16_41
// %bb.28:                              // %next.2529
    ldr	x8, [x22, #72]
    mov	x1, x19
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    bl	asmx_literal
    cbz	x0, .LBB16_41
// %bb.29:                              // %next.2538
    ldr	x8, [x19]
    subs	x25, x24, x8
    b.lo	.LBB16_41
// %bb.30:                              // %next.2545
    mov	x8, xzr
    b	.LBB16_33
.LBB16_31:
    mov	x8, xzr
.LBB16_32:                              // %bb.access
    mov	x25, x24
.LBB16_33:                              // %bb.access
    orr	w9, w24, w25
    mov	x0, #-1                         // =0xffffffffffffffff
    tst	x9, #0xf
    b.ne	.LBB16_42
// %bb.34:                              // %bb.access
    and	x9, x8, #0x7
    cbnz	x9, .LBB16_42
// %bb.35:                              // %bb.access
    subs	x26, x24, x8
    b.ls	.LBB16_42
// %bb.36:                              // %next.2566
    cmp	x26, #16
    b.lo	.LBB16_42
// %bb.37:                              // %next.2573
    ldr	x1, [x22, #8]
    mov	x0, x20
    mov	x2, x26
    mov	w3, #2                          // =0x2
    mov	x4, x21
    mov	x5, x19
    mov	x6, x23
    bl	risc_frame_slot
    cmp	x0, #1
    b.ne	.LBB16_41
// %bb.38:                              // %next.2593
    ldr	x1, [x22, #24]
    sub	x2, x26, #8
    mov	x0, x20
    mov	w3, #2                          // =0x2
    mov	x4, x21
    mov	x5, x19
    mov	x6, x23
    bl	risc_frame_slot
    cmp	x0, #1
    b.ne	.LBB16_41
// %bb.39:                              // %next.2615
    cmp	x24, x25
    b.ne	.LBB16_43
// %bb.40:
    mov	w0, #1                          // =0x1
    b	.LBB16_42
.LBB16_41:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB16_42:                              // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB16_43:                              // %next.2620
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    mov	x3, x24
    mov	x4, x25
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	frame_release
.Lfunc_end16:
    .size	arm_frame_special, .Lfunc_end16-arm_frame_special
    .cfi_endproc
                                        // -- End function
    .globl	arm_stack_offset                // -- Begin function arm_stack_offset
    .p2align	2
    .type	arm_stack_offset,@function
arm_stack_offset:                       // @arm_stack_offset
    .cfi_startproc
// %bb.0:                               // %entry
    mov	x8, x0
    ldrb	w9, [x8], #1
    cmp	w9, #35
    csel	x0, x0, x8, ne
    b	asmx_literal
.Lfunc_end17:
    .size	arm_stack_offset, .Lfunc_end17-arm_stack_offset
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lift_stack                 // -- Begin function asmx_lift_stack
    .p2align	2
    .type	asmx_lift_stack,@function
asmx_lift_stack:                        // @asmx_lift_stack
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x19, x4
    cmp	x3, #1
    b.ne	.LBB18_3
// %bb.1:                               // %next.2661
    mov	x3, x19
    mov	x4, x5
    bl	x86_frame_instruction
    cmp	x0, #1
    b.ne	.LBB18_5
// %bb.2:                               // %next.2676
    movi	v0.2d, #0000000000000000
    str	d0, [x19, #40]
    b	.LBB18_4
.LBB18_3:                               // %bb.risc
    mov	x4, x19
    bl	risc_frame_instruction
    cmp	x0, #1
    b.ne	.LBB18_5
.LBB18_4:                               // %bb.used
    mov	w0, #1                          // =0x1
    strb	w0, [x19, #48]
.LBB18_5:                               // %bb.done
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end18:
    .size	asmx_lift_stack, .Lfunc_end18-asmx_lift_stack
    .cfi_endproc
                                        // -- End function
    .type	frame_call,@object              // @frame_call
    .section	.rodata,"a",@progbits
    .globl	frame_call
frame_call:
    .asciz	"call"
    .size	frame_call, 5

    .type	frame_callq,@object             // @frame_callq
    .globl	frame_callq
frame_callq:
    .asciz	"callq"
    .size	frame_callq, 6

    .type	frame_bl,@object                // @frame_bl
    .globl	frame_bl
frame_bl:
    .asciz	"bl"
    .size	frame_bl, 3

    .type	frame_blr,@object               // @frame_blr
    .globl	frame_blr
frame_blr:
    .asciz	"blr"
    .size	frame_blr, 4

    .type	frame_jalr,@object              // @frame_jalr
    .globl	frame_jalr
frame_jalr:
    .asciz	"jalr"
    .size	frame_jalr, 5

    .type	frame_jmp,@object               // @frame_jmp
    .globl	frame_jmp
frame_jmp:
    .asciz	"jmp"
    .size	frame_jmp, 4

    .type	frame_jmpq,@object              // @frame_jmpq
    .globl	frame_jmpq
frame_jmpq:
    .asciz	"jmpq"
    .size	frame_jmpq, 5

    .type	frame_b,@object                 // @frame_b
    .globl	frame_b
frame_b:
    .asciz	"b"
    .size	frame_b, 2

    .type	frame_br,@object                // @frame_br
    .globl	frame_br
frame_br:
    .asciz	"br"
    .size	frame_br, 3

    .type	frame_j,@object                 // @frame_j
    .globl	frame_j
frame_j:
    .asciz	"j"
    .size	frame_j, 2

    .type	frame_jr,@object                // @frame_jr
    .globl	frame_jr
frame_jr:
    .asciz	"jr"
    .size	frame_jr, 3

    .type	frame_tail,@object              // @frame_tail
    .globl	frame_tail
frame_tail:
    .asciz	"tail"
    .size	frame_tail, 5

    .type	frame_push,@object              // @frame_push
    .globl	frame_push
frame_push:
    .asciz	"pushq"
    .size	frame_push, 6

    .type	frame_pop,@object               // @frame_pop
    .globl	frame_pop
frame_pop:
    .asciz	"popq"
    .size	frame_pop, 5

    .type	frame_subq,@object              // @frame_subq
    .globl	frame_subq
frame_subq:
    .asciz	"subq"
    .size	frame_subq, 5

    .type	frame_addq,@object              // @frame_addq
    .globl	frame_addq
frame_addq:
    .asciz	"addq"
    .size	frame_addq, 5

    .type	frame_movq,@object              // @frame_movq
    .globl	frame_movq
frame_movq:
    .asciz	"movq"
    .size	frame_movq, 5

    .type	frame_sub,@object               // @frame_sub
    .globl	frame_sub
frame_sub:
    .asciz	"sub"
    .size	frame_sub, 4

    .type	frame_add,@object               // @frame_add
    .globl	frame_add
frame_add:
    .asciz	"add"
    .size	frame_add, 4

    .type	frame_addi,@object              // @frame_addi
    .globl	frame_addi
frame_addi:
    .asciz	"addi"
    .size	frame_addi, 5

    .type	frame_str,@object               // @frame_str
    .globl	frame_str
frame_str:
    .asciz	"str"
    .size	frame_str, 4

    .type	frame_ldr,@object               // @frame_ldr
    .globl	frame_ldr
frame_ldr:
    .asciz	"ldr"
    .size	frame_ldr, 4

    .type	frame_stp,@object               // @frame_stp
    .globl	frame_stp
frame_stp:
    .asciz	"stp"
    .size	frame_stp, 4

    .type	frame_ldp,@object               // @frame_ldp
    .globl	frame_ldp
frame_ldp:
    .asciz	"ldp"
    .size	frame_ldp, 4

    .type	frame_mov,@object               // @frame_mov
    .globl	frame_mov
frame_mov:
    .asciz	"mov"
    .size	frame_mov, 4

    .type	frame_x29,@object               // @frame_x29
    .globl	frame_x29
frame_x29:
    .asciz	"x29"
    .size	frame_x29, 4

    .type	frame_sd,@object                // @frame_sd
    .globl	frame_sd
frame_sd:
    .asciz	"sd"
    .size	frame_sd, 3

    .type	frame_ld,@object                // @frame_ld
    .globl	frame_ld
frame_ld:
    .asciz	"ld"
    .size	frame_ld, 3

    .type	frame_rsp,@object               // @frame_rsp
    .globl	frame_rsp
frame_rsp:
    .asciz	"%rsp"
    .size	frame_rsp, 5

    .type	frame_sp,@object                // @frame_sp
    .globl	frame_sp
frame_sp:
    .asciz	"sp"
    .size	frame_sp, 3

    .type	frame_x2,@object                // @frame_x2
    .globl	frame_x2
frame_x2:
    .asciz	"x2"
    .size	frame_x2, 3

    .type	frame_ra,@object                // @frame_ra
    .globl	frame_ra
frame_ra:
    .asciz	"ra"
    .size	frame_ra, 3

    .type	frame_x1,@object                // @frame_x1
    .globl	frame_x1
frame_x1:
    .asciz	"x1"
    .size	frame_x1, 3

    .type	frame_x30,@object               // @frame_x30
    .globl	frame_x30
frame_x30:
    .asciz	"x30"
    .size	frame_x30, 4

    .type	frame_rax,@object               // @frame_rax
    .globl	frame_rax
frame_rax:
    .asciz	"rax"
    .size	frame_rax, 4

    .type	frame_ir_call,@object           // @frame_ir_call
    .globl	frame_ir_call
frame_ir_call:
    .asciz	"    call #b, #s"
    .size	frame_ir_call, 16

    .type	frame_ir_call_void,@object      // @frame_ir_call_void
    .globl	frame_ir_call_void
frame_ir_call_void:
    .asciz	"    call_void #s"
    .size	frame_ir_call_void, 17

    .type	frame_ir_icall,@object          // @frame_ir_icall
    .globl	frame_ir_icall
frame_ir_icall:
    .asciz	"    .asmx_icall #b, #s, #c"
    .size	frame_ir_icall, 27

    .type	frame_ir_icall_void,@object     // @frame_ir_icall_void
    .globl	frame_ir_icall_void
frame_ir_icall_void:
    .asciz	"    .asmx_icall_void #s, #c"
    .size	frame_ir_icall_void, 28

    .type	frame_ir_tail_return,@object    // @frame_ir_tail_return
    .globl	frame_ir_tail_return
frame_ir_tail_return:
    .asciz	"\n    ret #s\n"
    .size	frame_ir_tail_return, 13

    .type	frame_ir_tail_void,@object      // @frame_ir_tail_void
    .globl	frame_ir_tail_void
frame_ir_tail_void:
    .asciz	"\n    ret\n"
    .size	frame_ir_tail_void, 10

    .type	frame_ir_parameter,@object      // @frame_ir_parameter
    .globl	frame_ir_parameter
frame_ir_parameter:
    .asciz	", #s"
    .size	frame_ir_parameter, 5

    .type	frame_ir_store,@object          // @frame_ir_store
    .globl	frame_ir_store
frame_ir_store:
    .asciz	"    mov __asmx_stack_#0, #s\n"
    .size	frame_ir_store, 29

    .type	frame_ir_load,@object           // @frame_ir_load
    .globl	frame_ir_load
frame_ir_load:
    .asciz	"    mov #s, __asmx_stack_#0\n"
    .size	frame_ir_load, 29

    .type	frame_ir_push,@object           // @frame_ir_push
    .globl	frame_ir_push
frame_ir_push:
    .asciz	"    .asmx_stack_copy __asmx_stack_#0, #s\n"
    .size	frame_ir_push, 42

    .type	frame_ir_pop,@object            // @frame_ir_pop
    .globl	frame_ir_pop
frame_ir_pop:
    .asciz	"    .asmx_stack_copy #s, __asmx_stack_#0\n"
    .size	frame_ir_pop, 42

    .type	frame_ir_kill,@object           // @frame_ir_kill
    .globl	frame_ir_kill
frame_ir_kill:
    .asciz	"    .asmx_kill __asmx_stack_#0\n"
    .size	frame_ir_kill, 32

    .type	frame_ir_kill_result,@object    // @frame_ir_kill_result
    .globl	frame_ir_kill_result
frame_ir_kill_result:
    .asciz	"    .asmx_kill #s\n"
    .size	frame_ir_kill_result, 19

    .type	frame_ir_signed,@object         // @frame_ir_signed
    .globl	frame_ir_signed
frame_ir_signed:
    .asciz	"    mov32s #s, #s\n"
    .size	frame_ir_signed, 19

    .type	frame_ir_fp_copy,@object        // @frame_ir_fp_copy
    .globl	frame_ir_fp_copy
frame_ir_fp_copy:
    .asciz	"    mov #s, __asmx_call_result\n"
    .size	frame_ir_fp_copy, 32

    .type	frame_ir_fp_temp,@object        // @frame_ir_fp_temp
    .globl	frame_ir_fp_temp
frame_ir_fp_temp:
    .asciz	"__asmx_call_result"
    .size	frame_ir_fp_temp, 19

    .type	frame_ir_vector_temp,@object    // @frame_ir_vector_temp
    .globl	frame_ir_vector_temp
frame_ir_vector_temp:
    .asciz	"__asmx_call_vector"
    .size	frame_ir_vector_temp, 19

    .type	frame_ir_vector_copy,@object    // @frame_ir_vector_copy
    .globl	frame_ir_vector_copy
frame_ir_vector_copy:
    .asciz	"    mov __asmx_v_#s_#0, __asmx_v___asmx_call_vector_#0\n"
    .size	frame_ir_vector_copy, 56

    .type	frame_arm_fp_upper,@object      // @frame_arm_fp_upper
    .globl	frame_arm_fp_upper
frame_arm_fp_upper:
    .asciz	"    .asmx_kill __asmx_v_#s_1\n"
    .size	frame_arm_fp_upper, 30

    .type	frame_ir_rv_unbox,@object       // @frame_ir_rv_unbox
    .globl	frame_ir_rv_unbox
frame_ir_rv_unbox:
    .asciz	"    lshr __asmx_call_top, #b, 32\n    eq __asmx_call_boxed, __asmx_call_top, 0xffffffff\n    select __asmx_call_fp_#0, __asmx_call_boxed, #b, 0x7fc00000\n"
    .size	frame_ir_rv_unbox, 152

    .type	frame_ir_rv_argument,@object    // @frame_ir_rv_argument
    .globl	frame_ir_rv_argument
frame_ir_rv_argument:
    .asciz	", __asmx_call_fp_#0"
    .size	frame_ir_rv_argument, 20

    .type	frame_x86_fp_clobbers,@object   // @frame_x86_fp_clobbers
    .globl	frame_x86_fp_clobbers
frame_x86_fp_clobbers:
    .asciz	"    .asmx_kill #s_f32\n    .asmx_kill #s_mid\n    .asmx_kill #s_lo\n    .asmx_kill __asmx_v_#s_1\n    .asmx_kill __asmx_v_#s_2\n    .asmx_kill __asmx_v_#s_3\n"
    .size	frame_x86_fp_clobbers, 153

    .type	frame_arm_fp_clobbers,@object   // @frame_arm_fp_clobbers
    .globl	frame_arm_fp_clobbers
frame_arm_fp_clobbers:
    .asciz	"    .asmx_kill v0\n    .asmx_kill v1\n    .asmx_kill v2\n    .asmx_kill v3\n    .asmx_kill v4\n    .asmx_kill v5\n    .asmx_kill v6\n    .asmx_kill v7\n    .asmx_kill v16\n    .asmx_kill v17\n    .asmx_kill v18\n    .asmx_kill v19\n    .asmx_kill v20\n    .asmx_kill v21\n    .asmx_kill v22\n    .asmx_kill v23\n    .asmx_kill v24\n    .asmx_kill v25\n    .asmx_kill v26\n    .asmx_kill v27\n    .asmx_kill v28\n    .asmx_kill v29\n    .asmx_kill v30\n    .asmx_kill v31\n"
    .size	frame_arm_fp_clobbers, 449

    .type	frame_rv_fp_clobbers,@object    // @frame_rv_fp_clobbers
    .globl	frame_rv_fp_clobbers
frame_rv_fp_clobbers:
    .asciz	"    .asmx_kill freg0\n    .asmx_kill freg1\n    .asmx_kill freg2\n    .asmx_kill freg3\n    .asmx_kill freg4\n    .asmx_kill freg5\n    .asmx_kill freg6\n    .asmx_kill freg7\n    .asmx_kill freg10\n    .asmx_kill freg11\n    .asmx_kill freg12\n    .asmx_kill freg13\n    .asmx_kill freg14\n    .asmx_kill freg15\n    .asmx_kill freg16\n    .asmx_kill freg17\n    .asmx_kill freg28\n    .asmx_kill freg29\n    .asmx_kill freg30\n    .asmx_kill freg31\n"
    .size	frame_rv_fp_clobbers, 433

    .type	frame_x86_clobbers,@object      // @frame_x86_clobbers
    .globl	frame_x86_clobbers
frame_x86_clobbers:
    .asciz	"\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"
    .size	frame_x86_clobbers, 152

    .type	frame_arm_clobbers,@object      // @frame_arm_clobbers
    .globl	frame_arm_clobbers
frame_arm_clobbers:
    .asciz	"\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill __asmx_a64_n\n    .asmx_kill __asmx_a64_z\n    .asmx_kill __asmx_a64_c\n    .asmx_kill __asmx_a64_v\n\n"
    .size	frame_arm_clobbers, 429

    .type	frame_rv_clobbers,@object       // @frame_rv_clobbers
    .globl	frame_rv_clobbers
frame_rv_clobbers:
    .asciz	"\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"
    .size	frame_rv_clobbers, 265

    .section	".note.GNU-stack","",@progbits
