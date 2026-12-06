    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_literal;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_literal                    // -- Begin function asmx_literal
    .p2align	2
asmx_literal:                           // @asmx_literal
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    mov	x11, #-7378697629483820647      // =0x9999999999999999
    mov	x12, #-3689348814741910324      // =0xcccccccccccccccc
    mov	w9, #5                          // =0x5
    mov	w10, #8                         // =0x8
    movk	x11, #6553, lsl #48
    cmp	w8, #45
    movk	x12, #3276, lsl #48
    cset	w13, eq
    csel	x9, x10, x9, eq
    csel	x10, x12, x11, eq
    cmp	w8, #43
    csinc	w13, w13, wzr, ne
    add	x12, x0, x13
    ldrb	w14, [x12]
    cmp	w14, #48
    b.ne	.LBB0_2
// %bb.1:                               // %next.19
    cmp	w13, #0
    mov	w11, #1                         // =0x1
    orr	x15, x13, #0x2
    cinc	x11, x11, ne
    mov	w14, #15                        // =0xf
    cmp	w8, #45
    ldrb	w11, [x11, x0]
    mov	x16, #1152921504606846975       // =0xfffffffffffffff
    mov	x17, #576460752303423488        // =0x800000000000000
    csel	x14, xzr, x14, eq
    csel	x16, x17, x16, eq
    add	x17, x15, x0
    and	w11, w11, #0xffffffdf
    mov	w2, #16                         // =0x10
    cmp	w11, #88
    csel	x12, x12, x17, ne
    mov	w17, #10                        // =0xa
    csel	x9, x9, x14, ne
    ldrb	w14, [x12]
    cset	w11, ne
    csel	x10, x10, x16, ne
    csel	x12, x17, x2, ne
    csel	x13, x13, x15, ne
    cbnz	w14, .LBB0_3
    b	.LBB0_14
.LBB0_2:
    mov	w11, #1                         // =0x1
    mov	w12, #10                        // =0xa
    cbz	w14, .LBB0_14
.LBB0_3:                                // %next.39.preheader
    add	x13, x13, x0
    mov	x16, xzr
    mov	x15, xzr
    add	x13, x13, #1
    b	.LBB0_5
.LBB0_4:                                // %next.75
                                        //   in Loop: Header=BB0_5 Depth=1
    madd	x15, x15, x12, x14
    ldrb	w14, [x13], #1
    sub	x16, x16, #1
    cbz	w14, .LBB0_12
.LBB0_5:                                // %next.39
                                        // =>This Inner Loop Header: Depth=1
    mov	w17, w14
    sub	x14, x17, #48
    cmp	x14, #10
    b.lo	.LBB0_9
// %bb.6:                               // %next.45
                                        //   in Loop: Header=BB0_5 Depth=1
    tbnz	w11, #0, .LBB0_14
// %bb.7:                               // %next.49
                                        //   in Loop: Header=BB0_5 Depth=1
    orr	x14, x17, #0x20
    sub	x17, x14, #103
    cmn	x17, #6
    b.lo	.LBB0_14
// %bb.8:                               // %next.57
                                        //   in Loop: Header=BB0_5 Depth=1
    sub	x14, x14, #87
.LBB0_9:                                // %bb.accumulate
                                        //   in Loop: Header=BB0_5 Depth=1
    cmp	x15, x10
    b.hi	.LBB0_14
// %bb.10:                              // %next.64
                                        //   in Loop: Header=BB0_5 Depth=1
    b.ne	.LBB0_4
// %bb.11:                              // %next.64
                                        //   in Loop: Header=BB0_5 Depth=1
    cmp	x14, x9
    b.ls	.LBB0_4
    b	.LBB0_14
.LBB0_12:                               // %bb.finish
    cbz	x16, .LBB0_14
// %bb.13:                              // %next.87
    cmp	w8, #45
    mov	w0, #1                          // =0x1
    cneg	x8, x15, eq
    lsr	w9, w8, #8
    lsr	w10, w8, #16
    strb	w8, [x1]
    strb	w9, [x1, #1]
    lsr	w9, w8, #24
    strb	w10, [x1, #2]
    lsr	x10, x8, #32
    strb	w9, [x1, #3]
    lsr	x9, x8, #40
    strb	w10, [x1, #4]
    strb	w9, [x1, #5]
    lsr	x9, x8, #48
    lsr	x8, x8, #56
    strb	w9, [x1, #6]
    strb	w8, [x1, #7]
    ret
.LBB0_14:
    mov	x0, xzr
    ret
                                        // -- End function
