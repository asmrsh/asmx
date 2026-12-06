    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	rv_address_delimiter;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	rv_address_delimiter            // -- Begin function rv_address_delimiter
    .p2align	2
rv_address_delimiter:                   // @rv_address_delimiter
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
                                        // -- End function
    .def	asmx_address_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_address_register           // -- Begin function asmx_address_register
    .p2align	2
asmx_address_register:                  // @asmx_address_register
.seh_proc asmx_address_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x1
    add	x21, x0, #64
.LBB1_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    mov	x19, x21
    ldr	x21, [x21]
    cbz	x21, .LBB1_3
// %bb.2:                               // %next.22
                                        //   in Loop: Header=BB1_1 Depth=1
    ldr	x1, [x21, #8]
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB1_1
    b	.LBB1_4
.LBB1_3:
    mov	x19, xzr
.LBB1_4:                                // %common.ret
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
    .def	rv_address_discard;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_discard              // -- Begin function rv_address_discard
    .p2align	2
rv_address_discard:                     // @rv_address_discard
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #16]
    str	x30, [sp, #16]                  // 8-byte Spill
    ldr	x20, [x19, #24]
    bl	free
    mov	x0, x20
    bl	free
    ldr	x30, [sp, #16]                  // 8-byte Reload
    mov	x0, x19
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    b	free
                                        // -- End function
    .def	asmx_discard_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_discard_address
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
    .globl	asmx_discard_address
    .p2align	2
asmx_discard_address:                   // @asmx_discard_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    ldr	x19, [x0]
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ld1r	{ v0.2d }, [x19]
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    str	x30, [sp, #16]                  // 8-byte Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x0]
    ldp	x0, x20, [x19, #16]
    bl	free
    mov	x0, x20
    bl	free
    ldr	x30, [sp, #16]                  // 8-byte Reload
    mov	x0, x19
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    b	free
                                        // -- End function
    .def	asmx_remember_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_remember_address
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
    .globl	asmx_remember_address
    .p2align	2
asmx_remember_address:                  // @asmx_remember_address
.seh_proc asmx_remember_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x20, x3
    mov	x22, x2
    mov	x21, x1
    mov	x19, x0
    add	x23, x0, #64
.LBB4_1:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x23, [x23]
    cbz	x23, .LBB4_4
// %bb.2:                               // %next.22.i
                                        //   in Loop: Header=BB4_1 Depth=1
    ldr	x1, [x23, #8]
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB4_1
.LBB4_3:                                // %common.ret
    mov	x0, xzr
    b	.LBB4_7
.LBB4_4:                                // %next.67
    mov	x0, x22
    bl	strdup
    cbz	x0, .LBB4_7
// %bb.5:                               // %next.72
    mov	x22, x0
    mov	w0, #40                         // =0x28
    bl	malloc
    cbz	x0, .LBB4_8
// %bb.6:                               // %next.76
    add	x8, x19, #64
    adrp	x9, .LCPI4_0
    dup	v5.2d, x21
    ld1r	{ v4.2d }, [x8]
    adrp	x8, .LCPI4_1
    ldr	q0, [x9, :lo12:.LCPI4_0]
    ldr	q1, [x8, :lo12:.LCPI4_1]
    adrp	x8, .LCPI4_2
    adrp	x9, .LCPI4_3
    ldr	q2, [x8, :lo12:.LCPI4_2]
    ldr	q3, [x9, :lo12:.LCPI4_3]
    dup	v6.2d, x22
    ushl	v7.2d, v4.2d, v0.2d
    ushl	v16.2d, v4.2d, v1.2d
    ushl	v18.2d, v5.2d, v0.2d
    ushl	v17.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v5.2d, v5.2d, v3.2d
    add	x8, x19, #72
    ushl	v21.2d, v6.2d, v0.2d
    ushl	v22.2d, v6.2d, v1.2d
    ushl	v23.2d, v6.2d, v2.2d
    ushl	v6.2d, v6.2d, v3.2d
    uzp1	v4.4s, v4.4s, v17.4s
    uzp1	v7.4s, v16.4s, v7.4s
    ld1r	{ v16.2d }, [x8]
    uzp1	v17.4s, v19.4s, v18.4s
    dup	v18.2d, x20
    uzp1	v5.4s, v5.4s, v20.4s
    dup	v20.2d, x0
    uzp1	v19.4s, v22.4s, v21.4s
    uzp1	v6.4s, v6.4s, v23.4s
    ushl	v21.2d, v16.2d, v0.2d
    ushl	v22.2d, v16.2d, v1.2d
    ushl	v23.2d, v16.2d, v2.2d
    ushl	v16.2d, v16.2d, v3.2d
    ushl	v24.2d, v18.2d, v0.2d
    ushl	v25.2d, v18.2d, v1.2d
    ushl	v26.2d, v18.2d, v2.2d
    ushl	v18.2d, v18.2d, v3.2d
    ushl	v0.2d, v20.2d, v0.2d
    ushl	v1.2d, v20.2d, v1.2d
    ushl	v2.2d, v20.2d, v2.2d
    ushl	v3.2d, v20.2d, v3.2d
    uzp1	v16.4s, v16.4s, v23.4s
    uzp1	v20.4s, v22.4s, v21.4s
    uzp1	v4.8h, v7.8h, v4.8h
    uzp1	v7.4s, v18.4s, v26.4s
    uzp1	v18.4s, v25.4s, v24.4s
    uzp1	v5.8h, v17.8h, v5.8h
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v19.8h, v6.8h
    uzp1	v3.8h, v20.8h, v16.8h
    xtn	v4.8b, v4.8h
    uzp1	v6.8h, v18.8h, v7.8h
    xtn	v5.8b, v5.8h
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v3.8h
    xtn	v3.8b, v6.8h
    stp	d4, d5, [x0]
    movi	v4.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x0, #16]
    str	d3, [x0, #32]
    mov	w0, #1                          // =0x1
    stp	d0, d4, [x19, #64]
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
.LBB4_8:                                // %bb.release
    mov	x0, x22
    bl	free
    b	.LBB4_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_clear_addresses;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_clear_addresses            // -- Begin function asmx_clear_addresses
    .p2align	2
asmx_clear_addresses:                   // @asmx_clear_addresses
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    mov	x20, x0
    ldr	x0, [x0, #72]
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    bl	free
    movi	v0.2d, #0000000000000000
    ldr	x19, [x20, #64]
    str	q0, [x20, #64]
    cbz	x19, .LBB5_2
.LBB5_1:                                // %next.117
                                        // =>This Inner Loop Header: Depth=1
    ldp	x0, x20, [x19, #16]
    ldr	x21, [x19]
    bl	free
    mov	x0, x20
    bl	free
    mov	x0, x19
    bl	free
    mov	x19, x21
    cbnz	x21, .LBB5_1
.LBB5_2:                                // %bb.done
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    ret
                                        // -- End function
    .def	rv_address_high;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_high                 // -- Begin function rv_address_high
    .p2align	2
rv_address_high:                        // @rv_address_high
.seh_proc rv_address_high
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
    cmp	x3, #7
    b.ne	.LBB6_18
// %bb.1:                               // %next.132
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_18
// %bb.2:                               // %next.139
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB6_18
// %bb.3:                               // %next.146
    ldr	x8, [x2, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB6_18
// %bb.4:                               // %next.153
    ldr	x22, [x2, #24]
    mov	x21, x4
    mov	x20, x0
    mov	x19, x1
    mov	x24, x2
    cbz	x5, .LBB6_7
// %bb.5:                               // %bb.absolute_high
    adrp	x1, rv_address_hi
    add	x1, x1, :lo12:rv_address_hi
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB6_9
// %bb.6:
    mov	w22, #3                         // =0x3
    b	.LBB6_13
.LBB6_7:                                // %next.157
    adrp	x1, rv_address_got_hi
    add	x1, x1, :lo12:rv_address_got_hi
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB6_11
// %bb.8:
    mov	w22, #1                         // =0x1
    b	.LBB6_13
.LBB6_9:                                // %next.181
    adrp	x1, rv_address_tprel_hi
    add	x1, x1, :lo12:rv_address_tprel_hi
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB6_18
// %bb.10:
    mov	w22, #5                         // =0x5
    b	.LBB6_13
.LBB6_11:                               // %next.165
    adrp	x1, rv_address_pcrel_hi
    add	x1, x1, :lo12:rv_address_pcrel_hi
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB6_18
// %bb.12:
    mov	w22, #2                         // =0x2
.LBB6_13:                               // %bb.operand
    ldr	x0, [x24, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB6_18
// %bb.14:                              // %next.196
    ldrb	w8, [x0]
    mov	x23, x0
    cmp	w8, #48
    b.eq	.LBB6_18
// %bb.15:                              // %next.202
    ldr	x24, [x24, #40]
    mov	x0, x24
    bl	asmx_is_data_name
    cbz	x0, .LBB6_18
// %bb.16:                              // %next.209
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    bl	asmx_remember_address
    cbz	x0, .LBB6_18
// %bb.17:                              // %next.220
    adrp	x1, rv_address_kill
    add	x1, x1, :lo12:rv_address_kill
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB6_19
.LBB6_18:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB6_19:                               // %common.ret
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
    .def	rv_address_tls_add;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_tls_add              // -- Begin function rv_address_tls_add
    .p2align	2
rv_address_tls_add:                     // @rv_address_tls_add
.seh_proc rv_address_tls_add
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    str	x30, [sp, #64]                  // 8-byte Spill
    .seh_save_reg	x30, 64
    .seh_endprologue
    ldr	x8, [x2]
    mov	x20, x1
    mov	x19, x0
    adrp	x1, rv_address_add
    add	x1, x1, :lo12:rv_address_add
    mov	x21, x3
    mov	x0, x8
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB7_17
// %bb.1:                               // %next.246
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.2:                               // %next.253
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.3:                               // %next.260
    ldr	x8, [x22, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.4:                               // %next.267
    ldr	x8, [x22, #64]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB7_17
// %bb.5:                               // %next.274
    ldr	x8, [x22, #80]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB7_17
// %bb.6:                               // %next.281
    ldr	x0, [x22, #56]
    adrp	x1, rv_address_tprel_add
    add	x1, x1, :lo12:rv_address_tprel_add
    bl	asmx_streq
    cbz	x0, .LBB7_17
// %bb.7:                               // %next.291
    ldr	x23, [x22, #40]
    adrp	x1, rv_address_tp
    add	x1, x1, :lo12:rv_address_tp
    mov	x0, x23
    bl	asmx_streq
    cbnz	x0, .LBB7_9
// %bb.8:                               // %next.301
    adrp	x1, rv_address_x4
    add	x1, x1, :lo12:rv_address_x4
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB7_17
.LBB7_9:                                // %bb.high_register
    ldr	x0, [x22, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB7_17
// %bb.10:                              // %next.316
    mov	x23, x0
    add	x25, x21, #64
    add	x26, x21, #64
.LBB7_11:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x24, x26
    ldr	x26, [x26]
    cbz	x26, .LBB7_17
// %bb.12:                              // %next.22.i
                                        //   in Loop: Header=BB7_11 Depth=1
    ldr	x1, [x26, #8]
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB7_11
// %bb.13:                              // %next.323
    ldr	x26, [x24]
    ldr	x8, [x26, #32]
    cmp	x8, #5
    b.ne	.LBB7_17
// %bb.14:                              // %next.331
    ldr	x24, [x26, #16]
    ldr	x0, [x22, #72]
    mov	x1, x24
    bl	asmx_streq
    cbz	x0, .LBB7_17
// %bb.15:                              // %next.342
    ldr	x0, [x22, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB7_17
// %bb.16:                              // %next.349
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB7_19
.LBB7_17:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB7_18:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #64]                  // 8-byte Reload
    .seh_save_reg	x30, 64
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
.LBB7_19:                               // %next.355
    cmp	x0, x23
    b.ne	.LBB7_21
// %bb.20:                              // %bb.joined
    mov	w8, #6                          // =0x6
    mov	w0, #1                          // =0x1
    str	x8, [x26, #32]
    strb	wzr, [x19]
    b	.LBB7_18
.LBB7_21:                               // %next.360
    mov	x1, x0
    mov	x0, x21
    mov	x2, x24
    mov	w3, #6                          // =0x6
    mov	x21, x1
    bl	asmx_remember_address
    cbz	x0, .LBB7_17
.LBB7_22:                               // %bb.next.i94
                                        // =>This Inner Loop Header: Depth=1
    mov	x22, x25
    ldr	x25, [x25]
    cbz	x25, .LBB7_24
// %bb.23:                              // %next.22.i99
                                        //   in Loop: Header=BB7_22 Depth=1
    ldr	x1, [x25, #8]
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB7_22
    b	.LBB7_25
.LBB7_24:
    mov	x22, xzr
.LBB7_25:                               // %asmx_address_register.exit106
    mov	x0, x22
    bl	asmx_discard_address
    adrp	x1, rv_address_kill
    add	x1, x1, :lo12:rv_address_kill
    mov	x0, x19
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB7_18
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rv_address_low;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function rv_address_low
.LCPI8_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI8_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI8_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI8_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	rv_address_low
    .p2align	2
rv_address_low:                         // @rv_address_low
.seh_proc rv_address_low
// %bb.0:                               // %entry
    sub	sp, sp, #128
    .seh_stackalloc	128
    stp	x19, x20, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x19, 32
    stp	x21, x22, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x21, 48
    stp	x23, x24, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x23, 64
    stp	x25, x26, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x25, 80
    stp	x27, x28, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x27, 96
    str	x30, [sp, #112]                 // 8-byte Spill
    .seh_save_reg	x30, 112
    .seh_endprologue
    ldr	x21, [x2]
    mov	x19, x1
    mov	x20, x0
    adrp	x1, rv_address_addi
    add	x1, x1, :lo12:rv_address_addi
    mov	x23, x4
    mov	x0, x21
    mov	x24, x3
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB8_23
// %bb.1:                               // %bb.add_shape
    cmp	x24, #9
    b.ne	.LBB8_30
// %bb.2:                               // %next.464
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB8_30
// %bb.3:                               // %next.471
    mov	x25, xzr
    mov	w11, wzr
    add	x8, x22, #24
    mov	w28, #40                        // =0x28
    mov	x21, x0
.LBB8_4:                                // %bb.apply
    mov	x26, x22
    ldr	x9, [x26, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB8_30
// %bb.5:                               // %next.480
    add	x27, x22, #8
    ldr	x9, [x27, x28]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	.LBB8_30
// %bb.6:                               // %next.490
    add	x9, x22, x28
    ldr	x9, [x9, #24]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	.LBB8_30
// %bb.7:                               // %next.500
    str	x0, [sp, #24]                   // 8-byte Spill
    ldr	x0, [x8]
    str	x11, [sp, #120]                 // 8-byte Spill
    bl	asmx_rv_register
    cbz	x0, .LBB8_30
// %bb.8:                               // %next.505
    mov	x24, x0
    add	x23, x23, #64
    stp	x25, x23, [sp, #8]              // 16-byte Folded Spill
.LBB8_9:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x25, x23
    ldr	x23, [x23]
    cbz	x23, .LBB8_30
// %bb.10:                              // %next.22.i
                                        //   in Loop: Header=BB8_9 Depth=1
    ldr	x1, [x23, #8]
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB8_9
// %bb.11:                              // %next.512
    ldr	x8, [x25]
    mov	x0, #-1                         // =0xffffffffffffffff
    ldr	x24, [x8, #32]
    cmp	x24, #1
    cset	w10, eq
    cmp	x24, #5
    b.eq	.LBB8_31
// %bb.12:                              // %next.512
    and	x9, x21, x10
    cbnz	x9, .LBB8_31
// %bb.13:                              // %next.540
    ldp	x23, x21, [x8, #16]
    adrp	x8, rv_address_pcrel_lo
    add	x8, x8, :lo12:rv_address_pcrel_lo
    adrp	x9, rv_address_lo
    add	x9, x9, :lo12:rv_address_lo
    cmp	x24, #3
    ldr	x0, [x28, x22]
    str	x10, [sp]                       // 8-byte Spill
    csel	x8, x9, x8, eq
    cmp	x24, #6
    adrp	x9, rv_address_tprel_lo
    add	x9, x9, :lo12:rv_address_tprel_lo
    csel	x1, x9, x8, eq
    bl	asmx_streq
    cbz	x0, .LBB8_30
// %bb.14:                              // %next.563
    cmp	x24, #6
    ldr	x0, [x26, x28]
    ccmp	x24, #3, #4, ne
    csel	x1, x23, x21, eq
    bl	asmx_streq
    cbz	x0, .LBB8_30
// %bb.15:                              // %next.582
    ldr	x0, [x27]
    bl	asmx_rv_register
    cbz	x0, .LBB8_30
// %bb.16:                              // %next.589
    ldrb	w8, [x0]
    ldr	x9, [sp, #120]                  // 8-byte Reload
    mov	x22, x0
    cmp	w8, #48
    cset	w8, ne
    orr	w8, w8, w9
    tbz	w8, #0, .LBB8_30
// %bb.17:                              // %bb.next.i145.preheader
    ldr	x26, [sp, #16]                  // 8-byte Reload
.LBB8_18:                               // %bb.next.i145
                                        // =>This Inner Loop Header: Depth=1
    mov	x21, x26
    ldr	x26, [x26]
    cbz	x26, .LBB8_21
// %bb.19:                              // %next.22.i150
                                        //   in Loop: Header=BB8_18 Depth=1
    ldr	x1, [x26, #8]
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB8_18
// %bb.20:                              // %asmx_address_register.exit157
    ldr	x8, [sp, #120]                  // 8-byte Reload
    cmp	x21, x25
    csinc	w8, w8, wzr, eq
    tbnz	w8, #0, .LBB8_30
.LBB8_21:                               // %next.623
    adrp	x8, .LCPI8_0
    dup	v0.2d, x22
    adrp	x9, .LCPI8_1
    adrp	x10, .LCPI8_2
    ldr	q1, [x8, :lo12:.LCPI8_0]
    adrp	x8, .LCPI8_3
    ldr	q2, [x9, :lo12:.LCPI8_1]
    ldr	q3, [x10, :lo12:.LCPI8_2]
    ldr	q4, [x8, :lo12:.LCPI8_3]
    ushl	v1.2d, v0.2d, v1.2d
    ldr	x8, [sp, #24]                   // 8-byte Reload
    ldr	x9, [sp]                        // 8-byte Reload
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    orr	x8, x8, x9
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    cbz	x8, .LBB8_32
// %bb.22:                              // %bb.output_address
    adrp	x8, rv_address_value
    add	x8, x8, :lo12:rv_address_value
    cmp	x24, #6
    adrp	x9, rv_address_tls_value
    add	x9, x9, :lo12:rv_address_tls_value
    mov	x0, x20
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, x23
    b	.LBB8_33
.LBB8_23:                               // %next.409
    cmp	x24, #10
    b.ne	.LBB8_30
// %bb.24:                              // %next.418.preheader
    mov	x25, x0
    adrp	x24, rv_address_access
    add	x24, x24, :lo12:rv_address_access
.LBB8_25:                               // %next.418
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB8_27
// %bb.26:                              // %next.425
                                        //   in Loop: Header=BB8_25 Depth=1
    ldrb	w8, [x24, #8]!
    cbnz	w8, .LBB8_25
    b	.LBB8_30
.LBB8_27:                               // %bb.load_shape
    ldr	x9, [x22, #56]
    ldrb	w8, [x24, #6]
    adrp	x10, rv_address_store_widths
    add	x10, x10, :lo12:rv_address_store_widths
    ldrb	w11, [x9]
    adrp	x9, rv_address_widths
    add	x9, x9, :lo12:rv_address_widths
    tst	x8, #0x8
    csel	x9, x9, x10, eq
    cmp	w11, #40
    b.ne	.LBB8_30
// %bb.28:                              // %next.451
    ldr	x10, [x22, #72]
    ldrb	w10, [x10]
    cmp	w10, #41
    b.ne	.LBB8_30
// %bb.29:                              // %next.458
    ubfiz	x10, x8, #2, #3
    cmp	w8, #0
    mov	x0, x25
    ubfx	x11, x8, #3, #1
    add	x8, x22, #64
    cset	w21, ne
    add	x25, x9, x10
    mov	w28, #24                        // =0x18
    b	.LBB8_4
.LBB8_30:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB8_31:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #112]                 // 8-byte Reload
    .seh_save_reg	x30, 112
    ldp	x27, x28, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x27, 96
    ldp	x25, x26, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x25, 80
    ldp	x23, x24, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x23, 64
    ldp	x21, x22, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x21, 48
    ldp	x19, x20, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x19, 32
    add	sp, sp, #128
    .seh_stackalloc	128
    .seh_endepilogue
    ret
.LBB8_32:                               // %next.631
    adrp	x8, rv_address_memory
    add	x8, x8, :lo12:rv_address_memory
    cmp	x24, #6
    adrp	x9, rv_address_tls_memory
    add	x9, x9, :lo12:rv_address_tls_memory
    mov	x0, x20
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, x23
    bl	asmx_render
    ldr	x9, [sp, #120]                  // 8-byte Reload
    adrp	x8, rv_address_read
    add	x8, x8, :lo12:rv_address_read
    ldr	x3, [sp, #8]                    // 8-byte Reload
    mov	x2, x19
    cmp	w9, #0
    adrp	x9, rv_address_write
    add	x9, x9, :lo12:rv_address_write
    csel	x1, x9, x8, ne
.LBB8_33:                               // %bb.release
    bl	asmx_render
    mov	x0, x25
    bl	asmx_discard_address
    mov	w0, #1                          // =0x1
    b	.LBB8_31
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rv_address_safe_alu;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_safe_alu             // -- Begin function rv_address_safe_alu
    .p2align	2
rv_address_safe_alu:                    // @rv_address_safe_alu
.seh_proc rv_address_safe_alu
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    cmp	x1, #4
    b.lo	.LBB9_8
// %bb.1:                               // %next.687
    ldr	x20, [x0]
    mov	x19, x0
    mov	x22, x2
    adrp	x21, rv_address_safe
    add	x21, x21, :lo12:rv_address_safe
.LBB9_2:                                // %next.694
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB9_4
// %bb.3:                               // %bb.next
                                        //   in Loop: Header=BB9_2 Depth=1
    ldrb	w8, [x21, #8]!
    cbnz	w8, .LBB9_2
    b	.LBB9_8
.LBB9_4:                                // %bb.destination
    ldr	x0, [x19, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB9_8
// %bb.5:                               // %next.710
    mov	x19, x0
    add	x20, x22, #64
.LBB9_6:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x20, [x20]
    cbz	x20, .LBB9_10
// %bb.7:                               // %next.22.i
                                        //   in Loop: Header=BB9_6 Depth=1
    ldr	x1, [x20, #8]
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB9_6
.LBB9_8:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB9_9:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB9_10:
    mov	x0, xzr
    b	.LBB9_9
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_rv_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_rv_address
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
    .globl	asmx_lower_rv_address
    .p2align	2
asmx_lower_rv_address:                  // @asmx_lower_rv_address
.seh_proc asmx_lower_rv_address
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
    ldr	x8, [x4, #72]
    ldr	x24, [x2]
    mov	x19, x4
    mov	x23, x3
    mov	x20, x2
    mov	x22, x1
    mov	x21, x0
    cbz	x8, .LBB10_4
// %bb.1:                               // %bb.relative_high
    adrp	x1, rv_address_auipc
    add	x1, x1, :lo12:rv_address_auipc
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB10_18
// %bb.2:                               // %next.769
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x23
    mov	x4, x19
    mov	x5, xzr
.LBB10_3:                               // %next.769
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
    b	rv_address_high
.LBB10_4:                               // %next.730
    cmp	x23, #7
    b.eq	.LBB10_10
// %bb.5:                               // %next.730
    cmp	x23, #2
    b.ne	.LBB10_12
// %bb.6:                               // %next.734
    adrp	x1, rv_address_anchor
    add	x1, x1, :lo12:rv_address_anchor
    mov	x0, x24
    mov	w2, #10                         // =0xa
    bl	strncmp
    cbnz	w0, .LBB10_12
// %bb.7:                               // %next.743
    ldr	x8, [x20, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB10_12
// %bb.8:                               // %next.750
    mov	x0, x24
    bl	strdup
    cbz	x0, .LBB10_18
// %bb.9:                               // %next.755
    adrp	x8, .LCPI10_0
    dup	v0.2d, x0
    adrp	x9, .LCPI10_1
    adrp	x10, .LCPI10_2
    ldr	q1, [x8, :lo12:.LCPI10_0]
    adrp	x8, .LCPI10_3
    ldr	q2, [x9, :lo12:.LCPI10_1]
    ldr	q3, [x10, :lo12:.LCPI10_2]
    ldr	q4, [x8, :lo12:.LCPI10_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, #1                          // =0x1
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #72]
    strb	wzr, [x21]
    b	.LBB10_27
.LBB10_10:                              // %next.787
    adrp	x1, rv_address_lui
    add	x1, x1, :lo12:rv_address_lui
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB10_12
// %bb.11:                              // %next.795
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	w3, #7                          // =0x7
    mov	x4, x19
    mov	w5, #1                          // =0x1
    b	.LBB10_3
.LBB10_12:                              // %bb.maybe_low
    mov	x24, x19
    ldr	x8, [x24, #64]!
    cbz	x8, .LBB10_26
// %bb.13:                              // %next.813
    cmp	x23, #11
    b.ne	.LBB10_15
// %bb.14:                              // %bb.join_tls
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x19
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
    b	rv_address_tls_add
.LBB10_15:                              // %next.817
    sub	x8, x23, #9
    cmp	x8, #2
    b.hs	.LBB10_17
// %bb.16:                              // %bb.apply_low
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x23
    mov	x4, x19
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
    b	rv_address_low
.LBB10_17:                              // %next.826
    cmp	x23, #4
    b.hs	.LBB10_19
.LBB10_18:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB10_27
.LBB10_19:                              // %next.687.i
    ldr	x19, [x20]
    adrp	x21, rv_address_safe
    add	x21, x21, :lo12:rv_address_safe
.LBB10_20:                              // %next.694.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB10_22
// %bb.21:                              // %bb.next.i
                                        //   in Loop: Header=BB10_20 Depth=1
    ldrb	w8, [x21, #8]!
    mov	x0, #-1                         // =0xffffffffffffffff
    cbnz	w8, .LBB10_20
    b	.LBB10_27
.LBB10_22:                              // %bb.destination.i
    ldr	x0, [x20, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB10_18
// %bb.23:                              // %bb.next.i.i.preheader
    mov	x19, x0
.LBB10_24:                              // %bb.next.i.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x24, [x24]
    cbz	x24, .LBB10_26
// %bb.25:                              // %next.22.i.i
                                        //   in Loop: Header=BB10_24 Depth=1
    ldr	x1, [x24, #8]
    mov	x0, x19
    bl	asmx_streq
    mov	x8, x0
    mov	x0, #-1                         // =0xffffffffffffffff
    cbz	x8, .LBB10_24
    b	.LBB10_27
.LBB10_26:
    mov	x0, xzr
.LBB10_27:                              // %common.ret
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
    .section	.rdata,"dr"
    .globl	rv_address_anchor               // @rv_address_anchor
rv_address_anchor:
    .asciz	".Lpcrel_hi"

    .globl	rv_address_auipc                // @rv_address_auipc
rv_address_auipc:
    .asciz	"auipc"

    .globl	rv_address_lui                  // @rv_address_lui
rv_address_lui:
    .asciz	"lui"

    .globl	rv_address_add                  // @rv_address_add
rv_address_add:
    .asciz	"add"

    .globl	rv_address_addi                 // @rv_address_addi
rv_address_addi:
    .asciz	"addi"

    .globl	rv_address_got_hi               // @rv_address_got_hi
rv_address_got_hi:
    .asciz	"%got_pcrel_hi"

    .globl	rv_address_pcrel_hi             // @rv_address_pcrel_hi
rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"

    .globl	rv_address_pcrel_lo             // @rv_address_pcrel_lo
rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"

    .globl	rv_address_hi                   // @rv_address_hi
rv_address_hi:
    .asciz	"%hi"

    .globl	rv_address_lo                   // @rv_address_lo
rv_address_lo:
    .asciz	"%lo"

    .globl	rv_address_tprel_hi             // @rv_address_tprel_hi
rv_address_tprel_hi:
    .asciz	"%tprel_hi"

    .globl	rv_address_tprel_add            // @rv_address_tprel_add
rv_address_tprel_add:
    .asciz	"%tprel_add"

    .globl	rv_address_tprel_lo             // @rv_address_tprel_lo
rv_address_tprel_lo:
    .asciz	"%tprel_lo"

    .globl	rv_address_tp                   // @rv_address_tp
rv_address_tp:
    .asciz	"tp"

    .globl	rv_address_x4                   // @rv_address_x4
rv_address_x4:
    .asciz	"x4"

    .globl	rv_address_access               // @rv_address_access
rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"

    .globl	rv_address_safe                 // @rv_address_safe
rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"

    .globl	rv_address_widths               // @rv_address_widths
rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"

    .globl	rv_address_store_widths         // @rv_address_store_widths
rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"

    .globl	rv_address_value                // @rv_address_value
rv_address_value:
    .asciz	"    addr #b, #s\n"

    .globl	rv_address_memory               // @rv_address_memory
rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"

    .globl	rv_address_tls_value            // @rv_address_tls_value
rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	rv_address_tls_memory           // @rv_address_tls_memory
rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"

    .globl	rv_address_read                 // @rv_address_read
rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"

    .globl	rv_address_write                // @rv_address_write
rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"

    .globl	rv_address_kill                 // @rv_address_kill
rv_address_kill:
    .asciz	"    .asmx_kill #s\n"

