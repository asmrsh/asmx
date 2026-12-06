    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	lift_emit;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	lift_emit                       // -- Begin function lift_emit
    .p2align	2
lift_emit:                              // @lift_emit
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
    .def	lift_gcc_marker;
    .scl	2;
    .type	32;
    .endef
    .globl	lift_gcc_marker                 // -- Begin function lift_gcc_marker
    .p2align	2
lift_gcc_marker:                        // @lift_gcc_marker
// %bb.0:                               // %entry
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    mov	w9, #19502                      // =0x4c2e
    cmp	x1, #1
    movk	w9, #16966, lsl #16
    mov	w10, #19502                     // =0x4c2e
    movk	w10, #17734, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    ccmp	x8, x9, #0, eq
    cset	w9, ne
    cmp	x1, #2
    ccmp	x8, x10, #0, eq
    csel	w8, wzr, w9, eq
    tbnz	w8, #0, .LBB1_5
// %bb.1:                               // %next.33
    ldrb	w8, [x0, #4]
    sub	w8, w8, #58
    cmn	w8, #10
    b.lo	.LBB1_5
// %bb.2:                               // %bb.digits.preheader
    add	x8, x0, #5
    mov	w0, #1                          // =0x1
.LBB1_3:                                // %bb.digits
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w9, [x8], #1
    cbz	w9, .LBB1_6
// %bb.4:                               // %next.49
                                        //   in Loop: Header=BB1_3 Depth=1
    sub	w9, w9, #48
    cmp	w9, #10
    b.lo	.LBB1_3
.LBB1_5:
    mov	x0, xzr
.LBB1_6:                                // %common.ret
    ret
                                        // -- End function
    .def	asmx_lift_native;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lift_native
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
    .globl	asmx_lift_native
    .p2align	2
asmx_lift_native:                       // @asmx_lift_native
.seh_proc asmx_lift_native
// %bb.0:                               // %entry
    sub	sp, sp, #336
    .seh_stackalloc	336
    stp	x19, x20, [sp, #240]            // 16-byte Folded Spill
    .seh_save_regp	x19, 240
    stp	x21, x22, [sp, #256]            // 16-byte Folded Spill
    .seh_save_regp	x21, 256
    stp	x23, x24, [sp, #272]            // 16-byte Folded Spill
    .seh_save_regp	x23, 272
    stp	x25, x26, [sp, #288]            // 16-byte Folded Spill
    .seh_save_regp	x25, 288
    stp	x27, x28, [sp, #304]            // 16-byte Folded Spill
    .seh_save_regp	x27, 304
    str	x30, [sp, #320]                 // 8-byte Spill
    .seh_save_reg	x30, 320
    str	d8, [sp, #328]                  // 8-byte Spill
    .seh_save_freg	d8, 328
    .seh_endprologue
    mov	x28, x5
    stp	x0, x4, [sp, #224]              // 16-byte Folded Spill
    mov	x21, x3
    mov	x20, x2
    mov	x22, x1
    bl	tmpfile
    mov	x19, x0
    cbz	x0, .LBB2_224
// %bb.1:                               // %next.66
    movi	v0.2d, #0000000000000000
    ldr	x26, [x21, #8]
    mov	w8, #2                          // =0x2
    str	d0, [x26, #9184]
    ldrb	w25, [x22, #72]
    ldr	x9, [x21, #32]
    ldr	x11, [x22, #64]
    ldp	x23, x27, [x21, #40]
    ldr	x24, [x20, #16]
    str	x9, [sp, #112]                  // 8-byte Spill
    subs	w9, w25, #14
    str	w9, [sp, #52]                   // 4-byte Spill
    ldrb	w9, [x22, #73]
    str	x11, [sp, #56]                  // 8-byte Spill
    str	w9, [sp, #80]                   // 4-byte Spill
    cset	w9, eq
    cmp	w25, #3
    str	x9, [sp, #88]                   // 8-byte Spill
    and	x9, x25, #0xfe
    cset	w10, eq
    cmp	w25, #11
    str	x10, [sp, #72]                  // 8-byte Spill
    csinc	w10, w10, wzr, ne
    cmp	x9, #4
    csel	x8, x8, xzr, eq
    cmp	w25, #2
    str	w10, [sp, #100]                 // 4-byte Spill
    str	q0, [x20, #160]
    cset	w9, eq
    cinc	x8, x8, eq
    str	w9, [sp, #84]                   // 4-byte Spill
    cmp	w25, #16
    mov	w9, #3                          // =0x3
    ldr	x21, [x21]
    csel	x8, x9, x8, eq
    str	x8, [sp, #216]                  // 8-byte Spill
    cbz	x24, .LBB2_5
.LBB2_2:                                // %next.127
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x25
    bl	asmx_native_word_contract
    cbz	x0, .LBB2_206
// %bb.3:                               // %next.134
                                        //   in Loop: Header=BB2_2 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x2, x24
    bl	asmx_native_extern_line
    mov	x0, x23
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_206
// %bb.4:                               // %next.148
                                        //   in Loop: Header=BB2_2 Depth=1
    ldr	x24, [x24, #32]
    cbnz	x24, .LBB2_2
.LBB2_5:                                // %bb.next_line.preheader
    cmp	w25, #11
    adrp	x9, .LCPI2_0
    stp	x21, x27, [sp, #24]             // 16-byte Folded Spill
    cset	w8, hi
    ldr	q0, [x9, :lo12:.LCPI2_0]
    str	x22, [sp, #8]                   // 8-byte Spill
    str	x8, [sp, #16]                   // 8-byte Spill
    mov	w8, #9184                       // =0x23e0
    mov	x22, xzr
    add	x8, x26, x8
    str	q0, [sp, #192]                  // 16-byte Spill
    mov	x27, xzr
    str	x8, [sp, #136]                  // 8-byte Spill
    adrp	x8, .LCPI2_1
    ldr	q0, [x8, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_2
    stp	xzr, xzr, [sp, #120]            // 16-byte Folded Spill
    str	xzr, [sp, #64]                  // 8-byte Spill
    str	q0, [sp, #144]                  // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI2_2]
    adrp	x8, .LCPI2_3
    str	xzr, [sp, #40]                  // 8-byte Spill
    str	q0, [sp, #176]                  // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI2_3]
    str	xzr, [sp, #104]                 // 8-byte Spill
    str	q0, [sp, #160]                  // 16-byte Spill
.LBB2_6:                                // %bb.next_line
                                        // =>This Inner Loop Header: Depth=1
    ldp	x2, x0, [sp, #216]              // 16-byte Folded Reload
    mov	x1, x26
    ldr	x3, [sp, #232]                  // 8-byte Reload
    mov	x4, x28
    bl	asmx_host_tokenize
    cmn	x0, #1
    b.eq	.LBB2_222
// %bb.7:                               // %bb.next_line
                                        //   in Loop: Header=BB2_6 Depth=1
    cbz	x0, .LBB2_207
// %bb.8:                               // %next.167
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #136]                  // 8-byte Reload
    ldp	q3, q1, [sp, #176]              // 32-byte Folded Reload
    ldp	q2, q4, [sp, #144]              // 32-byte Folded Reload
    ldr	x21, [x26, #24]
    ld1r	{ v0.2d }, [x8]
    ldr	x24, [x26, #792]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    movi	v0.2d, #0000000000000000
    str	d8, [x20, #144]
    str	d0, [x23, #8224]
    cbz	x22, .LBB2_12
// %bb.9:                               // %bb.delay_slot
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    adrp	x1, lift_nop
    add	x1, x1, :lo12:lift_nop
    bl	asmx_streq
    cmp	x24, #1
    and	x8, x0, #0x1
    csel	x8, x8, xzr, eq
    cmp	x22, #3
    b.ls	.LBB2_15
// %bb.10:                              // %bb.sparc_slot
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x22, #5
    b.ne	.LBB2_28
// %bb.11:                              // %bb.sparc_restore
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_sparc_restore
    cmp	x0, #1
    b.eq	.LBB2_30
    b	.LBB2_222
.LBB2_12:                               // %next.180
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x2, [sp, #120]                  // 8-byte Reload
    add	x0, x26, #24
    mov	x1, x24
    bl	asmx_native_data_line
    cbz	x0, .LBB2_23
// %bb.13:                              // %next.180
                                        //   in Loop: Header=BB2_6 Depth=1
    cmn	x0, #1
    b.eq	.LBB2_222
// %bb.14:                              // %next.193
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x0, #1
    mov	x22, xzr
    cset	w8, eq
    str	x8, [sp, #120]                  // 8-byte Spill
    b	.LBB2_6
.LBB2_15:                               // %next.536
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x22, #1
    b.eq	.LBB2_35
// %bb.16:                              // %bb.mips_slot
                                        //   in Loop: Header=BB2_6 Depth=1
    cbnz	x8, .LBB2_20
// %bb.17:                              // %next.544
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #40]                   // 8-byte Reload
    cbz	x8, .LBB2_222
// %bb.18:                              // %next.546
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x4, [sp, #112]                  // 8-byte Reload
    ldr	x6, [sp, #64]                   // 8-byte Reload
    add	x1, x23, #2, lsl #12            // =8192
    ldr	x7, [sp, #88]                   // 8-byte Reload
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	w5, #1                          // =0x1
    bl	asmx_lower_mips_o32
    cmp	x0, #1
    b.ne	.LBB2_222
// %bb.19:                              // %next.566
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x23
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_222
.LBB2_20:                               // %bb.delayed_transfer
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x22, #2
    mov	w8, #1                          // =0x1
    mov	x22, xzr
    cinc	x21, x8, eq
    b.ne	.LBB2_36
// %bb.21:                              // %bb.delayed_transfer
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #104]                  // 8-byte Reload
    cbz	x8, .LBB2_36
// %bb.22:                              // %next.582
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x8, #16]
    adrp	x9, lift_void_return
    add	x9, x9, :lo12:lift_void_return
    mov	x22, xzr
    cmp	x8, #6
    ldr	x8, [sp, #112]                  // 8-byte Reload
    csel	x0, x9, x8, eq
    b	.LBB2_65
.LBB2_23:                               // %bb.text_line
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #1
    b.ne	.LBB2_39
// %bb.24:                              // %bb.text_line
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	.LBB2_39
// %bb.25:                              // %next.204
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x0, x26, #24
    mov	x1, x24
    mov	x2, x20
    bl	asmx_x86_frame_registers
    cbz	x0, .LBB2_221
// %bb.26:                              // %next.213
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x20, #168]
    cbz	x8, .LBB2_58
.LBB2_27:                               // %bb.x86_setcc
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    add	x4, x20, #40
    mov	x0, x23
    mov	x3, x24
    mov	x5, x20
    bl	asmx_lower_x86_setcc
    ldr	w22, [sp, #84]                  // 4-byte Reload
    cbnz	x0, .LBB2_70
    b	.LBB2_54
.LBB2_28:                               // %next.592
                                        //   in Loop: Header=BB2_6 Depth=1
    cbnz	x8, .LBB2_31
// %bb.29:                              // %next.594
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x6, [sp, #112]                  // 8-byte Reload
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    mov	w5, #1                          // =0x1
    bl	asmx_lower_sparc
    cmp	x0, #1
    b.ne	.LBB2_222
.LBB2_30:                               // %next.623
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x23
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_222
.LBB2_31:                               // %bb.sparc_transfer
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x22, #5
    b.hi	.LBB2_37
// %bb.32:                              // %bb.sparc_return
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #104]                  // 8-byte Reload
    cbz	x8, .LBB2_46
// %bb.33:                              // %next.637
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x2, [x8, #16]
    cmp	x2, #6
    b.ne	.LBB2_44
// %bb.34:                              //   in Loop: Header=BB2_6 Depth=1
    mov	x22, xzr
    adrp	x0, lift_void_return
    add	x0, x0, :lo12:lift_void_return
    b	.LBB2_47
.LBB2_35:                               // %next.540
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [sp, #128]                 // 8-byte Reload
    mov	x22, xzr
    cbnz	x8, .LBB2_6
    b	.LBB2_223
.LBB2_36:                               //   in Loop: Header=BB2_6 Depth=1
    ldr	x0, [sp, #112]                  // 8-byte Reload
    b	.LBB2_65
.LBB2_37:                               // %bb.sparc_branch
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x22, #7
    b.eq	.LBB2_62
// %bb.38:                              //   in Loop: Header=BB2_6 Depth=1
    mov	x22, xzr
    b	.LBB2_63
.LBB2_39:                               // %bb.try_arm_tls
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #2
    b.ne	.LBB2_48
// %bb.40:                              // %bb.try_arm_tls
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	.LBB2_48
// %bb.41:                              // %next.289
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x0, x26, #24
    add	x3, x23, #2, lsl #12            // =8192
    mov	x1, x24
    mov	x2, x20
    bl	asmx_arm_frame_registers
    cbz	x0, .LBB2_221
// %bb.42:                              // %next.300
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_arm_tls_pointer
    cbnz	x0, .LBB2_70
// %bb.43:                              // %bb.arm_reservation
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_arm_reservation
    cbnz	x0, .LBB2_70
    b	.LBB2_57
.LBB2_44:                               // %next.643
                                        //   in Loop: Header=BB2_6 Depth=1
    and	x8, x2, #0xfffffffffffffffe
    cmp	x8, #4
    b.ne	.LBB2_46
// %bb.45:                              // %next.649
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    mov	x0, x23
    bl	asmx_sparc_float_return
    mov	x22, xzr
    mov	x0, x23
    b	.LBB2_47
.LBB2_46:                               //   in Loop: Header=BB2_6 Depth=1
    mov	x22, xzr
    adrp	x0, lift_sparc_return
    add	x0, x0, :lo12:lift_sparc_return
.LBB2_47:                               // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w21, #2                         // =0x2
    b	.LBB2_65
.LBB2_48:                               // %bb.try_rv32_pointer
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #100]                  // 4-byte Reload
    cmp	x27, #1
    eor	w8, w8, #0x1
    csinc	w8, w8, wzr, eq
    tbnz	w8, #0, .LBB2_50
// %bb.49:                              // %next.318
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x3, [sp, #72]                   // 8-byte Reload
    add	x0, x26, #24
    mov	x1, x24
    mov	x2, x20
    bl	asmx_rv_frame_registers
    cbz	x0, .LBB2_221
.LBB2_50:                               // %bb.rv32_pointer
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #11
    mov	w22, wzr
    b.ne	.LBB2_54
// %bb.51:                              // %bb.rv32_pointer
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	.LBB2_54
// %bb.52:                              // %next.334
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x4, [sp, #64]                   // 8-byte Reload
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x5, x20
    bl	asmx_lower_rv32_pointer
    cbnz	x0, .LBB2_70
// %bb.53:                              //   in Loop: Header=BB2_6 Depth=1
    mov	w22, wzr
.LBB2_54:                               // %next.354
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #100]                  // 4-byte Reload
    cmp	x27, #1
    eor	w8, w8, #0x1
    csinc	w8, w8, wzr, eq
    tbnz	w8, #0, .LBB2_56
// %bb.55:                              // %next.359
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    mov	x5, x25
    bl	asmx_lower_rv_reservation
    cbnz	x0, .LBB2_70
.LBB2_56:                               // %bb.pointers
                                        //   in Loop: Header=BB2_6 Depth=1
    tbz	w22, #0, .LBB2_67
.LBB2_57:                               // %bb.arm_symbol
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_arm_address
    b	.LBB2_70
.LBB2_58:                               // %next.217
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_x86_tls_dynamic
    cbnz	x0, .LBB2_70
// %bb.59:                              // %next.230
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_x86_tls_module
    cbnz	x0, .LBB2_70
// %bb.60:                              // %next.243
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_x86_tls_initial
    cbnz	x0, .LBB2_70
// %bb.61:                              // %next.256
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_x86_tls_pointer
    cbnz	x0, .LBB2_70
    b	.LBB2_27
.LBB2_62:                               // %next.661
                                        //   in Loop: Header=BB2_6 Depth=1
    movi	v0.2d, #0000000000000000
    mov	x22, xzr
    stur	d0, [x20, #40]
.LBB2_63:                               // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x0, [sp, #112]                  // 8-byte Reload
.LBB2_64:                               // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w21, #1                         // =0x1
.LBB2_65:                               // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    mov	x27, x21
.LBB2_66:                               // %bb.stack
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [sp, #128]                 // 8-byte Reload
    b.ne	.LBB2_6
    b	.LBB2_223
.LBB2_67:                               // %next.392
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #3
    b.ne	.LBB2_74
// %bb.68:                              // %next.392
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	.LBB2_74
// %bb.69:                              // %next.397
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_rv_address
.LBB2_70:                               // %bb.symbol_status
                                        //   in Loop: Header=BB2_6 Depth=1
    cbz	x0, .LBB2_74
// %bb.71:                              // %bb.symbol_status
                                        //   in Loop: Header=BB2_6 Depth=1
    cmn	x0, #1
    b.eq	.LBB2_222
// %bb.72:                              // %next.425
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x23
.LBB2_73:                               // %next.425
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x1, x19
    bl	fputs
    mov	x22, xzr
    cmn	w0, #1
    b	.LBB2_66
.LBB2_74:                               // %bb.labels
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    adrp	x1, lift_globl
    add	x1, x1, :lo12:lift_globl
    bl	asmx_streq
    cbnz	x0, .LBB2_76
// %bb.75:                              // %next.440
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    adrp	x1, lift_global
    add	x1, x1, :lo12:lift_global
    bl	asmx_streq
    cbz	x0, .LBB2_83
.LBB2_76:                               // %bb.global_label
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #2
    b.ne	.LBB2_222
// %bb.77:                              // %next.668
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x0, [sp, #128]                  // 8-byte Reload
    cbz	x0, .LBB2_81
// %bb.78:                              // %next.670
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #80]                   // 4-byte Reload
    cbnz	w8, .LBB2_225
// %bb.79:                              // %next.670
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #2
    b.ne	.LBB2_225
// %bb.80:                              // %next.676
                                        //   in Loop: Header=BB2_6 Depth=1
    bl	free
    mov	x27, xzr
.LBB2_81:                               // %bb.copy_name
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [x26, #32]
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB2_206
// %bb.82:                              // %next.685
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	strdup
    mov	x22, xzr
    mov	x21, xzr
    str	x0, [sp, #128]                  // 8-byte Spill
    cbnz	x0, .LBB2_6
    b	.LBB2_223
.LBB2_83:                               // %next.448
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #2
    b.ne	.LBB2_94
// %bb.84:                              // %next.452
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x26, #32]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB2_94
// %bb.85:                              // %bb.label
                                        //   in Loop: Header=BB2_6 Depth=1
    cbz	x27, .LBB2_125
// %bb.86:                              // %next.692
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    mov	x1, x27
    bl	lift_gcc_marker
    mov	x22, xzr
    cbnz	x0, .LBB2_6
// %bb.87:                              // %next.699
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    adrp	x1, lift_end
    add	x1, x1, :lo12:lift_end
    mov	w2, #10                         // =0xa
    bl	strncmp
    cbz	w0, .LBB2_162
// %bb.88:                              // %bb.block
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #48]
    cbnz	w8, .LBB2_222
// %bb.89:                              // %next.716
                                        //   in Loop: Header=BB2_6 Depth=1
    movi	v0.2d, #0000000000000000
    mov	w8, #1                          // =0x1
    mov	x0, x21
    strb	w8, [x20, #49]
    str	d0, [x20, #40]
    bl	asmx_native_label
    cbz	x0, .LBB2_222
// %bb.90:                              // %next.725
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x24, x0
    cmp	w25, #11
    b.hi	.LBB2_93
// %bb.91:                              // %next.725
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w8, #2060                       // =0x80c
    lsr	w8, w8, w25
    tbz	w8, #0, .LBB2_93
// %bb.92:                              // %next.730
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_reservation_label
    cbz	x0, .LBB2_222
.LBB2_93:                               // %bb.emit_block
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x2, x23, #2, lsl #12            // =8192
    mov	x0, x23
    adrp	x1, lift_block
    add	x1, x1, :lo12:lift_block
    mov	x3, x24
    bl	asmx_render
    mov	x0, x23
    mov	x1, x19
    bl	fputs
    mov	x22, xzr
    cmn	w0, #1
    b	.LBB2_120
.LBB2_94:                               // %bb.metadata
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x21]
    cmp	w8, #46
    b.ne	.LBB2_105
// %bb.95:                              // %next.466
                                        //   in Loop: Header=BB2_6 Depth=1
    and	x8, x25, #0xfe
    cmp	x8, #14
    b.ne	.LBB2_97
// %bb.96:                              // %next.468
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x2, [sp, #40]                   // 8-byte Reload
    add	x0, x26, #24
    mov	x1, x24
    bl	asmx_mips_o32_reorder
    str	x0, [sp, #40]                   // 8-byte Spill
.LBB2_97:                               // %bb.known_metadata
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #16
    b.ne	.LBB2_99
// %bb.98:                              // %next.477
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	asmx_sparc_metadata
    mov	x22, xzr
    cbnz	x0, .LBB2_6
.LBB2_99:                               // %bb.general_metadata
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	asmx_native_metadata
    mov	x22, xzr
    cbnz	x0, .LBB2_6
// %bb.100:                             // %next.487
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    adrp	x1, lift_section
    add	x1, x1, :lo12:lift_section
    bl	asmx_streq
    cbz	x0, .LBB2_222
// %bb.101:                             // %next.487
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #2
    b.ne	.LBB2_222
// %bb.102:                             // %next.487
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #2
    b.lo	.LBB2_222
// %bb.103:                             // %next.503
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [x26, #32]
    adrp	x1, lift_gnu_stack
    add	x1, x1, :lo12:lift_gnu_stack
    mov	x0, x21
    bl	asmx_streq
    mov	x22, xzr
    mov	w27, #2                         // =0x2
    cbnz	x0, .LBB2_6
// %bb.104:                             // %next.513
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    adrp	x1, lift_quoted_stack
    add	x1, x1, :lo12:lift_quoted_stack
    bl	asmx_streq
    ldr	x21, [sp, #128]                 // 8-byte Reload
    mov	x22, xzr
    mov	w27, #2                         // =0x2
    cbnz	x0, .LBB2_6
    b	.LBB2_223
.LBB2_105:                              // %bb.opcode
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	.LBB2_222
// %bb.106:                             // %next.849
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x22, [sp, #32]                  // 8-byte Reload
    cmp	w25, #3
    b.ls	.LBB2_112
.LBB2_107:                              // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #9
    b.gt	.LBB2_121
// %bb.108:                             // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #3
    b.gt	.LBB2_135
// %bb.109:                             // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #1
    b.eq	.LBB2_154
// %bb.110:                             // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #2
    b.eq	.LBB2_169
// %bb.111:                             // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #3
    b.eq	.LBB2_139
    b	.LBB2_164
.LBB2_112:                              // %next.853
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x26, #24
    mov	x0, x19
    mov	x2, x24
    mov	x3, x25
    mov	x4, x20
    mov	x5, x23
    bl	asmx_lift_tail
    tbnz	x0, #63, .LBB2_222
// %bb.113:                             // %next.870
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x22, xzr
    mov	w27, #2                         // =0x2
    cbnz	x0, .LBB2_6
// %bb.114:                             // %next.872
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #1
    b.ne	.LBB2_118
// %bb.115:                             // %next.876
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x21]
    cmp	w8, #106
    b.ne	.LBB2_118
// %bb.116:                             // %next.882
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #48]
    cbnz	w8, .LBB2_222
// %bb.117:                             // %next.886
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          // =0x1
    strb	w8, [x20, #49]
.LBB2_118:                              // %bb.stack
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x26, #24
    mov	x0, x19
    mov	x2, x24
    mov	x3, x25
    mov	x4, x20
    mov	x5, x23
    bl	asmx_lift_stack
    cbz	x0, .LBB2_153
// %bb.119:                             // %bb.stack
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x22, xzr
    cmn	x0, #1
.LBB2_120:                              // %bb.stack
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w27, #1                         // =0x1
    b	.LBB2_66
.LBB2_121:                              // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #13
    b.le	.LBB2_137
// %bb.122:                             // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #52]                   // 4-byte Reload
    cmp	w8, #2
    b.hs	.LBB2_159
// %bb.123:                             // %bb.mips_o32
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x4, [sp, #112]                  // 8-byte Reload
    ldr	x6, [sp, #64]                   // 8-byte Reload
    add	x1, x23, #2, lsl #12            // =8192
    ldr	x7, [sp, #88]                   // 8-byte Reload
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x5, xzr
    bl	asmx_lower_mips_o32
    mov	x21, x0
    cmp	x0, #3
    b.eq	.LBB2_171
// %bb.124:                             // %bb.mips_o32
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x21, #4
    mov	w22, #2                         // =0x2
    mov	w27, #1                         // =0x1
    b.eq	.LBB2_6
    b	.LBB2_180
.LBB2_125:                              // %bb.function_entry
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x24, [sp, #128]                 // 8-byte Reload
    cbnz	x24, .LBB2_130
// %bb.126:                             // %next.756
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #80]                   // 4-byte Reload
    cbnz	w8, .LBB2_128
// %bb.127:                             // %next.758
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_get_native_signature
    cbz	x0, .LBB2_206
.LBB2_128:                              // %bb.implicit_entry
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	asmx_is_identifier
    cbz	x0, .LBB2_206
// %bb.129:                             // %next.770
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	strdup
    mov	x24, x0
    cbz	x0, .LBB2_206
.LBB2_130:                              // %bb.match_entry
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    mov	x1, x24
    bl	asmx_streq
    cbz	x0, .LBB2_226
// %bb.131:                             // %next.782
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x24
    mov	x1, x20
    bl	asmx_get_native_signature
    str	x0, [sp, #104]                  // 8-byte Spill
    cbz	x0, .LBB2_145
// %bb.132:                             // %next.789
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x0, #8]
    cbnz	x8, .LBB2_226
// %bb.133:                             // %next.793
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x1, x25
    mov	x21, x0
    bl	asmx_native_word_contract
    cbz	x0, .LBB2_226
// %bb.134:                             // %next.800
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          // =0x1
    ldp	q5, q4, [sp, #176]              // 32-byte Folded Reload
    str	x8, [x21, #8]
    ldp	q7, q6, [sp, #144]              // 32-byte Folded Reload
    ldr	x8, [x20, #8]
    sub	x8, x8, #1
    dup	v0.2d, x8
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    ldr	x8, [x21]
    str	x8, [sp, #56]                   // 8-byte Spill
    ldr	x8, [x21, #16]
    b	.LBB2_147
.LBB2_135:                              // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    sub	w8, w25, #4
    cmp	w8, #2
    b.hs	.LBB2_164
// %bb.136:                             // %bb.arm
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x25
    bl	asmx_lower_arm32
    b	.LBB2_179
.LBB2_137:                              // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #10
    b.eq	.LBB2_163
// %bb.138:                             // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #11
    b.ne	.LBB2_164
.LBB2_139:                              // %bb.maybe_rv_float
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x25
    bl	asmx_lower_rv_atomic
    cbnz	x0, .LBB2_179
// %bb.140:                             // %next.1075
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #3
    b.ne	.LBB2_142
// %bb.141:                             // %next.1079
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_rv_float
    cbnz	x0, .LBB2_179
.LBB2_142:                              // %bb.integer_risc
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x25
    bl	asmx_lower_data_address
    cbnz	x0, .LBB2_179
// %bb.143:                             // %next.1103
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x25
    bl	asmx_lower_risc_integer
    cbnz	x0, .LBB2_179
// %bb.144:                             // %next.1116
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x25
    bl	asmx_lower_risc_full
    b	.LBB2_179
.LBB2_145:                              // %bb.positional_arity
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #80]                   // 4-byte Reload
    cbz	w8, .LBB2_226
// %bb.146:                             //   in Loop: Header=BB2_6 Depth=1
    ldp	q5, q4, [sp, #176]              // 32-byte Folded Reload
    mov	x8, xzr
    ldp	q7, q6, [sp, #144]              // 32-byte Folded Reload
.LBB2_147:                              // %bb.function_header
                                        //   in Loop: Header=BB2_6 Depth=1
    dup	v0.2d, x8
    mov	x0, x20
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #152]
    bl	asmx_reset_native_stack
    and	x8, x25, #0xfe
    cmp	x8, #14
    b.ne	.LBB2_149
// %bb.148:                             // %next.822
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [sp, #104]                 // 8-byte Reload
    mov	x0, x21
    bl	asmx_mips_o32_pointer_mask
    mov	x4, x21
    b	.LBB2_151
.LBB2_149:                              // %bb.rv32_header
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x4, [sp, #104]                  // 8-byte Reload
    cmp	w25, #11
    b.ne	.LBB2_152
// %bb.150:                             // %next.827
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x4
    bl	asmx_rv32_pointer_mask
    ldr	x4, [sp, #104]                  // 8-byte Reload
.LBB2_151:                              // %bb.write_header
                                        //   in Loop: Header=BB2_6 Depth=1
    str	x0, [sp, #64]                   // 8-byte Spill
.LBB2_152:                              // %bb.write_header
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x3, [sp, #56]                   // 8-byte Reload
    mov	x0, x19
    mov	x1, x24
    mov	x2, x25
    mov	x5, x23
    bl	asmx_native_header
    mov	x22, xzr
    mov	w27, #1                         // =0x1
    mov	x21, x24
    str	x24, [sp, #128]                 // 8-byte Spill
    cbz	w0, .LBB2_6
    b	.LBB2_223
.LBB2_153:                              // %next.907
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x22, [sp, #32]                  // 8-byte Reload
    cmp	w25, #1
    b.ne	.LBB2_165
.LBB2_154:                              // %bb.x86_registers
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    bl	asmx_lower_x86_division
    cbnz	x0, .LBB2_179
// %bb.155:                             // %next.959
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    add	x4, x20, #40
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_x86_atomic
    cbnz	x0, .LBB2_179
// %bb.156:                             // %next.972
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x22
    mov	x3, x24
    bl	asmx_lower_x86_packed
    cbnz	x0, .LBB2_170
// %bb.157:                             // %next.983
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    add	x4, x20, #40
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_x86_float
    cbnz	x0, .LBB2_179
// %bb.158:                             // %next.996
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    add	x4, x20, #40
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_x86_full
    b	.LBB2_179
.LBB2_159:                              // %bb.registers
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #16
    b.ne	.LBB2_164
// %bb.160:                             // %bb.sparc_registers
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x6, [sp, #112]                  // 8-byte Reload
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x20
    mov	x5, xzr
    bl	asmx_lower_sparc
    mov	x21, x0
    cmp	x0, #3
    b.lo	.LBB2_180
// %bb.161:                             // %next.1204
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x22, x21, #1
    cmp	x21, #4
    mov	w27, #1                         // =0x1
    mov	x0, x23
    mov	w21, #1                         // =0x1
    b.ls	.LBB2_6
    b	.LBB2_65
.LBB2_162:                              // %next.708
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [sp, #128]                 // 8-byte Reload
    mov	x22, xzr
    cmp	x27, #2
    mov	w27, #2                         // =0x2
    b.eq	.LBB2_6
    b	.LBB2_223
.LBB2_163:                              // %bb.i386
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x4, [sp, #56]                   // 8-byte Reload
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    add	x5, x20, #40
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_i386
    b	.LBB2_179
.LBB2_164:                              // %bb.other
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    mov	x4, x25
    bl	asmx_lower_other
    b	.LBB2_179
.LBB2_165:                              // %next.909
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x21]
    cmp	w25, #2
    and	w8, w8, #0xff
    b.ne	.LBB2_172
// %bb.166:                             // %bb.arm_control
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w8, #98
    b.eq	.LBB2_174
// %bb.167:                             // %switch.early.test
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrh	w8, [x21]
    mov	w9, #25187                      // =0x6263
    cmp	w8, w9
    b.eq	.LBB2_174
// %bb.168:                             // %switch.early.test
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w9, #25204                      // =0x6274
    cmp	w8, w9
    b.eq	.LBB2_174
.LBB2_169:                              // %next.1018
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x22
    mov	x3, x24
    bl	asmx_lower_arm_packed
    cbz	x0, .LBB2_176
.LBB2_170:                              //   in Loop: Header=BB2_6 Depth=1
    mov	x27, x0
    ldr	x0, [sp, #32]                   // 8-byte Reload
    b	.LBB2_73
.LBB2_171:                              //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x23
    mov	x22, x21
    b	.LBB2_64
.LBB2_172:                              // %bb.control_check
                                        //   in Loop: Header=BB2_6 Depth=1
    sub	w8, w8, #98
    cmp	w8, #8
    b.hi	.LBB2_107
// %bb.173:                             // %bb.control_check
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w9, #259                        // =0x103
    lsr	w8, w9, w8
    tbz	w8, #0, .LBB2_107
.LBB2_174:                              // %next.939
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #48]
    cbnz	w8, .LBB2_222
// %bb.175:                             // %next.943
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          // =0x1
    strb	w8, [x20, #49]
    b	.LBB2_107
.LBB2_176:                              // %next.1029
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_arm_atomic
    cbnz	x0, .LBB2_179
// %bb.177:                             // %next.1040
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_arm_flags
    cbnz	x0, .LBB2_179
// %bb.178:                             // %next.1051
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x2, x26, #24
    mov	x0, x23
    mov	x3, x24
    bl	asmx_lower_arm_float
    cbz	x0, .LBB2_142
.LBB2_179:                              // %bb.status
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x21, x0
.LBB2_180:                              // %bb.status
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x21, #2
    b.eq	.LBB2_183
// %bb.181:                             // %bb.status
                                        //   in Loop: Header=BB2_6 Depth=1
    cbz	x21, .LBB2_222
// %bb.182:                             //   in Loop: Header=BB2_6 Depth=1
    mov	x22, xzr
    mov	x0, x23
    b	.LBB2_65
.LBB2_183:                              // %next.1217
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x20, #24]
    cbnz	x8, .LBB2_222
// %bb.184:                             // %next.1221
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #50]
    cbz	w8, .LBB2_222
// %bb.185:                             // %next.1225
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #104]                  // 8-byte Reload
    cbz	x8, .LBB2_200
// %bb.186:                             // %next.1229
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x24, [x8, #16]
    cmp	x24, #6
    b.ne	.LBB2_188
// %bb.187:                             //   in Loop: Header=BB2_6 Depth=1
    adrp	x0, lift_void_return
    add	x0, x0, :lo12:lift_void_return
    b	.LBB2_201
.LBB2_188:                              // %next.1235
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #11
    b.ne	.LBB2_191
// %bb.189:                             // %next.1235
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #1
    b.ne	.LBB2_191
// %bb.190:                             //   in Loop: Header=BB2_6 Depth=1
    adrp	x0, lift_rv32_return
    add	x0, x0, :lo12:lift_rv32_return
    b	.LBB2_201
.LBB2_191:                              // %next.1242
                                        //   in Loop: Header=BB2_6 Depth=1
    and	x8, x24, #0x6
    cmp	x8, #4
    ccmp	x24, #7, #2, ne
    b.lo	.LBB2_200
// %bb.192:                             // %bb.typed_result
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x25
    mov	x1, xzr
    mov	x2, x24
    bl	asmx_native_fp_register
    cmp	w25, #1
    mov	x21, x0
    b.ne	.LBB2_195
// %bb.193:                             // %bb.x86_result
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #4
    mov	x0, x23
    b.eq	.LBB2_198
// %bb.194:                             // %next.1299
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #6
    mov	w8, #2                          // =0x2
    mov	x0, xzr
    csel	x24, x8, xzr, hi
    bl	asmx_x86_packed_name
    mov	x2, x0
    add	x1, x23, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x3, x24
    bl	asmx_x86_sync_low
    b	.LBB2_198
.LBB2_195:                              // %next.1262
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #2
    b.ne	.LBB2_202
// %bb.196:                             // %next.1262
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #6
    b.ls	.LBB2_202
// %bb.197:                             // %bb.arm_result
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x2, x21
    mov	x3, xzr
    bl	asmx_arm_vector_low
.LBB2_198:                              // %bb.x86_return
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x2, x23, #2, lsl #12            // =8192
.LBB2_199:                              // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    adrp	x1, lift_typed_return
    add	x1, x1, :lo12:lift_typed_return
    mov	x3, x21
    bl	asmx_render
.LBB2_200:                              // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    mov	x0, x23
.LBB2_201:                              // %bb.emit
                                        //   in Loop: Header=BB2_6 Depth=1
    ldr	x22, [sp, #16]                  // 8-byte Reload
    b	.LBB2_47
.LBB2_202:                              // %next.1267
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	w25, #3
    b.ne	.LBB2_205
// %bb.203:                             // %next.1267
                                        //   in Loop: Header=BB2_6 Depth=1
    cmp	x24, #4
    b.ne	.LBB2_205
// %bb.204:                             // %bb.boxed_return
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x2, x21
    bl	asmx_rv_return_float
    b	.LBB2_200
.LBB2_205:                              // %next.1276
                                        //   in Loop: Header=BB2_6 Depth=1
    add	x2, x23, #2, lsl #12            // =8192
    mov	x0, x23
    b	.LBB2_199
.LBB2_206:
    mov	x21, xzr
    b	.LBB2_223
.LBB2_207:                              // %bb.done
    ldp	x8, x9, [x20, #176]
    orr	x8, x9, x8
    cbnz	x8, .LBB2_222
// %bb.208:                             // %next.1349
    ldr	x8, [x20, #160]
    ldr	x21, [sp, #128]                 // 8-byte Reload
    cbnz	x8, .LBB2_223
// %bb.209:                             // %next.1353
    ldr	x8, [x20, #168]
    cbnz	x8, .LBB2_223
// %bb.210:                             // %next.1357
    ldr	x8, [x20, #88]
    cbnz	x8, .LBB2_223
// %bb.211:                             // %next.1361
    ldp	x8, x9, [x20, #64]
    orr	x8, x9, x8
    cbnz	x8, .LBB2_223
// %bb.212:                             // %next.1361
    cbnz	x22, .LBB2_223
// %bb.213:                             // %next.1361
    cmp	x27, #2
    b.ne	.LBB2_223
// %bb.214:                             // %next.1376
    ldr	x8, [x20, #8]
    cbnz	x8, .LBB2_223
// %bb.215:                             // %bb.seen_externals.preheader
    ldr	x8, [x20, #16]
    ldr	x10, [sp, #8]                   // 8-byte Reload
    ldr	x6, [sp, #24]                   // 8-byte Reload
    cbz	x8, .LBB2_218
.LBB2_216:                              // %next.1384
                                        // =>This Inner Loop Header: Depth=1
    ldr	x9, [x8, #8]
    cmp	x9, #3
    b.eq	.LBB2_223
// %bb.217:                             // %next.1390
                                        //   in Loop: Header=BB2_216 Depth=1
    ldr	x8, [x8, #32]
    cbnz	x8, .LBB2_216
.LBB2_218:                              // %bb.verify
    ldp	x0, x5, [sp, #224]              // 16-byte Folded Reload
    mov	w8, #8256                       // =0x2040
    ldr	x1, [x10, #16]
    ldr	x3, [x10, #96]
    add	x4, x23, x8
    mov	x2, x25
    bl	asmx_verify_native
    cbnz	w0, .LBB2_223
// %bb.219:                             // %next.1415
    mov	x0, x19
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbnz	w0, .LBB2_223
// %bb.220:                             // %next.1422
    mov	x0, x21
    bl	free
    b	.LBB2_224
.LBB2_221:                              // %bb.unsaved_register
    adrp	x1, lift_unsaved
    add	x1, x1, :lo12:lift_unsaved
    add	x2, x23, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x3, xzr
    str	d8, [x23, #8192]
    bl	asmx_render
    fmov	s1, w23
    dup	v0.2d, x23
    lsr	w8, w23, #8
    ldp	q4, q2, [sp, #176]              // 32-byte Folded Reload
    ldr	q3, [sp, #160]                  // 16-byte Reload
    mov	v1.s[1], w8
    ushl	v3.2d, v0.2d, v3.2d
    ldr	x8, [sp, #24]                   // 8-byte Reload
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v3.4s, v0.4s
    xtn2	v1.4s, v2.2d
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8, #152]
.LBB2_222:                              // %bb.release
    ldr	x21, [sp, #128]                 // 8-byte Reload
.LBB2_223:                              // %bb.release
    mov	x0, x20
    bl	asmx_clear_x86_tls
    mov	x0, x20
    bl	asmx_clear_reservation
    mov	x0, x20
    bl	asmx_clear_addresses
    mov	x0, x21
    bl	free
    mov	x0, x19
    bl	fclose
    mov	x19, xzr
.LBB2_224:                              // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldr	d8, [sp, #328]                  // 8-byte Reload
    .seh_save_freg	d8, 328
    ldr	x30, [sp, #320]                 // 8-byte Reload
    .seh_save_reg	x30, 320
    ldp	x27, x28, [sp, #304]            // 16-byte Folded Reload
    .seh_save_regp	x27, 304
    ldp	x25, x26, [sp, #288]            // 16-byte Folded Reload
    .seh_save_regp	x25, 288
    ldp	x23, x24, [sp, #272]            // 16-byte Folded Reload
    .seh_save_regp	x23, 272
    ldp	x21, x22, [sp, #256]            // 16-byte Folded Reload
    .seh_save_regp	x21, 256
    ldp	x19, x20, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x19, 240
    add	sp, sp, #336
    .seh_stackalloc	336
    .seh_endepilogue
    ret
.LBB2_225:
    mov	x21, x0
    b	.LBB2_223
.LBB2_226:
    mov	x21, x24
    b	.LBB2_223
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	lift_globl                      // @lift_globl
lift_globl:
    .asciz	".globl"

    .globl	lift_global                     // @lift_global
lift_global:
    .asciz	".global"

    .globl	lift_end                        // @lift_end
lift_end:
    .asciz	".Lfunc_end"

    .globl	lift_section                    // @lift_section
lift_section:
    .asciz	".section"

    .globl	lift_gnu_stack                  // @lift_gnu_stack
lift_gnu_stack:
    .asciz	".note.GNU-stack"

    .globl	lift_quoted_stack               // @lift_quoted_stack
lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""

    .globl	lift_nop                        // @lift_nop
lift_nop:
    .asciz	"nop"

    .globl	lift_block                      // @lift_block
lift_block:
    .asciz	"asmx_bb_#s:\n"

    .globl	lift_void_return                // @lift_void_return
lift_void_return:
    .asciz	"    ret\n"

    .globl	lift_typed_return               // @lift_typed_return
lift_typed_return:
    .asciz	"    ret #s\n"

    .globl	lift_rv32_return                // @lift_rv32_return
lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"

    .globl	lift_sparc_return               // @lift_sparc_return
lift_sparc_return:
    .asciz	"    ret o0\n"

    .globl	lift_unsaved                    // @lift_unsaved
lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"

