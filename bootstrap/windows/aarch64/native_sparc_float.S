    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	sparc_fp_name;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	sparc_fp_name                   // -- Begin function sparc_fp_name
    .p2align	2
sparc_fp_name:                          // @sparc_fp_name
// %bb.0:                               // %entry
    adrp	x8, sparc_float_registers
    add	x8, x8, :lo12:sparc_float_registers
    add	x0, x8, x0, lsl #2
    ret
                                        // -- End function
    .def	asmx_sparc_fp_argument;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_fp_argument          // -- Begin function asmx_sparc_fp_argument
    .p2align	2
asmx_sparc_fp_argument:                 // @asmx_sparc_fp_argument
// %bb.0:                               // %entry
    mov	w8, #11                         // =0xb
    adrp	x9, sparc_float_arguments
    add	x9, x9, :lo12:sparc_float_arguments
    madd	x8, x0, x8, x9
    adrp	x9, sparc_float_registers
    add	x9, x9, :lo12:sparc_float_registers
    add	x9, x9, x0, lsl #3
    cmp	x1, #4
    add	x9, x9, #4
    csel	x0, x9, x8, eq
    ret
                                        // -- End function
    .def	asmx_sparc_fp_call_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_fp_call_name         // -- Begin function asmx_sparc_fp_call_name
    .p2align	2
asmx_sparc_fp_call_name:                // @asmx_sparc_fp_call_name
// %bb.0:                               // %entry
    mov	w8, #12                         // =0xc
    adrp	x9, sparc_float_call_arguments
    add	x9, x9, :lo12:sparc_float_call_arguments
    madd	x0, x0, x8, x9
    ret
                                        // -- End function
    .def	asmx_sparc_fp_call_argument;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_sparc_fp_call_argument
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_sparc_fp_call_argument
    .p2align	2
asmx_sparc_fp_call_argument:            // @asmx_sparc_fp_call_argument
// %bb.0:                               // %entry
    cmp	x3, #4
    adrp	x9, sparc_float_registers
    add	x9, x9, :lo12:sparc_float_registers
    csel	x10, x3, xzr, eq
    adrp	x12, .LCPI3_1
    adrp	x11, .LCPI3_0
    orr	x10, x10, x2, lsl #3
    ldr	q1, [x12, :lo12:.LCPI3_1]
    ldr	q0, [x11, :lo12:.LCPI3_0]
    adrp	x11, .LCPI3_2
    mov	x8, x1
    add	x9, x10, x9
    ldr	q3, [x11, :lo12:.LCPI3_2]
    add	x12, x9, #4
    fmov	s4, w9
    dup	v2.2d, x9
    fmov	s6, w12
    lsr	w10, w9, #8
    dup	v5.2d, x12
    lsr	w9, w12, #8
    mov	v4.s[1], w10
    ushl	v7.2d, v2.2d, v0.2d
    ushl	v16.2d, v2.2d, v1.2d
    mov	v6.s[1], w9
    ushl	v2.2d, v2.2d, v3.2d
    ushl	v0.2d, v5.2d, v0.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v3.2d, v5.2d, v3.2d
    mov	w9, #12                         // =0xc
    adrp	x10, sparc_float_call_arguments
    add	x10, x10, :lo12:sparc_float_call_arguments
    madd	x3, x2, x9, x10
    uzp1	v2.4s, v16.4s, v2.4s
    xtn2	v4.4s, v7.2d
    adrp	x9, sparc_read_double
    add	x9, x9, :lo12:sparc_read_double
    uzp1	v1.4s, v1.4s, v3.4s
    xtn2	v6.4s, v0.2d
    adrp	x10, sparc_read_single
    add	x10, x10, :lo12:sparc_read_single
    mov	x2, x8
    csel	x1, x10, x9, eq
    uzp1	v0.8h, v4.8h, v2.8h
    uzp1	v1.8h, v6.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x8, #8]
    b	asmx_render
                                        // -- End function
    .def	asmx_sparc_fp_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_fp_register          // -- Begin function asmx_sparc_fp_register
    .p2align	2
asmx_sparc_fp_register:                 // @asmx_sparc_fp_register
.seh_proc asmx_sparc_fp_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    movi	d0, #0x0000000000ffff
    ldr	h1, [x0], #2
    mov	w9, #26149                      // =0x6625
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB4_5
// %bb.1:                               // %next.78
    mov	x20, x1
    mov	x1, x2
    mov	x19, x2
    bl	asmx_literal
    cbz	x0, .LBB4_5
// %bb.2:                               // %next.87
    ldr	x0, [x19]
    cmp	x20, #32
    b.ne	.LBB4_4
// %bb.3:                               // %bb.single
    cmp	x0, #32
    b.hs	.LBB4_5
    b	.LBB4_6
.LBB4_4:                                // %next.93
    cmp	x0, #63
    and	x8, x0, #0x1
    csinc	x8, x8, xzr, ls
    cbz	x8, .LBB4_6
.LBB4_5:                                // %bb.invalid
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB4_6:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_fp_pair;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function sparc_fp_pair
.LCPI5_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI5_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI5_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	sparc_fp_pair
    .p2align	2
sparc_fp_pair:                          // @sparc_fp_pair
// %bb.0:                               // %entry
    adrp	x9, sparc_float_registers
    add	x9, x9, :lo12:sparc_float_registers
    adrp	x10, .LCPI5_1
    add	x9, x9, x1, lsl #2
    adrp	x8, .LCPI5_0
    ldr	q1, [x10, :lo12:.LCPI5_1]
    ldr	q0, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_2
    add	x10, x9, #4
    fmov	s4, w9
    dup	v2.2d, x9
    fmov	s6, w10
    ldr	q3, [x8, :lo12:.LCPI5_2]
    lsr	w8, w9, #8
    dup	v5.2d, x10
    lsr	w9, w10, #8
    mov	v4.s[1], w8
    ushl	v7.2d, v2.2d, v0.2d
    ushl	v16.2d, v2.2d, v1.2d
    mov	v6.s[1], w9
    ushl	v2.2d, v2.2d, v3.2d
    ushl	v0.2d, v5.2d, v0.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v3.2d, v5.2d, v3.2d
    uzp1	v2.4s, v16.4s, v2.4s
    xtn2	v4.4s, v7.2d
    uzp1	v1.4s, v1.4s, v3.4s
    xtn2	v6.4s, v0.2d
    uzp1	v0.8h, v4.8h, v2.8h
    uzp1	v1.8h, v6.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x0, #8]
    ret
                                        // -- End function
    .def	asmx_sparc_float_read;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_sparc_float_read
