    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_scan_line;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_scan_line                  // -- Begin function asmx_scan_line
    .p2align	2
asmx_scan_line:                         // @asmx_scan_line
// %bb.0:                               // %entry
    mov	x4, xzr
    b	asmx_scan_mode
                                        // -- End function
    .def	asmx_scan_mode;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	3, 0x0                          // -- Begin function asmx_scan_mode
.LCPI1_0:
    .hword	40                              // 0x28
    .hword	91                              // 0x5b
    .hword	93                              // 0x5d
    .hword	41                              // 0x29
    .text
    .globl	asmx_scan_mode
    .p2align	2
asmx_scan_mode:                         // @asmx_scan_mode
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-16]!           // 16-byte Folded Spill
    cmp	x1, #4000
    b.ls	.LBB1_2
.LBB1_1:
    mov	x0, #-1                         // =0xffffffffffffffff
    ldp	x19, x20, [sp], #16             // 16-byte Folded Reload
    ret
.LBB1_2:                                // %bb.scan.preheader
    cbz	x1, .LBB1_42
// %bb.3:                               // %next.29.lr.ph
    adrp	x13, .LCPI1_0
    mov	x14, #19                        // =0x13
    mov	x15, #4865                      // =0x1301
    ldr	d0, [x13, :lo12:.LCPI1_0]
    movk	x14, #4, lsl #16
    movk	x15, #1024, lsl #16
    mov	x8, x0
    mov	x12, xzr
    mov	x0, xzr
    mov	x6, xzr
    mov	x7, xzr
    mov	x17, xzr
    mov	x5, xzr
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
    mov	w19, wzr
    str	b1, [x12, x2]
    add	x12, x12, #1
    mov	w7, #1                          // =0x1
    mov	w6, #1                          // =0x1
.LBB1_5:                                // %bb.advance
                                        //   in Loop: Header=BB1_6 Depth=1
    add	x11, x11, #1
    add	x8, x8, #1
    add	x20, x10, x11
    cmp	x20, #1
    b.eq	.LBB1_43
.LBB1_6:                                // %next.29
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w19, [x8]
    cbz	w19, .LBB1_1
// %bb.7:                               // %next.34
                                        //   in Loop: Header=BB1_6 Depth=1
    fmov	s1, w19
    cbz	x7, .LBB1_11
// %bb.8:                               // %bb.string_byte
                                        //   in Loop: Header=BB1_6 Depth=1
    add	x20, x12, #1
    str	b1, [x12, x2]
    cbz	x17, .LBB1_20
.LBB1_9:                                //   in Loop: Header=BB1_6 Depth=1
    mov	x17, xzr
    mov	w19, wzr
.LBB1_10:                               // %bb.advance
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w7, #1                          // =0x1
    mov	x12, x20
    b	.LBB1_5
.LBB1_11:                               // %next.36
                                        //   in Loop: Header=BB1_6 Depth=1
    cbz	x4, .LBB1_23
// %bb.12:                              // %bb.slash_comment
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	x4, #2
    ccmp	w19, w16, #0, eq
    cset	w7, eq
    cmp	w19, #33
    ccmp	x4, #3, #0, eq
    b.eq	.LBB1_44
// %bb.13:                              // %bb.slash_comment
                                        //   in Loop: Header=BB1_6 Depth=1
    tbnz	w7, #0, .LBB1_44
// %bb.14:                              // %next.60
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w19, #34
    b.eq	.LBB1_33
// %bb.15:                              // %next.60
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w19, #47
    b.ne	.LBB1_25
// %bb.16:                              // %next.64
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	x11, x1
    b.hs	.LBB1_18
