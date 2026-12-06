    .file	"<stdin>"
    .text
    .globl	asmx_scan_line                  // -- Begin function asmx_scan_line
    .p2align	2
    .type	asmx_scan_line,@function
asmx_scan_line:                         // @asmx_scan_line
// %bb.0:                               // %entry
    mov	x4, xzr
    b	asmx_scan_mode
.Lfunc_end0:
    .size	asmx_scan_line, .Lfunc_end0-asmx_scan_line
                                        // -- End function
    .section	.rodata.cst8,"aM",@progbits,8
    .p2align	3, 0x0                          // -- Begin function asmx_scan_mode
.LCPI1_0:
    .hword	40                              // 0x28
    .hword	91                              // 0x5b
    .hword	93                              // 0x5d
    .hword	41                              // 0x29
    .text
    .globl	asmx_scan_mode
    .p2align	2
    .type	asmx_scan_mode,@function
asmx_scan_mode:                         // @asmx_scan_mode
// %bb.0:                               // %entry
    cmp	x1, #4000
    b.ls	.LBB1_2
// %bb.1:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB1_2:                                // %bb.scan.preheader
    cbz	x1, .LBB1_42
// %bb.3:                               // %next.29.lr.ph
    str	x19, [sp, #-16]!                // 8-byte Folded Spill
    adrp	x13, .LCPI1_0
    mov	x14, #19                        // =0x13
    mov	x15, #4865                      // =0x1301
    ldr	d0, [x13, :lo12:.LCPI1_0]
    movk	x14, #4, lsl #16
    movk	x15, #1024, lsl #16
    mov	x8, x0
    mov	x12, xzr
    mov	x0, xzr
    mov	x5, xzr
    mov	x6, xzr
    mov	x17, xzr
    mov	x18, xzr
    add	x9, x3, #1
    neg	x10, x1
    mov	w11, #1                         // =0x1
    mov	w13, #58                        // =0x3a
    movk	x14, #40, lsl #48
    movk	x15, #10240, lsl #48
    mov	w16, #64                        // =0x40
    b	.LBB1_6
.LBB1_4:                                // %bb.string_open
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w7, wzr
    str	b1, [x12, x2]
    add	x12, x12, #1
    mov	w6, #1                          // =0x1
    mov	w5, #1                          // =0x1
.LBB1_5:                                // %bb.advance
                                        //   in Loop: Header=BB1_6 Depth=1
    add	x11, x11, #1
    add	x8, x8, #1
    add	x19, x10, x11
    cmp	x19, #1
    b.eq	.LBB1_43
.LBB1_6:                                // %next.29
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w7, [x8]
    cbz	w7, .LBB1_47
// %bb.7:                               // %next.34
                                        //   in Loop: Header=BB1_6 Depth=1
    fmov	s1, w7
    cbz	x6, .LBB1_11
// %bb.8:                               // %bb.string_byte
                                        //   in Loop: Header=BB1_6 Depth=1
    add	x19, x12, #1
    str	b1, [x12, x2]
    cbz	x17, .LBB1_20
.LBB1_9:                                //   in Loop: Header=BB1_6 Depth=1
    mov	x17, xzr
    mov	w7, wzr
.LBB1_10:                               // %bb.advance
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w6, #1                          // =0x1
    mov	x12, x19
    b	.LBB1_5
.LBB1_11:                               // %next.36
                                        //   in Loop: Header=BB1_6 Depth=1
    cbz	x4, .LBB1_23
// %bb.12:                              // %bb.slash_comment
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	x4, #2
    ccmp	w7, w16, #0, eq
    cset	w6, eq
    cmp	w7, #33
    ccmp	x4, #3, #0, eq
    b.eq	.LBB1_44
// %bb.13:                              // %bb.slash_comment
                                        //   in Loop: Header=BB1_6 Depth=1
    tbnz	w6, #0, .LBB1_44
// %bb.14:                              // %next.60
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w7, #34
    b.eq	.LBB1_33
// %bb.15:                              // %next.60
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w7, #47
    b.ne	.LBB1_25
// %bb.16:                              // %next.64
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	x11, x1
    b.hs	.LBB1_18
// %bb.17:                              // %next.71
                                        //   in Loop: Header=BB1_6 Depth=1
    ldrb	w18, [x8, #1]
    cmp	w18, #47
    b.eq	.LBB1_44
.LBB1_18:                               //   in Loop: Header=BB1_6 Depth=1
    mov	w18, wzr
.LBB1_19:                               // %next.125
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w18, w18
    cbnz	x5, .LBB1_37
    b	.LBB1_35
.LBB1_20:                               // %next.178
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w7, #92
    b.eq	.LBB1_39
// %bb.21:                              // %next.178
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w7, #34
    b.ne	.LBB1_9
// %bb.22:                              // %next.186
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	x17, xzr
    mov	x6, xzr
    mov	x5, xzr
    strb	wzr, [x19, x2]
    add	x12, x12, #2
    mov	w7, #1                          // =0x1
    b	.LBB1_5
.LBB1_23:                               // %next.38
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w7, #34
    b.eq	.LBB1_33
// %bb.24:                              // %next.38
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w7, #35
    b.eq	.LBB1_44
.LBB1_25:                               // %next.84
                                        //   in Loop: Header=BB1_6 Depth=1
    umov	w18, v1.b[0]
    cmp	w7, #44
    sub	w6, w7, #32
    ccmp	w7, w13, #4, ne
    dup	v2.4h, w18
    bic	v2.4h, #255, lsl #8
    cmeq	v2.4h, v2.4h, v0.4h
    fmov	x18, d2
    ccmp	x18, #0, #0, ne
    cset	w18, ne
    cmp	w6, #61
    b.hi	.LBB1_27
// %bb.26:                              // %next.84
                                        //   in Loop: Header=BB1_6 Depth=1
    lsr	x6, x15, x6
    tbnz	w6, #0, .LBB1_28
.LBB1_27:                               // %next.84
                                        //   in Loop: Header=BB1_6 Depth=1
    sub	w6, w7, #9
    cmp	w6, #5
    b.hs	.LBB1_19
.LBB1_28:                               // %bb.delimiter
                                        //   in Loop: Header=BB1_6 Depth=1
    cbz	x5, .LBB1_30
// %bb.29:                              // %next.193
                                        //   in Loop: Header=BB1_6 Depth=1
    strb	wzr, [x12, x2]
    add	x12, x12, #1
.LBB1_30:                               // %bb.delimiter_ready
                                        //   in Loop: Header=BB1_6 Depth=1
    sub	w5, w7, #40
    mov	x18, xzr
    mov	w7, #1                          // =0x1
    cmp	w5, #53
    b.hi	.LBB1_41
// %bb.31:                              // %bb.delimiter_ready
                                        //   in Loop: Header=BB1_6 Depth=1
    lsr	x5, x14, x5
    tbz	w5, #0, .LBB1_41
// %bb.32:                              //   in Loop: Header=BB1_6 Depth=1
    mov	w5, wzr
    mov	w18, #1                         // =0x1
    b	.LBB1_35
.LBB1_33:                               // %bb.string_start
                                        //   in Loop: Header=BB1_6 Depth=1
    cbnz	x5, .LBB1_47
// %bb.34:                              //   in Loop: Header=BB1_6 Depth=1
    mov	w5, #1                          // =0x1
.LBB1_35:                               // %bb.start_token
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	x0, #95
    b.hi	.LBB1_47
// %bb.36:                              // %next.131
                                        //   in Loop: Header=BB1_6 Depth=1
    lsl	x6, x0, #1
    lsr	w7, w12, #8
    add	x0, x0, #1
    strb	w12, [x6, x3]
    strb	w7, [x9, x6]
    tbnz	w5, #0, .LBB1_4
.LBB1_37:                               //   in Loop: Header=BB1_6 Depth=1
    mov	x7, x12
    str	b1, [x12, x2]
    add	x12, x12, #1
    mov	x6, xzr
    cbz	x18, .LBB1_40
// %bb.38:                              // %next.157
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w18, #1                         // =0x1
    mov	x5, xzr
    strb	wzr, [x12, x2]
    add	x12, x7, #2
    mov	w7, w18
    b	.LBB1_5
.LBB1_39:                               // %bb.string_escape
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w7, wzr
    mov	w17, #1                         // =0x1
    b	.LBB1_10
.LBB1_40:                               //   in Loop: Header=BB1_6 Depth=1
    mov	w5, #1                          // =0x1
    mov	w7, w5
    b	.LBB1_5
.LBB1_41:                               //   in Loop: Header=BB1_6 Depth=1
    mov	x6, x18
    mov	x5, x18
    b	.LBB1_5
.LBB1_42:
    mov	x0, xzr
    ret
.LBB1_43:                               // %bb.finish
    cbz	w7, .LBB1_47
.LBB1_44:                               // %next.204
    cbz	x5, .LBB1_46
// %bb.45:                              // %next.206
    strb	wzr, [x12, x2]
.LBB1_46:
    ldr	x19, [sp], #16                  // 8-byte Folded Reload
    ret
.LBB1_47:
    mov	x0, #-1                         // =0xffffffffffffffff
    ldr	x19, [sp], #16                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_scan_mode, .Lfunc_end1-asmx_scan_mode
                                        // -- End function
    .section	".note.GNU-stack","",@progbits