.LCPI6_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI6_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI6_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_sparc_float_read
    .p2align	2
asmx_sparc_float_read:                  // @asmx_sparc_float_read
// %bb.0:                               // %entry
    adrp	x9, sparc_float_registers
    add	x9, x9, :lo12:sparc_float_registers
    adrp	x10, .LCPI6_0
    add	x9, x9, x2, lsl #2
    adrp	x11, .LCPI6_1
    ldr	q0, [x10, :lo12:.LCPI6_0]
    adrp	x10, .LCPI6_2
    ldr	q2, [x11, :lo12:.LCPI6_1]
    mov	x8, x1
    add	x12, x9, #4
    fmov	s4, w9
    dup	v1.2d, x9
    fmov	s16, w12
    lsr	w11, w9, #8
    dup	v5.2d, x12
    lsr	w9, w12, #8
    ldr	q3, [x10, :lo12:.LCPI6_2]
    adrp	x10, sparc_read_single
    add	x10, x10, :lo12:sparc_read_single
    mov	v4.s[1], w11
    ushl	v6.2d, v1.2d, v0.2d
    mov	v16.s[1], w9
    ushl	v7.2d, v1.2d, v2.2d
    ushl	v1.2d, v1.2d, v3.2d
    ushl	v0.2d, v5.2d, v0.2d
    ushl	v2.2d, v5.2d, v2.2d
    ushl	v3.2d, v5.2d, v3.2d
    adrp	x9, sparc_read_double
    add	x9, x9, :lo12:sparc_read_double
    cmp	x3, #32
    uzp1	v1.4s, v7.4s, v1.4s
    xtn2	v4.4s, v6.2d
    csel	x1, x10, x9, eq
    uzp1	v2.4s, v2.4s, v3.4s
    xtn2	v16.4s, v0.2d
    mov	x2, x8
    mov	x3, x4
    uzp1	v0.8h, v4.8h, v1.8h
    uzp1	v1.8h, v16.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x8, #8]
    b	asmx_render
                                        // -- End function
    .def	asmx_sparc_float_write;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_sparc_float_write
.LCPI7_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI7_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI7_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_sparc_float_write
    .p2align	2
asmx_sparc_float_write:                 // @asmx_sparc_float_write
// %bb.0:                               // %entry
    adrp	x9, sparc_float_registers
    add	x9, x9, :lo12:sparc_float_registers
    adrp	x10, .LCPI7_0
    add	x9, x9, x2, lsl #2
    adrp	x11, .LCPI7_1
    ldr	q0, [x10, :lo12:.LCPI7_0]
    adrp	x10, .LCPI7_2
    ldr	q2, [x11, :lo12:.LCPI7_1]
    mov	x8, x1
    add	x12, x9, #4
    fmov	s4, w9
    dup	v1.2d, x9
    fmov	s16, w12
    lsr	w11, w9, #8
    dup	v5.2d, x12
    lsr	w9, w12, #8
    ldr	q3, [x10, :lo12:.LCPI7_2]
    adrp	x10, sparc_write_single
    add	x10, x10, :lo12:sparc_write_single
    mov	v4.s[1], w11
    ushl	v6.2d, v1.2d, v0.2d
    mov	v16.s[1], w9
    ushl	v7.2d, v1.2d, v2.2d
    ushl	v1.2d, v1.2d, v3.2d
    ushl	v0.2d, v5.2d, v0.2d
    ushl	v2.2d, v5.2d, v2.2d
    ushl	v3.2d, v5.2d, v3.2d
    adrp	x9, sparc_write_double
    add	x9, x9, :lo12:sparc_write_double
    cmp	x3, #32
    uzp1	v1.4s, v7.4s, v1.4s
    xtn2	v4.4s, v6.2d
    csel	x1, x10, x9, eq
    uzp1	v2.4s, v2.4s, v3.4s
    xtn2	v16.4s, v0.2d
    mov	x2, x8
    mov	x3, x4
    uzp1	v0.8h, v4.8h, v1.8h
    uzp1	v1.8h, v16.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x8, #8]
    b	asmx_render
                                        // -- End function
    .def	asmx_sparc_float_return;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_sparc_float_return
.LCPI8_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI8_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_sparc_float_return
    .p2align	2