// %bb.17:                              // %next.71
                                        //   in Loop: Header=BB1_6 Depth=1
    ldrb	w5, [x8, #1]
    cmp	w5, #47
    b.eq	.LBB1_44
.LBB1_18:                               //   in Loop: Header=BB1_6 Depth=1
    mov	w5, wzr
.LBB1_19:                               // %next.125
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w5, w5
    cbnz	x6, .LBB1_37
    b	.LBB1_35
.LBB1_20:                               // %next.178
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w19, #92
    b.eq	.LBB1_39
// %bb.21:                              // %next.178
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w19, #34
    b.ne	.LBB1_9
// %bb.22:                              // %next.186
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	x17, xzr
    mov	x7, xzr
    mov	x6, xzr
    strb	wzr, [x20, x2]
    add	x12, x12, #2
    mov	w19, #1                         // =0x1
    b	.LBB1_5
.LBB1_23:                               // %next.38
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w19, #34
    b.eq	.LBB1_33
// %bb.24:                              // %next.38
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	w19, #35
    b.eq	.LBB1_44
.LBB1_25:                               // %next.84
                                        //   in Loop: Header=BB1_6 Depth=1
    umov	w5, v1.b[0]
    cmp	w19, #44
    sub	w7, w19, #32
    ccmp	w19, w13, #4, ne
    dup	v2.4h, w5
    bic	v2.4h, #255, lsl #8
    cmeq	v2.4h, v2.4h, v0.4h
    fmov	x5, d2
    ccmp	x5, #0, #0, ne
    cset	w5, ne
    cmp	w7, #61
    b.hi	.LBB1_27
// %bb.26:                              // %next.84
                                        //   in Loop: Header=BB1_6 Depth=1
    lsr	x7, x15, x7
    tbnz	w7, #0, .LBB1_28
.LBB1_27:                               // %next.84
                                        //   in Loop: Header=BB1_6 Depth=1
    sub	w7, w19, #9
    cmp	w7, #5
    b.hs	.LBB1_19
.LBB1_28:                               // %bb.delimiter
                                        //   in Loop: Header=BB1_6 Depth=1
    cbz	x6, .LBB1_30
// %bb.29:                              // %next.193
                                        //   in Loop: Header=BB1_6 Depth=1
    strb	wzr, [x12, x2]
    add	x12, x12, #1
.LBB1_30:                               // %bb.delimiter_ready
                                        //   in Loop: Header=BB1_6 Depth=1
    sub	w6, w19, #40
    mov	x5, xzr
    mov	w19, #1                         // =0x1
    cmp	w6, #53
    b.hi	.LBB1_41
// %bb.31:                              // %bb.delimiter_ready
                                        //   in Loop: Header=BB1_6 Depth=1
    lsr	x6, x14, x6
    tbz	w6, #0, .LBB1_41
// %bb.32:                              //   in Loop: Header=BB1_6 Depth=1
    mov	w6, wzr
    mov	w5, #1                          // =0x1
    b	.LBB1_35
.LBB1_33:                               // %bb.string_start
                                        //   in Loop: Header=BB1_6 Depth=1
    cbnz	x6, .LBB1_1
// %bb.34:                              //   in Loop: Header=BB1_6 Depth=1
    mov	w6, #1                          // =0x1
.LBB1_35:                               // %bb.start_token
                                        //   in Loop: Header=BB1_6 Depth=1
    cmp	x0, #95
    b.hi	.LBB1_1
// %bb.36:                              // %next.131
                                        //   in Loop: Header=BB1_6 Depth=1
    lsl	x7, x0, #1
    lsr	w19, w12, #8
    add	x0, x0, #1
    strb	w12, [x7, x3]
    strb	w19, [x9, x7]
    tbnz	w6, #0, .LBB1_4
.LBB1_37:                               //   in Loop: Header=BB1_6 Depth=1
    mov	x19, x12
    str	b1, [x12, x2]
    add	x12, x12, #1
    mov	x7, xzr
    cbz	x5, .LBB1_40
// %bb.38:                              // %next.157
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w5, #1                          // =0x1
    mov	x6, xzr
    strb	wzr, [x12, x2]
    add	x12, x19, #2
    mov	w19, w5
    b	.LBB1_5
.LBB1_39:                               // %bb.string_escape
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	w19, wzr
    mov	w17, #1                         // =0x1
    b	.LBB1_10
.LBB1_40:                               //   in Loop: Header=BB1_6 Depth=1
    mov	w6, #1                          // =0x1
    mov	w19, w6
    b	.LBB1_5
.LBB1_41:                               //   in Loop: Header=BB1_6 Depth=1
    mov	x7, x5
    mov	x6, x5
    b	.LBB1_5
.LBB1_42:
    mov	x0, xzr
    ldp	x19, x20, [sp], #16             // 16-byte Folded Reload
    ret
.LBB1_43:                               // %bb.finish
    cbz	w19, .LBB1_1
.LBB1_44:                               // %next.204
    cbz	x6, .LBB1_46
// %bb.45:                              // %next.206
    strb	wzr, [x12, x2]
.LBB1_46:                               // %common.ret
    ldp	x19, x20, [sp], #16             // 16-byte Folded Reload
    ret
                                        // -- End function