asmx_sparc_float_return:                // @asmx_sparc_float_return
.seh_proc asmx_sparc_float_return
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    adrp	x8, sparc_float_registers
    add	x8, x8, :lo12:sparc_float_registers
    adrp	x9, .LCPI8_0
    dup	v0.2d, x8
    ldr	q1, [x9, :lo12:.LCPI8_0]
    add	x10, x8, #4
    dup	v2.2d, x10
    adrp	x9, .LCPI8_1
    mov	x19, x1
    ldr	q4, [x9, :lo12:.LCPI8_1]
    cmp	x2, #4
    adrp	x20, sparc_fp_result
    add	x20, x20, :lo12:sparc_fp_result
    ushl	v3.2d, v0.2d, v1.2d
    mov	x2, x19
    ushl	v1.2d, v2.2d, v1.2d
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v2.2d, v2.2d, v4.2d
    fmov	d4, x8
    adrp	x8, sparc_read_double
    add	x8, x8, :lo12:sparc_read_double
    xtn	v3.2s, v3.2d
    mov	x3, x20
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    xtn	v2.2s, v2.2d
    mov	w9, v3.s[1]
    mov	w11, v1.s[1]
    mov	v3.b[1], w9
    mov	w9, v0.s[1]
    mov	v1.b[1], w11
    mov	w11, v2.s[1]
    mov	v3.b[2], v0.b[0]
    mov	v1.b[2], v2.b[0]
    mov	v3.b[3], w9
    adrp	x9, sparc_read_single
    add	x9, x9, :lo12:sparc_read_single
    mov	v1.b[3], w11
    zip1	v3.2s, v4.2s, v3.2s
    fmov	d4, x10
    zip1	v1.2s, v4.2s, v1.2s
    stp	d3, d1, [x1, #8]
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, sparc_fp_return
    add	x1, x1, :lo12:sparc_fp_return
    mov	x2, x19
    mov	x3, x20
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_sparc_float_clobbers;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_float_clobbers       // -- Begin function asmx_sparc_float_clobbers
    .p2align	2
asmx_sparc_float_clobbers:              // @asmx_sparc_float_clobbers
.seh_proc asmx_sparc_float_clobbers
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x19, x1
    mov	w22, #64                        // =0x40
    adrp	x20, sparc_float_registers
    add	x20, x20, :lo12:sparc_float_registers
    adrp	x21, sparc_fp_kill
    add	x21, x21, :lo12:sparc_fp_kill
.LBB9_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    mov	x1, x21
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
    subs	x22, x22, #1
    add	x20, x20, #4
    b.ne	.LBB9_1
// %bb.2:                               // %next.234
    adrp	x1, sparc_fcc_clobbers
    add	x1, x1, :lo12:sparc_fcc_clobbers
    mov	x2, x19
    mov	x3, xzr
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_fcc;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_fcc                       // -- Begin function sparc_fcc
    .p2align	2
sparc_fcc:                              // @sparc_fcc
// %bb.0:                               // %entry
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    mov	w9, #26149                      // =0x6625
    movk	w9, #25443, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB10_2
// %bb.1:                               // %next.252
    movi	d0, #0x0000000000ffff
    ldr	h1, [x0, #4]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    sub	x8, x8, #48
    cmp	x8, #4
    b.lo	.LBB10_3
.LBB10_2:
    mov	x0, xzr
    ret
.LBB10_3:                               // %next.260
    add	x8, x8, x8, lsl #2
    adrp	x9, sparc_fcc_names
    add	x9, x9, :lo12:sparc_fcc_names
    add	x0, x8, x9
    ret
                                        // -- End function
    .def	sparc_fp_convert;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function sparc_fp_convert
.LCPI11_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI11_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI11_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	sparc_fp_convert
    .p2align	2
sparc_fp_convert:                       // @sparc_fp_convert
.seh_proc sparc_fp_convert
// %bb.0:                               // %entry
    sub	sp, sp, #144
    .seh_stackalloc	144
    stp	x19, x20, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x19, 48
    stp	x21, x22, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x21, 64
    stp	x23, x24, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x23, 80
    stp	x25, x26, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x25, 96
    stp	x27, x28, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x27, 112
    str	x30, [sp, #128]                 // 8-byte Spill
    .seh_save_reg	x30, 128
    .seh_endprologue
    cmp	x3, #4
    b.ne	.LBB11_12
// %bb.1:                               // %next.278
    mov	x20, x2
    mov	x24, x0
    mov	x19, x1
    adrp	x1, sparc_fp_conversions
    add	x1, x1, :lo12:sparc_fp_conversions
    mov	x0, x4
    mov	w2, #21                         // =0x15
    mov	x25, x4
    bl	asmx_x86_find
    cbz	x0, .LBB11_13
// %bb.2:                               // %next.287
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB11_12
// %bb.3:                               // %next.301
    ldr	x8, [x20, #8]
    movi	d0, #0x0000000000ffff
    mov	w10, #26149                     // =0x6625
    ldr	h1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB11_12
// %bb.4:                               // %next.78.i
    ldrb	w27, [x0, #18]
    ldrb	w21, [x0, #19]
    mov	x26, x0
    ldrb	w22, [x0, #20]
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB11_13
// %bb.5:                               // %next.87.i
    ldr	x28, [x19]
    mov	x1, x19
    cmp	w27, #32
    b.ne	.LBB11_7
// %bb.6:                               // %bb.single.i
    cmp	x28, #31
    b.ls	.LBB11_8
    b	.LBB11_12
.LBB11_7:                               // %next.93.i
    cmp	x28, #63
    and	w8, w28, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x28, #1
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, .LBB11_12
.LBB11_8:                               // %next.314
    ldr	x8, [x20, #24]
    movi	d0, #0x0000000000ffff
    mov	w10, #26149                     // =0x6625
    ldr	h1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB11_12
// %bb.9:                               // %next.78.i43
    add	x0, x8, #2
    bl	asmx_literal
    cbz	x0, .LBB11_13
// %bb.10:                              // %next.87.i47
    ldr	x23, [x19]
    mov	x2, x19
    cmp	w21, #32
    b.ne	.LBB11_14
// %bb.11:                              // %bb.single.i57
    cmp	x23, #31
    mov	x0, x24
    b.ls	.LBB11_15
.LBB11_12:
    mov	x0, xzr
.LBB11_13:                              // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #128]                 // 8-byte Reload
    .seh_save_reg	x30, 128
    ldp	x27, x28, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x27, 112
    ldp	x25, x26, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x25, 96
    ldp	x23, x24, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x23, 80
    ldp	x21, x22, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x21, 64
    ldp	x19, x20, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x19, 48
    add	sp, sp, #144
    .seh_stackalloc	144
    .seh_endepilogue
    ret
.LBB11_14:                              // %next.93.i51
    cmp	x23, #63
    and	w8, w23, #0x1
    mov	x0, x24
    csinc	w8, w8, wzr, ls
    cmn	x23, #1
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, .LBB11_12
.LBB11_15:                              // %next.327
    adrp	x24, sparc_float_registers
    add	x24, x24, :lo12:sparc_float_registers
    adrp	x10, .LCPI11_1
    add	x8, x24, x28, lsl #2
    adrp	x9, .LCPI11_0
    ldr	q7, [x10, :lo12:.LCPI11_1]
    ldr	q6, [x9, :lo12:.LCPI11_0]
    adrp	x9, .LCPI11_2
    cmp	w27, #32
    add	x10, x8, #4
    fmov	s1, w8
    dup	v0.2d, x8
    fmov	s3, w10
    ldr	q16, [x9, :lo12:.LCPI11_2]
    lsr	w9, w8, #8
    dup	v2.2d, x10
    lsr	w8, w10, #8
    stp	q7, q6, [sp, #16]               // 32-byte Folded Spill
    mov	v1.s[1], w9
    ushl	v4.2d, v0.2d, v6.2d
    ushl	v5.2d, v0.2d, v7.2d
    mov	v3.s[1], w8
    ushl	v0.2d, v0.2d, v16.2d
    adrp	x8, sparc_read_double
    add	x8, x8, :lo12:sparc_read_double
    ushl	v6.2d, v2.2d, v6.2d
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v16.2d
    adrp	x9, sparc_read_single
    add	x9, x9, :lo12:sparc_read_single
    uzp1	v0.4s, v5.4s, v0.4s
    xtn2	v1.4s, v4.2d
    adrp	x20, sparc_fp_left
    add	x20, x20, :lo12:sparc_fp_left
    xtn2	v3.4s, v6.2d
    csel	x1, x9, x8, eq
    uzp1	v2.4s, v7.4s, v2.4s
    mov	x3, x20
    str	q16, [sp]                       // 16-byte Spill
    uzp1	v0.8h, v1.8h, v0.8h
    uzp1	v1.8h, v3.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x2, #8]
    bl	asmx_render
    movi	d0, #0x0000000000ffff
    ldr	h1, [x25]
    mov	w9, #26982                      // =0x6966
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB11_17
// %bb.16:                              // %next.345
    adrp	x1, sparc_fp_signed_word
    add	x1, x1, :lo12:sparc_fp_signed_word
    adrp	x3, sparc_fp_left
    add	x3, x3, :lo12:sparc_fp_left
    mov	x2, x19
    bl	asmx_render
.LBB11_17:                              // %bb.conversion
    dup	v0.2d, x20
    ldp	q7, q6, [sp]                    // 32-byte Folded Reload
    add	x8, x26, #8
    ldr	q4, [sp, #32]                   // 16-byte Reload
    adrp	x1, sparc_fp_unary
    add	x1, x1, :lo12:sparc_fp_unary
    fmov	s3, w8
    dup	v2.2d, x8
    ushl	v1.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    lsr	w10, w8, #8
    mov	x2, x19
    mov	x3, xzr
    mov	v3.s[1], w10
    ushl	v4.2d, v2.2d, v4.2d
    ushl	v5.2d, v2.2d, v6.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    ushl	v2.2d, v2.2d, v7.2d
    uzp1	v2.4s, v5.4s, v2.4s
    xtn2	v3.4s, v4.2d
    movi	v4.2d, #0000000000000000
    mov	w9, v1.s[1]
    mov	w8, v0.s[1]
    uzp1	v2.8h, v3.8h, v2.8h
    fmov	d3, x20
    mov	v4.b[0], w22
    mov	v1.b[1], w9
    xtn	v2.8b, v2.8h
    mov	v1.b[2], v0.b[0]
    stp	d4, d2, [x19]
    mov	v1.b[3], w8
    zip1	v1.2s, v3.2s, v1.2s
    str	d1, [x19, #16]
    bl	asmx_render
    add	x8, x24, x23, lsl #2
    ldp	q7, q6, [sp, #16]               // 32-byte Folded Reload
    ldr	q16, [sp]                       // 16-byte Reload
    cmp	w21, #32
    adrp	x3, sparc_fp_result
    add	x3, x3, :lo12:sparc_fp_result
    add	x10, x8, #4
    fmov	s1, w8
    fmov	s3, w10
    dup	v0.2d, x8
    lsr	w9, w8, #8
    dup	v2.2d, x10
    lsr	w8, w10, #8
    mov	x2, x19
    mov	v1.s[1], w9
    adrp	x9, sparc_write_single
    add	x9, x9, :lo12:sparc_write_single
    mov	v3.s[1], w8
    ushl	v4.2d, v0.2d, v6.2d
    ushl	v5.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v2.2d, v6.2d
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v16.2d
    adrp	x8, sparc_write_double
    add	x8, x8, :lo12:sparc_write_double
    xtn2	v1.4s, v4.2d
    csel	x1, x9, x8, eq
    uzp1	v0.4s, v5.4s, v0.4s
    xtn2	v3.4s, v6.2d
    uzp1	v2.4s, v7.4s, v2.4s
    uzp1	v0.8h, v1.8h, v0.8h
    uzp1	v1.8h, v3.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB11_13
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_fp_compare;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function sparc_fp_compare
.LCPI12_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI12_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI12_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	sparc_fp_compare
    .p2align	2
sparc_fp_compare:                       // @sparc_fp_compare
.seh_proc sparc_fp_compare
// %bb.0:                               // %entry
    sub	sp, sp, #128
    .seh_stackalloc	128
    stp	x19, x20, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x19, 48
    stp	x21, x22, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x21, 64
    stp	x23, x24, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x23, 80
    stp	x25, x26, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x25, 96
    str	x30, [sp, #112]                 // 8-byte Spill
    .seh_save_reg	x30, 112
    .seh_endprologue
    mov	x22, x2
    mov	x19, x1
    mov	x21, x0
    adrp	x1, sparc_fp_compares
    add	x1, x1, :lo12:sparc_fp_compares
    mov	x0, x4
    mov	w2, #9                          // =0x9
    mov	x23, x3
    bl	asmx_x86_find
    cbz	x0, .LBB12_20
// %bb.1:                               // %next.403
    cmp	x23, #4
    adrp	x20, sparc_fcc_names
    add	x20, x20, :lo12:sparc_fcc_names
    b.eq	.LBB12_7
// %bb.2:                               // %next.403
    cmp	x23, #6
    b.ne	.LBB12_19
// %bb.3:                               // %next.412
    ldr	x8, [x22, #8]
    movi	d0, #0x000000ffffffff
    mov	w10, #26149                     // =0x6625
    movk	w10, #25443, lsl #16
    ldr	s1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB12_19
// %bb.4:                               // %next.252.i
    movi	d0, #0x0000000000ffff
    ldr	h1, [x8, #4]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    sub	x8, x8, #48
    cmp	x8, #3
    b.hi	.LBB12_19
// %bb.5:                               // %sparc_fcc.exit
    add	x8, x8, x8, lsl #2
    adds	x20, x8, x20
    b.eq	.LBB12_19
// %bb.6:                               // %next.419
    ldr	x8, [x22, #16]!
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB12_19
.LBB12_7:                               // %bb.operands
    ldr	x8, [x22, #8]
    movi	d0, #0x0000000000ffff
    mov	w10, #26149                     // =0x6625
    ldr	h1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB12_19
// %bb.8:                               // %next.78.i
    ldrb	w23, [x0, #8]
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB12_20
// %bb.9:                               // %next.87.i
    ldr	x25, [x19]
    cbz	w23, .LBB12_11
// %bb.10:                              // %bb.single.i
    cmp	x25, #31
    b.ls	.LBB12_12
    b	.LBB12_19
.LBB12_11:                              // %next.93.i
    cmp	x25, #63
    and	w8, w25, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x25, #1
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, .LBB12_19
.LBB12_12:                              // %next.446
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB12_19
// %bb.13:                              // %next.454
    ldr	x8, [x22, #24]
    movi	d0, #0x0000000000ffff
    mov	w10, #26149                     // =0x6625
    ldr	h1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB12_19
// %bb.14:                              // %next.78.i49
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB12_20
// %bb.15:                              // %next.87.i53
    ldr	x24, [x19]
    cbz	w23, .LBB12_18
// %bb.16:                              // %bb.single.i63
    cmp	x24, #32
    b.hs	.LBB12_19
// %bb.17:
    adrp	x22, sparc_read_single
    add	x22, x22, :lo12:sparc_read_single
    mov	w23, #32                        // =0x20
    b	.LBB12_22
.LBB12_18:                              // %next.93.i57
    cmp	x24, #63
    and	w8, w24, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x24, #1
    csinc	w8, w8, wzr, ne
    tbz	w8, #0, .LBB12_21
.LBB12_19:
    mov	x0, xzr
.LBB12_20:                              // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #112]                 // 8-byte Reload
    .seh_save_reg	x30, 112
    ldp	x25, x26, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x25, 96
    ldp	x23, x24, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x23, 80
    ldp	x21, x22, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x21, 64
    ldp	x19, x20, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x19, 48
    add	sp, sp, #128
    .seh_stackalloc	128
    .seh_endepilogue
    ret
.LBB12_21:
    adrp	x22, sparc_read_double
    add	x22, x22, :lo12:sparc_read_double
    mov	w23, #64                        // =0x40
.LBB12_22:                              // %next.467
    lsl	x8, x25, #2
    adrp	x25, sparc_float_registers
    add	x25, x25, :lo12:sparc_float_registers
    adrp	x9, .LCPI12_0
    add	x26, x25, #4
    adrp	x10, .LCPI12_1
    ldr	q7, [x9, :lo12:.LCPI12_0]
    add	x9, x8, x25
    add	x8, x8, x26
    fmov	s1, w9
    fmov	s3, w8
    adrp	x11, .LCPI12_2
    ldr	q16, [x10, :lo12:.LCPI12_1]
    dup	v0.2d, x9
    lsr	w10, w9, #8
    dup	v2.2d, x8
    lsr	w9, w8, #8
    ldr	q17, [x11, :lo12:.LCPI12_2]
    mov	v1.s[1], w10
    str	q7, [sp, #32]                   // 16-byte Spill
    adrp	x3, sparc_fp_left
    add	x3, x3, :lo12:sparc_fp_left
    mov	v3.s[1], w9
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v5.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v17.2d
    ushl	v6.2d, v2.2d, v7.2d
    ushl	v7.2d, v2.2d, v16.2d
    ushl	v2.2d, v2.2d, v17.2d
    mov	x0, x21
    xtn2	v1.4s, v4.2d
    mov	x1, x22
    mov	x2, x19
    uzp1	v0.4s, v5.4s, v0.4s
    xtn2	v3.4s, v6.2d
    stp	q17, q16, [sp]                  // 32-byte Folded Spill
    uzp1	v2.4s, v7.4s, v2.4s
    uzp1	v0.8h, v1.8h, v0.8h
    uzp1	v1.8h, v3.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    lsl	x8, x24, #2
    ldp	q7, q6, [sp, #16]               // 32-byte Folded Reload
    ldr	q16, [sp]                       // 16-byte Reload
    adrp	x3, sparc_fp_right
    add	x3, x3, :lo12:sparc_fp_right
    add	x9, x8, x25
    add	x8, x8, x26
    mov	x1, x22
    fmov	s1, w9
    fmov	s3, w8
    dup	v0.2d, x9
    lsr	w10, w9, #8
    lsr	w11, w8, #8
    dup	v2.2d, x8
    mov	x2, x19
    mov	v1.s[1], w10
    mov	v3.s[1], w11
    ushl	v4.2d, v0.2d, v6.2d
    ushl	v5.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v2.2d, v6.2d
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v16.2d
    uzp1	v0.4s, v5.4s, v0.4s
    xtn2	v1.4s, v4.2d
    xtn2	v3.4s, v6.2d
    uzp1	v2.4s, v7.4s, v2.4s
    uzp1	v0.8h, v1.8h, v0.8h
    uzp1	v1.8h, v3.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    movi	v0.2d, #0000000000000000
    adrp	x1, sparc_fp_predicates
    add	x1, x1, :lo12:sparc_fp_predicates
    mov	x2, x19
    mov	x3, x20
    mov	v0.b[0], w23
    str	d0, [x19]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB12_20
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_sparc_float_branch;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_float_branch         // -- Begin function asmx_sparc_float_branch
    .p2align	2
asmx_sparc_float_branch:                // @asmx_sparc_float_branch
.seh_proc asmx_sparc_float_branch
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
    mov	x23, x2
    mov	x20, x1
    mov	x21, x0
    adrp	x1, sparc_fp_branches
    add	x1, x1, :lo12:sparc_fp_branches
    mov	x0, x8
    mov	w2, #9                          // =0x9
    mov	x19, x4
    mov	x24, x3
    bl	asmx_x86_find
    cbz	x0, .LBB13_18
// %bb.1:                               // %next.522
    ldr	x8, [x23, #8]
    cmp	x24, #2
    adrp	x22, sparc_fcc_names
    add	x22, x22, :lo12:sparc_fcc_names
    b.eq	.LBB13_13
// %bb.2:                               // %next.522
    cmp	x24, #4
    b.eq	.LBB13_8
// %bb.3:                               // %next.522
    cmp	x24, #6
    b.ne	.LBB13_17
// %bb.4:                               // %next.526
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB13_17
// %bb.5:                               // %next.534
    mov	x26, x23
    mov	x25, x0
    adrp	x1, sparc_fp_taken
    add	x1, x1, :lo12:sparc_fp_taken
    ldr	x24, [x26, #16]!
    mov	x0, x24
    bl	asmx_streq
    cbnz	x0, .LBB13_7
// %bb.6:                               // %next.544
    adrp	x1, sparc_fp_not_taken
    add	x1, x1, :lo12:sparc_fp_not_taken
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB13_18
.LBB13_7:                               // %bb.plain.thread
    ldr	x8, [x23, #24]
    mov	x23, x26
    mov	x0, x25
.LBB13_8:                               // %next.567
    movi	d0, #0x000000ffffffff
    ldr	s1, [x8]
    mov	w10, #26149                     // =0x6625
    movk	w10, #25443, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB13_17
// %bb.9:                               // %next.252.i
    movi	d0, #0x0000000000ffff
    ldr	h1, [x8, #4]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    sub	x8, x8, #48
    cmp	x8, #3
    b.hi	.LBB13_17
// %bb.10:                              // %sparc_fcc.exit
    add	x8, x8, x8, lsl #2
    adds	x22, x8, x22
    b.eq	.LBB13_17
// %bb.11:                              // %next.572
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB13_17
// %bb.12:                              // %next.580
    ldr	x8, [x23, #24]
.LBB13_13:
    mov	x24, x0
    mov	x0, x8
    bl	asmx_native_label
    cbz	x0, .LBB13_18
// %bb.14:                              // %next.587
    ldrb	w8, [x24, #8]
    strb	wzr, [x21]
    strb	wzr, [x19]
    cbz	w8, .LBB13_21
// %bb.15:                              // %next.587
    mov	x23, x0
    cmp	w8, #15
    b.ne	.LBB13_19
// %bb.16:
    adrp	x1, sparc_fp_jump
    add	x1, x1, :lo12:sparc_fp_jump
    b	.LBB13_20
.LBB13_17:
    mov	x0, xzr
.LBB13_18:                              // %common.ret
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
.LBB13_19:                              // %next.599
    movi	v0.2d, #0000000000000000
    adrp	x1, sparc_fp_mask
    add	x1, x1, :lo12:sparc_fp_mask
    mov	x0, x21
    mov	x2, x20
    mov	x3, x22
    mov	v0.b[0], w8
    str	d0, [x20]
    bl	asmx_render
    adrp	x1, sparc_fp_branch
    add	x1, x1, :lo12:sparc_fp_branch
.LBB13_20:                              // %bb.transfer
    mov	x0, x19
    mov	x2, x20
    mov	x3, x23
    bl	asmx_render
.LBB13_21:                              // %common.ret
    mov	w0, #5                          // =0x5
    b	.LBB13_18
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_sparc_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_sparc_float
.LCPI14_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI14_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI14_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_lower_sparc_float
    .p2align	2
asmx_lower_sparc_float:                 // @asmx_lower_sparc_float
.seh_proc asmx_lower_sparc_float
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x19, 48
    stp	x21, x22, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x21, 64
    stp	x23, x24, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x23, 80
    stp	x25, x30, [sp, #96]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 96
    .seh_endprologue
    ldr	x20, [x2]
    mov	x21, x2
    mov	x19, x1
    mov	x22, x0
    adrp	x1, sparc_float_operations
    add	x1, x1, :lo12:sparc_float_operations
    mov	x0, x20
    mov	w2, #17                         // =0x11
    mov	x23, x3
    bl	asmx_x86_find
    cbz	x0, .LBB14_8
// %bb.1:                               // %next.640
    ldrb	w24, [x0, #16]
    mov	w8, #64                         // =0x40
    mov	w9, #32                         // =0x20
    tst	w24, #0x1
    csel	x20, x9, x8, ne
    cmp	w24, #1
    mov	w8, #6                          // =0x6
    mov	w9, #4                          // =0x4
    csel	x8, x9, x8, hi
    cmp	x23, x8
    b.ne	.LBB14_29
// %bb.2:                               // %next.655
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB14_29
// %bb.3:                               // %next.663
    ldr	x8, [x21, #8]
    movi	d0, #0x0000000000ffff
    mov	w10, #26149                     // =0x6625
    ldr	h1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB14_29
// %bb.4:                               // %next.78.i
    mov	x25, x0
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB14_30
// %bb.5:                               // %next.87.i
    ldr	x8, [x19]
    tbz	w24, #0, .LBB14_11
// %bb.6:                               // %bb.single.i
    cmp	x8, #31
    b.hi	.LBB14_29
// %bb.7:
    adrp	x1, sparc_read_single
    add	x1, x1, :lo12:sparc_read_single
    b	.LBB14_13
.LBB14_8:                               // %bb.compare
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x3, x23
    mov	x4, x20
    bl	sparc_fp_compare
    cbz	x0, .LBB14_10
.LBB14_9:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB14_30
.LBB14_10:                              // %next.796
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x3, x23
    mov	x4, x20
    .seh_startepilogue
    ldp	x25, x30, [sp, #96]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 96
    ldp	x23, x24, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x23, 80
    ldp	x21, x22, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x21, 64
    ldp	x19, x20, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x19, 48
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    b	sparc_fp_convert
.LBB14_11:                              // %next.93.i
    cmp	x8, #63
    and	w9, w8, #0x1
    csinc	w9, w9, wzr, ls
    cmn	x8, #1
    csinc	w9, w9, wzr, ne
    tbnz	w9, #0, .LBB14_29
// %bb.12:
    adrp	x1, sparc_read_double
    add	x1, x1, :lo12:sparc_read_double
.LBB14_13:                              // %next.676
    adrp	x23, sparc_float_registers
    add	x23, x23, :lo12:sparc_float_registers
    adrp	x10, .LCPI14_1
    add	x8, x23, x8, lsl #2
    adrp	x9, .LCPI14_0
    ldr	q7, [x10, :lo12:.LCPI14_1]
    ldr	q6, [x9, :lo12:.LCPI14_0]
    adrp	x9, .LCPI14_2
    adrp	x3, sparc_fp_left
    add	x3, x3, :lo12:sparc_fp_left
    add	x10, x8, #4
    fmov	s1, w8
    fmov	s3, w10
    dup	v0.2d, x8
    ldr	q16, [x9, :lo12:.LCPI14_2]
    lsr	w9, w8, #8
    dup	v2.2d, x10
    lsr	w8, w10, #8
    stp	q7, q6, [sp, #16]               // 32-byte Folded Spill
    mov	x0, x22
    mov	x2, x19
    mov	v1.s[1], w9
    mov	v3.s[1], w8
    ushl	v4.2d, v0.2d, v6.2d
    ushl	v5.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v2.2d, v6.2d
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v16.2d
    str	q16, [sp]                       // 16-byte Spill
    uzp1	v0.4s, v5.4s, v0.4s
    xtn2	v1.4s, v4.2d
    xtn2	v3.4s, v6.2d
    uzp1	v2.4s, v7.4s, v2.4s
    uzp1	v0.8h, v1.8h, v0.8h
    uzp1	v1.8h, v3.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    ldr	x8, [x21, #24]
    cmp	w24, #1
    b.ls	.LBB14_18
.LBB14_14:                              // %bb.result
    movi	d0, #0x0000000000ffff
    ldr	h1, [x8]
    mov	w10, #26149                     // =0x6625
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB14_29
// %bb.15:                              // %next.78.i100
    mov	x22, x0
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB14_30
// %bb.16:                              // %next.87.i104
    ldr	x21, [x19]
    tbz	w24, #0, .LBB14_22
// %bb.17:                              // %bb.single.i114
    ldp	q7, q16, [sp, #16]              // 32-byte Folded Reload
    cmp	x21, #31
    ldr	q17, [sp]                       // 16-byte Reload
    mov	x0, x22
    b.ls	.LBB14_23
    b	.LBB14_29
.LBB14_18:                              // %next.692
    movi	d0, #0x0000000000ffff
    ldr	h1, [x8]
    mov	w10, #26149                     // =0x6625
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB14_29
// %bb.19:                              // %next.78.i76
    mov	x22, x0
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB14_30
// %bb.20:                              // %next.87.i80
    ldr	x2, [x19]
    tbz	w24, #0, .LBB14_26
// %bb.21:                              // %bb.single.i90
    cmp	x2, #31
    mov	x0, x22
    b.ls	.LBB14_27
    b	.LBB14_29
.LBB14_22:                              // %next.93.i108
    cmp	x21, #63
    and	w8, w21, #0x1
    ldr	q17, [sp]                       // 16-byte Reload
    ldp	q7, q16, [sp, #16]              // 32-byte Folded Reload
    csinc	w8, w8, wzr, ls
    cmn	x21, #1
    mov	x0, x22
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, .LBB14_29
.LBB14_23:                              // %next.736
    cmp	w24, #3
    adrp	x3, sparc_fp_left
    add	x3, x3, :lo12:sparc_fp_left
    b.hi	.LBB14_25
// %bb.24:                              // %next.741
    dup	v0.2d, x3
    adrp	x8, sparc_fp_right
    add	x8, x8, :lo12:sparc_fp_right
    dup	v1.2d, x8
    add	x9, x25, #8
    cmp	w24, #1
    fmov	s5, w9
    dup	v4.2d, x9
    lsr	w10, w9, #8
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v17.2d
    mov	x2, x19
    ushl	v3.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v17.2d
    mov	v5.s[1], w10
    ushl	v6.2d, v4.2d, v7.2d
    ushl	v7.2d, v4.2d, v17.2d
    xtn	v2.2s, v2.2d
    xtn	v0.2s, v0.2d
    ushl	v4.2d, v4.2d, v16.2d
    xtn	v3.2s, v3.2d
    xtn	v1.2s, v1.2d
    uzp1	v6.4s, v6.4s, v7.4s
    xtn2	v5.4s, v4.2d
    movi	v4.2d, #0000000000000000
    mov	w11, v2.s[1]
    mov	w9, v3.s[1]
    mov	w10, v1.s[1]
    uzp1	v5.8h, v5.8h, v6.8h
    fmov	d6, x3
    mov	v4.b[0], w20
    mov	v2.b[1], w11
    mov	x3, xzr
    mov	v3.b[1], w9
    mov	w9, v0.s[1]
    xtn	v5.8b, v5.8h
    mov	v2.b[2], v0.b[0]
    mov	v3.b[2], v1.b[0]
    stp	d4, d5, [x19]
    mov	v2.b[3], w9
    adrp	x9, sparc_fp_unary
    add	x9, x9, :lo12:sparc_fp_unary
    mov	v3.b[3], w10
    zip1	v2.2s, v6.2s, v2.2s
    fmov	d6, x8
    adrp	x8, sparc_fp_binary
    add	x8, x8, :lo12:sparc_fp_binary
    csel	x1, x9, x8, hi
    zip1	v3.2s, v6.2s, v3.2s
    stp	d2, d3, [x19, #16]
    bl	asmx_render
    ldp	q17, q7, [sp]                   // 32-byte Folded Reload
    adrp	x3, sparc_fp_result
    add	x3, x3, :lo12:sparc_fp_result
    ldr	q16, [sp, #32]                  // 16-byte Reload
.LBB14_25:                              // %bb.store
    add	x8, x23, x21, lsl #2
    tst	w24, #0x1
    mov	x2, x19
    add	x10, x8, #4
    fmov	s1, w8
    dup	v0.2d, x8
    fmov	s3, w10
    lsr	w9, w8, #8
    dup	v2.2d, x10
    lsr	w8, w10, #8
    mov	v1.s[1], w9
    ushl	v4.2d, v0.2d, v16.2d
    ushl	v5.2d, v0.2d, v7.2d
    mov	v3.s[1], w8
    ushl	v0.2d, v0.2d, v17.2d
    ushl	v6.2d, v2.2d, v16.2d
    ushl	v7.2d, v2.2d, v7.2d
    ushl	v2.2d, v2.2d, v17.2d
    adrp	x8, sparc_write_double
    add	x8, x8, :lo12:sparc_write_double
    adrp	x9, sparc_write_single
    add	x9, x9, :lo12:sparc_write_single
    uzp1	v0.4s, v5.4s, v0.4s
    xtn2	v1.4s, v4.2d
    csel	x1, x9, x8, ne
    uzp1	v2.4s, v7.4s, v2.4s
    xtn2	v3.4s, v6.2d
    uzp1	v0.8h, v1.8h, v0.8h
    uzp1	v1.8h, v3.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    b	.LBB14_9
.LBB14_26:                              // %next.93.i84
    cmp	x2, #63
    and	w8, w2, #0x1
    mov	x0, x22
    csinc	w8, w8, wzr, ls
    cmn	x2, #1
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, .LBB14_29
.LBB14_27:                              // %next.703
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB14_29
// %bb.28:                              // %next.711
    adrp	x4, sparc_fp_right
    add	x4, x4, :lo12:sparc_fp_right
    mov	x1, x19
    mov	x3, x20
    bl	asmx_sparc_float_read
    ldr	x8, [x21, #40]
    b	.LBB14_14
.LBB14_29:
    mov	x0, xzr
.LBB14_30:                              // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #96]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 96
    ldp	x23, x24, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x23, 80
    ldp	x21, x22, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x21, 64
    ldp	x19, x20, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x19, 48
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	sparc_float_registers           // @sparc_float_registers
sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"

    .globl	sparc_float_arguments           // @sparc_float_arguments
sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"

    .globl	sparc_float_call_arguments      // @sparc_float_call_arguments
sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"

    .globl	sparc_float_operations          // @sparc_float_operations
sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"

    .globl	sparc_fp_left                   // @sparc_fp_left
sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"

    .globl	sparc_fp_right                  // @sparc_fp_right
sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"

    .globl	sparc_fp_result                 // @sparc_fp_result
sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"

    .globl	sparc_read_single               // @sparc_read_single
sparc_read_single:
    .asciz	"    mov32 #s, #b\n"

    .globl	sparc_read_double               // @sparc_read_double
sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"

    .globl	sparc_write_single              // @sparc_write_single
sparc_write_single:
    .asciz	"    mov32 #b, #s\n"

    .globl	sparc_write_double              // @sparc_write_double
sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"

    .globl	sparc_fp_binary                 // @sparc_fp_binary
sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"

    .globl	sparc_fp_unary                  // @sparc_fp_unary
sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"

    .globl	sparc_fp_return                 // @sparc_fp_return
sparc_fp_return:
    .asciz	"    ret #s\n"

    .globl	sparc_fp_conversions            // @sparc_fp_conversions
sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "

    .globl	sparc_fp_signed_word            // @sparc_fp_signed_word
sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	sparc_fp_kill                   // @sparc_fp_kill
sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	sparc_fcc_names                 // @sparc_fcc_names
sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"

    .globl	sparc_fcc_clobbers              // @sparc_fcc_clobbers
sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"

    .globl	sparc_fp_compares               // @sparc_fp_compares
sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"

    .globl	sparc_fp_branches               // @sparc_fp_branches
sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"

    .globl	sparc_fp_predicates             // @sparc_fp_predicates
sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"

    .globl	sparc_fp_mask                   // @sparc_fp_mask
sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"

    .globl	sparc_fp_branch                 // @sparc_fp_branch
sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"

    .globl	sparc_fp_jump                   // @sparc_fp_jump
sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	sparc_fp_taken                  // @sparc_fp_taken
sparc_fp_taken:
    .asciz	"pt"

    .globl	sparc_fp_not_taken              // @sparc_fp_not_taken
sparc_fp_not_taken:
    .asciz	"pn"

